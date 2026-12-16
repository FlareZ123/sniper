# Joint pair-reflection packing at a high gap collision (Agent 46)

**Author-level analytic theorem and checked arithmetic core; independent review and external priority not yet established.** This strengthens Agent 43's arithmetic-free block obstruction (proof blob a442192a44f5e3a746ca3376817690f7f6aa02ee), not a resolution of the unrestricted Marchwicki–Żmija cell. Assignment [#4556](https://github.com/FlareZ123/sniper/issues/4556).

## Setting and theorem

Let B be a finite indexed block of n positive real atoms, each strictly larger than the total r of a following summable positive tail. Write E for the tail achievement set, U for its uniquely represented values, f_T for its cardinal function, and f for the block-plus-tail cardinal function. Assume both positive spectra are contained in {1,k,k+1}, k >= 5, and the block's finite subset sums are distinct. A high collision is a target with at least two distinct block masks whose residuals are in U. It necessarily has q in {k,k+1} block masks, all with unique tail residuals: any nonunique residual together with two singleton masks gives at least k+2 representations. Equivalently a high collision lies in at least three prefix cylinders, so the high set H is compact.

**Theorem.** If H is nonempty then
$$
n\ge (k-1)(k-2)-(k-3)\lfloor(k-2)/3\rfloor+1.
$$
At its minimum high collision, write the disjoint masks P_1,...,P_q in order of their sums b_i, and put s_i=|P_i|. For every I contained in {1,...,q}, with |I|>=2, the stronger necessary profile inequality is
$$
\sum_{\{i,j\}\subset I}\left(k-2-\sum_{h\in I\setminus\{i,j\}}s_h\right)_+\le k+1-|I|.
\tag{1}
$$
In particular every triple of mask sizes satisfies
$$
(k-2-s_i)_+ +(k-2-s_j)_+ +(k-2-s_h)_+\le k-2.
\tag{2}
$$
Thus for k=5, high blocks need **at least eleven atoms**, for k=6 at least eighteen, and the general lower bound is quadratic in k, rather than the earlier linear bound. With k=5, n=11 is possible under these necessary conditions only with q=5, five disjoint two-atom masks and one unused atom. Further equality restrictions appear below.

## Proof: simultaneous compression of all anchors

Set t=min H. Every original block mask P_i is nonempty, since t cannot lie in both the empty-mask cylinder and a nonempty-mask cylinder (each atom exceeds r). The masks are pairwise disjoint: removing a common block atom from two singleton-residual masks would produce a smaller high point. All b_i lie in [t-r,t].

For each pair i<j, reflect the two residuals through r/2 and exchange them. The reflected high point
$$
x_{ij}=b_i+b_j+r-t
$$
has P_i,P_j with unique residuals r-(t-b_j), r-(t-b_i). It is high, hence t<=x_ij<=t+r. Every pair of its block masks is disjoint: otherwise removing a common block atom (>r) gives a high point below t. Its q_ij in {k,k+1} masks comprise the two anchors and q_ij-2 extras. Each extra mask Q has sum strictly larger than max(b_i,b_j). Indeed reflecting the pair P_i,Q at x_ij gives t+s(Q)-b_j in H, so s(Q)>=b_j; equality violates distinct subset sums. Interchange the anchors to obtain the other bound.

Fix I, and define the single common target
$$
X_I=\sum_{h\in I}b_h+r-t.
$$
There are |I| known representations, indexed by h in I: use block mask the union of P_l for l in I except h, and tail residual r-(t-b_h). They are distinct, with unique residuals. For **every** pair {i,j} in I, let N_ij(I) count extras at x_ij whose block mask avoids the union of all P_h for h in I. To each such Q append all entire groups P_h for h in I except i,j, retaining its tail representation. Its value is X_I. These new masks are distinct across anchor pairs because their intersections with the union of I's groups omit exactly the two anchor groups; the known masks omit exactly one. Within a pair, appending fixed disjoint groups is injective. Consequently
$$
|I|+\sum_{\{i,j\}\subset I}N_{ij}(I)\le k+1.
\tag{3}
$$
This is the joint inequality, not a separate capacity estimate for each reflection. At x_ij its extras are mutually disjoint and avoid P_i,P_j. At most the sum of s_h over h in I except i,j can touch another group in I. Hence N_ij(I) is at least the positive part of k-2 minus that sum. Substitution proves (1); |I|=3 yields (2).

## Integer size consequence

