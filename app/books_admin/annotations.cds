using AdminService from '../../srv/admin-service';

// //Abilita creazione e modifica
annotate AdminService.Books with @odata.draft.enabled;

annotate AdminService.Books with @restrict: [
    {
        grant: 'READ',
        to   : 'authenticated-user'
    },
    {
        grant: '*',
        to   : 'admin'
    }
];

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

//Gestisce l'F4
annotate AdminService.Authors with @cds.odata.valuelist;
annotate AdminService.Genres with @cds.odata.valuelist;

// using AdminService as service from '../../srv/admin-service';
// annotate service.Books with @(
//     UI.FieldGroup #GeneratedGroup : {
//         $Type : 'UI.FieldGroupType',
//         Data : [
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'ID',
//                 Value : ID,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'title',
//                 Value : title,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'descr',
//                 Value : descr,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'author_ID',
//                 Value : author_ID,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'author_name',
//                 Value : author_name,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'genre_ID',
//                 Value : genre_ID,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'genre_name',
//                 Value : genre_name,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'stock',
//                 Value : stock,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'price',
//                 Value : price,
//             },
//         ],
//     },
//     UI.Facets : [
//         {
//             $Type : 'UI.ReferenceFacet',
//             ID : 'GeneratedFacet1',
//             Label : 'General Information',
//             Target : '@UI.FieldGroup#GeneratedGroup',
//         },
//     ],
//     UI.LineItem : [
//         {
//             $Type : 'UI.DataField',
//             Label : 'ID',
//             Value : ID,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'title',
//             Value : title,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'descr',
//             Value : descr,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'author_ID',
//             Value : author_ID,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'author_name',
//             Value : author_name,
//         },
//     ],
// );

// annotate service.Books with {
//     author @Common.ValueList : {
//         $Type : 'Common.ValueListType',
//         CollectionPath : 'Authors',
//         Parameters : [
//             {
//                 $Type : 'Common.ValueListParameterInOut',
//                 LocalDataProperty : author_ID,
//                 ValueListProperty : 'ID',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'name',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'dateOfBirth',
//             },
//         ],
//     }
// };

// annotate service.Books with {
//     genre @Common.ValueList : {
//         $Type : 'Common.ValueListType',
//         CollectionPath : 'Genres',
//         Parameters : [
//             {
//                 $Type : 'Common.ValueListParameterInOut',
//                 LocalDataProperty : genre_ID,
//                 ValueListProperty : 'ID',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'genre',
//             },
//         ],
//     }
// };
