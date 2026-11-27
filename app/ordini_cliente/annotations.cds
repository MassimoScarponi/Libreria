using CatalogService as Catalog from '../../srv/client-service';

annotate Catalog.Ordini with @odata.draft.enabled;

// annotate Catalog.Ordini with @restrict: [
//     {
//         grant: 'CREATE',
//         to   : 'authenticated-user'
//     },
//     {
//         grant: 'READ',
//         to   : 'authenticated-user',
//         where: 'createdBy = $user'
//     }
// ];

annotate Catalog.Ordini with @(
    UI.FieldGroup #GeneratedGroup: {
                                    // $Type: 'UI.FieldGroupType',
                                   Data: [
        {
        // $Type: 'UI.DataField',
        // Label: 'ID',
        Value: ID, },
        {
        // $Type: 'UI.DataField',
        // Label: 'buyer',
        Value: buyer, },
    ], },
    UI.Facets                    : [
        {
            $Type : 'UI.ReferenceFacet',
            // ID    : 'GeneratedFacet1',
            Label : 'General Information',
            Target: '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            // ID    : 'GeneratedFacet2',
            Label : 'Item Info',
            Target: 'items/@UI.LineItem',
        },
    ],
    UI.LineItem                  : [
        {
        // $Type: 'UI.DataField',
        // Label: 'ID',
        Value: ID, },
        {
        // $Type: 'UI.DataField',
        // Label: 'Buyer',
        Value: buyer, },
    ],
);


annotate Catalog.Items with @(UI.LineItem: [
    {Value: order_ID},
    {Value: book_ID},
    {Value: price},
    {Value: total_price},
    {Value: quantity}
]);


annotate Catalog.Items with {
    book @(
        title                          : 'Titolo',
        mandatory,
        Common.Text                    : book.title,
        Common.TextArrangement         : #TextOnly,
        //Mostra solo il titolo
        Common.ValueListWithFixedValues: false,
        Common.ValueList               : {
            Label                             : 'Libri',
            CollectionPath                    : 'Books',
            // SearchSupported: true,
            Common.ValueList.SearchSupported  : true,
            Common.ValueListRelevantQualifiers: [], // opzionale
            Parameters                        : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: book_ID,
                    ValueListProperty: 'ID'
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'title'
                },
                {
                    $Type            : 'Common.ValueListParameterOut',
                    LocalDataProperty: price,
                    ValueListProperty: 'price'
                }
            ]
            // Parameters                        : [
            //     {
            //         $Type            : 'Common.ValueListParameterInOut',
            //         LocalDataProperty: book_ID,
            //         ValueListProperty: 'ID'
            //     },
            //     {
            //         $Type            : 'Common.ValueListParameterDisplayOnly',
            //         ValueListProperty: 'title'
            //     },
            //     {
            //         $Type            : 'Common.ValueListParameterInOut',
            //         LocalDataProperty: quantity,
            //         ValueListProperty: 'quantity'
            //     },
            //     {
            //         $Type            : 'Common.ValueListParameterOut',
            //         ValueListProperty: 'price'
            //     },
            //     {
            //         $Type            : 'Common.ValueListParameterDisplayOnly',
            //         LocalDataProperty: price,
            //         ValueListProperty: 'price'
            //     }
            // ]
        }
    )
};

//Stabilisce se mostrare solo il testo (#TextOnly ("Poe")) o testo + ID (#TextFirst( "Poe (11)" ))
annotate Catalog.Books with {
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

// annotate Catalog.Items with {
//     book @(
//         title                 : 'Titolo',
//         Common.Text           : book.title,
//         // common.Text: [{$Type: 'title'}],
//         Common.TextArrangement: #TextOnly,
//         Common.ValueList      : {
//             CollectionPath: 'Books',
//             Parameters    : [
//                 {
//                     $Type            : 'Common.ValueListParameterInOut',
//                     LocalDataProperty: book_ID,
//                     ValueListProperty: 'ID'
//                 },
//                 {
//                     $Type            : 'Common.ValueListParameterIn',
//                     ValueListProperty: 'genre_ID'
//                 },
//                 {
//                     $Type            : 'Common.ValueListParameterDisplayOnly',
//                     ValueListProperty: 'title'
//                 }
//             ]
//         }
//     );
// }

//Gestisce l'F4
annotate Catalog.Ordini with @cds.odata.valuelist;
annotate Catalog.Items with @cds.odata.valuelist;
annotate Catalog.Books with @cds.odata.valuelist;
