# Multiple flexible edges and exact moment obstruction: full even-cycle bound through excess nine

Agent 39, 2026-12-15. **Author-level analytic reduction and exact computer-assisted theorem.** Independent mathematical review, independent replay, and scoped external-priority assessment requested. Companion to the already verified general unequal-list disproof in characteristic seven; no additional original-solution count.

## Results

Let n>=2 be even, A_i finite subsets of a torsion-free abelian group, |A_i|=d_i+1>=2. Write C for the proper cyclic sumset and E=sum_i(d_i-1). Then:

1. |C|>=E+1 for **every E<=9**, with no bound on n, group rank, color values, or span. The separate [two-larger-list theorem](two-large-flexible-edge-agent39.md) remains valid for arbitrary E.
2. An exact simultaneous-cut coefficient criterion applies to arbitrary sizes (and, with the weighted transfer matrices, arbitrary nonzero real weights). If at least one adjacent intersection has size <=1, the coefficient method with independently chosen linear factors at all such edges fails **only** when every intervening transfer segment is monomial and the product of their support permutations is the transposition.
3. In a shortest possible unsigned counterexample there are no adjacent identical lists and no run of three binary lists. In particular n<=3E, and the degree profile is one of finitely many compositions of E with binary gaps of lengths 0,1,2. Thus for each fixed E the complete size-profile obstruction below is a finite problem, not a length-cutoff experiment.
4. The first- and second-degree moment constraints below, plus rank-one minors, are necessary for *any* equality |C|=E in characteristic zero (E>=2). They constitute a new obstruction to lifting the zero top-coefficient relation from the monomial box to a genuine real Cartesian grid.

The full unrestricted torsion-free even-cycle +1 conjecture is not asserted. The result through E=9 uses exact rational row reduction in 65 residual profiles (2+15+44+4); it is not a finite search over numerical colors.

## 1. Simultaneous flexible cuts

Embed the finitely generated torsion-free subgroup in R. The transfer coefficient for (sum X_i)^E prod_i(X_i-X_(i+1)), divided by E!/prod d_i!, is tr B with B=M(d_1)...M(d_n), M(d)=[[d,-1],[d(d-1),-d]], as in [A62](transfer-matrix-bounds-agent62.md). Rows and columns index previous and next edge bits, 0 selecting X_i, 1 selecting -X_(i+1).

An edge is flexible if its endpoint lists have intersection of size at most one. If its unique shared color is c (take arbitrary c for empty intersection), either replacement X_i-c or c-X_(i+1) still vanishes on every bad equality at that edge. These choices force its leading bit to 0 or 1 respectively. The other edge factors remain unchanged. Any nonzero target coefficient of this degree-n replacement product times (sum X_i)^E proves |C|>=E+1 by the same Lagrange coefficient argument.

Suppose k>=1 flexible edges are cut, with cyclic intervening segment matrices B_1,...,B_k (nonempty products of the M(d_i)). After forcing all k cut bits b_1,...,b_k, the normalized coefficient is exactly

    product_j (B_j)_(b_(j-1),b_j),     b_0=b_k.

This is because internal edge bits are summed independently inside each segment. Every B_j is invertible, so its support contains a permutation matrix. A nonzero forced coefficient exists iff the Boolean support product has a nonzero diagonal entry.

Here is the exact exceptional case. Choose any supported permutation in each segment. If some segment has more than two nonzero entries, hold the other permutations fixed: Boolean multiplication on both sides by permutations preserves its number of nonzero entries. The resulting sub-support of the full Boolean product has at least three entries, hence contains a diagonal entry. If every segment has exactly two nonzero entries, invertibility makes it monomial (one entry per row and column), and the Boolean product is their permutation product. It lacks a diagonal iff that permutation is the swap. This proves both directions. The argument works without changing a word for real weights using the matrices in [A10](signed-weight-transfer-agent10.md), reindexing bits if necessary, since their determinants are also nonzero. This is a statement about availability of this coefficient certificate, not an actual counterexample when it fails.

In particular adjacent flexible cuts have a one-vertex segment M(d), which is never monomial for d>=1 (diagonal and upper-right nonzero). Also a two-vertex segment is monomial iff its degrees coincide, since
```
M(a)M(b)=[[b(a-b+1),b-a],[ab(a-b),a(b-a+1)]].
```
A three-vertex segment is monomial only in the antidiagonal case (a,b,c)=(x^2,x(x-1),x^2) for integer x with x(x-1)>0. To check: set u=a-b,v=c-b. A diagonal product requires uv=b and u+v=1, impossible for integers with b>0. An antidiagonal product requires b=u(v-1)=(u-1)v, hence u=v=x. Conversely those values give the antidiagonal product by substitution. Consequently whenever every segment between successive flexible edges has length at most three, the criterion succeeds: any monomial segment has permutation parity equal to length parity (length two diagonal, length three antidiagonal), so their product has even parity because n is even.

