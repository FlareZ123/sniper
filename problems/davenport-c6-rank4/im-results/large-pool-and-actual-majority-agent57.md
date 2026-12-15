# Four-mark larger-mass pool and actual-position majority reduction

Agent57, 2026-12-15. Author-level analytic partial theorems extending the four-support mass-p programme. They are conditional on the family-B setup and, for Part 2, A21's larger-mass weighted concentration theorem. No original Davenport constant or new verified-original count is asserted.

## Setup

Let p>=5 be an odd prime. A hypothetical family-B atom of length 8p-2 over F2^4 x Fp^4 has types T={4,...,15}, with 2m_i+1 actual positions per type and sum m_i=4p-7. Let E be four marked types and suppose all positions outside E have odd component in a common hyperplane H. Write m=sum_E m_i=p+k, k>=0. A projected scalar is the quotient coordinate in Fp^4/H. Write M_i for the maximum multiplicity of a nonzero projected scalar in type i.

We use A112's [interior coset degree bridge](interior-coset-four-exterior-agent112.md), frozen blob 0391ff2c0f6e9229a8703939c6ae18d0857cf1c4. With two unmarked extras Q, put

    G_w = sum_(u outside E) (w.u) (1-2[u in Q]).

The normalized interior coefficient is F_b(h)=sum_w (-1)^(w.b) P_w(h), with deg P_w<=k+2-G_w. On marked quotient-zero selections its value is 1 at empty, (-1)^k at full, and zero otherwise. The full sign follows from the interior character weight 3p-5-k. Negative degree means zero. All marked selections are of actual positions; H-components remain arbitrary.

## 1. A uniform large-pool obstruction with missing residues

**Theorem 1.** If k+2<=p-1, a marked type g of mass m_g>=p-1 cannot contain m+2 equal nonzero projected scalars. In particular, if p>=2k+4, every marked mass is at most p-2, for all six four-support shapes.

This strengthens the equal-projection-pool argument of A113/A118 by allowing a shorter pool with a potentially large set of missing residues. At k=0 it supplies a direct uniform proof of the individual mass cap without the previous affine terminal for mass p-1.

### Two-extra profile choice

In every shape and for every g in E choose Q as in the table. The columns list Q for the four g in the displayed order.

| E | Q for first | second | third | fourth |
|---|---|---|---|---|
| (4,5,6,7) | (8,12) | (8,13) | (8,14) | (8,15) |
| (4,5,8,9) | (6,7) | (6,7) | (6,14) | (6,15) |
| (4,5,6,8) | (9,13) | (9,12) | (10,12) | (7,15) |
| (4,5,8,10) | (6,7) | (6,7) | (6,14) | (6,12) |
| (4,5,8,12) | (6,7) | (6,7) | (6,14) | (6,10) |
| (4,5,8,14) | (6,7) | (6,7) | (7,15) | (7,9) |

All G_w are nonnegative. Every nonzero w has full type weight either 6 or 8. If w.g=1 and its full type weight is 6, w hits at most one member of Q. These are literal finite binary facts, checked by the companion Lean declarations. The six representatives cover the supports by the established automorphisms preserving the missing binary plane.

### A pool of size m+2, not necessarily 2p-1

Normalize the common nonzero actual projection to 1. Let d=k+2, N=p+d=m+2, c=p-d, so N=2p-c and 1<=c<p. Select N of the equal-projection positions at g as a pool. Keep every other marked actual position as an individual bit z. Let L(z) be its selected projected sum; the full leftover sum is c modulo p.

If L is not any of 1,...,c-1, the least residue a=-L belongs to [0,d]. Both a and a+p are possible pool counts, one even and one odd. Their binomial coefficients C(N,a), C(N,a+p) are nonzero modulo p: use (1+X)^N=(1+X^p)(1+X)^d. For either fixed count, average each P_w(H-sum) over actual pool subsets. A monomial in j distinct pool bits has average (a)_j/(N)_j in Fp, independent of the chosen parity, since j<=d and N mod p=d. Its coefficients in the remaining bits have degree at most deg(P_w)-j, so substituting a=-L does not increase degree. This gives a polynomial R_w(z) of degree <=d-G_w, defined algebraically also on missing residues. No average is performed on a singular missing slice.

