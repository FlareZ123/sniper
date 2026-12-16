# Complete exclusion of positive two-deletion 2-designs in finite even abelian groups (Agent 71)

## Theorem

Let G be any finite abelian group of even order n, delete any two distinct points, and take all k-subsets of the remaining n−2 points with a prescribed sum x. For every nontrivial size 2≤k≤n−4, this family is never a positive 2-design.

This closes the even-order two-deletion pair-strength problem, not merely its central-size or sufficiently-large-order regimes. The proof combines (i) the exact exponent-dividing-four theorem, (ii) an explicit analytic/certified-polynomial cutoff n≥512, and (iii) a finite exhaustive exact scan of all remaining abelian types, deletion-direction representatives, sizes and targets for n≤510. It is an author-level companion; external novelty and independent review remain pending. No new original-problem count is claimed.

Normalize the deleted points to {0,a}, put U=G\{0,a}, v=n−2, N=n/2, H=2G, h=|H|, q=|G[2]|=n/h. Complementation reduces to 2≤k≤N−1. For k=2, positive uniform pair replication forces every pair to have the prescribed sum, impossible if v≥3. For k=3, a pair uniquely determines the third point, so λ=1 is necessary; replication (v−1)/2 is not integral since v is even. Groups of exponent dividing four are excluded by [the exact pair theorem](even-two-point-pair-obstruction-agent71.md), including the binary dependency. Below we may assume h≥3 and exponent E≥6 (even).

## 1. Exact moment identity and coefficient bound

We use the opposite-character identity derived in [the all-size asymptotic manuscript](even-two-point-all-size-asymptotic-agent71.md), reproduced here in its necessary form. For a character χ of order e let
    Pχ=(1−(−z)^e)^(n/e)/((1+z)(1+χ(a)z)),
    Fγ(χ)=Σ_{y∈G} γ(y)χ(y)/(1+χ(y)z),
    dγ(χ)=1/(1+z)+γ(a)χ(a)/(1+χ(a)z).
For a nontrivial test γ, Fγ vanishes unless γ∈<χ>, in which case χ^r=γ^(-1), 1≤r≤e−1, gives
    Fγ=n(−z)^(r−1)/(1−(−z)^e),
    Fγ Fγ^(-1)=n²(−z)^(e−2)/(1−(−z)^e)^2.
If a positive 2-design exists, choose order-two η and maximum-order ζ of order E, and write Δ=|1+η(a)|²−|1+ζ(a)|². Then necessarily
    0 = [z^(k−2)] Σ_{χ≠1} χ(−x) Pχ
           ((Fη−dη)(Fη^(-1)−dη^(-1)) − (Fζ−dζ)(Fζ^(-1)−dζ^(-1)))
        − Δ f [z^k] Σ_{χ≠1} χ(−x) Pχ,                   (1)
    f=k(k−1)/(v(v−1)).
Indeed the ordered distinct-pair moment of γ equals λ(|1+γ(a)|²−v), where λ=f times the block count. In the forced-point product the diagonal subtraction cancels between γ=η and ζ. The trivial character cancels exactly against the trivial block-count term by binom(v−2,k−2)=f binom(v,k). This gives (1). Also
    dη dη^(-1)−dζ dζ^(-1)=Δχ(a)/((1+z)(1+χ(a)z)).     (2)

Define the nonnegative integer bound
    B(e,t,s,m)=[z^m] (1+z^e)^(floor(n/e)−t)/(1−z)^s
for m≥0 and B=0 for m<0, in the ranges below where the numerator exponent is nonnegative. Expanding the numerator and s geometric denominators shows this bounds absolute coefficients of the corresponding products with numerator exponent ≤floor(n/e)−t and numerator period ≥e, denominator phases of modulus one, and remaining degree ≤m. Explicitly
    B(e,t,s,m)=Σ_{l=0}^{floor(m/e)} binom(floor(n/e)−t,l) binom(m−el+s−1,s−1).
