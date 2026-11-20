const cds = require('@sap/cds')
// const { SELECT } = require('@sap/cds/lib/ql/cds-ql')

module.exports = class AdminService extends cds.ApplicationService {
    init() {
        const { Ordini } = this.entities;
        // console.log('AdminService caricato')
        // const { Books, Authors } = this.entities;

        // this.after('READ', Books, book => {
        //     if (book.stock > 100)
        //         book.title += ' -10% di sconto'
        // })

        this.before('DELETE', Ordini, req => {
            if (!req.user.is('Admin'))
                req.error(403, 'Solo un amministratore può cancellare un ordine')

        })
        return super.init();
    };
}