# The intermediate residual-clique phase: an exact finite-template minimax theorem

Agent 64, 10 December 2026; issue #4317. Author-level companion to the finite near-complete k-cactus extremal problem. The original Huang–Zhang P4.3 is already independently verified; no further original-problem count. The analytic input theorems below are frozen, author-level and still subject to independent review. This proof advances the previously missing open interval between the parallel-hub and double-star phases.

## 1. Statement

For a simple r-edge deletion graph H on n vertices let cap(H) be the maximum, over surviving edges of G=K_n-H, of the number of unoriented simple cycles of every length through that edge. Write N=n-2, M=n-3, C=r-N, B_j=sum_{i=1}^j (j)_i, B_0=0, Q_j=1+B_{M-j}. Put

    alpha = .7968121300200199...,  1-alpha=exp(-2 alpha),
    t=h+1=max{j : binom(j,2)<=C}, m=C-binom(t,2), 0<=m<=h.

Fix any compact subinterval I of (1/2,alpha). Uniformly for C/M in I and all sufficiently large n, the following algorithm gives the exact minimum cap and all its minimizing surviving graphs, up to isomorphism. It does not assert an effective cutoff or cover the boundary windows.

* If m=0, take the base K_(n-1) minus the clique K_t of deleted edges. Attach a pendant vertex anywhere, or subdivide any surviving base edge. These are all minimizers.
* If m=h, take the base K_(n-1) minus the clique K_(t+1) of deleted edges, with a new vertex adjacent to precisely two outside (non-core) vertices of the base. This is the unique minimizer up to isomorphism.
* For 1<=m<h, use the following list of signed templates. There is a core Q of t vertices, with all clique edges deleted. The extra exterior deletion graph J has m+1 edges, no core-core edge, and no edge between two distinguished vertices y,z. These are the surviving neighbors of a new degree-two vertex x, and at most one belongs to Q. Every ordinary vertex (not y,z) has J-degree at most one. Each of y,z has J-degree at most two. Thus J consists only of ordinary isolated edges (pendants from the core or disjoint outside pairs), isolated vertices, and stars with one or two ordinary leaves centered at y or z. To enumerate, choose the core/outside status of y,z (both outside, or y core and z outside); then for each center choose the counts (i,j) of core/outside leaves with i+j<=2 (i=0 for a core center). The remaining ordinary edges form a matching with a freely chosen number of core/outside pairs and the rest outside/outside. Retain all feasible label budgets. There are at most 6*6+3*6=54 labeled local patterns, each with at most m+2 choices of this integer parameter. Isomorphic duplications are harmless. Evaluate the exact cap of each surviving graph by Section 7 and choose all least values. When m=1, also include the ordinary optimal base K_(n-1) minus K_t and one missing pendant, extended by a pendant vertex or edge subdivision. When m>=2, the ordinary families are strictly suboptimal, so they may be omitted. For simplicity the companion implementation compares them too.

The theorem closes the open intermediate interval in the sense of an exact eventual polynomial-size minimax algorithm; it does not yet give a closed integer phase diagram of the at most 54 local patterns. In the triangular rollover m=h it gives an explicit unique isomorphism type and positive sum formula. It is an exact all-length result, not a Hamilton-cycle approximation.

## 2. Frozen inputs and conventions

Use the following exact input manuscripts:
- [A18 first-order marked sieve](sharp-linear-matching-threshold-agent18.md), blob 4080fb1b31c691c1e9d85b266fc179fd0281c538.
- [A18 second-order marked sieve](second-order-matching-threshold-agent18.md), blob b1246323c21869a719666362d7265f817a588694.
- [A46 star/clique phase](star-phase-agent46.md), blob 2b7e5da2acb803a3b2baaab07ddee6ce580be612 at 39b9f331ac1b08f254209dd8abbb8bd4c8fa214d, especially Sections 2–4.
- [A46 wider below-barrier rigidity](wide-below-barrier-agent46.md), blob eaa94c63fffe2bd8e911adab92750e15ec12111b, Sections 4–5.
- [A46 parallel-hub phase](parallel-phase-agent46.md), blob 69664574b80b42bcd69aa73258cbd405bbd81a37 at 6a00a9ebebc41d9d82c424eb64500f10778279d0, Sections 2–3.
- [A46 double-star phase](double-star-phase-agent46.md), blob dc3c154e769a0d38061f35a5207c3e1ba8800183 at 2f58456f05796e5a9fca7d1922739d8e32df46f1, Section 2 (macro positivity at total density below two only).

