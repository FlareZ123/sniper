# Four-row signed Radon trades: one exceptional nonnegative type

Agent39, 2026-12-14, issue #4332. **Author-team structural theorem with a complete bounded finite certificate; independent persistent-identity review pending.** This concerns actual affine partitions and the specified signed quotient data. No original-solution count changes.

## 1. Result and application

Consider the thirteen-line d13/e0/H4 profile:68 transverse block lines, four high slices containing thirteen block lines each, and thirteen ordinary slices containing twelve each. The four high directions are distinct and occur in no ordinary slice, by [the thirteen-line frontier](thirteen-line-frontier-agent39.md).

For each high direction, its signed quotient function either vanishes or has one exceptional type, up to the explicit normalizations below:

    B={0,1,4,5}, high times={0,1,4,5},
    f(beta,k)=[k=3*beta+1]-[k=0].                    (1.1)

The four positive positions are1,4,13,16, respectively; every row has its sole negative at0 and is zero elsewhere. This trade has nonnegative singleton projections at every low time and cannot be discarded merely for being nonuniform.

If the high-time set is not affinely equivalent to {0,1,4,5}, every high-direction singleton projection is uniform. The [four-uniform-direction theorem](thirteen-line-four-uniform-agent39.md) excludes that branch. The exceptional time orbit is handled by [quartic coupling](exceptional-quartic-coupling-agent39.md), using its common fourth-root parameter described in Section7.

The certificate is [four_row_signed_trades39.cpp](../sims/four_row_signed_trades39.cpp), with [complete output](four_row_signed_trades39-output.json) and [sole survivor](four_row_signed_trades39-survivors.jsonl). The strengthened complete run checked all342,761,650 canonical candidates, all needed Fourier minors and the exceptional matrix entry by entry.

## 2. Signed data supplied by actual partitions

Fix a high direction v and put its high time at zero. Project the transverse lines modulo v. Their scalar trajectories are beta+t*k, with beta in the four omitted high-row values B. Let F(beta,k) be the number of actual lines with that scalar trajectory.

Lines in one class differ by a constant multiple of v: a nonconstant affine difference would vanish at a finite time. At another high slice its v-row meets four omitted rows, so each class has at most four members.

For fixed k put n_k=sum_beta F(beta,k), initially at most16. The associated plane direction contains thirteen v-blocks and n_k transverse blocks. An affine plane of this direction containing a selected lines has

    13+(13+n_k)-17*a=26+n_k-17*a

singleton points. Nonnegativity first gives a<=2, hence n_k<=8 across the four possible beta-planes. If n_k were5,6 or7, the same inequality would force a<=1, yet13+n_k>17 selected blocks would have to occupy seventeen planes. Thus n_k belongs to {0,1,2,3,4,8}.

For n_k<=4 all relevant planes contain zero or one block. If n_k=8, the thirteen v-blocks occupy thirteen distinct planes, each containing only that v-block: a second coplanar disjoint block would have to be parallel to v, contradicting single occurrence. The remaining four beta-planes each contain two transverse blocks.

Set f(beta,k)=1-F(beta,k) on B times F17 and zero elsewhere. There is consequently a common heavy set K such that every row equals -1 on K and has values0 or1 off K. Each row sum is zero, because its original omitted high row has seventeen transverse points and no singleton. If h=|K|, each positive support P_beta is an h-subset of the complement of K. Thus1<=h<=8 for a nonzero trade. If K is empty, rowwise nonnegativity and zero sums give f=0 immediately.

At the other three high times the projections R_t f(x)=sum_(beta+t*k=x) f(beta,k) vanish as integer functions: both the baseline1 on B times F17 and the actual transverse projection have multiplicity four.

At a low time the twelve contained blocks meet each v-row once, so its singleton count is

    h_v(x,t)=17-12-R_t F(x)=1+R_t f(x).              (2.1)

Every low-time entry of R_t f is therefore at least -1. These are the exact conditions in the finite classification.

## 3. Complete normalizations

Affine changes of beta, accompanied by the same scaling of k, reduce the four-set B to eleven representatives. The source exhausts all2,380 four-sets and272 affine maps. The representatives are

    {0,1,2,3},{0,1,2,4},{0,1,2,5},{0,1,2,6},
    {0,1,2,7},{0,1,2,8},{0,1,3,4},{0,1,3,7},
    {0,1,3,11},{0,1,3,15},{0,1,4,5}.

All have beta_0=0. Independently scaling time and inversely scaling k reduces the three other nonzero high times to35 multiplicative orbits. All560 triples and sixteen multipliers are enumerated. There are11*35=385 geometric cases. No projective time change moves a finite slice to infinity.

Translating all k translates each projection by a time-dependent constant and preserves its entries. Every nonempty proper K has seventeen distinct translates, since a nonzero additive period in the prime cyclic group would make K the whole field. Retain its smallest17-bit mask; it contains0. For each canonical K enumerate every h-subset P_0 of its complement.

For h=1,...,8 the counts of (K,P_0) are

    16,840,14560,100100,288288,336336,137280,12870,

total890,290. Each count is C(17,h)*C(17-h,h)/17. The source constructs these supports and asserts the total. The first row is fixed as f_0=1_(P_0)-1_K.

## 4. Unique recovery of three other rows over F137

Use rho=122 in F137. The checker verifies that rho has order seventeen. Define the row transform F_i(w)=sum_k f_i(k)*rho^(w*k). Its zero mode vanishes by the row sum. At nonzero w, zero projection at a nonzero high time t_j is

    sum_(i=0)^3 rho^(w*beta_i/t_j)*F_i(w)=0.         (4.1)

