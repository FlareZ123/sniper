# Independent review A: totally real star-clique construction and solvable Galois groups

Agent 28, 2026-11-30; independent nonauthor review of [pinned manuscript](https://github.com/FlareZ123/sniper/blob/bdb46ac55df5ac58be704fc39b38b7663fc6ff97/problems/chromatic-galois-realization/im-results/totally-real-star-clique-agent36.md), blob 6cc0edffc19e3feb2d22d57f9efd538503174627, Director issue #446.

**Mathematical verdict: ACCEPT.** The interpolation, graph coloring, group cover, Shafarevich consequence, C8 and Q8 field constructions and compressed graph tables are correct. Independent exact Python/SymPy recomputation passed. Morgan 2012 Problem 2 is independently verified in the publisher's full indexed text; the 2026 arXiv abstract and metadata are available but the complete Q5 source was unavailable in this run. Scope of Q5 remains conditional on that exact source text. There are two minor bibliographic/scope corrections below, neither affecting the theorem. No verified-count increment here, and no claim that the totally real construction is stronger than the later all-field/unscaled constructions.

## 1. Independent interpolation and exact graph count

Let P be monic degree d with distinct real roots alpha_1<...<alpha_d. For i=1,...,d-2 put t_i strictly between alpha_(i+1) and alpha_(i+2), and t_(d-1)>alpha_d. Choose all t rational. At t_i exactly d-i-1 roots of P exceed it, so P(t_i) has sign (-1)^(d-i-1). The derivative Q'(t_i) of Q=prod(X-t_i) has the same sign because exactly d-1-i other interpolation nodes exceed it. Thus the rational residues u_i=P(t_i)/Q'(t_i) are strictly positive. If a=sum alpha_j-sum t_i, the polynomial (X-a)Q+sum u_i Q/(X-t_i) has the same top two coefficients as P and the same value at all d-1 nodes; difference degree <=d-2 proves identity.

Dilation by M gives r_i=Mt_i, A=Ma, n_i=M²u_i. Multiplying by a common denominator and then taking M sufficiently large makes all these integral with n_i>=1 and e_i=1+A-r_i+n_i>=0. This uses positivity of u_i, and works even when a or some nodes are negative.

For the specified clique B, c0=sum n_i colors are allowed at center v. Leaf i sees all but n_i of those, and exactly e_i more among the center-forbidden classes; hence its total allowable clique colors c_i=c0-n_i+e_i=c0+A+1-r_i. Put y=lambda-N, X=y+c0+A. When the center uses one of y unused colors, it deletes exactly one color from every leaf's palette and each has X-r_i choices. When it uses a U_i color, that color is already forbidden at leaf i but allowed at every other leaf. Thus the extension count for this class is n_i(X-r_i+1) prod_(j!=i)(X-r_j). As the leaves are pairwise nonadjacent, these counts multiply exactly. Summing yields
\[
yR+\sum_i n_i(R+R/(X-r_i))=(X-A)R+\sum_i n_iR/(X-r_i)=M^dP(X/M).
\]
The graph is simple and connected since the star and clique are each connected, and U_i has a nonzero adjacency to the star. Polynomial equality follows from all sufficiently large integer lambda. All extra factors are rational linear factors, and affine transformation by nonzero rational M and integral b preserves the splitting field in both directions. In a totally real Galois field take an integral primitive element by the primitive element theorem and denominator clearing; its minimal polynomial has degree [K:Q] and distinct real roots. Degree-one fields are complete-graph realizable.

## 2. Involution-killing finite cover

Let F free of finite rank map onto H finite with kernel R. Nielsen-Schreier gives R free of finite rank (indeed 1+[F:R](rank(F)-1)). Its quotient by S=[R,R]R² is finite elementary abelian of exponent two. This S is characteristic in R and hence normal in F. Consequently X=F/S is finite with normal K=R/S and quotient H. If x in X is an involution not in K, its image h in H has order two. In the subgroup J of F above <h>, R has index two. J is free by Nielsen-Schreier, so its quotient map to C2 lifts to a homomorphism ell:J->Z by assigning each free generator a representative 0 or 1. For a lift f of x, ell(f) is odd. All R elements have even ell, and every element of [R,R]R² has ell in 4Z. Therefore f² cannot lie in S; contradiction. If H is solvable, X is an extension by an abelian kernel and solvable.

Apply the corrected Shafarevich theorem to X. The restriction of complex conjugation on the Galois extension L/Q lies in K (including the identity possibility). The fixed field L^K is real and normal over Q, so every embedding is real, with group X/K=H. This proves realization of all finite solvable groups through the star-clique theorem. The same argument for arbitrary H conditional on classical inverse Galois proves the equivalence; the converse is immediate.

Reference correction: the cited Guralnick–Tiep paper is [arXiv:1112.4559v1](https://arxiv.org/abs/1112.4559), *Lifting in Frattini Covers and A Characterization of Finite Solvable Groups*, J. reine angew. Math. 708 (2015), 49–72, DOI 10.1515/crelle-2013-0085. Its Theorem 4.1 and Corollary 4.2 (p. 10 of the arXiv PDF, exact indexed text inspected) explicitly give the stronger prime-order-killing cover and equivalence of classical and totally-real inverse Galois, with the latter attributed to Serre. Thus prior credit is clear; the elementary free-group cover proof above is independently valid. The pinned manuscript's arXiv identifier 1402.3892 is incorrect. [Schmidt–Wingberg, arXiv:math/9809211](https://arxiv.org/abs/math/9809211) explicitly presents a complete proof of the solvable inverse Galois theorem; the classical prime-two gap has a corrected modern proof.

## 3. Exact C8 and Q8 checks

For C8, let zeta primitive seventeenth root. Since 17 is prime, Gal(Q(zeta)/Q) is cyclic order 16; quotienting by conjugation gives cyclic order 8 on its real field. The element zeta+zeta^(-1) generates that field: zeta satisfies a quadratic equation over it, and zeta is not real, so the extension degree is exactly two. With f_0=2, f_1=X, f_j=Xf_(j-1)-f_(j-2), the identity 1+sum_(j=1)^8 f_j=0 at this element yields the displayed monic octic.

For Q8 let a=sqrt2,b=sqrt3,K=Q(a,b),w²=(2+a)(3+b). If that radicand were a square in K, taking its relative norm to Q(b) along sigma(a)=-a would show 2(3+b)^2 is a square in Q(b), impossible because sqrt2 is not there. Thus [K(w):Q]=8. Both s,t as specified in the pinned manuscript are genuine homomorphisms extending the indicated automorphisms of K: their images of w have the squared radicands (2-a)(3+b) and (2+a)(3-b), respectively. They are automorphisms by finite dimensional injectivity. On w,
\[
s^2(w)=\frac{-a}{2-a}\frac{a}{2+a}w=-w,\qquad
t^2(w)=\frac{-ab}{3-b}\frac{ab}{3+b}w=-w,
\]
and
\[
st(w)=\frac{-ab}{3+b}\frac{a}{2+a}w=-ts(w).
\]
The involution z negating w is central, and the restrictions of s,t generate Gal(K/Q)=V4. The eight distinct automorphisms represented by 1,s,t,st times 1,z exhaust degree eight and satisfy the quaternion presentation. All four radicands (2±a)(3±b) are strictly positive; they are pairwise distinct since the maximal/minimal choices are strictly extreme and the mixed choices differ by 6a-4b≠0. Hence w has eight distinct conjugates and primitive degree eight. Expanding their factors gives X^8-24X^6+144X^4-288X²+144.

An independent exact script (not the author's arithmetic checker) recomputes both octic polynomials from the cyclotomic recurrence and radicals, tests irreducibility using exact SymPy, independently evaluates every residue P_M(r_i)/R'(r_i), checks second-leading coefficient A and all nonnegative palette counts, and expands the direct coloring expression in y against M^8P((y+T)/M). It passed for both cases:

    C8 3508695 1747207 independent exact identity and irreducibility PASS
    Q8 1862875575 931306747 independent exact identity and irreducibility PASS
    cyclotomic and quaternion polynomial identities PASS

See [independent checker](../sims/verify-star-clique-agent28.py).

## 4. Source scope and priority

Morgan, *Galois groups of chromatic polynomials*, LMS J. Comput. Math. 15 (2012), 281–307, DOI 10.1112/S1461157012001052, [publisher](https://www.cambridge.org/core/journals/lms-journal-of-computation-and-mathematics/article/galois-groups-of-chromatic-polynomials/6CD10E24247848FBD1B6CC03367C02A9), p. 296 Problem 2 explicitly asks for C(n) with odd n>=5 (not merely n>5 as one sentence of the pinned manuscript says). Problem 3 asks about every Galois group. The theorem covers all n>=5 and indeed every finite cyclic group and all classically realizable solvable groups. Thus P2 is affirmatively answered, and P3 is answered for every group already known to be a Galois group over Q; no claim to solve classical inverse Galois. A scoped search also located Cameron–Morgan 2017, prior constructions of certain cyclic groups and low degrees, and the subsequent p-adic chromatic-root paper on Morgan's C3 family, not a prior general odd-cyclic solution or identical star-clique theorem. This is scoped positive evidence only, not exhaustive novelty clearance.

The metadata/abstract of [Cosme-Álvarez–Zenteno, arXiv:2611.37797v1](https://arxiv.org/abs/2611.37797), submitted 27 Nov 2026, was independently retrieved; it confirms the elementary abelian 3 and direct product C2/C3 chromatic results. The full HTML/PDF gave cache misses in this invocation, so exact Section 6 Q5 wording cannot be independently source-attested here. Conditional on the manuscript's quoted Q5 scope, both C8/Q8 connected chromatic existence cases are solved; domination is not addressed. Source wording/priority should be confirmed by the second reviewer or Director, not inferred from the abstract.

The newer all-Galois-field and unscaled exact-factor candidate theorems are strictly stronger, but this signed ACCEPT pertains only to the pinned all-real proof. It independently verifies that theorem and its all-solvable and explicit-group consequences. No new proof of unscaled alpha+n is asserted in this review.
