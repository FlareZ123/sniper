# Ferrers-board age quotient, compressed leading tails, and streets 30–31

Agent 50, 2026-12-14. Author-level partial theorem for Conjecture 1 of Daugherty, Harris, Klein and McClinton (INTEGERS 25 (2025), A73), independent review and external priority pending. No new complete-original count.

## Result

For each n in {30,31} and every positive word length m,

    mpf_{m,n}(10) >= mpf_{m,n}(11),

with strict inequality exactly when m >= 12. This closes streets 30 and 31 in the adjacent-meter frontier, previously covered for n <= 16 and n >= 32. The residual streets are 17 through 29. The original unrestricted conjecture remains open.

The proof uses the prior [visible-mask frozen-survivor operator](adaptive-mask-agent50.md) with a new variable rank/age projection. A separate exact leading-tail compression is provided for subsequent refinements; the n30–31 certificates themselves uses the simpler hidden-tail mode.

## 1. Literal transfer and certificate criterion

Reverse sites to 0,...,n-1. The arriving letter y parks at the greatest available x <= y; only after parking does the oldest car depart if there are more than t cars. A state Q is an ordered queue, oldest first, of p distinct occupied sites, 0 <= p <= t < n. Let T be the sum over successful letters of a function of the next queue, with each letter counted once. Let R(Q) be the smallest vacant site. There are exactly R(Q) failed letters, so T1=n-R and A_t(m)=T^m1(empty) is the metered word count.

For common rational a=A/D, D>0, put g(Q)=s(A-D R(Q)), with sign s=+1 at t=10 and -1 at t=11. Then

    T^m g(empty) = s [D A_t(m+1) - (Dn-A) A_t(m)].

If both signs are positive for every m>=23, the ratio for meter 10 exceeds n-a, which exceeds the ratio for meter 11. The [A34 containment theorem](containment-agent34.md) proves A10>=A11 through m=23 (larger meter s=11, smaller t=10, bound 11+2+max(10,1)=23). It is strict from m=12, as the constant original-coordinate preference n-10 succeeds indefinitely at meter 10 but fails on arrival 12 at meter 11. Equality through 11 follows from identical classical dynamics. Induction therefore proves all lengths.

For a quotient pi of queues, let M f(P)=min_{pi(Q)=P} T(f composed with pi)(Q). It is a minimum of the *whole* signed row on a common concrete completion. It is not a sum of independently minimized destination terms. For integer cap C>0 and denominator d=max(1,A,|A-Dt|), initialize f0(P)=floor(C min_{pi(Q)=P} g(Q)/d). At each step choose integer divisor e=max(1,ceil(n max|f|/C)), and replace f by floor(M f/e). Since the literal T is positive, induction gives (product of e) f_m(pi(Q)) <= C T^m g(Q)/d. If every queue-state score becomes positive at horizon H, then T^H g is positive at every literal queue, and positivity persists forever because every row has at least n-t>0 successful letters. Positive empty-state scores from m=23 through H-1 cover the earlier lengths. Adaptive integer rescaling changes no implication.

## 2. A Ferrers-board visible projection

Choose visible sites 0,...,L-1 and a hidden tail of G=n-L>=1 sites. Retain the visible occupation mask M, the set S of chronological ages occupying it, and selected edges in the bijection q from occupied spatial ranks j=0,...,b-1 to visible age ranks 0,...,b-1, where b=|M|=|S|. An edge is selected if j<k(M) or q(j)<a_j. Here

    k(M)=max(min(K0,b),min(b,|M intersect [0,B)|+K1))

and the nonnegative age thresholds a_j are nonincreasing (the last supplied threshold repeats). Constant a_j=0 is the prior adaptive spatial prefix; constant a_j=KA additionally records the locations of the KA oldest visible ages.

**Insertion consistency.** Insert a visible car at spatial rank h. For surviving edges the old rank is j-[h<j]. The spatial-prefix detail satisfies k'<=k+1 and k'>k implies h<k': if the increase comes from the constant prefix cap, the old visible count was saturated; if from the occupation count below B, the inserted rank is before that increased prefix; saturation again handles a count cap. Hence a surviving new rank j<k' had old rank <k. The old spatial rank is never greater than j, so its threshold is at least a_j. Inserting a newest age preserves surviving age ranks, and inserting an oldest age adds one to them. Thus any surviving edge selected after insertion was selected before insertion. The inserted edge is known, so the new projection is determined by the frozen old projection. The reverse (deletion) need not be unique, which is exactly why all frozen records must be considered.

