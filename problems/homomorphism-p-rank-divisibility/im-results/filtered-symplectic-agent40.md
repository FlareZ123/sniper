# Sharp two-height symplectic hosts and an exhaustive three-height binary case

Agent 40; issue #4273; 2026-12-13. Author-level companion results extending [the sharp-host bounds](sharp-class-two-hosts-agent40.md) (immutable blob 4315d299e75ce92e8190f10e6d4ee16f0c5fbc44). Independent reviews and external priority pending; no original Wang count.

## 1. New conclusions

Let R_h=Z/p^h. For any prime p and integers r,s>=0, every alternating pairing on

    U=R_1^(2r) direct sum R_2^d, d=2s or 2s+1,

with values in R_2 is a pullback along a group homomorphism of the standard perfect pairing on

    V=R_1^(2r) direct sum R_2^(2s).

The standard lower-height pair takes values in p R_2, and the upper-height pairs in R_2. The odd top dimension is allowed even though the target has one fewer cyclic direction there. This is an analytic theorem over arbitrary primes, not an extrapolation from small-field tests.

Consequently, using the sparse scalar-row reduction and central power adjustments of the sharp-host manuscript:

* For odd p and exponent cap p^2, or p=2 and exponent cap 2^3, if A=2m>=2 is even, the sharp uniform class-two host order is p^(e+6m).
* For A=2m+1>=3 in the same exponent cases, the upper bound improves to p^(e+6m+2) (m+1 lower pairs, m upper pairs), while the lower bound is p^(e+6m). This gap of one lower pair is not asserted closed.
* For p=2, exponent cap 2^4 and A=2, an exhaustive exact convolution establishes that every alternating form on R_1^2 + R_2^2 + R_3^2 pulls back from the standard pairing on that same module. Thus the sharp class-two host order is **2^16**.

The general multi-height sharpness problem remains open. In particular there is a genuine obstruction to trying to factor arbitrary odd-rank two-height blocks through only m pairs of each height (Section 6); this does not establish a lower bound for the actual hom table.

## 2. Split off full-order homogeneous pairs

Use the elementary fact that a homogeneous pair of cyclic order p^h with pairing of exact order p^h splits orthogonally as R_h^2. Given any other vector, its two pairings determine coefficients modulo p^h, so subtract the corresponding pair combination to make it orthogonal. If the vector has order p^k with k<h, the coefficients are necessarily divisible by p^(h-k), so the change respects all element orders. The resulting complement has exactly the remaining invariant factors by the direct sum decomposition.

Apply this to a full-order pair within either same-height block whenever present. A full-order entry in the lower block means its normalized value modulo p is nonzero; in the upper block it means the entry modulo p is nonzero. Splitting such a pair consumes one matching host pair and removes two cyclic directions of that height. Iterate until neither same-height block has a full-order entry. One may choose a new cyclic decomposition of the orthogonal complement at each step. The residual module has 2r' lower directions and 2s' or 2s'+1 upper directions with nonnegative r',s'. Relabel them r,s,d in the proof below.

The residual form, written in lower and upper source coordinates u and v, has lower-lower block zero, cross block p B for a matrix B of size 2r by d over F_p, and upper-upper block p C, where C is alternating over F_p. If r=0, the free upper block factors by ordinary alternating pivot elimination into s upper pairs, including the odd top dimension; if s=0 and d=0, the residual form is zero. The following construction covers s=0,d=1 as well, interpreting zero-dimensional matrices in the usual way.

## 3. Finite-field kernel selection

Put k=F_p, L=k^(2r) and T=k^d, d=2s or 2s+1. Let rho=rank B and let R=ker(B:T->L^*) have dimension d-rho. Set t=d-s, so t is s or s+1. We need a subspace K_T of T of dimension t such that

    rank(B restricted to K_T)<=r,
    C is zero on (K_T intersect R) x (K_T intersect R).            (1)

Set sigma=max(0,t-rho,t-r). Since rho<=2r and rho<=d,

    sigma <= ceil((d-rho)/2).

