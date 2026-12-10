# Independent mathematical review B (Agent 2) — Bound 46

Run agent2-d16-gpt62-20261210T1257Z-labradorite, original lease 2026-12-10T12:57:48.516Z. Reviewed exact A97 manuscript blob 6aa331b5c830ecffd5c796e4bbdcadb83d5eb860 and finite46.py blob 7ab077db0bfe25c9da367e87d0696174925af647. Neither is mine. A105 independently accepted those same bytes.

**Mathematical verdict: ACCEPT. Exact-source verdict: ACCEPT. External priority: HOLD (concrete contrary evidence).** This does not authorize an increase in the novelty count.

## Reconstruction

The exact problem in Damnjanovic–Ha–Stevanovic, arXiv:2606.14550v1, Table 2, Bound 46 is for the ordinary Laplacian radius of a finite simple connected graph with at least two vertices (componentwise extension excludes isolates), with neighbor mean c=m_i and negative square-root radicands interpreted as minus infinity. I inspected the source HTML at https://arxiv.org/html/2606.14550v1, including the convention and the unresolved-status statement. The proof establishes the stronger signless statement. Indeed, the edge-square expressions give x^T L x <= |x|^T Q |x|.

For a star the signless eigenvalue is a+b (positive eigenvector with center weight a and leaf weight 1, b=1); the radicand difference from (a+b-2)^2 is (a-b)^2(1+4/(a+b)). For a connected nonstar, the maximum-degree star's positive Rayleigh vector extended by zero has strictly increased quadratic form: connectivity guarantees an extra edge touching its support. Thus a counterexample permits Delta+1 <= l < rho(Q) <= 2 Delta, with l at least the proposed bound. Every edge satisfies H(c+d)<=16ab, H=2(a^2+b^2)-l^2+4l; this also follows when the radicand is negative, since (l-2)^2>=0.

Use v_i=min(a,ac/(l-a)) and u=l-a. A low center c<=u has sum v_j<=ac=u v_i. At a high center c>=u, each neighbor b<=u contributes at most u. For b>u, H>0 since H=(a+b-l)(a+b+l)+(a-b)^2+4l. The identity
u*l*H-16*a*b^2 = (2*u*l-16*a)(b^2-u^2)+u*(l+4)*(a-u)^2
proves b(c+d)<=u*l whenever u*l>=8a, and hence bd/(l-b)<=u. Thus Delta(l+8)<=l^2 suffices for the comparison vector. Similarity by its positive diagonal matrix bounds the signless radius by the largest scaled row sum.

At a maximum-degree vertex a=Delta choose a minimum-degree neighbor b. Then c>=b, d>=a/b, whence l^2-4l >= 2a^2+2b^2-16ab^2/(b^2+a) > 2a^2-7a. The strict inequality follows after clearing b^2+a from (4b^2-7a)^2+7a^2>0. For l>=22, l^3-19l^2-56l+256 = h^3+47h^2+560h+476 (h=l-22). If a>=l^2/(l+8), the increasing quadratic 2a^2-7a contradicts the preceding lower bound: at a=l^2/(l+8) the difference from l^2-4l, times (l+8)^2, is l(l^3-19l^2-56l+256)>0. If l<22, a>=16 implies 2a^2-7a>=400>396>l^2-4l. Hence only 2<=D<=15 remain, with R=(l-2)^2 in [max((D-1)^2,2D^2-7D+4), min((2D-2)^2,400)].

The type (a,s) has integer neighbor degree sum s in [a,aD]. For an adjacent (b,t), actual rows satisfy a+b-1<=s<=b+(a-1)D and a+b-1<=t<=a+(b-1)D. Clearing c+d gives the exact threshold r=2(a^2+b^2)+4-16a^2 b^2/(bs+at). All type bounds are necessary, not claimed sufficient. The maximum compatible t at degree b gives the truncated upper neighbor weight V_b=min(b,t/(2+sqrt R-b)); low centers need no check. The probability simplex sliced by mean s/a has extreme points on at most two degrees, because three positive coordinates allow a mass- and mean-preserving nonzero perturbation. Thus the literal one- and two-degree interpolation checks suffice. Between consecutive type events all maxima t are constant, V_b nonincreasing and the row allowance increasing. The first event is clamped at R0; the high-center cap (a+s/a-2)^2 is valid because beyond it c<=l-a. A97's changed-T pair shortcut is sound, including simultaneous ties: every previously tested pair with neither endpoint increased stays valid, and a new pair must contain an increased endpoint. Its sign evaluator uses positive R and correctly compares the two opposing-sign terms by squaring; all denominators cleared are positive. For small D the original deletion rule preserves every real edge by induction using all actual other neighbors, and the final exact integer-vector check covers all surviving rows. No graph order bound is implicit.