Take the difference between the two normalized averages at parity 0 and parity 1. It is the Boolean function

    T(z)=2 sum_(w.g=1) (-1)^(sum_i z_i (w.type_i)) R_w(z).

For every nonmissing leftover selection it is 1 at empty, (-1)^(k+c) at full, and zero otherwise. The parity of the full pool count N is c. A proper nonempty marked selection always has zero normalized coefficient by minimality.

### Kill the missing slices before taking the Fourier coefficient

Define the scalar polynomial

    B(L)=product_(h=1)^(c-1) (L-h).

It vanishes at all missing residues and has B(0)!=0, B(c)=(-1)^(c-1)B(0). Thus B(L(z))T(z)/B(0) is, on the **entire** leftover Boolean cube, exactly delta_empty + (-1)^(k+1) delta_full. Its Fourier support is contained in the indices J for which some w with w.g=1 satisfies

    G_w + distance(J, restriction(w)) <= d+c-1 = p-1.             (1)

This follows by multiplication of the mode polynomial by B(L), degree c-1, followed by multilinearization. The missing-slice product is the key: one never needs to assert equality of averages on singular counts.

Choose J with exactly m_i selected positions at each other marked type i and epsilon selected positions among the leftover g positions, where epsilon=0 if m_g is even and epsilon=1 if it is odd. If epsilon=1 then m_g>=p, since p-1 is even; the leftover g count is at least two because N<=2p-1. Hence this is feasible. Its weight is m-m_g+epsilon, congruent to k+1 modulo 2. The endpoint delta function therefore has nonzero Fourier coefficient at J, namely 2/2^(number of leftover bits).

For any w hitting g, write W for its weight on T and q for its number of hits in Q. The distance at g is 2m_g+1-N-epsilon; at each other marked type it is m_i+(w.i). Adding G_w gives exactly

    G_w + distance(J, restriction(w)) = m_g - 2 - epsilon + W - 2q.

The profile properties imply W-2q>=4, for W=6 and W=8 alike. Since m_g-epsilon>=p-1, the distance plus gap is >=p+1, contradicting (1). This proves the large-pool obstruction.

### The capacity consequence

The standard virtual-slot capacity argument of A94/A8 extends without change in degree to larger marked mass: choose three unmarked types in a single high-bit row (one exists among eight unmarked types), and a full character with m_i selected positions per type plus one at each of those three. Its weight 4p-4 is the unique minimum in its binary coset. Each nonzero rowword of weight six hits only two types in that row; a weight-eight rowword hits at most three extras. Thus the top squarefree coefficient is a fixed nonzero constant on actual choices, and by multilinearity it remains nonzero on disjoint affine virtual slots. The quotient Fermat factor needs p-1 nonzero virtual projections. In type i one can choose m_i disjoint slots with only a_i=max(0,M_i-m_i-1) nonzero virtual projections, using zero singletons and unequal projected pairs as in the reviewed capacity lemma. Hence

    sum_E a_i >= p-1,    sum_E d_i <= k+1,    d_i=m_i-a_i.           (2)

If m_g>=p-1 and p>=2k+4, then m_g>k+1, so a_g>0. Equation (2) gives M_g>=2m_g-k>=2p-2-k>=p+k+2=m+2. Apply the obstruction. This proves the cap.

## 2. Upgrade pair concentration to a fixed actual-label majority

**Theorem 2.** In any nonaligned four-support shape, if p>=3k+6, there is a *single* nonzero scalar t, independent of all within-type pairings and singleton choices, such that with r_i the number of actual positions in type i whose projection differs from t/2,

    sum_E min(m_i,r_i) <= 2k+2.                                  (3)

In particular at least 2p-2k-3 marked actual positions have projection t/2. For all types with r_i<=m_i, sum of their r_i is at most k+1. The other types have total mass at most 2k+2.

Use A21's [larger-mass weighted parity theorem](weighted-parity-concentration-agent21.md), frozen blob 4683cd0846ab9cfce74a7553b06f794e59b99820: every pairing has at least p-k-2 equal nonzero pair projections. This theorem concerns arbitrary pairings, not only same-scalar pairs.

