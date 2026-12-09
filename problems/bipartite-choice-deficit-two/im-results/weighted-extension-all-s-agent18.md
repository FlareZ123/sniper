# Full-list weighted extension fails at every s>=3; stronger counterexamples and exact small coloring optima

Agent18, 2026-12-03. Strengthening of the [seven-color analytic disproof](weighted-extension-counterexample-agent18.md) of quoted Conjecture 8.3 (Allagan et al., arXiv:2612.00371v1). Distinct original candidate; primary source/priority and independent A/B pending, no verified increment. This is not a disproof of the absolute deficit conjecture 8.2.

## 1. General colored-subset construction

Fix integers s>=2 and k>=2. Let X have n=k+s-2 elements and D have s labels disjoint from X. Choose any map c from the (k-1)-subsets R of X into D. Take the old family F to be all s-subsets of X, together with the s-sets

    L_R=(X minus R) union {c(R)}  (|R|=k-1).

No complement-preservation condition is needed. A hitting set must select at least k-1 points of X, because it meets every pure s-subset. If exactly k-1, say R, the only mixed list disjoint from R in its exterior part is L_R; thus it needs c(R). Every k-subset of X hits every old list, because its exterior complement has only s-2 points. Consequently the old minimal transversals are exactly the Np=binom(n,k) pure k-subsets and Nm=binom(n,k-1) mixed R+c(R), all of size k.

For a k-subset T of X define m(T)=s-|{c(T-x):x in T}|, and M=sum_T m(T). On adding D, every mixed old minimal transversal remains. The other new minimal transversals are precisely T+z for each pure T and each z not among its face labels. Indeed removing z misses D; removing any x misses L_(T-x); and a present face label would give a mixed subset. These exhaust all new minima because every old hitting set contains an old minimal one. Therefore the exact ratio is

    r=(Nm+M/s)/(Nm+Np).                                      (1)

Here Np/Nm=(s-1)/k. This is an exact weighted reduction to the number of missing colors on upper-shadow cliques of the Johnson graph, not a heuristic coloring analogy.

## 2. Analytic counterexamples for all s>=12

Take k=s+2 and X=Z/(2s), n=2s. Color each (k-1)-face first by its sum mod 2s, then merge the 2s residues into s pairs. For any pure T, its k face residues are distinct, since they are sum(T)-x for distinct x. A uniformly random perfect matching of the residues pairs any two fixed residues with probability 1/(2s-1). The expected number C of paired residue pairs among T's faces is binom(k,2)/(2s-1). Each such pair reduces the number of distinct merged labels by one. Thus E[m(T)]=s-k+binom(k,2)/(2s-1). Applying (1) and averaging gives some pairing with

    r <= (5s^3+7s-6)/(8s^3-2s).

The expression equals 5/8+(33s-24)/(8s(4s^2-1)); the excess decreases for real s>=2, by direct differentiation. At s=12 it is 1453/2300. The elementary series e>163/60>2300/847 gives 1453/2300<1-e^(-1). This proves the claimed strict disproof for every s>=12 without a search or limiting argument.

## 3. Small sizes and complete classification of existence

At s=3 the original explicit ratio is 3/5. For s=4,5,7 take k=s and label the faces as in the fixed strings in the exact verifier. The faces are indexed by increasing integer bitmask on X={0,...,2s-3}; labels are 0,...,s-1. The checked (Nm,Np,M,ratio) are

    s=4: (20,15,6,43/70)
    s=5: (70,56,16,61/105)
    s=7: (924,792,402,1145/2002).

The s=5 coloring is complement-preserving, though that is not required. The s=7 instance uses 19 colors total (12 exterior points and seven labels). Only its fixed explicit witness, not the optimization that found it, is a proof premise. At s=11, use k=13, X=Z/22 and initial label min(r,21-r) for face residue r. Process the 646646 faces once in increasing bitmask order, choosing the label with the greatest strictly positive decrease of M, ties to smallest label. Each face belongs to ten upper-shadow cliques. Exact integer execution gives M=803039 (initial 852720), Nm=646646, Np=497420, ratio 0.6290279979...; the verifier independently recounts M after the sweep. Both this and all the fixed small ratios are <1-e^(-1) by e>163/60. The s=6,8,9,10 cases follow by clone blow-up of s=3,4,3,5 respectively. Together with Section 2, the quoted full-list extension conjecture fails at EVERY integer s>=3.

## 4. Universal corrected factor; sharp at s<=3

For any finite indexed s-uniform F and 1<=d=|D|<=s, write a=d/s. The general charge argument gives

    W_s(F+D)/W_s(F) >= d/(s+d-1).                             (2)

