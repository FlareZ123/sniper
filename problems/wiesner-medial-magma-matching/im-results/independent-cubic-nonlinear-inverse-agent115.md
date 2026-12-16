# Nonlinear near-maximal inverse theorem for the independent-cubic outer family

Agent 115, issue [#4313](https://github.com/FlareZ123/sniper/issues/4313), 2026-12-12. Author-level analytic result, independent review requested. Extends [the independent-cubic parameter rigidity theorem](independent-cubic-rigidity-agent115.md), especially its Fourier stability and forbidden-hyperplane conclusions. No new universal coefficient or original-problem count.

## Theorem

Let K=GF(q), q=3^k tending to infinity. In the independent-cubic setting of the preceding paper let X be an **arbitrary** set of outer parameters (u,v,s,t) in K^4, with N=|X|=(1+o(1))q^3. Each off-diagonal AA entry must be a common finite graph label (i,x,u+v*x+w_i*x^3), w_0=s,w_1=t, or one of h=o(q^2) auxiliary labels. The maximum row-multiset overlap satisfies R=O(q^2). No additivity of X or mediality is assumed in this theorem.

Then there is a permutation pi:K->K such that

    |X symmetric_difference { (u,v,s,pi(s)): u,v,s in K }|=o(q^3),

and, writing chi for quadratic character,

    chi(pi(s)-pi(s'))=-chi(s-s')

for all but o(q^2) ordered distinct coefficient pairs (s,s'). In particular, arbitrary near-maximal outer families are close to a product of two free coordinates and an approximate character-reversing permutation. Approximate reversal is a pairwise statement; we do NOT infer proximity to a Frobenius twist.

Moreover, in the **exact** case N=q^3, with no bad differences as defined in the preceding paper, if the number of auxiliary AA entries in every row is o(N) uniformly, then for all sufficiently large q the conclusion is exact:

    X={(u,v,s,c*s^(3^j)+d):u,v,s in K},

where c is nonsquare, d in K, and 0<=j<k. This uses the exact Carlitz-McConnel theorem, not an unproved stability version. The hypothesis on uniform auxiliary counts holds, for example, for assignments in which auxiliaries are used only for the pure-intercept differences and the diagonal.

## 1. Uniform upper bound on duplicate graph fibres

Use off-diagonal AA counts throughout, so that arbitrary diagonals cause no problems. The preceding paper gives total auxiliary mass o(N^2), bad ordered pair count o(N^2), and uniform o(q^3) bounds on the number of points of X in any forbidden affine K-hyperplane. In particular every slice u=u0 or v=v0 contains o(N) points, uniformly: otherwise apply its Theorem B to the offending positive-density subsequence, restricting the table to those rows and columns. The overlap bound and auxiliary palette hypothesis survive restriction.

Call a row good if its auxiliary count is at most delta_q N, where delta_q->0 is chosen slowly enough that the number b of nongood rows is o(N). Such a choice follows by Markov from total auxiliary mass. For the exact case with uniform auxiliary counts, take every row good.

We claim that for every sufficiently large q, every branch-0 or branch-1 identical-graph fibre contains at most 0.7q good rows. For branch 0, fix (u0,v0,s0) and let G be its set of good rows, r=|G|<=q. Suppose r>0.7q. For any b' in X with both u'!=u0 and v'!=v0, as the fourth coordinate ranges over all q possibilities, precisely q/3 possibilities give a missing branch-1 graph intersection. Indeed for nonzero differences U,V, write the singular fourth coefficient difference as -V*z^2, z!=0. The missing condition is Tr(z*U/V)!=0, satisfied by 2q/3 z; z and -z give the same coefficient. Thus at least r-2q/3>q/30 of the actual rows of G have no branch-1 common label with b'. There are (1-o(1))N such b' uniformly by the slice bound. The good-row auxiliary allowance removes at most r*delta_q*N of the resulting ordered AA entries. Therefore the total finite branch-0 mass M_G in the rows of G is Omega(qN).

For each x in K let n_x count the outer points b' whose branch-0 value at x equals the common value for G. The off-diagonal count c_a(x) of the corresponding branch-0 label in any row a of G is at most n_x. Every point with a distinct branch-0 graph can agree in at most three positions (nonzero polynomial of degree <=3), and at most q points have the identical graph. Hence sum_x n_x<=3N+q^2. For n_x>0 the inequality min(c_a(x),c_{a'}(x))>=c_a(x)c_{a'}(x)/n_x holds. Summing over ordered distinct a,a' and using weighted Cauchy yields

    R*r*(r-1) >= sum_x ((sum_a c_a(x))^2/n_x - sum_a c_a(x))
               >= M_G^2/(3N+q^2)-M_G.

The right hand side is Omega(q^2 N) and r<=q. This would give R=Omega(N), contradicting R=O(q^2). Exchange the branches for the other claim. The proof is uniform over all fibres and does not require bad differences to be absent.

## 2. Robust sparse binary-matrix lemma

For a q-by-q binary matrix M define Dens(M)=q times the number of its rows and columns containing >0.9q ones (count both orientations). Suppose N0 is a binary reference matrix with at most q^2/1600 ones, and M-N0 agrees within 1/8 with a real row-plus-column function r_i+c_j at all but e cells. Then

    # additions (M=1,N0=0) <= 1600 e + Dens(M).             (5)

Proof: if e>=q^2/1600 the bound is immediate. Otherwise consider an addition at an accurate cell (i,j). If neither its row nor its column is dense and each contains fewer than q/20 inaccurate cells, there are at least q/20 choices of j' with M(i,j')=0 and that cell accurate, and likewise q/20 choices of i' with M(i',j)=0 and accurate. Among their Cartesian product, at least one (i',j') has N0(i',j')=0 and is accurate, since the total excluded size from N0 and the inaccurate cells is at most q^2/800, smaller than q^2/400. The integer difference matrix F=M-N0 satisfies

    F(i,j)+F(i',j')-F(i,j')-F(i',j)>=1,

