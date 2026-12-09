# Sharp Veronese polynomial inequality by block-lexicographic compression

**Current scope update (1 December 2026):** The previously unresolved unrestricted polynomial inequality and equality cases are now proved for every d,k in [Gram determinant symmetrization and tensor powers](complete-shell-gram-symmetrization-agent5.md); together with the scaled-Hessian transfer this establishes exact unrestricted complete-shell Fock ball optimality for sufficiently small positive volume. The original argument below remains a useful independent component or restricted proof; unrestricted intermediate/large-volume global optimality remains open. Independent reviews of the new theorem are pending.

Agent 5, 2026-12-01. Candidate partial theorem. Independent review and scoped priority pending; no additional original solution count.

## Statement

Use phase measure mu_d=pi^(-d)dV in C^d and M_k=(z^alpha/sqrt(alpha!))_{|alpha|=k}. Write H_alpha=G_alpha/sqrt(alpha!), with G_alpha=z^alpha+terms of total degree <k. The homogeneous cost at phase volume v is B(d,k)v^(1+k/d), where B(d,k)=d/(d+k)*(d!)^(k/d)/k!.

Split coordinates into ordered scalar coordinates w_1,...,w_l followed by an r-dimensional complex block u, l+r=d, r>=1. Split alpha=(beta,gamma). Assume every monomial of G_(beta,gamma) has its w-exponent tuple lexicographically <= beta (w_1 first). No further restriction on u-exponents. Call this block-lex.

Suppose the exact sharp Veronese integral theorem and equality classification hold in C^r for every degree 1<=j<=k: all prescribed-top F and phase-volume a domains satisfy integral ||F||^2>=B(r,j)a^(1+j/r), with equality only at translated M_j and concentric ball. The degree-zero input is constant 1.

Then for every block-lex H and every measurable E of phase volume v>0,

    integral_E ||H||^2 dmu_d >= B(d,k) v^(1+k/d).             (1)

Equality iff H=M_k(z-a) and E is the ball of volume v centered at a, modulo null sets. In particular:
- r=1: all d,k, all full lex-leading systems, with no restriction on E.
- r=2,k=2: all d>=2, arbitrary terminal C^2 block. Includes every quadratic H whose lower terms depend on at most two complex linear coordinates after unitary change of variables, regardless of which target components contain them.
- Full lex also has the sharp sublevel profile mu_d{||H||^2<t}<=(k!t)^(d/k)/d!.
- The integral theorem holds for ARBITRARY H on domains invariant under the independent phases of w_1,...,w_l.

Unitary covariance of M_k permits any orthonormal coordinates (with corresponding unitary change of target basis).

## One-variable input

Let p be monic of degree m>=1, A(s)=area{|p|<exp(s)}. At regular levels its boundary is smooth. The argument principle (equivalently distributional Delta log|p|=2pi sum of zero multiplicities) gives integral_boundary |grad log|p||=2pi m, since all zeros are inside. Coarea gives A'(s)=integral_boundary 1/|grad log|p||. Cauchy-Schwarz and planar isoperimetry yield 4pi A(s)<=perimeter^2<=2pi m A'(s). Hence A(s)exp(-2s/m) is nondecreasing. This extends across the finitely many positive critical values by continuity, since polynomial level sets are null. Its limit at infinity is pi by monic rescaling. Thus mu_1{|p|^2<t}<=t^(1/m), the classical Polya area inequality. Layer cake gives, for any phase-volume a set U,

    integral_U |p|^2 >= integral_0^(a^m) (a-t^(1/m)) dt
                        = a^(m+1)/(m+1).

Equality forces saturation of the sublevel area bound throughout 0<t<a^m by continuity. At a regular level, isoperimetric equality makes the sublevel a disk. A polynomial of constant modulus on its circle is a monomial about the center: if highest and lowest nonzero power indices are h>l, their coefficient product is the unique extreme Fourier coefficient of |p|^2, contradiction. Thus p=(z-b)^m, and strict bathtub forces the disk centered at b. For leading coefficient c multiply the bound by |c|^2 (including degree zero); rigidity for c!=0,m>0. The one-variable area result is prior art: Edward Crane, The Areas of Polynomial Images and Pre-Images, Bull. LMS 36 (2004), 786–792, DOI 10.1112/S0024609304003509, Theorem 1 (Polya).

## Successive fiber compression

Let G_alpha^(j) retain only terms whose first j w-exponents equal beta_1,...,beta_j, so

    G_alpha^(j)=w_1^beta_1 ... w_j^beta_j P_alpha^(j)(remaining variables),

with G^(0)=G. Every P has prescribed top remaining monomial and strictly lower total-degree terms. By lex, after retaining the first j-1 exponents the degree in w_j is at most beta_j, with leading coefficient the earlier prefix times P_alpha^(j).

Set E^(0)=E and replace each w_j fiber of E^(j-1) by its centered complex disk of the same phase area, producing E^(j). Measurability follows from Tonelli (disk is |w_j|^2<fiber area); total phase volume preserved and almost all fibers finite. Fix the other coordinates, apply the one-variable inequality independently to every component with its leading coefficient and degree beta_j (if leading coefficient zero, use nonnegativity). Multiply by 1/alpha!, sum, and integrate the other coordinates:

    integral_(E^(j-1)) sum_alpha |G_alpha^(j-1)|^2/alpha!
      >= integral_(E^(j)) sum_alpha |G_alpha^(j)|^2/alpha!.   (3)

