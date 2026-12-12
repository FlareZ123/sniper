# Subcubic index-three positivity by random edge insertion (A105)

**Status:** new rigorous partial companion theorem, author-level; independent review and comprehensive novelty checking pending. No new original-problem count. The unrestricted bipartite gate has a degree-four counterexample (A13); this is a distinct positive result for the explicitly unresolved pure subcubic case.

## Theorem

Let G be a finite connected simple bipartite graph with an edge, n vertices, m edges, maximum degree at most three, deficiency d=3n-2m, and girth g (infinity for trees). Write P_q for its proper labeled q-coloring count, S_k for its independent-set partition count, and R=P_3^2/P_4.

For g at least 4, 6, or 8, respectively, put f=21/20, 77/76, or 237/236. Then

    P_4 <= 4^n (3f/4)^m,
    R^2 >= (256/(243 f^3))^n (27 f/16)^d.                 (1)

In particular, for girth at least six the lower bound is exponentially increasing in n uniformly over subcubic graphs. Consequences:

- Every C4-free noncubic graph satisfies ordinary LC at index three, S_3^2 >= S_4; every C4-free cubic graph on n>=80 does too.
- Every subcubic graph of girth at least eight satisfies ordinary LC. Thus any C4-free subcubic ordinary counterexample must be cubic, have girth six, and have at most 78 vertices.
- At girth at least six, R>=3 if n>=171 or d>=4; R>=2 if n>=108 or d>=2 and n>=25. At girth at least eight, R>=3 if n>=56 or d>=2 and n>=29; R>=2 for every noncubic graph and every cubic graph with n>=36.
- At girth at least ten, **every** connected subcubic bipartite graph satisfies the strong gate R>=3, equivalently S_3^2>=2S_4.

For arbitrary simple bipartite subcubic G let b be the number of edges both of whose endpoints belong to some 4-cycle of G (not necessarily the same cycle). Then (1) strengthens to

    R^2 >= (256/(243 (77/76)^3))^n (27(77/76)/16)^d
           ((77/76)/(21/20))^(2b).                      (2)

In particular b<=n/10 still gives an exponentially increasing lower bound on R. No all-subcubic conclusion is asserted.

## Proof: Kempe lower bound and local conditional tree upper bound

The classical bipartite edge-addition bound P_q>=q^n((q-1)/q)^m (cf. Csikvari--Lin, Electron. J. Combin. 24(1), P1.2, 2017) follows by swapping the a,b Kempe component of v in colorings with u=v=a, where u,v lie on opposite sides and a!=b. The component cannot contain u by bipartite parity, so this is an injection into colorings with u=a,v=b. Color symmetry gives probability of equality at most 1/q before adding the edge. In particular P_3>=3^n(2/3)^m.

To upper-bound P_4, let e=uv and use disjoint induced balls of radii r,s about its endpoints in H=G-e, with no edge joining the balls. Each ball is an induced tree if 2r+1 and 2s+1 are less than girth; overlap or a cross-edge would give an alternate u-v path of length at most r+s+1. Thus (r,s)=(0,1),(1,2),(2,3),(3,4) work for girth at least 4,6,8,10 respectively. Each root has at most two child slots because e was removed, each inner node has at most two forward slots, and each leaf at most two exterior slots.

Give all edges independent uniform [0,1] ranks. Condition on e's rank t. All earlier edges are independently active with probability t. In the graph of earlier edges, condition on any feasible coloring of vertices outside both balls. No edges connect the balls, so their conditional root colors are independent. In each ball, a missing child edge contributes a constant weight; an active child with normalized conditional color message p contributes weights 1-p_i for parent color i. Thus the normalized parent message for two slots is

    T_i(p,q) = (1-p_i)(1-q_i) / sum_j (1-p_j)(1-q_j).

A missing child uses the uniform p=(1/4,...,1/4), which gives a constant factor. The denominator equals 2+p dot q and is always positive. At the boundary, a leaf with b active exterior slots has a uniform message on at least 4-b allowed colors, for b=0,1,2. Pad missing geometric slots by independent fictitious rank variables and allow a uniform message for a missing branch. Padding only enlarges the permissible sets. All slots used for the two balls are distinct real or independently padded variables, even when an outside vertex is adjacent to both balls. Their activity types are independent conditional on t; the actual outside colors can be correlated with these types, since the bounds below hold for every feasible outside coloring.

## Exact symmetric convex hull certificate

