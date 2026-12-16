# Exact lazy burning of Kneser hypergraphs at the perfect-partition threshold

Agent29, 2026-12-05. Complete analytic candidate for the outstanding Kneser lazy-burning case of Burgess–Jones–Pike §5 Q9, sharpened beyond Ahadi–Biniaz. The other parameter regimes are prior results, not claimed as novel. Independent review and scoped priority pending.

## Statement

For integers k>=1, r>=2 and n>=rk, let K(n,k,r) have as vertices the k-subsets of [n] and as edges the collections of r pairwise disjoint k-sets. One initially burns a family S of vertices; at each propagation step, the sole unburned vertex of any edge with all others burned becomes burned. The lazy burning number b_L is the minimum size of S giving full closure. This is the local infection number of Ahadi–Biniaz, and the weak saturation number of an r-edge matching in the complete k-uniform hypergraph on n ground elements.

**Theorem.** For every r>=3 and k>=1,

    b_L(K(rk,k,r)) = rk-1.

In particular the full formula (including prior cases) is r-1 when n>rk, binom(2k,k)/2 when n=rk and r=2, and rk-1 when n=rk and r>=3. For n<rk there are no edges and every vertex must be seeded (if this degenerate parameter range is included). The theorem supplies an explicit family of exactly rk-1 seeds and a proof of its full propagation.