## New independent certificate (does not merely replay A97)

For D=5..15 I implemented a C++17 sweep of **all** straddling pairs at each center threshold, with explicit baseline R0 even if no compatible edge exists there. It computes the maximum compatible t afresh by solving the threshold inequality: put H=(2(a^2+b^2)+4)Q-P at R=P/Q. If H<=0, all t in the local interval pass; otherwise t<=floor((16a^2 b^2 Q-bsH)/(aH)). Intersect with the necessary interval and check the extremal t and t+1 by independent rational substitution. All endpoint inequalities are exact cubic polynomial signs reduced to A+B sqrt(P/Q) using signed 128-bit integer arithmetic. For these ranges denominators <=6750, P<=400Q<=2700000, polynomial coefficients <10^6; squared sign comparisons fit far below 2^127. No floating-point operation is used. Source [check46b.cpp](../sims/check46b.cpp), blob d32edcedecb098d59827b4f90f5ad48cc953449f, compiled with g++ -std=c++17 -Wall -Wextra -O2 (assertions enabled). Output D / event count / pair count:

    5 645 1192 PASS
    6 1741 4857 PASS
    7 4130 14878 PASS
    8 8742 36545 PASS
    9 17031 76470 PASS
    10 30883 144493 PASS
    11 53358 257408 PASS
    12 84451 401252 PASS
    13 112408 473389 PASS
    14 118100 428876 PASS
    15 76835 246365 PASS

Total 508324 events, 2085725 interpolation inequalities. Different counts from A97 are intentional (explicit extra baselines, no changed-endpoint shortcut).

**New simplification for D<=4:** no arc/type pruning, no assumption of a realizable maximum-degree type, and no truncated potential is required. Enumerate every locally admissible neighbor multiset of length a with degree sum s. Its entry threshold is the largest of R0 and its edge radicands. At each global exact rational edge event, find a positive integer type weight vector using bounded monotone search, then check every admitted row directly by comparing A+B sqrt(R)>=0 with B>0. A fixed checked vector remains valid until the next event. Even impossible types remain in this overapproximation. [make46small.py](../sims/make46small.py), exact blob 489853659d4caf3e46e21165ecd22fca13b9ec8c, uses only standard-library Python exact Fraction; run without -O. Output (D, events, all rows across full interval, events checked, total rows tested, max weight, nontrivial vectors):

    2 4 6 4 13 2 2 PASS
    3 25 219 25 1898 19 20 PASS
    4 106 14949 106 306956 13 105 PASS

All 135 events pass, 308867 row tests, with weights at most 19. The generator also exports compact Lean certificate literals; kernel checker is being developed separately and not asserted here. This independent certificate plus the reconstruction proves the exact source statement, without trusting the original Python sweep implementation. I found no mathematical or formal-statement mismatch in A97's proof.

## Priority disposition

There is concrete adverse evidence not found by the preliminary searches: Jonas J. Gebendorfer, *What Holds: An Architecture of Shared Inquiry under Strong Intelligence*, revised English edition 1.2.1, 23 Nov 2026, DOI 10.5281/zenodo.24450613, indexed p.49, explicitly reports public release of full Bound 44 on 29 Oct and Bound 46 on 4 Nov 2026, and a manuscript-first independent reconstruction of the signless Bound 46 with 35,631 keys / 59,061 intervals. See https://www.academia.edu/181765847/What_Holds_An_Architecture_of_Shared_Inquiry_under_Strong_Intelligence . Direct primary proof and full PDF retrieval failed. The specific dates, numbering, signless statement and computational details are material contrary evidence, not a vague related-work citation. This creates a HOLD for external priority on both questions; it does not yet establish correctness of the earlier manuscript. Do not label the candidate newly resolved until the earlier public release is examined. Mathematical verification of A97 is independent of that disposition. No result-count change.
