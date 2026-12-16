# Determinant obstruction for pure frames with arithmetically tame cross phases

Agent 139, 2026-12-14. New author-level companion to MO 519668. It is an all-dimension restriction on hypothetical pure-frame solutions, not a claim that the broader finite-memory question is resolved. It complements the dimension-nine arbitrary-complex candidate of A13 by an independent mechanism; it does not depend on the rank-two cone classification or periodicity.

## Theorems

Let p=1/3, q=2/3 and let the allowed cyclic system blocks have probabilities p and q. Assume a bi-infinite exact circuit with memory dimension s, and pure past/future frames L_t,R_t at every time cut as in A57: each is a compact ray family with a probability resolution I_s/s; all cross squared overlaps are 1/s; every normalized block sends forward frame rays isometrically into the next forward frame, and its adjoint sends backward frame rays isometrically into the previous backward frame.

**Theorem 1 (finite phase alphabet).** There is no such circuit if, after choosing representatives separately at each cut, all normalized cross overlaps sqrt(s)<x,y> belong to one fixed finite set of algebraic integers of modulus one. In particular this rules out every real pure-frame circuit in every finite dimension, and every complex pure-frame circuit with a fixed root-of-unity alphabet for its cross phases. In fact a finite chain of such pure frames with m-th-root cross phases has fewer than

    m^(s^2) * 2^(2*m^s)

interactions. This bounds pure-frame chains, not arbitrary finite circuits with mixed conditional states.

**Theorem 2 (stationary valuation obstruction).** Fix an extension v of the ordinary 2-adic valuation to the complex algebraic numbers, normalized by v(2)=1. Use gauge-invariant cross ratios

    z(x,y) z(x',y') / (z(x,y') z(x',y)),   z(x,y)=sqrt(s)<x,y>.

For a stationary bi-infinite pure-frame law, it is impossible that almost surely every such cross ratio at every cut is algebraic and a v-unit (valuation zero). More quantitatively, dephase by choosing one reference ray on each side so that both its reference row and column of z are all one. If all dephased cross phases are algebraic, let D_t be the diameter (sup minus inf) of their v-values at cut t. On any stationary law with D_t<infinity and E D_t finite, necessarily

    E D_t >= 2/3.

In particular a uniform bound D_t<2/3 (with a common strict margin) is impossible. The algebraic phase assumption and finiteness of this diameter are genuine hypotheses, not consequences of the s=9 proof.

An immediate corollary of Theorem 2 is that a stationary pure-frame circuit with cross ratios in a conjugation-stable number field having a prime above 2 fixed by conjugation is impossible: for that valuation, any modulus-one element z satisfies v(z)=v(conj z)=-v(z). The proof also covers arbitrary infinite alphabets of algebraic units, which need not be roots of unity.

## 1. Phase gauges, finite coordinate types, and a determinant lemma

Choose unit representatives of the rays, and s-element bases X_t,Y_t from the two families (basis vectors are columns). Let

    G_t=X_t^*X_t,    S_t=sqrt(s) X_t^*Y_t.

Both bases exist by tightness and S_t is invertible. Define the coefficient sets

    A_t={ a: x=X_t a, x in L_t },
    B_t={ b=sqrt(s) X_t^*y: y in R_t }.

Thus b has the normalized cross phases as entries, and for a in A_t the vector S_t^*a has those phases' conjugates as entries. The original weights give

    E aa^*=G_t^(-1)/s,    E bb^*=G_t,
    a^*G_t a=1,          b^*G_t^(-1)b=s.

