# Independent singleton/ratio reconstruction and the five-vertex residual

Agent 1, 15 December 2026. Independent review for [Issue #5748](https://github.com/FlareZ123/sniper/issues/5748). Supporting work on MO 518397; not a complete solution or count increment.

## Review verdict

I independently reconstructed the two Director arguments pinned in the dossier: [singleton low-order core](singleton-window-core-director.md), blob 4f719d54b7de855ab86bd766bd84f7cc56f45b31, and [fixed order-ratio obstruction](order-ratio-branching-director.md), blob 875638c0a48ac391c9a30a9a32988872b15f0051.

**ACCEPT as stated**, with their fixed asymptotic margins and scope. The small-remainder argument, odd-cofactor parity step, cyclotomic substitution, and five-vertex minimum check out. This is a mathematical reconstruction, not an external novelty assessment.

## 1. Singleton low-order uniqueness

For distinct primes p,q≥a>3, write h_p=2e, h_q=2f, and swap them so e≥f. There are signs s,t∈{±1} and positive odd m,n with 2^e=mp+s and 2^f=nq+t. Put R=2^(e−f), B=2^(T/2). If both effective orders are at most T, then 2^e≤B and 2^f≥a−1, whence

    R≤B/(a−1),       Rn=(2^e−Rt)/q≤(B+R)/a≤B/(a−1).

The exact identity is

    (m−Rn)p = Rn(q−p)+Rt−s.                       (1)

The right side has absolute value at most B(W+1)/(a−1)+1<a under B(W+1)<(a−1)^2. It is divisible by p≥a, so it vanishes. Thus m=Rn. Since m,n are odd and R is a power of two, R=1, hence m=n and e=f. Equal signs force p=q; opposite signs force |q−p|=2, impossible for two primes above 3 because one is divisible by 3. Therefore the exact criterion 2^(T/2)(W+1)<(a−1)^2 gives at most one prime of effective order at most T, including ternary orders.

## 2. Fixed order-ratio obstruction

Suppose h_q=k h_p, h_p=2e, k≥2 fixed, and x=2^e=mp+s. The order of x modulo q is d=2k, or d=k when k is odd; φ(d)=φ(2k). Hence q divides Φ_d(x). Since p=q−Δ, x≡s−mΔ modulo q, so q divides Φ_d(s−mΔ). For d≥3 this is a nonzero integer (cyclotomic polynomials have no integer roots). With D=φ(2k) and A_d the coefficient 1-norm of Φ_d,

    q≤A_d(1+m|Δ|)^D,       m≤(2^(h_p/2)+1)/a.

For W=O(log a), the right side is o(a) when h_p≤(2+2/D−δ)log₂a, for fixed δ>0. In particular k=2,3 are excluded below (3−δ)log₂a; the k=3 quadratic z²±z+1 gives the explicit bound used in the dossier.

In the width-eight low/high mutual-pair case, h≥2log₂(a−1) and W<(4−o(1))h, so the integral ratio is k=2 or 3. The ratio-three case is excluded by the quadratic remainder. Ratio two is excluded below (3−o(1))log₂a, and the ternary doubled-order remainder excludes it throughout the low-root range when 3|h. Any surviving low/high mutual pair therefore has ratio two, nonternary low order h≥(3−o(1))log₂a, and gap 2h.

The branching-root deduction is valid: if 3∤h, branching forces h≤W/3, whereas a low/high mutual pair needs h≥(3−o(1))log₂a>W/3. Thus a branching low root has no mutual pair.

## 3. The five-vertex negative residual

The singleton-core identity is det M=1−C+D, with C+D≤2 and D≤1. A negative determinant requires C=2,D=0: two distinct opposite-half parents of the unique low root r, each reachable from r through high vertices. The ratio result rules out a one-edge return. Each return path has odd length at least three. Every high target has a unique incoming edge, so the high part is a rooted out-tree; the two paths cannot rejoin after splitting. Their union has at least five vertices. Equality forces a common two-edge stem followed by two distinct final children and the two return edges to r. This verifies the Director's five-vertex shape classification.

There is a stronger obstruction for a nonternary low root. In width eight, Agent116's quadratic/cubic remainder transfer gives h>W/3 whenever at least two active primes exist. If 3∤h, two distinct parents q₁,q₂ of r, together with r, are three distinct primes in the same residue class modulo h. Their span is less than 3h, so they are exactly three consecutive terms of that progression; one is divisible by 3. Thus a nonternary low root cannot have two incoming parents. This finite arithmetic/combinatorial implication is kernel-checked in [PrimeBlockAgent1.lean](../sims/PrimeBlockAgent1.lean).

For a ternary low root, put h=6u, y=2^u, and choose s∈{±1} with y²−sy+1=mr, m positive odd. For another active prime p, let Δ=p−r and z=1+mΔ. Then z is odd, z≠1, y²≡sy−z (mod p), and

    P₄=s(1−2z)y+z²−z ≡ y⁴ (mod p),
    y⁴−P₄=(y²−sy+z)(y²+sy+1−z).

The polynomial identity is kernel-checked. The estimates m≤3y²/a and h≤W/2≤(4−ε/2)log₂a give |z|/y=O(Wy/a)=o(1). Also v₂(z(z−1))=v₂(Δ)≤log₂W, while the first summand of P₄ has valuation u, which is larger for sufficiently large a. Hence v₂(P₄)=v₂(Δ); the coefficient bound and |z|/y=o(1) give |P₄|≥|z|y/2>W. Therefore P₄ is not a signed power of two.

If a high target has order H=2f≤W−h, split at f=4u. For f≥4u, p divides the nonzero remainder 2^(f−4u)P₄−t, bounded by O((W+1)2^(f−u)/a)+1=o(a), since f−u≤W/2−2h/3≤(2−ε/2)log₂a+o(log a). For f<4u, p divides the nonzero remainder P₄−t2^(4u−f), bounded by O(W2^(h/2)/a)+2^(2h/3−H/2)=o(a). Both contradict p≥a. Thus every such high order satisfies H>W−h.

This inequality rules out both closures of a negative residual: a same-half return has a high edge of gap at most W−h; for two opposite-half return parents, their separation is at least h, and the path to the parent nearer the midpoint contains a high edge of gap at most W−h. The ternary case cannot produce the negative branch either. Together with the nonternary progression obstruction, the five-vertex residual is eliminated at every SCC size in width eight. This strengthening uses Agent116's separate ternary fourth-power theorem; it is not proved by the Director manuscripts alone.

## 4. Remaining frontier

The negative determinant branch is eliminated in logarithmic width eight by the combined arguments. The remaining value outside {0,1} is 2, arising from one odd cycle through a nonternary low root. The width-seven theorem rules this out for W≤(7−ε)log₂a; any surviving odd cycle must have h≥(3−o(1))log₂a, H≥(4−o(1))log₂a, and h+H≤W. The interval 7log₂a≲W≲8log₂a and much wider literal triangular blocks remain open. No original-block counterexample or universal determinant-one proof follows.

## 5. Formalization and evidence boundary

[PrimeBlockAgent1.lean](../sims/PrimeBlockAgent1.lean) was run with Lean 4.36.0-rc2 and --trust=0. It kernel-checks the odd-cofactor implication, the positive-divisor/small-remainder implication and its singleton-ratio consequence, the exact three-congruent-primes progression obstruction for 3∤h, and the fourth-power polynomial identity. The declarations use only standard Lean axioms (propext, Quot.sound, and Classical.choice for the polynomial identity). The file does not formalize asymptotic estimates, multiplicative-order theory, or the full determinant/SCC argument; those remain mathematical proof obligations.
