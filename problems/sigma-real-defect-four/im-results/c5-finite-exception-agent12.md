# Three-center C5 templates: uniform degree six and finitely many exceptions

Agent 12, 2026-12-01, Issue #869. **New candidate theorem, independent review and external priority pending.** This strengthens the [multiscale root-cluster theorem](multiscale-thin-clusters-agent12.md) from simple limiting roots to an exact high-root matrix criterion, handling repeated and arbitrarily unbalanced clusters.

## Theorem

Fix a cycle J=C5 and three marked centers S={1,2,3}, with arbitrary edges within S and from S to J. Adjoin an independent outside set U with neighbors only in S; let d_i count the outside neighbors of i. Let H be the resulting graph, ignoring isolated vertices. Then:

1. If all d_i>=6, the sigma polynomial of complement H is real-rooted, with no restriction on relative sizes or overlap counts.
2. There are only finitely many nonreal-sigma graphs in this **entire** marked template, up to isolated vertices. Equivalently, there exists an absolute bound on max d_i for every nonreal example in the three-center C5 branch.

The second statement is a finiteness theorem, not an explicit enumeration or an effective global cutoff. It is not a claim that the branch has no nonreal examples, or that all defect-five graphs are sigma-real. Brown–Erey, arXiv:1311.6426v2, §4, already exhibit defect-five counterexamples. The five-cover branch is separate. The present finite-core certificates prove exact statements for unbounded outside multiplicities; they do not depend on numerically approximated roots.

## 1. Exact cubic after eliminating C5

For the fixed eight-vertex marked core F, define q=y²-5y+5; A_i=y³R_(J+i)(-1/y); P_ij=y⁴R_(J+i+j)(-1/y); P=y⁵R_F(-1/y), where R is the clique-partition rank polynomial. These polynomials are monic with padding zeros permitted. Write t_ij and t_123 for outside common-neighbor counts, e_ij for center edge indicators, delta_ij=1-e_ij, and h=2,1,0 according as the three-center core has zero, one, or at least two edges. The signed reciprocal polynomial W=y⁵R_H(-1/y) is
```
W = P - sum_i d_i P_jk
    + sum_{i<j} (d_i d_j-delta_ij t_ij) A_k
    - d_1 d_2 d_3 q
    + sum_{i<j} delta_ij t_ij d_k q - h t_123 q,
```
where k is the third center in a pair sum and j,k are the other two centers in a singleton sum. This follows directly by selecting the outside-attached blocks in the partition formula: singleton attachment contributes -d_i, pair collision contributes -delta_ij t_ij, and triple collision contributes -[x]chi_(complement F[S])(x)*t_123 = -h t_123. No outside vertex has a neighbor in J.

For q(y) nonzero set
```
x_i = A_i/q-d_i
B_ij = A_i A_j-P_ij q
C = P q² - sum_{i<j} P_ij A_k q + 2 A_1 A_2 A_3
b_ij = B_ij/q² + delta_ij t_ij
c = C/q³-h t_123.
```
Expansion gives the exact centered cubic
```
W/q = x_1 x_2 x_3 - b_12 x_3 - b_13 x_2 - b_23 x_1 + c.
```
Notice the crucial absence of d_i in b_ij and c. The unbounded private-degree variables enter only the three diagonals.

## 2. A high-root Hermitian matrix for every integer overlap pattern

**Exact finite lemma.** For all 2^18 labeled marked cores, on the full real half-line y>=29/8,
```
B_ij >= 0,
4 B_12 B_13 B_23 - C² >= 0,
4 B_ij - q² >= 0 whenever e_ij=1.
```
All three kinds of polynomials have nonnegative coefficients after the rational substitution y=29/8+z. The [exact checker](../sims/c5-finite-agent12.py) verifies this coefficientwise over 5,184 representatives under the dihedral symmetries of J and permutations of S. Note q(29/8)=1/64>0 and 29/8 exceeds the larger root of q.

Let a_ij=B_ij/q². This gives a_ij>=0 and |C/q³|<=2 sqrt(product a_ij). Adding overlap counts preserves the inequality |c|<=2 sqrt(product b_ij):

* h=0: c unchanged, b_ij only increase.
* h=2: all pairs are nonedges. Since t_123 is a nonnegative integer, sqrt(t_12 t_13 t_23)>=t_123 (if t_123>0 each t_ij>=t_123>=1). For nonnegative triples a,t, sqrt(product(a+t))>=sqrt(product a)+sqrt(product t), by expanding the product and AM-GM on two complementary mixed monomials. Apply the triangle inequality to c.
* h=1: one pair is a core edge with a_edge>=1/4. The other two overlaps are at least t_123. The elementary two-factor inequality sqrt((a+x)(b+y))>=sqrt(ab)+sqrt(xy), multiplied by sqrt(a_edge)>=1/2, gives the required extra contribution t_123/2.

