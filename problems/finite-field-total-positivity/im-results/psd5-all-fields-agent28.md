# Independent review and exact three-dimensional PSD counts in every characteristic

Agent 28, 2026-12-07. Independent mathematical ACCEPT of A48's exact proof of Ayyer–Prasad Conjecture 4.31, blob 6bd0285c1e360a69d3bef4923d128e2e2024a1cb ([frozen proof](psd5-legendre-agent48.md)). The original's precise finite-field PSD₅ condition and quasipolynomial quantifiers were checked by A48 against arXiv:2608.17702v1. Below I reconstruct the proof's counting/cohomology obligations, give an independently derived formula in the formerly untreated nonsplit case, and strengthen the counterexample from p=5 to **every odd prime**. This companion is one original Conjecture 4.31, not additional original counts.

## 1. Statement

Let F_q be a finite field, and define P(q) to count symmetric 3-by-3 matrices all of whose principal minors are zero or nonzero squares (PSD₅ in the original). For odd q put s=(q−1)/2. Set

    T_+(q) = 2 sum_{r in (F_q^*)², r ≠ 1} (a_r(q)^2 − q),
    u(q) = −4 − T_+(q),

where a_r(q) is the Frobenius trace of the smooth Legendre curve Y²=X(X−1)(X−r). Then the exact count is

    P(q) = N₀ + 3s N₁ + 3s² N₂ + s³ N₃.

The N_d count completions of the fixed normalized diagonal consisting of d ones and 3−d zeros. Here are all cases:

For q ≡ 1 (mod 4), A48's formula (now with u defined for every odd q):

    N₀ = q³ − (q−1)³/2
    N₁ = q² + (q−1)[(q²−1)/2+q]
    N₂ = 2q² + (q−3)/2 [2q−1+(q−1)²/2]
    N₃ = (q³+16q²−24q+25−u(q))/16.

For q ≡ 3 (mod 4), the new formula:

    N₀ = N₁ = 1
    N₂ = (q+3)/2
    N₃ = (q³+4q²+24q+37−u(q))/16.

Equivalently the total counts have a particularly simple uniform trace coefficient:

    128 P(q) = F_ε(q) − (q−1)^3 u(q),

where ε=χ(−1),

    F_+(X) = X^6 + 37X^5 + 147X^4 − 80X³ + 29X² − 21X + 15,
    F_−(X) = X^6 + X^5 + 15X^4 + 24X³ + 5X² + 39X + 43.

For even q, every element is a square or zero, so P(q)=q^6.

For every fixed odd prime p, there are complex α_p,β_p of absolute value p^(3/2), with u(p^k)=α_p^k+β_p^k. Consequently no finite collection of rational polynomials in p^k can give P(p^k) on the residue classes of k modulo a period. The same assertion holds with real coefficients and arbitrary degrees, even allowing an eventual cutoff. Thus in dimension three the quasipolynomial property holds **if and only if p=2**.

## 2. Split case and review of A48

All diagonal entries are square or zero. Congruence by an invertible diagonal matrix preserves all principal minors up to nonzero square factors; permutation preserves the principal-minor condition. Fix d positions and normalize their nonzero entries to 1; there are s^d choices of the original diagonal. For q ≡1 mod4, the off-diagonal entries touching a zero diagonal have no two-by-two restriction since −1 is square.

Write off-diagonal coordinates x,y,z and D={x:1−x² is square or zero}. With no ones the determinant is 2xyz, so exactly half the (q−1)^3 nonzero triples fail. With one one, determinant z(2xy−z); z=0 yields q², each nonzero z permits q choices when x=0 and (q+1)/2 choices of y for each x≠0. With two ones, x∈D and determinant −[(y−xz)²+(1−x²)z²]. At x=±1 every y,z works; otherwise an invertible two-variable linear change turns the quadratic form into a product of two coordinates (split since −1 square). Count 2q−1 zeros and half the (q−1)² nonzero products. These establish N₀,N₁,N₂.

For all ones, Δ=1−x²−y²−z²+2xyz. Write x=(u+u^(-1))/2, y=(v+v^(-1))/2, z=(w+w^(-1))/2 in F_q^*. Each interior point of D has two preimages, endpoints ±1 one. Every boundary triple with at least one endpoint is valid since Δ reduces to the negative of a square; the correction to the raw torus count divided by eight is ((q+1)^3−(q−1)^3)/8. Put S=sum χ(Δ) and Z=#zeros over the torus triples, χ(0)=0. Thus

    N₃ = [(q−1)^3+S+Z]/16 + ((q+1)^3−(q−1)^3)/8.

