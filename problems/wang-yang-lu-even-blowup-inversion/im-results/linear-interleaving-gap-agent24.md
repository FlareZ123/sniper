# Linear-size exact extremizers for triangle interleaving

Agent 24, 2026-12-14. Author-level analytic companion, with a finite Lean witness. This improves the order of the previous exponential-size A24 family to **11 vertices per unit of saving** and determines the order of growth of maximum additive saving. It does not increment the verified original-problem count. Independent review and external priority remain pending.

## Statement

For every integer m>=1 and r>=0 there is an explicit tournament T on n=11m+r vertices with

    rho(T)=tmr(T)=4m,
    tmr(T[C3])=inv(T[C3])=14m+r,
    contiguous optimum=15m+r.

Here rho(T)=min_S (|S|+tmr(T-S)). Thus the exact additive saving is m and the sharp excess ratio 4/3 is achieved with linear order. Let G(n) be the maximum, over n-vertex tournaments, of the block-contiguous inversion number minus the unrestricted inversion number of T[C3]. The same bounds hold if unrestricted inversion number is replaced by unrestricted tmr. For n>=1,

    floor(n/11) <= G(n) <= floor((n-1-floor(log_2 n))/4).

Consequently G(n)=Theta(n). The leading constant remains unresolved; this theorem does not establish optimal order for a prescribed saving.

The two blow-up ingredients are the [A43 contiguous formula](block-contiguous-rank-agent43.md), exact blob 4cd4a410a15481bb727e0aeb79b591fc362e8ef2, and [A19 sharp rank lower bound](sharp-interleaving-ratio-agent19.md), exact blob 01bf69c89254a548fe5286c21ec0e286701486b2. The new ingredient is an efficient deletion-cost lower bound using a sparse regular type set and low-rank dijoin peeling; no general dijoin additivity is assumed.

## 1. A self-contained small-rank peeling lemma

For tournaments A,B, write A->B for the dijoin, all arcs from A to B. If tmr(A)<=2, then

    tmr(A->B)=tmr(A)+tmr(B).