The ordinary residual deletion problem with base order n-1 and density C/M in I has the unique eventual optimum Q_C given by the star-phase theorem: pure clique for m=0; clique with a single missing pendant P_1 for m=1; for m>=2, P_m (m missing pendants at distinct core vertices with distinct leaves) if n-1 <= (2h-1)m+3, and D_m (m disjoint outside missing pairs) otherwise. This follows because c<alpha with a fixed margin. All uses of its optimality below are explicitly marked. The arguments in Sections 3–5 use the analytic inequalities behind that theorem rather than assuming ordinary rigidity for a signed problem.

Use complete-graph anchored words, oriented along the complementary path between the two anchor endpoints. A fixed j-set of forced distinct labels plus the anchor has zero count unless it is a path forest or just one cycle. In the forest case contraction gives normalized count <= e(2e/M)^j; for fixed j and path forest with a other nontrivial components its leading normalized count is 2^a M^(-j)(1+O_j(1/M)). A sole cycle contributes one. The factorial-tail estimate is valid on every fixed linear deletion scale by (M)_j >= (M/e)^j for j<=M; total sole-cycle terms even with signs are <= 2^O(M)/B_M, superpolynomially small. All limiting assertions are sequential: fix an arbitrary sequence in I, extract a limit c in I, and prove that every sufficiently late minimizer satisfies the asserted reductions. Compactness then proves uniform eventuality.

## 3. First surviving hub and signed augmentation

An ordinary pendant extension of Q_C is feasible with normalized cap tending to exp(-2c) on scale B_M. In particular its cap is O(B_M)=o(B_N). If the maximum missing degree of H divided by N had a subsequential limit d<1, the macroscopic anchored product from A46 star-phase Section 3, at a maximum-degree vertex and a bounded-degree nonneighbor, would give a positive limit on scale B_N:

    exp[-2(rho-A)] (1-d) product_{i>=2}(1-a_i)^2,

where rho=lim r/N=1+c, a_i are the ordered macroscopic missing-degree limits, a_1=d, and A=sum a_i<=rho. The nonneighbor exists because the maximum missing degree leaves Omega(n) nonneighbors and r=O(n). The sum bound follows by subtracting at most binom(K,2) double counts in the sum of the K largest degrees. The product is positive since all a_i<=d<1. The proof of this input formula uses only fixed-j forest bounds, factorial omission tails, fixed hub slots and the bounded sum of a_i, hence applies on this scale rho<2 (as explicitly explained in A46 double-star Section 2; no optimization at rho>1 is needed). This is a contradiction.

Choose a maximum missing-degree vertex x, write its surviving degree as a_0+1, where a_0=N-d_H(x)=o(N) (a_0=-1 permitted), and put F=H-x. It is a deletion graph on n-1 vertices with L=C+a_0 deletions. The limiting density L/M is c. Its maximum missing degree is o(M): otherwise, using only the ordinary macroscopic product optimization of A46 star-phase Section 3, every positive largest macroscopic degree at c<alpha gives a normalized base anchored count strictly above exp(-2c). All base cycles survive in G, contradiction.

Uniformly for any pair of distinct base labels u,v, the number P_F(u,v) of simple base paths between them (including the direct edge if surviving) satisfies P_F(u,v)/B_M=exp(-2c)+o(1), whether or not uv is deleted. For fixed j all but O_j((Delta(F)+1)(L+1)^{j-1}) selected j-sets of negative labels are disjoint internal pairs relative to u,v, giving limiting j-th factorial moment (2c)^j/j!. Alternating Bonferroni proves the assertion; the single direct-edge path, if present, contributes negligibly. Consequently an x-u anchor with two or more other surviving neighbors of x yields at least two such disjoint path families, impossible. Thus x has degree at most two.