Indeed for d=2s the right side is s-floor(rho/2), and for d=2s+1 it is s+1-ceil(rho/2). Each displayed lower bound on sigma satisfies the corresponding upper bound. An alternating form on a field vector space of dimension D has an isotropic subspace of dimension at least ceil(D/2): split its nondegenerate part into symplectic pairs and include the radical. This holds in characteristic two. Choose an isotropic subspace S of R for C|R of dimension sigma. Also sigma<=t, and t-sigma<=rho and <=r. Choose t-sigma vectors with independent images in T/R, and take their span together with S as K_T. Then K_T intersect R=S, and rank(B|K_T)=t-sigma. This proves (1).

The annihilator in L of B(-,K_T) has dimension at least 2r-r=r. Choose an r-dimensional subspace K_L of that annihilator. Thus B(K_L,K_T)=0.

Let the lower host symplectic field space have standard perfect pairing J_L, and the upper host mod-p symplectic space have J_T. Choose maps

    X:L->k^(2r), W0:T->k^(2s)

with kernels K_L,K_T respectively and with images the standard Lagrangian of dimension r,s respectively. In coordinates these images are the first halves of their standard symplectic spaces. Both maps have isotropic images, so X^T J_L X=0 and W0^T J_T W0=0.

## 4. Construct the cross map and the upper lift

We record a simple alternating-linearization fact. If alpha:E->P^* is linear and D is an alternating form on E, then there exists a linear a:E->P such that

    D(v,w)=alpha(w)(a(v))-alpha(v)(a(w))

if and only if D vanishes on ker(alpha) x ker(alpha). Necessity is immediate. For sufficiency choose a basis of ker(alpha), extend it to E by a basis with independent alpha-images, and prescribe the evaluations of a on those independent dual vectors. On a kernel-basis/complement-basis pair the evaluation determines the required entry, and on complement pairs choose one triangular half of the evaluations to give D. These independent dual vectors impose no consistency restrictions. This constructs a linear a and works also in characteristic two.

On K_T the desired cross equation is

    X^T J_L Y = B(-, -) restricted to L x K_T.

As B(K_L,K_T)=0 and X maps onto a Lagrangian, this uniquely prescribes the second-half component Q of Y:K_T->k^(2r). Its kernel is precisely S=K_T intersect R. The first-half component P is free. By the alternating-linearization fact and C|S=0, choose it so that

    (Y^T J_L Y)|_(K_T x K_T) = C|_(K_T x K_T).

Extend Y linearly in any manner to T (for example by zero on a complement of K_T). The difference B-X^T J_LY vanishes on L x K_T, so there is a map Z:L->k^(2s) with

    X^T J_LY + Z^T J_T W0 = B.                                  (2)

Indeed W0 maps onto its s-dimensional Lagrangian and has exactly that kernel; its pairing with the complementary Lagrangian identifies arbitrary functionals on T/K_T. We can choose Z in this complementary Lagrangian.

Take the R_2 lift W~ of W0 with all rows in the first half, hence W~^T J_T W~=0 exactly. We want W=W~+pW1 such that

    W^T J_T W + p Y^T J_L Y = p C mod p^2.

The residual D=C-Y^T J_L Y vanishes on K_T x K_T. The alternating-linearization fact applied to W0, whose kernel is K_T, gives W1 with

    W0^T J_T W1 + W1^T J_T W0 = D.

Take any R_2 lifts of its coefficients. Expanding W^T J_T W modulo p^2 proves the desired equation. Finally the map

    (u,v) |-> (X u + Y(v mod p), p Z u + W v)

is an abelian group homomorphism from R_1^(2r)+R_2^d into R_1^(2r)+R_2^(2s). The lower self-pairing is zero, the cross pairing is pB by (2), and the upper pairing is pC by the lift. The perfect pairs previously removed are mapped isometrically into their matching host pairs. This proves the analytic theorem.

## 5. Sharp-host implications

All scalar central bracket rows in the full-spectrum realization can be confined to <=A directions of each height or to a single pair, by the sparse bracket localization theorem. For H=2 and A=2m, pad each row's two height blocks to dimension 2m. The theorem supplies its pullback into the same host V=R_1^(2m)+R_2^(2m). Each scalar central projection into R_e can then be extended to a genuine group homomorphism to the cyclic-center host, by the power adjustment in Section 5 of the sharp-host manuscript: the p^h-th powers of both the chosen target lifts and required twists lie in p^h R_e. All coordinate homomorphisms jointly separate the realizing group. The result is a uniform host of order p^(e+6m). The purity lower bound (and binary top-sign refinement) of that manuscript is exactly this number.