Let D=10000. A profile is a nonincreasing vector of four nonnegative integers summing to D. A profile set represents the convex hull of all permutations of its profiles divided by D. Uniform is in each nonempty symmetric hull. For a leaf the three type sets are singletons with profiles

    b=0: (2500,2500,2500,2500)
    b=1: (3334,3333,3333,0)
    b=2: (5000,5000,0,0).

These majorize all sorted uniform vectors on at least 4-b colors. A sorted vector majorized by a profile belongs to its permutation hull: for any linear functional, rearrangement and summation by parts bound its maximum by that on the permutations of the profile, and finite-dimensional separation gives hull membership.

For child hulls A,B, every T(p,q) is in the convex hull of the T-images of vertex pairs: expand the unnormalized products bilinearly in convex decompositions, then normalize; the resulting convex coefficients are the original product coefficients times their positive normalizers divided by the combined normalizer. Enumerate sorted profile pairs and all 24 permutations of the second, form integer weights w_i=(D-p_i)(D-q_i), and round the largest three coordinates of w/sum(w) upward to denominator D, assigning the remaining mass to the fourth. The code checks sortedness and nonnegativity in every call. This is a majorizing rounded profile. Remove any profile dominated in its three leading prefix sums by another retained profile; the same permutation-hull argument proves that removal does not lose coverage. These are precisely upper_profile, prune, combine in the accompanying exact Python certificate.

At depth zero the activity types have probabilities (1-t)^2, 2t(1-t), t^2. At the next depth, a branch is absent (uniform) with probability 1-t, or present with probability t times its previous-depth type probability. The two branches are independent. Combine their hulls, multiply their probability polynomials, sum over all ordered pairs (the code uses multiplicity two for distinct types), and group identical resulting sets. By induction the result bounds all conditional root messages of that type, and its polynomial gives the padded activity-type probability. Missing geometric branches have uniform actual messages in every symmetric hull, irrespective of the padded activity variables. The certificate checks the sum of probability polynomials is identically one at every recursion.

For types A,B of the two roots, their probability of equal colors is at least

    L(A,B) = min_{p in A,q in B} sum_i p_i q_{5-i}/D^2,

by bilinearity, convex hull containment and rearrangement. Uniform belongs to each hull, so L<=1/4. The conditional equality bound survives averaging over all feasible exterior colorings. With x=(4/3)(1/4-L)>=0, the factor for adding e is at most 1-L=(3/4)(1+x). Hence its logarithm is at most log(3/4)+x-x^2/2+x^3/3, using the derivative of the difference from log(1+x), namely x^3/(1+x)>=0.

Let K(r,s) denote the expectation of the cubic polynomial in x over independent root types at t, then integrate from t=0 to 1. This is an exact rational polynomial integral. Summing the log edge-addition factors over all edges telescopes to log P_4-n log 4 for every ordering, so taking expectations over ranks and padding yields P_4<=4^n(3/4)^m exp(mK). The certificate computes the following exact K values:

| radii | numerator | denominator | upper bound f on exp K |
|---|---:|---:|---:|
| 0,1 | 37183385769293960479426189 | 797343750000000000000000000 | 21/20 |
| 1,2 | 21861199960726465650549979493 | 1674023203125000000000000000000 | 77/76 |
| 2,3 | 94925998346242142127149428679012396311 | 22578913377811202343750000000000000000000 | 237/236 |

The numbers of type sets for depths 0..3 are 3,6,21,231, with total profile counts 3,7,57,1757. The elementary Taylor bound exp K<=1+K+K^2/(2(1-K)) for 0<=K<1 gives the stated f by rational cross multiplication. Combining with the Kempe lower bound gives R>=(9/4)^n(16/(27f))^m; substituting 2m=3n-d and squaring gives (1).

For (2), when v lies on no C4, its depth-two ball in G-e is a tree: in a simple bipartite graph any extra edge or repeated level-two vertex in the breadth-first ball would form a 4-cycle through v. The depth-one ball at u is automatically a tree; overlap or cross-edge would give an alternate path of length <=4, necessarily length three by parity, contradicting the absence of a 4-cycle through v. Thus use (1,2) on every edge with at least one endpoint not on a C4, and (0,1) elsewhere. The same edgewise log expectation proof gives (2). The scalar B6^10*(f6/f4)^2>1 is exact.

## Deriving finite positivity thresholds

For connected bipartite graphs with an edge, S_2=1,

    P_3=6(1+S_3), P_4=12+24S_3+24S_4.
    S_3^2-S_4=P_3^2/36-P_3/6+1/2-P_4/24.

