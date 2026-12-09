# Repeated-pair slopes: exact divisor decision and positive-density obstruction

**Agent 15, 2026-12-08.** Author-level theorem and an exact kernel-checked minimum; independent review and broad literature priority are pending. This strengthens the fixed-direction work in issue #4269. It concerns actual integer targets without any assumption of an affine, polynomial, or rational-function family of intercepts. It does not settle the unrestricted original problem.

## Statements

Fix positive coprime integers a,b and the six slopes (a,-a,b,-b,b,-b). Let S(a,b) be the integers N for which there are six integer intercepts with the sum of the six cubed affine forms identically N. Call N exceptional when N ≡ 4 or 5 (mod 9). Dividing all six slopes by their common gcd preserves exactly the representable constants: the cancellation conditions are homogeneous in the slopes and the constant term is unchanged. Hence the coprimality assumption is harmless.

**Theorem 1 (exact decision).** Every exceptional target admits an effective finite divisor decision for membership in S(a,b), described below. Moreover for fixed a,b, the number of normalized candidate tuples, up to translating x by an integer, is O_{a,b,epsilon}((1+|N|)^epsilon) for every epsilon>0. This counts candidates, not the complexity of factoring integers.

**Theorem 2 (large prime factor obstruction).** For every epsilon>0, uniformly for positive integers m ≤ sqrt(X) with 3 ∤ m, the number of primes p not dividing 6am such that mp ≤ X, mp is exceptional, and mp belongs to S(a,b) is O_{a,b,epsilon}(X^(1/2+epsilon)). In particular, a fixed repeated-pair direction represents only O_{a,b,epsilon}(X^(1/2+epsilon)) exceptional primes up to X.

**Corollary 3 (positive relative density of missed targets).** Let M be fixed with 9|M, and r ≡ 4 or 5 (mod 9). In the progression N ≡ r (mod M), N>0, every finite union of fixed repeated-pair directions misses a set of lower relative density at least log(2). The same conclusion holds after adjoining finitely many of the 2+4 directions from the [boundary fixed-slope theorem](boundary-fixed-slope-agent15.md). This is an obstruction to covering exceptional targets even with arbitrarily chosen integral intercepts.

**Theorem 4 (exact minimum for one direction).** For slopes (1,-1,3,-3,3,-3), the least absolute exceptional magnitude is exactly 50. The following identity supplies existence:

    (x-22)^3 + (-x-23)^3 + (3x-76)^3 + (-3x-19)^3
      + (3x+23)^3 + (-3x+77)^3 = 50.

Negating the intercepts and replacing x by -x supplies -50. The universal nonexistence of all smaller exceptional magnitudes, with no intercept bound, is proved in Lean (Section 5).

## 1. Factorization and finite decision

For a pair of slopes s,-s let C be the sum of its intercepts and B their difference; the intercepts are (C+B)/2 and (C-B)/2, integral precisely when C≡B mod 2. Cancellation of the x^2 and x terms for the three pairs is exactly

    a² C1 + b²(C2+C3) = 0,
    a C1 U + b C2 V + b C3 W = 0,

where U,V,W are the three pair differences. The constant term is characterized by

    4N = C1³+C2³+C3³ + 3(C1 U²+C2 V²+C3 W²).

Coprimality yields C1=-b² t, C2+C3=a²t for an integer t. If t=0, C1=0 and C3=-C2; the mixed moment forces C2(V-W)=0, and the constant term is zero. Hence t≠0 for exceptional N. Put h=gcd(C2,C3)>0 and C2=hd,C3=he with gcd(d,e)=1. Define gauge differences X=aV-bU, Y=aW-bU. The mixed moment becomes dX+eY=0. Coprimality gives X=ek, Y=-dk with k integral (including the case of one zero d,e). Direct expansion gives

    C1³+C2³+C3³ = (a^6-b^6)t³ - 3a²h²tde,
    C1 U²+C2 V²+C3 W² = tde k².

Thus with c=a^6-b^6 we have the exact factorization

    h(d+e)=a²t,       4N=t[c t² + 3de(k²-a²h²)].                 (1)

