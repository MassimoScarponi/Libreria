using {managed, cuid} from '@sap/cds/common';

namespace bookshopv2;

entity Books : managed {
    key ID          : Integer;
        title       : String(100) @mandatory;
        descr       : String;
        author      : Association to Authors;
        author_name : String;
        genre       : Association to Genres;
        genre_name  : String;
        stock       : Integer;
        price       : Decimal(9, 2);
}

entity Authors : managed {
    key ID          : Integer;
        name        : String;
        dateOfBirth : Date;
        books       : Association to many Books
                          on books.author = $self;
}

entity Genres : managed {
    key ID    : Integer;
        genre : String  @assert.unique  @mandatory;
        books : Association to many Books
                    on books.genre = $self;
}

// annotate Genres with @assert.unique: {genere: [genre]};


entity Ordini : managed, cuid {
    // key ID    : Integer;
    buyer : String @mandatory;
    items : Composition of many Items
                on items.order = $self;
}

entity Items : managed, cuid {
    // key ID             : Integer;
    order          : Association to Ordini;
    book           : Association to Books  @assert.target  @mandatory;
    quantity       : Integer               @mandatory;
    total_quantity : Integer;
    price          : Decimal(9, 2);
    total_price    : Decimal(9, 2);
}

entity Users : managed, cuid {
    name     : String(20) @mandatory;
    password : String(30) @mandatory;
    user_ass : Composition of many User2Role
                   on user_ass.user_ass = $self;
}

entity Roles : managed, cuid {
    role     : String  @assert.target  @assert.unique  @mandatory;
    role_ass : Association to many User2Role
                   on role_ass.role_ass = $self;
}
// annotate Roles with @assert.unique: {ruolo: [role]};

entity User2Role : managed, cuid {
    user_ass : Association to Users @assert.target;
    role_ass : Association to Roles @assert.target;
}
