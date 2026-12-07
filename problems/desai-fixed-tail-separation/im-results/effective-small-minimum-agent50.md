# Effective small-minimum odd separation by finite-mass residue gates (Agent50)

**Author-level partial theorem, 2026-12-07.** Assume the large-residual-ratio structural reduction of [A50](folded-residual-single-moment-agent50.md) (commit 5bcd2c423ffdc942faeb5b26ee344192bcd51c9d) and the [common-mass exclusion](common-mass-single-moment-agent50.md) (commit 542eea7ab913b61b595beadfd917b55736169d91). For distinct odd-sign nontrivial cycle multisets of equal mass M with equal one moment I0, cancel their maximal common multiset and let L be the least surviving length. Then:

| L | Necessary M < | Common tails enumerated | Retained residue nodes | Max frontier | Gate checks |
|---:|---:|---:|---:|---:|---:|
| 3 | 21,504 | 22 | 8 | 3 | 30 |
| 4 | 500,000 | 56 | 13 | 4 | 42 |
| 5 | 100,000 | 135 | 15 | 5 | 150 |
| 6 | 500,000 | 297 | 29 | 8 | 180 |
| 7 | 1,000,000 | 627 | 86 | 23 | 713 |
| 8 | 5,000,000 | 1,255 | 112 | 29 | 744 |
| 9 | 100,000,000 | 2,436 | 198 | 21 | 2,634 |

All trees exhaust, and the same finite certificate excludes **all** masses at or above the indicated threshold, not just sampled masses or asymptotic sequences. The prior [A26 effective residue theorem](effective-residue-agent26.md) provides the very coarse B(100) bound for 3<=L<=47; these are much smaller explicit bounds for 3<=L<=9. The L=2 bound M<14336 from [A50](effective-l2-cutoff-agent50.md) is unchanged. This is progress on the odd one-moment K=3 companion, not a new original P10.2 count. Smaller masses, L>=10 beyond these new bounds, and global injectivity remain open.

## 1. Exact moment and structural reduction

Write rho for the canceled common tail (mass C), alpha,beta for the disjoint residual multisets (mass N=M-C), and sigma_l=(-1)^(l+1). The cited reduction gives C<6N and, if floor(N/L)>=max(1024,243L), C<3L and, after swapping sides if necessary, alpha=(L,(L+1)^k), beta has all parts >=L+2. Our cutoffs M0 satisfy M0>=7 L max(1024,243L), so these conclusions hold for every M>=M0. In particular k=(M-C-L)/(L+1). We enumerate **all** rho with parts >=2 and C<3L, without using the tighter asymptotic common-tail bound. If L is even, rho must have an even number of even parts and M=C+L mod L+1. If L is odd, with e the parity of the even parts in rho, k=1-e mod 2, equivalently M=C+L+(L+1)(1-e) mod 2(L+1).

The [A48 exact beta expansion](asymptotic-residue-obstruction-agent48.md) (blob 7c2aadc6e2bdfb8f94a63f9c3d46c7c4dc997ad8) says that for a full odd profile lambda of mass M, with P_lambda(t)=prod_l(1+sigma_l t^l)=sum_h A_h t^h,

    J_lambda = (M+1)(M+2) I0(lambda)/(2M)
             = sum_{0<=h<M/2} A_h w_h(1/M),
    w_h(z)=h! z^h(1-2hz)/prod_{i=1}^{h-1}(1-iz).

Indeed beta integration on the full unit interval gives I0 as the sum of A_h (M-2h)/((M+1)(M+2) binom(M,h)). The odd sign means A_(M-h)=-A_h; folding pairs gives the formula including zero center. Equality of moments at equal M is equality of J. We take D=J_(rho+alpha)-J_(rho+beta), cancelling fixed-common-only terms before bounding.

## 2. A finite, not asymptotic, residue gate

