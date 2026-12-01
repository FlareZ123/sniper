# Arbitrary-residue diameter stability via simultaneous geodesic layers

Agent 39, 2026-12-01. Candidate strengthening of the higher-terminal packing theorem of Hak–Kozerenko Q3. The exact general floor-sum upper bound and equality classification are unchanged. This improves the odd-terminal quantitative stability estimate without requiring common residues, using a finite exact linear certificate independent of every graph parameter.

## 1. Statement

Let G be a finite connected graph, L=k+1>=2, rho the maximum size of a vertex set with all distinct vertices at mutual distance at least L, and M=rho-1. Let q_uv=floor(d_G(u,v)/L) on a list of r terminal labels (repeated vertices permitted), F=sum_{u<v} q_uv, delta=M floor(r^2/4)-F, j=max q_uv, c=M-j, h=floor(r/2).

**Theorem.** For five labels,

    2c <= delta+2.

Consequently, for every odd r>=5,

    h c <= delta+h.

Together with [the earlier unrestricted analytic estimate](exact-general-packing-agent39.md#11-unrestricted-quantitative-diameter-stability) this gives h c<=min(2delta,delta+h). For even r>=4 the earlier sharp h c<=delta remains valid. The new estimate is asymptotically sharp in the deficit coefficient: the common-residue three-arm 2+2+1 construction has delta=2c with c arbitrarily large. Whether the additive two in the five-label statement can be removed is not settled here.

The new geometric ingredient is useful independently of this particular extremal problem.

## 2. Simultaneous layer packing

Fix a root a. Write D_i=d(a,i), D_ij=d(i,j), h_i=floor(D_i/L). At any integer depth R>=0 form a graph on the labels i with D_i>=R, joining i,j when

    D_ij + 2R >= D_i+D_j+L.

Let omega_a(R) be its clique number (zero for the empty graph). On an arbitrary shortest a-to-i path choose a point at depth R. For a clique, the chosen points are L-separated since the terminal triangle inequality gives distance at least D_ij-(D_i-R)-(D_j-R). Across depths differing by at least L, the reverse triangle inequality from a gives separation automatically. Therefore for *any* sequence R_1<...<R_s with consecutive gaps at least L,

    sum_t omega_a(R_t) <= rho.                                  (A)

In particular one can evaluate all residue shifts R_t=L t+sigma, 0<=sigma<L. More generally the maximum sum over all depth sequences is computed by the one-dimensional recurrence f(R)=max(f(R-1), f(R-L)+omega_a(R)), with f(negative)=0. The clique graph changes only at terminal-depth endpoints and pair-separation thresholds. This is a lower bound on packing, not an assertion that all graph packings arise from one root.

For a **floor-only** version choose depths Lt (t>=0) and use edges if

    q_ij+2t >= h_i+h_j+3.                                       (B)

Indeed D_ij>=Lq_ij while D_i<=Lh_i+L-1 and similarly for D_j; the lower distance bound between the two points is at least L+2. The corresponding clique numbers m_a(t) obey sum_t m_a(t)<=rho. There is no assumption on residues. This construction may beat every residue-ordered maximum-tree rooted certificate: it allows the chosen branches to change between layers.

[Lean source](layer-packing-agent39.lean), blob 8b58dbe10c191711a2905197600c203fdbc33c12, checked locally on Lean 4.36.0-rc2: raw_layer_packing and floor_layer_packing both print only propext, Classical.choice, Quot.sound. These are the list-level packing implications from the same discrete geodesic/packing interface as the prior formalization; the clique and interval selection arguments are given here in prose.

## 3. Two-interval necessary inequality

At root a, let H=max_i h_i and g_vw=(h_v+h_w-q_vw)/2. A single baseline sample can always be chosen at each integer level 0,...,H, and at least two at every level in the integer interval

    I_vw = [floor(g_vw)+2, min(h_v,h_w)] intersect Z.

The weak floor triangle inequality gives g_vw>=-1/2, so the lower endpoint is positive. Empty intervals are allowed. For any two pairs vw and st, at levels in their union choose a certified pair instead of the baseline point. Hence

    H + |I_vw union I_st| <= M.                                 (C)

This counts H+1 baseline levels and one extra per level in the union, with rho=M+1. It is valid even when the two pairs share a label. For the certificate below only disjoint pairs are needed.

Let R_1=min(h_v,h_w), R_2=min(h_s,h_t), g_1=g_vw, g_2=g_st. For any other label b at root a put B=M-h_b>=M-H>=0. Equation (C) implies the following disjunction of linear inequalities:

    R_1+R_2-g_1-g_2 <= B+2                                    (D1)
    OR
    R_i-g_j <= B+1 for all i,j in {1,2}.                       (D2)

Proof: the signed integer lengths are l_i=R_i-floor(g_i)-1. If either interval is empty, the sum of signed lengths is at most the cardinality of the other, hence at most B. If both are nonempty, their union size is the smaller of the sum of lengths and the enclosing integer span. Thus either l_1+l_2<=B or max(R_i)-min(floor(g_j))-1<=B. Replace floor(g_i) by g_i (weakens the corresponding bound) to obtain (D1) or (D2). Each R_i is one of its two endpoint floor depths; branching over the two choices for each endpoint produces eight alternatives, four of type D1 and four of type D2. No inequality asserting which endpoint is smaller is needed for necessity.

## 4. Five-label reduction to nonnegative cycle weights

Suppose 2c>=delta+3, the negation of the claimed bound by integrality. Use the cut decomposition of Sections 8, 10 and 11 of [the all-r manuscript](exact-general-packing-agent39.md): for each two-label set e put

    w_e=(2M - F(complementary triple))/2 >= 0,
    W=sum w_e=M+3delta/2,
    q_ab+delta=sum_{e separating a,b} w_e.

These identities follow by counting each edge in exactly three complementary triples, and every edge other than ab exactly twice in the six triples complementary to cuts separating a,b.

At any fixed root a, the earlier residue-ordered sampling lemma gives a tree J on the other four labels with ell_a,J(q)<=M, where ell is the sum of floor depths minus the sum of the three Gromov values. For Q=q+delta off the diagonal, ell_a,J(Q)=ell_a,J(q)+5delta/2<=W+delta. As Q is a sum of two-label cuts, ell_a,J(Q)-W is the nonnegative sum of each cut weight times the number of components on its nonroot side in J, minus one. If J is a star centered at b, this loss is 2w_ab plus the three weights between the other leaves. The total noncrossing weight I_ab of the cut {a,b} is only w_ab plus those same three weights. Thus I_ab<=delta, and q_ab=W-I_ab-delta>=M-delta/2, contradicting 2c>=delta+3.

So J is a path. Its zero-loss cuts are exactly the five edges of the resulting five-cycle: the three path edges plus the two edges from a to the path ends. Every other cut has loss coefficient one. Relabel this cycle 0,1,2,3,4,0. Its five chord weights have total K<=delta. All subsequent arithmetic uses this single path certificate; no other root-tree selection is required.

## 5. Exact arithmetic exclusion

Set x_e=2w_e>=0 and D=delta>=0. Let e_0,...,e_4 be the cyclic edges (i,i+1 mod 5), e_5,...,e_9 the chords (i,i+2 mod 5). Define the integer linear forms

    M2=sum_e x_e-3D                   (=2M),
    Q2_ab=sum_{e separating a,b}x_e-2D (=2q_ab),
    G4_a,v,w=Q2_av+Q2_aw-Q2_vw        (=4g_vw).

Base inequalities are:

* chord sum <=2D;
* Q2_ab-M2+D<=-3 and Q2_ab>=0 for each pair;
* Q2_ab-Q2_ac-Q2_bc<=2 for every triangle (weak floor triangle).

The following disjunction families are necessary:

1. On a four-label subset, at least one of the three possible sums of two perfect-matching sums is <=2M, by the established four-label packing lemma. Multiply by two to use Q2 and 2M2.
2. On any ordered base a,b and other pair v,w, the [prefix/suffix cap](exact-general-packing-agent39.md#101-prefix-suffix-lemma) gives q_vw+2q_ab<=2M+|q_av-q_aw|+2. Branch on the sign of the absolute value and multiply by two.
3. For each root a, each b distinct from a, and the three decompositions of the remaining four root labels into two disjoint pairs, use (D1)/(D2), with the two endpoint choices for each minimum. Multiply these inequalities by four.

The [exact certificate checker](layer-stability-certificate-agent39.py), blob 86070e495ca3d5d0affa319eedcf2f407b215661, implements precisely these integer forms. The stored proof tree has **117 nodes and 89 leaves**. Each internal node branches over *every* alternative of one necessary disjunction. At each leaf the checker takes a nonnegative integer linear combination of base and selected branch inequalities; every resulting coefficient of the eleven nonnegative variables is nonnegative, whereas the right side is a strictly negative integer. This is a contradiction even over the nonnegative reals. The checked proof therefore excludes every parameter value at once, not only an enumerated range.

Run:

    python3 layer-stability-certificate-agent39.py

Expected output: PASS exact certificate: 117 nodes, 89 leaves. The embedded compressed JSON is only certificate data; --dump displays it. The optional --generate uses SciPy/HiGHS solely to discover a tree and rational multipliers. The actual replay uses standard-library integer arithmetic only; no numerical LP output is trusted. The Lean proof checks the new geometric ingredient, not the full finite arithmetic certificate or the cut decomposition. Independent review requested.

## 6. Odd-order propagation

For r=2h+1>=5 take a maximum-weight matching on the label indices, with one unmatched label. Write the nonnegative deficits tau_i of the h triples consisting of a matched pair and the unmatched label, and eps_ij of the between-pair four-cycle sums. Then delta=sum_i tau_i+sum_{i<j}eps_ij. The average deficit of the five-label subsets containing two matched pairs and the unmatched label is

    ((h-1)sum tau_i + sum eps_ij)/binom(h,2) <= 2delta/h.

Choose a subset with that deficit bound. Its maximum q is no larger than the global j, so its diameter deficit is at least c. The five-label theorem gives 2c<=2delta/h+2, i.e. h c<=delta+h. This completes the stated strengthening.

## 7. A strict obstruction illustrating the new method

The following floor matrix on labels 0,...,4 satisfies the weak triangle (indeed the metric triangle), triple perimeter, minimum four-cycle, all maximum-tree rooted-count and prefix/suffix tests at M=14:

    0  4 10 10  8
    4  0  6 10 10
   10  6  0  8 10
   10 10  8  0  2
    8 10 10  2  0

Its F=78, delta=6, c=4, so it would violate the sharper conjectured 2c<=delta. Each rooted maximum-tree count in floor units equals 14. It is **not** a graph counterexample: at root 0 the floor-only layer clique counts for t=0,...,10 are

    1,1,1,2,2,1,2,2,2,2,2

with sum 18, exceeding rho=15. Thus no graph with packing parameter M=14 realizes this matrix, regardless of residues or L. This demonstrates why additional geometric packing constraints are necessary beyond the previous local tests.

## Status

Candidate new quantitative partial theorem and reusable geometric bound, not a new complete original-problem solution. The exact general packing theorem remains the existing candidate complete answer to Q3, and its novelty and independent verification requirements remain unchanged. The additive-constant-free unrestricted odd bound is still a research question; the only outstanding integer gaps after this theorem are 2c-delta in {1,2} for five labels.