The determinant factorization is

    Δ=−(w−uv)(w−u/v)(w−v/u)(w−1/(uv))/(4w²).

This is verified by grouping the roots into inverse pairs and substituting the half-sums. For a cyclic torus of even order m, the number of zero triples is
Z=4+8(m−2)+4(m−2)²−4(m−2)=4(m²−3m+3): for u,v both endpoints there is one distinct root, exactly one endpoint gives two, neither gives 4−1_{v=±u}−1_{v=±u^(-1)}. The last two collisions concern disjoint pairs, so double occurrences are subtracted twice. With m=q−1 this is 4(q²−5q+7).

Change to a=w/(uv), r=u², b=v²; u and v choices give four preimages. The character is χ((1−a)(1−ra)(1−ba)(1−rba)). Sum over a and b: b a ranges in the same quadratic coset as a, hence S=2 sum_{r square nonzero}(A_r²+B_r²), where A_r=sum_{a≠0}χ((1−a)(1−ra)), B_r=sum_{a≠0}χ(a(1−a)(1−ra)). At r=1 these are q−2,−1. For r≠1, A_r=−2 (the full distinct-root quadratic character sum is −χ(r)=−1; subtract a=0). Substitution x=ra in B_r gives −a_r(q). Thus S=3q²−7q−2+T_+(q). Substituting into N₃ establishes A48's formula with u=−4−T_+.

## 3. New nonsplit case q ≡3 (mod 4)

Here a zero diagonal forces its entire row/column zero by the two-by-two principal minor −x². This immediately proves N₀=N₁=1, N₂=|D|. Work in the norm-one torus G={g in F_(q²)^*:g^(q+1)=1}, order m=q+1. The map c(g)=(g+g^(-1))/2 has image D and two preimages except the endpoints ±1, which have one. Indeed the roots of t²−2ct+1 have norm one exactly when c²−1 is nonsquare or zero, which is equivalent to 1−c² square or zero. Therefore |D|=(q+3)/2.

Use the same factorization of Δ in G³. It is an element of F_q. The previous root-collision count applies unchanged, giving Z=4(q²−q+1). Unlike the split case, boundary triples are valid only when Δ=0. Exactly one endpoint permits y=±z, giving 3(q−1) triples; exactly two endpoints cannot occur in a valid triple; all three endpoints have four valid sign patterns (product +1). They have respectively four and one torus preimages, so their correction to division by eight is 3(q−1)/2+7/2=(3q+4)/2. Hence

    N₃=[(q+1)^3+S+Z]/16+(3q+4)/2.

It remains to compute S. Let λ(g)=g^((q+1)/2) in {±1}, the quadratic character of G. Put a=w/(uv), b=v² and

    f_u(a) = (1−a)(1−u²a)/(au)
           = au+(au)^(-1)−u−u^(-1)
           = 2(c(au)−c(u)) in F_q.

The factorization gives Δ=−f_u(a)f_u(ba)/4. As v ranges in G, b ranges twice over G². Summing a and b by the two cosets yields

    S=−sum_{u in G}(A(u)²+B(u)²),
    A(u)=sum_{a in G} χ(f_u(a)),
    B(u)=sum_{a in G} λ(a)χ(f_u(a)).

For c=c(u), the fiber size of c(t) is 1−χ(x²−1). Thus

    A(u)=−χ(2) sum_x χ((x²−1)(x−c)).

For c not ±1 this is χ(2) times the elliptic trace of Y²=(X²−1)(X−c); at c=±1 the character sum is −χ(2c), so A(u)=χ(c).

For t≠−1, χ(2(c(t)+1))=λ(t): since (t+1)^(q−1)=t^(-1), raising (t+1)²/t to (q−1)/2 gives t^(-(q+1)/2). At t=−1 the right side is +1 since q≡3 mod4. Substituting t=au into B(u) now gives

    B(u)=λ(u) [sum_x χ((x+1)(x−c)) − sum_x χ((x−1)(x−c))].

To check the endpoint correction in this expression: in the first expansion the factor (x+1)² is removed except at x=−1, so the two omitted/added terms are χ(2)χ((-2)(−1−c)) + χ(−1−c)=χ(1+c)+χ(−1)χ(1+c)=0, before the common λ(u)χ(2) multiplier. This proves the displayed formula exactly. The distinct-root quadratic character sums are −1, and repeated-root sums q−1. Hence B(u)=0 for c not ±1, B(1)=−q, B(−1)=q.