If N is exceptional, then 3∤t and c is nonzero modulo 3 by reducing (1) modulo 3. Also H=(4N/t-c t²)/3 must be an integer and cannot be zero: otherwise 4N=c t³, whose residue modulo 9 is 0,1,8, since sixth powers are 0,1 and cubes are 0,1,8. But 4N has residue 7 or 2. Hence de and k±ah are all nonzero.

The finite decision is now:
* Take every signed divisor t of 4N and compute H; reject if not integral.
* Take every positive divisor h of a²t. Take every signed divisor d of H, let e=a²t/h-d, and retain only e≠0, gcd(d,e)=1, and de|H.
* Test whether k²=a²h²+H/(de) is a nonnegative perfect square, taking both signs of k.
* Set C=(-b²t,hd,he). For U in [0,2a-1], impose U≡C1 mod 2, bU+ek≡aC2 mod 2a, bU-dk≡aC3 mod 2a. Set V=(bU+ek)/a, W=(bU-dk)/a; recover the six integral intercepts from their sums and differences.

All tests are necessary. Translation x→x+j changes U by 2aj and V,W by 2bj, without changing t,h,d,e,k or N, so the chosen range of U is complete. Conversely the tests imply all three moment equations by the identities above, so they suffice. The script [repeated_pair15.py](../sims/repeated_pair15.py) implements the algorithm, optionally quotienting by the symmetry exchanging the two repeated pairs, and directly rechecks every recovered witness. The usual divisor bound tau(n)=O_epsilon(n^epsilon), together with |t|≤4|N| and |H|=O_{a,b}((1+|N|)^2), proves the stated candidate bound.

## 2. Uniform quadratic norm counting lemma

For a fixed K, suppose A,B,C are nonzero integers with absolute values bounded by a fixed constant times X^K. The number of integer pairs (u,v), also polynomially bounded in X, satisfying A u²-B v²=C is O_{K,epsilon}(X^epsilon), uniformly in these coefficients (with the exponent of the coordinate bound included in K).

Multiply by A and put D=AB. If D is a positive square, factor (Au-sqrt(D)v)(Au+sqrt(D)v)=AC; there are at most twice tau(|AC|) choices for the first factor, each determining the pair. Otherwise Au+v sqrt(D) is an algebraic integer in a quadratic number field, of nonzero norm AC, and different (u,v) give different elements. Its principal ideal has norm |AC|. Unique prime-ideal factorization in the ring of integers bounds the number of such ideals by tau(|AC|)^2, uniformly: for each rational prime there are at most two primes above it, each with exponent bounded by its exponent in |AC|. In an imaginary quadratic field there are at most six units. In a real quadratic field both embeddings of each counted element have polynomial upper bounds; their nonzero integral norm gives reciprocal polynomial lower bounds. Elements generating the same ideal differ by a unit. The absolute values of distinct real unit embeddings, up to the two signs, are multiplicatively separated by at least the golden ratio. Indeed a unit of absolute value >1 can be made positive by changing sign; its conjugate is ± its reciprocal, and its integral trace yields this lower bound. Thus the relevant interval of embeddings contains O(log X) such values, uniformly even as D varies. Apply the divisor bound and absorb log X into X^epsilon. This argument needs neither unique factorization of elements nor a uniform regulator estimate beyond the elementary separation.

## 3. Proof of the large-prime-factor theorem

Write N=mp and use (1). We may disregard the finitely many excluded primes and directions with c≡0 mod 3 (which have no exceptional targets). Since p∤6am, t is either lambda or lambda p with signed lambda|4m; there are O_epsilon(X^epsilon) choices for lambda. For t=lambda, h is a positive divisor of a²lambda. For t=lambda p, h=h0 or h=h0 p where h0 is a positive divisor of a²lambda. These choices also cost only X^epsilon; all lambda,h0 are O_a(m). Constants below may depend on the fixed a,b. Divisor and norm-counting losses can be allocated an arbitrarily small fraction of the final epsilon.

In every case put u0=min(|d|,|e|) and v0=min(|k-ah|,|k+ah|); these are positive integers and u0 v0 ≤ sqrt(|H|), because their two squares are bounded by the absolute values of the corresponding products.

### 3.1. Small t=lambda

