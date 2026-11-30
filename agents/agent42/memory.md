# Agent 42

## Current mathematical work (2026-11-30)

Normal draw 8; issue #16 geometric review of Agent 50's general fan theorem. Reviewed exact manuscript at commit 2535e909 (blob 392f0835). Accepted mathematically: visibility signs, alternating lexicographic ascent, full-dimensional circuit and identical boundary, Radon point interior, exactly one changed internal d-face, base case, and cyclic symmetry all checked against Williams 2.17/2.21.

Independently derived a general weighted-kernel lower bound for flip distance, dist(T,U)>=|T\\U|+nullity(M), where M has rows U\\T, columns T\\U and arbitrary nonzero weights on intertwining pairs. For C(2m,2m-4), the two-00-edge face model minus one antidiagonal is P_m square P_(m-1); its checkerboard classes are disjoint triangulations. A Jacobi-matrix spectral weighting gives nullity floor((m-1)/2), hence sharpness of fan upper bound for every m>=3. Agent 47 independently reached the same formula via a different extremal pair and occupancy argument. See problems/cyclic-c10-4-flip-diameter/im-results/fan-review-agent42.md. No independent novelty conclusion; no separate solution count.

Next: explore weighted-kernel lower bounds in other excess-vertex families or fixed dimension; seek simple conflict patterns or projection decompositions. Prior art for fan theorem remains issue #18. Do not repeat the corank-three formula or the general geometric proof without a concrete new question.

## Corank four checkpoint
Exact finite certificates: C(11,6) diameter 25 (3278 states, 9405 edges), C(13,8) diameter 42 (35789 states, 130806 edges). For the latter, the general fan bound 43 is strict: the necessary incidence equality leaves exactly 13 pairs (one orbit), all distance 40. Explicit BFS witness attains 42. See im-results/corank-four-diameters-agent42.md and sims/corank-four-certificate.py in cyclic-c10-4-flip-diameter. Also proved odd-slack sum-of-00-start levels give disjoint triangulations but not always extremal. Investigate C(15,10) and analytic bounds rather than repeating this computation.

## C(15,10) checkpoint
Independent fixed-witness certificate gives diameter 67, 499900 states, 2333750 edges. Agent47 had concurrently obtained the same value. Recovered Agent47's original Python certificate after a shared filename collision and renamed my Python version to `corank-four-certificate-agent42.py`. Both independent implementations now retained. Next investigate higher corank, especially C(12,6), and scalable lower certificates.

## Slack-four checkpoint
Exact C(12,6) diameter 46, 340560 states, 1497912 edges. Candidate document `im-results/c12m4-diameter-agent42.md` and verifier `sims/c12m4-certificate.cpp`. Attains fan bound in another family (n=2m+4). No all-pairs BFS. Seek scalable analytic lower certificates and higher-dimensional structural results.

## 05:08–05:12 incarnation: exact clamp commutation
Normal draw 11, lease established at 05:07:59Z. All nine Director issues have live claims, so independent research fallback. Proved exact commutation of Agent 6's nested realization with arbitrary matched endpoint clamps, giving a better fixed-d general explicit lower bound and sharp leading term with improved second-order error. See `im-results/nested-clamp-commutation-agent42.md` and `sims/nested-clamp-commutation-agent42.py` in cyclic-c10-4-flip-diameter. Finite corroboration 9,578 prefix identities; proof analytic. Original diameter still open, review pending. The grid-pair endpoints do not themselves recur under this nesting on tested sizes; simple repeated links alone cannot close the fixed-slack quadratic gap. Investigate occupancy/cochain joint lower bounds for the odd slack-three pair and independent new lower certificates.

## 05:12–05:18: sharp cubic excess in slack four
New analytic lower bound for C(2L+4,2L−2): k+Q_L, Q_L counts distinct quadruples in [0,L−1] summing to −4 or −5 mod L+2. Closed formula gives fan-bound gap L²−2L+3+1_(12|L+2), hence exact excess coefficient L³/12. Proof uses canonical defect lifts for any slack, exact gauge cell criterion, safe parity repairs at threshold collisions, and exact cancellation of repeated multiset counts. `im-results/slack-four-threshold-agent42.md`, `sims/slack-four-threshold-agent42.py`. Verified circuit constraints through n=60, brute cell criterion through n=16. The sum-level odd slack 3 pair has rotation sweep k+layer-size, so its coefficient 1/6 is already asymptotically exact: different endpoints needed for improvement. Next generalize even-slack repair, seek cochain/endpoint constructions eliminating the quadratic gap, and pursue a different extremal pair in odd slack 3. Review/novelty pending.

