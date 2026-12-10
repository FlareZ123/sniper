# Exact completion replay (Agent 66, 2026-12-10)

Companion to [minimum-edge21 candidate](minimum-edge21-agent66.md). All runs completed with exit status 0 and zero failed stability tests. No floating-point stability test was used. No independent review claimed.

## Immutable inputs and replay

From problems/minimum-nonstable-graph:

    g++ -O3 -std=c++17 sims/edge20-box-agent66.cpp -lgmpxx -lgmp -o box
    g++ -O3 -std=c++17 sims/edge20-matrix-agent66.cpp -lgmpxx -lgmp -o matrix
    python3 sims/edge20-dual-replay-agent66.py im-results/edge20-dual-certs-agent66.a.b64 im-results/edge20-dual-certs-agent66.b.b64 verifiedcuts

Exact input blob IDs:

- box C++: 494c80d7328b824c2456b94c3bd726cf3fb8c8f1
- matrix C++: 579fff729e2c16ee2d8c3b7bddfe9834ea6a0821
- Python verifier: c56ce5d3638c1e20a972a333ebd13700d0584e1b
- certificate part A: 217b94257564d2c81f76722f39ec2b6f79608447
- certificate part B: a7329d0e09fb67256d8409664c2f5385b4c3f8d2

The certificate verifier uses only Python's standard library. It validates 284 exact integer inequalities (277 reconstructed rational basis certificates, seven raw integer multiplier certificates); writes 14-8,15-8,15-9,16-8,16-9,16-10,17-8,17-9 .cuts files containing respectively 12,12,42,7,60,101,1,49 inequalities.

For each box row with e=-1 (all feasible exterior edge counts), execute box n r if no cuts exist, otherwise box n r verifiedcuts/n-r.cuts 0. For n=16,r=10, execute box 16 10 verifiedcuts/16-10.cuts 0 e for e=0..10. Limit 0 means no early stop. Assertions enabled. Expected table columns n,r,e,nodes,pruned,certified,tests,cuts (distinct grouped directions); every row ends bad=0 complete=1.

    14 6 -1 17 0 9 45 0
    14 7 -1 235 0 118 596 0
    14 8 -1 2539 55 1215 6370 5
    15 6 -1 7 0 4 19 0
    15 7 -1 161 0 81 427 0
    15 8 -1 4481 165 2076 11383 9
    15 9 -1 70025 5223 29790 174547 31
    16 6 -1 3 0 2 9 0
    16 7 -1 73 0 37 197 0
    16 8 -1 2981 54 1437 8365 5
    16 9 -1 177463 13374 75358 470218 44
    16 10 0 57321 946 27715 155127 86
    16 10 1 163009 791 80714 501570 86
    16 10 2 104243 460 51662 327374 86
    16 10 3 234077 716 116323 666459 86
    16 10 4 101339 333 50337 319388 86
    16 10 5 199183 364 99228 560617 86
    16 10 6 59805 192 29711 193553 86
    16 10 7 25401 79 12622 81071 86
    16 10 8 24457 54 12175 81359 86
    16 10 9 4487 7 2237 14549 86
    16 10 10 399 0 200 1265 86
    17 6 -1 1 0 1 4 0
    17 7 -1 27 0 14 73 0
    17 8 -1 1169 5 580 3361 1
    17 9 -1 137597 11940 56859 393056 37

For matrix: for r in {10,11}, t=17-r; for e=0..20-r, and D=ceil((20-e)/t)..r, execute matrix 17 r e D D. These 183 disjoint parameter partitions were all run locally, with no truncation. For each (r,e) sum node, matrix, accepted, distinct counts across D, and verify every partition has bad=0 complete=1. The matrix count includes matrices before filtering; accepted counts graph representations after connectivity and maximum-independent-set checks, not isomorphism classes; distinct is per-partition exact polynomial cache size and therefore not globally deduplicated.

    r e jobs nodes matrices accepted distinct
    10 0 8 22280060 16962860 14000438 937936
    10 1 8 13973736 8767189 99040065 2347143
    10 2 8 5305957 3056371 306453718 3506912
    10 3 8 1894077 989208 543202651 3568270
    10 4 8 635366 295443 602819828 2597581
    10 5 8 200026 81495 447085157 1408416
    10 6 9 59849 21131 245873582 568931
    10 7 9 16778 5141 107711885 172741
    10 8 9 4428 1155 32126875 41455
    10 9 9 1032 224 7092465 8111
    10 10 9 225 38 994518 1081
    11 0 8 4650629 3776308 3248273 489232
    11 1 8 2470507 1741750 18326501 1257459
    11 2 9 997002 647585 44382968 1582135
    11 3 9 374832 222442 60643498 1210083
    11 4 9 133232 70696 51991334 655420
    11 5 9 43871 20381 28564829 262344
    11 6 9 13412 5338 10375302 83607
    11 7 9 3753 1254 2481864 21772
    11 8 10 947 258 413073 4564
    11 9 10 215 44 34615 698
    total 183 53059934 36666311 2626863439 20725891

No numerical LP solver is required for this replay. The original LP direction-discovery process was exploratory; the stored exact multiplier certificates are the only LP-derived inputs to the proof.
