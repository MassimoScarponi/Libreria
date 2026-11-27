const cds = require('@sap/cds');
// const { SELECT } = require('@sap/cds/lib/ql/cqn');
// // const { SELECT } = require('@sap/cds/lib/ql/cds-ql')
const { SELECT } = cds.ql;

module.exports = class AdminService extends cds.ApplicationService {
    init() {
        const { Ordini } = this.entities;
        const { Books } = this.entities.Books;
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

        this.after('PATCH', Ordini, async (req) => {
            const { data } = req.data
            const book = await SELECT.one.from(Books).columns('ID').where({ title: data })
            req.data.tot_price = book.price * data.quantity;
        })

        return super.init();
    };
}