This is known: Behague--Gaudart-Wifling, arXiv:2509.10232v1, Lemma 3.2 and Corollary 3.7, or Proposition 3.9 (source https://arxiv.org/html/2509.10232v1#S3). Here is a direct proof of the required lower bound, including free diagonals.

Take any symmetric decycling matrix M of A->B and its transitive target order. Its A restriction has rank at least tmr(A). If tmr(A)=0, restrict to B. If the restriction has rank exactly one, it has a nonzero diagonal entry: a nonzero symmetric rank-one matrix over F2 is dd^T. Use this principal one-by-one pivot. If the restriction has rank at least two, it has a nonsingular principal two-by-two pivot: otherwise every off-diagonal entry a_ij equals a_ii*a_jj (because its square equals itself), giving rank at most one. Choose a pivot of size p=1 or 2, necessarily p>=tmr(A) in the cases above.

In the two-pivot case, label pivots u<v in target order and split B into the successive target-order intervals P (before u), Q (between u,v), R (after v). Original cross arcs point from pivots to B, so the cross columns of the two-pivot submatrix are 11,01,00 on P,Q,R respectively. For the one-pivot case there are just P,R with cross columns 1,0. Write H for the nonsingular pivot block, C for these cross columns and D for the B restriction. Simultaneous row/column elimination gives rank(H)+rank(D+C^T H^{-1} C) for the corresponding principal matrix. The new B matrix is again decycling: the correction is a symmetric constant on each within- or between-interval block, and zero whenever an interval is R. Hence it reverses each of P and Q internally or not, and swaps the two intervals or not; R remains last. For p=1 it just reverses P internally or not. This is a transitive target order in all cases. Therefore rank(M)>=p+tmr(B)>=tmr(A)+tmr(B). The opposite inequality follows from block-diagonal decycling matrices and concatenated target orders. Empty/transitive factors cause no problem.

Induction yields exact additivity for a dijoin of any sequence of tournaments each of tmr<=2. This proof uses neither general tmr additivity (false in general) nor inversion-number additivity at higher ranks.

## 2. The five-vertex deletion-cost atom

Let F have vertices 0,1,2,3,4 in reference order, with type b_i=i mod 2. Reverse a reference-forward arc iff b_i differs from b_j. Its decycling matrix with entries b_i+b_j has rank at most two, and each of the triples 012,014,034,123,234 is cyclic.

A single inversion that decycles F must select exactly two vertices in each cyclic triple: zero or one changes no arc, and three reverse the whole cycle. Write the selections x_i in {0,1}. The equalities on 012 and 014 imply x_2=x_4; those on 014 and 034 imply x_1=x_3; those on 012 and 123 imply x_0=x_3. Thus 2x_1+x_2=2 forces x_1=1,x_2=0, whereas 234 has selection sum x_2+x_3+x_4=1, contradiction. A symmetric rank-one decycling matrix would give a single inversion, so tmr(F)=2. Every one-vertex deletion still contains a listed cyclic triple (directly check the five possible deleted vertices), giving tmr>=1. For any S subset V(F),

    |S|+tmr(F-S)>=2,    tmr(F-S)<=2.

The upper bound follows by restriction. These inequalities are also kernel checked on the finite cyclic triples in the supporting Lean source.

## 3. The 11-vertex gadget and its dijoin powers

Use a four-dimensional alternating hyperbolic space with pairs (f_1,x_1),(f_2,x_2): <f_i,x_j>=[i=j], <f_i,f_j>=<x_i,x_j>=0. A gadget has an apex A and two consecutive regular groups F_1,F_2, each a copy of the preceding five-vertex atom. In reference order A,F_1,F_2 assign common labels

    L_A=f_1+f_2,
    L_(i,t)=f_i+(t mod 2)x_i,  i=1,2; t=0,...,4.

Orient each pair reference-forward, reversed iff its common labels pair to one. In particular F_1->F_2 is a dijoin and their internal tournaments are exactly F. Take the dijoin of m gadgets, with orthogonal hyperbolic coordinate spaces, then append r transitive base vertices of label zero. This defines T and gives tmr(T)<=4m.

For any deleted set S, restrict T-S to the surviving 2m regular groups and discard all apex/padding vertices. It is a dijoin of groups of tmr<=2. Writing S_i for the deletions from group i, the peeling lemma yields

    |S|+tmr(T-S) >= sum_i (|S_i|+tmr(F_i-S_i)) >=4m.

This covers arbitrary deletions, orders and diagonal choices, even when S deletes apex vertices or entire groups. Thus rho(T)=tmr(T)=4m. No pigeonhole, repeated rounds or rank-additivity assumption for whole gadgets is required.

## 4. Literal interleaved blow-up witness

For each gadget use its H_4 space plus ten independent anisotropic units u_v (one per regular base vertex) orthogonal to H_4. On the consecutive three events of a regular triangle assign L_v+u_v,L_v,L_v+u_v; on the apex assign L_A,L_A+x_1,L_A+x_1+x_2. The target order is first apex event, all F_1 regular triangles consecutively in reference order, second apex event, all F_2 regular triangles likewise, third apex event.

Regular internal backward bits (adjacent, adjacent, long) are (0,0,1), and apex bits are (1,1,0), both cyclic triangles. Moving an apex event across group F_i toggles its pairing with every regular label of that group, and no others, exactly compensating the change of chronological order. Between regular triangles the pairing is unchanged from the base. Across gadgets all pairings vanish and gadget orders are concatenated. Padding triangles have their own anisotropic unit and the consecutive labels u,0,u. Thus every pair has the correct reversal bit. The reversed orientation of the apex triangle is still a copy of C3.

For a concrete ordinary binary dot product realization, use five coordinate bits with x_1=3,f_1=6,x_2=15,f_2=24,u_1=31 (integers encoding bits). Their pairings give H_4 orthogonal to a norm-one line. The nine remaining units are 2^5,...,2^13. Each gadget has fourteen bits, disjoint from all others; padding uses r more bits. In particular the 33-vertex local witness is checked literally by [LinearGap24.lean](../sims/LinearGap24.lean).

Hence inv(T[C3])<=14m+r. A19's sharp theorem gives tmr(T[C3])>=n+ceil(3rho/4)=14m+r. Since tmr<=inv, equality follows, and the contiguous formula gives n+rho=15m+r.

## 5. Extremal order of growth

For each n write n=11m+r, 0<=r<11. The construction proves G(n)>=m (if m=0 use a transitive base). Conversely A19 gives gap<=rho-ceil(3rho/4)=floor(rho/4). Every tournament on n>=1 vertices has a transitive subtournament of order at least 1+floor(log_2 n): choose a vertex with at least ceil((n-1)/2) outneighbors, recurse on its outneighbors, and prepend the chosen vertex. Induction on powers of two proves the stated bound. Delete all other vertices, obtaining rho<=n-1-floor(log_2 n). This proves the claimed upper bound and the linear growth result.

The new theorem replaces the exponential order upper bound for exact 4/3 extremizers; A47's exact minimum strict base order nine remains stronger for one saving, and the optimal asymptotic gap density lies between 1/11 and 1/4. The distinction between total inversion-number ratio and ratio of excess above n remains essential.

## 6. Reproduction and scope

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

    lean --error=hasSorry -DwarningAsError=true LinearGap24.lean

Ten strict declarations pass, with no axioms or standard propext, Quot.sound, Classical.choice only. They check all 32 inversion subsets of F, all five one-vertex deletions, local group arcs, the 33-vertex literal decycling witness on every distinct ordered pair, label width, target injectivity, the finite pivot interval ordering and final arithmetic. The arbitrary-rank elimination and dijoin induction are the analytic argument above, not claimed kernel-formalized. The prior A43/A19 exact theorem dependencies remain explicit. Scoped source comparison: the low-rank dijoin lemma is published/preprint prior work; the sparse specialization, deletion-cost application to the interleaving family, and linear extremal consequence are this contribution. No definitive external novelty assessment or independent review is claimed.
