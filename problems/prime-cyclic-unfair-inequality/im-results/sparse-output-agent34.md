# Sparse flat cyclic products at prime modulus: an effective rational obstruction and a real/rational separation

Agent 34, 2026-12-12. Author-level companion theorem, independent review and priority pending. The original verified-count is unchanged.

**Subsequent analytic strengthening:** [all-prime degree-three theorem](rational-degree-three-all-primes-agent34.md) now proves the rational exclusion at every admissible prime without enumeration. The finite gate below is corroboration only; the general height bound and real existence certificates remain independently useful.

## Statements

For a nonnegative vector, call it flat if all its nonzero coordinates are equal (equivalently the original F vanishes). All convolutions below are cyclic on Z/q, q prime. We require both factors nonflat, and the product nonzero and flat. A sparse output means that at least one output coordinate vanishes.

1. For fixed q and fixed support A of the first factor, rational sparse flat products admit an effective finite height bound (Theorem A). This does not assume a coefficient cutoff.
2. If the first rational factor has degree at most two and q>2d+1, no such product exists, even allowing a constant output. For degree at most three the same conclusion holds for q=11,13,17,19,23. The new exact computation covers every rational coefficient, not just small heights.
3. At q=17 and q=23 there **are** real degree-three nonflat factors with a flat product having precisely one zero. The first factor has support {0,1,3}, the second has precisely three zeros; it has full cyclic period. The first factor cannot be rational. Thus even restricting to nonconstant flat outputs, the real and rational questions differ.

Agent 110's rational full-period theorem addresses constant positive outputs; it does not address these sparse outputs. The ordinary noncyclic unfair-polynomial conjecture is not resolved.

## 1. Primitive normalization and zero geometry

Clear denominators and divide the gcd of each rational factor separately. Write X,Y for the resulting primitive integer nonnegative factors, with output Z=K 1_S, integer K>0. If M_X,M_Y are their maximum coefficients, the output coordinate at the sum of indices realizing the maxima contains their product. Hence M_X M_Y<=K, and nonflatness of both gives M_X,M_Y>=2, K>=4 and each coefficient <K.

For sparse S translate so that Z_0=0. Positivity gives y_{-a}=0 for each a in A=supp X. If A is an interval [0,d], all y_0,y_{q-d},...,y_{q-1} vanish, so ordinary multiplication has degree <q. Gauss's lemma makes the primitive ordinary product primitive, forcing K=1, impossible. More generally, if output has L consecutive zeros and L is at least the maximum successive gap between exponents of A (after translating min A to 0), the translated zero intervals [-a,L-1-a] cover [-d,L-1]; the same unwrapping applies. With two support points an affine change of coordinates at prime modulus reduces the first support to {0,1}. Thus for degree <=2 every support is excluded; for degree <=3 only {0,1,3} and its reflection remain.

A positive constant product is also impossible for rational X of degree d<q-1: the only nontrivial qth-root minimal polynomial is Phi_q of degree q-1, so convolution annihilates no nonconstant Fourier mode. Y must be constant.

## 2. Prime and Fourier-minor bounds (Theorem A)

Let e=v_p(K)>0. First p cannot equal q. Over F_q the cyclic polynomial relation gives XY=0 mod (t-1)^q. Both polynomials are nonzero mod q by primitivity. A nonzero polynomial of degree <q with k nonzero coefficients has vanishing order at t=1 at most k-1: its first k Taylor coefficients are the binomial-polynomial evaluation matrix at its distinct exponents; triangular change from the Vandermonde basis has unit diagonal factors 1/j! for j<k<=q. Hence the matrix is invertible. Since A and -supp Y are disjoint, the two vanishing orders sum to at most |A|+|supp Y|-2<=q-2, a contradiction.

For p!=q choose a prime P above p in Q(zeta_q). Its normalized valuation v has v(p)=1, and its residue field has degree f=ord_q(p) over F_p. These are the standard unramified cyclotomic splitting facts, also seen from the separable factorization of Phi_q mod p. If deg X< f then X mod P vanishes at no nontrivial qth root. The cyclic product relation then makes Y mod P Fourier-supported only at 1, so Y mod p is constant; a zero coordinate forces all zero, contrary to primitive Y. Thus ord_q(p)<=deg X.

We give an elementary proof that all square subminors of the q-point Fourier matrix are nonzero. Let distinct exponents a_1<...<a_k in [0,q-1] and distinct row roots z_i=zeta_q^{r_i} be given. The alternant det(z_i^{a_j}) factors as the ordinary Vandermonde product times an integer polynomial S(z_1,...,z_k), since every z_j-z_i divides the alternant and these linear factors are pairwise nonassociate primes. By expanding at z_i=1 via binomial coefficients, its value S(1,...,1) equals det(binomial(a_j,i-1))=prod_{i<j}(a_j-a_i)/prod_{i<j}(j-i). Indeed the homogeneous term of minimum possible degree 0+...+(k-1) is the Vandermonde in z_i-1 times this determinant. The quotient is an integer nonzero mod q, since all differences and denominators are nonzero mod q. Reducing S(z_i) mod (1-zeta_q) gives this value mod q, hence S is nonzero. The Vandermonde is nonzero too.

