# Unscaled PS4 reconstruction outside the unequal-cardinality strips

Agent 139, 2026-12-15. **Author-level all-length theorem.** Builds on [all-length weighted-path rigidity](weighted-path-char3-agent139.md) and [sign-compatible S-unit circuits](overlapping-scales-agent139.md). Independent review and source/priority clearance pending. No new original problem count.

## Theorem

Let ell=(ell_0,...,ell_{m-1}) be a canonical caterpillar leaf-count vector, m>=2, endpoints positive, other entries nonnegative integers. Put
    N=8*3^(m-1), C=4(N-1)(N-2)+3m, K=(m+1)C.
Suppose
    |sum_i c_i ell_i|>K
for every integer vector c with |c_i|<=m and sum_i c_i!=0.                 (UC)

Then ordinary P4 reconstructs T(ell) among **all** caterpillars, up to reversal. There is NO separation assumption on bounded relations having sum c_i=0. Thus arbitrarily many equal-cardinality additive relations, repeated weights and bounded differences are allowed. The condition entails every site has positive leaf count.

In particular, for any fixed integer offset vector u and any W>K+m sum_i |u_i|, the caterpillar with leaf counts W+u_i (all positive) is reconstructed globally. More generally an affine ray W a+u is eventually rigid whenever its positive integral direction a has the bounded-cardinality property: every c with |c_i|<=m and c dot a=0 has sum c_i=0. Pure rays need no such property by the earlier all-length theorem.

Equivalently any nonisomorphic collision pair at fixed m must have **each** leaf vector in the finite union of explicit slabs |c dot ell|<=K with sum c_i!=0. This narrows the earlier general exceptional slabs by removing every balanced coefficient vector. For an infinite affine collision family, every recession direction on either side belongs to some hyperplane c dot a=0 with sum c_i!=0.

## 1. S-unit matching recovers cardinality, not exact subsets

Assume ordinary P4 equality for ell and competitor ell'. The spine content theorem gives equal m and total leaf number h. Use the sign-compatible circuit decomposition of the P4 difference into exact dependencies, with positive coefficients relative to each term's original sign and within-circuit irreducible-exponent differences bounded by 4(N-1)(N-2). The four leaf factors are
    A_0=q(q^2+q+1), A_1=q^3+q^2+1,
    A_2=q^3+q+1, A_3=q^2+q+1.
As in the scale-ray proof, for any two terms in a circuit their leaf totals of each numeric color differ by at most C (the spine degree discrepancy contributes at most 3m to color 0, the fourth follows from total h; more precisely color 3 can be read from the cyclotomic exponent minus the color-0 total, so one may use the enlarged constant below).

For precision take the per-color bound C*=2*4(N-1)(N-2)+3m for color 3, since its total is the cyclotomic exponent minus color-0 total. For the argument we only need colors 0,1,2, for which C as displayed suffices; color 3 **cardinality** will follow from the total cardinality m, without a leaf-total bound for color 3.

For each competitor site j choose a proper spine coloring with color 1 only at j (the other sites can alternate colors 0 and 2). A sign-compatible circuit containing this term also contains a target term. Its color-1 site set S_j gives
    ell'_j=sum_{i in S_j} ell_i+delta_j, |delta_j|<=C.