All uses below have n≥512, so the artificial top is nonnegative. For actual full-G products with e'>k the product coefficient is zero; otherwise n/e'≥2. For single-F terms n/e'≥1, so no negative numerator exponent is used.

Let Q be an upper bound on q and Q4 an upper bound on the number of characters χ of order four with χ²=η. We use:
* h=3: Q=n/3, Q4=0. No order-four character exists because H has odd order.
* h≥4: Q=floor(n/4), Q4=Q if 4|n and 0 otherwise.
The equation χ²=η has either zero or exactly q solutions, by the homomorphism kernel, which justifies Q4. For the special q=2 singleton test below use Q4=2 if 4|n and 0 otherwise.

## 2. Explicit pair-moment dominance

Put j=floor((k−2)/2), D=binom(N−4,j), D'=binom(N−4,j−1), σ=η(a). Binomials with negative lower index are zero. The order-two contribution at χ=η from Fη Fη^(-1) together with its two cross terms with dη has a unit phase and absolute magnitude L as follows:
    σ=−1, k even: L=n(n−4) binom(N−3,j);
    σ=+1, k odd:  L=2n(n−6) D+4n D';
    σ=+1, k even: L=n(n−4) D−n(n−12) D'.             (3)
For example σ=+1 the full-G product is n²(1−z)^2(1−z²)^(N−4), and the cross contribution is −4n(1−z)^3(1−z²)^(N−4); extract degree k−2. For σ=−1 both are multiples of (1−z²)^(N−3). In our reduced range D≥D', and n≥512, so the displayed signed magnitudes are nonnegative.

The total remaining full-G product error is at most
    R1=n² (Q4 B(4,2,2,k−4)+(n+k) B(6,2,2,k−6)).     (4)
For η, e=4 requires χ²=η and at most Q4 choices; larger orders are even ≥6 with at most n choices. For ζ, χ∈<ζ> in the reversed membership statement ζ∈<χ> means χ generates the same cyclic subgroup of maximum order E; at most φ(E)≤E≤k choices if the product is nonzero, and none if E>k. The two-F product shift e−2 gives the remaining degree k−e.

The total remaining cross error (one F and one d) is at most
    R2=4n (Q4 B(4,1,3,k−3)+n B(6,1,3,k−4)+B(6,1,4,k−2)).  (5)
For η, the residue r=e/2 gives remaining degree k−e/2−1, and each d has two summands; use both inverse cross terms. For ζ, the residues r for generators χ of its cyclic subgroup are distinct, each in 1,...,E−1, so the sum of bounds B(6,1,3,k−r−1) is at most B(6,1,4,k−2) by geometric summation. The same applies to the inverse test; hence no factor n is needed in this last summand.

The error from the deleted-point product (2) and the block-count correction at order at least three is at most
    R3=4n (B(3,0,4,k−2)+f B(3,0,2,k)).              (6)
Here |Δ|≤4 and there are at most n characters. At order two, put P_s=[z^k] Pχ and Q_s=[z^(k−2)] Pχ/((1+z)(1+s z)) for s=χ(a)=±1. Explicitly:
    P_+ from (1−z)^2(1−z²)^(N−2), P_− from (1−z²)^(N−1);
    Q_+ from (1−z)^4(1−z²)^(N−4), Q_− from (1−z²)^(N−2).
By (2), the total remaining order-two error, including the χ=η deleted-point term, is at most
    R4=4(Q−1) max_{s=±1}|s Q_s−f P_s|.               (7)
Thus L>R1+R2+R3+R4 contradicts (1).

The choice of η is possible in the following cases:
* k even, a outside H: choose η(a)=−1.
* k odd, a in H or q≥4: choose η(a)=+1 (when a outside H, the kernel of evaluation on the dual of G/H has size q/2≥2).
* k even, a in H: choose any nontrivial η(a)=+1, using (3) for small k. For large k close to the middle we instead use the singleton test in section 3.
Only odd k with a outside H and q=2 lacks the indicated pair test; section 3 handles it.