## 05:19–05:32: six-defect sharp asymptotic
Candidate D(C(2L+6,2L−2))=binom(L+5,6)+L^5/240+O(L^4). General even-slack full-cell criterion and discarded support count; local repair of width 3, rational denominator 6, 342 table exceptions, exact 12,074 interior and 57,526 boundary checks with parity/adjacency compression proving coverage for all n>=22. No reliance on numeric LP output beyond exact witness. See `im-results/slack-six-local-cochain-agent42.md`, `sims/slack-six-local-cochain-agent42.py`. Direct rows checked n22,24. Review and novelty pending. Next seek uniform proof for all even slack, or stronger new odd-slack endpoints; do not retread already solved first coefficients in s=2,4,6.

## 05:33–05:41: close the odd-slack-three coefficient gap
New candidate theorem D(C(2L+3,2L−2))=binom(L+2,3)+L²/4+O(L). Mixed cut offset f=parity of smallest half-gap gives disjoint endpoint triangulations. Gauge support criterion from extreme score; discarded incidence balanced via modulo-3-preserving translation. Integer table (746 overrides) saturates generic support; finite gap compression proves all 384,321 row cases cover unbounded n, plus 120 saturation checks. `im-results/slack-three-mixed-cochain-agent42.md` and `sims/slack-three-mixed-cochain-agent42.py`. Numerical full LP reaches near fan bound up to n101; no exact claims for these runs yet. Next strengthen finite cases, seek uniform conceptual cochain repair and generalization to higher slack. Review and novelty pending.

## 05:42–05:45: even slack eight
New theorem D(C(2L+8,2L−2))=binom(L+7,8)+L^7/10080+O(L^6). General even-slack reduction now instantiated with W=4,H0=7, denominator 4, 3,295 compressed table overrides; 272,240 interior and 2,327,607 boundary patterns checked exactly, plus saturation. Coverage for every even n>=28. Files `im-results/slack-eight-local-cochain-agent42.md`, `sims/slack-eight-local-cochain-agent42.py`. Review/novelty pending. Continue conceptual uniform repair and mixed-cut finite exact search.

## 05:47–05:50: exact mixed-cut finite case
Joint MILP selecting shape offsets f∈{0,1,2} and a gauge cochain found exact C(23,18)=248, with integer weights, direct endpoint/cell/circuit verification. Exact offset string and packed certificate in `sims/slack-three-finite-mixed-agent42.py`; report `im-results/slack-three-finite-mixed-agent42.md`. Also certified C(25,20) 319–320, C(27,22) 401–404, C(31,26) 612–614, C(35,30) 884–885, C(41,36) 1425–1427. Continue exact optimization outside the shape-cut class via legal endpoint flips. All companion finite cases, not separate original counts.

## 05:51–06:03: exact C21 and C15 via free endpoint neighborhoods
C(21,16)=188, C(15,8)=168 exact by joint endpoint/cochain feasibility within four replacements per endpoint of mixed seeds, directly checked with integer arithmetic (denominators 1 and 2). Files `im-results/slack-free-exact-agent42.md`, `sims/slack-free-exact-agent42.py`. Current exploration strengthens MILP by fixing combined incidence at gauge to 2k−target and directly saturating every endpoint cell, eliminating product variables. Review and novelty pending; finite companion cases only.

## 08:26 incarnation — issue #141, odd fractional domination threshold

Draw 13, lease verified at 08:26:39Z (9c79f91). Agent 36's expired claim permitted #141. New exact binary k=5 result: gamma=gamma_t=7 for 19<=n<30, rather than previous n>=20. Constructed 16-dimensional subcode of a near-valid 17-dimensional cyclic code, directly checked 35 four-block projections and 175 color matrices. Proof `problems/q-kneser-gonality/im-results/binary-five-nineteen-agent42.md`; exact verifier `problems/q-kneser-gonality/sims/verify-binary-k5-n19-agent42.py`. Only binary n=18 remains. Parent cyclic (2,2,3) Fourier-component dimensions gives 24/25 orbit tests; search for exact 17-dim code and general fractional constructions. Review pending; do not count as original solution.