Isolation is impossible: in that case F has C-1 deleted edges, Delta(F)=o(M), and any two distinct surviving edges of the base lie in a common cycle. For intersecting edges connect their other ends by a fresh common neighbor; for disjoint edges join two pairs of ends by distinct fresh common neighbors, possible because all missing degrees are o(M). Deleting any further surviving base edge strictly lowers every remaining anchored count and hence the cap, and appending a pendant gives a feasible better full graph. A pendant x corresponds to an ordinary residual C-deletion problem. A degree-two x whose neighbor pair p=yz is deleted also corresponds to an ordinary residual C-deletion graph, by restoring yz and subdividing it: cycle counts are preserved exactly. Optimality of Q_C characterizes these ordinary families.

It remains to consider degree two with p=yz surviving in the base. Now F has L=C+1 negative labels and p is a positive label. For a surviving base anchor e different from p, its full-graph count is the base count plus the number of base anchored cycles containing p (replace p by y-x-z). At e=p and at either hub edge the count is c_F(p)+1, since P_F(y,z)=c_F(p)+1. Thus it suffices to maximize over base anchors. Define delta_v=1_{v in {y,z}} and d'_v=d_F(v)-delta_v. For every base anchor, uniformly,

    (c_G(e)-c_F(e))/B_M
       = (2-|e intersect p|) exp(-2c)/M + o(1/M).             (1)

Indeed force p first. For fixed j additional negative labels, all but O_j((Delta(F)+1)(C+1)^{j-1}) are disjoint from one another, p and anchor, so their leading forced count is (2-|e intersect p|)2^j M^(-j-1). The forest tail after multiplying by M is dominated by a summable factorial majorant from Section 2. Summation gives (1); at e=p use the one triangle instead. Also c_F(e)/B_M=exp(-2c)+o(1) uniformly by the same Bonferroni argument. Thus (1) adds (2-|e intersect p|)/M+o(1/M) to the log normalized count.

## 4. Mesoscopic near-optimality, with the signed centered cost

For clarity show that the ordinary mesoscopic argument applies to a near-optimal rather than literally minimizing F. Write S_0=max_{uv notin F}(d_u+d_v), Gamma=sum_v binom(d_v,2), Q={v:d_v>S_0/2}, q=|Q|, g=q-1, a=#cross F edges, b=#outside F edges. All degrees d_v are F-degrees. Q is a clique. Let h_L be the triangular parameter for L=C+1; h_L differs from h by at most one. Put sigma_L=2L/M-1. Let the input no-mark baseline be

    ell_R = R log(1-2/M)+(binom(R,2) z^2-R z)/M,
    z=(-2/M)/(1-2/M).

Because cap(F)<=cap(G)<=cap(P_m with a pendant x) and the difference ell_C-ell_L is O(1/M), the input first-order estimate (A46 star-phase (3)) gives, if S_0 tends to infinity,

    S_0-2 Gamma/M <= -sigma_L h_L + O(1)+o(S_0).              (2)

Bounded S_0 is impossible: its log correction from the baseline is O(1/M), whereas the candidate has negative correction -sigma_L h_L/M+O(1/M), with sigma_L bounded away from zero. The same candidate correction is valid for m=0,1. Thus S_0 tends to infinity.

Here are the exact degree-moment steps to avoid importing an optimization conclusion. If Q is empty then 2 Gamma+2L<=L S_0, contradicting (2) since c<1. Otherwise Q is a clique, g<=S_0 and g=O(sqrt(L)). With k_0=S_0-g, every core exterior degree is <=k_0 (the general inequality Delta<=S_0 holds because each vertex has a surviving nonneighbor, guaranteed by Delta=o(M); no isolate is needed here). If S_0<=2g, every outside vertex has degree <=S_0/2<=g and hence a nonneighbor in Q; therefore its degree is <=k_0. The small-S moment bound is

    2 Gamma <=2L(g-1)+2k_0 a+2(k_0-g)b.                    (3)