## 3. Exact singleton tests for the remaining regimes

A positive 2-design implies a 1-design. The replication moment with η gives
    0=[z^(k−1)] Σχ χ(−x)Pχ(Fη−dη)
         +(1+η(a)) k/v [z^k] Σχ χ(−x)Pχ.             (8)
This follows from Σ_Uη=−1−η(a), and the trivial character cancels exactly as in the pair identity.

### 3.1. Odd k, q=2, a outside H

Here the unique order-two η has η(a)=−1. At χ=η, Pη=(1−z²)^(N−1), Fη=n/(1−z²), dη=2/(1−z²). With J=(k−1)/2, D1=binom(N−2,J), the exact leading magnitude is (n−2)D1. All other terms of (8) have absolute sum at most
    R5=n(Q4 B(4,1,2,k−2)+n B(6,1,2,k−3))
          +2n B(3,0,3,k−1).                         (9)
The F shift for order e is e/2−1; all remaining d terms are of order ≥3. The block-count term is zero. Thus (n−2)D1>R5 suffices.

### 3.2. Even k, a in H

For any order-two η, η(a)=+1, and every order-two χ has χ(a)=+1. Put j=(k−2)/2 and D1=binom(N−3,j). Summing the exact order-two terms of (8), using the order-two character orthogonality identity Σ_{χ≠1, χ²=1}χ(−x)=q 1_{x∈H}−1, gives
    2(−1)^j D1 (−nη(−x)+(2N/(N−1))(q 1_{x∈H}−1)).  (10)
For clarity, the single F term at χ=η is −2n(−1)^jD1 times its phase. For each order-two χ, the coefficient of −Pχ dη plus (2k/v) times the block coefficient equals
    2(−1)^j (3D1−D1prev−(j+1)/(N−1)(D1next−D1prev))
    =2(−1)^j (2N/(N−1)) D1,
by the adjacent binomial ratios D1next/D1=(N−3−j)/(j+1) and D1prev/D1=j/(N−2−j). This proves (10). Since q≤n/3, its magnitude is at least (2/3)n D1: indeed (2N/(N−1))(q−1)≤2n/3. The higher-order error is at most
    R6=R5+(2k/v)n B(3,0,2,k),                       (11)
with Q4 as in section 1. The same F and d coefficient bounds apply, and the added term accounts for the nontrivial higher block counts.

## 4. All n≥512 and k≥54: uniform analytic inequality

Let i=floor(k/3), M=floor(n/3), C=binom(M,i), R=N−4−M, j=floor((k−2)/2), D=binom(N−4,j). We have i≤M/2. For k≥54, j−i≥8 (check k=54,...,59 and translate by 6). Also j−i≤k/6≤n/12, so R−(j−i)≥n/12−4≥8. Vandermonde and monotonic binomial coefficients give
    D≥ C binom(R,j−i)≥ C binom(R,8).
For n≥512, R−7≥n/6−11≥n/7, and
    binom(R,8)≥(n/7)^8/8! > 100 n³
because 512^5>100·7^8·8!. Therefore
    C/D < 1/(100 n³).                               (12)
Every B in (4)–(11) is at most (k+1)^s C≤(n/2)^s C: each numerator binomial is bounded by C and every degree-m geometric coefficient is at most (k+1)^(s−1). There are at most k+1 numerator terms.

For the pair tests σ=−1 even or σ=+1 odd, (3) is at least (3/4)n²D. From Q4≤n/4, k≤n/2, f≤1, equations (4)–(6) have sum ≤3n^5 C <(3/100)n²D. For the order-two term, |Q_s|≤16D and |P_s|≤2 binom(N−1,j+1). The binomial ratio
    binom(N−1,j+1)/D
       =(N−1)(N−2)(N−3)/((j+1)(N−2−j)(N−3−j))
       ≤5N/(j+1)