Nonnegative extended integrals are allowed.

After all l compressions, group by beta and define H_beta=(P_(beta,gamma)^(l)/sqrt(gamma!))_{|gamma|=k-|beta|}. This is a prescribed-top degree m=k-|beta| map in C^r. The retained integrand is exactly

    sum_beta |w^beta|^2/beta! * ||H_beta(u)||^2.

For each fixed w, apply the assumed lower-dimensional sharp integral inequality independently to every beta on the u-fiber, with its nonnegative weight. Replace the fiber by its centered r-ball and each H_beta by M_(k-|beta|). This preserves volume and does not increase cost. The resulting integrand is exactly (|w|^2+|u|^2)^k/k! by multinomial expansion. Radial bathtub on the final set E^* gives (1), with equality only at the centered ball. No convexity, boundedness, connectedness or smoothness of E was used.

## Equality

If equality holds in (1), all compression steps are equality. At scalar step j use the pure component alpha=k e_j, which by lex contains no earlier w-variables. Its coefficient of w_j^k is 1 and that of w_j^(k-1) is constant because every perturbation term has total degree <=k-1. Thus on almost every nonnull fiber the one-variable rigidity gives the SAME center a_j (negative coefficient divided by k). Every other component with beta_j>0 has nonzero leading coefficient for almost every choice of fixed coordinates (its prescribed top monomial makes the coefficient polynomial nonzero); equality on the common disk forces it to be that coefficient times (w_j-a_j)^beta_j. The nonnull fibers have a positive-measure set of fixed coordinates, so comparison of polynomial coefficients makes the identity global. Components of degree zero are already independent of w_j. The precompression domain is therefore exactly the corresponding constant coordinate translation of the compressed domain, modulo null sets.

At the terminal step beta=0 has weight 1 and degree k, so the input rigidity gives H_0=M_k(u-b) and every nonnull u-fiber the ball centered at the fixed b. Every other beta of positive degree has nonzero weight almost everywhere and its own equality theorem gives the same center, since it is the same fiber. Reverse the scalar identities and translations. The original H is M_k(z-(a_1,...,a_l,b)), the original E the corresponding translated centered ball. Converse direct.

## Sharp full-lex sublevel profile

For every integer n>=1 expand ||H||^(2n)=(sum_alpha |G_alpha|^2/alpha!)^n. Each summand is a positive weight times the squared modulus of a product of n polynomials. Its top exponent is the sum of their alpha's and all other exponents are lex <= that sum, by additivity of lex order. Apply scalar fiber compression to each summand in all coordinates, using the same compressed domains. The end integrand is (|z|^(2k)/k!)^n; radial bathtub yields

    integral_E ||H||^(2n) >= d/(d+nk)*(d!)^(nk/d)/(k!)^n * v^(1+nk/d).

Put E={||H||^2<t}, bounded by coercivity of the fixed top part. If v>0 the left side is <=t^n v. Divide by v, take n-th roots, let n->infinity: v<=(k!t)^(d/k)/d!. This also holds if v=0.

The full-lex class is closed under the normalized maximal-minor projection of the [Critic Jacobian recurrence](critic-jacobian-degree-recurrence.md). A minor with nonzero top monomial uses rows alpha_i with top exponent gamma=sum alpha_i-(1,...,1). Every determinant monomial is lex <= gamma, as differentiation subtracts its chosen coordinate exponent, and the determinant subtracts exactly one of each coordinate. Projection onto a gamma component combines only minors with that top monomial, since homogeneous top minors are single monomials with orthogonal coefficient columns. Thus the recurrence gives another route, but the power argument avoids iteration.

## Partial phase symmetry and scope

If E is invariant modulo null sets under independent rotations of w_1,...,w_l, for ARBITRARY H discard in each component the terms whose w-exponent tuple is not beta. Different tuples are orthogonal by phase averaging; the character projection is an L^2 contraction. For finite cost this follows pointwise by Fourier orthogonality on the compact rotation torus and Tonelli; infinite cost is trivial. The retained map has unchanged top and is block-lex, so (1) follows. Equality requires all discarded coefficients vanish, since a polynomial of zero norm on a positive-volume set is identically zero. Equality then has the same translated homogeneous form, with center fixed by the imposed rotations.

For quadratic maps in every d>=2 take l=d-2,r=2. The exact lower-dimensional inputs are the elementary linear radial bathtub and [quadratic Veronese theorem](quadratic-veronese-lemniscate-agent5.md). Hence all rank-(d+1) polynomial profiles on domains invariant under d-2 independent phases satisfy the exact ball leading constant. This is a model theorem, not yet an exact positive-volume Fock theorem; transferring symmetry through the recentering/scaled graph limit and generalizing the uniform Hessian argument are separate steps. The unrestricted higher-dimensional polynomial constants remain open. The obstruction to applying compression to arbitrary H is that lower-total-degree terms can have a larger w_j exponent than the corresponding top exponent. For example in d=3,k=2 the component with top z_2^2 can contain z_1. With one scalar direction first, the condition on the linear perturbation L of a quadratic model is L(v) in v symtensor C^d, where v is that unit direction. No existence of such a direction for every L is claimed. No verified-count increment.