For arbitrary S_0 the A46 star-phase inequality (7) gives

    2 Gamma+2L <= S_0(L-qg/2)+2qL-qg.                     (4)

To see (4), for outside w with x_w neighbors in Q and y_w outside, d_w^2<=q d_w+(S_0/2)y_w; on Q use exterior degrees <=k_0 and their squares <=k_0 times their sum. Then substitute a+b=L-qg/2. With 1-L/M bounded below, (2) and (4) force S_0=O(sqrt(L)).

Divide (2)–(4) by sqrt(2L). Along a convergent subsequence set X=lim g/sqrt(2L) in [0,1], S=lim S_0/sqrt(2L)>=X, sigma=2c-1 in (0,1). In the small-S branch (3), dropping the favorable b term and bounding a by L-qg/2 gives lower bound

    -sigma X+(S-X)[-sigma+(1+sigma)X^2].

When the bracket is nonnegative, this is >=-sigma, with equality only at X=S=1; when negative use S-X<=X to obtain >=-2sigma X+(1+sigma)X^3. In the large-S branch (4) gives lower bound [1-c(1-X^2)]S-2c X, which with S>=2X is also at least that cubic. The strict gap from -sigma is

    (1+sigma)X^3+sigma(1-2X)
    =(1-sigma)X^3+sigma[(2X+2)(X-1/2)^2+(1-X)/2]>0.

Thus (2) forces q~S_0~h, a+b=o(L), and k_0=o(h). In particular all degrees O(sqrt(M)), and (3) now applies. Its rearrangement is

    S_0-2 Gamma/M >=1-sigma_L(g-1)
                     +k_0(1-2a/M)+2(g-k_0)b/M.             (5)

The input uniform second-order expansion (A46 star-phase (4)) improves (2) to S_0-2 Gamma/M <= -sigma_L h_L+O(1) at this degree scale; all second-order terms after multiplying by M are bounded. Comparing (5), using sigma_L bounded below, g<=h_L, a/M=o(1), and g-k_0~h, gives k_0=O(1), h_L-g=O(1), b=O(h), and a<=q k_0=O(h). These deductions used only the comparison cap(F)<=ordinary candidate at C, not a signed-free minimizer classification.

For all core-outside surviving anchors the second-order terms in the input log expansion, after multiplying by M, converge uniformly to the same constant K(2c)=3(2c)/2-5(2c)^2/3 (A46 wide Section 4): core degrees g+O(1), outside degrees O(1), and all but O(h) deleted edges belong to the clique. For outside-outside anchors the leading degree-sum deficit is of order h, with bounded other correction; hence neither ordinary nor signed maximal anchors are outside-outside eventually. Define

    S'=max_{uv notin F}(d'_u+d'_v), k=S'-g, sigma=2C/M-1.

There are now Omega(M) missing-isolates outside the clique and at most two specials, so joining an ordinary core to a fresh ordinary isolate proves k>=0. Uniformly on core-outside anchors the signed log expansion from (1) and the input expansion becomes

    M(log(c_G(e)/B_M)-ell_C)
       = d'_u+d'_v - 2 Gamma/M + K(2c)+o(1),

since M(ell_L-ell_C)=-2+o(1). Maximal anchors are exactly among those with signed degree sum S', as differences are integral and the other terms are common up to o(1). The degree identity

    2 Gamma=2L(g-1)-2(g-1)b+O(h)

follows from the clique and bounded exterior degrees by summing their squares. Substitution yields the centered signed cost

    M(log(cap(G)/B_M)-ell_C)
       =1-sigma(h-1)+K(2c)
            + k + sigma(h-g) + 4(C/M)b/h + o(1).             (6)