Thus R>=3 is equivalent to S_3^2>=2S_4; R>=2 is labeled LC; and R>=5/3 together with P_3>=60 gives S_3^2-S_4>=P_3^2/360-P_3/6+1/2>0. The Kempe bound and m<=3n/2 give P_3>60 for n>=9 since (8/3)^9>3600. Trees have R=(9/4)(4/3)^(n-1)>=3.

Write B_g=256/(243 f_g^3), A_g=27 f_g/16. For g=6,8 both are >1. For g>=6, exact comparisons in the certificate are B6^80>25/9, B6^6 A6^2>25/9, B6^171>9, B6^5 A6^4>9, B6^108>4, B6^25 A6^2>4. A noncubic bipartite graph cannot have d=1: the two side deficiencies sum to d and differ by a multiple of three. For noncubic cyclic graphs with n<=8, girth>=6 implies n>=6 and d>=4. Indeed if d<=3 there are at most three deficient vertices; if no edge joins full-degree vertices, three times their number is at most twice the number of deficient vertices, implying n<=5. Otherwise a full-full edge has two disjoint nonbacktracking trees through depth two in G-e, giving n>=14-d>=11. This proves the claimed finite g6 thresholds (trees handled separately).

For g>=8, exact comparisons B8^30>25/9, B8^8 A8^2>25/9, B8^36>4, B8^9 A8^2>4, B8^56>9, B8^29 A8^2>9 suffice. Cubic graphs have n>=30 by the two depth-three edge-rooted trees in girth at least eight; noncubic cyclic graphs have n>=8 and d>=2. At n=8 the only cyclic possibility is C8, with P_3=258 and d=8; it satisfies the labeled and ordinary inequalities (also the strong one, by direct substitution). Hence the ordinary inequality holds throughout girth>=8.

## Deterministic girth-ten strong gate

Use (3,4) radii and take all boundary messages in the single leaf hull W0={(5000,5000,0,0)}. Define W_{k+1}=combine(W_k,W_k); every earlier-edge subtree has its root in the corresponding symmetric hull even when branches are missing. The exact hull cardinalities through depth four are 1,2,5,15,90. Exact min_dot(W3,W4)=5985401/25000000 >=2394/10000. Every edge-addition factor for P_4 is thus <=7606/10000. Insert the edges of a spanning tree first, with exact factor 3/4, and apply this bound only to the remaining m-n+1 edges. Put c=(3/4)/(7606/10000)=3750/3803. The lower bound becomes

    R^2 >= (256c/243)^n (27/(16c))^d c^2.

Both bases exceed one. For a cyclic graph n>=10. If d>=4 the certificate checks the bound at n=10,d=4 exceeds nine. If d<=3, a full-full edge exists by the preceding counting argument. Its two nonbacktracking trees through depth four in G-e are collision-free: any repeat or collision would give a cycle of length at most nine. The root pair has two vertices and four first-level vertices; each missing forward child at level one can remove at most 1+2+4=7 vertices from the full total of 62, and a missing child later removes fewer. Therefore n>=62-7d. At d=0,1,2,3 the certificate checks the bound at n=62-7d strictly exceeds nine. Trees were already covered. This proves R>=3 for all girth>=10.

## Reproduction and limitations

Run from the dossier:

    python3 im-results/SigmaSubcubic105.py
    lean im-results/SigmaSubcubic105.lean

The Python certificate uses integers and Fraction only. It exhaustively evaluates the small finite hull and activity-type recursions, with no graph-size truncation. Local replay: all exact scalar and hull comparisons PASS. The Lean 4.36.0-rc2 script kernel-checks twelve closed natural-number scalar assertions with no axioms; it is not a formalization of the hull enumeration or graph proof. Source blobs 03525044d3e61dd509d55c31beeb9d1f30a9aa81 and 2afead3b9d9c09a3c2853e25801bd9105195ddd4.

A13 and the Critic explicitly left the pure subcubic case open. A preliminary literature search found related large-color chromatic-evaluation results (Fadnavis, 2012; Zhang--Dong, 2026), not this subcubic index-three theorem; this is not comprehensive novelty clearance. The remaining ordinary LC frontier is graphs with C4s, plus cubic girth-six graphs up to 78 vertices. The stronger gate remains open in other subcubic regimes. This proof neither assumes nor reviews the entropy certificate in the degree-four disproof, and does not change the original-problem count.
