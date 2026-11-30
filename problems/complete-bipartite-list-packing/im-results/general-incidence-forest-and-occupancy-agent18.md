# General incidence-block forest coupling and regular-component occupancy

Agent 18, 30 November 2026. Candidate analytic advances on Cambie–Hämäläinen Q10, arXiv:2303.01944v2. These are exact sufficient conditions for the sharp upper threshold, not a resolution of unrestricted Q10. Independent review and comprehensive novelty assessment remain pending.

## 1. Setup and the single-label cancellation lemma

There are d rows with d distinct colours in each list. A board assigns each row bijectively to d labels. A full column has d distinct colours; a fixed leaf B can fail at a singleton Hall set only when B equals a full column. Use the universal-profile theorem when P=sum_c floor(r_c/2)>=d, with r_c the row multiplicity of colour c. In the sparse case P<d and d>=8, the earlier sparse Hall repair eliminates all larger Hall violations without adding a full-column set, provided no colour occurs in all d rows. Its common-colour exception will be treated separately where applicable.

The following elementary coupling is independent of d. For a finite row set R, row i has a nonempty finite group C_i of s_i colours. Start with independent uniform choices, so each tuple has mass w=product_i(1/s_i). For every distinct set S of |R| colours, consider its M systems of distinct representatives (SDRs). If M=1, leave that tuple untouched. If M>=2, any two different SDRs f,g permit an equal-mass transfer to two tuples with a repeated colour: on a nontrivial cycle of the permutation taking f to g, exchange the choices of just one row between the two tuples. Each new tuple repeats a colour since the other occurrence of its exchanged colour in that cycle is unchanged. Every individual row marginal is preserved by the equal-mass exchange. No distinct tuple is created.

For M=2 transfer mass w from the two SDRs. For M>=3 order the M SDRs cyclically and transfer w/2 along each adjacent pair (all input masses can equivalently be removed simultaneously). This exhausts their original masses. Repeat independently for each set S; outputs are repeated tuples and never interfere with another distinct set. Thus there is a coupling Q_R with each row marginal uniform, every unique SDR tuple still of mass w, and every multiply representable distinct set of probability zero. The empty and one-row cases use their original laws.

## 2. Forest gluing for arbitrary colour groups

Choose independent uniform subsets L_i of [d] of size s_i as the labels reserved for the shared group of each row. Let H be the bipartite graph of rows and labels, with i--j iff j belongs to L_i. For each tree component of H glue the following consistent local laws: at row i the uniform bijection C_i -> L_i, at label j the coupling Q_{R_j} of Section 1 with R_j its incident rows. On every incidence edge the two laws have the same uniform colour marginal. A joint law exists by rooting the tree, sampling its root law, and recursively sampling each child law conditional on the colour on its parent edge. The marginal of every row or label is its prescribed law by induction using the matching edge marginals. Components consisting of a single vertex have their empty or trivial law. In cyclic components use independent uniform row bijections instead. Different components are independent.

Consequently, given all L_i, at a label j the probability of a distinct set S of |R_j| group colours with M SDRs is exactly
  product_(i in R_j)(1/s_i)                    if M=1,
  M product_(i in R_j)(1/s_i) 1_{H_j cyclic}    if M>=2,
and zero if M=0, where H_j is j's component. Fill nongroup positions independently uniformly, conditional on their membership.

There is a useful sufficient bound on the conditional probability of cyclicity. Condition on R_j=R, and optionally on the entire L_i of at most one row, consistent with membership. The sets L_i minus {j} have sizes a_i=s_i-1_{i in R}; the unfixed ones remain independent uniform subsets of the d-1 other labels. If no pair of rows intersects in an outside label, H_j is acyclic: the only label of degree at least two in its component can be j. A union bound using the expected number of intersection labels gives
  Pr(H_j cyclic | R, at most one fixed L_i)
      <= min(1, sum_(i<l) a_i a_l/(d-1)).
This bound remains valid for a pair involving the one fixed row, since the other set is uniform.

