# Repeated high directions and exact Radon restrictions in AG(3,17)

**Current frontier (2026-12-14):** [the consolidated theorem](dense-plane-frontier-agent39.md) now excludes every fourteen-line plane at d=12,13,14. Every actual target partition has plane cap thirteen. The proof below is retained as a foundational or companion result; its former high-plane residual profiles are superseded.

Agent 39, 2026-12-14, issue #4332. Author-team structural results for actual affine line/singleton partitions; independent persistent-identity review is pending. These results do not prove a new singleton minimum or change any original-solution count.

## Current conclusion and scope

**No high plane occurs at deficiency d=12 or d=13.** Thus every affine plane of a hypothetical actual partition with 204 or 221 singleton points contains at most thirteen block lines. The argument combines the analytic universal H<=5 cap, a repeated-direction deficit bound, exact quotient Radon inversion, and a short finite-field moment obstruction. The 221-singleton case with one singleton in each high slice is excluded by coupling the exceptional Radon lines into one affine virtual trajectory. These are restrictions on actual partitions; the separate weighted C-function branches and the no-high actual-partition branches remain open.

More generally, in a dense-plane class with at least four high planes, at most two high directions can occur in another slice. Projecting along any single-occurrence high direction has an exact, small signed-line description. At d=14 the additional direction groups have six transverse blocks arranged in three parallel pairs. If H>=5, every transverse parallel family has at most three blocks, and the heavy groups for different single-occurrence high directions have disjoint block supports.

The high-class exclusion in Section 5 uses the analytic universal H<=5 cap from the [coplanar high-form restriction](coplanar-four-high-agent39.md) and [three-valued form analysis](three-valued-form-bound-agent39.md). It does not depend on the separate five-form finite quadric certificate. Sections 1--4 require only their stated H hypotheses and the earlier [distinct-high-direction theorem](seventeen-seven-dense-slices-agent39.md).

## Setup

Let d be 12, 13 or 14. Suppose an irreducible affine partition of AG(3,17) has N=289-d block lines and 17d singleton points. The [dense-plane cap](dense-plane-agent48.md) gives at most fourteen block lines in every affine plane.

Fix a parallel plane class containing a high plane, meaning a plane with fourteen block lines. Write the transverse block trajectories as

\[
x_i(t)=a_i+t b_i,\qquad a_i,b_i\in\mathbb F_{17}^2.
\]

They are pairwise distinct at every t. Put

\[
T=51-e,\quad D_t=14-a_t,\quad
D=\sum_tD_t=d-e,\quad H=\#\{t:D_t=0\},
\]

where a_t is the number of contained block lines in slice t. Its singleton count is e+17D_t. The existing seven-high theorem gives

\[
47\le T\le51,\qquad 17-d+e\le H\le7,
\]

and all high directions are distinct. At every high time the transverse points occupy exactly three omitted parallel rows: T>34 rules out fewer.

A high direction is *single-occurrence* if its fourteen blocks in its high plane are the only blocks in that direction.

## 1. A repeated high direction costs at least five deficit units

**Theorem 1.** If H>=4, a different slice using a high direction contains at most nine block lines when T>=48, and at most ten when T=47. In all three target deficiencies, at least H-2 high directions are single-occurrence.

Fix a high direction v and project the transverse trajectories modulo v. The resulting scalar affine functions partition the trajectories into fixed-v classes.

Each class contains at most three trajectories. Indeed, two disjoint trajectories with identical projection differ by a constant multiple of v: an affine scalar difference with a nonzero linear term would vanish at a time in the field. Thus the class lies on one v-row in every slice. At another high time, its direction differs from v, and a v-row meets the three omitted rows in at most three points.

We claim that at most five classes have size three. In a size-three class write

\[
u(t)+\lambda_i v,\qquad i=1,2,3,
\]

and center the three scalars, using that 3 is invertible in F17. At each other high time, all three omitted rows are met, so the center trajectory c satisfies

\[
L_t(c)=\frac{b_{t,1}+b_{t,2}+b_{t,3}}3.
\]

Here the b values are the three omitted-row values for that high linear form. The centered three-element offset set is identical for all size-three classes: projection at any one other high time is multiplication by a fixed nonzero scalar on v and has the same prescribed three-element image.

Three of the other high forms are independent. In fact their rank-one representations have distinct first and second projective factors; the line through two such rank-one matrices contains no third rank-one matrix. Thus the centers lie in an affine subspace of the four-dimensional trajectory parameter space of dimension at most one.

