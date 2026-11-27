const cds = require('@sap/cds');
// const { SELECT } = require('@sap/cds/lib/ql/cqn');
// // const { SELECT } = require('@sap/cds/lib/ql/cds-ql')
const { SELECT } = cds.ql;

module.exports = class AdminService extends cds.ApplicationService {
    init() {
        const { Ordini } = this.entities;
        const { Books } = this.entities;
        const { Items } = this.entities;
        // console.log('AdminService caricato')
        // const { Books, Authors } = this.entities;

        // this.after('READ', Books, book => {
        //     if (book.stock > 100)
        //         book.title += ' -10% di sconto'
        // })

        //Controllo che il titolo inserito esista
        this.before(['CREATE', 'UPDATE'], Ordini, async (req) => {
            const { bookTitle } = req.data
            if (!bookTitle) return
            const book = await SELECT.one.from(Books).columns('ID').where({ title: bookTitle })
            if (!book) return req.error(400, `Libro "${bookTitle}" non trovato`, 'bookTitle')
            req.data.book_ID = book.ID
        })

        this.before('DELETE', Ordini, req => {
            if (!req.user.is('Admin'))
                req.error(403, 'Solo un amministratore può cancellare un ordine')

        })

        this.before('PATCH', Items.drafts, async (req) => {
            const { book_ID, quantity } = req.data
            if (book_ID === undefined && quantity === undefined) return
            const con = await SELECT.one.from(req.subject).columns('book_ID', 'quantity')

            ///Controllo che la req abbia entrambi i campi che servono

            //Se BOOK_ID è stato cambiato e si trova nel patch lo prende grazie a ??
            //altrimenti uso il book_id preso dalla query in con
            const bookId = book_ID ?? con?.book_ID
            const quant = quantity ?? con?.quantity
            if (bookId == null || quant == null) return

            //Recupero il prezzo per singola quantità del libro in input
            const book = await SELECT.one.from(Books).columns('price').where({ ID: bookId })
             if (!book) return
             //Uso l'epressione matematica per correggere gli arrotondamenti
             //(book.price *  quant * 10^numero_di_decimali_del_campo_di_destinazione) / 10^numero_di_decimali_del_campo_di_destinazione
             req.data.total_price = Math.round(book.price * quant * 100) / 100

        })

        return super.init();
    };
}