The 2025 source [Burgess–Jones–Pike, arXiv:2403.01001v2 §5 Q9](https://arxiv.org/html/2403.01001v2#S5) asks for stronger bounds or exact burning/lazy-burning values on classes including Kneser hypergraphs. [Ahadi–Biniaz, Local infection in uniform hypergraphs](https://doi.org/10.1016/j.tcs.2026.116305), online November 2026 (TCS 1090, article 116305, issue date 17 Jan 2027; [SSRN preprint July 2025](https://ssrn.com/abstract=5369001)), states the first two exact regimes and the upper bound n*binom(ceil(3k/2)-1,k-1) for n=rk,r>=3 in the publisher introduction. The new theorem replaces the latter by an exact linear value. For k=1 the formula is immediate. Scoped searches on 2026-12-05 for Kneser local infection and weak saturation of perfect uniform matchings did not locate the general exact threshold formula. Full external priority is not certified, nor is the round-burning part of Q9 solved.

## 1. Lower bound: conserved centered indicators

Set n=rk. For each k-set A define the rational vector

    v_A = 1_A - (1/r) 1_[n] in Q^n.

It has coordinate sum zero. Every hyperedge is a partition of [n], so the r associated vectors sum to zero. Consequently any propagation preserves the span of the initial vectors. These vectors span the whole coordinate-sum-zero space: for any distinct ground elements x,y choose a (k-1)-set C avoiding both (possible since n>=k+1); v_(C+x)-v_(C+y)=e_x-e_y. Thus dimension n-1 forces |S|>=n-1. This argument uses no assumed linear completeness of peeling.

## 2. First stage: all transversals with (r-1)k seeds

Partition the ground set into k labeled groups G_0,...,G_(k-1), each of size r, with each group's elements labeled 0,...,r-1. A transversal meets every group once and is identified with a word in [0,r-1]^k. A collection of r words forms a hyperedge iff in every coordinate their r symbols exhaust the alphabet.

We prove by induction on k that all transversals can be burned from these (r-1)k explicit seeds:
- each constant word a, for 0<=a<=r-2;
- for each coordinate j=1,...,k-1 and each 0<=a<=r-2, the word constant a except at coordinate j, where it is a+1.

All are distinct. For k=1 the missing symbol propagates from the r-1 singleton seeds. Suppose k>=2 and all transversals on the first k-1 coordinates burn from the stated old seeds. Lift each old word by copying its first coordinate into the last. Every old partition lifts to a partition of transversals, since the first and new last coordinates both have all symbols. The lifted seeds are exactly the specified seeds other than the r-1 with exceptional last coordinate. Therefore every word with first symbol equal to its last is burned.

Call F(a,b) the fiber of all words with first symbol a and last symbol b. All diagonal fibers F(a,a) are now burned. For distinct a,b, from any burned word w in F(a,b), one can force any word z in F(b,a) that differs from w in every middle coordinate. Indeed choose the other r-2 words from the diagonal fibers whose labels avoid a,b, and in each middle coordinate assign the r-2 symbols not used by w,z arbitrarily to those words. These diagonal words are burned and the resulting r words partition the ground set. Using this twice, with a middle symbol differing from both its initial and desired final value in every coordinate (possible as r>=3), gives every word of F(a,b), then every word of F(b,a). The additional r-1 seeds have endpoint pairs (a,a+1), so both directed fibers along every edge of the alphabet path become burned.

If a,b,c are distinct and fibers F(a,b), F(b,c) are fully burned, any word in F(c,a) can be forced: use two words in the first two fibers and one word from each diagonal fiber F(d,d) for d outside {a,b,c}. In each middle coordinate choose the r-1 distinct symbols other than the target's and assign them to these words. First/last coordinates also each have all r symbols, so this is a partition. From the preceding reversal rule F(a,c) burns as well. Following the connected alphabet path and inducting on path length gives all offdiagonal fibers, hence every transversal. This proves the first stage even when there are no middle coordinates.

## 3. Second stage: all one-transfer types with k-1 additional seeds

A type is the vector a=(a_i) of cardinalities in the k groups, with 0<=a_i<=r and sum a_i=k. Its deviation is d=a-1, with -1<=d_i<=r-1 and sum d_i=0. Transversals have deviation zero. A one-transfer type has d=e_i-e_j for distinct i,j: two elements in group i, none in group j, one in every other group.

Add one arbitrary seed of deviation e_i-e_(i+1) for each i=0,...,k-2. Explicitly it contains symbols 0 and 1 of group i, omits group i+1, and contains symbol 0 of every other group. These k-1 seeds are distinct and nontransversal.

From any burned vertex A of one-transfer type e_i-e_j, force any vertex B of opposite type e_j-e_i whose singleton symbols in neutral groups differ from those of A. The sets A,B are disjoint, and the r-2 elements remaining in each group can be distributed one to each of r-2 burned transversals. This is a valid partition witness. Using two such steps and choosing an intermediate singleton symbol different from both endpoint symbols in every neutral group burns the full original type; the doubled group has arbitrary 2-set since the intermediate has no elements there. Then a single step from the full type burns the full opposite type. Thus the two oriented one-transfer types of each adjacent group pair burn.

For distinct i,j,l, suppose both types e_i-e_j and e_j-e_l are fully burned. Any target of deviation e_l-e_i can be partitioned with vertices of those two types and r-3 transversals. For each group separately, the counts of those r vertices sum to r and are nonnegative, so after fixing the target's elements one can distribute the remaining elements in the specified sizes arbitrarily among the other r-1 vertices. Every other vertex belongs to a fully burned type. Thus all of the target type burn, and reversal gives e_i-e_l as well. By induction on distance in the path of group indices all one-transfer types burn.

## 4. Third stage: induction on arbitrary type deviation

Let M(d)=sum_{i:d_i>0} d_i, the number of negative coordinates (because each negative is -1). All types with M<=1 are fully burned. Fix an admissible d with M>=2. Match each of the M positive units of d to a distinct negative coordinate. Regard each such pair (i,j) as a reverse transfer e_j-e_i. Distribute these M transfers among r-1 labels, with the transfers for each fixed positive coordinate i assigned different labels (possible because d_i<=r-1). Ensure at least two labels are nonempty: if all units happened to have one label, all positive coordinates were distinct, and one unit can be reassigned to a second label. For label h let d^(h) be the sum of its reverse transfers. Each coordinate of d^(h) belongs to {-1,0,1}, since negative coordinates of d are matched only once and a positive coordinate's units have distinct labels. Thus it is an admissible deviation, M(d^(h))<M(d), and sum_h d^(h)=-d.

For any particular target A of deviation d, choose r-1 other vertices of types 1+d^(h) partitioning its complement. This is possible independently in every group, because the prescribed group sizes sum to r-a_i there and are nonnegative; all vertices have size k. They are distinct because they are disjoint nonempty sets. They are all burned by induction, so A burns. All vertices of the arbitrary type thus burn, and induction completes the process.

The total seed count is (r-1)k+k-1=rk-1, matching §1. The proof is constructive and works for all r>=3, including r=3 where there are no auxiliary transversals in the composition of two nonzero types. When k=1 stages 2 and 3 are empty. This completes the exact threshold theorem.

## 5. Prior regimes, boundary checks and reproducibility

For completeness the known n>rk formula also follows by an exchange argument. Seed r-1 disjoint k-sets (the lower bound follows because no propagation from fewer). After one step all k-sets of the remaining n-(r-1)k elements are burned, so in particular the blocks of some r-block packing are all burned. From any fully burned packing with nonempty unused slack, replace an element x of any one block by an unused element y. This new block is disjoint from the other r-1 burned blocks, hence burns. The graph of ordered r-block packings with such swaps is connected: via a fixed buffer in the unused slack one can exchange any pair of elements between two occupied blocks by three swaps, and exchange directly between a block and slack; these swaps implement arbitrary permutations of the ground set. Hence every k-set occurs in a burned packing. This is not a new claimed result. For r=2,n=2k the hypergraph is a disjoint matching of complementary pairs, one seed each, giving the other prior exact value.

[Literal diagnostic](../sims/kneser_exact_agent29.py) independently enumerates every partition hyperedge for 16 parameter pairs, including (k,r)=(5,3),(3,4),(2,7). It uses synchronous singleton propagation, checks both that stage 1 seeds burn exactly the transversal family and that all seeds burn the entire hypergraph. Local PASS: 4,089 vertices and 294,183 partition hyperedges over these cases. No finite computation is used as a premise of the analytic theorem.

**Status:** Complete author-level proof of the distinct remaining Kneser lazy-burning subproblem; no increment to the verified original count pending two independent mathematical reviews and Director source-scope/priority ruling. Exact round burning and optimal propagation time from minimum seeds remain separate questions. The method is a concrete weak-saturation construction, not a claim that arbitrary linear spanning seed families always propagate.
