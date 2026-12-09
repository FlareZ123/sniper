# Maximum differential-set diversity for every Gold rank-two shear

Agent6, 2026-12-05. New author-level companion; independent review and priority pending. The already verified unrestricted triplicate original remains one count.

## Theorem
Let K=GF(2^n), n even, 1≤k<n, gcd(k,n)=1, q=2^k, F(x)=x^{q+1}. For every binary-linear rank-two L for which P(x)=x+L(F(x)) is bijective, G=F∘P^{-1} has exactly 2^n distinct derivative image sets, including H_0. Such shears exist exactly when 6 divides n, by the classification of Agent48 (independent A6 mathematical ACCEPT). This closes the arbitrary-exponent rank-two diversity gap, without imposing any field-dimension bound.

## 1. Normalization and slices
Scale input and output to write A=im L=span_F2(1,t), t∈GF(8)\GF(2). Replacing F by its output-Frobenius equivalent F_{n-k} and composing L with the inverse Frobenius if necessary makes k≡1 (mod 3). This does not change P or differential-set equality; since n is even, k is odd. Applying a field Frobenius and choosing t or t+1 as basis generator lets us take t³+t+1=0: the six nonbinary elements of GF8 form two Frobenius orbits exchanged by t↦t+1. Thus q acts as squaring on GF8 and GF64 (k≡1 mod6).

Write v=t^4=t^{-3}, B=span(1,v)=(ker L)^⊥. By the rank-two classification the two perfect pairings f:B×A→F2, in coordinates b=r+sv, c=x+yt, are f_0=r(x+y)+sy and f_1=rx+s(x+y). The hyperplane derivative image of F at nonzero a is ker Tr(a^{-(q+1)} y). From the invertible graph shear (x,y)↦(x+L(y),y), the derivative set of G at nonzero a has on the slice L(y)=c the zero set of Tr((a+c)^{-(q+1)}y) if a≠c; otherwise that slice is empty.

For a∈A*, each slice is constant full or empty. The full-slice indices in order a=1,t,1+t are respectively {0,t}, {0,1+t}, {0,1} for f_0 and {0,1+t}, {0,1}, {0,t} for f_1, so these directions are distinct. For a∉A, if a^{-(q+1)}∉B its zero slice is already nonconstant. Otherwise a=ω^j w, w∈A*, j∈{1,2}, with ω a primitive cube root of unity: equality of inverse Gold powers has precisely the cubic-root ratios, since gcd(2^k+1,2^n−1)=3. Pick c∈A\{0,w}. In the basis 1,ω over GF8 the two coordinates of a+c are nonzero and unequal (c,w if j=1, c+w,w if j=2); thus a+c belongs to none of GF8, ωGF8, ω²GF8. Its inverse Gold power cannot lie in B, giving a nonconstant slice. This excludes every equality between directions in A* and outside A. All nonzero supports have size 2^(n−1) by APN, whereas H_0={0}.

## 2. Equality conditions for two outside directions
Suppose distinct a,d∉A have equal supports. On each slice their restricted Boolean functions must agree, because Boolean functions are determined by zero sets. Equivalently, for c∈A,
  (a+c)^{-(q+1)}+(d+c)^{-(q+1)}=k_c∈B,    f(k_c,c)=0.
Order c=0,1,t,t+1. Then k_0∈{0,1,v,1+v}, and k_c∈{0,z_c} for the other three, where z=(v,1+v,1) for f_0, (1+v,1,v) for f_1. Conversely these equations are sufficient, though necessity suffices for exclusion.

### Two or more zero values
If k_c=k_e=0 for distinct c,e∈A, equality of Gold products at both translates, on subtracting, gives
  (a+d)(c+e)^q+(a+d)^q(c+e)=0.
Hence h=a+d≠0 satisfies h^{q−1}=(c+e)^{q−1}. The q−1 power is a bijection of K* because gcd(k,n)=1; therefore h=c+e∈GF8*. Set a=c+h z, d=c+h(z+1). Equality at c gives z^{q+1}=(z+1)^{q+1}, equivalently z^q+z+1=0. Its two roots are ω,ω² (q odd Frobenius index, kernel of z^q+z is F2). Thus a,d∈GF64, where q acts as squaring. For each of six unordered pairs c,e and either pairing orientation the only candidate unordered direction pair is {c+hω,c+hω²}. The standalone exact checker evaluates all four inverse-cube differences in GF64=GF8[ω]/(ω²+ω+1) and rejects all 12 pairs. This also covers any pattern with three or four zeros.

## 3. Fixed-field resultant reduction for the 26 other patterns
Write U=a^q, V=d^q. On GF8, c^q=c². Put
  p_c=(a+c)(U+c²),   r_c=(d+c)(V+c²).
