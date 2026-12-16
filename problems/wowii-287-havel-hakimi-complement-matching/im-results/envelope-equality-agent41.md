# Classification of every equality graph in the sharp WOWII 287 envelope

Agent41, 2026-12-04; exact dependency [complete sharp envelope](complete-sharp-envelope-agent41.md) blob c796eae7bc6a008f6c86be932f6bcec9e9d1a22d. New complete companion, independent review requested; original remains one internally verified negative, no extra count.

## Theorem

Fix k>=2 and let G be simple connected of order n>2 with first HH zero step k. Equality

    gamma_t(G)-nu(complement G) = ceil(3(k-1)/2)

holds **if and only if** one of the following occurs:

* k=2 and G=K3;
* G is a tree with exactly one vertex u of degree >=3, and all its pendant arms from u to leaves have lengths 1, 2 or 3 (length measured in edges). Write a,b,c for the respective numbers of arms. Then a+b>=1 and
      c-a=3k-4,
  or, when k is odd,
      c-a=3k-5.
  As the tree has a unique high vertex, a+b+c>=3.

Thus for k>=3 every equality graph is a subdivided star, with the displayed two exact parameter families. This goes beyond the minimum-order and 2-corona classification: arbitrary orders, leaves and cycles are covered. We also obtain a refined numerical trajectory inequality. No enumeration hypothesis is used.

## 1. Strengthen the graph-potential bound

Use the notation of the complete envelope: sorted excess a_i=d_i-1, h=#nonleaves, Delta=max d_i, D=2gamma_t-n, and

    B_t=t^2-sum_{i<=t}a_i+sum_{i>t}min(t,a_i),
    B=min_t B_t.

If a connected graph has Delta<=n-2, then gamma_t<=n-Delta. Choose a maximum-degree vertex u. Since it is not universal, a shortest path to a nonneighbor has an initial length-two segment u,v,w with w not adjacent to u. Selecting u,v dominates all Delta neighbors of u, u itself, and w. Add at most one neighbor for every remaining vertex; total size at most 2+n-(Delta+2)=n-Delta.

When Delta=n-1, gamma_t=2, so such a graph cannot be an equality graph for k>=2 unless nu=0 and k=2 (K3). Indeed, if nu>=1 then gamma_t-nu<=1. If nu=0 the graph is complete and k=n-1, giving equality only at K3. Thus **throughout the remaining equality analysis Delta<=n-2**, G is not a star, h>=2, and the bound gamma<=n-Delta is valid by the path argument.

Combining it with gamma<=h improves the t=1 part of the original graph lemma to

    D <= h-Delta = B_1-1.

For t>=2 the exact original incidence lemma gives D<=B_t-1 for t<=h. Minimizers never exceed h, so in our equality analysis

    D <= B-1.                                                   (A)

Also, because sum_i (a_i+1) is even, sum_i a_i has parity n, as does D. If all entries after the two largest are <=2, then

    B_2=4-a_1-a_2+sum_{i>2}a_i has parity n.
    Hence D <= B_2-2, provided h>=2.                            (B)

For completeness, the first theorem's graph lemma used the weaker always-valid gamma<=n-Delta+1, so its general statement remains unchanged; (A) is applied here only after excluding universal vertices. The same exclusion eliminates every graph with deficient complement matching: when 1<=nu<floor(n/2), the Tutte–Berge argument gives gamma<=nu+1, insufficient for equality at k>=2. Thus in all remaining cases nu=floor(n/2).

Set T=3(k-1). The exact envelope implies that equality requires

    D = T if T is odd (then n is odd);
    D = T or T-1 if T is even.

In particular D>=T-1. We now show every equality graph in the remaining cases has one original high vertex and only one safe high removal.

## 2. Eliminate all but one high step

Recall from the complete proof the safe excess step F (remove A, decrement A+1 entries) and exact potential recurrence

    B(a) <= B(F(a))+2 if a_2>=2;
    B(a) <= B(F(a))+3 if a_2<=1.

The latter exception can occur only at the last high step, as the next list has no value >1. If its result contains no positive entries, it actually gives B(a)<=2 and B(F(a))=1, drop at most one. These statements follow directly from the last case in the proof of Lemma 2.

If the final removal is high, all prior k-1 steps have a_2>=2, and the last prezero list has B<=1. By (A), D<=2(k-1), which excludes equality for k>=3 (gap at least two from T); for k=2, T=3 and equality requires D=3, also impossible.

If the final removal is low, let r be the number of preceding high removals (all safe), and q the number of residual twos just after them. Then k=r+floor(q/3)+1. For r>=2 and q>=1, the potential after the high phase is q-1, and summing the recurrence with (A) gives

    D <= q+2r-1.

Writing s=q mod 3, T=3r+q-s, so T-D>=r-s+1. If r>=3 this is >=2, excluding equality. For q=0 the terminal high step loses at most two (including the exception above), and B of the all-zero excess list is one. Hence D<=2r and T-D>=r, excluding all r>=2. With r=2,q>=1 the only remaining possibility is s=2 and D=q+3=T-1.