The same expression without the augmentation holds for an ordinary P_m, with final cost k_P=0,1,2 when m=0,1,>=2, respectively. For ordinary D_m, m>0, the cost is 1+4(C/M)m/h+o(1). These statements also follow directly by the same degree sums; the ordinary exact comparison is the input in Section 2.

Thus for a minimizing signed graph we have

    k + sigma(h-g) + 4(C/M)b/h <= k_P+o(1),

and for m>0 also the D_m bound above. This retains the common potentially diverging -sigma(h-1) term; merely comparing uncentered O(1) errors would not justify an integer degree bound.

## 5. Exact signed exterior structure

Since Q is a clique with at most L=C+1 deleted edges, q<=t, except that q=t+1 is possible only when m=h, then F is exactly K_(t+1) plus isolates. Suppose q<=t. Put alpha'_v=d_F(v)-g-delta_v for v in Q and beta'_w=d_F(w)-delta_w outside Q. (These alpha'_v are unrelated to the phase constant alpha.) Every nonedge vw of F between these sets satisfies alpha'_v+beta'_w<=k. Joining any core to a fresh ordinary missing-isolate gives alpha'_v<=k. Every outside vertex has O(1) neighbors, so it has a nonneighbor among ordinary core vertices, giving beta'_w<=k. At most one of y,z can lie in Q, since p survives. The signed maximum bound (6) gives k<=k_P for q<=t.

If k=0, every ordinary vertex has exterior degree zero, and each special has exterior degree at most one. There is no exterior edge possible, because the only two potential endpoints y,z form the surviving edge p. Hence F is a pure clique, impossible at q<=t with L=C+1. In particular m=0 admits no signed minimizer.

If q<t and k=2, (6) has cost at least 2+sigma, contradiction. If q<t and k=1, suppose some alpha'_v=1. Every outside vertex with positive beta' is a missing neighbor of v, at most two such ordinary neighbors since v has exterior degree<=2. Ordinary outside degrees are <=1, and each special outside degree<=2, so the outside stub total is at most 2+4=6. This contradicts a+b=L-binom(q,2)>=h+m+1. If no alpha'_v is positive, only the possible one special core can have a cross edge, so a<=1 and b>=h+m. The cost in (6) is then at least 1+4c+o(1)>3, contradiction. Thus q=t.

When q=t and k=1 the desired signed exterior bounds alpha'_v,beta'_w<=1 are already proved. When k=2, comparison with P_m in (6) gives b=o(h), and comparison with D_m gives m/h>=1/(4c)-o(1). Hence a=m+1-b is Omega(h). Because each core and outside exterior degree is <=3, there are unboundedly many ordinary positive signed-degree vertices on each side. If alpha'_v=2, every outside positive signed-degree vertex must be an F-neighbor of v, at most three, contradiction. If beta'_w=2, the reverse argument with the core gives a contradiction. Thus alpha'_v,beta'_w<=1 in this case too. This proves that every ordinary vertex has exterior degree <=1, and each special has exterior degree <=2.

The exterior graph J has no core-core edges and no special-special edge. In every component touching a special vertex its ordinary neighbors have no further neighbor, so the component is a star; all other components are isolated vertices or ordinary isolated edges. Thus the 54 local patterns and one integer parameter stated in Section 1 exhaust all minimizers for q=t. This argument is purely structural, not an enumeration of near-extremal graphs.

## 6. Strict ordinary exclusion and triangular rollover

For m>=2 with m<h, suppose the ordinary optimum is D_m. Construct F=K_t plus m+1 disjoint outside missing pairs, with p a wholly detached outside pair. By (6), and its anchorwise proof, the maximal signed anchors are exactly core-to-matched-outside, one isomorphism type, as for D_m. Pick a representative safe old anchor, with f the extra missing pair away from the anchor. On old valid cycles, signed count is weighted by

    (1-I_f)(1+I_p)=1+I_p-I_f-I_f I_p.

A permutation interchanging f,p while fixing the old deletion graph and anchor cancels the two linear terms exactly. A cycle using both exists (take the anchor's core endpoint, both f endpoints, both p endpoints, then the anchor's outside endpoint and close), so the new cap is strictly smaller than the old cap.

If the ordinary optimum is P_m, choose F=K_t with m+1 distinct missing pendants, taking the new f from a previously unmarked core vertex to a new outside leaf, and p again wholly detached outside. Feasibility follows from m<h. The signed maximum is at an ordinary marked core and the leaf of a different marked core by (6), all such anchors equivalent, so choose an old such anchor (m>=2). On old valid cycles the same weight identity holds. Here the two linear terms need not cancel, but the sign of their difference is favorable. We prove the strict all-length comparison

    (number containing f - number containing p)/B_M
       = (2h/M^2) exp(-2c)(1+o(1)) >0.                       (7)

In inclusion-exclusion over old deleted labels, every subset without an overlap mark (one of the h old core edges incident to the new core endpoint of f) has identical forced-forest count when adjoining f or p. For fixed j>=1 old selected labels, good sets contain exactly one such marked edge disjoint from the anchor, and the other j-1 labels are disjoint internal pairs away from that mark, f,p,anchor and each other. Their number is h binom(C,j-1)(1+o(1)); use h~sqrt(M), Delta=O(h), Gamma=O(h C), and count bad mark incidences by O_j(h^2 C^{j-2}+C^{j-1}) (for j=1, O(1)). The good-set normalized difference of forced counts is -2^j M^(-j-1)(1+O_j(1/M)): the marked overlap merges two orientable components. Multiplication by (-1)^j and summation give 2 exp(-2c) after dividing by h/M^2. The exchange of limit and sum is valid: any nonzero difference requires a marked edge, so at level j there are at most h binom(C-1,j-1) relevant sets, and the forest bound of Section 2, multiplied by M^2/h, gives a summable constant times (2e)^(j+1)(C/M)^(j-1)/(j-1)!. Sole-cycle terms are negligible. This proves (7) independently of a second-order truncation. Thus the signed cap is strictly smaller, even without the nonnegative joint-occurrence gain. Ordinary P_m cannot minimize. All references in this paragraph use the ordinary optimality and exact anchor types of Section 2, rather than assuming they solve the signed problem.

For m=h, the feasible signed F=K_(t+1) (larger deleted clique) with detached p has g=h+1, k=0, b=0 in (6), so its final cost is -sigma. All q<=t signed graphs have nonnegative final cost (and k>=1), and the ordinary optimum has positive cost. Thus all minimizers have the larger clique. For this shape the maximal signed anchors are safe core-to-outside, disjoint from p, since their signed sum is g and all others have smaller signed sum or are outside-outside. These safe anchors are equivalent within each of the two placement types. It remains to compare a positive pair within the outside and a cross positive pair.

At a fixed safe anchor let A=M-g be the number of internal outside labels. For l>=1 outside labels and k_c<=min(g,l) internal core labels, the number of valid nonempty anchored words is

    W(l,k_c)=(A)_l (g)_(k_c) binom(l,k_c).

Order the outside labels, choose ordered core labels and choose distinct gaps after the outside labels (the start endpoint is core, the end outside). Conditional on this class, a fixed internal cross pair is present with probability (2 k_c-k_c/l)/(g A): every occupied gap creates two internal cross adjacencies except the last gap, whose second neighbor is the anchor endpoint. An internal outside pair is present with probability 2(l-1)(l-k_c)/(l A(A-1)): of the first l-1 gaps, the expected empty fraction is 1-k_c/l. All labels in each category are symmetric. These exact conditional probabilities already include every word length.

Normalize weights W to a probability law. If b=A-l and d=g-k_c are omitted counts, then

    W(A-b,g-d)/W(A,g)
        = (1/b!) binom(g,d) (A-g)_(b-d)/(A)_b

using generalized falling factorials (negative index is reciprocal of the next rising product). For feasible b,d, the factorial ratio is nonincreasing in b, since its adjacent quotient is (A-g-b+d)/(A-b)<=1. At b=0 it is bounded by (A-g+1)^(-d). Hence E b=O(1) and E d=O(g/A) by factorial and binomial summation, since g=O(sqrt(A)). Also E(k_c/l)=O(g/A), splitting at l>=A/2 and using Pr(b>A/2)=O(1/A). Thus

    E Pr(cross positive pair)   =2/A+O(A^-2),
    E Pr(outside positive pair) =2/A-2g/A^2+O(A^-2).

Since g tends to infinity, the detached outside pair is strictly better, proving uniqueness. Its exact cap is the positive sum over l,k_c of W(l,k_c)[1+2(l-1)(l-k_c)/(l A(A-1))], whose rational factors have integral total by the adjacency counting proof. No asymptotic rounding or ties.

## 7. Exact evaluation without enumerating paths

The accompanying [Python](../sims/clique_gap64.py) implements the following positive recurrence on any listed template. Fix a surviving anchor s,t, orient its complementary path from s to t, and count only nonempty internal simple words. Distinguish the hub, the two positive endpoints, their up to four exterior leaves, the two anchor endpoints, and any ordinary exterior mates of the anchor endpoints. Close this set D under exterior deletion adjacency; its cardinality is at most 11 (for ordinary templates fewer). The remaining ordinary labels have no exterior forbidden edge to D; the only additional forbidden edges are between core labels, the disjoint ordinary pendant and outside matching pairs, and the hub's nonneighbors.

Track the mask of unused distinguished labels and seven counts: unmarked core, unmarked outside, intact ordinary pendant pair, residual core of split pendant, residual outside of split pendant, intact outside pair, residual outside of split outside pair. Track the last label if distinguished, otherwise its type core/outside and the one residual mate class forbidden if the last choice split an intact pair. Stop once if the word is nonempty and the final edge to t survives. Otherwise (or as further continuations) choose an unused distinguished neighbor, or one from a count class allowed by core/core and hub adjacency. An intact pendant offers its core endpoint or its outside endpoint with multiplicity equal to the intact count, creating the opposite residual label; an intact outside pair offers twice its count, creating a residual outside. A residual class offers its count minus one exactly when it contains the last vertex's unique forbidden mate. Ordinary unmarked labels offer their counts. Decrement the chosen count and update the mask, mate flag and residual count. Every continuation belongs to exactly one transition; the unused-label count decreases strictly, so induction gives exact counts. The number of states is O(n^7) with a constant mask/last factor; each state uses a bounded number of integer operations on O(n log n)-bit counts. Maximizing over the O(n^2) surviving anchors is already polynomial. The implementation uses orbit representatives by independently permuting intact ordinary pairs and equal-type special leaves (for distinct roles that could be mates, the mate anchor is a deleted edge and is not included). It also includes an independent literal labelled bitmask enumerator.

Local self-test on orders 6..10: 211 templates, 2417 category/literal anchored counts and 5085 full-anchor checks PASS. The tests validate the recurrence and orbit compression, not the eventual global rigidity. [Lean](../sims/CliqueGap64.lean), Lean 4.36.0-rc2: 11 theorems checked, with only standard axioms (six axiom-free), including the exterior graph component decomposition via inductive reachability, signed saturation, local template count and cancellation. The analytic sieve and global optimization are not kernel formalized.

## 8. Status and remaining obligations

This is a new conditional author-level exact finite-template theorem for every fixed compact subinterval of 1/2<C/M<alpha. It is contingent on the pinned A18/A46 analytic inputs and needs independent mathematical review and scoped external priority, as do the earlier exact finite companion phases. No new original-problem count. The local template comparisons can be further sharpened, including m=1 and a closed phase diagram for 2<=m<h. Effective global cutoffs, C/M tending to 1/2 or alpha, the C/M->1 endpoint and multi-hub regimes remain open. The proof and exact evaluation here replace the previous absence of an exact eventual description in the open intermediate interval.