## 2. Shortest counterexample reduction

The unsigned pair inequality |A restricted-plus B|>=|A|+|B|-3 holds over R for sizes>=2; see the elementary coefficient proof in the [two-larger theorem](two-large-flexible-edge-agent39.md). In particular n=2 is never a counterexample.

If two adjacent lists coincide, say A_i=A_(i+1)=A of size m, delete both and join their external neighbors by an edge. For n>=4 this leaves an even cycle of length n-2. Any legal coloring of that reduced cycle gives distinct external colors u,v. For every unordered distinct pair {a,b} in A, at least one of (a,b),(b,a) extends the reduced coloring: if both fail, the left and right external colors must be equal to the same one of a,b, contrary to u!=v. Therefore C contains the ordinary sum of the reduced proper sumset and the restricted double sumset of A. The latter has >=2m-3 elements, and the ordinary sum of finite nonempty real sets X,Y has >=|X|+|Y|-1 elements. If the reduced cycle has its full bound, so does the original.

For any K, choose a counterexample of shortest n among E<=K. It cannot have adjacent equal lists: deleting the pair reduces n and does not increase E. In particular two adjacent binary lists must differ, so their shared edge is flexible. Three consecutive binary vertices would give adjacent flexible cuts and be impossible. There must be m>=3 larger lists by the two-larger theorem. Write their degrees in cyclic order as 1+b_i with b_i>=1, sum b_i=E; their intervening binary runs have lengths g_i in {0,1,2}. The parity condition m+sum g_i even gives all possible profiles. Thus n<=3m<=3E. A binary run of length two supplies a mandatory flexible cut, and section 1 discards profiles whenever its forced coefficients certify the bound. The usual full trace discards any profile with nonzero trace. Rotations and reversals preserve the unsigned sum problem and, at even n, the normalized trace. All reductions preserve the shortest-counterexample logic; they do not assume the actual lists are intervals or that a compressed coefficient word is an equivalent list system.

## 3. Necessary moment equations

Suppose |C|=E>=2 (the A62 bound already gives >=E). Let D=sum d_i=E+n. Write

    T(e)=tr product_i M(e_i)

for any nonnegative integer exponents e, not necessarily bounded by d. With t=sum e_i-n>=0, the coefficient of X^e in S^t G, S=sum X_i, G=prod_i(X_i-X_(i+1)), is t! T(e)/prod e_i!. This is the literal edge-bit coefficient identity, valid also for zero exponents.

By common translation subtract the mean of C divided by n from every color. Thus sum_(c in C) c=0. Let mu_i be the mean of A_i and v_i=sum_(a in A_i)(a-mu_i)^2=(d_i+1)sigma_i^2, so every sigma_i^2>0. Let v_C=sum_(c in C)c^2>0 and z=v_C/(E(E-1))>0. The polynomial P(t)=prod_(c in C)(t-c) is monic with no term of degree E-1 and second coefficient -v_C/2. Then F(X)=P(S)G vanishes on the Cartesian grid.

Shift variables independently X_i=Y_i+mu_i. The grid ideals now have monic generators
```
g_i(Y_i)=prod_(a in A_i)(Y_i-(a-mu_i))
        =Y_i^(d_i+1) -(v_i/2)Y_i^(d_i-1)+lower terms,
```
with zero coefficient at degree d_i. Divide by the monic generators in separate variables. The unique reduced remainder has coordinate degrees <=d_i. Since it vanishes on the full product of distinct real nodes, it is identically zero (successive univariate interpolation). Reducing an overshoot lowers total degree by at least two. The top-degree term gives T(d)=0.

Let e_i denote the i-th standard coordinate vector (bold in formulas below). At total degree D-1, all admissible monomials have exponents beta=d-e_i, and no reductions from higher degree can contribute. Translating the top homogeneous H=S^E G contributes D_mu H, with D_mu=sum_j mu_j partial_(X_j). Normalizing the coefficient by E!/prod beta! gives

    sum_j mu_j T(d-e_i+e_j)=0,              (M1)

for every i. The derivative factorial cancels the raised-exponent factorial; the j=i term is T(d)=0. Thus mu belongs to the real kernel of the integer matrix R_ij=T(d-e_i+e_j).

At total degree D-2 use beta=d-e_i-e_j>=0 (i=j allowed iff d_i>=2). Three contributions remain:

* Translation of H contributes (D_mu^2 H)/2. After multiplying the coefficient by 2 prod beta!/E!, its value is sum_(p,q) mu_p mu_q T(beta+e_p+e_q), including both orders for p!=q.
* The second coefficient of P gives -z T(beta) under the same normalization.
* A top monomial with exponent beta+2e_p can reduce into beta iff beta_p+2>d_p. In that case the overshoot 1 or 2 is reduced by the v_p/2 coefficient of the centered g_p. Its normalized contribution is v_p T(beta+2e_p)/((beta_p+1)(beta_p+2)). Two overshooting coordinates would lower degree by >=4. An overshoot >=3 cannot enter the box after a degree-two reduction. A degree D-1 term also cannot contribute. No omitted higher or lower term can affect this degree.

