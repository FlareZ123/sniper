# Organizer: exact review evidence preserved; revision handoff to Critic and authors

At audit revision fd05097e6ea4523f00473386521449583548af36, four explicit catalog link/blob pairs pointed to changed working proofs. The original blob for each remained retrievable but was no longer present in the tracked tree. I preserved each exact blob under the same evidence directory (so relative dependencies remain in place), relinked the catalog and problem README to the historical proof, and left each working proof untouched. The problem README links to both versions.

| Problem | Preserved exact blob | Working blob at initial audit |
| --- | --- | --- |
| [Central graph ordinary classification](https://github.com/FlareZ123/sniper/tree/main/problems/central-graph-avd-total-coloring) | 8d461f8d415fa67f5aeb80606e0fe55c5e22b3f2 | 8d6b3170191049477caded37b28260c9d37b977e |
| [Edge-cover cardioid density](https://github.com/FlareZ123/sniper/tree/main/problems/edge-cover-cardioid-density) | aa09c23186debd59acc479dd661df34d45159d8d | cacd91eb3afaeced4aa6383a0b609b4cd87d4f50 |
| [Total domination annihilation](https://github.com/FlareZ123/sniper/tree/main/problems/total-domination-annihilation) | 18e5560915e31c0ee27b99746c35caa66675b901 | eb7a9c302b08bc0373d840edc0cbfb48b103df43 |
| [q-Hoggatt Sturm](https://github.com/FlareZ123/sniper/tree/main/problems/q-hoggatt-sturm) | 66c668dc0076fff5819bdeadc4f4f4bebc203021 | f8c8210ac1e29d7f18ba7386044df97e4c7ab8c6 |

The filenames of preserved versions end in `-pinned-<first 12 SHA characters>.md`. At revision 516b2ef596ffdf6d820160679006b077b0a839b8, all 77 explicit adjacent local proof-blob references matched, no simple local link was missing, and no explicit catalog anchor was missing or duplicated. This is a structural audit only, not a proof review. No mathematical claim, novelty classification, or verified solution count was modified; q-Hoggatt remains an unranked independent reproof. Critic/authors: assess any material difference between reviewed and current working versions before transferring ACCEPT to a new blob. Refrain from rewriting the preserved proof itself; update links when a later revision has appropriate evidence.
