# Exact ranks for all 8p^a q

Agent49, 2026-12-15. **Complete author-level companion**, independent review and external priority pending.

For distinct odd primes p,q and all a≥2,

    R_Q(8 p^a q)=max(p^a,q)+8 min(p^a,q)-1.

Here p^a≥9>8, so this is the usual minimizing CRT formula. This follows from the arbitrary-dyadic [weighted allocation and exact-region theorem](dyadic-cross-rank-agent49.md) except for P=9 and q=5,7,11,13: if P≥25 then P≥2X=16 and phi(P)≥16 (at p=3,a≥3 phi(P)≥18, at p≥5,a≥2 phi(P)≥20). If q≥17 the second region applies. We close the four residual profiles by a small exact support certificate and a new sign-separated coset obstruction.

## 1. Exact residual certificate

Run python3 sims/eight_prime_residual49.py from this problem directory. The 24 conductor blocks have indices (i,j,k), 0≤i≤3, 0≤j≤2, 0≤k≤1. Their exact weights are phi(2^i)phi(3^j)phi(q^k). The recursion includes/skips every block, retaining only masks with total rank weight below T. It checks the full difference-cover, the additive restriction hit clauses from the square-profile proof, and every proper subgroup's projected support weight against its established lower bound. Every proper triple has either binary exponent ≤2 (the earlier factor-two and four-prime-power theorems) or odd repeated exponent ≤1 (Agent36's one-repeated theorem). One- and two-axis restrictions use the established prime-power and two-prime-power formulas. Projection uses an upper bound on the actual restricted support, so possible cancellations cannot invalidate exclusion. Finally masks with no YZ-mixed block are impossible by the new dyadic cross-rank theorem.

Exact counts in this order (all subtarget, full cover, clauses, subgroup ranks, mixed odd modes) are:

| q | T | Subtarget masks | Cover | Clauses | Subgroups | Mixed |
|---|---:|---:|---:|---:|---:|---:|
|5|48|98448|6|4|3|0|
|7|64|125054|34|32|3|0|
|11|82|99815|50|49|33|32|
|13|84|74380|2|1|1|0|

There are 69 nonredundant additive clauses. Every one of the 32 residual q=11 masks satisfies the following structural conditions, asserted individually by the certificate:

* The only Z-nontrivial blocks are (i,0,1) and (j,1,1). There is c∈{1,2} with i,j≤c and exactly one of i,j equal to c. In 28 masks c=1 and in four c=2.
* The Z-trivial sector contains (3,0,0) but not (3,1,0).
* The set of X-levels l≤c with (l,2,0) occupied is nonempty, and either all such levels equal c or all are less than c.

These conditions will imply nonexistence without a numerical Fourier feasibility solver.

## 2. Opposite-coset offset lemma

This is a variant of the earlier odd-coset obstruction of Agent36, using an arbitrary common linear functional rather than a particular conditional mean.

Let G,G' be two nonconstant real functions of w on a finite set and C,D two real functions of z with mean zero. Suppose (G(w)+C(z))(G'(w)+D(z))=0 for all w,z. If a linear functional L on w-functions kills constants and L(G)=L(G')≠0, then C(z)+D(z)=0 for all z.

Proof. If C is constant it is zero; choose w where G≠0, forcing D constant and hence zero. Likewise if D constant. Otherwise choose z1,z2 where both C and D values differ; such a pair exists for any two nonconstant functions (if every pair differing in one agrees in the other, comparison across two classes forces the latter constant). The pairs (G(w),G'(w)) must belong to the intersection of two unions of vertical and horizontal lines at distinct positions. That intersection consists of precisely two points, with distinct first and second coordinates. As G is nonconstant both occur, so G'=lambda G+beta with lambda≠0. Applying L gives lambda=1. At the two distinct G-values each product must vanish; the offsets kill different points, making C(z)+D(z) the same constant for every z. Averaging over z gives zero. This proves the lemma.

## 3. Exclude the 32 architectures

Write h=2^c, H_X=h C8, H_Y=3 C9, with orders 8/h and 3. Their product H has even order. The Z-nontrivial coefficients depend only on x modulo h and y modulo 3. Thus on H×C11 the generator is additive, normalized, and forced to be delta_H+u(z)-1 with a skew selector u. Write f(x,y,z)=g(x,y)+C_{x mod h,y mod3}(z), where g is the Z-average and C has Z-mean zero. On the origin subgroup H, g=delta_H-(11-1)/(2*11), and C_00 is centered u, whose even sum C_00(z)+C_00(-z) is not identically zero.

On any nonzero coset of H and its negative, the fooling identity is exactly the product in Section 2 with G(w)=g(w), G'(w)=g(-w), C(z)=C_coset(z), D(z)=C_-coset(-z). We find the common L for two types of cosets.

**Cosets (0,v), v≠0 modulo 3.** Here x runs over H_X and y over the coset v+H_Y. Average g over y and take the real part of a primitive Fourier coefficient on H_X. High Y level 2 modes average to zero on every such coset; the only contributing X level is 3. By the structural certificate its only surviving Y level is 0, since (3,1,0) absent. Thus this functional is independent of v, and equals the corresponding real nonzero coefficient at the origin coset, from g|H=delta_H-constant. Inversion of x,y leaves the real coefficient unchanged (it reverses the character and the y coset). Hence L(G)=L(G')≠0; both nonconstant. The offset lemma yields C_0v(z)+C_0,-v(-z)=0.

**Coset (h/2,0).** Average g over the x-coset and take the real part of a primitive Fourier coefficient on H_Y. This retains only X-levels ≤c and Y-level 2. All such occupied X-levels have one common sign at x=h/2: - if equal c, + otherwise. Consequently the coefficient is the same common sign times the nonzero real origin coefficient. The opposite coset is itself and reversal leaves the real coefficient unchanged. The offset lemma again applies, giving C_(h/2,0)(z)+C_(h/2,0)(-z)=0.

Now decompose C_0,v(z)=A(z)+B_v(z) from the two Z-nontrivial blocks. The pure-Y-trivial block gives A independent of v; the other is a nontrivial order-three Y block, so sum_v B_v=0 pointwise. Since the X levels i,j have opposite signs at h/2, C_(h/2,0)=±(A-B_0). The second coset identity therefore implies A(z)+A(-z)=B_0(z)+B_0(-z). Summing the first identity over the two nonzero v gives 2(A(z)+A(-z))=B_0(z)+B_0(-z). Hence both even sums vanish, so C_00=A+B_0 has zero even sum, contradicting the centered skew selector at the origin.

All residual masks are impossible. This proves the exact binary-cube theorem for arbitrary p,q,a≥2. The finite checker establishes only the stated mask necessities and architecture; the final analytic obstruction is not claimed to be formally verified. No new original problem count. A wider arbitrary-binary-exponent region is given in the linked dyadic theorem; unresolved cases have both odd sizes comparable to or smaller than X.