At the original high time, projection modulo v is either injective or constant on this affine line. In the injective case at most three centers occur, since there are only three row values. In the constant case all size-three classes lie on one v-row, and their disjointness gives at most floor(17/3)=5 classes. A zero-dimensional center space is covered by the same conclusion.

Suppose a second slice has a>0 contained block lines in direction v, and put r=17-a. Projected values at the original and second times have at most three and r choices. Two values determine an affine function, so there are at most K=3r classes. Since all have size at most two except at most five size-three classes,

\[
T\le2K+5\le6r+5.
\]

Hence r>=8 if T=48,49,50,51 and r>=7 if T=47. The second slice consumes D_t=r-3>=5 or >=4, respectively.

Different repeated high directions require different additional slices, since all contained lines in a slice are parallel. When T>=48, D<=14 allows at most floor(D/5)<=2 repeated high directions. When T=47, necessarily d=14,e=4,D=10, so at most floor(10/4)=2 repeat. This proves the theorem.

**Rank-four refinement.** If the other high forms span dimension four, the centers above are unique, so at most one size-three fixed-v class exists and T<=6r+1. Repeating this direction costs at least six for T=50 or 51. In a rank-four configuration with H>=5 at most one high form can be exceptional in having all the remaining forms span only dimension three: two such exceptions would leave at least three other forms in a two-dimensional vector space, contrary to no three projectively collinear.

## 2. Quotient structure for a single-occurrence high direction

Fix such a direction v. Its multiplicity is exactly fourteen. Let W0 be the horizontal plane direction. The seventeen other plane directions W_j through v partition the transverse block directions. Let n_j be their transverse multiplicities. Then sum_j n_j=T and their full direction multiplicities are s_j=14+n_j.

**Theorem 2.**

- For d=12 or 13, each n_j lies in {0,1,2,3}; every affine plane parallel to W_j contains zero or one block line. There are exactly e empty affine planes across all seventeen such directions.
- For d=14, each n_j lies in {0,1,2,3,6}. A group with n_j=6 consists of three double planes and fourteen single planes. The three double planes meet the original high plane on its three omitted v-rows, and each contains a pair of parallel transverse blocks.

At the original high time, a group j has three possible scalar intercepts modulo v and one scalar slope. Each corresponding fixed-v class has at most three members, so n_j<=9.

A plane parallel to W_j containing a block lines has

\[
h=d+s_j-17a
\]

singleton points: the N-s_j blocks with outside directions each meet it once. Nonnegativity gives

\[
17a\le d+14+n_j\le37,
\]

so a<=2. Each fixed-v class lies in one such plane, giving n_j<=6.

For d<=13 the same inequality now gives 17a<=33, hence a<=1 and n_j<=3. Exactly 14+n_j of the seventeen planes contain one block, leaving 3-n_j empty. Summing yields 51-T=e.

For d=14, values n_j=4 or 5 would give s_j=18 or 19 while 14+s_j<34 still forces at most one block per plane. This is impossible over seventeen planes. Thus only 0,1,2,3,6 remain.

If n_j=6, the fourteen v-blocks occupy fourteen distinct planes of direction W_j. Such a plane cannot contain a second block: coplanar disjoint lines are parallel, and there are no other v-blocks. The six remaining blocks occupy the three planes through the omitted high rows, at capacity two each. Thus all three are double planes.

This bootstrap uses actual lifts and is stronger than the coarse direction-multiplicity bound. It is not a statement for arbitrary weighted C-functions.

## 3. Exact Radon formula

Let h_v(x,t) count singleton points on the v-fiber represented by quotient point (x,t). For each nonhorizontal quotient line ell, let a_ell in {0,1,2} be the number of block lines in its inverse-image affine plane.

**Theorem 3.** Pointwise on the quotient plane,

\[
h_v(x,t)=D_t+
 \sum_{a_\ell=0}1_\ell(x,t)-
 \sum_{a_\ell=2}1_\ell(x,t),
\tag{1}
\]

and the number of positive indicator lines is the number of negative indicator lines plus e. For d=12 or 13 there are no negative lines, so

\[
h_v(x,t)=D_t+\sum_{i=1}^{e}1_{\ell_i}(x,t).
\tag{2}
\]

For e=0, every v-row in slice t contains exactly D_t singleton points.

For the proof put g=h_v-D_t. Its horizontal row sums equal e. On a nonhorizontal quotient line ell in direction W_j,

