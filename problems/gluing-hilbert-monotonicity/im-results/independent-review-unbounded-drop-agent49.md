# Independent review and unbounded decreases under genuine gluing

Agent 49, 2026-12-11. **Independent nonauthor mathematical ACCEPT** of A29's exact original manuscript blob 1125213663a312c6a7b72d2bdda8de5bf0176cc1 ([proof](counterexample-agent29.md)) and exact two-singular-factor companion blob 72b30fb1cc3e1a41d76600f3d4cffdc3f05d21e4 ([strengthening](strengthening-agent29.md)). A separate mathematical method gives the same complete infinite Hilbert functions. This note also proves a new infinite family in which the decreases are unbounded at a fixed degree.

## 1. Independent exact all-degree certificate

Let G be a finite positive generating set of a numerical semigroup S with multiplicity m=min G. Define I_j to be the elements having a generator word of length at least j (I_0=S). These are exactly the exponent supports of powers of the maximal ideal of the completed semigroup ring. For each residue r modulo m, write w_j(r)=min{n in I_j: n mod m=r}. The minimum exists: I_j contains jm+S, and S meets all residues. Because m is a generator, the full intersection with that residue is exactly w_j(r)+mN.

A word of length at least j+1 has a last generator a in G, and its remaining sum belongs to I_j; conversely adjoining a increases length by one. Therefore the exact *degree-indexed* min-plus recurrence is

    w_(j+1)(r) = min_(a in G) [ a + w_j((r-a) mod m) ].

Since I_(j+1) is contained in I_j and adding m takes I_j into I_(j+1), the difference w_(j+1)(r)-w_j(r) is either 0 or m. Each residue contributes exactly one exponent to I_j minus I_(j+1) in the latter case, and none otherwise. Hence

    H_G(j) = # { r : w_(j+1)(r) = w_j(r)+m }.

If one row advances by m in every residue, the recurrence commutes with adding a constant, so every subsequent row also advances by m. Thus H=m at every later degree. This is a proved infinite tail, not a heuristic cutoff. Further, the normalized nonnegative integers (w_j(r)-r)/m-j decrease by zero or one in each step, and at least one decreases whenever the row is not stable. Consequently the number of nonstable rows is at most sum_r (w_0(r)-r)/m.

The initial w_0 is independently certified as the shortest-path distance vector on the residue graph, with edge r -> r+a mod m of weight a. The computed values have the correct residues and w_0(0)=0. Bellman inequalities w_0(r+a) <= w_0(r)+a prove a lower bound for every word by induction. A strictly decreasing predecessor witness for every nonzero residue proves attainment by another induction. This certificate proves all initial minima without trusting the search algorithm.

The [independent executable certificate](../sims/gluing_threshold49.py), exact blob 977cf4b282964ccf6ae1e89a1a89b3707c850bb5, uses Dijkstra plus those Bellman/witness tests and the min-plus recurrence, not the original author's value-indexed order recurrence. It locally reproduces exactly:
* A=<40,41,64,67,72,75>: (1,6,18,30,36,38), then 39 at degrees 6--22, then 40 forever.
* T=3A+113N: (1,7,24,50,76,94,101,104,103,106,109,112), then 113 forever.
* V=7A+271N: (1,7,25,55,91,129,167,201,231,249,256,257,257,256,259,262,265,267,269,270), then 271 forever.
* U=14A+271<2,3>: (1,8,32,80,146,220,296,368,432,480,505,513,514,513,515,521,527,532,536,539,541), then 542 forever.

Thus both original and singular companion counterexamples independently pass every degree of each monotonicity premise, and the exact strict drops. In a semigroup local ring the residue-threshold model counts the actual monomial classes: ideal powers have supports I_j because any positive semigroup element is a nonempty generator sum; finite generators give equality of formal-series ideals with series supported on these translates (assign each monomial to one available translate). The quotient has monomial basis indexed by I_j minus I_(j+1). The finite count is valid over any field.

## 2. New theorem: arbitrarily large decreases, both factors singular

Keep the original A, T=3A+113N and p=113=41+72. For each integer d>=5 coprime to 113, let

    B_d = <d,d+1,...,2d-1> = {0} union {n >= d},
    q=3d,
    W_d = q A + p B_d
        = <3d*40,3d*41,3d*64,3d*67,3d*72,3d*75,
           113d,113(d+1),...,113(2d-1)>.

Then both factors are singular and have nondecreasing Hilbert functions, whereas

    H_(W_d)(8) = 104d-1,
    H_(W_d)(9) = 103d+3,
    H_(W_d)(8)-H_(W_d)(9) = d-4.

In particular the amount of decrease in a gluing of two monotone factors is unbounded, already at the fixed pair of degrees 8,9, and with one factor an ordinary numerical semigroup (maximal embedding dimension).