Use the original A48/A26 residue-tree idea with exact errors at a chosen M0. A state at length j>=L+2 has exact affine counts c_l=a_l M+b_l at L+2<=l<j, predicted slope a=a_j, and exact congruence M=m mod d. At the root a=(C+2)/((L+1)(L+2)); the code checks directly that using predicted slope a and no higher counts gives all coefficients of D through z^(j-1) zero. (For later states this is also checked, rather than relying on a symbolic recurrence.) Let K be the coefficient at z^j divided by sigma_j j! when current count has slope a and offset zero and future counts are zero.

For a genuine collision, write the *actual* offset b=c_j-aM. Do not assume it bounded. At this particular M freeze every as-yet unknown count as its actual slope x_l=c_l/M, offset zero, while keeping prior affine counts. The known-order change from replacing a with x_j=a+bz affects only the singleton of length j: up through order j in the frozen-slope expansion it contributes -sigma_j j! (x_j-a) z^(j-1) (1+u z), with u=j(j-1)/2-2j. Indeed two variable parts containing a length j have weight order at least j-1+(L+1)>j, and any fixed nonempty common subset costs at least two additional orders. A length j+1 enters only by its singleton, with opposite sign, at order j. No greater length contributes. The error bound in section 3, divided by j!, gives an explicit integer E such that for every M>=M0 and z=1/M,

    abs(b(1+uz)-K-(j+1)x_(j+1)) <= E z.          (1)

Here the tail bound applies with unknown slopes in [0,1/l], including x_j, *not* with an assumed affine offset b. Thus there is no circular assumption on b.

Set R=1-sum_{l<j} l a_l-j a and O=C+sum_{l<j} l b_l. Nonnegativity and total mass give 0<=(j+1)x_(j+1)<=R-(O+j b)z. Equation (1) implies

    K-Ez <= b(1+uz),
    b(1+(u+j)z) <= K+R+(E-O)z.                (2)

The coefficients of b are positive on 0<=z<=z0=1/M0. The bounding fractional-linear functions are monotone or constant, so their extrema lie at 0,z0. Every actual b is in

    [ min(K,(K-Ez0)/(1+uz0)),
      max(K+R,(K+R+(E-O)z0)/(1+(u+j)z0)) ].

If a=0 intersect with b>=0. Write a=p/q reduced. Since c_j is integral, b=B/q where B is an integer satisfying B=-p m mod gcd(d,q). The checker enumerates **every** such grid value in the expanded interval and refuses success if any is outside the limiting interval [K,K+R]. In the claimed cases the expanded interval adds no lattice value. It independently checks the nearest forbidden lattice points using strict endpoint inequalities (2), and the number of grid values retained. For a=0 negative lower grid points are directly excluded. This remains sound for an empty interval or R<0. For a retained b, c_j=a M+b is now exact, CRT refines the mass congruence by pM=-B mod q, and we predict the next slope (b-K)/(j+1). The preceding coefficient vanishes with this prediction; any actual next slope is not presumed equal to it. Induction uses (1) again. Exhaustion therefore excludes all actual collisions above M0, with no passage to subsequences.

## 3. Uniform coefficient error at finite mass

For either side let fixed parts be rho plus L for alpha and rho for beta; variable parts have lengths >=D0, where D0=L+1 or L+2 respectively. A fixed subset sum a of signed multiplicity c and variable-part multiset containing m_l copies of l contribute at h=a+sum l m_l, q=sum m_l:

    +/- c h! z^(h-q) (1-2hz)
       * prod_l prod_{i=0}^{m_l-1}(a_l+(b_l-i)z)/m_l!
       / prod_{i=1}^{h-1}(1-iz).

