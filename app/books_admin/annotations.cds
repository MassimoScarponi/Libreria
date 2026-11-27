using AdminService from '../../srv/admin-service';

// //Abilita creazione e modifica
annotate AdminService.Books with @odata.draft.enabled;
annotate AdminService.Ordini with @odata.draft.enabled;

// annotate AdminService.Books with @restrict: [
//     {
//         grant: 'READ',
//         to   : 'authenticated-user'
//     },
//     {
//         grant: '*',
//         to   : 'admin'
//     }
// ];

annotate AdminService.Books with @(
    UI.SelectionFields     : [
        author_ID,
        genre_ID
    ],
    UI.LineItem            : [
        {Value: title},
        {Value: author_ID},
        {Value: price},
        {Value: stock}
    ],
    UI.headerInfo          : [{
        TypeName   : 'Libro',
        TypeNames  : 'Libri',
        Title      : {Value: title},
        Description: {Value: author.name}
    }],
    UI.Facets              : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Dati generali',
            Target: '@UI.FieldGroup#Generali'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Prezzo e giacenza',
            Target: '@UI.FieldGroup#Prezzo'
        }
    ],
    UI.FieldGroup #Generali: {Data: [
        {Value: title},
        {Value: author_ID},
        {Value: genre_ID},
        {Value: descr}
    ]},
    UI.FieldGroup #Prezzo  : {Data: [
        {Value: price},
        {Value: stock}
    ]},

);

//Gestice le label per i campi
annotate AdminService.Books with {
    title  @title: 'Titolo';
    descr  @title: 'Descrizione';
    author @(
        title           : 'Autore',
        Common.valuelist: {
            CollectionPath: 'Authors',
            Parameters    : [{$Type: 'author_name'}]
        },
    );
    genre  @title: 'Genere';
    price  @title: 'Prezzo';
    stock  @title: 'Giacenza';
};


//Stabilisce se mostrare solo il testo (#TextOnly ("Poe")) o testo + ID (#TextFirst( "Poe (11)" ))
annotate AdminService.Books with {
    author @Common          : {
        Text           : author.name,
        TextArrangement: #TextOnly
    };
    genre  @Common          : {
        Text           : genre.genre,
        TextArrangement: #TextOnly
    };

    title  @Common.ValueList: {
        CollectionPath: 'Books',
        Parameters    : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: book_ID,
                ValueListProperty: 'ID'
            },
            {
                $Type            : 'Common.ValueListParameterIn',
                LocalDataProperty: genre_ID,
                ValueListProperty: 'genre_ID'
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'title'
            }
        ]
    };
};

// annotate AdminService.Items with {
//     book @(
//         title                          : 'Titolo',
//         mandatory,
//         Common.Text                    : book.title,
//         Common.TextArrangement         : #TextOnly,
//         //Mostra solo il titolo
//         Common.ValueListWithFixedValues: false,
//         Common.ValueList               : {
//             Label          : 'Libri',
//             CollectionPath : 'Books',
//             SearchSupported: true,
//             Parameters     : [
//                 {
//                     $Type            : 'Common.ValueListParameterInOut',
//                     LocalDataProperty: book_ID,
//                     ValueListProperty: 'ID'
//                 },
//                 {
//                     $Type            : 'Common.ValueListParameterDisplayOnly',
//                     ValueListProperty: 'title'
//                 },
//                 {
//                     $Type            : 'Common.ValueListParameterIn',
//                     ValueListProperty: 'quantity'
//                 },
//                 {
//                     $Type            : 'Common.ValueListParameterDisplayOnly',
//                     ValueListProperty: 'price'
//                 }
//             ]
//         }
//     )
// };

//Gestisce l'F4
annotate AdminService.Authors with @cds.odata.valuelist;
annotate AdminService.Genres with @cds.odata.valuelist;
annotate AdminService.Books with @cds.odata.valuelist;
