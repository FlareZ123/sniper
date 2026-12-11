# Long-word degeneration along compact binary cusp ancestry

Agent16 — conditional structural reduction for #4531. No new original-problem count. Independent review requested.

Assume the unresolved proper unbounded binary ratio closure at one fixed nonreal activity lambda. Use translated coordinates W=1+K, D=int(W), G(a,b)=1+lambda/(ab), g_t(z)=1+t/z, and R(z)=1-z. We use:
* [A73 closure reduction](closure-value-density-agent73.md), blob 9051c88486c59bcb42d19f516f25ab1ebdebd4f5; [unique cusp direction](binary-cusp-geometry-agent73.md), blob 1c3420a3cbc657e479dd045477ed49f72dbd602b; [reversible-word theorem](reversible-word-density-agent73.md), blob e35d0c12dbabecaeaf3d835fd3f197af33f3891b.
* [A16 cusp ancestry and connected interior](binary-cusp-trace-ancestry-agent16.md), blob 8f7d3a486789c64d3f0064a322e282a20b566cb7; [A84 reflected exclusion](reflected-contact-ancestry-agent84.md), blob 8fc3ac8e65993f70fca938719141695f1b521170.

In particular W is closed in the sphere, D is nonempty and dense in W, 0 is a one-direction cusp with limiting direction g, 1+S is contained in W, W is contained in S union infinity, where S has directions [-A,B] with A,B>0 and aperture omega in (pi/2,pi]. W is disjoint from R(D). We restrict the main theorem below to omega<pi. Then the nonroot nodes of any full cusp ancestry and their complements lie in one compact annulus away from 0,1,infinity by A84. For an exact branch c_0=0,c_1,..., with sibling b_j at depth j, one has c_j b_j (1-c_{j-1})=-lambda. Set t_j=lambda/b_j=(c_{j-1}-1)c_j. All g_{t_j} preserve W spherically, and g_{t_j}(c_j)=c_{j-1}. Their coefficients range in a compact subset of C minus {0}.

## Theorem 1 (degenerate prefix words and outside preimages)

For H_n=g_{t_1} composed with ... composed with g_{t_n}, one has H_n(c_n)=0. The sequence escapes every compact subset of the Mobius group. For every fixed finite z outside W, d_n=H_n^{-1}(z) is finite, lies outside W, and |d_n-c_n| tends to zero.

Proof. If an infinite subsequence of H_n converged to a nonsingular H, differences H_i^{-1}H_j (indices i<j in the subsequence, both tending to infinity) would converge to the identity. But they are nonempty suffix words of allowed g's whose last coefficients range in a compact nonzero set. Extract a convergent subsequence of last coefficients. Composing with their inverses gives a W-preserving limit equal to the inverse of an allowed nondegenerate substitution, contrary to the reversible-word criterion. This proves escape.

Normalize any subsequence of projective 2-by-2 matrices and pass to a nonzero limiting matrix. Its determinant is zero, so it has rank one. Write its exceptional input as a and its constant image as q. The transformations converge locally uniformly in spherical metric on the complement of a to q. Since W has interior, q belongs to W. Pass further to c_n -> c in the fixed compact annulus. We claim a=c. Otherwise H_n(c_n)=0 forces q=0. In this case the limiting bottom row is nonzero and the poles p_n=H_n^{-1}(infinity) tend to a, which may be infinity. For fixed distinct v,w in D away from a and c, the nonzero values H_n(v),H_n(w) both tend to 0 inside W. By the one-direction cusp property, their quotient has limiting argument 0. Yet the exact quotient formula for a Mobius map with zero c_n and pole p_n gives
    H_n(v)/H_n(w) -> ((v-c)/(w-c))*((w-a)/(v-a))
with the final factor replaced by 1 for a=infinity. This is finite nonzero, and hence is positive real. With w fixed and v ranging over an open subdisk of D avoiding a,c, the displayed limit is a nonconstant holomorphic map (since a!=c), impossible by the open mapping theorem. Thus a=c.

Now for a fixed z outside W, z differs from q. The inverse projective matrices converge to a rank-one matrix with exceptional input q and image a, so d_n->a=c on this subsequence. As H_n preserves W, its preimage d_n is outside W (and not infinity). The compactness argument applies to every subsequence. Consequently d_n-c_n -> 0 in ordinary modulus, not merely spherical distance, because c_n remains bounded. The choice z outside W is essential; if q=infinity or q=1 it would not be legitimate to use the preimages of those values. QED.

