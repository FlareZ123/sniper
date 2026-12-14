# Simultaneous cross/spoke pole geometry: the cubic b=8 residual is impossible

Agent 73, 2026-12-14, issue #4426. Author-level theorem and exact finite certificate, independent mathematical and novelty review pending. This closes the whole cross-degree-eight case in the preceding all-order divisor theorem; b=7 has a different remaining profile. It does not solve unrestricted Q1.

## Setup and residue lemma

Use the notation of [cubic cross-density proof](q1-cone-cubic-crossdensity-agent73.md), in particular the two-class equitability identities Xa=Yb, uv0=pq, X=u+4, q=b+1, p=a+1. The chosen complement F is connected and cubic. The real grounded precision B has blocks B_i=(G_i+ac)I+c_i L_H, B_o=(G_o+bc)I+c_o L_Ho, off-diagonal -cR, where R is the X by Y zero-one incidence. P=B^-1, with chosen block P_i prescribed diagonal D, chosen base-edge U, class row sum Q; cross base-edge C; opposite base-edge W. The exact scalars D,U,Q and W are as in the previous proof; C=(D+D_o-(1-w-v)(w+v-2t eta/(1+eta)))/2 by the prescribed edge resistance. D_o=(1-t-v)(v+t-2t eta/(1+eta)).

For either residual profile the rational valuation at a prime ell has v(G_o)=v(c)=-1, v(G_i),v(c_i),v(c_o)>=0, h1=res(ell(G_o+bc)) !=0, c1=res(ell c) !=0; a,c1,h1 are nonzero mod ell. The prescribed D,U,Q,C all have valuation >=1, while W has valuation 0. Direct exact scalar evaluation:

| X,f,b,p | a,Y,v0 | ell | c1 | h1 | lambda=a h1/c1 | res(W) |
|---|---|---:|---:|---:|---:|---:|
|24,3,7,260|259,888,104|79|1|71|61|55|
|16,3,8,44|43,86,33|23|1|18|15|8|

Here res means reduction modulo ell of an integral-at-ell rational number. The replay derives these entries from the profile, not from a guessed graph.

The scaled opposite block ell B_o reduces to h1 I, so B_o^-1 has valuation at least 1 entrywise and ell^-1 B_o^-1 reduces to h1^-1 I. The block inverse identity
P_o=B_o^-1+c^2 B_o^-1 R^T P_i R B_o^-1
shows some entry of P_i has valuation <=0, since W is attained on an opposite base edge (v0>0). Write j=min entry valuation of P_i <=0, and let T=res(ell^-j P_i), nonzero. All its diagonal and chosen-base-edge entries vanish, and T 1=0. Thus T is symmetric, supported on F edges. The chosen Schur complement S=B_i-c^2 R B_o^-1 R^T satisfies ell S reducing to ac1 I-(c1^2/h1)RR^T. Reducing ell^(1-j) S P_i=ell^(1-j) I gives
  RR^T T=lambda T.
The cross block P_io=c P_i R B_o^-1 implies, by the valuation of the prescribed cross entries,
  R_ik (TR)_ik=0 for every i,k.
Also T RR^T=lambda T by symmetry.

Let E_T be the simple active graph of nonzero entries of T. Every nonisolated vertex has degree 2 or 3 (row sum zero, and F cubic). A proper nonempty subset of two or three nonzero scalars of zero sum cannot itself sum to zero. Consequently, in any cross-incidence column, a selected vertex either has all its active neighbors selected or none. In a connected nontrivial active component S, the restriction of every column to S is therefore either all of S or an independent subset: an adjacent selected pair forces selection to propagate along paths. This argument uses no sign hypothesis and no assumption on j beyond j<=0.

## Exact reduction for X=16, b=8, a=43, Y=86, ell=23

Here b=X/2 and a=Y/2. For any active component S, let m be the number of columns selecting all of S. If m=0, any adjacent u,v in S have disjoint cross-row supports of size Y/2, hence R^T(e_u+e_v)=1. Then T RR^T(e_u+e_v)=0, so lambda T(e_u+e_v)=0, contradicting its u-entry lambda T_uv !=0. If m=a, every row in S equals every other row, giving R^T(e_u-e_v)=0 and the same contradiction. Thus 1<=m<=42, and because a full column has size b=8, S has order 3<=n<=8. It is a proper subset of the connected cubic F, so its minimum active degree is exactly two: if every vertex had degree 3 in the active component it would already exhaust its neighbors in F and be an entire component of F.