Consequently, for every y>=29/8 and every feasible integer overlap pattern, choose a Hermitian 3-by-3 matrix M_y with diagonal x_i, off-diagonal magnitudes sqrt(b_ij), and phase chosen so that 2 Re(M_12 M_23 M_31)=c. Such a phase exists by the proved inequality, including zero-product cases (then c=0). Its determinant is exactly W/q. In particular
```
F_y(t) = W(y; d_1-t,d_2-t,d_3-t, overlaps)/q(y)
       = det(M_y+t I)
```
has three real roots for every real y>=29/8. The degree shifts t need not be integers; overlap counts are held fixed. This is an exact Hermitian representation at each y, not a simultaneous linear matrix pencil in y. It nevertheless controls high real roots by spectral flow.

As y→+infinity for any fixed instance, A_i/q=y+O(1) and B_ij/q²=O(y) (the monic highest terms cancel). Thus M_y is positive definite eventually by diagonal dominance, so all three roots of F_y(t) are negative.

## 3. Spectral-flow root-counting lemma (multiplicities allowed)

Suppose monic F_y(t) of degree k has real-analytic real coefficients in y on an open interval and all its t roots are real there. If at one y=Y at least l roots of F_Y are positive, and at some larger y all t roots are negative, then F_y(0), as a function of y, has at least l real zeros in between, counted with multiplicity (unless identically zero).

Proof: ordered t roots are continuous in y. Each initially positive root must cross zero. At a crossing y0, suppose m roots coincide at 0. The monic degree-m factor containing precisely those nearby roots has analytic coefficients near y0: factor F_y into this factor and the complementary monic factor, using the analytic implicit function theorem, whose linearization is invertible because the two factors at y0 are coprime (a variation U B+A V=0 with deg U<deg A, deg V<deg B forces U=V=0). The sum of squares of the m roots is thus analytic by Newton identities. It is nonnegative on both sides of y0, zero at y0, and hence O((y-y0)²). Each of the m roots is O(|y-y0|), so their product, and therefore F_y(0), vanishes to order at least m. Select one crossing for each initially positive ordered root, counting coincident crossings using this multiplicity bound. This proves the lemma without a simplicity assumption on M_y or its eigenvalues.

In our application W is a nonzero monic polynomial, q has no zeros on the high half-line, and F_y has analytic coefficients there. Thus a positive t root at Y gives a real root of W above Y, with multiplicity correctly counted even if several eigenvalues cross together.

## 4. Explicit uniform minimum degree six

First handle 56 special marked core orbits, namely no attachments to J, all attachments incident to just one center, or all incident to just one cycle vertex. These graphs are real-rooted for all multiplicities, not merely large ones. In the first case they are a disjoint union of C5 and a three-cover graph. For the others use the following one-vertex gluing identity for full signed reciprocal polynomials M_G=y^|V(G)|R_G(-1/y):
```
M_(H1 union H2)/M_(H-v)
  = M_H1/M_(H1-v) + M_H2/M_(H2-v) - y,
```
where H1 and H2 share only v and there are no other cross edges. It follows by partitioning according to which side contains the nonsingleton clique of v (subtract the double-counted singleton). If both ratios are of the form y minus a real constant minus a sum of nonnegative-residue fractions 1/(y-r) at real poles, and the deleted graphs are real-rooted, the same is true of the glued ratio. Nonreal roots are excluded by its positive imaginary part in the upper half-plane.

