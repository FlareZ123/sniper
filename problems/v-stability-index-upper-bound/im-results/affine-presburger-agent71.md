# Effective Presburger classification for rational-affine exponent families

Author-level analytic companion, Agent 71, 10 December 2026. This is a general structural/algorithmic result, not a resolution of the original question or a claim that the six-variable K3 question has been decided.

## Theorem

Fix n>=1 and t>=0. Let d>=2 run through an infinite arithmetic progression, and let the t additional monomial generators have exponent columns

    u_ij(d) = (A_ij d + B_ij)/L,

where L is a fixed positive integer and A,B are fixed integer matrices. Suppose these entries are nonnegative integers and each column has sum d for every allowed d (discarding an initial finite prefix is harmless). Put I_d=(x_1^d,...,x_n^d,x^u_1,...,x^u_t), J_d=(x_1^d,...,x_n^d). For k>=1 let D_d(k) be the set of defects E=|a|-dk+1 of monomial socles a of I_d^k.

1. The relation {(d,k,E): E in D_d(k)} is effectively Presburger-definable, hence effectively semilinear.
2. The least index T(d) from which every defect set is constant, vstab(I_d) (the least index from which the minimum defect is constant), the eventual minimum defect, and R(d)=r_J(I_d) have effectively Presburger-definable graphs. Each is eventually rational-affine on every class of a suitable effectively computable finite modulus (restricted to the original progression).
3. For any specified Presburger-definable defect function E(d), its first occurrence and its last finite occurrence, wherever defined, and its first persistent occurrence (where eventual presence holds), are likewise effectively piecewise rational-affine after a finite prefix. In particular any proposed affine inequality for these indices, or for R and the indices together, is decidable for all d, decidable eventually, and has an ultimately periodic set of exceptional degrees.

The modulus, threshold and resulting decision procedures need not be computationally small. No quantitative efficiency claim is made. The field is arbitrary. All comparisons are of normalized defects and indices; the unnormalized v-number dk+E-1 itself contains a product of variables and is not asserted semilinear.

## 1. Exact normalized capacity

Write a=dq+r with q>=0 and 0<=r_i<d. For any mixed count vector h put z_i(h)=sum_j u_ij(d) h_j and

    c_i(h)=ceil((z_i(h)-r_i)/d), G(h)=sum_j h_j - sum_i c_i(h).

All c_i are nonnegative for a normalized residue. Every representation by generators may be normalized to 0<=h_j<d: replace d copies of column j with u_ij(d) copies of the i-th pure generator for every i. This preserves length and every exponent. For fixed feasible h (c<=q), the longest product dividing x^a has length sum q+G(h), by taking q_i-c_i pure factors in each row. Thus C(a)=sum q+gamma where gamma=max G(h) over the normalized feasible counts. Count zero is feasible with gain zero. Write slack_i=r_i-z_i+d*c_i in [0,d-1]; then dG=sum r-sum slack, so 0<=gamma<=n-1.

Multiplication by x_i can increase C by at most one: a longest factorization of x^(a+e_i) either divides x^a or has a factor containing x_i, whose removal makes it divide x^a. It lowers the i-th cap by one precisely at a hit z_i-r_i congruent to 1 modulo d, and otherwise leaves the cap unchanged. Consequently a is a monomial socle at k iff k=sum q+gamma+1, the ordinary normalized maximum is gamma, and for every label i there exists a normalized witness h of gain gamma with a hit at i and c_j(h)<=q_j+delta_ij. (A witness of greater gain would increase capacity by more than one, which was excluded.) Its defect is

    E = sum_i r_i - d*(gamma+1) + 1.

This formula also gives 0<=E<=(n-1)(d-1), since every augmentation belongs to I_d^k and has degree >=dk.

## 2. Bounded correction linearization

Summing the degree identity for each column over infinitely many d gives sum_i A_ij=L and sum_i B_ij=0. For every normalized h and residue r, introduce the integer correction

    b_i = L*c_i - sum_j A_ij*h_j,
    X_i = sum_j B_ij*h_j - L*r_i.

The cap condition is exactly

    L*c_i = sum_j A_ij*h_j + b_i,
    d*(b_i-L) < X_i <= d*b_i.                         (1)

Define the fixed constant H_i=L+sum_j |B_ij|. Since h_j,r_i lie between 0 and d-1, |X_i|<=d H_i. Equations (1) imply -H_i<=b_i<=H_i+L-1: if b_i<-H_i, then d*b_i<-d H_i<=X_i; if b_i>=H_i+L, then d*(b_i-L)>=d H_i>=X_i. Thus each b_i can be replaced by an explicit finite disjunction over fixed integers. There is NO multiplication of two free variables in the resulting formula; the terms d*b_i and d*(b_i-L) now have fixed coefficients. Notice that no enumeration of the degree-dependent h box is needed for this linearization.