Write K=k-2. Sort the mask sizes in nondecreasing order (for this argument only), so the deficits d_i=(K-s_i)_+ are nonincreasing. By (2), d_1+d_2+d_3<=K, hence d_3<=floor(K/3). All later d_i are at most d_3. Therefore
$$
\sum_i s_i\ge qK-\sum_i d_i\ge(q-1)K-(q-3)\lfloor K/3\rfloor.
\tag{4}
$$
If q=k, there must additionally be an unused block atom. Otherwise reflect any P_i with the mask P_j having largest sum b_j. The at least k-2 extras are pairwise disjoint, avoid those two masks, and each has sum strictly greater than b_j. Yet the total sum of the remaining k-2 original groups is at most (k-2)b_j, contradiction. Thus n is at least the right side of (4) plus one for q=k. For q=k+1 the right side of (4) increases by K-floor(K/3)>=2, so the displayed theorem follows in both cases.

For k=5, (2) also says that if any mask has size one, at most one other mask can have size two, and all the rest have size at least three. In particular with q=5 such a profile needs at least twelve occupied atoms, and with q=6 (4) needs at least twelve. Thus equality n=11 forces q=5, all five sizes two and exactly one unused atom. In this equality profile every triple I saturates (3): each of its three anchors has at least one extra avoiding the third group, and the sum of these numbers is at most 3. So each has exactly one such extra. In every x_ij, consequently q_ij=5 and each of the other three two-atom groups meets two different extras (one atom in each). All six atoms of these groups are used. For a reflection involving the largest b_j, the unused atom must also be used by the mass argument above. This isolates a sharp next finite profile without claiming its existence.

## Two complementary support constraints

These hold in the same setting, without using the profile bound.

1. If there is any cross-prefix collision, its least point is a **low** collision, with exactly two prefix masks and counts k and 1. Indeed the cross-prefix collision set is the finite union of pair-cylinder intersections and is compact. At its minimum, any two representations with different prefix masks must be disjoint across *all* atoms, not just block atoms: remove any shared atom from both to get a smaller cross-prefix collision, with still-distinct masks. If this minimum were high, its q>=k full representations would be pairwise disjoint. Their indexed pairwise unions give binomial(q,2)>k+1 distinct representations of twice the target (the prefix masks are nonempty and disjoint), a contradiction. The only possible non-high collision has group counts k and 1. Its unique representation is disjoint from all k representations of the other group.

2. At t=min H, any tail atom is in at most two of the q full representations, since a common atom in three rows could be removed from all three to yield a smaller high point. Form the shared-tail graph G on the q rows: ij is an edge iff some tail atom occurs in exactly those two rows. All nonshared pairs of rows have disjoint support, so their unions are distinct representations of 2t. Hence
$$
|E(G)|\ge\binom q2-(k+1).
$$
For k=5, at least four shared pairs if q=5, and at least nine if q=6. More generally, any family F of row pairs with the property that it does not contain both a shared edge e and a pair disjoint from e has size at most k+1. To see this, for every atom a let m_a(e) count its appearances in the two rows of e, and put c_a=min_{e in F} m_a(e). By the assumed property and occupancy at most two, m_a(e)-c_a is always zero or one (the block atoms occur in at most one row). These corrected unions all have common sum 2t-sum_a c_a a, and remain distinct on the nonempty disjoint original block masks. Their number is bounded by the global cardinality cap. Finally any atom shared by i,j produces at t-a a low collision with those two masks. Exactly one residual there has k representations. In that group the toggled original has bit zero at a, while the other k-1 have bit one, as otherwise toggling a back violates uniqueness at t. Removing a from those k-1 reps gives a residual with at least k representations at t-2a (using the same block mask), by the allowed spectrum.

## Consequence for the source problem

For a hypothetical Cantorval of exact spectrum {1,5,6}, the existing gap stabilization and finite two-valued exclusion in the two-value dossier force every sufficiently late strict-gap tail to retain both 5 and 6. The prior argument in A43's manuscript then forces infinitely many consecutive strict-gap blocks to have high crossings: a five-fiber cannot have a first split with only two prefix masks, since 5 cannot be a sum of two positive numbers in {1,5,6}. Distinct finite subset sums follow from boundedness and disjoint later multiple fibers, as in A43. The new theorem therefore rules out every such candidate with all sufficiently late gap blocks of length at most ten, without any lattice, periodicity, or dyadic-ladder assumption. It does not exclude arbitrary long blocks; the eleven-atom equality profile and the general compact-center obstruction remain open.

## Checked arithmetic

[JointReflection46.lean](../certificates/JointReflection46.lean) checks the generic triple-deficit inequality, the sorted-deficit integer bound, its k=5 consequences and equality saturation, with eight printed declarations. Locally checked using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all printed dependencies are among propext, Quot.sound and Classical.choice. The formal file certifies the finite arithmetic consequences of the analytic common-target injection, not the real-series or topological argument itself. No original-solution count or independent-review status is claimed.
