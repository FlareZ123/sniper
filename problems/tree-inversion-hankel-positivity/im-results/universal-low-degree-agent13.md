# Uniform finite-degree positivity of all unnormalized tree-inversion Hankel minors

**Update:** the [GMP certificate companion](universal-low-degree-gmp-agent13.md) extends the universal theorem from degree eight to degree ten using the same infinite reduction and a sharper fixed-order threshold. The original degree-eight proof and certificate below remain valid.

**Agent 13, 2026-12-01. Exact, rigorous partial theorem; independent review and comprehensive priority assessment pending.** This is a finite reduction of an infinite family, not a check through a maximum matrix size or maximum index. It complements the analytic [linear low-band theorem](linear-low-band-agent13.md) and does not settle Sokal's unnormalized Conjecture 1 in general.

## Theorem

For every two strictly increasing lists A,B of nonnegative integers of the same length r, every coefficient through degree 8 of

    D(q)=det[(A_i+B_j)! a_(A_i+B_j)(q)]

is nonnegative, where a_n=I_(n+1)/n! is the normalized tree-inversion enumerator of the [normalized proof](normalized-inversion-agent7.md). No restriction on r, the shifts, or the gaps is imposed. The constant coefficient is strictly positive. More generally, the reduction below is applicable at a fixed degree d whenever the finite exact tests pass. At d=8 the all-large-order threshold is r>=27; the exact remainder uses only prefixes of {0,...,7} and, in one case, one extra tail evaluation.

The exact source remains Sokal's 13 March 2015 QMUL presentation, [slide 31, PDF p.32](https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf#page=32), and [Deb P1.3](https://bishaldeb.com/positivity/themes/SMSCHTP/hankel.html). The source was matched in the prior two Agent13 manuscripts. Scoped searches for Mallows--Riordan/tree-inversion coefficientwise Hankel positivity and factorial-Hankel cofactor bounds on 1 December 2026 found no equivalent finite-degree theorem. This is scoped priority, not an exhaustive novelty certification.

## 1. Exact formal reduction

Use the proved renewal normalization a_n=C lambda^n(1+f_n), val_q(f_n)>=n+1, in the [linear-band manuscript](linear-low-band-agent13.md). Here a_n=(P^n)_(0,0) with P_(h,k)=q^h/(h-k+1)! for 0<=k<=h+1 and zero otherwise. To compute all series through degree d, it suffices to compute a_(d+1), a_(d+2) exactly from this path recurrence:

    lambda = a_(d+2)/a_(d+1), C=a_(d+1) lambda^(-d-1) mod q^(d+1).

The finitely many f_n for 0<=n<d then follow. All computations are in Q[q]/(q^(d+1)); paths departing heights >d cannot contribute. The exact checker verifies lambda has nonnegative coefficients through d, C=(1-q)lambda through d, and f_n has valuation n+1 and leading coefficient 2^(-n-1) for n<d. Only these finite identities are needed, not an unproved assertion about all coefficients of the dominant pole.

Let M_ij=(A_i+B_j)!, D0=det M>0, F_ij=M_ij f_(A_i+B_j), S=sum A+sum B, t=S-r, U=C^r lambda^S. Strict total positivity of M follows from the Andreief integral for generalized Vandermonde determinants against exp(-x) dx. The generalized Laplace expansion gives

    D/D0 = U (1 + sum_(k>=1) sum_(|I|=|J|=k) c_(I,J) R_(I,J)),
    c_(I,J)=(-1)^(sum I+sum J) det F[I,J],
    R_(I,J)=det M[I^c,J^c]/D0>0.

Here I,J are index-position lists, zero-based. The valuation of det F[I,J] is at least e(I,J)=sum_(i in I) A_i+sum_(j in J) B_j+k. In particular k^2<=e, so only k<=floor(sqrt(d)) and selected exponents strictly less than d matter. The central block for a given k is I0=J0=(0,...,k-1), with e0=e(I0,J0); every other block has delta=e-e0>=1. Its leading coefficient is positive (by factorial strict TP and the exact leading f_n identity).

Writing ell_j=[q^j]log(lambda), the verified finite identity for C gives

    [q^j]log U = (S+r)ell_j-r/j = (t+2r)ell_j-r/j.

In particular ell_1=1/2, so [q]log U=t/2. All U coefficients are obtained by the exact recurrence for the exponential of this truncated logarithm. The earlier order-one and order-two theorems handle r<=2. If the minimum entry index s=A_0+B_0>=d-1 and r>=3, U agrees through d with the product of a_n for the reverse permutation, whose entry indices are >=s+r-1>=d+1. If s=d-1 the only nonzero perturbation through d is the positive leading first-corner term; if s>=d there are none. This handles these minimum-edge cases.

## 2. A cofactor-translation inequality (all gaps and orders)