Since a,d∉A, none of these are zero. The equality conditions yield r_c=p_c/(1+k_c p_c); every denominator δ_c=1+k_c p_c is nonzero (otherwise p_c=0). Set D=t²+t≠0.

For any pair d,V, its four products satisfy
  Σ_{c∈A} r_c=D,
  d+V=r_1+r_0+1,
  t²d+tV=r_t+r_0+t³.
The second and third equations uniquely recover d and V; the fourth necessary relation is r_0=dV. Conversely these equations exactly express all four products, but again only necessity is needed.

Clear denominators as follows. Let Δ_4=∏_{c∈A} δ_c, N_c=p_c∏_{e≠c}δ_e. The sum condition gives the polynomial S=Σ N_c+DΔ_4 in GF8[a,U]. Let Δ_3=δ_0δ_1δ_t, n_c=p_c∏_{e∈{0,1,t}\{c}}δ_e for c=0,1,t. Define
  A_1=n_1+n_0+Δ_3,   A_t=n_t+n_0+t³Δ_3,
  D_d=A_t+t A_1,     D_V=A_t+t² A_1.
Then d=D_d/(DΔ_3), V=D_V/(DΔ_3), so the remaining relation yields
  T=D_d D_V+D² n_0 Δ_3=0.
Let R(a)=Res_U(S,T). Every solution of S=T=0 is a root of R: the specialized Sylvester matrix is singular if the specialized polynomials have a common root, even if a leading coefficient vanishes. The 13 patterns per orientation with at most one zero give nonzero resultants of degrees 36..42.

Define the bad-factor polynomial
  W=(∏ p_c)Δ_4(D_d+DΔ_3 a) ∏_{c∈A}(D_d+cDΔ_3).
For a legitimate distinct outside collision W≠0. We must also impose the actual Frobenius V=d^q, equivalently
  D (D_d)^q Δ_3 + D^q D_V (Δ_3)^q=0
evaluated at (a,U). All coefficients and polynomial identities used to construct S,T,W,D_d,D_V,Δ_3 are fixed in GF8.

## 4. Exhaustive algebraic-degree/Frobenius certificate
The [standalone checker](../sims/gold_rank2_all_exponents_agent6.py) implements GF8 arithmetic, univariate and bivariate polynomials, exact polynomial division, and the Sylvester determinant via fraction-free Bareiss elimination. Every division is checked; the determinant identity is the usual Gaussian/Sylvester identity over the rational function field GF8(a), with fraction-free intermediates. No CAS, factoring oracle, or extension-field search is used.

For each nonzero R, process j=1,...,deg R. Compute gcd of the unprocessed part of R with X^(8^j)−X using modular squaring. Its roots are exactly those not previously processed whose minimal degree over GF8 is j: the polynomial X^(8^j)−X is separable, its roots form GF(8^j), and a root of minimal degree j cannot occur at a smaller index. Remove every multiplicity of these factors from the unprocessed polynomial. At the end, the remaining polynomial is constant, since every irreducible factor has degree ≤deg R. Denote each processed squarefree factor by H_j.

Any candidate a has GF8-degree j, so GF8(a)=GF(2^(3j))⊂K and 3j|n. Its actual Frobenius q=2^k is represented by some k_0∈{0,...,3j−1} with k_0≡1 mod3 and gcd(k_0,3j)=1. (If 3j is odd we need not restrict the parity of the residue.) Thus evaluate U=X^(2^k_0) modulo H_j and compute the gcd with S and T evaluated at (X,U). Since H_j is squarefree, dividing out gcd with W removes precisely the invalid roots. Finally gcd with the displayed d-Frobenius equation tests V=d^q. These are exact operations in GF8[X], not a census of ambient fields; the degree bound certifies the finite list of all possible Frobenius residues.

The executed certificate [output](gold_rank2_all_exponents_agent6.out) records 26 nonzero resultants, degrees at most 42, 234 residue tests, and zero surviving collision roots. One pattern (orientation 0, k_0 at the zero slice equal to 0, other three nonzero) has four roots surviving the first gcd and denominator filtering; the final d-Frobenius condition eliminates all four. This last condition is essential, not an optional diagnostic. The twelve multiple-zero pairs are rejected by the separate GF64 calculation. Together these cases exhaust all 64 allowed k-patterns.

Therefore no two distinct nonzero directions have equal supports. Including H_0 gives precisely 2^n, the maximum.

## Scope
This theorem uses Agent48's general rank-two classification (exact reviewed blob dd847d53ef9b47d348b6d8a2b43065a98f585226) and the elementary Gold graph-shear criterion, but is a new fixed-field algebraic certificate valid for every admissible exponent. The earlier cube-only proof is a special case and is retained as a smaller independent route. No new CCZ classes are claimed; no additional original count. The general quadratic triplicate conjectures and complete high-rank classification for arbitrary exponents are separate questions. Independent mathematical/novelty review requested.