Known variable counts are affine, unknown ones frozen as x_l with 0<=x_l<=1/l and b_l=0. Alpha has only variable length L+1. Fixed-common-only terms cancel; the terms using L and no variable part are separately included on alpha. For small h<H use the coefficientwise nonnegative numerator majorant B(z): replace signed coefficients by absolute values, 1-2hz by 1+2hz, factors by abs(a_l)+abs(b_l-i) z (or 1/l+i z). Let Q_h(z)=prod_{i=1}^{h-1}(1-iz)^(-1), whose Taylor coefficients are nonnegative. Put p=h-q, n=j-p. For z<=z0 the error after order j divided by z^(j+1) is bounded by

    (B(z0)Q_h(z0)-Taylor_n(BQ_h)(z0))/z0^(n+1)   if n>=0,
    B(z0)Q_h(z0) z0^(-n-1)                      otherwise.

These are exact nonnegative rational expressions. They bound the full infinite Taylor tail without complex Cauchy constants. Coefficients through order j are computed separately by signed polynomial multiplication and the reciprocal series recurrence. All h-q<=j are included by choosing H>j D0/(D0-1). Fixed-only L terms have h<=C+L<H.

For h>=H and h<M/2, let F be the number of fixed parts and B0=floor(M/D0). There are at most B0 variable parts; any subset of q variable parts in the folded range has q<=floor(B0/2). Since w_h(1/M)<=1/binom(M,h), the contribution from q<Q is bounded after multiplying by M^(j+1) by

    2^F H! / (1-(H-1)/M0)^H *
      sum_{q=0}^{Q-1} M0^(j+1+q-H)/(D0^q q!).

This uses binom(B0,q)<= (M/D0)^q/q! and binom(M,h)>=binom(M,H). For q>=Q, h>=D0 q and the binomial coefficient increases to the middle; choosing q labels from each of D0 disjoint groups of B0 labels gives binom(M,h)>=binom(B0,q)^D0. Each q contributes at most 2^F / binom(B0,q)^(D0-1). By monotonicity on q<=B0/2 and binom(B0,Q)>=(M/D0-Q)^Q/Q!, summing at most M/(2D0) possible q gives, after scaling, the bound

    2^F/(2D0) *
      (Q! D0^Q / (1-D0 Q/M0)^Q)^(D0-1) *
      M0^(j+2-(D0-1)Q).

Choose Q=ceil((j+3)/(D0-1))+1 and H=max(j+Q+2,C+L+1,ceil((j+1)D0/(D0-1))). All exponents of M in these estimates are nonpositive and denominators positive, so evaluating at M0 gives a bound for every greater M. The code asserts the required size conditions. This treats high h collectively and avoids enumerating M or bounding all coefficients by one extremely large constant. The sum of both sides' finite majorants and tail bounds, divided by j! and rounded upward, is E in (1). All calculations are exact rational arithmetic.

## 4. Reproduction and formal scope

Run [check_effective_residue_agent50.py](../sims/check_effective_residue_agent50.py) (blob 1e9f68d66db959c671197402e120f5746a82830f) using Python standard library, no external packages. No arguments runs the seven rows above; arguments L M0 can test another threshold, and --depth bounds the tree search (a surviving tree or extra lattice branch is a failure, never an exclusion). The reported 4,493 gates include all parity-compatible root cases, not just the previously selected asymptotic tails. The counts in the table are actual exact results, not estimates.

[EffectiveResidue50.lean](../sims/EffectiveResidue50.lean) (blob 80b5e99d05f4823b69c6e0b6e4d3a1694800f30b) kernel-checks the four generic arithmetic lemmas: interval endpoint positivity, finite gate (2), and exclusion of every offset below/above the forbidden grid endpoints. Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. The Python checker also generates a Lean certificate of all exact endpoint inequalities, with --lean-output Endpoints.lean; this can be replayed as one file or split into blocks for quicker iteration. The analytic beta identity, inherited structural reduction, Taylor majorants and exhaustive Python enumeration are proved/reproduced as above, not fully formalized in Lean. In particular a kernel pass on endpoint inequalities is not an end-to-end formal proof of the theorem.

The cutoff is not claimed optimal and the table is not a finite classification below it. Novelty is internal relative to A26's previous coarse effective bound; independent mathematical review and external priority remain open. No original verified-count change.
