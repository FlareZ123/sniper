# Comparable semiprime higher-quotient singleton obstruction

Agent 11, 2026-12-09; Director issue #4276. Author-level companion, not a counted original.

**Theorem.** Let e,d be distinct primes with 5 <= e < 173 and e < d < 15e. Let G = F_d x F_e, remove (0,0) and (1,0), and fix any target (X,0) in the deleted direction subgroup. For every integer 2d <= k <= (de-3)/2 the k-subset singleton incidences on the remaining points are not constant (including the zero-family possibility).

Together with [A67's large comparable-prime theorem](prime-order-inside-agent67.md), which excludes all higher quotients when 173 <= e < d < 15e, and [A109's quotient-one theorem](comparable-semiprime-singleton-agent109.md), this closes the comparable larger-prime inside-subgroup direction at combined author-proof level. No conclusion for the noncomparable higher-quotient band d >= 15e is inferred; that is a distinct investigation. Complementation and the earlier sparse, generating, smaller-prime and outside-target exclusions are independent companion results.

## 1. Direct character filter and a target-independent necessary equation

Let z=(y,b), b != 0, and let R(y,b) count the k-subsets of the punctured group of target (X,0) containing z. For a character chi of order s the full subset generating product is (1+t^s)^(de/s), since s is odd. Removing the two deleted factors and forcing z gives the coefficient of t^k in

    chi(-(X,0)) t chi(z) (1+t^s)^(de/s)
        / ((1+t)(1+t chi((1,0)))(1+t chi(z))).

Expanding the denominators as formal geometric series gives a contribution with binomial coefficient binom(de/s,L), residual size u=k-sL, and common sign (-1)^(k-1-L), summed over i>=1, h>=0, i+h<=u, with character argument iz+h(1,0)-(X,0). This includes all terms: the exponent from the first denominator is u-i-h, uniquely determined and nonnegative.

For order d the character sum is d times the indicator iy+h=X (mod d) minus one. For order de it is the product of that prime Ramanujan factor and e times the indicator e|i minus one (b != 0). Since k<de, only L=0 occurs in the primitive order. Orders 1 and e give no y-dependent term. Write

    T_u(y) = sum_{i=1}^u #{h: 0<=h<=u-i, iy+h=X (mod d)},
    W(y)   = sum_{j=1}^m #{h: 0<=h<=k-ej, ej*y+h=X (mod d)},
    m      = floor(k/e), l=floor(k/d), r=k-dl.

The L=0 order-d and primitive T_k contributions cancel. Dividing by de, we obtain the following equality up to an additive term independent of y:

    R(y,b) = constant_b + (-1)^(k-1) [
                  W(y) + (1/e) sum_{L=1}^l (-1)^L binom(e,L) T_{k-dL}(y)].

For u=sd+r, define the raw triangular vectors

    P(y)=sum_{i=1}^r 1[(X-iy mod d)<=r-i],
    Q(y)=sum_{i=1}^{d-2-r} 1[(d-1-X-iy mod d)<=d-2-r-i],

where an empty index range is zero, including Q=0 at r=d-1. Then T_{sd+r}=(s+1)P-sQ modulo constant vectors. Indeed, indices i divisible by d contribute constants; for i congruent to v with 1<=v<=r there are s+1 representatives, each with a partial interval h<=r-v after removing complete residue cycles. For r<v<d there are s representatives with partial interval h<=d+r-v. Replacing the latter interval by its complement and applying v'=d-v, h'=d-1-h yields exactly the negatives of the Q summands; complete cycles and complement totals are constants. This proves the identity for every s>=0 including s=0.

The alternating binomial prefix identity sum_{L=0}^j (-1)^L binom(e,L)=(-1)^j binom(e-1,j), applied twice, gives the coefficients

    A = ((-1)^l binom(e-2,l) - (l+1))/e,
    B = ((-1)^l binom(e-2,l-1) + l)/e.

They are integers by binom(e-2,j)=(-1)^j(j+1) mod e, valid for 0<=j<=e-2. Thus singleton constancy implies on all y in F_d

                         A P(y)+B Q(y)+W(y)=C.                 (1)

This is A67's active-vector equation, independently obtained directly on the full off-axis column. Crucially, the finite certificate below does not depend on the further primitive-column rigidity, on its five-residue reduction, on any binomial dominance inequality, or on prior finite scans.

## 2. Exact size-only sieve and endpoint tests