whereas its row-plus-column approximant has zero rectangle defect, and the four errors bound the absolute defect by 4/8=1/2. Contradiction. Thus every addition is inaccurate, belongs to a dense row or column, or belongs to a row or column with at least q/20 inaccurate cells. The latter rows and columns cover at most 40e cells, so (5) follows (with ample constant). The zero-error, zero-density case gives no additions.

We also use the following reference selection. In a collection of m binary matrices with associated nonnegative error counts e_j and masses m_j, fix 0<eta<1 and select an index of minimum mass among those with error <=(sum e_j)/(eta*m). There are at least (1-eta)m eligible indices by Markov. The reference mass is at most (sum m_j)/((1-eta)m), and m times its error at most (sum e_j)/eta. For every eligible matrix deletions relative to the reference are at most additions (by minimality). For all excluded matrices together deletions are at most eta*m times reference mass. Thus if each difference has a row-plus-column approximation with inaccuracies bounded by the union of the two individual error sets, if the reference is sparse enough for (5), and if

    sum_j e_j / eta + sum_j Dens(M_j) = o(total mass scale),
    eta*sum_j m_j = o(total mass scale),

then total symmetric difference from the repeated reference is o(total mass scale). These estimates also sum across any number of separate collections, using the same eta. In the exact zero-error case select a minimum-mass reference among ALL indices (no excluded indices).

## 3. Fourier concentration implies the product shape

Put f=1_X. Theorem A of the preceding paper gives squared normalized Fourier mass o(1/q) outside the good normal cone. Its exact normal classification has two essential consequences: good frequencies with nonzero u-coordinate have at least one of the s,t coordinates zero; good frequencies with zero u-coordinate have at least one of v,s,t zero. The same holds for the zero frequency in the second assertion.

Write g(v,s,t)=E_u f(u,v,s,t). Decomposing the good nonzero-u frequencies according to their vanishing coordinate gives real functions H(u,v,s), J(u,v,t), with

    f(u,v,s,t)=g(v,s,t)+H(u,v,s)+J(u,v,t)+E(u,v,s,t),
    sum E^2=o(q^3).                                      (6)