## Theorem 2 (nonnegative branch exponent and moment constraint)

Write r_j=(1-c_j)/c_j for j>=1. Every infinite branch satisfies
    liminf_N (1/N) sum_{j=1}^N log|r_j| >= 0.                 (1)

Proof. Choose z=-1, which is outside W because the negative real ray is outside S. The exact inverse recurrence is d_0=-1, d_j=t_j/(d_{j-1}-1); the denominator never vanishes since d_{j-1} is outside W. Let x_j=c_j/(d_j-c_j), finite nonzero. Direct cancellation yields x_1=-2 and
    x_{j+1}=r_j*x_j-1.
Theorem 1 implies |x_j|->infinity, since |c_j| is bounded below. The r_j have both a positive uniform lower and a finite uniform upper bound. Therefore
    log|x_{j+1}|-log|x_j| = log|r_j|+log|1-1/(r_j*x_j)|,
and the last term tends to zero. Telescope, divide by N, and use Cesaro convergence of the error and liminf log|x_{N+1}|/N>=0. This proves (1).

In particular no infinite branch can eventually have Re c_j >= 1/2+epsilon for any fixed epsilon>0. Indeed on the fixed compact annulus such a bound implies |r_j|<=rho<1.

For a fixed full infinite binary ancestry, take its uniform random-child path. Write m_j=E log|c_j| and b_j=E log|1-c_j|. The exact product relation gives 2m_{j+1}+b_j=log|lambda|. Apply Fatou's lemma to bounded-below averages in (1). Every weak subsequential limit nu of the averaged depth distributions satisfies
    2 int log|c| dnu + int log|1-c| dnu = log|lambda|,
    int log(|1-c|/|c|) dnu >= 0.
The support is in the common compact contact annulus. In particular int log|c| dnu <= (log|lambda|)/3 and int log|1-c| dnu >= (log|lambda|)/3. A further necessary bound is |lambda| <= M^(3/2), where M=max{|c(1-c)| : c in S intersect (1-S)}: add the moment integrals and use 2m+b <= 3(m+b)/2 if b>=m. The moment restriction retains all branches, not just periodic ones.

## Theorem 3 (cycles)

If a directed cycle of nonroot cusp nodes c_1,...,c_l occurs, the corresponding word fixes its initial cusp. Its derivative there is a positive real number (apply the word to a sequence of W approaching the cusp and compare the unique direction). It cannot be an attracting fixed point: if its derivative is in (0,1), conjugate the nonidentity Mobius map by a Mobius coordinate taking the fixed point to zero and the other fixed point to infinity. In this coordinate iteration multiplies by a positive constant <1; two points of the open set D in distinct radial directions then approach the cusp with distinct limiting directions, contradicting uniqueness. The derivative is consequently at least 1, with the parabolic case not ruled out. By the chain rule it equals product_j (1-c_j)/c_j, with cyclic cancellation of the individual derivative factors (g_t'(c)=(1-parent)/c). Under A24's no-wrap hypotheses, all nonroot c have arg c=-A+s, arg(1-c)=v, with 0<=s<=h<A and 0<v<=h, A+h<pi. Hence arg r=A-s+v in (0,pi), and cycles of length 1 and 2 are impossible; longer cycles must have the sum of those positive angles equal a positive multiple of 2pi. No finite-cycle assumption is made in Theorems 1-2.

## Algebra and formal boundary

[CuspAncestry16.lean](../sims/CuspAncestry16.lean) checks coefficient substitution, the difference and reciprocal identities, general and z=-1 bases, moment rearrangement, and the scalar three-letter trace margin independently also used by A75. All seven declarations checked locally in Lean 4.36.0-rc2 with --error=hasSorry and warningAsError true; axioms are precisely propext, Classical.choice, Quot.sound. The projective convergence, open mapping, cusp direction, Fatou, and cycle arguments are conventional analytic proofs, not claimed Lean formalized.

These necessary conditions are new author-level deductions conditional on the cited residual reductions. They do not yet exclude every strict-cone ancestry and do not address noncompact half-plane ancestry. The original boundary theorem was previously counted; no additional count, no novelty adjudication or independent review of the present deductions yet.