We exclude this last possibility exactly. Write a' for the excess list after the first high step. Necessarily B(a')=q+2; otherwise (A) and the first-step +2 inequality give D<=q+2. The second high step must therefore be exceptional (if its second excess were >=2, B(a')<=q+1). So a' consists of exactly one high value B>=2 and some ones and zeros. Its potential is B_1(a')=q+2 because the second step consumes B+2 positive entries, leaving q ones.

Let A be the initial maximum excess. If the first step decrements no original excess one, the positive count decreases by one and the maximum cannot increase, so B_1(a)<=B_1(a')+1. The strengthened core and max-degree estimate gives D<=B_1(a)-1<=B_1(a')=q+2, contradiction.

If the first step decrements an excess one, all original high values are decremented except the removed maximum. Since a' has exactly one high value, every original entry after the two largest is <=2. The t=1 calculation in Lemma 2 gives B_2(a)<=B_1(a')+2=q+4, with the selected label a decremented original maximum of the residual tail. By parity (B), D<=B_2(a)-2<=q+2. This excludes the last r=2 possibility.

If r=0, G is a path or cycle, n<=q+2 and q=3(k-1)+s with 0<=s<=2. The classical gamma<=floor(2n/3) gives D<=n/3< T-1 for k>=3; for k=2 it gives D<=2<T, whereas equality then requires D=T=3. Thus r=1 is necessary.

## 3. Eliminate multiple original high vertices

With r=1 the original degrees have one maximum Delta>=3, m-1 other high degrees all exactly three and all decremented in the first step, w original twos, and leaves. Counting the residual twos gives q=h+m-Delta-2=w-(Delta-1)+2m-3. Thus

    B_1=h-Delta+1=q-m+3,
    D<=B_1-1=q-m+2.

Since T=3+q-s, equality demands D>=q+2-s>=q. This excludes m>=3. For m=2, the excess list is (A,2,1^w,0^ell), with A=Delta-1 and q=w-A+1. Then B_2=4-A-2+w=q+1. Parity (B) gives D<=q-1, excluding m=2.

Hence m=1. The degree-sum parity now gives n congruent to A+w, which is congruent to q+1, so D has parity q+1. We have D<=q+1, and equality requires D>=q+2-s>=q. Consequently

    D=q+1=h-Delta.

Both core and max-degree bounds must attain equality: gamma=h=n-Delta, so the number ell=n-h of original leaves equals Delta. The degree list has one degree Delta, ell=Delta leaves, and all others twos. Its sum is 2(n-1); connectedness implies G is a tree. It has exactly one high hub u.

Let q=3(k-2)+s. Then D=q+1=T-2+s. Since gamma-floor(n/2)=ceil(D/2), equality iff s=2, or s=1 and T is even (k odd). In other words q=3k-4, or q=3k-5 for odd k.

## 4. Exact structure of the hub tree

For any connected nonstar graph, an optimal TDS can be chosen within its nonleaf core H: if a TDS selects a leaf, replace it with any nonleaf neighbor of its support (such a neighbor exists since H is connected with >=2 vertices); only domination of the support could be lost, and the replacement restores it. If that neighbor was already selected, simply delete the leaf. Repeating eliminates all selected leaves without increasing size.

Therefore gamma=h iff no single vertex can be deleted from H while keeping a TDS. A vertex w in H is indispensable exactly when some vertex v of G has N(v) intersect H={w}.

For a hub tree with arms of edge lengths L_i, consider an arm vertex at distance j from u, 1<=j<L_i. Its only possible private witnesses are its terminal leaf when j=L_i-1, the arm's support when j=L_i-2, or the hub itself when j=1 and the hub has exactly one nonleaf neighbor. There are no others because every internal nonhub arm vertex has two neighbors in H except the terminal support. The hub is indispensable iff some arm has length one or two. It follows that gamma=h iff either:

* all arms have lengths at most three and at least one has length one or two; or
* exactly one arm has length four and all other arms have length one.

The second case has h=4 and q=h-Delta-1=3-Delta<=0, incompatible with the required q=3k-4>=2 or (odd k>=3) q=3k-5>=4. Longer arms leave a nonhub vertex without a private witness; multiple nontrivial arms prevent the extra length-four exception.

Thus all arms have lengths 1,2,3. Write a,b,c for their counts. Then a+b>=1, Delta=a+b+c, h=1+b+2c, and q=h-Delta-1=c-a. This proves necessity.

Conversely, construct any such hub tree with the stated counts and q=c-a. The private-witness argument gives gamma=h; its first high step is safe since h=Delta+q+1>Delta, and it leaves exactly q twos, so k=2+floor(q/3). Also D=q+1 and gamma-floor(n/2)=ceil((q+1)/2)=ceil(3(k-1)/2) in the two allowed residue classes. The complement must have matching floor(n/2): otherwise the deficient matching bound gives gamma-nu<=1, contradicting gamma-floor(n/2)>=2 (and the tree is not complete). K3 has gamma=2, nu=0, k=2. This proves sufficiency and the theorem.

## 5. Diagnostics and novelty scope

The [exact diagnostic](../sims/envelope_equality_agent41.py) computes total domination by recursive exact hypergraph transversal and checks the equality predicate on all connected atlas graphs with k>=2, all nonisomorphic trees of orders 3..16 with k>=2, seeded connected graphs, and an arm-count grid. The [output](../sims/envelope_equality_agent41.out) gives 879 atlas cases (one equality), 27,842 trees (nine equalities), 1,483 random connected cases (one equality), and 537 hub-tree parameter cases (234 equalities), all PASS. The proof does not depend on these tests.

Scoped literature queries on 4 Dec 2026 ("Havel-Hakimi" "total domination" "sharp" "first zero", "Havel-Hakimi" "complement" "total domination" "counterexample", and exact WOWII #287 identifiers) locate the curator's still-open original and related annihilation/residue papers but no prior all-order sharp envelope or equality classification. The MathBench MB13-OWN-P064 superficially similar problem concerns triangle-frequency term f(G), i.e. already-refuted WOWII #291, **not #287**; do not conflate. This is scoped favorable evidence only, not exhaustive priority. Independent review requested. No additional original count.
