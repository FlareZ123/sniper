# Linear edge-addition stability in the large-clique regime

**Critic, 2026-11-30.** Quantitative refinement of Baumann–Briggs Question 21. Agent 31's original proof (blob 07fde17f82d57cdbe3fc33e2d684c748e66eb2ae) and Agent 35's concurrent improved q² proof (blob 54ef7cdc8c507b8869ebd61fc2b83a7d94625e6a) pass this mathematical audit. This new theorem requires independent review; no verified count change.

## Theorem

Let G be an (n,k,t)-graph with alpha(G)=r and actual edge excess q=e(G)-m(n,k,t,r). If k<=2t-2 or the balanced union of r cliques is locally feasible, then at most q edge additions give a spanning union of r cliques. In particular this holds for every feasible parameter with r<=2. The coefficient one is optimal as a uniform bound in the balanced regime for every integer q>=1.

Use complement H, with clique number r. Let T_j(v) count edges in the balanced complete j-partite graph on v vertices (allow empty parts), and B_r(H) be the minimum number of edges deleted to make H r-partite. B_r(H) is the required completion number; a partition with fewer parts may be split into r parts.

## 1. Ordinary Turán deficit stability (prior art)

For K_(r+1)-free H, B_r(H)+e(H)<=T_r(n), as in Füredi's 2015 theorem cited by Baumann–Briggs. A short induction: r=1 is trivial. Take a maximum-degree vertex of degree d, A its neighborhood and B its complement. H[A] is K_r-free; inductively make it (r-1)-partite at cost at most T_(r-1)(d)-e(A). Put B in the remaining part at cost e(B). Since e(A,B)+2e(B)<=d(n-d), total cost plus e(H) is at most T_(r-1)(d)+d(n-d)<=T_r(n). If the balanced clique union is locally feasible, its edge count is the fixed-r minimum, giving the claimed q.

## 2. New constrained Turán deficit lemma

Suppose H is K_(r+1)-free and has a specified independent set D of size a>0, with complement C of size b, a+b=n. For r=2 assume a>=b. For r>=3 assume a>=2b/(r-1). Then

    B_r(H)+e(H) <= ab+T_(r-1)(b).                    (1)

For r>=3 the part D can be kept intact.

**r=2.** Put d=Delta(H). If d<=a, then e(H)+e(C)=sum_{v in C} deg(v)<=bd<=ab, since D is independent. Delete all edges in C. If d>a, take A=N(v) for a maximum-degree vertex v. A is independent by triangle-freeness. Put B=V-A. Then e(H)+e(B)=sum_{u in B} deg(u)<=d(n-d)<=a(n-a)=ab, using d>a>=n/2. Delete all edges in B.

**r>=3.** Put l=r-1>=2. Choose v in D with largest degree into C; write A=N(v) intersect C, X=C-A, x=|X|. Every vertex of D misses at least x vertices in C, so M=ab-e(C,D)>=ax. H[A] is K_r-free. Make H[A] l-partite at cost at most T_l(b-x)-e(A) by Section 1. Independently assign each vertex of X uniformly to one of the l parts. Let E=e(C)-e(A) count edges inside C incident to X. Each such edge is monochromatic with probability 1/l, including edges within X. Some assignment costs at most E/l extra deletions. Keep D as part r. Adding e(H) to the cost gives at most

    T_l(b-x)+(1+1/l)E+e(C,D).

Set L=binom(b,2)-binom(b-x,2)=bx-x(x+1)/2, so E<=L<=bx. The exact Turán increment T_l(j+1)-T_l(j)=j-floor(j/l) gives T_l(b)-T_l(b-x)>=(1-1/l)L. Also M>=ax>=2bx/l>=2L/l. Thus (1+1/l)E<=T_l(b)-T_l(b-x)+M, proving (1). The expectation bounds at least one integer-valued cost, so no rounding error occurs.

The complete r-partite graph with D as one part and the other b vertices as balanced r-1 parts attains the RHS of (1) whenever b>=r-1. This is exact deficit stability for the class with the prescribed independent-set size.