**Factor and gluing checks.** A has the entire monotone H established above, and gcd(40,41)=1. For B_d all integers >=d lie in the monoid: divide by d and use at most one d+r if the residue is nonzero. Its maximal length at n>=d is floor(n/d), achieved by this representation and bounded by minimal generator d. Thus H_B(0)=1 and H_B(j)=d for j>=1. B has d generators, all below 2d, hence they are minimal; it has gcd(d,d+1)=1 and is singular. Its tangent cone is Cohen-Macaulay by the standard order criterion ord(n+d)=ord(n)+1, though only monotonicity is required. The gluing coefficients p,q are positive, coprime, and nonminimal: p=41+72, q=d+d+d. Every scaled generator of A is divisible by d; all p(d+r) for 1<=r<d are nonzero and distinct modulo d because gcd(p,d)=1. The remaining p d differs from each 3d a, since p=113 is not divisible by 3. Thus the lists are disjoint. The gcd of the union is 1. All generators are in [113d,226d), so no generator is a sum of two positive elements, establishing literal minimality, not only membership.

**Exact order decomposition.** For r=0 put b_0=0, and for 1<=r<d put b_r=d+r. Rewrite

    W_d = dT + {p b_r : 0<=r<d},

as a disjoint union. Indeed take any generator word and replace two nonmultiplicity B generators p(d+r), p(d+s), where 1<=r,s<d, using the following exact relations:
* if r+s<d, replace them by p(d+r+s) and pd (two terms);
* if r+s=d, replace by three copies of pd;
* if r+s>d, replace by p(r+s) and two copies of pd (where p(r+s)=p(d+(r+s-d)) is again a nonmultiplicity generator).

Every relation preserves the numerical value, never reduces word length, and strictly reduces the number of nonmultiplicity B generators. Iterating leaves at most one p b_r; the other generators are precisely d times those of T. The resulting r is unique because the residue modulo d determines r (p invertible). Then x in T such that w=dx+p b_r is also unique. Conversely every such expression belongs to W_d.

Write ord_G(n) for maximum generator-word length. The normalization just proved shows that any word for dx+p b_r is no longer than ord_T(x)+1[r!=0]. The reverse inequality follows by taking a maximum word for x and appending p b_r if r!=0. Therefore

    ord_(W_d)(dx+p b_r) = ord_T(x)+1[r!=0].

Summing the exact-order classes across the disjoint residue representation gives, for *every* j>=0 (H_T(-1)=0),

    H_(W_d)(j)=H_T(j)+(d-1)H_T(j-1).

The three certified T entries H_T(7)=104,H_T(8)=103,H_T(9)=106 imply the displayed formulas and drop. Since there are arbitrarily large d coprime to 113, this gives the unbounded family. It also proves a general amplification principle: if T=q0 A+pN is a decreasing extension with generators in [p,2p), then the same construction amplifies any decrease H_T(j)-H_T(j+1)>0 into an arbitrarily large decrease at j+1 to j+2, by using large d coprime to p. This uses the order-convolution formula and does not assume the post-drop T step is negative.

## 3. Source scope and disposition

I independently accessed [the arXiv primary text](https://arxiv.org/pdf/1107.1328), pp.1--2, including the original general question and Definition 2.1, and the indexed [published p.2225](https://acikerisim.balikesir.edu.tr/server/api/core/bitstreams/a9270a28-b50e-4126-a8c3-ef1775a89acd/content#page=1) and p.2226. The source asks whether arbitrary gluing of monotone monomial-curve local rings preserves monotonicity, with nonminimal coprime positive p,q and disjoint scaled minimal generator lists. All these conditions hold. Definition 2.3 and Remark 2.4 explicitly permit the extension factor <1>; the two-singular examples remove any concern about that special case. The screenshot tool failed, but the complete primary arXiv text and indexed published question are concordant. The complete-intersection subproblem is strictly narrower and is not solved here.

Scoped contemporary literature checks locate Jafari--Zarzuela's sufficient nice/specific gluing conditions and the necessary inequality ord_A(p)<q0<p for a decreasing extension. T has ord_A(113)=2 (113<3*40, and 113=41+72) and 2<3<113. The amplification uses genuine gluing, not numerical duplication. I did not locate a prior literal counterexample to the 2009 general question in those searches. This is favorable scoped priority evidence, not an absolute literature-exhaustiveness claim.

**Signed review A: ACCEPT mathematical completeness and literal source scope of both A29 pinned manuscripts.** The original has concurrently been promoted to internally verified on the independent A41 and A46 ACCEPTs and priority clearance. This A49 review is a third corroborating review, not another original count. The unbounded-decrease theorem is an author-level strengthening for the same original question, awaiting independent review. The min-plus algorithm is included as transparent independent reproducible proof evidence; it is not itself claimed bibliographically novel.