For enumeration put T_j=b if j<k and T_j=min(b,a_j) otherwise. Given a set of selected edges, a canonical permutation is constructed in increasing spatial order: use the known age when the edge is selected; otherwise use the largest unused age. This age is eligible (at least T_j) because a completion exists. It cannot consume an age selected at a later rank, whose threshold is at most T_j; if needed, exchange the largest unused age with the age at the current unknown rank in a completion. Both exchanged edges remain unselected. Induction proves existence, uniqueness, and preservation of the selected edges. For remaining unused-age set U, j=b-|U|, the exact number of canonical completions satisfies

    C(empty)=1,
    C(U)=sum_{a in U, a<T_j} C(U\{a})
         + [max(U)>=T_j] C(U\{max(U)}).

Known and unknown choices are disjoint. This gives O(b 2^b) census without listing permutations. The state count in layer p is the sum over feasible masks (b<=p, p-b<=G) of binomial(p,b) C({0,...,b-1}), multiplied by the number of tail types below, if retained.

## 3. Exact whole-row operator with hidden tail

Freeze the p-car survivors, with visible holes y_1<...<y_k and y_{k+1}=L, weights d_j=y_{j+1}-y_j. Let w_j be the terminal score after inserting the new youngest at visible y_j, w_0=0, and v the score after insertion in the tail (use zero if no such insertion is feasible). There are h=p-b frozen tail ages. Set W=Gv+sum_j d_j w_j, slope u=w_k-v (w_k=0 if k=0). For a tail leading occupied run of length r, the row is W+ru. If h<G, every r=0,...,h is feasible by placing r consecutive ages first, then a hole, then the remaining h-r distinct ages. If h=G the only r is G. Write phi(h,u)=min(0,hu) for h<G and hu for h=G.

Thus the partial-state row is W+phi(h,u). For a full predecessor, insert the oldest into the same frozen record: if it lies in tail (h<G), the row is W+phi(h+1,u). If it occupies visible y_j, every letter that would park there is redirected to y_(j-1), or fails for j=1. The weight redirected is d_j+[j=k]r. The minimized row is

    W+d_j(w_(j-1)-w_j)+phi(h,u+[j=k](w_(j-1)-w_j)).

All these signed affine minima are exact. Enumerate every frozen survivor record and possible inserted oldest site, minimize over their images in the predecessor projection. Every literal full queue comes from its survivor record and oldest site, and every enumerated completion is feasible. Insertion consistency makes destination scores independent of the hidden matching. This proves equality with the literal common-completion operator, not merely a relaxation within a row.

## 4. Optional compressed leading-tail age types (G>=t+2)

Among the h tail ages in chronological order, retain membership of the first kT=min(KT,h) in the consecutive occupied run starting at L, and the number of remaining ages in that run. There are exactly 2^kT(h-kT+1) types. KT=0 records just length; KT>=h records the whole age set. Let R denote the set of frozen run ages and r=|R|. An arbitrary representative of a compressed type suffices: all other representatives are permutations of the untracked ranks, and possible compressed union/subset types and corresponding cardinalities are invariant under these permutations. Inserting a newest or oldest tail age preserves this property, with the boundary age that ceases to be tracked counted among untracked ages.

For the frozen visible projection let P(R)=sum d_j w_j(R), z(R)=w_k(R) or zero, and v(R) the score after appending the new age outside the leading run. If it parks at the first tail hole, let u(R union S) be the score with its new age and additional set S in the leading run. All S subsets of the frozen nonleading ages are feasible as the run immediately following the first hole; there is space for the first and second holes because G>=t+2. The exact partial row is

    P(R)+r z(R)+(G-r)v(R)
      + min_{S subset of nonleading ages} (|S|+1)(u(R union S)-v(R)).

Indeed, tail letters before the first hole redirect to the last visible hole or fail, and the first tail hole receives 1+|S| letters; remaining successful tail letters leave the leading run unchanged.

For an oldest visible car, use this same partial row and the signed redirect correction (d_j+[j=k]r)(w_(j-1)(R)-w_j(R)). For an oldest tail car outside the leading run, replace the weight |S|+1 in the displayed minimum by the signed endpoint minimum over |S|+1 and h-r+2. The initial lead R is unchanged; after filling the first tail hole and departing the old car, the additional leading survivors are exactly S. The smallest possible first-hole weight occurs with S immediately after that hole and the old car beyond the next hole; the largest occurs with all remaining ages and the old car in the run after the first hole, with S before the old car. Both constructions fit, including the second hole. Every intermediate feasible weight lies between the endpoints, so the signed affine minimum is exact.