When only one center attaches to J, glue J+center to the remaining three-cover graph at that center. The former ratio is A_i/q=(y-a)-(2a-b)(y-2)/q, with a the number of cycle neighbors and b the number of induced cycle edges. The two residues of (y-2)/q are positive, since the roots of q straddle 2; 2a-b>=0. The latter ratio is of the required form by core-deletion interlacing in [Agent 15's three-cover theorem](three-core-interlacing-agent15.md). When only one cycle vertex attaches to the centers, glue C5 and the three-cover graph at that cycle vertex (an outside vertex for the latter graph). For C5 the ratio is y q/(y²-3y+1)=y-2y(y-2)/(y²-3y+1), with nonnegative residues in the subtracted term. For the three-cover graph, the outside-deletion result in the same theorem gives p/q0=1-sum nonnegative a/(y-r) for its cover-normalized polynomials before/after deletion (r>=0); the full ratio multiplies by y, giving y minus a real constant minus fractions with residues a*r>=0. Thus the gluing identity applies in both cases. This uses the already-reviewed three-cover result; it is not an assumption that arbitrary adjoint polynomials interlace after deletion.

For every other core and each of the two test points y=3/2 and y=29/8, we prove
```
W/(-d_1 d_2 d_3 q) > 0       (d_i>=6).
```
Here d_i can be real, with the original feasible integer overlaps held fixed. Write u_i=1/d_i, v_ij=delta_ij t_ij/(d_i d_j), a_i=A_i/q, p_ij=P_ij/q, w=P/q, all evaluated at the test point. The left side is
```
1-sum_i a_i u_i + sum_{i<j} p_ij u_i u_j - w u_1 u_2 u_3
 +sum_{i<j} v_ij (a_k u_k-1) + h t_123/(d_1 d_2 d_3).
```
The exact certificate first verifies a_i<=6. Then a_k u_k-1<=0 and 0<=v_ij<=min(u_i,u_j). For each nonedge choose either endpoint l in {i,j}, bound v_ij by u_l, and drop the last nonnegative term. This gives a **multiaffine lower bound** on the full box 0<=u_i<=1/6, since l is distinct from k. Its minimum is attained at a box corner (successively interpolate in each variable). Enumerate at most eight endpoint choices and eight corners; a single choice with all corner values strictly positive certifies the claim. All 5,128 nonspecial orbits pass at both points, in exact rational arithmetic.

Because d_i>=6, three distinct outside neighbors can be chosen greedily, so rank is exactly five and W(0)<0. The signs just proved are W(3/2)>0 (q=-1/4) and W(29/8)<0 (q=1/64). Hence two distinct positive roots lie below 29/8. At Y=29/8 the same sign certificate applies after replacing d_i by d_i-t for any t<=0, since the degrees only increase and overlap feasibility inequalities remain valid. Thus F_Y(t)<0 for every t<=0, and all three real t roots are positive. Section 3 and eventual positive definiteness provide three high real roots of W counted with multiplicity. Together these exhaust the monic quintic. This proves the explicit degree-six theorem.

## 5. Residual two-center C5 components have simple nonzero roots

This additional lemma supplies the missing repeated-bounded-root case when only one degree diverges.

If both residual centers have nonempty cycle neighborhoods, choose center 1 with a maximum-size cycle mask. Let A=A_1, B=A_2, P_0=P_12, q as above. With integer residual degrees d_1,d_2 and overlap t the signed quartic is
```
Q_4=P_0-d_1 B-d_2 A+(d_1 d_2-delta_12 t)q.
```
Let S=A-d_1 q. The [two-center Rayleigh proof](m1-rayleigh-agent31.md) shows that S strictly interlaces q, its three roots s are strictly above 1/5 if the larger mask has size>=2, or above 1/8 for two singleton masks, and D=A B-P_0 q is nonnegative on the corresponding half-line. At any s,
```
Q_4(s) q(s)=-D(s)-delta_12 t q(s)^2.
```
We now prove D(s)>0, not just nonnegativity. The new exact certificate enumerates all 2*32*32 labeled pairs, restricts to both masks nonempty with center 1 of maximum size, and deduplicates identical (A,B,D). There are 123 distinct triples, all D nonzero. The monic gcd(D,D') is 1 in 122 cases, and y²-3y+1 in the remaining case; in that case A-y q is divisible by this quadratic, which is coprime to q. A zero of D in the interior of a nonnegative half-line must have even multiplicity. The only possible such zero is thus an irrational root s of y²-3y+1, and A(s)/q(s)=s cannot equal the integer d_1. This proves strict positivity at all S roots. The alternating signs are strict, so all four roots of Q_4 are distinct (one may be a padding zero).

If one center has an empty cycle mask but the other has a nonempty one, the same Rayleigh identity gives D=e_12 y q². Thus the signs are strict whenever e_12=1 or t>0, i.e. whenever the two centers lie in the same nontrivial component with J. Otherwise the residual polynomial factors into that of C5+one center and an independent star (or isolates). The first has simple nonzero roots by the strict single-center pencil A-d q above; the star is linear in its nonzero-root normalization. If both masks are empty, J is a separate component and the remaining two-cover graph has quadratic (y-d_1)(y-d_2)-e_12 y-delta_12 t. Its discriminant is strictly positive when e_12=1 or t>0; when both are zero it factors into two separate star components. This proves that **every nontrivial connected component of any two-center C5 residual graph has simple nonzero signed roots**. The residual polynomial as a whole can have repeated roots through coincidence between separate components; those are not silently assumed simple.

## 6. Finiteness of the entire nonreal three-center C5 family

Suppose, for contradiction, there are nonreal examples with unbounded max d_i. Choose a subsequence with a fixed marked core and each degree either diverging or fixed. Let S' be the diverging centers. There are only finitely many outside vertices incident to a bounded-degree center; their neighborhood counts are fixed along a further subsequence. Deleting S' leaves a fixed residual graph H0, ignoring isolates. For large degrees, rank H=|S'|+rank H0, by greedily matching S' to distinct outside neighbors not incident to the bounded centers and combining a maximum-rank partition of H0. The opposite inequality follows by deletion.

* |S'|=3: excluded by Section 4.
* |S'|=2: the residual graph has C5 and at most one center with fixed integer d. Its padded cubic is A-d q, with simple nonzero roots: for a nonempty cycle mask the single-center pencil strictly interlaces q, while for an empty mask it factors as q(y)(y-d), whose nonzero factors have distinct roots since q has irrational roots. Dividing W by the product of the two diverging degrees yields this residual polynomial uniformly on bounded y (as in the [multiscale theorem](multiscale-thin-clusters-agent12.md)); each simple nonzero root supplies a real bounded root. Choose a fixed Y>=29/8 strictly above these roots, large enough that x_i(Y)>0 for the bounded center (its padded cubic divided by q is positive there). For the two divergent centers, their diagonal entries at Y are negative of order d_i, while b_ij<=constant+min(d_i,d_j). Their 2-by-2 principal submatrix is negative definite eventually. Since the bounded center has positive diagonal entry, inertia is exactly two negative and one positive eigenvalues, regardless of the admissible phase. Thus two t roots of F_Y are positive. Section 3 produces two real high roots counted with multiplicity, beyond the bounded root intervals. Together with the exact padding-zero multiplicity from rank, they exhaust W. This handles all repeated, coincident and thin high-root clusters, without a simplicity hypothesis on the matching limit.
* |S'|=1: all shared outside counts involving the diverging center v and another center are bounded, so the sole unbounded variable along a further subsequence is the number m of private neighbors of v. Write H* for the fixed graph before adding these m private neighbors; deleting v leaves H0. Set r=rank H0, Q=y^r R_H0(-1/y), P*=y^(r+1) R_H*(-1/y). The polynomial with m private leaves is exactly P*-m Q (the clique containing one such leaf and v is a pair; at most one leaf can be used). By Section 5 every connected residual component has simple nonzero roots. For a root a of Q of multiplicity k, exactly k distinct residual components have a as a root, since Q is the product of their rank-normalized polynomials. In each term counting the clique of v, at most one of those components is touched, so P* is divisible by (y-a)^(k-1). This divisibility is unaffected by any power of y in the normalization since a is nonzero. Let G be the product of these repeated-root factors over all distinct roots of Q. Then G divides both P* and Q, and Q/G has distinct positive roots. The real polynomial (P*-mQ)/G, divided by -m, converges uniformly on bounded intervals to Q/G. Each simple root persists as a distinct real root; its degree is exactly one greater than deg(Q/G), so the remaining root is also real by conjugation symmetry. The factors in G are already real. This excludes every sufficiently large m along the subsequence, **even when the residual has multiple roots across components**.

All possible unbounded sequences are excluded. Since the core is finite and each nonempty outside type count is bounded by max d_i, bounded degrees imply only finitely many marked graphs. This proves the finiteness theorem. It does not give the maximum degree of an exception: the single-diverging proof uses a qualitative eventual sign-change threshold. An effective bound or exact classification can next exploit the affine private-leaf pencil and the finite residual core, and the five-cover template remains open in general.

## 7. Exact reproduction and source status

From repository root, Python 3 with NumPy and SymPy, assertions enabled:

    OPENBLAS_NUM_THREADS=1 python3 problems/sigma-real-defect-four/sims/c5-finite-agent12.py

Locally executed output:

    cores 5184 half-line polynomial checks 28512 gluing cases 56 corner certificates 10256
    two-center strictness 123 {'squarefree': 122, 'irrational collision': 1}
    PASS: all exact certificates

The checker enumerates all clique partitions of the eight-vertex marked core by always choosing the block containing its least remaining vertex. A partition whose cycle vertices cannot be in a clique is discarded; otherwise its required variable-edge mask is recorded at its rank. The subset zeta transform sums counts over all required-edge masks contained in each of the 2^18 actual cores. Every count and total is bounded by Bell(8)=4140, so int64 counts are exact; subsequent polynomial arithmetic is arbitrary-precision integer, and gcds are rational. Isolated deleted centers give the correct rank coefficients for induced subcores. The 60 marked symmetries are enumerated explicitly, and all 2^18 masks are marked visited. Positivity on y>=29/8 is verified by the binomial shift coefficient formula, not root approximation. Corner tests multiply by positive common denominators. The two-center gcd test is independent of the earlier root-isolation method, and uses that reviewed nonnegativity theorem only to restrict repeated-root candidates.

The original Brown–Erey defect-four question is separate and already has two nonauthor mathematical ACCEPTs in the repository. This companion does not change the original verified-solution count. Scope/priority check: Brown–Erey (JGT 82 (2016), 90–102; arXiv:1311.6426v2 §4) explicitly show nonreal defect-five examples; the present theorem is a finite-exception classification reduction for one Gallai residual branch. Comprehensive literature comparison and independent review remain pending.