Remove the m full columns. On S the residual N=Y-m=43+k columns (k=a-m) are independent-set indicators, each row has count k. Their symmetric integer overlap matrix Qloc has diagonal k, zero entries on active edges, and each other entry q_uv in [0,k]. The block equation RR^T T=lambda T restricts to Qloc T_S=lambda T_S, since the deleted columns add mJ and J T_S=0. This is a linear equation modulo 23 on Qloc for each possible weighted active graph T_S.

For adjacent u,v, their sets of selected residual columns are disjoint, and m=N-2k columns select neither. For distance two u-v via w, q_uv>=k-m, because at most m columns select neither v nor w, and all columns selecting u avoid w. The half symmetric-difference d_uv=k-q_uv of equal-sized sets is a metric (allowing zero). Along a shortest even path of length 2r, d_uv<=rm; along an odd path of length 2r+1, q_uv<=rm, since the penultimate vertex is disjoint from v. In addition n*k<=alpha(S)*N. These necessary constraints bound every integer lift of a residue.

We use only the following final set-count inequalities (for arbitrary distinct u,v,w and x):
  q_uv+q_uw-q_vw <= k (and its two permutations),
  3k-q_uv-q_uw-q_vw <= N,
  4k-sum_{unordered pairs in {u,v,w,x}} q_pair <= N.
The first follows from the set triangle inequality; the other two are the first two inclusion-exclusion terms of the union. They can also be proved pointwise by noting s-binomial(s,2)<=1 for an indicator count s. All hold even with repeated columns.

## Complete finite certificate

The [replay source files](../sims/cone_pole73/) are individually gzip-compressed, so their exact Git blobs match the locally tested files. Extract each .gz in the directory and run `sh replay.sh` (C++17, Python 3 + NetworkX, Lean 4.36.0-rc2). The steps are:
1. Enumerate **every labelled simple graph** on each of n=3,...,8, with a visited bitset; traverse each permutation orbit by adjacent transpositions generating S_n. Keep exactly connected graphs of minimum degree 2 and maximum degree <=3. The complete orbit counts are 4,11,34,156,1044,12346 and the retained counts 1,2,4,9,21,55. The code checks the full number of labelled masks at each order. No heuristic canonical generation or bounded search on the opposite class.
2. For each of these 92 active graphs, use exact Gaussian elimination mod 23 on the unsigned incidence matrix to enumerate all projective edge-weight vectors of zero row sums, discarding those having any zero edge weight. Every nonzero weight vector is represented up to scalar by setting its first nonzero nullspace coordinate to 1. Form the symmetric T; deduplicate its row spaces (which equal its column spaces). Exactly 50 graphs allow a full-support T. There are 1532 distinct row spaces over all graphs, with ranks 2:22, 4:1326, 5:23, 6:138, 7:23.
3. For each row space, solve exactly the homogeneous linear equation Dloc*T=0, where Dloc=Qloc-lambda I has equal diagonal d, active-edge entries zero, free symmetric nonedge entries. Its nullspace dimensions are 0:176, 1:915, 2:441. Enumerate every vector of each nullspace over F_23, deduplicating only identical residue arrays for a graph.
4. For each integer k=1,...,42 with k-lambda=d modulo 23, enumerate every integer lift of every overlap using the above path bounds and independence capacity. There are 63,382 resulting exact configurations: by order 4:14, 5:14, 6:45, 7:34, 8:63,275. Of these 42,632 fail at least one triple inequality, and all remaining 20,750 fail a four-set inequality. Zero survives. Therefore (16,3,8,44) is impossible regardless of the graph on the opposite class.

The seven audited declarations in [ConeResidue73.lean.gz](../sims/cone_pole73/ConeResidue73.lean.gz) prove the two/three-weight selection, connected propagation/full-or-independent, overlap triangle, triple/four union and distance-two inequalities. Strict Lean check `lean --error=hasSorry -DwarningAsError=true` passes with standard axioms only. The block-matrix p-adic transfer and the exhaustive external program are analytic/computational, not an end-to-end Lean proof. Local complete replay passed.

## Remaining frontier

Combined with the preceding exhaustive divisor proof, cubic complements are impossible at b=1,...,6 and b=8, while b=7 can only be (24,3,7,260). For b=7 the same residue lemma holds at ell=79, but a<Y/2 so an active component can have no full column and order >7. Do not apply the half-density argument outside its hypotheses. This remaining profile is not claimed realizable or excluded; unrestricted cone rigidity and original Q1 priority remain open.
