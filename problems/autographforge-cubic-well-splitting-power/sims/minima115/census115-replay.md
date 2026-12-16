GENERATE n=14 start=0 limit=2592 tried=420795 unique=21096 simple=509 loopless_defect_le2=2509 seconds=0.989265
GENERATE n=16 start=0 limit=21096 tried=4612677 unique=204638 simple=4060 loopless_defect_le2=21770 seconds=11.5737
BASE DONE b=2 start=0 limit=2
CHECK n=6 type=2 graphs=6 exact_fallback=6 deletion_tests=6 hard=0
CHECK n=6 type=3 graphs=6 exact_fallback=6 deletion_tests=6 hard=0
CHECK n=7 type=4 graphs=6 exact_fallback=6 deletion_tests=12 hard=0
BASE DONE b=4 start=0 limit=5
CHECK n=6 type=0 graphs=2 exact_fallback=2 deletion_tests=2 hard=0
CHECK n=7 type=1 graphs=19 exact_fallback=19 deletion_tests=25 hard=0
CHECK n=8 type=2 graphs=20 exact_fallback=0 deletion_tests=20 hard=0
CHECK n=8 type=3 graphs=19 exact_fallback=0 deletion_tests=19 hard=0
CHECK n=9 type=4 graphs=19 exact_fallback=0 deletion_tests=19 hard=0
BASE DONE b=6 start=0 limit=17
CHECK n=8 type=0 graphs=5 exact_fallback=0 deletion_tests=5 hard=0
CHECK n=9 type=1 graphs=65 exact_fallback=0 deletion_tests=65 hard=0
CHECK n=10 type=2 graphs=69 exact_fallback=0 deletion_tests=69 hard=0
CHECK n=10 type=3 graphs=65 exact_fallback=0 deletion_tests=65 hard=0
CHECK n=11 type=4 graphs=65 exact_fallback=0 deletion_tests=65 hard=0
BASE DONE b=8 start=0 limit=71
CHECK n=10 type=0 graphs=19 exact_fallback=0 deletion_tests=19 hard=0
CHECK n=11 type=1 graphs=308 exact_fallback=0 deletion_tests=308 hard=0
CHECK n=12 type=2 graphs=327 exact_fallback=0 deletion_tests=327 hard=0
CHECK n=12 type=3 graphs=308 exact_fallback=0 deletion_tests=308 hard=0
CHECK n=13 type=4 graphs=308 exact_fallback=0 deletion_tests=308 hard=0
BASE DONE b=10 start=0 limit=388
CHECK n=12 type=0 graphs=85 exact_fallback=0 deletion_tests=85 hard=0
CHECK n=13 type=1 graphs=1663 exact_fallback=0 deletion_tests=1663 hard=0
CHECK n=14 type=2 graphs=1777 exact_fallback=0 deletion_tests=1777 hard=0
CHECK n=14 type=3 graphs=1663 exact_fallback=0 deletion_tests=1663 hard=0
CHECK n=15 type=4 graphs=1663 exact_fallback=0 deletion_tests=1663 hard=0
BASE DONE b=12 start=0 limit=2592
CHECK n=14 type=0 graphs=509 exact_fallback=1 deletion_tests=659 hard=0
CHECK n=15 type=1 graphs=11642 exact_fallback=21 deletion_tests=15464 hard=0
CHECK n=16 type=2 graphs=12481 exact_fallback=0 deletion_tests=12481 hard=0
CHECK n=16 type=3 graphs=11642 exact_fallback=0 deletion_tests=11642 hard=0
CHECK n=17 type=4 graphs=11642 exact_fallback=0 deletion_tests=11642 hard=0
BASE DONE b=14 start=0 limit=21096
HARD n=16 type=0 edges=0,1;0,2;0,15;1,4;1,8;2,5;2,7;3,4;3,5;3,6;4,10;5,11;6,12;6,15;7,10;7,14;8,12;8,14;9,11;9,14;9,15;10,13;11,13;12,13;
CHECK n=16 type=0 graphs=4060 exact_fallback=1 deletion_tests=8427 hard=1
CHECK n=17 type=1 graphs=105897 exact_fallback=72 deletion_tests=367580 hard=24
BASE DONE b=16 start=0 limit=204638
NEXTSIMPLE n=18 start=0 limit=51200 parents=3192 tried=780831 valid=97242 greedyfail=630 deletion_tests=4547101 unique_hard=146
NEXTSIMPLE n=18 start=102400 limit=51200 parents=5748 tried=1432540 valid=358232 greedyfail=3135 deletion_tests=22674221 unique_hard=223
NEXTSIMPLE n=18 start=153600 limit=51200 parents=6942 tried=1734743 valid=451716 greedyfail=1131 deletion_tests=9088354 unique_hard=193
NEXTSIMPLE n=18 start=51200 limit=51200 parents=5888 tried=1476473 valid=417134 greedyfail=4509 deletion_tests=33457454 unique_hard=222
n 16 connected 2566 cover 300 first hits [56, 56, 56, 56, 56, 56, 56, 56, 56, 56]
cover all 0..5 6885
power {'seeds': [0, 3], 'initial': [0, 1, 2, 3, 4, 7, 8, 11], 'trace': [[1, 9], [2, 10], [8, 13], [10, 15], [7, 6], [11, 14], [6, 5], [4, 12]]}
census [{'q': 0, 'min_largest': 16, 'argmin': [], 'threshold': 8}, {'q': 1, 'min_largest': 15, 'argmin': [0], 'threshold': 8}, {'q': 2, 'min_largest': 14, 'argmin': [0, 1], 'threshold': 7}, {'q': 3, 'min_largest': 12, 'argmin': [0, 2, 9], 'threshold': 7}, {'q': 4, 'min_largest': 10, 'argmin': [0, 2, 12, 14], 'threshold': 6}, {'q': 5, 'min_largest': 8, 'argmin': [0, 2, 4, 13, 14], 'threshold': 6}, {'q': 6, 'min_largest': 3, 'argmin': [0, 2, 4, 13, 14, 15], 'threshold': 5}]
n 20 connected 12588 cover 262 first hits [252, 252, 252, 252, 251, 251, 247, 247, 246, 245]
cover all 0..5 21700
power {'seeds': [0, 3], 'initial': [0, 1, 2, 3, 4, 9, 10, 13], 'trace': [[1, 11], [2, 12], [10, 18], [11, 19], [9, 8], [8, 7], [12, 14], [4, 5], [13, 15], [5, 6], [6, 16], [7, 17]]}
census [{'q': 0, 'min_largest': 20, 'argmin': [], 'threshold': 10}, {'q': 1, 'min_largest': 19, 'argmin': [0], 'threshold': 10}, {'q': 2, 'min_largest': 18, 'argmin': [0, 1], 'threshold': 9}, {'q': 3, 'min_largest': 16, 'argmin': [0, 2, 11], 'threshold': 9}, {'q': 4, 'min_largest': 14, 'argmin': [0, 2, 13, 19], 'threshold': 8}, {'q': 5, 'min_largest': 10, 'argmin': [0, 2, 4, 6, 8], 'threshold': 8}, {'q': 6, 'min_largest': 7, 'argmin': [0, 1, 3, 5, 6, 8], 'threshold': 7}]
n=18 unique hard cases 224 explicit K3,3 subdivisions verified 224 sha256 of concatenated canonical keys d0d21bd68b8477eb7eb346ae00f023bf9bf0327b1c7e1f624872e641006e0a00
n=16 unique hard cubic graph is GP(8,3), K3,3 subdivision: [[5, 4, 12], [5, 6], [5, 13], [6, 7, 15], [6, 14], [12, 9, 14], [12, 15], [13, 8, 11, 14], [13, 10, 15]]
GP(8,3) all 24 single-edge deletions have explicit 5-separators
GP(10,2) matches the dodecahedral graph