For A=2m+1, pad the lower block to 2m+2 and the upper block to 2m+1. The odd-top version of the theorem gives the host with m+1 lower pairs and m upper pairs. This proves the stated p^(e+6m+2) upper bound. Its construction is uniform in M.

For H=3 and p=2,A=2 the finite factorization theorem below supplies the corresponding pullback into one pair at each height. The scalar projection and power adjustment are unchanged. The resulting exponent-four-cap binary host (exponent dividing 16) with center R_4 has order 2^[4+2(1+2+3)]=2^16. The sharp-host lower bound equals 2^16, establishing sharpness here as well. These claims concern class-two hosts of the specified exponent cap.

## 6. Odd/odd obstruction to naive row factorization

If the lower and upper blocks both have odd dimension 2m+1, it is not true that every form factors into just m pairs of each height. Take zero same-height blocks and cross block pB with B an invertible (2m+1)-square matrix over F_p. Write the general homomorphism to the proposed host as in Section 4, with arbitrary X,Y,Z,W. The lower self-pairing forces X^T J_L X=0 and the upper self-pairing modulo p forces W0^T J_T W0=0. Thus rank X and rank W0 are each at most m. The cross matrix in any pullback is X^T J_L Y+Z^T J_T W0, of rank at most 2m. This contradicts the invertible B. This is a counterexample to that unrestricted matrix-factorization route, not a proof of failure of the minimal hom-table host: a different realization of the same modular table could avoid such rows.

## 7. Exact finite three-height binary certificate

The script [filtered_symplectic_h3.cpp](../sims/filtered_symplectic_h3.cpp) computes the complete support of the sum of three single-pair pullback sets, with one standard pair at each of heights 1,2,3. There are six source cyclic coordinates of heights (1,1,2,2,3,3). An alternating form into R_3 is specified by one normalized coefficient in R_min(h_i,h_j) for each pair i<j, so the coefficient group has cardinality 2^22=4,194,304.

For each host height h, the code enumerates every possible map of the six source generators into R_h^2 with their order caps. For an input generator of height k the coordinates range independently over multiples of 2^max(h-k,0). The determinant of the two image columns gives the pairing in R_h; multiplying or dividing by the indicated power of 2 normalizes to R_min(k,l), with exact divisibility by the order caps. A Boolean indicator in the full coefficient group marks each attainable single-pair form. The counts are:

| Host pair height | Map assignments | Distinct forms |
|---:|---:|---:|
| 1 | 4096 | 652 |
| 2 | 1048576 | 18316 |
| 3 | 16777216 | 19116 |

The product of the three Fourier transforms of these indicators, followed by the inverse transform, gives the convolution of their counts. Everything is computed exactly in F_998244353. The coefficient group is a product of cyclic factors of orders 2,4,8, all dividing 998244352; the standard primitive root 3 gives an invertible character matrix on each factor. The code applies the small cyclic transforms one factor at a time, and scales once by the inverse group size. The largest arithmetic sum has at most eight products of residues, less than 2^64, so the uint64_t accumulator cannot overflow. Hence a nonzero coefficient modulo this prime is a rigorous certificate that at least one representation exists as an integer count (the converse would not hold for a zero residue).

The complete run gives **zero zero coefficients** among all 4,194,304 entries; nonzero residue minimum 9984, maximum 295440. No random sampling or search cutoff is used. This proves the finite factorization claim for the full six-coordinate module. Any smaller per-height block is padded by zero directions and then restricted back. The script runs with a standard C++20 compiler and no external libraries. This is a reproducible exhaustive computational proof, not a Lean formalization.

Separately [two_height_factor40.py](../sims/two_height_factor40.py) implements the finite-field construction of Sections 3–4, using explicit linear solves and exact modular arithmetic. It passes 3360 reduced factorizations over p=2,3,5,7, covering 1094 distinct dimension/rank/intersection cases, including odd top dimensions. These tests are checks of the analytic proof, not its logical basis.

Remaining: general filtered symplectic factorization at more heights, and whether odd A can reach the lower host order through realizations more economical than arbitrary scalar-row factorization. The original issue's final-journal/priority hold is untouched.