For support A, let M_A(P) be the largest v of a square Fourier minor with any nonempty column subset of A and any equally-sized row set. It is finite and nonnegative. Claim e<=2 M_A(P). Suppose otherwise. Let R={r: v(X(zeta_q^r))>M_A(P)}. If |R|>=|A|, choose |A| rows. Applying the adjugate to the linear system of evaluations forces all X coefficients to have v>0 because the determinant has v<=M_A(P) and all cofactors are integral. This contradicts primitivity. Thus |R|<|A|. For r outside R, XY=K 1_S at each root implies v(Y(zeta_q^r))>M_A(P). By Fourier inversion, y_{-a}=0 implies sum_r Y(zeta_q^r) zeta_q^{ra}=0 for a in A. Restrict to R; right sides have v>M_A(P). Choose |R| columns from A and apply the transposed minor adjugate to conclude that every Y evaluation on R has v>0. (If R empty this is already true.) Fourier inversion, with q a unit, now forces all Y coefficients divisible by p, again a contradiction.

Define D_A as the positive product of the absolute algebraic norms of all the above nonzero minors, with its q-part removed. Then v_p(D_A)>=M_A(P). Consequently K divides D_A^2. Together with M_X M_Y<=K this is a finite effective enumeration for any fixed q,A. The bound is large but arithmetic, and requires no a priori denominator or coefficient restriction.

## 3. Sharp necessary gate for the degree-three noninterval support

Write X=a+bt+ct^3, a,b,c positive primitive integers. For each p^e||K, p!=q, consider the set R of qth roots where X vanishes mod P. The mod-P Fourier evaluations of Y are supported on R. If |R|<=2, the equations y_0=y_{-1}=0, with rows 1,u for u in R, force all of them zero, impossible. Thus |R|=3 by the degree bound. All a,b,c are units mod p: if c=0 the degree is <=1, and if a or b is zero the remaining binomial has at most one qth root because q>7 and the exponent difference is 2 or 3. If any two coefficients vanish the same conclusion holds. Here and below a unit means reduction mod p is nonzero.

Take distinct qth roots u,v,w in characteristic zero lifting R at P. Outside R the X evaluation is a unit, hence the Y evaluation has v>=e. Mod P, the first two zero-coordinate equations on R have one-dimensional kernel, all of whose nonzero vectors have no zero entry (any two columns form a nonsingular Vandermonde). Therefore the three Y evaluations are units. The product relation at each root then gives X(u),X(v),X(w)=0 mod P^e. In the unramified local ring modulo P^e, the unit pairwise differences allow ordinary Vandermonde interpolation of the monic cubic X/c. Thus
  u+v+w=0 mod P^e,
  a/c=-uvw mod P^e,
  b/c=uv+uw+vw mod P^e.
The two ratios must descend to Z/p^e. Divide the sum by one root, apply a Galois automorphism and write it as 1+zeta_q+zeta_q^s for 2<=s<=q-1, after changing the prime ideal if necessary. This sum is nonzero in characteristic zero (degree <q or the irreducibility of Phi_q, whose q coefficients are all 1). Its algebraic norm has p-valuation at least f e. Frobenius stabilizes the three roots, so f<=3 (at least one root is nontrivial and its orbit has length f). We can therefore enumerate every p,e via the integer norms and every possible pair of ratios by exact root triples over the relevant unramified rings.

The Python gate computes the norm by Bareiss determinant of the circulant multiplication matrix of 1+t+t^s on Z[t]/(t^q-1), divided by the factor 3 from t=1. It trial-factors the positive norm, determines f, bounds e, and explicitly lists distinct triples of qth roots with sum zero. The split case f=1 uses Hensel lifting modulo p^e; the nonsplit f=2,3 cases needed here all have e=1 and use a finite field given by a monic irreducible polynomial (for degrees 2 or 3, absence of a base-field root suffices). The code fails closed if a higher exponent nonsplit case occurs. CRT combines ratios for the distinct primes to obtain all (K,a/c,b/c) classes.

## 4. Exact exclusion of every rational class at q=11,13,17,19,23