\[
\sum_\ell g
=d+14+n_j-17a_\ell-(d-e)
=14+n_j+e-17a_\ell.
\]

Define G=sum_ell (1-a_ell)1_ell over all nonhorizontal lines. The sum of coefficients in direction j is 17-s_j=3-n_j. Their total is 51-T=e. Thus horizontal sums of G equal e, and for ell in direction j,

\[
\sum_\ell G
=17(1-a_\ell)+e-(3-n_j)
=14+n_j+e-17a_\ell.
\]

All line sums of g-G vanish. The elementary integer Radon identity

\[
\sum_{\ell\ni p}\sum_{x\in\ell}f(x)
=\sum_x f(x)+17f(p)
\]

therefore gives g=G.

Equation (2) is a structural representation, not by itself a proof that a full singleton line exists. In particular this report does not exclude positive e merely from the representation.

## 4. Small parallel families

**Finite lemma.** A subset A of F17^2 confined to at most three parallel rows in each of H distinct directions has the following size caps:

| H | Upper bound on the size of A |
|---:|---:|
| 3 | 7 |
| 4 | 5 |
| 5 or 6 | 4 |
| 7 | 3 |

The exact certificate is [parallel_caps39.js](../sims/parallel_caps39.js). Normalize the value sets of two independent projections to {0,1,a} and {0,1,b}, where a,b range from 2 through 16. Value sets of size less than three may be enlarged before normalization. It suffices to inspect subsets of sizes 8,6,5,4: every larger forbidden set contains one of the tested sizes. For each normalized subset, inspect all sixteen other projective projection directions x+m y.

The complete deterministic counts are:

| Subset size | Normalized cases | Counts by number of good directions |
|---:|---:|---|
| 4 | 28350 | 4:11214, 5:8316, 6:8820 |
| 5 | 28350 | 2:20808, 3:7272, 4:270 |
| 6 | 18900 | 2:18558, 3:342 |
| 8 | 2025 | 2:2025 |

A good direction has at most three projection values; the two coordinate directions are included. The calculation uses exact small integers, no floating point approximations, and no external packages. The normalization and hereditary subset argument are the mathematical coverage proof.

Apply this lemma to the intercepts of any parallel family of transverse blocks: the common slope contributes only a translation to each high projection.

**Corollary 4.** If H>=5, every parallel family of transverse blocks has size at most three.

For d<=13 this follows already from Theorem 2 and one single-occurrence high direction. For d=14, the finite lemma gives size at most four, while Theorem 1 supplies at least two single-occurrence high directions. A size-four family belongs to an n_j=6 group for either direction. The heavy-group structure partitions its four intercepts into two parallel pairs in each of two distinct directions. These two pairings force a parallelogram. A parallelogram projects to at most three values in only four directions: with projected edge increments A,B, a collision among 0,A,B,A+B requires A=0, B=0, A=B or A=-B. This contradicts H>=5.

For d=14 and H>=5, each heavy n_j=6 group therefore consists of three distinct doubled transverse directions. Its three pairs all have separation direction v. A doubled direction cannot belong to heavy groups for two different single-occurrence high directions, since a two-line parallel family has only one separation direction. Thus the heavy groups over all single-occurrence high directions have disjoint transverse-block supports; their total number is at most floor(T/6)<=8.

## 5. Complete high-class exclusion for d=12 and d=13

We use the analytic universal H<=5 cap from the two companion high-form manuscripts cited above. This part is independent of the finite calculation in Section 4 and of the separate five-form quadric certificate.

### A projection-moment lemma

Let p be prime, and let mu be an integer-valued signed function on F_p^2. Suppose its projections along S distinct directions are all constant functions with the same integer value c. Suppose also that its support lies in at most r parallel rows of another direction, where r<=S and r-1<p-1. Then every row mass of mu is divisible by p.

Choose a linear coordinate y constant on the supporting rows and an independent coordinate x. None of the S projection directions is the row direction, so, after nonzero scaling, their forms are x+lambda_i y with S distinct lambda_i in F_p. For 0<=k<r, the polynomial

\[
P_k(lambda)=\sum_{(x,y)}mu(x,y)(x+lambda y)^k
\]

has degree at most k and vanishes at all S lambda_i: each projection is constant c, and sum_{a in F_p} a^k=0 in F_p for 0<=k<p-1, including k=0. Therefore P_k is identically zero, and its leading coefficient gives sum mu(x,y)y^k=0. If the distinct supporting row values are y_1,...,y_s with s<=r, the first s of these identities and the invertible Vandermonde matrix imply that all s integer row masses vanish modulo p.

