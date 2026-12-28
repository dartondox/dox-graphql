## 0.1.0

- Changed: the package needs `dox_graphql` 0.1.0 and `dox_orm` 3.3.0 or later.
- To get this version, change the constraint in your `pubspec.yaml` to `dox_graphql_orm: ^0.1.0`. The constraint `^0.0.2` does not accept it.

## 0.0.2

- The package accepts each 0.0.x version of dox_graphql. Before, it
  accepted only 0.0.1.
- `GraphQLOrm.many` makes one `Future` less for each parent row. A query
  with a list relation is faster when many requests wait at the same
  time.

## 0.0.1

- New: `GraphQLOrm.paginate` for `@GraphQLPaginate`. It uses `paginate`
  of dox_orm: one count query and one page query. A `first` above 100,
  or a `first` or `page` below 1, is an error.
- New: `GraphQLOrm.paginatorInfo`, the shared `PaginatorInfo` type.
  `firstItem` and `lastItem` are null on an empty page.
- Exports `Pagination` of dox_orm, for the generated paginator types.
- New: `GraphQLOrm.filteredPage` keeps the rows of `filter:`. `firstItem`
  and `lastItem` still count the rows of the page before the filter.

- Fix: `GraphQLOrm.relation` gives null for a relation with no related
  row when the model field is `late` and not nullable. Before, the
  client got an internal server error.
- New: `GraphQLOrm.many` loads a list relation with
  `LIMIT maxRelationRows + 1`. The limit is `GraphQLConfig.maxRelationRows`
  (50,000 by default) for all parents at one level. A batch with more
  rows gives an error, and the full table is never read into memory.
- First version: list, find, relations in batches (one query per
  relation and level, with a DataLoader of the request), and the find
  that the writes of `@GraphQLCreate` and `@GraphQLUpdate` models use.