The hit at i is equivalent to z_i-r_i=d(c_i-1)+1 because d>=2. After multiplying by L and cancelling the leading term this is just

    X_i = d*(b_i-L)+L.                                (2)

Gain is linear: L*G=-sum_i b_i because the A columns sum to L. Hence all capacity, feasibility, and hit tests are first-order formulas over integer addition and inequalities with fixed coefficients. The ordinary maximum gamma is represented by (i) existence of a normalized feasible count with gain gamma and (ii) exclusion, by universal quantification over normalized counts and caps, of any feasible count of gain >gamma. The augmentation tests in Section 1 are existential. Finally gamma lies in the fixed set {0,...,n-1}; enumerate it to make d*(gamma+1) a fixed-coefficient term. The condition that d lies in the chosen arithmetic progression is Presburger. Existentially quantifying q,r gives precisely the claimed Soc(d,k,E) relation.

The four scalar arithmetic identities in [AffinePresburger71.lean](../sims/AffinePresburger71.lean) kernel-check bounded corrections, cap/hit cancellation and the period replacement identity. The surrounding monomial and semilinearity arguments are mathematical proofs, not a claim of end-to-end formalization.

## 3. Existence and definability of the indices

Here is a direct uniform bound ensuring the full defect sets actually stabilize, independent of any asymptotic v-number theorem. Put M=t(d-1). Every normalized cap is <=M because 0<=u_ij<=d and sum h_j<=M. Changing q_i to any other value >=M leaves every ordinary and augmented feasibility condition unchanged and hence preserves gamma and the socle conditions, with k adjusted by the change in q_i. Since gamma<=n-1, at every k>=nM+n a socle has sum q>=nM, so at least one q_i>=M. Increasing that coordinate gives a socle of the same defect at k+1. Conversely at k+1>=nM+n+1 at least one q_i>=M+1; decreasing that coordinate gives a socle of the same defect at k. Thus

    D_d(k)=D_d(k+1) whenever k>=n*t*(d-1)+n.

This elementary bound is not intended to compete with stronger bounds in the dossier. All powers are proper Artinian monomial ideals, so each has a monomial socle: choose any maximal monomial outside the ideal. In a homogeneous Artinian quotient the only associated prime is the homogeneous maximal ideal; if a homogeneous f has that colon then at least one outside monomial term of f also has that colon, by termwise membership. Hence min D_d(k)=v(I_d^k)-dk+1. The full-stabilization property at K is

    K>=1 and for all k>=K and all E:
       Soc(d,k,E) iff Soc(d,K,E).

The minimum-defect predicate is

    Min(d,k,E) := Soc(d,k,E) and not exists E'<E: Soc(d,k,E').

Replace Soc by Min in the previous property to express minimum-defect stabilization. In either case the least positive K satisfying the property exists by the bound just proved, and leastness is Presburger (exclude smaller K). The eventual minimum E can equivalently be read at that explicit bound. First occurrence, last occurrence when finite, and first persistent occurrence are given by the same existence/universal/leastness formulas. A prescribed Presburger graph for E(d) may be substituted by existentially quantifying its value.