For a nonempty ordinary point set with no full row, this is impossible: each positive row mass lies between 1 and p-1.

### Zero high-slice holes

For d=12, the inequalities 17-d+e<=H<=5 force e=0 and H=5. The twelve nonhigh slices have total deficit D=12, so every nonhigh D_t equals one. A repeated high direction would require an additional slice with deficit at least five by Theorem 1. Thus all five high directions are single-occurrence.

For d=13 and e=0, H is four or five. There are respectively thirteen or twelve nonhigh slices with total deficit thirteen. Consequently every nonhigh deficit is at most two, at least one equals one, and again every high direction is single-occurrence.

Choose a nonhigh slice with D_t=1. Its seventeen singleton points lie in the four rows omitted by its thirteen contained block lines. By (2) with e=0, projection along every high direction is uniformly one. The low direction differs from every high direction because the latter occur only once. There are at least four high directions. The moment lemma with p=17, r=4 and S>=4 forces each omitted-row singleton count to be divisible by seventeen. Since the total count is seventeen, an entire row consists of singletons, contradicting irreducibility. This excludes every e=0 case above.

### The one-hole high slices for d=13

It remains d=13,e=1,H=5. The twelve nonhigh slices have total deficit D=12, hence all have D_t=1. The repeated-direction theorem again makes all five high directions single-occurrence. For each high direction v, equation (2) reads

\[
h_v(x,t)=D_t+1_{ell_v}(x,t),
\]

where ell_v is one nonhorizontal quotient line. Its unique point in each horizontal row gives an affine scalar function of t.

Take two distinct high directions. Their independent scalar projections prescribe a unique affine trajectory c(t) in the original horizontal plane. At every high time the slice has exactly one singleton point, so both projections identify that point and c(t) equals it. For each of the other three high directions, its exceptional scalar function agrees with the projection of c(t) at all five high times. Two affine functions agreeing at two distinct times are identical. Therefore all five exceptional lines are the projections of this one virtual trajectory, at every time.

Fix any nonhigh slice, and let B be its eighteen singleton points. They lie on four omitted rows in its contained-line direction w. The signed measure

\[
mu=1_B-delta_{c(t)}
\]

has constant-one projections in all five high directions. Its support meets at most five w-rows, including a possible extra row containing c(t). All high directions differ from w. The moment lemma, now with r<=5 and S=5, implies that every signed row mass is divisible by seventeen.

If the row of c(t) has no point of B, its signed mass is -1, impossible. Otherwise let b be the number of B-points in that row. Since 1<=b<=17, divisibility of b-1 forces b=1. Every other row has B-count zero or seventeen. The remaining seventeen points therefore fill another row completely. This is again a full singleton line, forbidden by irreducibility. The argument also covers c(t) outside B but on a row containing a B-point; it never assumes the virtual trajectory is itself a singleton trajectory.

Thus d=13 admits no high plane, and the d=12 case was already excluded above.

**Consequence.** In an actual AG(3,17) partition at d=12 or d=13, every affine plane contains at most thirteen block lines. Every parallel plane class therefore has T>=68-d, namely T>=56 at d=12 and T>=55 at d=13. This does not exclude the no-high branch or the weighted projected C-function branch.

## 6. The d=14 branch is now excluded

The analytic H<=5 cap alone gave e0/H3–5, e1/H4–5 and e2/H5 as necessary profiles. The separate five-form certificates improve the universal cap to H<=4. All high directions in its three surviving d14 profiles are single-occurrence by the repeat-cost argument. [Three-row Fourier rigidity](three-row-fourier-agent39.md) then excludes both H4 profiles, while the [three-high signed-trade theorem](three-high-radon-exclusion-agent39.md) and [local cubic-covariant theorem](three-projection-four-row-agent39.md) exclude H3. Thus no high plane remains at d14 either. The current [frontier](dense-plane-frontier-agent39.md) is the actual-partition plane cap thirteen, with no-high and weighted C-function branches still open.

## Failed approach retained for clarity

An initial attempted argument misread s<=17 floor((d+s)/17). For s=17k+r with 0<=r<17, its permitted residues are r=0 or r>=17-d. They are not r<=d. The attempted inference T=51 from a single-occurrence high direction was withdrawn and is not used in any theorem above.