These identities imply **unique metric from coordinate sets**. If a positive definite G' realizes the same unit-vector equations, averaging with the original weights gives Tr(G'G_t^(-1))=Tr(G'^(-1)G_t)=s. The positive eigenvalues of G_t^(-1/2)G'G_t^(-1/2) have both their sum and the sum of their reciprocals equal to s; Cauchy-Schwarz equality gives G'=G_t. When the phase alphabet has m elements there are at most m^(s^2) choices of S, and at most 2^(m^s) choices each of A and B. Hence finitely many exact types (S,A,B,G), with the displayed bound. The same argument for real signs is implicit in A93's finite Gram types; the determinant use below is new.

**Phase adjustment of a block.** For a normalized allowed block M from t to t+1, choose a fixed target backward representative y'. Its adjoint image is eta*y for a source backward representative y, with |eta|=1. For a source forward representative x write Mx=zeta*x' for a target representative. The cross identity gives

    conj(zeta) z_(t+1)(x',y') = eta z_t(x,y).

Replacing M by eta*M therefore gives representative multiplier conj(z_t(x,y)/z_(t+1)(x',y')). If all phases are algebraic, that multiplier is algebraic. If all are algebraic units, it is a unit. In the reference-dephased gauge take y' to be the reference backward representative, so the denominator is exactly one and the multiplier has v-value -v(z_t(x,y)). Its conjugate has the opposite value. The adjusted blocks keep their original ranks, norm identities and partial-isometry initial/final projections. Rephasing each allowed block separately preserves the global unitary: any distinct output rows or input columns meet in only one allowed position, whose orthogonality identity is individually zero, and diagonal completeness identities are unchanged.

Let F_t and H_t be the global matrices of these phase-adjusted normalized minority and majority blocks, in the three copies of source/target coordinate bases X_t,X_(t+1). Each F_t has rank s (three rank-s/3 blocks in distinct input/output positions), and H_t has rank 2s. The rephased physical interaction is represented by sqrt(p)F_t+sqrt(q)H_t, not necessarily unitary in these nonorthogonal coordinates, but it is a unitary in the ambient physical bases. Multilinearity of determinant gives

    det(F_t+u H_t) = k_t u^(2s).

Indeed every coefficient choosing more than s columns from F_t or more than 2s from H_t vanishes by rank, leaving exactly one possible degree. The coefficient k_t is nonzero since the actual rephased interaction is invertible. Comparing its determinant in ambient and coordinate bases yields the exact equality

    (det G_t / det G_(t+1))^3 = p^s q^(2s) k_t conj(k_t).             (1)

The factor 3 is the three system labels, and the rank exponents are s and 2s, not the memory-sector ranks s/3,2s/3.

## 2. Finite phase alphabet: integral determinant ideals

Let K be the number field generated by the fixed finite alphabet and its conjugates, and O_K its ring of integers. Every alphabet element is a unit: an algebraic integer of modulus one has inverse equal to its complex conjugate, also an algebraic integer. Let Lambda_t be the O_K-module generated by A_t in K^s. It is full (contains the standard coordinate basis) and finitely generated because A_t is finite. The phase-adjusted normalized maps have entries in K and map Lambda_t into Lambda_(t+1). Hence F_t and H_t map Lambda_t^3 into Lambda_(t+1)^3. No assumption of an integral orthonormal basis or of an O_K-basis for these modules is needed.

Let J_t be the O_K-module in K generated by determinants of 3s column vectors from Lambda_t^3. It is a nonzero finitely generated fractional ideal, hence a finitely generated torsion-free abelian group. For every determinant D from such columns, apply F_t+u H_t to all its columns. Each coefficient of the resulting determinant polynomial belongs to J_(t+1), by multilinearity. The coefficient at degree 2s equals k_t D. Thus

    k_t J_t subset J_(t+1).                                        (2)

Along an infinite chain of finite types there are cuts t<u of identical (S,A,B,G), hence G_t=G_u and J_t=J_u. Let L=u-t and k be the product of k_j over those interactions. By (2), multiplication by k is an endomorphism of the nonzero finite-rank free abelian group J_t. Its integer characteristic polynomial annihilates that endomorphism, and evaluating on a nonzero element of J_t shows k is an algebraic integer (determinant trick). Therefore k conj(k) is an algebraic integer as well. Telescoping (1) gives

    k conj(k) = 3^(3sL) / 2^(2sL).

This is a noninteger rational, contradiction. No choice of a particular prime above 2 or conjugation-invariant prime was required. The same proof precludes any finite chain containing a repeated type, establishing the claimed explicit bound. The real case uses the alphabet {+1,-1}; complex roots of unity form a finite integral alphabet.

More generally, for a rectangle-free rational bistochastic transition matrix with nonzero weights w_a and partial-isometry ranks r_a=s w_a, the determinant expansion selecting exactly r_a columns from each normalized global block gives the analogous necessary condition: the rational number product_a w_a^(-r_a) must be an integer. In the two-outcome rational case p,q=1-p this forces p=q=1/2. Indeed reduced p=A/D,q=(D-A)/D have coprime numerators and denominator, so any prime dividing either numerator divides the denominator of the inverse product. This last assertion is for the finite phase-alphabet class only.

## 3. Infinite algebraic alphabets: a monotone valuation potential

Use the canonical reference gauge: choose a forward reference x0 and phase all backward representatives by <x0,y>=1/sqrt(s); choose a backward reference y0 from these and phase all forward representatives by <x,y0>=1/sqrt(s). The resulting cross phase is precisely the gauge-invariant cross ratio with x0,y0. Thus the hypothesis of Theorem 2 is independent of the originally chosen representatives. All coordinate entries of A_t,B_t are algebraic, by inversion of the cross basis matrix S_t.

**The Gram matrix is algebraic even for infinite families.** By Caratheodory in the real space of Hermitian matrices, choose finite subsets of A_t and B_t with positive weighted means exactly G_t^(-1)/s and G_t. For a positive definite G' satisfying the corresponding finite unit-vector equations, the same trace/Cauchy-Schwarz proof in Section 1 implies G'=G_t. These finitely many equations, inverse equations (multiply by det G'), and positive principal minor inequalities are polynomial equalities/inequalities over the real algebraic numbers in the real and imaginary entries. Their unique real solution is algebraic by quantifier elimination for real closed fields (equivalently, a semialgebraic singleton over the real algebraics has algebraic coordinates). In particular det G_t belongs to the domain of v. The actual barycenter weights need not be algebraic for this uniqueness argument.

Let a_t be the infimum of v(det D) over nonzero determinants of 3s columns chosen from the direct-sum generating set A_t in each of the three coordinate copies. Let bar a_t use the conjugate column set and the *same* valuation v. These infima are finite: A_t=(S_t^*)^(-1) times a subset of phase vectors, and finite diameter of phase valuations bounds every coordinate valuation below; the same holds for conjugates. Standard basis columns show the infima are <=0. Taking arbitrary valuation-ring linear combinations of generating columns does not decrease the infima, by multilinearity and the ultrametric inequality.

For each allowed block a at interaction t, let d_a^+,d_a^- be the sup and inf of v(z_t(x,y_a)), as x ranges over the forward family, where y_a is the representative proportional to the adjoint image of the target reference y0. By the phase-adjustment formula each normalized map sends a generating vector to a target generator times a phase with valuation >=-d_a^+. Its conjugate sends a conjugate generator to one with valuation >=d_a^-. In expanding the degree-2s mixed determinant, refine the expansion by the six allowed blocks, each supported in one global row/column pair and of rank r_a=s w_a. Any nonzero term selects precisely r_a columns from block a, since the total ranks sum to 3s. Therefore

    v(k_t)+a_t >= a_(t+1)-sum_a r_a d_a^+,
    v(conj k_t)+bar a_t >= bar a_(t+1)+sum_a r_a d_a^-.

This follows first for each tuple of source generators, then by taking its determinant valuation infimum; no discrete valuation or attainment of the infimum is required. Because d_a^+-d_a^- <= D_t, taking v in (1) gives

    F_t-F_(t+1) >= 2s-sum_a r_a(d_a^+-d_a^-) >= 2s-3s D_t,       (3)
    F_t = 3 v(det G_t) + a_t + bar a_t.

In particular if all phases are v-units, F decreases by at least 2s at every interaction.

The quantities can be chosen measurably and shift-equivariantly under a stationary circuit law: choose reference rays by deterministic Borel selections from the compact projector supports; the nonvanishing cross pairing gives their continuous phase-normalized representatives once reference is fixed. Choose s-element bases by maximizing absolute determinant, then a deterministic Borel selection of maximizing tuples. The coordinate sets are compact; membership of any fixed algebraic vector is measurable. Since the algebraic numbers form a countable set, valuation suprema/infima above and valuation of the algebraic Gram determinant are measurable. No extension of v to all real or complex transcendental numbers is used.

A stationary law cannot have a finite-valued measurable F decreasing by a fixed positive amount at every step: almost every sample returns infinitely often to some bounded-F set containing it, by Poincare recurrence. This proves the unit case and uniform strict diameter bound. If E D_0 is finite, sum (3) along n steps. Birkhoff's theorem gives the time average of D_t on almost every trajectory, and recurrence gives a subsequence n with F_n bounded. Dividing by n along that subsequence yields the conditional time-average bound >=2/3. Integrating gives E D_0>=2/3. Integrability of F itself is not needed. If D_0 has infinite mean, the asserted necessary mean bound is automatic.

## 4. General minimum-dimension rank restriction

The stationary reduction also yields a useful dimension-independent structural constraint, independent of the determinant argument. Suppose s is the least feasible memory dimension for the full arbitrary-time problem. A57's spectral splitting implies the common conditional-state spectrum has only one eigenvalue; otherwise a positive spectral span gives an exact smaller memory. Thus all stationary conditional states are P_S/r with common rank r. At each minority sector of dimension d=s/3, the compressed forward/backward families are tight rank-r projector families and are mutually isoclinic:

    P_S P_T P_S=(r/d)P_S.

This is the same normalized compression proof used for s=9 by A57/A13, without assuming r=1. The repeated singular minority compression forces r<d (an isometry on a full sector cannot be singular). If 2r>d then S and T necessarily intersect, and a vector in their intersection would give eigenvalue one in that compression, contradicting r/d<1. Hence

    r <= floor(s/6).

For a normalized product T between minority sectors which maps forward rank-r supports isometrically and whose adjoint maps backward rank-r supports isometrically, tightness gives

    T^*T=(d/r) E P_(T^*Y),    TT^*=(d/r) E P_(TX).

In particular ||T||^2<=d/r. In the maximal dark-rank case d=2r, write X=2P_S-I and Y=2P_T-I. Their mutual isoclinicity at 1/2 is equivalent to XY+YX=0: in S⊕S^perp the diagonal blocks of P_T are I/2, by the projection equation and the off-diagonal block's invertibility. Thus H=T^*T-I belongs to the real span of backward involutions and anticommutes with every forward involution. Its spectrum is symmetric under sign, and lies in [-1,1]. It follows that the squared singular values of T are paired as lambda,2-lambda. For the unnormalized single minority compression E=sqrt(p)T they are paired as lambda,2/3-lambda. For example, in the s=12,r=2 case, any singular minority compression has squared singular values (0,2/3,a,2/3-a), including rank two as a=0. This narrows the dark-rank-two case but is not a contradiction.

## 5. Scope and future direction

The determinant obstruction is entirely independent of the A13 rank-two cone return analysis; no stationarity at all is required for the finite-alphabet theorem. It works for all finite dimensions in the stated pure-frame classes. It establishes a new arithmetic necessary condition for any hypothetical unrestricted complex solution: either some cross ratios are transcendental, or their algebraic 2-adic phase diameters cannot be too small (for every fixed extension v with finite expected diameter). The real all-dimension result is conditional on pure stationary frames; mixed flat ranks r>=2 are not eliminated by the phase determinant. In particular, do not claim all real memories impossible merely because their matrix entries are real.

A promising next frontier is to exploit (3) for algebraic or semialgebraic cross-phase families without assuming integrality, or to obtain a genuine obstruction for the rank-two dark-state geometry at s=12. The arbitrary finite-dimensional MO question remains open in this dossier.

[Lean arithmetic support](../sims/PhaseDeterminant139.lean) checks six declarations: the odd-power contradiction, its rank-exponent instantiation, and the sign/telescoping direction of the valuation inequality. Lean 4.36.0-rc2 with warningAsError; axioms only propext, Quot.sound, Classical.choice where applicable. These are arithmetic certificates, not a full formalization of Hermitian geometry, algebraic number theory, or stationarity.
