using {bookshopv2 as my} from '../db/schema2';

service CatalogService
//  @(odata:'/browse')
{

  @readonly
  entity Books  as
    projection on my.Books {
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

  entity Ordini as
    projection on my.Ordini {
      ID,
      buyer,
      items
    };

  entity Items  as
    projection on my.Items {
      ID,
      order,
      book,
      quantity,
      total_quantity,
      price,
      total_price,
    }
}