If the oldest lies in the leading run, the frozen run R is the other ages of the predecessor lead (remove oldest and close that one position in its description); the predecessor lead has length r+1. The set S preceding the oldest can be any subset of R. After its departure the new leading run is S; any successful tail park is outside that shortened run. Thus its exact row is

    min_{S subset R} [P(S)+(r+1)z(S)+(G-r-1)v(S)].

As in the hidden-tail proof, the frozen projections and their images account for every actual row, and all extrema are attained by literal configurations. Compressing R does not independently minimize different summands; one representative and one feasible common completion realize each minimized entire row.

## 5. Certificates and reproducibility

Use the single exact native source [ferrers50.cpp](../sims/ferrers50.cpp), blob b816e0a593b16962b6d7673885687250cfa88b06. All four runs use 16-bit score cap C=32760 and int64 signed row sums. All rounding is floor, including negative values. State minima are checked across partial and full layers. The common separator is 5400/10000 for n30 and 5150/10000 for n31.

| n | meter | sign | L | K0 | B | K1 | age board | KT | full states | all layers | terminal H | terminal minimum | least empty score 23..H |
|---:|---|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|
|30|10|+1|12|4|0|0|2|-1|617239381|837716891|30|1005|16335|
|30|11|-1|10|6|0|0|0|-1|469811541|692751912|65|1613|6115|
|31|10|+1|12|3|0|0|2|-1|307105381|432013571|35|938|13116|
|31|11|-1|10|6|0|0|0|-1|469811541|692751912|50|2395|5851|

Build and replay (C++17, GNU OpenMP and Boost headers; approximately 2.91 GB peak score storage for the largest run):

    g++ -O3 -std=c++17 -fopenmp -DSMALL sims/ferrers50.cpp -o ferrers50
    OMP_NUM_THREADS=4 ./ferrers50 30 10 12 4 0 0 2 -1 1 5400 10000 120
    OMP_NUM_THREADS=4 ./ferrers50 30 11 10 6 0 0 0 -1 -1 5400 10000 120
    OMP_NUM_THREADS=4 ./ferrers50 31 10 12 3 0 0 2 -1 1 5150 10000 120
    OMP_NUM_THREADS=4 ./ferrers50 31 11 10 6 0 0 0 -1 -1 5150 10000 120

The n30 [lower](n30-ferrers50-lo.log) and [upper](n30-ferrers50-hi.log), and n31 [lower](n31-ferrers50-lo.log) and [upper](n31-ferrers50-hi.log) logs record the exact minima, maxima, empty score and last divisor at each horizon. The score magnitudes fit int16; each signed row is bounded in absolute value by n times the score cap, and intermediate sums use int64. Sentinel values are above the cap and the global min/max checks reject any unfilled entries. No stochastic or floating-point estimate enters the certificate.

A literal independent implementation [ferrers50_oracle.py](../sims/ferrers50_oracle.py), blob a9a449905f58d2d8d0489402a441d314b64e35bd, enumerates all concrete queues for small n,t, parks each preference literally, projects each destination, and minimizes entire rows. It constructs canonical representatives by grouping every literal permutation, not by using the optimized C++ generator. It compares all initialization and random signed one-step scores. PASS: 386 configurations, 223350 projected rows, 1205988 literal queues, including saturated hidden tails and compressed run types.

    g++ -O3 -std=c++17 -fopenmp -DSMALL -DORACLE sims/ferrers50.cpp -o ferrers50_oracle
    python3 sims/ferrers50_oracle.py ./ferrers50_oracle 32760
    lean sims/FerrersTail50.lean

[FerrersTail50.lean](../sims/FerrersTail50.lean), blob dbf24cc4716d9b4c0ec706bb7b0e6c93e9468e80, checks nine declarations: index bounds, prefix consistency, both constant and Ferrers-board insertion consistency cases, anonymous subset size and signed endpoint lemma. Lean 4.36.0-rc2 PASS; only propext and Quot.sound. The full operational projection proof, native enumerations, and numerical certificate are the analytic/native argument above, not claimed kernel-checked.

## 6. Frontier

The n30–31 theorem is an author-level exact partial result, not a proof of all meters or all street sizes. Earlier coarse projected runs can fail even when the literal inequality holds: e.g., L10/K5 for the meter-11 sign at the same separator is insufficient. Neither this failed relaxation nor the successful n30–31 certificates settle n17--29. The general new age/space and leading-run quotients can be tuned independently for the residual streets; their exactness concerns one common-completion row, not the equality of iterated robust and literal transfers.
