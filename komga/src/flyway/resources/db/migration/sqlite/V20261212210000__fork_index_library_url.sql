-- fork: a library scan looks every folder and file up by (LIBRARY_ID, URL)
-- (SeriesDao/BookDao.findNotDeletedByLibraryIdAndUrlOrNull). With only the LIBRARY_ID index each lookup read every
-- series/book row of the library, so a scan of a 147k-series library was quadratic (~500 MB/s of page reads for
-- hours, 2026-12-12). Fork-specific names and IF NOT EXISTS, so an upstream index added later cannot collide
-- (see V20261002174154__fork_drop_duplicate_indices).
create index if not exists idx__fork__series__library_id_url
    on SERIES (LIBRARY_ID, URL);
create index if not exists idx__fork__book__library_id_url
    on BOOK (LIBRARY_ID, URL);