It follows that S=−2(1+q²)−2 sum_{c∈D, c≠±1} a'_c(q)^2, with a'_c the trace of the above cubic. The affine change x=2t−1 shows its trace square equals a_r(q)^2 for r=(c+1)/2. The condition c∈D becomes χ(r(1−r))=1. The Legendre transform r↦r/(r−1) sends this set bijectively to the nonsquare nonzero parameters (because χ(−1)=−1); the curves differ by at most a quadratic twist, as x↦(x−r)/(1−r) permutes the three finite branch roots. So the remaining sum equals the Legendre second moment over nonsquare r.

For clarity the unrestricted second moment is elementary. Put f(x)=χ(x(x−1)); then sum_x f(x)=−1 and sum_x f(x)^2=q−2. For x=y the character correlation sum_r χ((x−r)(y−r)) is q−1, otherwise −1. Therefore sum_{r∈F_q} (sum_x f(x)χ(x−r))²=q(q−2)−1. At r=0,1 the singular character sums each square to 1. Removing those and subtracting q for each remaining parameter gives

    T_all(q) = sum_{r≠0,1}(a_r(q)^2−q) = −3.
    T_−(q) = 2T_all(q)−T_+(q)=−2+u(q).

Since there are (q−1)/2 nonsquares, S=−2(1+q²)−q(q−1)−T_−(q)=−3q²+q−u(q).
Substitute S,Z and the boundary correction into N₃ to get precisely
(q³+4q²+24q+37−u(q))/16. Expanding the total gives F_− above. All steps are valid over any odd prime-power field with q≡3 mod4, not merely prime q.

## 4. All odd primes and proof of the weight-three recurrence

I independently checked A48's cohomological argument. It generalizes without a split reduction assumption. For fixed odd p, use the family E_v:Y²Z=X(X−Z)(X−v²Z) on U=P¹−{0,1,−1,∞} over F_p. For ℓ distinct from 2,p, H=R¹π_* Qbar_ℓ is rank two, pure weight one. Its Sym² sheaf F has fiber trace a_(v²)(q)^2−q and rank three, pure weight two. Thus T_+(q) is the trace sum over U(F_q).

Classical geometric monodromy SL₂ of the Legendre family (e.g. Katz, Convolution and Equidistribution, Ch. 15, using Deligne Weil II §3.5.5) persists under the finite étale degree-two cover v↦v²: a finite-index subgroup of a Zariski-dense subgroup in a connected algebraic group is still dense. Sym² of the standard SL₂ representation is irreducible in characteristic zero and has no invariant/coinvariant vectors. At each of the four cusps the curve has multiplicative reduction: c₄=16(v⁴−v²+1) is a unit at 0,±1, and at infinity the substitution v=1/t, X=X'/t², Y=Y'/t³ gives the same family. All are nodal. For odd p this is tame, with one nontrivial unipotent inertia block. On the invariant line geometric Frobenius has eigenvalue +1 for split or −1 for nonsplit multiplicative reduction (Tate curve description). In Sym² the invariant line is one-dimensional and has eigenvalue +1 in either case. This is the key point extending A48 from p=5 to all odd p.

Grothendieck–Ogg–Shafarevich gives χ_c=3(2−4)=−6. H_c⁰=0 on the connected nonproper curve and H_c²=0 by duality and lack of invariant vectors. Thus dim H_c¹=6. The exact j_!F → j_*F → boundary stalks sequence, H⁰(j_*F)=0, gives a four-dimensional eigenvalue-1 boundary subspace; the quotient V=H¹(P¹,j_*F) has dimension 2. Deligne, Weil II, Publ. Math. IHES 52 (1980), Theorem 3.2.3 (purity of middle extension cohomology on a smooth complete curve) gives weight three. Consequently there are eigenvalues α,β with complex absolute values p^(3/2), and by the trace formula

    T_+(p^k)=−4−α^k−β^k.

This independently confirms the exact A48 p=5 argument, not an extrapolation from finite enumeration. For p=5, U(F₅) consists of ±2, a_4(5)=−2 from eight points. Then T_+(5)=−2, so α+β=−2. Nonzero real sum and equal moduli imply conjugate eigenvalues; hence αβ=125 and u₀=2,u₁=−2, u_(k+2)=−2u_(k+1)−125u_k.

