@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value help: Books'
@Search.searchable: true
define view entity ZI_LIB_BOOK_VH_5459
  as select from zlib_book_5459
{
      @UI.hidden: true
  key book_uuid as BookUUID,

      @EndUserText.label: 'Title'
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      title     as Title,

      @EndUserText.label: 'Author'
      @Search.defaultSearchElement: true
      author    as Author,

      @EndUserText.label: 'ISBN'
      isbn      as Isbn,

      @EndUserText.label: 'Category'
      category  as Category
}
