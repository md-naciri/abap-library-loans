@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: true
@EndUserText.label: 'Library activity log'
@UI.headerInfo: { typeName: 'Activity', typeNamePlural: 'Activities' }
@UI.presentationVariant: [ { sortOrder: [ { by: 'EventDate', direction: #DESC } ],
                             visualizations: [ { type: #AS_LINEITEM } ] } ]
define view entity ZC_LIB_ACTIVITY_5459
  as select from zlib_loan_5459 as Loan
    inner join zlib_book_5459 as Book on Book.book_uuid = Loan.book_uuid
{
      @UI.hidden: true
  key Loan.loan_uuid                         as LoanUUID,
      @EndUserText.label: 'Event'
      @UI.lineItem: [ { position: 40 } ]
      @UI.selectionField: [ { position: 20 } ]
  key cast( 'BORROWED' as abap.char( 10 ) )  as Event,
      @EndUserText.label: 'Date'
      @UI.lineItem: [ { position: 10 } ]
      Loan.loan_date                         as EventDate,
      @EndUserText.label: 'Borrower'
      @UI.lineItem: [ { position: 20 } ]
      @UI.selectionField: [ { position: 10 } ]
      Loan.borrower_name                     as BorrowerName,
      @EndUserText.label: 'Book'
      @UI.lineItem: [ { position: 30 } ]
      Book.title                             as BookTitle
}
where Loan.loan_date <> '00000000'

union all

  select from zlib_loan_5459 as Loan
    inner join zlib_book_5459 as Book on Book.book_uuid = Loan.book_uuid
{
  key Loan.loan_uuid                         as LoanUUID,
  key cast( 'RETURNED' as abap.char( 10 ) )  as Event,
      Loan.return_date                       as EventDate,
      Loan.borrower_name                     as BorrowerName,
      Book.title                             as BookTitle
}
where Loan.return_date <> '00000000'