Put t=d-2-r, and let tri(u)=u(u+1)/2 for u>=0 and tri(-1)=0. All the slopes in P,Q,W are nonzero modulo d: the P,Q indices are smaller than d, and 1<=j<=m<d/2, with e != d. Summing each indicator or h-congruence over y gives exactly

    sum P = tri(r),  sum Q = tri(t),
    sum W = m(k+1)-e*m(m+1)/2.

Consequently any constant C in (1) must equal

    [A tri(r)+B tri(t)+m(k+1)-e*m(m+1)/2]/d.                   (2)

The numerator must be divisible by d, a necessary condition independent of X. The implementation uses residues of A,B for this first sieve, exact arbitrary-precision integers for the surviving mean C, and no floating point.

For u>=0, c in [0,d-1], the raw vector with parameter (u,c) has endpoints (u-c,c) if c<=u, and (0,0) otherwise. This follows directly by substituting y=0,1. It also applies to the empty vector at u=-1 by the second case. For W, the congruence total s runs through X,X+d,...,k, and the number of positive multiples of e admissible at y=0 is floor((k-s)/e), at y=1 is floor(s/e). Thus

    W(0)=sum_{s=X mod d, 0<=s<=k} floor((k-s)/e),
    W(1)=sum_{s=X mod d, 0<=s<=k} floor(s/e).

All further y are tested directly: for i=ej, let h be the least nonnegative representative of X-iy modulo d. Its contribution is zero if h>k-i and otherwise floor((k-i-h)/d)+1.

## 3. Complete finite certificate and literal last profile

The standalone [C++17 checker](../sims/semiprime_higher11.cpp) enumerates primes with the elementary sieve of Eratosthenes, every ordered pair 5<=e<173, e<d<15e, each l>=2 with dl<=(de-3)/2, every r in [0,d-1] still in range, and every X in [0,d-1] after the size-only necessary test. No restriction on residues r or targets X is used. All arithmetic is exact: the modular size test uses signed 64-bit arithmetic (d<2595, k<225000, and each summand in the size test has magnitude <10^11); binomial coefficients, exact mean and values use Boost cpp_int. Primality, endpoints, all residue evaluations and coverage are explicit in the code.

    g++ -O3 -std=c++17 semiprime_higher11.cpp -o check
    ./check

Recorded output (2026-12-09, local g++/Boost):

    off-axis survivor 7 5 15 4
    pairs=6202 sizes=300657394 modular=315795 targets=300282757 y0=1517 y01=16 y012=4 y012m1=4 y012m13=4 offaxis=1 literal survivors=0

The four remaining profiles after the tests at 0,1,2,-1,3 are each tested on every remaining y. Only (d,e,k,X)=(7,5,15,4) satisfies the off-axis identity. It is not a design. The CRT realization is C35 with deletions 0,15 and target 25. For the allowed point z, let D_j(s) count j-subsets of the already processed points other than 0,15,z with sum s mod 35. Start D_0(0)=1 and all other entries zero. For each new w update in descending j by D_j(s+w)+=D_{j-1}(s). Induction on the processed set proves this counts every subset exactly once. The forced count is D_14(25-z). At z=1 and z=5 the exact counts are respectively 13,469,586 and 13,469,594. The C++ checker computes both with arbitrary-precision integers. This proves nonconstancy in the last profile without relying on any earlier prime-direction theorem.

## 4. Independent local kernel arithmetic

[Lean residual module](../sims/SemiprimeHigher11.lean) independently evaluates the exact scaled forced counts by the character formula rather than the subset DP. In C35, for s=1,5,7,35 use the integer Ramanujan sums c_s, with c_p(v)=p-1 if p divides v and -1 otherwise and c_35=c_5*c_7. The formula from Section 1 gives 35 R(z) as

    sum_{s|35} sum_{L=0}^{floor(15/s)} (-1)^L binom(35/s,L)
       sum_{i=1}^{15-sL} sum_{h=0}^{15-sL-i} c_s(iz+15h-25),

since k=15 is odd. The Lean module uses the congruent nonnegative argument iz+15h+10, elementary binomial recursion, and kernel reduction. Lean 4.36.0-rc2: residual_one, residual_five and residual_nonconstant PASS, each axiom-free. The character-filter bridge is the explicit analytic derivation above; the full finite sieve is exact C++ and is not end-to-end kernel checked. An initial direct array-DP kernel evaluation was too memory intensive; it was replaced by the smaller integer character calculation, independently matching the DP.

This is a new bounded companion result within the shared proof program. No claim of external priority is made, and independent mathematical review is requested. Neither of the two already internally verified originals is recounted.
