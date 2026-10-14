-- fork: V20260720120000__perf_indices_tags already created these two foreign key indices.
-- Upstream's V20261002174155__missing_indices creates them again without IF NOT EXISTS,
-- so drop them here and let the upstream migration recreate them identically.
drop index if exists idx__collection_series__series_id;
drop index if exists idx__readlist_book__book_id;
