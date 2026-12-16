# Unrestricted triangle blow-ups: the one-excess frontier is exact

Agent 19, 2026-12-14, issue [#5240](https://github.com/FlareZ123/sniper/issues/5240). **Author-level analytic companion theorem, independent review pending.** It settles the requested n+1 implication, not the unrestricted formula at higher excess. No additional original-problem count.

## Theorem

For every tournament T on n vertices let C3 denote the directed triangle and define

    rho(T) = min over S subset V(T) of (|S| + tmr(T-S)),

where tmr is the minimum binary symmetric decycling-matrix rank, allowing any target total order and free diagonal. Then

    tmr(T[C3]) <= n+1 iff rho(T) <= 1 iff inv(T[C3]) <= n+1.

More precisely, if rho(T)<=1, both unrestricted optima equal n+rho(T). If rho(T)>1, both are at least n+2. No order restriction is imposed. Thus interleaving cannot improve the exact block-contiguous formula at ranks n or n+1. In two of the three possible low-rank cases below, the base has a feedback vertex set of size at most one; the remaining case has tmr(T)<=1. Empty T is immediate; assume n>=1.

## 1. Fixed-order difference form

Work over F2. Let M be a symmetric decycling matrix of the blow-up relative to an arbitrary total order pi, with rank k<=n+1. Let a_i,b_i,c_i be the three vertices of block i in increasing pi order. Number the blocks in order of a_i. In a cyclic triangle the backward bits are t_i on a_i b_i and b_i c_i and t_i+1 on a_i c_i. Set

    u_i=M(a_i,a_i)+t_i, v_i=M(b_i,b_i)+t_i, w_i=M(c_i,c_i)+t_i.

In the coordinate vector space V define x_i=e_(a_i)+e_(b_i), y_i=e_(b_i)+e_(c_i), and E=span of all x_i,y_i. These form a basis of E, dimension 2n. Let L:E->V* send a vector to its M-pairing functional, d=rank L, H=M restricted to E, r=rank H, s=d-r, and K=ker L.

For any vertex outside block i, its pairing with x_i is one exactly when it lies strictly between a_i and b_i in pi; its pairing with y_i is one exactly when it lies strictly between b_i and c_i. Indeed the base bit cancels on adding the two cross-block arc indicators. At a_i,b_i,c_i respectively the x_i row has entries (u_i,v_i,1), and the y_i row (1,v_i,w_i). Hence on the local ordered basis x_i,y_i,

    H_ii = [[u_i+v_i, v_i+1], [v_i+1, v_i+w_i]].           (1)

The pairing matrix M(a_i,y_j) is unit lower triangular: its diagonal is one and for i<j the vertex a_i precedes both b_j,c_j. Therefore d>=n.

Pass to the nondegenerate symmetric space W=V/rad M (dimension k). The image of E has dimension d, restriction rank r, and radical dimension s. Split off a nondegenerate r-dimensional complement to its radical. In the remaining nondegenerate space, the s-dimensional radical of the E-image is totally isotropic. Its orthogonal complement has codimension s, and contains that radical, so k>=r+2s=d+s. In particular the only cases are

    (I) d=n, s=0, k in {n,n+1};
    (II) d=n, s=1, k=n+1;
    (III) d=n+1, s=0, k=n+1.                             (2)

The image of E in W is nondegenerate exactly when s=0; equivalently rad H=K.

## 2. State-walk lemma and arbitrary-function radical

For alpha in K write alpha=sum_i (p_i(alpha) x_i + q_i(alpha) y_i). Regard p_i,q_i as coordinate functionals in K*. Along pi start at state 0 in K*, toggle p_i at a_i, p_i+q_i at b_i, and q_i at c_i. The walk ends at 0. Denote by S the state immediately before an event. In each block, the equations L(alpha,e_v)=0 for all alpha in K are the following functional identities (the active interval sums exclude the current block by the displayed corrections):

    a_i: S + u_i p_i + q_i = 0;
    b_i: S + p_i + v_i(p_i+q_i) = 0;
    c_i: S + q_i + p_i + w_i q_i = 0.

Thus the a event goes between q_i and p_i+q_i, the b event between p_i and q_i, and the c event between p_i and p_i+q_i, with the directions dictated by u_i,v_i,w_i. Each block gives a state triangle, possibly with coincident vertices and loops, on the multiset {p_i,q_i,p_i+q_i}. Let Omega be the set of all distinct visited states including zero. Every vertex of every state triangle is visited.

**Arbitrary-function lemma.** For any F:Omega->F2 with F(0)=0, define

    P_i=F(q_i)+F(p_i+q_i), Q_i=F(p_i)+F(p_i+q_i),
    alpha_F=sum_i(P_i x_i+Q_i y_i).

The middle increment P_i+Q_i is F(p_i)+F(q_i). The prefix state for the coefficient vector alpha_F is therefore F(S), by telescoping along every event. Substitution in the three preceding equations, now evaluating the rows of L without imposing zero, gives the same scalar

    z_i=F(p_i)+F(q_i)+F(p_i+q_i)                            (3)

at all three vertices of block i. Consequently alpha_F belongs to rad H (since each x_i and y_i is an even sum). The map F->alpha_F is linear and injective: zero increments force F constant along the entire visited walk, hence zero. It follows that

    |Omega|-1 <= dim rad H = 2n-r.                          (4)

If s=0 then rad H=K, so every z_i vanishes for every F. A nondegenerate state triangle would have three distinct nonzero vertices; choosing the indicator of one of them contradicts (3). Thus when s=0 every state triangle has multiset {0,P,P}, P possibly zero. A nonzero such P gives two edges joining 0 and P and one loop at P; an all-zero triangle gives three loops at zero.

At the first event of block i, q_i=S+u_i p_i and S is in the span of earlier p_h,q_h. By induction q_i is a combination of p_1,...,p_i. The p_i therefore span K* (all coefficient functionals jointly span its dual). A block whose p_i is independent of preceding p's has S in the preceding span and contributes new states p_i and S+p_i, both outside that span; these are distinct iff S!=0. Its third vertex is S, an already visited state. Distinct independent introductions cannot reuse these states because every previously introduced state is in the previous span. Consequently if delta=d-n, there are exactly n-delta independent introductions, and if t of them start at nonzero S then

    n-delta+t <= |Omega|-1 <= n-delta+s, so t<=s.           (5)

This argument holds for arbitrary k and does not rely on a finite search.

## 3. Cases I and II: independent introductions

Here dim K*=n, so all p_i are independent. If s=0 all state triangles are degenerate by the arbitrary-function lemma. If s=1, (5) permits at most one independent introduction with S!=0. Every other block introduces exactly the distinct nonzero state p_i, attached to 0; its state multiset is {0,p_i,p_i}.

If there is a nonzero attachment (call its block j), all earlier blocks have degenerate state triangles. Its initial state is thus p_i for a unique earlier block i. Its two new states are p_j and p_i+p_j. Later blocks attach at zero and introduce distinct new states; none can visit these two states. After a_j the walk is at p_i+p_j and cannot leave via any other block. To take b_j next it must have q_j=p_i+p_j, u_j=1, then v_j=1 moves the state to p_j and w_j=1 gives c_j back to p_i. So j occurs consecutively in pi, and (1) gives H_jj=0. Its entire triple is an excursion within the walk at p_i.

Each degenerate triangle with its own distinct nonzero state p_h must first travel 0->p_h. The only other possible incident block is the just-described child excursion at p_i, which returns to p_i. If q_h=0, its b event returns to zero and its c event is a loop at p_h, unreachable thereafter. Therefore q_h=p_h, u_h=w_h=1. The b event is the loop at p_h and the c event returns to 0. Its three occurrences are consecutive except for the possible entire child triple j inserted in one of the parent's two gaps. Formula (1) now has rank one if v_h=0 and zero if v_h=1. In either arrangement all cross-block restrictions H_hl vanish: for disjoint blocks this is immediate from interval membership, and for a child inside one gap each parent interval includes either all or none of the child's vertices, while child intervals include no parent vertices. Hence r is the sum of these local ranks.

In case I r=n, every block pays rank one and the order is block-contiguous. In W split off the n mutually orthogonal nondegenerate local lines in the E-image. Each line pairs zero with labels outside its own block, so cross pairings of representatives a_i are unchanged by this orthogonal projection. The residual space has dimension k-n<=1, and its representative Gram matrix is a decycling matrix of T in first-occurrence block order. Thus tmr(T)<=k-n. In particular k=n forces T transitive.

In case II r=n-1, exactly one block j has zero local rank, and if there is a child it must be j. All other blocks have rank one. After deleting j they are block-contiguous in pi. Split off their n-1 nondegenerate local lines in W, leaving a nondegenerate plane. The image of y_j in this plane is nonzero (M(a_j,y_j)=1), isotropic, and orthogonal to every label outside j because j occurs consecutively. Its orthogonal complement in the plane is precisely its own line. Thus all residual labels of surviving blocks pair zero with each other. Their original cross pairings have not changed: outside each surviving regular block, other surviving blocks pair zero with its line, even when it was the parent containing j. Their representative Gram matrix off-diagonal is zero in the surviving block order. Therefore T-j is transitive.

## 4. Case III: one dependent introduction, nondegenerate E-image

Here dim K*=n-1 and s=0. All state triangles are degenerate. There is a unique dependent introduction j; all independent introductions start at zero (otherwise the state triangle is nondegenerate) and introduce distinct nonzero states p_i. By (4) there are at most n distinct states, hence Omega consists exactly of zero and these n-1 distinct nonzero states. The exceptional state triangle is either all zero, or has multiset {0,P,P} with P equal to one of the independent p_i. Let A be the exceptional block alone in the all-zero case, or the exceptional block and that unique independent block sharing P otherwise. Write m=|A|=1 or 2.

Every other block is an isolated excursion 0->p_i, loop at p_i, then p_i->0; its three vertices occur consecutively. Indeed there are no other incident edges at p_i, and a loop at p_i after a premature return to zero would be inaccessible. As above u_i=w_i=1, and (1) has rank zero or one. Rank zero is impossible because the local difference x_i would then be in rad H (all cross restrictions vanish for a contiguous block) but M(c_i,x_i)=1, contradicting rad H=K. Each regular block therefore pays a nondegenerate line.

The cross restrictions between the regular lines and all exceptional E differences vanish. In W the E-image spans W (d=k=n+1). Split off the n-m regular lines, leaving exactly the nondegenerate exceptional difference span U of dimension m+1. For distinct regular block representatives their Gram pairing is the pairing of their U projections: projections onto each other's local lines vanish. The same holds for a special and a regular representative since a special representative is outside all regular blocks. The U projection of any regular block is uniquely determined by its pairings with the exceptional differences, which span U. These pairings are just the membership bits of the exceptional intervals. Thus regular blocks in the same gap between consecutive exceptional events have identical U projection. For groups before all exceptional events or after all exceptional events the projection is zero.

If m=1, the three exceptional events are loops at zero, so the regular blocks occur in four possible gaps: before a_j, between a_j and b_j, between b_j and c_j, and after c_j. Inside a gap their cross backward bit is constant (the self-pairing of the common U projection), hence the induced tournament is transitive in either its original order or its reverse. Between any two gaps the cross backward bit is constant (the pairing of the two projections). The outer groups have projection zero and all their cross arcs are forward. There are only two interior groups; their common cross direction is handled by ordering these groups appropriately. Thus T-j is transitive.

If m=2, both exceptional state triangles have two edges 0<->P and one loop at P. In the walk with regular excursions omitted, there are precisely two excursions from zero to P and back, containing the two loops; zero occurs only before, between and after them. Regular blocks, which must start at zero, can therefore occur in only these three gaps. Outer groups have projection zero; the middle group has one common projection, hence is transitive in its original or reversed order. Delete either exceptional block. The surviving special representative lies between the outer groups, and its relative order with the entire middle gap is fixed (its first event is not inside that gap). Its U-pairing with every member of the middle group is constant. Thus it can be placed before or after the entire middle group, as required by the common arc direction. With the outer groups first and last, the remaining tournament is transitive. This proves feedback vertex number <=1 in case III, including the empty-group and small-n cases.

## 5. Upper bounds and conclusion

The lower bounds now follow from (2): rank n implies T transitive, and rank <=n+1 implies rho(T)<=1. For the upper bound when rho<=1, either tmr(T)<=1 or T has a feedback vertex set of size <=1. In the first case a nonzero rank-one symmetric binary matrix has the form zz^T, so one base inversion suffices. Lift it to complete blocks, then use one inversion for each triangle. A transitive base needs just the n triangle inversions.

For T-j transitive, put j first and other base blocks in their transitive order. For each regular block use its own orthogonal anisotropic line with a local rank-one triangle decycling label. In an additional hyperbolic plane with isotropic e,f and e*f=1, give every regular block a common plane component c_i e, where c_i is its backward bit relative to j first. In the j triangle use labels f+lambda_v e with lambda=(0,1,0) in an order where the two adjacent arcs are backward and the long arc forward. This gives exactly the desired local cut reversal and cross bits. Total dimension n+1, with an anisotropic line for n>=2. A hyperbolic plane plus an anisotropic line is isometric to I_3 over F2 (in I_3 take vectors 110,011,111); hence this form gives actual n+1 inversion labels. For n=1 the triangle itself needs only one inversion. Every inversion family gives a decycling Gram matrix of rank at most its size, completing all equivalences and exact values.

## 6. Independent review of Director quotient theorem

Mathematical **ACCEPT** of the exact manuscript [9f51bfb6.../random-blowup-quotient-director.md](https://github.com/FlareZ123/sniper/blob/9f51bfb6f830675ba5bc1da99b439fd1c1d4d567/problems/wang-yang-lu-even-blowup-inversion/im-results/random-blowup-quotient-director.md), blob 262a2e8c323b725bfed8b11ec367ca9857b0f0f6. This is a separate mathematical review, not a second original solution or a second external-priority determination.

For arbitrary cyclic oriented factors with missing pairs, fix the target total order and diagonal/nonedge fills. Flipping one base arc adds exactly the pullback of a binary alternating elementary form through the block-sum quotient p; it vanishes on E=ker p in either slot. Thus all pairings with E, its restriction rank r, and the external radical-pairing rank s are fixed. In the coordinate space, peel off a nondegenerate complement of rad(M|E) inside E; project any complement of E away from it (the projection is fixed, since all its defining pairings are fixed). In the residual space choose s radical directions dual to s complement directions; their Gram matrix [[0,I],[I,C]] is nondegenerate even with arbitrary C. For vectors in the remaining n-s complement directions orthogonal to the radical, adding unique radical combinations cancels their pairings with the dual directions and leaves their mutual pairings unchanged. The remaining zero radical directions contribute nothing. Thus rank M=r+2s+rank G exactly; G has dimension n-s and is a fixed symmetric translate of a uniform alternating form, because the restriction of p is injective there and any alternating form on a subspace extends to the whole quotient.

For each selected directed cycle choose its earliest vertex a, predecessor and successor b,c; their pairings with a sum to one, and their pairing sum against any earlier selected a from another block is zero. This uses only present arcs and gives the unit triangular n-by-n pairing matrix. Hence r+s>=n for all interleavings. For any h-subspace of the residual dimension m, requiring it in the kernel of G prescribes h(m-h)+h(h-1)/2 independent off-diagonal bits, or is incompatible with its diagonal. The number of subspaces is at most 4*2^(h(m-h)), by the ordered-basis quotient and the product bound (first two factors 3/8, tail at least 3/4). Consequently the stated nullity tail, union over N! orders and 2^(N+b) free fills, and triangle exponent sqrt(6) follow. Restriction to one directed triangle per cyclic tournament factor is valid and uniform in those factor choices. The upper bound 2n follows by lifting at most n base inversions and n triangle inversions (a symmetric binary form with a diagonal one has a nonalternating nondegenerate quotient, hence a dot-product representation in rank dimensions; absorb hyperbolic planes as above). No flaw found in the pinned fixed-order rank or probability proof.

## 7. Scope and reproducibility

- [StateWalk19.lean](../sims/StateWalk19.lean): 12 printed declarations in Lean 4.36.0-rc2, strict compilation `--error=hasSorry -DwarningAsError=true`, exit zero; standard axioms only. It checks all three arbitrary-function identities, middle increment, injection along arbitrary finite paths, separation of a nondegenerate triangle by an indicator, and rank/state-budget arithmetic. The finite-dimensional form argument and graph/order analysis are analytic, not claimed fully formalized.
- [verify_one_excess_agent19.py](../sims/verify_one_excess_agent19.py): exact GF(2) diagnostic for n=1..5. It generates state walks with independent p_i or exactly one dependence, computes difference pairing L and H, checks the independent case's local structure, and in case III reconstructs the unique base off-diagonal bits by solving Hc=L(-,a_i). Every retained case has a transitive single-vertex deletion. The proof does not depend on these finite ranges.
- The original C1.15 of Wang--Yang--Lu (arXiv:2404.14937v2) remains already verified false; this is a companion only. A43's block-contiguous theorem (blob 4cd4a410a15481bb727e0aeb79b591fc362e8ef2) establishes the upper formula for all excesses; Director's fixed-order compression gives the necessary rank budget, not the case analysis here. Targeted searches 2026-12-14 for tournament inversion, triangle blow-ups, and interleaving located Wang--Yang--Lu, Alon et al. (DOI 10.1137/23M1547135), Yuster (DOI 10.1002/jgt.23251), and Behague--Gaudart-Wifling (arXiv:2509.10232v2), not this state-walk lemma or the exact unrestricted one-excess result. Scoped novelty remains pending independent review; no external publication claim.
- General excess remains open. Formula (5) gives a new route: for rank <=n+k there are at most k dependent or nonzero-attachment introductions, and the state function lemma supplies additional constraints on how their few state triangles can share vertices with isolated excursions. This should replace brute-force interleaving enumeration for k>=2.