holds for N≥256 and j≤(N−3)/2. Also f≤9(j+1)^2/N² since k≤3(j+1), v(v−1)≥N². Hence f|P_s|≤45D. Equation (7) gives R4≤4(n/3)(16+45)D<82nD. Consequently the entire error is less than (3/100+82/512)n²D, strictly smaller than the leading magnitude.

For the two singleton cases, D1≥D (by binomial monotonicity in the even case; in the odd case by Vandermonde with two extra top elements and one extra lower index). Equations (9),(11) give R5,R6≤n^4 C < n D1/100, since 2k/v≤1 and Q4≤n/4. Both leading magnitudes, (n−2)D1 or (2/3)nD1, dominate. This completes the entire large-k regime analytically.

## 5. All n≥512 and 4≤k<54: exact polynomial certificates

The remaining finitely many k are handled uniformly over infinitely many n, not by numerical testing. Fix k and an even residue of n mod 12. Let nbase be the least such integer ≥512, and write n=nbase+12T, T a nonnegative integer. Every binomial top appearing in (3)–(9) is affine in T (n/2, floor(n/3), floor(n/4), floor(n/6), and constants); every lower index is fixed. Each B is a finite sum of these binomial polynomials. Also Q,Q4 are affine or constant on each residue, including the h=3 case only when 3|n.

For pair margins multiply by den=v(v−1)>0 to remove f. To certify the maximum absolute bound in (7), verify all four polynomials
    den(L−R1−R2)−4n(den B(3,0,4,k−2)+k(k−1)B(3,0,2,k))
      −4(Q−1) ε (den s Q_s−k(k−1) P_s),
    s,ε∈{−1,+1}.
Each has degree at most k+6 (the bound follows directly from fixed-index binomial polynomials and the at-most-four extra powers of n; it is deliberately loose). Use both σ choices for even k, the positive σ choice for odd k, and h=3/h≥4 as applicable. For odd k in the q=2 outside-H regime, certify the singleton polynomial (n−2)D1−R5. No singleton test (10) is required for these small even k, since the σ=+1 pair margins suffice.

The exact [polynomial certificate](../sims/effective_even_pair71_certificate.py) computes every polynomial's first 61 integer values (T=0,...,60), then its successive forward differences at zero. Its degree bound is 59≥k+6. It verifies f(0)>0 and Δ^i f(0)≥0 for every i≤59, and the next difference is zero. The Newton formula for a polynomial of degree ≤59,
    f(T)=Σ_{i=0}^{59} Δ^i f(0) binom(T,i),
then proves strict positivity for every integer T≥0. This is a finite exact arithmetic certificate for all n≥512, not extrapolation. Run:
    python3 effective_even_pair71_certificate.py
Output:
    n mod 12=8: 325 positive polynomial margins
    n mod 12=10: 325 positive polynomial margins
    n mod 12=0: 625 positive polynomial margins
    n mod 12=2: 325 positive polynomial margins
    n mod 12=4: 325 positive polynomial margins
    n mod 12=6: 625 positive polynomial margins
    PASS 2550 polynomial margins, 153000 nonnegative Newton coefficients; large-k arithmetic PASS

## 6. Exact finite remainder n≤510

The [C++ exact scanner](../sims/finite_even_pair71.cpp) uses Boost cpp_int for all block and incidence counts. It handles every even n from 10 through 510, every invariant-factor chain with exponent >4, and every nonzero deletion direction up to a justified subgroup of automorphisms. Sizes k=4,...,N−1 and all x∈G are covered. Smaller reduced sizes and exponent dividing four were already proved analytically.

### Coverage and counting algorithm