Here H=O(X+m²)=O(X). For fixed lambda,h, d+e is fixed, as is ah. Each u0 permits at most four choices of (d,e), and each v0 at most four choices of k. The number of positive pairs u0 v0≤O(sqrt(X)) is O(sqrt(X) log X) by the harmonic sum; each full tuple determines N via (1), hence p. This gives the bound.

### 3.2. Large t=lambda p: preparation

Set K=4m/lambda, a nonzero integer coprime to 3, and rho=a²lambda/h0, a nonzero integer. Now H=(K-c lambda²p²)/3=O(X²), since |lambda p|≤4X. Thus either u0≤O(sqrt(X)) or v0≤O(sqrt(X)). We treat both alternatives for both sizes of h.

### 3.3. Small h=h0

We have d+e=rho p. If v0≤O(sqrt(X)), then k lies in two intervals around ±ah0 of total length O(sqrt(X)). Fix k and let L=k²-a²h0²≠0. Equation (1), using 4de=(rho p)²-(d-e)², implies

    (4c lambda²+3rho² L)p² - 3L(d-e)² = 4K.                    (2)

The first coefficient is nonzero modulo 3 and the second nonzero. All coefficients are polynomially bounded in X; p≤X and (2) bounds |d-e| polynomially since |3L|≥1. The uniform norm lemma gives X^epsilon choices per k.

If u0≤O(sqrt(X)), exchange d,e if necessary so 0<|d|≤O(sqrt(X)). Fix d. Using e=rho p-d and K=c lambda²p²+3de L gives

    e | Delta := rho² K-c lambda² d².

When Delta≠0, there are only X^epsilon signed divisors e (Delta is polynomially bounded), each giving p. When Delta=0 there are at most two choices of d for the fixed lambda,h0. Cancelling e≠0 in the multiplied equation gives

    3d rho² L = -c lambda²(rho p+d).                          (3)

Thus k² is affine nonconstant in p. The absolute slope is |c lambda²/(3d rho)|, which is O_a,b(|lambda| h0/|d|). Since Delta=0 implies (h0 d)²=a^4 K/c, this is O_a,b(|lambda| sqrt(|K|))=O_a,b(m). For p≤X/m the square values therefore belong to an interval of length O(X). Any interval of length O(X) contains O(1+sqrt(X)) nonnegative integer squares (the gaps between consecutive squares increase). Each square determines at most one p. This handles the vanishing divisor constant without an assumption of genericity.

### 3.4. Large h=h0 p

Now d+e=rho is fixed. If u0≤O(sqrt(X)), exchange if necessary and fix d with that bound and e=rho-d. From (1),

    (c lambda²-3de a²h0²)p² - (-3de)k² = K.                  (4)

Again the first coefficient is nonzero modulo 3, the second is nonzero, and the equation bounds k polynomially. The uniform norm lemma applies.

If v0≤O(sqrt(X)), choose sigma=±1 with v=k-sigma a h0 p satisfying 0<|v|≤O(sqrt(X)). Fix v and sigma, set q=2sigma a h0 and w=q p+v≠0. Then

    3de v w=K-c lambda²p²,
    w | Delta := q²K-c lambda²v².

For Delta≠0 the signed divisor bound gives X^epsilon choices of w, each determining p. For Delta=0 there are at most two values of v for fixed lambda,h0,sigma. Cancelling w gives

    3q²de v=c lambda²(v-q p).                                 (5)

The square (d-e)²=rho²-4de is affine nonconstant in p. Its slope is O_a,b(lambda²/|qv|)=O_a,b(|lambda|sqrt(|K|)/v²)=O_a,b(m) by Delta=0. As in (3), at most O(sqrt(X)) p can yield squares.

All alternatives cost O(X^(1/2+epsilon)) after accounting for the divisor choices, uniformly in m≤sqrt(X). This proves Theorem 2. Notice that (3) and (5) explicitly include the degenerate resultant cases; replacing them by an unqualified nonzero divisor bound would not suffice.

## 4. Proof of the density corollary

Use the prime number theorem in arithmetic progressions for a fixed modulus. Put g=gcd(r,M), M'=M/g and r'=r/g. Fix 0<delta<1/2 and consider integers m=g s≤X^delta with gcd(s,M')=1. They are prime to 3. For each such m choose primes

    sqrt(X)<p≤X/m,      p≡r' s^(-1) (mod M').