Indeed project to the good nonzero-u frequencies and use Parseval, splitting into disjoint conjugation-invariant sets for the two functions. Similarly the u-average satisfies

    g(v,s,t)=P(v,s)+Q(v,t)+L(s,t)+E'(v,s,t),
    sum (E')^2=o(q^2).                                    (7)

These errors are exactly zero in the bad-free N=q^3 case. No approximation in Fourier coefficients on the good cone is needed.

For each fixed v, form the q binary matrices M_u(s,t)=f(u,v,s,t). By (6), the difference M_u-M_{u'} is approximated by a row-plus-column function with error at most 1/8 wherever both individual E errors have magnitude <=1/16. Their total individual inaccurate-cell count over all v,u is o(q^3) by (6). From Section 1 each dense row or column of M_u contains >0.2q nongood ones. Summed over the disjoint matrices and both orientations, sum Dens(M_u)<=10b=o(q^3).

Use reference selection separately for each v, taking eta->0 slowly enough that the global error count divided by eta is o(q^3). Each reference has o(q^2) ones uniformly, since the v-slice has o(q^3) ones and the reference mass is at most the average divided by 1-eta. Apply (5) and the reference selection bound. With P0 the set of ones of the reference matrices indexed by v, we obtain

    |X symmetric_difference (K_u x P0)|=o(q^3),
    sum_{v,s,t}|g(v,s,t)-1_{P0}(v,s,t)|=o(q^2).            (8)

The second follows by averaging the first. In particular if M_v(s,t)=1_{g(v,s,t)>=1/2}, then sum |M_v-g|=o(q^2) and sum |M_v-g|^2=o(q^2) (pointwise rounding minimizes distance to {0,1}). Also sum |M_v|=(1+o(1))q^2.

Now apply (5) to the collection of q matrices M_v. By (7) each difference has a row-plus-column approximant, with individual errors E'+(M_v-g); their total squared sum is o(q^2), so again the inaccurate-cell count for threshold 1/16 is o(q^2). We check the density cost. If a row of M_v contains >0.9q ones and its corresponding row of g sums to <0.8q, at least 0.1q of rounding error is present. Otherwise the X occupancy of the corresponding (v,s) fibre over u,t is at least 0.8q^2, while good occupancy is at most 0.7q^2 by Section 1, applied for every u. Such a dense row costs >=0.1q^2 nongood rows of X. These (v,s) fibres are disjoint, and the same accounting works for (v,t) columns. Therefore sum_v Dens(M_v)=o(q^2), using (8) and b=o(q^3). The selected reference has O(q) ones, since sum |M_v|~q^2. With eta chosen slowly enough, reference selection and (5) now give a subset T of K^2 such that

    sum_{v,s,t}|M_v(s,t)-1_T(s,t)|=o(q^2),
    |T|=(1+o(1))q.

Combining this with rounding and (8) proves

    |X symmetric_difference (K_u x K_v x T)|=o(q^3).      (9)

Indeed mismatch with the binary product equals q times the L1 mismatch of its indicator with g.

In the exact case with all rows good, no matrix M_u has a dense row or column; (6) has E=0. Minimum-mass references and (5) give no additions and hence no deletions: f is independent of u exactly. Thus g is already binary. No M_v has a dense row or column either, since otherwise the identical u fibres would violate the good-row cap. Equation (7) is exact. A second minimum-mass reference gives exact independence of v, with |T|=q. This argument handles arbitrary nonlinear X without assuming it is a subspace.

## 4. The coefficient set is almost a character-reversing permutation

From (9) and the nongood-row bound select T0 subset T, |T0|=q-o(q), so that for each t0 in T0 at least (1-o(1))q^2 points of K^2 x {t0} belong to X and are good, uniformly. This follows by Markov with a vanishing threshold. Call a pair of distinct coefficients incompatible if both coordinate differences d0,d1 are nonzero and d0/d1 is square.

For each ordered incompatible pair there are at least (q-1)/2 choices of nonzero difference V for which both branch polynomials are singular, and for each at least q/3 values of U outside both image kernels, by the trace criterion of the preceding paper. For each such (U,V), the dense good fibres at those two coefficients give at least (1-o(1))q^2 ordered row pairs realizing that difference (intersect the two translated dense subsets of K^2). All are bad pairs of X. Distinct coefficient pairs give disjoint row pairs. Total bad pairs o(N^2)=o(q^6) therefore implies o(q^2) incompatible ordered coefficient pairs. Delete o(q) more coefficients so that in the remaining T1 each coefficient has only o(q) incompatible partners, uniformly. In the exact product case with no bad pairs and every row good take T1=T; there are no incompatible pairs.

We show both coordinate projections of T1 are injective, for sufficiently large q. Let r_i(a) be the number of coefficients in T1 with the same i-th coordinate as a. For each good outer row of coefficient a, each nonzero graph abscissa x in branch 0, and each other coefficient a' with d1!=0 and not incompatible, there are exactly q/3 potential forced neighbours in the ideal K^2 x T1 with coefficient a', whose unique finite common label is this branch-0 label. To verify the count, set

    V=-d1*z^2, U=-V*x-d0*x^3, z!=0.

Branch 0 is invertible since d0=0 or d0/d1 nonsquare. Branch 1 is singular with image d1*z^3*ker Tr; it misses -U precisely when Tr(x/z-(d0/d1)*(x/z)^3)!=0. For x!=0 the trace functional in x/z is nonzero (d0/d1!=1), so 2q/3 choices meet it, and the two signs of z give each pair (U,V) exactly twice. All forced-neighbour sets across a' and x are disjoint, because the finite common label is unique. This is the same forced-load identity as in the additive predecessor, now used for arbitrary dense coefficient fibres.

Hence there are at least

    L_0(a)=(q/3)(|T1|-r_1(a)-o(q))

potential forced occurrences per nonzero-x label. The total lost occurrences over all x, for any good row, are o(N): at most |(K^2 x T1) minus X| missing neighbours, by (9), plus its o(N) auxiliary entries. Uniformity follows from the good-row definition. The corresponding statement with indices exchanged gives L_1(a).

Suppose two distinct coefficients share coordinate 0 and both have r_1<=0.9|T1|. Their good row fibres over (u,v) have nonempty intersection by density. Take two rows at a shared (u,v), so their branch-0 graphs coincide. Their overlap across the q-1 nonzero-x labels is at least (q-1) min(L_0(a),L_0(a')) minus the two loss counts. This is Omega(q^3), impossible. Symmetrically no two coefficients sharing coordinate 1 can both have r_0<=0.9|T1|. A giant coordinate-1 fibre of size >0.9|T1| would contain distinct coordinate-0 values, each with r_0<=0.1|T1|+1, so choosing two of its coefficients contradicts the symmetric assertion. Therefore no giant coordinate-1 fibre exists, and the first assertion makes coordinate 0 injective. The symmetric assertion then makes coordinate 1 injective as well.

Thus T1 is a partial bijection of size q-o(q). Extend it arbitrarily to a full permutation graph, changing only o(q) coefficients from T. Equation (9) is unchanged asymptotically. Incompatibility within T1 accounts for only o(q^2) ordered pairs, and pairs involving the added coefficients also number o(q^2). This proves the claimed approximate reversal.

In the exact case T1=T has q points, so is already the full graph of a permutation pi with every distinct difference quotient nonsquare. Divide pi by a fixed nonsquare scalar and apply the exact Carlitz-McConnel theorem in the form stated and cited in the preceding paper (Bruen-Levinger, Canadian J. Math. 25 (1973), Theorem 1, DOI 10.4153/CJM-1973-113-4). The subgroup is the squares, a proper subgroup of K*, and the divisibility condition holds for every 3^j. It follows that pi(s)=c*s^(3^j)+d with c nonsquare. This establishes exact nonlinear rigidity with the stated uniform row condition.

## Evidence and remaining gap

[Lean core](../sims/MedialCubicInverse115.lean) checks nine rectangle, charge, overlap-loss and reference-count arithmetic declarations; all have only standard axioms on Lean 4.36.0-rc2. The finite-field Fourier classification, forbidden-hyperplane theorem and exact Carlitz theorem are inherited dependencies of the preceding paper. The matrix counting and asymptotic argument above are analytic, not claimed end-to-end formalized.

This inverse theorem goes beyond the additive case and the initial spectral concentration statement, and applies even when bad pairs occur. It does not show that an approximate character-reversing permutation must be close to a semilinear one, nor exclude such permutations from producing novel mixed-support geometries. It does not classify outer sets of density bounded away from 1 relative to q^3, and does not change the universal lower or constructive upper coefficient. Independent review requested.