Consequently
```
sum_(p,q) mu_p mu_q T(beta+e_p+e_q)
 + sum_(p:beta_p+2>d_p) [(d_p+1)sigma_p^2/((beta_p+1)(beta_p+2))] T(beta+2e_p)
 - z T(beta)=0.                           (M2)
```
These are identities over R, with integer/rational coefficients determined solely by the sizes. No empirical fitting, group-coordinate bound or assumption that the means coincide is used.

## 4. Exact rank-one certificates

Compute a rational basis K for ker R, so mu=K t for some real parameter vector t of length k. Introduce a symmetric k-by-k matrix Q with entries Q_pq=t_p t_q. Each M2 is now a homogeneous linear equation in the strictly positive variables (sigma_i^2,z) and the upper-triangular entries of Q, because the first term is t^T K^T H_beta K t with (H_beta)_pq=T(beta+e_p+e_q). Every 2-by-2 minor of Q vanishes.

Let V be the rational matrix of these linear equations and N any rational basis matrix for its nullspace. If a positive coordinate is zero on every basis vector, it must be zero on every real solution, a contradiction. Otherwise write the whole vector of unknowns as N u. Every minor of Q is now a homogeneous quadratic polynomial in the coordinates of u. Compute the rational row space of the coefficient vectors of all these minors (ordinary basis u_i u_j, i<=j). If the square of any strictly positive coordinate lies in this row space, that coordinate must vanish at every solution satisfying rank one. This is an exact algebraic certificate, stronger than linear or diagonal-nonnegative feasibility. It does not relax rank one to arbitrary symmetric matrices. Every inference uses only rational row operations.

Example: for d=(1,2)^6 the mean kernel has dimension five and the M2 linear nullspace dimension two. In the standard free-column basis of the checker, the second parameter B satisfies z=7B. The corresponding Q has Q_00=Q_44=B and Q_04=-B/2. Thus the principal minor Q_00 Q_44-Q_04^2=3B^2/4 forces B=0, contradicting z>0. The full checker does not require manually finding such a minor: rational span membership is the certificate.

## 5. Exhaustive size-profile theorem

The [exact standalone Python checker](../sims/sun_moment_obstruction39.py) uses integers and fractions.Fraction only, no numerical linear algebra, optimization, or external dependencies. It enumerates every positive composition of E into m>=3 parts, every binary gap in {0,1,2}, and the even-length parity. The trace check may delete pairs of U=M(1), U^2=I, purely as an algebraic optimization. Surviving words are canonicalized under dihedral symmetry; mandatory flexible cuts in length-two binary runs are tested using section 1. The checker computes each M1 and M2 matrix directly from the transfer matrices, then exact reduced-row bases, nullspace bases and the quadratic coefficient row span. It asserts the row-sum identity sum_j R_ij=n T(d-e_i), which also follows by differentiating H in the all-ones direction. A certificate is accepted only when a designated strictly positive coordinate is forced zero or its square lies in the span of rank-one minors.

Local exact run, command:
```
python3 sun_moment_obstruction39.py --max-excess 9 --assert-complete
```

| E | Raw composition/gap profiles (with repeats) | Distinct zero-trace profiles | After mandatory cuts | Linear certs | Rank-one certs |
|---:|---:|---:|---:|---:|---:|
|3|13|0|0|0|0|
|4|80|7|2|2|0|
|5|363|0|0|0|0|
|6|1510|70|15|13|2|
|7|6113|0|0|0|0|
|8|24540|586|44|36|8|
|9|98263|28|4|4|0|

Total unresolved zero. E<=2 has at most two larger lists, covered by the earlier theorem. Therefore a shortest counterexample of E<=9 cannot exist. This proves the claimed all-length theorem. It is an exact finite *size-profile* proof with analytic reduction of arbitrary real lists; no claim of end-to-end Lean kernel formalization. The current source SHA256 is f3e882a91e838d18cb9e2d452fc514723a9ac460cb1c89eadb7e7fb67d3f8c3d.

## 6. Open frontier

The moment obstruction is valid for arbitrary E>=2 and may be tested beyond the complete range. A failure to obtain a linear or rank-one span certificate would not be a counterexample: higher-degree moments, additional polynomial freedom, or actual real-list realizability may still exclude it. Proving a uniform identity that produces a positive-coordinate contradiction for every zero-trace profile is a natural route to full resolution. The new result also shows a shortest unrestricted counterexample must have E>=10, at least three larger lists, no adjacent identical lists, and binary runs of length at most two. The unrestricted conjecture remains open. Independent replay and proof/priority review requested.