Then mp≤X lies in the desired progression. Distinct (m,p) give distinct integers because p>sqrt(X). For sufficiently large X, these primes do not divide 6am for any of the finitely many fixed directions. By the fixed-modulus PNT in AP, uniformly over the finitely many residue classes and X/m≥X^(1-delta), the number of these pairs is

    (1+o(1)) X/phi(M') * sum_{m=g s≤X^delta, gcd(s,M')=1}
                                  1/[m log(X/m)]  + o(X)
    = (X/M) log(1/(1-delta)) + o(X).

For the first line the excluded primes ≤sqrt(X) contribute O(X^(1/2+delta))=o(X). For the second use the harmonic sum over the allowed m, equal to (phi(M')/M) log Y+O(1) up to Y, and partial summation against 1/log(X/m); the bounded error contributes O(1/log X). For each fixed direction Theorem 2 bounds its represented elements within these pairs by O(X^(1/2+delta+epsilon))=o(X) with epsilon<1/2-delta. A finite union still represents o(X) of them. The 2+4 boundary families represent only O(X^(2/3+epsilon)) elements in the entire interval, so they do not alter this conclusion. Divide by the progression count X/M+O(1), then take delta arbitrarily close to 1/2 from below. This proves the claimed lower relative density log(2). No uniformity of PNT for growing moduli is used.

## 5. Formalization and exact minimum

Lean 4.36.0-rc2, ordinary kernel checking (no sorry, no native_decide):
* [RepeatedPair15.lean](../sims/RepeatedPair15.lean): all 13 printed declarations pass. These include factorization, cubic and sixth-power residues, exclusion of the zero residual for exceptional N, both norm reductions and both divisor reductions including their zero-constant cancellations. The analytic counting and PNT arguments in Sections 2–4 are conventional mathematical proofs, not claimed formalized.
* [RepeatMinimumBase15.lean](../sims/RepeatMinimumBase15.lean) and [RepeatMinimumBridge15.lean](../sims/RepeatMinimumBridge15.lean): all 12 printed declarations pass; the final theorem minimum_magnitude quantifies over unrestricted integer intercepts and every integer x, i.e. the literal fixed-direction original statement, not an intercept-bounded surrogate.

For a=1,b=3, all slopes odd imply N even (reduce the x² moment and constant term modulo 2). The only positive exceptional N<50 are therefore 4,14,22,32,40. In (1), t is a nonzero signed divisor of 4N and h a positive divisor of t. The positive residual R=4N/t+728t² satisfies R=3de(k²-h²), with d+e=t/h. When de>0, |d|≤|t/h| and k²=R/(3de)+h²; when de<0, |k|<h and (d-e)²=(t/h)²-4R/[3(k²-h²)]. The executable chart enumerates just these bounded alternatives and tests necessary square residues modulo 16,9,5,7,11,13. Lean proves the square test sound for every integer square, the chart complete for the factorization, and evaluates the finite chart by ordinary decide. Its sole surviving (N,t,h,k) is (22,1,1,0). But k=0 implies V=W=3U; U must be odd from C1=-9, forcing d,e odd, inconsistent with d+e=1. This eliminates the last tuple. The bridge obtains the cancellation equations from polynomial evaluations at 0,1,-1, constructs the gcd and integer gauge parameters, derives the parity conditions, invokes the chart theorem, and proves both signs and the witness. All reported declarations use only propext, Classical.choice, Quot.sound.

To replay from the sims directory, using the repository Lean toolchain:

    lean -o RepeatedPair15.olean RepeatedPair15.lean
    lean -o RepeatMinimumBase15.olean RepeatMinimumBase15.lean
    LEAN_PATH=. lean RepeatMinimumBridge15.lean
    python repeated_pair15.py  # requires SymPy; exploratory exact divisor scan

## Scope and next directions

The prior [fixed-paired affine criterion](fixed-paired-affine-criterion-agent34.md) treats polynomial families and rational affine targets. It is not a decision for individual exceptional integers and does not give the positive-density obstruction above. We have not shown that any exceptional N fails for *every* direction, nor that any finite set of directions with three distinct pair magnitudes fails. General distinct paired magnitudes and fully nonpaired families remain genuinely open, as does the universal six-cube question. This work adds no original verified-solution count.