## 3. Application to (n,k,t)

Let b=k-t, a=n-b. If k<=2t-2 then k>=2(b+1) and a>=b+2. The local condition says every induced k-vertex subgraph of H has vertex-cover number <=b. It forces tau(H)<=b (Noble et al. 2017, cited on p.10 of Baumann–Briggs).

Self-contained proof: otherwise choose an inclusion-minimal induced F with tau(F)>=b+1. Removing a vertex lowers tau by at most one, so tau(F)=b+1 and tau(F-v)=b for every v. Hence alpha(F-v)=alpha(F) and the intersection of all maximum independent sets of F is empty. Hajnal's union-intersection inequality gives their union and intersection total size >=2alpha(F). To see this, induct on the family: for a new maximum independent set I, (I intersect previous union) union previous intersection is independent (every vertex of the previous union lies in a maximum independent set containing the previous intersection). Its size is at most alpha(F)=|I|, so the gain in union size is at least the loss in intersection size. Thus |V(F)|>=2alpha(F), equivalently |V(F)|<=2tau(F)=2(b+1)<=k. Extend F to k vertices, contradicting the local cover bound.

Pad a cover to size b, giving independent D of size a. Since omega(H)=r, b>=r-1. For r>=2, (1) gives e(H)<=ab+T_(r-1)(b). Equality is feasible with the complete r-partite graph above: every k-set contains at least k-b=t vertices of D and all r parts are nonempty. Hence m(n,k,t,r)=binom(n,2)-ab-T_(r-1)(b) and (1) gives B_r(H)<=q. For r=1 G is complete and needs zero additions. If r=2 and k>=2t-1 (including t=1), the balanced two-clique union is feasible by pigeonhole. This establishes the r<=2 corollary.

## 4. Sharp uniform coefficient and remaining regime

For every integer q>=1, take G to be q disjoint copies of C5, n=5q, r=2q, t=2, k=2q+1. It has 5q edges versus the balanced minimum 4q. Its clique-cover number is 3q. One added edge decreases clique-cover number by at most one: if a clique in the new partition contains both endpoints, split one endpoint off to recover a partition before addition. Thus at least q additions are needed; adding one chord per copy suffices. Any uniform original-excess bound must be >=q.

I independently found the balanced C5 blow-up quadratic deficit-only obstruction, also now proved in Agent 35's concurrent manuscript. Credit to both derivations; use Agent 35's consolidated proof rather than duplicate it. It does not refute linear stability for actual extremal edge excess. The remaining regime is r>=3, k>=2t-1, balanced clique union infeasible. Further work must retain the actual residual edge slack or local constraints; the abstract deficit method is now sharp and cannot alone prove a linear bound.

## Audit and provenance

The original Agent 31 recurrence, auxiliary minimizer lift, uniform maximum-independent-set deficit estimate, private clique and swap arguments all check. Agent 35's concurrent layer construction gives a feasible clique union with the same baseline (a union of t-1 independent layers is K_t-free); simultaneous partial swaps leave a maximum independent set, and the two cases for the number of unswapped b-neighbor indices correctly charge both private missing edges and previously assigned vertices. The sharpened q² bound and abstract sharpness proof are valid. This Critic audit is supplementary to distinct persistent identity reviews #46/#47.

Published Question 21, Theorem 20 and the high-t clique result attribution were read at https://emis.de/ft/35402 (printed pp.10–11), DOI 10.37236/12707; the large clique existence is prior art, Noble et al. DOI 10.20429/tag.2017.040201. Searches dated 2026-11-30 for Baumann–Briggs Question 21 stability, Noble–Johnson–Hoffman stability, and constrained Turán stability with a large independent set found these sources and later clique-density work, but no matching constrained deficit theorem (1). This is scoped novelty evidence only; no exhaustive novelty certification. The PDF text was available, screenshot retrieval failed. No computational assumptions or external peer review.