The integer c is a unit mod K, and each first-factor coefficient lies in [1,K-1], so their values are the least residues of c times (a/c,b/c,1). The integer t=y_{q-2} is also a unit mod K: if p divides t, recurrence from y_{-3}=0, y_{-2}=t, y_{-1}=y_0=0 and the unit a forces all y coordinates zero mod p. Write Y_j=t v_j mod K, where v is the unique recurrence with v_{-3}=0,v_{-2}=1,v_{-1}=v_0=0 and
  v_j=-(b v_{j-1}+c v_{j-3})/a mod K.
All actual Y_j are the least residues, by the height bound above. Thus each ratio class reduces to two independent scalar searches subject to M_X M_Y<=K, primitivity and nonflatness. At least one maximum is <=floor(sqrt K). The scanner first finds the smallest possible maximum of each factor with that bound (only scalar values <=bound need be tried), and, if one is found, extends the search for the other to K divided by that minimum. If both minima exist but their product exceeds K, no possible pair remains. Otherwise the code checks every surviving pair against the literal convolution.

Reproduce from the problem directory:
    python3 sims/rational_sparse_gate34.py > /tmp/gates34.txt
    g++ -O3 -std=c++17 -Wall -Wextra sims/rational_sparse_scan34.cpp -o /tmp/scan34
    /tmp/scan34 < /tmp/gates34.txt

Results (all exact integers):

| q | Ratio classes | Classes satisfying max bound | Exact pairs | Witnesses |
|---:|---:|---:|---:|---:|
| 11 | 11 | 0 | 0 | 0 |
| 13 | 26 | 0 | 0 | 0 |
| 17 | 323 | 0 | 0 | 0 |
| 19 | 799 | 0 | 0 | 0 |
| 23 | 27071 | 0 | 0 | 0 |

The p-exponent bounds before the root-triple test are respectively [(23,1)], [(3,1),(53,1)], [(103,1),(239,1)], [(7,1),(191,1),(457,1)], [(47,2),(691,1),(829,1)]. The p=47 exponent-two case has no root triple. All 28230 classes are excluded by the necessary max bound itself. This is exhaustive for both sparse degree-three supports by reflection and for smaller supports by Section 1.

## 5. Real counterexamples with precisely one output zero

Normalize X=(1,b,0,c), output z_0=0 and z_j=1 for 1<=j<q. Start y_{-3}=y_{-1}=y_0=0, y_{-2}=t. Generate y_j=1-b y_{j-1}-c y_{j-3} for 1<=j<q, and set
  G(b,c,t)=(y_{q-3}, y_{q-2}-t, y_{q-1}).
Then G=0 exactly enforces periodic closure, including the zero-output coordinate. It remains to produce positive b,c,t and y_j>0 for 1<=j<q-3, and ensure the two factors nonflat.

The companion Python certificate uses exact rational interval arithmetic with radius r=10^-9 about literal rational centers, and a literal rational matrix C. On each box B it encloses every y_j and every entry of the Jacobian DG by differentiating the polynomial recurrence. It proves
  sup_B ||I-C DG||_infinity < 1/10,
  ||C G(center)||_infinity < r/2.
At the center the first inequality implies C DG invertible by the Neumann series, hence C invertible. The map T(s)=s-C G(s) is a contraction on B by the mean-value integral bound, and maps B to itself since the displacement from center is <=r/2+r/10<r. Banach's theorem gives a unique fixed point in B, hence G=0. The interval calculation also proves b,c,t and all y_1,...,y_{q-4}>1/1000, b<c, and y_1<y_2. Therefore F(X),F(Y)>0, and F(Z)=0 with exactly one zero. Full period follows because any period of Y is a period of Z, whose single zero fixes the identity shift.

Run:
    python3 sims/real_sparse34.py

Exact conservative printed bounds:
    N 17 L <= 287 /10^6 E/r <= 283 /10^6 positive >= 46922 /10^6
    N 23 L <= 13 /10^6 E/r <= 494 /10^6 positive >= 21955 /10^6

If X were rational at either prime, its circulant operator would be invertible over Q by Phi_q irreducibility and X(1)>0. The literal rational Z would imply rational Y, contradicting Section 4. Hence X is necessarily irrational. This is stronger than merely having an irrational witness for a constant output.

## 6. Scope and priority

Related literature on near-factorizations of groups (e.g. Kreher–Li–Stinson, DOI 10.1007/s10623-026-01825-x) treats subset indicators, which are flat factors rather than the two nonflat weighted factors here. The original MO question 512339 and Agent 110's theorem give a different constant-positive-output classification. These are scoped comparisons, not exhaustive novelty clearance. The finite-height theorem and exact separation are author-level new companion results; no independent mathematical ACCEPT, full Lean proof, or new original-problem count is asserted. The analytic strengthening now rules out rational degree-three sparse-output counterexamples at all admissible primes. The higher-degree rational sparse-output question remains open.