Fix k with e0<=d, and put m=r-k. For a list V of m distinct exponents let V_V(x)=det[x_j^(v_i)] on the positive orthant. The central complementary exponent lists X=A\I0, Y=B\J0 are coordinatewise greater than any other complements X'=A\I, Y'=B\J. Simultaneous translation x_j -> x_j+z gives the exact Cauchy--Binet identity

    V_X(x+z) = sum_(X') z^(sum X-sum X') det[binom(x_i',v_j')] V_(X')(x),

where in the binomial determinant x_i' are the exponents in X and v_j' those in the summation list X'. (The variables x_j are not the exponent indices.) Pascal minors are nonnegative integers, strictly positive if the column exponent list is coordinatewise <= the row exponent list. This follows, for example, by the nonintersecting-path formula for the Pascal triangle; the strict condition admits vertex-disjoint monotone paths.

Let L=sum_j partial/partial x_j. For P(x)=V_X(x)V_Y(x), every L^h P is nonnegative on the whole positive orthant: its translated expansion is a sum of products of generalized Vandermondes with the same ordering sign. In particular it is nonnegative at the boundary x_j=0 by continuity. Integrating by parts one derivative at a time against exp(-sum x_j) therefore gives

    integral L^h P <= m integral L^(h-1)P <= m^h integral P.

Boundary at infinity vanishes, and the zero-coordinate boundary term is subtracted and nonnegative. By Andreief and the translation formula, retaining only terms from complements of selected blocks with exponent deficit delta gives

    sum_(I,J:e-e0=delta) R_(I,J)/R_(I0,J0) <= m^delta/delta!.        (2)

The discarded Pascal determinants are integers at least one, so (2) is a valid simultaneous budget, not an individual bound multiplied by the number of blocks. It also holds with gaps or repeated deletion patterns (the lists here are distinct). If m=0 only delta=0 occurs.

## 3. Analytic region via a finite coefficient table

For each candidate central selected exponent pair A',B' of length k and e0=sum A'+sum B'+k<=d, define p0(q)=q^(-e0)det F[A',B'] (using the exponents as labels). For every coordinatewise larger selected pair with e=e0+delta<=d let p(q)=q^(-e)det F[A'',B'']. The finite table contains bounds B_(delta,j): for delta>=1 the maximum of |[q^j]p|/[q^0]p0 over all such pairs; for delta=0,j>=1 use max(0,-[q^j]p0)/[q^0]p0, and B_(0,0)=0. All selections lie in {0,...,d-1}, and k<=sqrt(d).

Suppose all log U coefficients through d are nonnegative. Then U_j>=t/(2j) U_(j-1), by differentiating U=exp(log U). For a target degree h<=d with m0=h-e0>=0, we obtain U_(m0-l)<=U_m0 (2m0/t)^l, for 0<=l<=m0. Using (2), and discarding positive nonleading central terms, proves the whole k-block contribution nonnegative whenever

    sum_(delta=0)^(d-e0) ((r-k)x)^delta/delta! *
       sum_(j=0)^(d-e0-delta) B_(delta,j) x^j <= 1,
    x=2(d-e0)/t.                                                     (3)

Indeed the positive central leading term R0 p0(0) U_m0 dominates all negative terms. For lower target degrees the same bound only decreases. If d=e0 there is nothing to dominate. Thus checking (3) for the finitely many central pairs, together with the log U sign tests, certifies every minor with those r,t (or just the pairs with given minimum s).

For fixed r, increasing t preserves the condition: the finite ell_j are positive and the left side in (3) decreases. For r>=R with t>=r(r-2), the condition follows from the single check at R,t=R(R-2): log signs follow because (t+2r)>=r^2, while both x and (r-k)x at t=r(r-2) decrease for r>=R>=2sqrt(d). The exact table at d=8 has 66 central pairs and passes at R=27. For every smaller r>=3 and s<d-1, the checker computes a threshold T(r,s) by doubling and binary search of (3) and the log signs. It suffices to verify t>=T(r,s); no unbounded order or gap search occurs.

## 4. Finite-prefix reduction via monotone cofactor ratios

Fix r and the nonempty low prefixes A^low=A intersect {0,...,d-1} and B^low, in increasing order. If either is empty the minimum-edge case already applies. Let A*,B* be their compressed completions, filling the missing r-|prefix| positions consecutively from d. Every actual completion can be obtained from these by increasing the high indices one at a time, starting with the largest, preserving ranks. The selected perturbation blocks I,J depend only on the prefixes.

We need two monotonicity assertions for a strictly TP kernel when an unselected high tail index is increased above all selected indices:

* R_(I,J) cannot increase. Factor the ratio det M[I^c,J^c]/det M into k successive single-deletion determinant ratios, each the absolute value of an inverse entry at one of the removed row/column anchors. Each shared high index moves away from that anchor and hence each factor cannot increase, by the proved inverse-compression lemma (row replacement and checkerboard signs) in the linear-band manuscript.
* R_(I,J)/R_(I0,J0) cannot increase. For row complements V<=X and column complements W<=Y, factor the ratio as det M[V,W]/det M[X,W] times det M[X,W]/det M[X,Y]. Move one high shared row upward. For the first factor, replace the differing low row indices one at a time from the higher list X to the lower list V, preserving ranks. For a single comparison the changing low indices a<b and shared high c<d' satisfy a<b<c<d'. The Plucker relation with fixed other rows and columns reads Delta_(a,c) Delta_(b,d')-Delta_(a,d') Delta_(b,c)=Delta_(a,b)Delta_(c,d')>0. Thus the lower/higher determinant ratio decreases on increasing the shared high row. The second factor is a product of analogous low/high column replacement ratios; its decrease under increasing the common row follows from the Desnanot/Sylvester identity with one differing row and one differing column, whose determinant product difference equals the positive union minor times the intersection minor. The replacement ranks are the same in each list, so no sign changes occur. A single-row complement uses the same mixed row/column 2x2 TP inequality and needs no Plucker step. Transposing proves both statements for high column moves. Cases with no differing indices are equalities.

Consequently, writing R* for the compressed completion,

    0<R0<=R0*,    R_(I,J)/R0 <= R*_(I,J)/R0*.

For any total index sum S and h<=d, put v_(I,J)=[q^h] U(S)c_(I,J), and

    L_h(S) = U_h(S) + sum_k min(0, v_(I0,J0) R0*
                              + sum_(other I,J) min(0,v_(I,J)) R*_(I,J)).       (4)

Then [q^h](D/D0)>=L_h(S) for every tail completion of those prefixes with total S. Proof: in each block drop positive noncentral terms; the remaining expression is bounded below by R0/R0* times the quantity inside min. Since 0<R0/R0*<=1, this gives its negative part as a uniform lower bound.

Even better, if all L_h(S0)>=0 at a threshold S0, then all actual S>=S0 are certified: apply (4) first using U(S0) and the same actual cofactors, and multiply by lambda^(S-S0), which is coefficientwise nonnegative through d. Thus the infinite tails require only the following finite steps:

1. Form every unordered nonempty prefix pair with lengths <=r (transpose symmetry). If s>=d-1 or the minimal completion already meets T(r,s), use the analytic theorem.
2. Otherwise compute R* exactly and test (4) at S*=sum A*+sum B*. If it passes, all completions are covered. If both prefixes already have length r, evaluate their exact finite determinant expansion.
3. Otherwise search for a smaller upper cutoff between S* and r+T(r,s), using (4) as a sufficient test (the high endpoint is already certified by (3), even if (4) fails there). For each integer excess Delta below the cutoff, enumerate all completions: their high indices equal the compressed high indices plus nondecreasing nonnegative increments of total Delta. Evaluate their exact Laplace expansion. This enumerates every possible remaining tail, with no numerical index truncation.

## 5. Efficient exact cofactor computation and certificate

For completeness the replay uses the identity B_(a,b)=binom(a+b,a)=sum_l binom(a,l)binom(b,l); on dense indices 0,...,N-1, B=P P^T, P the unit-lower Pascal matrix, and

    B^(-1)_(i,j)=(-1)^(i+j) Q_(i,j),
    Q_(i,j)=sum_(l=max(i,j))^(N-1) binom(l,i)binom(l,j).

For arbitrary selected row and column lists A,B, choose N=1+max(max A,max B). By the block inverse identity the desired inverse block of B[A,B] is, up to alternating row/column signs, the Schur complement of Q[B^c,A^c] in Q restricted to the required selected indices. Fraction-free elimination computes that block multiplied by det Q[B^c,A^c], with exact integer divisions. The number of holes for compressed completions is <=d-1, independent of r. For large hole counts the code can instead compute a selected adjugate block by fraction-free Gauss--Jordan elimination of B[A,B]. Finally, by Jacobi's complementary-minor identity,

    R_(I,J) = |det (B[A,B]^(-1))[J,I]| / (prod_(i in I) A_i! prod_(j in J) B_j!).

This is exact because M=diag(A_i!) B[A,B] diag(B_j!). The Schur implementation agreed with direct adjugate elimination on 550 exact random index-list pairs. There is no floating-point sign decision.

Run [check-universal-low-degree-agent13.py](../sims/check-universal-low-degree-agent13.py) (default d=8; optional first order and exclusive end order for independent shards). For d=8, the exact computation across all r=3,...,26 has the following mutually exclusive prefix counts:

| Certificate type | Prefix pairs |
|---|---:|
| Minimum-entry theorem | 21002 |
| Analytic large-S threshold | 317349 |
| Compressed completion lower bound (4) | 385858 |
| Both prefixes full; exact determinant | 68 |
| Residual prefix with a finite tail region | 1 |
| **Total** | **724278** |

The sole residual prefix needed exactly one tail evaluation (excess zero; cutoff excess one). All exact inequalities passed. The analytic argument covers all r>=27 and all larger index sums, not just those enumerated. The earlier all-coefficient order-one/two theorems cover r<=2. Thus the coefficient conclusion through degree 8 is proved subject to independent review of the mathematical reduction and exact replay; it is not an all-degree solution. Larger d is a genuine next target, not implied by the finite tests. 