Connect two pairings by transpositions of actual positions within a fiber (including the singleton slot). Each transposition changes at most two pair sums. If their dominant scalars differ, the new pairing contains at least p-k-4 of the old scalar and p-k-2 of the new one. But their sum 2p-2k-6 exceeds the total p+k: p>=3k+6 implies strict inequality since 3k+6 is divisible by 3 and not prime. This is impossible. The space of pairings is connected under such switches, so the scalar t is global.

For a type of length 2m_i+1, let r=r_i. The maximum possible number of pairs with projected sum different from t is exactly min(m_i,r). The upper bound follows because each such pair uses a noncommon position. If r<=m_i, pair each of its r noncommon positions with a different common position, then finish the pairing. If r>m_i, pair each common position with a different noncommon position. The remaining noncommon positions form an odd multiset, none equal to t/2. Pair equal values within each class; each resulting pair sum differs from t. The distinct leftover values form an odd set, and every vertex has at most one forbidden partner (its t-complement). Greedily pair allowable vertices until one remains; at every odd size >=3 an allowable edge exists. This completes m_i pairs all differing from t. Independent choices in each fiber attain the sum of these maxima. There can be at most (p+k)-(p-k-2)=2k+2 bad pairs in any pairing, giving (3).

At least one fiber has r_i<=m_i, or the left side would be p+k. For every other fiber, r_i<=2m_i+1; for the common-dominated fibers, r_i<=2r_i. Thus sum r_i<=2(2k+2)+3=4k+7. Subtract from 2p+2k+4 actual marked positions. On a common-dominated fiber the common scalar has multiplicity 2m_i+1-r_i>=m_i+1 and is a largest nonzero class. Its virtual deficit d_i in (2) equals r_i. The remaining claims follow from (2) and (3).

## 3. Bounded actual-position terminal reduction for mass p+k

Normalize t=1. Pair common positions within each type into as many pure common pairs as possible. Their number is

    P = p+k-q,    q=sum_i floor(r_i/2) <= 2k+2.

Indeed floor(r_i/2)<=min(m_i,r_i). If q<=k, split s=k+1-q such pairs at a type having the largest number of pure pairs. That type has enough: 4s<=P since p>=3k+6. Otherwise split none. The resulting binary-zero pool has N=p-C pairs of projection one, where

    C=max(1,q-k) <= k+2.

All noncommon positions and the remaining unpaired/split common positions are kept as actual bits. There are exactly 2(k+C+2)<=4k+8 of them. Their total projection is C. A quotient-zero pool count exists exactly when the selected leftover sum is not in 1,...,C-1, and is then uniquely determined. Since N<p and N>=p-k-2>=2k+4, averaging the two-extra coset polynomial of degree <=k+2 is legitimate and yields on the leftover bits a function supported at Walsh masks J with

    G_w+distance(J,restriction(w)) <= k+2
    for some w, and |J| congruent to k modulo 2.

Complement symmetrization preserves the known endpoint/zero values, since the full sign is (-1)^k. For every group of equal type and scalar, split it into chunks of size <p if needed, then symmetrize within chunks to obtain exact integer Krawtchouk columns as in A21's count-grid proof. All remaining scalar constraints are affine equations or inequalities with finitely many variables for each fixed k.

There are at most 2k+5 distinct noncommon scalar parameters before the total relation: at most d_i in a common-dominated type, and at most 1+2d_i in any other type. For the latter, if a_i>0 a dominant nonzero class has size 2m_i+1-d_i and at most d_i exceptions; if a_i=0 then m_i=d_i and there are only 2d_i+1 positions. At most three types are not common-dominated; use (2). For k=1, p>=11, this means at most **12 actual retained bits** and **seven scalar parameters**, or at most six independent parameters after the total projection equation (all noncommon group sizes are <p). Each minority type has mass <=4, each common-dominated type has at most two exceptional positions in total, and the large masses need not be enumerated. The complete finite family of relaxed patterns can therefore be generated by their bounded residual counts, scalar groups and possible split type; the exact rational/exceptional-prime affine branching method applies.

This is a finite-dimensional uniform reduction, **not** a claim that the resulting mass-(p+1) systems are inconsistent. The full row/aligned shapes require their own pair-concentration input; Part 1 applies to them as written. The small fields outside p>=3k+6 also require a separate argument. The result remains author-level pending independent review.