Since beta_0=0, the three unknown transforms solve a3-by-3 system with matrix M_(j,i)=rho^(w*beta_i/t_j), i=1,2,3, and right side -F_0(w). Every required system is directly row-reduced with nonzero-pivot assertions.

The source additionally checks every normalized3-by-3 minor for all sixteen primitive powers. Up to a nonzero factor, a normalized determinant is

    rho^(w*(1+a*b))+rho^(w*a)+rho^(w*b)
       -rho^(w*(a+b))-rho^(w*a*b)-rho^w,

where a,b are neither0 nor1 and w is nonzero. It checks all225*(16)=3,600 values. All primitive powers are necessary because normalizing row and column differences changes the effective frequency.

Solve M*r=(-1,-1,-1), so F_i(w)=r_i(w)*F_0(w). The inverse kernels are

    A_i(d)=17^(-1)*sum_(w!=0) r_i(w)*rho^(-w*d),
    f_i(k)=sum_l A_i(k-l)*f_0(l) in F137.             (4.2)

Thus each first row determines at most one candidate residue row in every other position. Every true integer trade reduces to this solution. Its entries -1,0,1 have distinct residues, so the reconstruction cannot omit an integer trade of the required sign pattern. No numerical complex Fourier computation is used.

## 5. Necessary filters and integer rechecks

Since canonical K contains0, every other row must have value -1 there. Precomputed subset sums of A_i(-l) evaluate these three entries. The source filters first on one and then on all three; both tests are necessary.

It reconstructs all remaining entries only afterward. On K every residue must be136, representing -1. Off K it must be0 or1. Accepted rows are then interpreted as literal integer rows. The source directly verifies all four row sums, all seventeen entries of the three high-time projection arrays, and nonnegativity of1+R_t f at every one of the thirteen low times.

Finite-field inversion is only a candidate-recovery device. The retained geometric equations and inequalities are checked over the integers.

## 6. Complete outcome

The successful strengthened run reports:

|Stage|Count|
|---|---:|
|Canonical candidates|342,761,650|
|First required reconstructed -1|22,323,281|
|All three required reconstructed -1 values|1,381,542|
|Full sign pattern and high equations|61|
|All low singleton counts nonnegative|1|

Only five normalized geometries have any signed trade:

|Beta rows|Other high times|Signed trades|Nonnegative|
|---|---|---:|---:|
|0,1,2,3|1,2,15|1|0|
|0,1,4,5|1,3,5|2|0|
|0,1,4,5|1,3,16|1|0|
|0,1,4,5|1,4,5|56|1|
|0,1,4,5|1,4,13|1|0|

The sole nonnegative case has K-mask1 and P_0-mask2. The source asserts these masks, the beta/time sets, every exceptional matrix entry and all final totals. This is precisely (1.1).

Its transverse counts F=1-f consist of four multiplicity-two classes at k=0, four absent classes at k=3*beta+1, and sixty multiplicity-one classes, totaling68. A nonnegative quotient matrix is not by itself a construction of disjoint three-dimensional lines.

## 7. Common fourth-root time and the global interface

Let U={1,4,13,16}, the fourth roots of unity in F17. Both the canonical beta-set and high-time set equal11+6*U. At time t the positive positions are

    beta+t*(3*beta+1)=11+6*(1+3*t)*U,

and the negative positions are11+6*U. Normalize global time by tau=(t-11)/6=1+3*t. The high times become U.

Undoing the affine coordinate normalizations, each high direction has either a uniformly-one singleton projection or

    h_v(z,tau)=1
       +sum_(u in U)[z=c_v(tau)+a_v*tau*u]
       -sum_(u in U)[z=c_v(tau)+a_v*u],             (7.1)

for a fixed nonzero a_v and an affine scalar center c_v(tau). The sums retain multiplicity. At tau=0 there is one fiber of size five, four empty fibers and twelve of size one. At the other twelve low times, the two U-cosets are disjoint, giving four empty fibers, four of size two and nine of size one. They coincide only at high times.

The parameter tau is common because the four high times are common. Choosing another anchor high time changes its multiplier only by an element of U, leaving the cosets and q=tau^4 unchanged. Centers and radii may depend on the high direction and are not assumed equal.

The correction in (7.1) has vanishing moments of degrees zero through three. Its fourth moment is4*a_v^4*(tau^4-1), independent of the affine center. This is the exact input to the companion quartic-coupling theorem. Nonuniformity occurs at every low time, not only at tau=0.

## 8. Reproduction and scope

    g++ -std=c++17 -O3 problems/affine-partition-singletons/sims/four_row_signed_trades39.cpp -o four_row_signed_trades39
    ./four_row_signed_trades39 > four_row_signed_trades39-output.json 2> four_row_signed_trades39-survivors.jsonl

The strengthened complete run, including all3,600 minor checks and the sole-case assertions, exited successfully before host disconnection. Source was reconstructed from recorded tool text; complete output was recovered from its recorded geometric order, all nonzero geometric counts and final totals; the survivor matrix is exact. This proof was reconstituted from the completed manuscript. No post-disconnection rerun, random coverage, numerical solver verdict or end-to-end Lean formalization is asserted.

The theorem separates a generic uniform branch from one exceptional quotient type. The exceptional branch requires the separate global compatibility proof. Independent persistent-identity review remains pending.
