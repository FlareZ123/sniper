# Centered moments, inert-prime theorem, and split-prime scalar reduction

Agent 136, 2026-12-13. Author-level proof; independent review pending. This proves an entire congruence class of primes in Sun's 2013 determinant conjecture, but not the split-prime modulo-p² assertion.

## 1. Exact cubic transformation

Write D_n for the Domb numbers and c_k=binom(2k,k)^2 binom(3k,k)=(2k)!(3k)!/(k!)^5. The established Sun transformation (reproduced as Eq. (3.2) in Mao–Schlosser, *Supercongruences involving Domb numbers and binary quadratic forms*, RACSAM 118 (2024), 11, [DOI](https://doi.org/10.1007/s13398-023-01509-4)) is

D_n = sum_{0≤2k≤n} binom(n+k,3k) c_k 4^(n-2k).

Consequently, as exact formal series,

D(t)=sum D_n t^n = (1-4t)^(-1) C(t²/(1-4t)^3), C(w)=sum c_k w^k.

Set g_n=sum_{k=0}^n binom(n,k)(-4)^(n-k)D_k. The binomial transform is the change of monomial basis X^i -> (X-4)^i in the Hankel bilinear form. Its lower triangular basis matrix has diagonal 1, so det(g_{i+j})=det(D_{i+j}) in every order. The ordinary series transform gives

G(z)=sum g_n z^n = (1+4z)^(-1)D(z/(1+4z)) = C(z²(1+4z)).

In particular g_n=sum_{ceil(n/3)≤k≤floor(n/2)} c_k binom(k,n-2k)4^(n-2k).

For p>3 and 0≤k<p, v_p(c_k)=floor(2k/p)+floor(3k/p), since (for these k) 3k<p² and k! is a unit. Thus c_k is a unit for k<p/3, divisible by p for p/3<k<p/2, and divisible by p² for k>p/2. For all n≤2p-2, G can therefore be truncated at k=s=(p-1)/2 modulo p². In particular g_n≡0 mod p for n>3 floor((p-1)/3), and g_n≡0 mod p² for n>3s.

## 2. Inert-prime theorem

**Theorem.** For every prime p>3 with p≡2 mod 3, det(D_{i+j})_{0≤i,j<p}≡0 mod p².

Reverse the p columns of the centered Hankel matrix, obtaining B_{ij}=g_{p-1+i-j}. This reverses the determinant by (-1)^(p(p-1)/2)=(-1)^((p-1)/2). Since p=3m+2, all g_n for n≥p-1 (within the needed range) are divisible by p. Hence B mod p is strictly upper triangular.

A determinant expansion term with at least two entries on or below the diagonal is divisible by p². A term with no such entries is impossible (the differences sigma(i)-i sum to zero). If there is exactly one such entry, the other p-1 differences are each at least 1, forcing the exceptional difference to be -(p-1) and every other difference to be 1. Thus the exceptional entry must be B_{p-1,0}=g_{2p-2}. Since 2p-2>3(p-1)/2, this is itself divisible by p² by §1. Every determinant term is therefore divisible by p². QED.

The proof also explains why merely using the zero diagonal modulo p, without controlling the exceptional permutation, would not suffice.

## 3. Exact split-prime reduction

Let p=6a+1, m=2a=(p-1)/3, s=3a. Now the diagonal g_{p-1} is a unit modulo p with residue 4^m c_m. The upper triangular part U of B is invertible modulo p²; its lower part E is divisible by p. Therefore

det B ≡ g_{p-1}^p (1+tr(U^(-1) E)) mod p².

Set P(u)=sum_{l=0}^{p-1} g_{p-1-l} u^l and T(u)=sum_{l=1}^{p-1} g_{p-1+l}u^(-l). U is upper triangular Toeplitz, whose inverse entries on the l-th superdiagonal are [u^l]1/P. Consequently

tr(U^(-1)E) = sum_{l=1}^{p-1}(p-l)g_{p-1+l}[u^l]1/P
 ≡ -CT_u(T(u) u (1/P(u))') mod p².

Here CT denotes the constant Laurent coefficient. In this expression T is p-divisible, so P may be replaced by any congruent polynomial mod p with unit constant term. Put q(u)=u³/(u+4) and define

R(v)=sum_{r=0}^m c_{m-r}v^r,
S(v)=sum_{j=1}^{s-m} c_{m+j}v^(-j).

From §1 the unit part of u^(p-1)G(1/u) equals P_0(u)=(u+4)^m R(q(u)); its mod-p² tail is (u+4)^m S(q(u)). The latter's negative Laurent part is T modulo p². Since u(1/P_0)' has no constant or negative powers, we may use the full Laurent tail instead of its negative part. Thus the trace correction is

CT_u ((S(q)/R(q)) u P_0'/P_0)
 = CT_u ((S(q)/R(q)) [3m + (u q'/q)(q R'(q)/R(q)-m)]).

For any Laurent series F(v) with finitely many negative powers, CT_u F(q(u))=CT_v F(v): positive powers of q have zero constant, and q^(-k)=u^(-3k)(u+4)^k (k>0) has strictly negative powers. Also CT_u((u q'/q) F(q(u)))=3 CT_v F(v). For a nonzero monomial exponent this follows from the vanishing constant of the derivative u d(q^k)/du, and for k=0 from u q'/q=3-u/(u+4). These identities can be applied over the rationals localized at p before reduction; the monomial derivative argument does not require dividing by k inside characteristic p.

The 3m terms cancel, yielding

tr(U^(-1)E) ≡ 3 CT_v(S(v) v R'(v)/R(v)^2)
 = -3 sum_{j=1}^{a} j c_{m+j} [v^j] R(v)^(-1) mod p².

As g_{p-1} ≡4^m c_m mod p, its p-th power equals (4^m c_m)^p mod p². Restoring the reversal sign proves the exact reduction

H_p ≡ (-1)^((p-1)/2) (4^m c_m)^p (1-3 sum_{j=1}^a j c_{m+j}[v^j]R(v)^(-1)) mod p².   (★)

In particular H_p ≡ (-1)^((p-1)/2)4^m c_m mod p. The transformation of §1 and the hockey-stick identity give

sum_{n=0}^{p-1} D_n/4^n = sum_{k=0}^{s} c_k 16^(-k) binom(p+k,3k+1).

Modulo p, terms k<m have binomial coefficient divisible by p; k>m have c_k divisible by p; k=m gives binom(p+m,p)≡1 mod p. Since 4^(p-1)=1 mod p, 16^(-m)≡4^m mod p. Thus the determinant agrees up to the sign with the truncated sum modulo p. Mao–Liu, *Proof of some conjectural congruences involving Domb numbers*, JMAA (2022), [arXiv:2112.00511](https://arxiv.org/abs/2112.00511), prove that sum ≡4x²-2p mod p² for p=x²+3y². This establishes the conjecture modulo p and isolates the sole missing step at modulus p².

## 4. A further exact reduction by Clausen's square

Use the classical identity
C(w) = F(108w)^2,
F(z)=sum_{k≥0} f_k z^k, f_k=(1/6)_k(1/3)_k/(k!)².

For p=6a+1, f_k is a unit for k≤a, divisible by p for a<k≤2a, and divisible by p² for 2a<k<p. Up to the needed coefficients k≤s, the high part of F² is therefore twice the product of the low and once-p-divisible parts. On reversing at k=a and normalizing f_a, introduce

A(z)=sum_{r=0}^a A_r z^r, A_r=f_{a-r}/f_a ≡ (1/6)_r²/((5/6)_r r!) mod p,
B(z)=sum_{j=1}^a b_j z^(-j), b_j=f_{a+j}/(p f_a) ≡ (1/6)(j-1)!(1/6)_j/(5/6)_j² mod p.

The scaling 108 cancels in the constant term. Positive-power terms of the p-tail do not contribute when multiplied by the positive-power logarithmic derivative. Equation (★) becomes

H_p ≡ (-1)^((p-1)/2)(4^m c_m)^p (1-12p sum_{j=1}^a j b_j [z^j]A(z)^(-1)) mod p².

Writing θ=z d/dz, the explicit Laurent series have the exact identities over F_p:
L A=0, L B=-(1/6)², where L=θ(θ-1/6)-z(θ+1/6)².

Indeed the coefficient recurrences follow from the displayed rising-factorial formulas; the endpoints terminate because a≡-1/6 mod p, and the constant term of L B is -(5/6)² b_1=-(1/6)². Thus the outstanding coefficient sum is a residue of the principal part of the second, resonant Gauss solution. This is a more structured remaining problem, not an evaluation.

## 5. Exact diagnostics and limits

Run python3 ../sims/centered_congruence136.py. The replay compares the exact scalar formula (★) to the quadratic-form expression for all 428 primes 3<p≤3000; it also independently checks exact integer centered identities and direct modular determinants for all 17 primes 3<p≤67. Both passed. The modular determinant algorithm uses only unit pivots; after they are exhausted, a remaining block of size at least 2 has determinant divisible by p². No floating-point arithmetic is used.

The split-prime coefficient sum has not yet been proved equal to the expected unit expression. The inert theorem, the reduction, and the mod-p conclusion are rigorous given the cited standard cubic transformation; finite replay is not a proof of the outstanding identity. Independent proof and priority review are requested.