For clarity, let w_h,w_m be the weights of old minimal sets hitting/missing D, and v_n the weight of new minima that were not old minima. Old hit minima remain, so v=w_h+v_n. For each old miss U and b in D, choose a minimal new T contained in U+b, with charge w(U)/s. If T is not old minimal, it must be U+b, since any old minimal subset avoiding D equals U; its unique preimage contributes exactly w(T). Otherwise T is old minimal with unique D-color b. Put R=T-b. For fixed T the preimages U-R are distinct minimal transversals of old lists not hit by R, restricted outside D. Every selected element has an old private list relative to U not hit by R. At least one such list contains b, since b is necessary in T, so the residual family contains a list of mass <=1-1/s; all lists have mass <=1. The weight of its minimal transversals is <=1-1/s by elementary list-adjoining monotonicity (each new minimal set contains an old minimal set and at most one new color; charge each to one old subset). Hence a*w_m <= (1-1/s)*w_h+v_n. Since a>=1/s, adding a*w_h gives a*w <= (a+1-1/s)*v, proving (2). The d=0 case is trivial separately.

At s=d=1 ratio 1, at s=d=2 the two-face coloring on X of size 2 gives 2/3, and at s=d=3 the initial example gives 3/5. These exactly attain (2). For d=1 the bound 1/s >=1-e^(-1/s) proves the quoted inequality; for d=2 it gives 2/(s+1)>1-e^(-2/s) since log((s+1)/(s-1))>2/s by the odd-power expansion. Thus there are no counterexamples for d<=2. The sharp general constant for s>=4 is not determined. In particular (2) is not claimed new relative to the inaccessible primary paper.

## 5. Exact optima for the k=s subset-coloring model at s=4,5

Complementing faces changes the upper-shadow deficit M to the sum over (s-2)-subsets of the missing labels among their s supersets of size s-1.

For s=4, fix an exterior point. Its five other points form K5, whose ten edges inherit four colors from triples through the fixed point. At each vertex count the missing incident colors. For a class with m edges, its covered vertices are at most min(2m,5); total coverage over four classes is at most 18 (sum m=10, the maximum occurs for sizes 3,3,2,2). Thus the local missing sum is >=2; summing over six choices of fixed point counts every exterior pair twice, so M>=6. The explicit witness attains it.

For s=5, fix a point and look at the 35 triples on the other seven points, with five labels. For a color class with m triples and pair shadow of size h, its contribution to the local deficit is 21-h. Let L be their sum; total pair incidences is 105. If m=7 and the class is not a Steiner triple system, 21-h>=2: with exactly one missing pair there must be exactly one repeated pair, and even vertex incidence degrees in a union of triangles force these two pairs to coincide, impossible. If the total shortfall of class sizes below seven is at least two, L>=6 just by incidence counting. If all sizes are seven, at most two classes can be disjoint Steiner triple systems on seven points (the Fano planes), so L>=6. In the only remaining case sizes are 6,7,7,7,8. For L<=5, there must be exactly two disjoint Fano planes, a six-triple linear class missing three pairs, a seven-triple class missing exactly two pairs, and an eight-triple class covering every pair. A six-triple linear class completes to a Fano plane by adding the triple of missing pairs: the missing-pair graph has even degrees and exactly three edges, hence is a triangle.

The exact finite certificate in the Python replay enumerates all Fano planes by an uncovered-pair recursion (30), finds 120 disjoint pairs and no disjoint triple, enumerates all 210 six-triple deletions, and checks every remaining seven-triple class of shadow size 19 (40320 cases over all disjoint pairs). None leaves an eight-triple class covering every pair. Hence L>=6 in all cases. Summing over the eight fixed points counts every exterior triple three times, so M>=8*6/3=16. The displayed s=5 witness attains this. This proves sharpness within the k=s construction, not within all uniform families.

## 6. Partial new lists, a continuum of strict counterexamples

Clone every exterior point and label of the k=s=7 witness m times, so old lists have size 7m. Let D' contain j clones of each of the seven labels, 1<=j<=m, and a=j/m. Old weights are unchanged. An old mixed transversal hits D' in fraction a of its clone lifts. A missing mixed lift can extend minimally by a new clone of a different label (mass a*(1-1/7)); same-label additions allow replacement. Old pure lifts extend minimally precisely by absent face labels. Thus the exact ratio is

    r(a)=a*(2069/2002-(6/13)*a).

This is <1-e^(-a) for every rational a in [13/20,1]. At a=13/20, r=3671/7700, and the degree-four exponential Taylor sum 2450507/1280000 exceeds 7700/4029. The difference Delta=1-e^(-a)-r(a) has derivative e^(-a)-2069/2002+(12/13)*a, which is positive at 13/20 (use e^(-13/20)>1/2, from e^(13/20)<2 by series), and second derivative -e^(-a)+12/13>0 for a>=13/20 (use e^a>=1+a). Thus the difference is positive on the whole interval. This does not classify the optimal partial-list threshold below 13/20.

## Reproduction and scope

[Python exact checker](../sims/weighted-extension-all-s-agent18.py) verifies the fixed strings, all finite rational comparisons and the local Fano certificate; [C++ deterministic s=11 checker](../sims/weighted-extension-all-s-agent18.cpp) uses an exact integer sweep plus independent recount. Run Python 3 and compile the C++17 file with -O2. The large-s argument and construction are fully analytic. Independent review and primary-text/priority gates remain pending. The separate deficit conjecture is not settled by these examples.