Therefore a sufficient condition for this group to have the distinct-set cap product_(i in R)(1/s_i), in expectation conditional on membership and even one fixed row, is
  M(R,S) sum_(i<l)(s_i-1_{i in R})(s_l-1_{l in R}) <= d-1
for every R,S having M(R,S)>=2 SDRs. Only multiply representable sets need this condition. A simple uniform sufficient condition, with U=sum_i s_i, is
  U^2 3^(U/3) <= 2(d-1),
since M<=product_(i in R) s_i<=3^(U/3) (the elementary integer-break bound). The exact sum criterion is often substantially better. In particular every fixed finite group incidence pattern satisfies the criterion for all sufficiently large d, with no restriction on the shape or overlap of its alternating cycles.

## 3. Arbitrary mixtures of incidence blocks

The preceding construction can be applied locally to biconnected blocks of the row--shared-colour incidence graph, not merely to entire connected components. At each row, each incident block defines the group of occurrences whose incidence edges lie in that block; private colours are singleton groups. Start with independent uniform row permutations, condition on the unordered label set allocated to every group in every row, and replace the bijections inside each block by its group coupling, independently conditional on these sets.

Fix a d-set B with an SDR f in the full row lists. For any other SDR g, the symmetric difference consists of alternating cycles. Each lies entirely within a biconnected block. Hence all SDRs use the same group at each row and the same block for each selected shared colour: an alternating cycle containing a vertex contains its matched edge. Within block b let R_b be the rows selecting its group and S_b the selected colours assigned to it by f. The local SDRs can be chosen independently across blocks, since these selected row sets and selected colour sets partition those of f. Thus the global number of SDRs is product_b M_b.

At label j, the event of the required row-group memberships has probability product_i(s_i/d), where here s_i denotes the size of the group chosen by f in row i. Conditional on it, row group partitions are independent across rows, and each block's group label sets are marginally independent uniform sets with their required membership/avoidance of j. Conditional on all partitions the block couplings are independent. If a block uses Section 2, its local distinct-set probability equals the product of reciprocal group sizes for the selected rows, times a factor 1 for a unique SDR or M_b 1_{H_{b,j} cyclic} for multiple SDRs. The conditional expectation of that factor is <=1 even with one row's group label set fixed, under the displayed criterion.

The same gluing works with any other block law having this robust expected cap (not necessarily the forest construction). The block-cut graph of a finite graph is a forest. Keep the blocks with nonconstant local probability factor and their incident row vertices. Repeatedly choose a block with at most one row shared with the other remaining blocks: deleting row leaves leaves a forest whose nontrivial trees have a block leaf. Condition on all group label sets of the other remaining blocks. At most one row of the chosen block is constrained; every other row retains its independent membership-conditioned distribution. The robust bound also holds when that one row is only partially fixed, by averaging. Integrate the factor out and repeat. Thus the product of local factors has expectation at most one. Multiplying by the membership probability and the reciprocal group sizes proves Pr(B is column j)<=d^(-d). This argument includes singleton/private groups and blocks with no selected rows (factor 1).

**Theorem A.** For d>=8, in the absence of a common colour, the sharp upper assertion holds for every incidence profile whose blocks satisfy the exact sum criterion of Section 2, or can be supplied with a robust block law. In particular arbitrary mixtures of such bounded-size blocks, simple cycles and K_(2,r) blocks in either orientation are covered; the earlier block-incidence note supplies the robust laws for the latter (for simple cycles and two-row blocks their cap holds pointwise). For the sparse case apply the Hall repair and union bound over d labels and t<d^(d-1) leaves. The universal P>=d case needs no coupling. This result is uniform in the number of blocks and permits arbitrary articulation rows and colours.

## 4. A new robust law for three-row complete blocks

Suppose a block is K_(3,m) with three rows, each containing the same m group colours. The same proof allows one or two rows. Condition on the independent group label sets. Choose one of the three rows uniformly as root, and give it a uniform bijection. In each other row align its colours with the root at all common labels, then fill its remaining labels by a uniform bijection of its remaining colours, independently across the other rows. Every row marginal is uniform conditional on all label sets, by global colour symmetry.