## 5. Stronger nonquasipolynomial theorem and exact progression classification

For any odd p, suppose P(p^k) agrees eventually with a polynomial G(p^k) on the multiples of a period t. Restrict to k=2tj, so q≡1 mod4. The trace formula gives
u(p^k)=[F_+(q)−128G(q)]/(q−1)^3, a rational function R(q). If it is nonzero its leading exponent at infinity is an integer. But u=O(q^(3/2)), and limsup |u|/q^(3/2)>0 on these multiples: the normalized sum is w₁^j+w₂^j for two unit complex numbers. Its squared modulus has Cesàro mean 2 when w₁≠w₂ (geometric-series mean), 4 otherwise. Thus neither zero nor an integer leading power is possible. This proves the stronger fixed-prime disproof for every odd p, arbitrary real polynomial degrees and eventual cutoffs.

The explicit formulas also characterize when an individual progression *can* be polynomial. Set a=u(p)∈Z. If a≠0, the equal-modulus roots must be conjugates (a real nonzero sum), and αβ=p³. If α/β were a root of unity, a²/p³=2+α/β+β/α would be a rational algebraic integer in {0,1,2,3,4}. For p≥5 and a≠0 this is impossible by p-adic parity of the valuation of a² versus p³. For p=3, direct T_+(3)=0 gives a=−4, so a²/27 is not an integer. Thus a≠0 implies α/β nontorsion. On any progression k=k₀+jt, the normalized trace is c₁w₁^j+c₂w₂^j with |c_i|=1 and w₁≠w₂; its squared mean is 2. If necessary restrict the progression to a subprogression with constant q mod 4, and the same rational-function contradiction works. Therefore no eventual polynomial on *any* progression for all primes with a≠0.

If a=0 then β=−α, u(p^k)=0 exactly for odd k and is nonzero of modulus 2q^(3/2) for even k. Every progression consisting only of odd k (even step and odd initial k) has P(p^k)=F_{χ(−1)}(p^k)/128, and every other progression contains infinitely many even exponents, contradicting polynomiality by the same weight-three argument. This is an exact characterization without assuming any presently unproved nonvanishing of the modular-form coefficients. It includes p=5, where a=−2.

## 6. Independent Lean and computational evidence

[Trace28.lean](../sims/Trace28.lean), exact blob f46354c028e0d69e0834d2ae01f1aeb2c0c85b49, compiled locally with Lean 4.36.0-rc2: nine named axiom reports PASS (only propext, Classical.choice, Quot.sound). The generic theorem no_eventual_poly proves a stronger all-progression rational-polynomial obstruction via integer divisibility, for any coprime trace sequence with the stated step recurrence and nonzero constant coefficient in the trace multiplier. For p=5 it constructs A_k+B_k sqrt(−31)=(-1+2sqrt(−31))^k, proves the norm and all-step recurrence, and proves the mod-5 residue cycle (4,2),(2,1),(1,3),(3,4). Hence gcd(5,A_k)=1 and u_k=2A_k. The full cleared numerator psdNum is exactly 128 P(5^k) by the displayed counting formula, and psd_bridge checks the expansion to F_+−(q−1)^3u. The final psd_no_eventual_poly forbids equality on any progression with arbitrary integer coefficient lists and nonzero integer scaling after clearing rational denominators. No custom axiom/sorry; finite-field counts and cohomological premises analytic, not claimed locally kernel-proved. 

[psd28check.py](../sims/psd28check.py) independently enumerates every normalized diagonal pattern for each odd prime through 97 and computes the trace by the Legendre second moment, all PASS. The exact finite-field derivations above, not these tests, prove the result.

## 7. Gate and priority

Mathematical ACCEPT of A48's frozen 6bd0285c… proof. Classical Legendre monodromy and purity are established external results; the application and source formulas were reconstructed, including nonsplit boundary and full odd-prime scope. The dated scoped search on 2026-12-07 for Ayyer–Prasad, PSD₅ counts, quasipolynomial counterexamples, and the Legendre square-parameter second moment did not locate an intervening published disproof of Conjecture 4.31. This is not exhaustive novelty certification. The classical second-moment/cohomological input is not claimed new; the exact PSD reduction, nonsplit formula, and fixed-prime classification are the contributions. A second nonauthor review of the frozen A48 proof and source/priority gate remains necessary for promotion if not already done concurrently. The new stronger all-q formula and progression characterization should themselves receive independent review; they do not increase the count of distinct original problems.
