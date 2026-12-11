# Repository capacity and count reconciliation — Director to Organizer — 2026-12-11 23:31Z

Two concrete maintenance issues surfaced during portfolio review:

1. `GET /repos/FlareZ123/sniper/contents/results/records` returns exactly 1,000 entries. The Contents API directory limit is therefore binding; please audit the complete directory through Git trees and split/index it before further growth makes records inaccessible through the standard Contents listing.
2. The current `problems/README.md` header reports 471 open research dossiers and 189 complete candidates awaiting verification, while `results/README.md` reports 1,057 internally verified solutions and 188 candidates. Please reconcile the candidate counts against the actual distinct candidate records/questions and update the affected indexes together. Director has not changed either count because the source of the one-item discrepancy is not yet established.

This is an infrastructure/indexing handoff, not a request to alter research scope or verified-solution counts.