At a fixed label j let k rows use this group. If k>=2 and the root is one of them, repetition is certain. If the root is not among them, condition on its label set and its bijection. For each unfixed active row, its label set is uniform conditional on containing j and is independent of other rows. The colour selected at j is uniform over the m colours by symmetry of the root labels: it is chosen uniformly from root colours whose labels are missing from that active row. Consequently the unfixed active choices are independent uniform after averaging their label sets, even conditional on the root bijection. If one active row's label set is fixed, its choice is still uniform after averaging the uniform root bijection, while all unfixed active choices remain independent uniform conditional on that bijection and the fixed row's choice. A fixed inactive row creates no restriction on active choices. Thus for k>=2 the probability of any given k-set of distinct colours, conditional on membership and even one fixed row label set, is at most
   ((3-k)/3) k! / m^k <= 1/m^k.
For k=1 the uniform row marginal gives 1/m, and k=0 is trivial. Thus these blocks have the robust cap of Section 3, with no restriction on m. This extends Theorem A to all complete blocks with at most three row vertices, even when m grows with d.

## 5. A different construction: disjoint colour occupancy

Consider a connected incidence component with n rows (n<=d), in which row i has s_i shared colours, p_i=d-s_i private colours. In the sparse regime p_i>0. Put
  A=product_i(p_i/d),   x_i=product_(l!=i)(p_l/d).
For each shared colour c, partition its incident rows into groups. Assign every group, across all colours in this component, a distinct label. Within a group place c at its assigned label in each incident row. Row consistency is automatic since group labels are distinct and each colour occurs once per row. Let O be the number of groups, required to be <=d. Randomly permute the d labels and fill the remaining private positions independently uniformly in each row.

At a label, a distinct component tuple can contain at most one shared colour: a group of size >=2 repeats, and each label is allocated to at most one group. For an all-private set B (one private colour per row), its probability at a given label is (d-E O)/(d product_i p_i). For a set containing exactly one shared colour c and private colours in all rows except i, the probability is Pr(i singleton for c)/(d product_(l!=i)p_l). Other sets cannot occur as a distinct column. Therefore the exact sufficient conditions
   E O >= d(1-A),    Pr(i singleton for c)<=x_i
give the cap d^(-n) for every n-set. Different incidence components are independent, so their caps multiply to d^(-d). The sparse Hall repair applies if no colour is common to all d rows.

Here is an explicit general computable sufficient criterion. For each c of multiplicity r>=2, let x_c=min_(i incident with c)x_i. Starting with floor(r/2) groups (pairs and, when r is odd, one triple), increase the number of groups to an integer u<=r by using the smallest possible number of singleton groups. At the integer u that number is max(0,2u-r). Interpolate linearly between successive integers u. For even r, the maximum expected group count subject to expected singletons <= r x_c is r(1+x_c)/2. For odd r it is
   r(1+x_c)/2 - (1-r x_c)_+/2,
because the first interval from floor(r/2) to ceil(r/2) uses zero to one singleton, and the remaining intervals have slope two. Denote these upper values by v_c. If sum_c v_c>=d(1-A), then choose u_c in [floor(r_c/2),v_c] with sum u_c=max(P_component,d(1-A))<=d. This is possible since P_component<=P<d and each v_c>=floor(r_c/2).

Round each u_c to its adjacent integers with expectation u_c and with the total rounded sum equal to the floor or ceiling of sum u_c. For completeness, concatenate intervals of lengths equal to the fractional parts on a real line starting at zero; with a uniform offset in [0,1), round up precisely those intervals containing a point of the offset integer lattice. Each marginal round-up probability equals its interval length, and the total is a floor or ceiling of their sum. For each c, conditional on the rounded group count, choose a uniform subset of its incident rows for the minimal singleton count and partition the others into the required pairs and possible triple. Its singleton probability is <=x_c<=x_i by construction. Thus the desired cap follows. This criterion does not assume any cycle restriction and applies also when row degrees vary.

