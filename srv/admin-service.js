const cds = require('@sap/cds')
// const { SELECT } = require('@sap/cds/lib/ql/cds-ql')


module.exports = class AdminService extends cds.ApplicationService {
    init() {
        // console.log('AdminService caricato')
        const { Books } = this.entities;
        const { Ordini } = this.entities;
        // const { User } = this.entities.User;
        // this.before()
        this.before('CREATE', Books, req => {
            const { title } = req.data

            if ("title" in req.data && !title)
                return req.error(400, 'Il libro non ha un titolo', 'title');

            if (req.price <= 0)
                req.error(400, 'Impossibile agguingere libro con prezzo <= 0', 'price');

        })

        this.after('each', Books, book => {
            if (book.stock > 10)
                book.title += ' -10% di sconto'
        })

        this.before('DELETE', Ordini, req => {
            if (!req.user.is('Admin'))
                req.error(403, 'Solo un amministratore può cancellare un ordine')

        })

        return super.init();
    };
};