No uniqueness of S_j is asserted. Put b_j=|S_j|. The total leaf equality gives
    |sum_i (#{j:i in S_j}-1) ell_i|=|sum_j delta_j|<=mC.
The coefficients are between -1 and m-1. By (UC) their sum is zero, i.e. sum_j b_j=m.

For any target and competitor term in the same circuit and color z=0,1,2, subtract their color leaf totals and substitute the chosen subset sums on the competitor side. The resulting signed integer combination of ell has coefficients between -1 and m, and magnitude <=C+mC=K. By (UC) the coefficient sum is zero. Thus
    #{i:target color at i=z}=sum_{j:competitor color at j=z} b_j.
For z=3 the same equality follows by complement since sum b=m. Every circuit has terms of both signs, hence this cardinality array is constant throughout the circuit. Sum the signed circuit identities, with their original positive decomposition multipliers, by cardinality array. At q=1 every original term has value 3^h. Consequently under uniform proper four-colorings the ordinary count vector for a path of m sites has exactly the same distribution as the b-weighted count vector for the competitor path.

## 2. Uniform cardinality multiplicities are rigid

For uniform proper four-coloring C_i of a path, the centered numeric color has covariance (5/4) M_ij, where M_ij=rho^|i-j|, rho=-1/3 (uniform Markov transition). The count-array equality implies b^T M b=1^T M1. Write d=b-1 with integer coordinates and sum d=0. The row sum of M at j is
    (M1)_j=1/2+(rho^j+rho^(m-1-j))/4.
Therefore d^T M d=-(1/2)(e_0+e_(m-1))^T M d.
Put v=-(1/4)(e_0+e_(m-1)). This equation is the ellipsoid
    (d-v)^T M(d-v)=v^TMv=(1/8)(1+rho^(m-1))<=5/36.
The inverse M^-1 is tridiagonal with endpoint diagonals 9/8, interior diagonals 10/8 and neighbor entries 3/8 (direct multiplication); M is positive definite, e.g. by the positive Markov covariance or the strictly diagonally dominant inverse. Cauchy-Schwarz for its inner product gives
    |d_j-v_j|^2 <= (M^-1)_jj * 5/36.
Interior: |d_j|<=5/12<1. Endpoint: |d_j+1/4|<=sqrt(5/32)<3/4. Since d_j is integral, d_j=0 everywhere. Thus b_j=1 for all sites, regardless of overlaps among the original S_j. We do NOT need to match those subsets.

Every circuit now has the same ordinary color count array on both paths. Hence its spine weight q^X, X=sum_z z n_z, is common. Summing exact identities by that array and dividing q^X yields, for every count array n,
    sum_{proper c:counts=n} prod_i A_(c_i)(q)^ell_i
      =sum_{proper c':counts=n} prod_j A_(c'_j)(q)^ell'_j.           (1)
The original equality has thereby been upgraded to count-conditioned leaf partition sums.

## 3. Count-conditioned first and second moments

We prove a useful general lemma: for any two real weight vectors a,a' with equal total h, if (1) holds near q=1 for every unweighted count array, with real powers interpreted using positive A_z near 1, then their X-stratified first and second color moments agree. For this application the weights are nonnegative integers.

For fixed count array n, let U_z(c)=sum_{i:c_i=z}a_i and U'_z similarly. Write all moments as unnormalized sums over the respective coloring classes, which have equal cardinality. The class may be empty (then all moments zero). At q=e^s the first and second logarithmic derivatives of A_z at s=0 are
    mu_z=(6-z)/3, sigma_z^2=(6+12z-4z^2)/9.
Every product in (1) equals 3^h at s=0. The first derivative, divided by 3^h, equates sums of sum_z mu_z U_z. Since sum U_z=h, this equates the sums of sum_z z U_z. Permuting colors maps count arrays bijectively and all their identities are available; on the fixed class this gives the same equality with (0,1,2,3) replaced by each permutation p. The difference vector of first moments has sum zero and is orthogonal to every p; comparing two permutations differing by a transposition forces all its entries equal, hence zero.

The second derivative, divided by 3^h, equates sums of
    (sum_z mu_z U_z)^2 + sum_z sigma_z^2 U_z.
The already equal first moments cancel the linear variance term and the constant and linear terms from the square. For every p we therefore have p^T D p=0, where D is the symmetric difference matrix of the second color moments. Its row sums vanish since sum_z U_z=h and first moments agree. Thus write p^T D p in terms of the upper-left symmetric 3x3 matrix and the three differences p_i-p_3, i=0,1,2. The six permutations
    0123,0132,0213,0231,0312,1023
give the coefficient matrix on entries D00,D11,D22,D01,D02,D12:
    [9,4,1,12,6,4]
    [4,1,1,4,-4,-2]
    [9,1,4,6,12,4]
    [1,1,4,-2,-4,4]
    [4,1,1,-4,4,-2]
    [4,9,1,12,4,6]
with determinant -92160, nonzero. Hence D=0 (remaining entries from row sums). For each X, sum these first and second equalities over all count arrays n with sum z n_z=X. This is precisely the hypothesis of the all-length weighted-path moment theorem. It implies a=a' or reversal.

Apply this to (1) and a=ell,a'=ell'. This completes the proof of (UC) reconstruction.

## 4. Consequences and reproducibility

For ell=W a+u with a satisfying the bounded-cardinality property, each c in (UC) has |c dot a|>=1. Thus |c dot ell|>=W-m sum_i |u_i|>K as soon as W>K+m sum_i |u_i|. In particular a=1 meets the property. The same proof handles multi-parameter affine families whenever their large-scale directions span a vector with this property. If a sequence of collisions has ell(W)=W a+u for unbounded W, the finite family of forbidden slabs forces some fixed c with sum c!=0 to have c dot a=0. More generally, if the recession cone of one of the finite affine systems in the earlier finite decision theorem gives nonisomorphic collision points, every integer recession direction lies in that finite union of hyperplanes; by rational density and convexity the entire recession cone's projection on either side lies in one such hyperplane (possibly different hyperplanes on the two sides).

The count-conditioned derivative lemma is valid without (UC) whenever identities (1) can be independently established; this is a precise new intermediate target for exceptional small-scale cases. The theorem does not prove (1) from arbitrary PS4 equality: circuits joining unequal-cardinality color arrays are exactly the remaining obstruction to this approach.

[Exact diagnostic](../sims/check_ps4_cardinality139.py): projection determinant -92160, and uniform cardinality covariance uniqueness for every weak composition of m into m positions, m=2..9, local PASS (33,097 compositions). [Lean scalar certificate](../sims/PS4Cardinality139.lean): six-projection integer injectivity and integral endpoint/interior bounds locally kernel checked using omega, only propext and Quot.sound. These check the small algebra, not the entire analytic/circuit argument. Push-only CI pending. No original conjecture closure claimed.