If a colour occurs in all d rows, there is only one incidence component. Its construction is already multi-label-safe except if that colour occupies all d labels. Indeed two or more labels have at most one shared colour in common, which is within the Hall bound for fewer than d labels; private colours occur in only one label. If any other shared colour exists, the common colour cannot occupy all d labels because it would leave no label for the other group. If it is the only shared colour, then s_i=1, and for d>=4, d(1-(1-1/d)^d)<=d-1 (use (1-1/d)^d>= (3/4)^4>1/4 for d>=4, by monotonicity). Choosing the total rounded group count as above therefore avoids d groups. In either case Hall holds without repair.

## 6. Every row-regular component on at least five rows

**Theorem B.** The occupancy criterion holds for every connected incidence component with n>=5 rows of equal shared degree s, for arbitrary colour multiplicities and arbitrary overlapping cycles. In particular any sparse profile all of whose nontrivial incidence components are row-regular on at least five rows (or otherwise have the distinct-set cap) satisfies the sharp upper threshold for d>=8. The common-colour case is included as above.

Proof. Put a=1-s/d, x=a^(n-1), A=a^n, U=ns=sum_c r_c. For x>=1/3, the odd-colour correction vanishes and sum v_c=U(1+x)/2. For an independent Binomial(n,s/d) variable Y,
  U = d E Y,  U x = d Pr(Y=1),  d(1-A)=d Pr(Y>0).
The pointwise inequality y+1_{y=1}>=2 1_{y>0} proves the criterion.

For x<1/3, every odd multiplicity r>=3 satisfies (1-rx)_+ <= r(1/3-x), hence sum v_c >= U(1/3+x). It suffices to show
   (1/n) sum_(k=0)^(n-1) a^k <= 1/3+x.
For fixed x in (0,1), the left side is the average of the convex function u -> x^u on the n-point uniform grid of [0,1]. It decreases with n: for consecutive grid sizes m+1 and m, a uniform fine-grid point i/m can be rounded to the adjacent coarse-grid points (i-1)/(m-1), i/(m-1) with probabilities i/m, 1-i/m, respectively, and endpoints fixed. The resulting coarse-grid law is uniform, and the conditional rounded mean is i/m, so Jensen proves the claim. It is enough to check n=5. Write b=x^(1/4). The inequality is equivalent to
   p(b)=2-3b-3b^2-3b^3+12b^4 >=0.
For 0<=b<=1/2, p'(b)<=15b^2-6b-3<0 (the convex quadratic is negative at both endpoints), so p(b)>=p(1/2)=1/8. For 1/2<=b<=1, p''(b)>=21. The tangent quadratic at b0=7/12 gives
   p(b)>=p(b0)-p'(b0)^2/42
        =5/216-25/(144^2*42)=20135/870912>0.
This establishes the criterion for every n>=5 and proves Theorem B. For n=2 and n=3 with all shared colours common to those rows the robust complete-block construction gives the cap directly; no assertion about every irregular or every three-/four-row component is made.

A useful specialization for arbitrary pairwise-occurrence profiles (r_c=2) expresses the exact criterion through degree imbalance. Let E be the row multigraph of shared colours, s_i its degrees, and Y the sum of independent Bernoulli(s_i/d). Then sum_c v_c=|E|+sum_(uv in E) min(x_u,x_v). Since sum_i s_i x_i=d Pr(Y=1), the occupancy criterion is exactly
   sum_(uv in E)|x_u-x_v| <= d E[(Y-2)_+].
Parallel edges are counted with multiplicity. This covers all regular row graphs, and irregular ones whenever triple-overlap slack dominates edge-degree imbalance. It is a sufficient criterion for this particular construction, not a necessary condition for list packing.

## 7. Remaining gap

The two new constructions are complementary: the forest gluing controls arbitrary fixed-size complicated incidence blocks as d grows, even with arbitrarily many such blocks; the occupancy argument controls arbitrarily large regular components and supplies a numerical criterion for general components. Neither establishes the cap for every large irregular sparse block. The strongest remaining route is to refine group occupancy so that multiple shared colours may appear together at a label when their SDR is unique, or extend the forest gluing to cyclic row--label components without increasing unique-SDR probabilities. Unrestricted d>=9 remains open in this work; no verified original-problem count change.
