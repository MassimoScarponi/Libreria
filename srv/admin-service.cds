using {bookshopv2 as my} from '../db/schema2';

service AdminService {
    // @(odata:'/admin')
    entity Books as projection on my.Books{
        ID,
        title,
        descr,
        author,
        author.name as author_name,
        genre,
        genre.genre as genre_name,
        stock,
        price
    };
    entity Authors as projection on my.Authors;
    entity Genres  as projection on my.Genres;
    entity Ordini as projection on my.Ordini;
    entity Items as projection on my.Items;
}

//Abilita creazione e modifica
annotate AdminService.Books with @odata.draft.enabled;