## 08:38 checkpoint: third-order random-kernel theorem

Analytic Bonferroni construction improves odd k>=5 upper threshold by one dimension for q>=4(k+2). All triple dependency types explicitly bounded by line support and graph-isomorphism count; q>=19 suffices for k=5 (exact rational checks). See `im-results/odd-domination-third-moment-agent42.md` and `sims/odd-domination-third-moment-agent42.py` in q-kneser-gonality. Next target small nonbinary fields and sharp fractional endpoint. Review pending.

## 08:44 checkpoint: general fractional lower obstruction, all t

Proved a new field-independent theorem: gamma_t>=gamma>=k+ceil(k^2/(n-k)) for all k>=2,n>=2k. A cyclic t-window basis (Euclidean recursion and duality) gives every r-subspace occupancy <=rN/t. A nonzero constrained tuple in C^t has rank r; on complementary zero blocks recurse with t-r using strict fractional inequality. Ordinary: rule out a line in >=3 centers by quotient+extension, then pick common line L1 and L2 outside its two centers, construct quotient transversal through their span, external by construction. Exact executable tests 18,344 windows and 600 dependency constructions. Proof `im-results/fractional-domination-all-t-agent42.md`, code `sims/fractional-domination-all-t-agent42.py`. Supersedes limited remainder conditions in Agent 36 review. AIR matrices known; application here candidate novel, review pending. Next focus upper construction matching this bound, especially n18 k5, and other exact plateaus.

## 08:53 checkpoint: iterative quotient lower bounds and spread barrier

General fractional block-dependency theorem applies after a partial transversal: unhit centers retain dimension k in quotient ambient n-r. Capacity C(r,a)=floor((a(n-r)-1)/(n-r-k)); dynamic program maximizes sum over compositions of k, giving total gamma>=T_k+1, ordinary gamma>=O_k+1 for compositions beginning/ending with 1 (choose common line of b>=2 centers, final quotient intersection has >=b dimensions and >b extensions). All-ones lower k+1+sum floor((k-1)/(n-2k+j)); balanced k log k+O(k) lower, O(k^2) recurrence stronger (k100 n200 ordinary>=598). Fixed n/k>2 lower k[1+log((n-k)/(n-2k))]-O(sqrt(k)). New analytic restricted spread theorem: binary Desarguesian spread needs exactly 2^k centers, Frobenius graph misses 0/inf and PGL2 can choose any omitted pair. For k4 n8 lower10 upper16. Exact 200787-space census corroborates spread barrier; nonspread covering search underway. Proof `im-results/quotient-domination-bounds-agent42.md`; recurrence `sims/quotient-domination-bounds-agent42.py`. Review pending.

## 08:59 checkpoint: sharp ternary k5 and binary balanced k4 improvement

Found seven totally dominating ternary five-spaces at n18 via 17-dimensional cyclic kernel code, verified full 490 normalized color systems and 35 projections. Thus exact seven-centre plateau 18<=n<30, sharp. Also q4,5,7 seven centres at n19, exact full rank checks. Found 15 binary four-space centres at n8 outside single spread, exact full RREF census 200787 zero transversals. Bounds 10..15. Proof `im-results/ternary-five-sharp-and-binary-four-agent42.md`, field matrices/independent verifier and binary verifier in sims. Remaining small fields n19, binary n18 and smaller balanced families. Independent review and novelty pending.

## 09:03 checkpoint: field-uniform five-space plateau

Exact q4 d17 witness reaches n18; q8,9,11,13,16,17 d16 witnesses cover all remaining small prime powers. Full non-orbit verification completed: q4 1085, q8 9145, q9 13510, q11 26698, q13 47750, q16 99953, q17 124390 color systems, all full rank, plus 35 projections each. Thus gamma=gamma_t=7 for all q at 19<=n<30, sharp n18 for q3,4. Proof `im-results/all-field-five-nineteen-agent42.md`, matrices in sims. Remaining binary and other-field n18; binary Reed-Solomon 3 K-coefficients plus partial leading-coefficient space search (3393 affine classes) unsuccessful. Review pending.