1. Enumerate all chains d1|d2|...|dr, d_i≥2, product n. By the classification of finite abelian groups these cover all types. For a block of equal moduli d repeated r times, an invertible matrix over Z/d sends any coordinate vector to (g,0,...,0), g=gcd(d, all coordinates), with g=d interpreted as zero. Proof: over each prime-power factor of d, select a coordinate of minimal valuation, scale it by a unit to the desired gcd, clear the other coordinates, and combine the invertible matrices by CRT. Thus independently choosing a divisor g|d for each equal-modulus block and removing the all-zero direction covers every a≠0; additional orbit coincidences are harmless.
2. Count the full-G fixed-sum subsets using exact character-order sums:
       T_k(x)=(1/n) Σ_{e|gcd(k,E)} (−1)^(k+k/e) binom(n/e,k/e) R_e(x),
       R_e(x)=Σ_{d|e} μ(e/d)|G[d]| 1_{x∈dG}.
   The second identity is Möbius inversion of character orthogonality on the annihilator of dG. All group torsion sizes and membership tests are computed coordinatewise. The k=0 row is the delta at zero.
3. Remove 0 and a in succession by exact recurrences D_k(x)=T_k(x)−D_(k−1)(x) and P_k(x)=D_k(x)−P_(k−1)(x−a). Each row is checked nonnegative and its sum equals the corresponding full binomial count.
4. For each positive B=P_k(x), a 2-design needs integer r=kB/v and λ=k(k−1)B/(v(v−1)). Also E divides r−λ: summing the group sums of all blocks containing y yields r x=(r−λ)y+λ S_U, where S_U is the sum of U. For any g∈G, some y,y+g both lie in U since at most four points are forbidden, so subtraction gives (r−λ)g=0. Hence E|(r−λ). The scanner applies the equivalent combined divisibility modulus to B, then the necessary group identities r x=λ S_U and B x=r S_U. These are only necessary filters.
5. For every remaining candidate, compute every point incidence by the exact alternating forced-point sum
       r_y(k,x)=Σ_{i=1}^k (−1)^(i−1)P_(k−i)(x−iy).
   Reject upon any r_y≠r. For singleton survivors, compute all distinct-pair incidences by a second forced-point expansion
       r_{y,w}(k,x)=Σ_{i=1}^{k−1}(−1)^(i−1) r_w(k−i,x−iy).
   Compare to λ. A surviving candidate would be a genuine positive 2-design; no heuristic or probabilistic filter is used.

### Reproducible output

Compile and execute the three disjoint finite ranges (third argument 0 skips exponent ≤4):
    g++ -O3 -std=c++17 finite_even_pair71.cpp -o finite_even_pair71
    ./finite_even_pair71 320 10 0
    ./finite_even_pair71 448 322 0
    ./finite_even_pair71 510 450 0

| Order range | Group types | Direction reps | Size/sum profiles | Divisibility survivors | Group-sum survivors | Singleton survivors | Pair survivors |
|---|---:|---:|---:|---:|---:|---:|---:|
| 10–320 | 410 | 5,210 | 112,321,674 | 94,414 | 81,402 | 2,345 | 0 |
| 322–448 | 185 | 3,221 | 243,527,936 | 42,334 | 41,879 | 201 | 0 |
| 450–510 | 82 | 1,329 | 152,151,184 | 14,129 | 4,751 | 9 | 0 |
| Total | 677 | 9,760 | 508,000,794 | 150,877 | 128,032 | 2,555 | 0 |

An additional cross-check including exponent ≤4 through order 128 gave 159 types, 1,416 direction reps, 5,073,050 profiles, and no pair survivors. The finite theorem relies on the explicitly bounded exhaustive scan, not this cross-check.

Combining sections 4–6 with the exact exponent-dividing-four and k=2,3 cases proves the theorem for every even finite abelian group, all two-point deletions, all target sums, and all nontrivial sizes. This does not classify every positive 1-design at higher exponents, nor settle the remaining odd-order two-deletion frontier. Independent mathematical review and scoped external priority assessment are requested before any promotion beyond author-level companion status.