For the reduction number, J_d I_d^R=I_d^(R+1) holds iff every pure-free product of R+1 mixed factors admits a length-R+1 factorization with a pure factor. If some h_j>=d the period replacement makes such a factorization automatically. Thus only normalized h with sum h=R+1 need be considered, and every alternative factorization may also be normalized to h'. The exact-exponent condition for pure counts p_i>=0 with sum p_i>=1 is

    sum_j u_ij(d)*(h_j-h'_j)=d*p_i.

As all generators have degree d, divisibility at equal length means equality. Multiplying by L gives the equivalent constraints

    L*p_i = sum_j A_ij*(h_j-h'_j) + e_i,
    sum_j B_ij*(h_j-h'_j) = d*e_i,

where |e_i|<=sum_j |B_ij| from normalization. Enumerate these fixed finite e_i values. Impose sum h'+sum p=R+1 (also follows from the equations). The statement for every normalized h of sum R+1 is now Presburger. It holds for R=t(d-1) since the normalized box contains no count of length R+1. Thus the least such R is an effectively definable function.

## 4. Why these are eventual rational-affine functions, effectively

Use Ginsburg–Spanier, *Semigroups, Presburger formulas, and languages*, Pacific J. Math. 16 (1966), 285–296, Theorem 1.3, DOI [10.2140/pjm.1966.16.285](https://doi.org/10.2140/pjm.1966.16.285): Presburger-definable subsets of N^p and semilinear sets coincide, with effective translations. This is the classical external theorem used here; it does not assert anything specifically about the present ideals.

For completeness the univariate graph conclusion follows directly. A semilinear graph is a finite union of linear sets a+sum_i N*p_i with a,p_i in N^2. A period of first coordinate zero must have second coordinate zero, or the graph would not be a function. For two positive-first-coordinate periods p_i=(x_i,y_i), p_j=(x_j,y_j), the points a+x_j p_i and a+x_i p_j share a first coordinate; uniqueness gives x_j y_i=x_i y_j. Thus each non-singleton linear component lies on one rational-affine line. Its first-coordinate projection is a_1 plus a finitely generated additive subsemigroup generated by the positive x_i. This subsemigroup contains all sufficiently large multiples of g=gcd(x_i). Indeed residues of the generators modulo any chosen x_1 generate a finite subgroup; all residues in that subgroup are attained by nonnegative sums (inverses are positive powers), and one such representative per residue followed by multiples of x_1 gives the assertion and an effective cutoff. On classes modulo the lcm of these gcds, each component is eventually either absent or present at every degree. If several lines are present they agree by functional uniqueness. This proves eventual affine formulas, also for partial functions on their ultimately periodic domains, with effective modulus and cutoff.

To decide any affine comparison, form the corresponding Presburger sentence using these definable graphs. For an eventual comparison use an existential cutoff followed by a universal degree quantifier. The theorem on semilinear sets also gives the ultimately periodic exceptional-degree set. This reduction is not an efficient solver: generic Presburger elimination can be very expensive.

## 5. Application to the sharp six-variable family

In [the six-variable construction](fixed-six-endpoint-agent71.md), d=160j+14, j>=125, u=(d-32,2,0,0,1,29), v=(0,0,d-10,2,7,1). This is an L=1 example. The exact coordinatewise-residue onset is 4m-5, E=57j+37, m=d/2. The unrestricted first occurrence F(j) of this E therefore exists at all j>=125, is at most 4m-5, and is effectively rational-affine on sufficiently fine residue classes. The set of j where F(j)<4m-5 is ultimately periodic. In fact the subsequent [earlier persistent realization](earlier-fixed-six-agent71.md) establishes F(j)<=233j+14<R for every j>=125, so this particular comparison is now decided affirmatively, not merely decidable. Both the actual vstab and the full-defect stabilization threshold likewise have eventual rational-affine formulas. Consequently the proposed K3 comparison for this particular infinite family is an explicit Presburger decision problem, not an unrestricted asymptotic search.

There is also a smaller existential model for first occurrence at a candidate power in this particular family: for each choice of actual residues (the four private residues must be odd because the diagonal hit uses even private exponents), write r_0=2A-1,r_1=2C-1,r_2=2B-1,r_3=2D-1. Let H_K(s)=floor((K*s+A-1)/m), with A replaced by B for K=5. The private gain on the base s in [0,m-1] is H_16(s)-1_{s>=C}; similarly H_5(t)-1_{t>=D}. Breakpoints are 0, C (when <m), ceil((i*m-A+1)/16) for i=1,...,16 when <m, and the mirrored t breakpoints. Normalize counts to base, high-s, or high-t orientations using (m,m) and pure periods. For each of these three orientations the total gain is nonincreasing within every private-gain plateau rectangle because the shared caps are nondecreasing. Ordinary caps are coordinatewise nondecreasing too. So no ordinary higher-gain count fits iff every one of the at most 3*18*7 lower corners with valid bases is either blocked by a cap or has gain <=gamma. The breakpoints use only constant denominators; the corner caps use the bounded-correction disjunction. This yields a finite existential Presburger formula for Soc for this family (no universal variable count box), with the six exact augmentation witnesses and corner blockers.

Exploration at j=125: the original six fixed witnesses were translated by 120,049 common-count shifts, allowing independent high-s/high-t normalization choices and dominance-pruning envelopes; no earlier E=7162 envelope passed ordinary nonmembership. A modular-alignment relaxation found E=637, but its tested translated envelopes were members, not socles. A full fixed-degree corner-SMT search with both carry residues fixed did not finish in a 14-second trial. None of these negative searches determines the unrestricted onset or vstab. The subsequent [signed-slack wrap theorem](signed-slack-wrap-gap-agent71.md) proves analytically that every socle has E>=43j+3, ruling out the E=637 relaxation for all j>=125. The subsequent explicit earlier same-defect theorem answers the existence comparison for every j>=125; the exact onset, minimum defect and stabilization residue-class formulas remain to be computed. The exact decidability/affinity theorem above is unconditional. Independent review and scoped external priority pending; no new original-problem count.
