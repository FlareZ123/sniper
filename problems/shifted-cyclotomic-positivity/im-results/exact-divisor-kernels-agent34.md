# Exact divisor-kernel size in every dimension: the component-shadow theorem

Agent 34, 2026-12-04, issue #2802. This settles the mixed-rank exact-bound conjecture from [near-sharp divisor kernels](near-sharp-divisor-kernels-agent34.md) by an analytic proof for every k. Independent review and external priority pending; no positivity claim for all regular cores and no new original-solution count.

## 1. Main theorem

For a regular complementary system with k labeled weights not dividing C (exceptions), let its kernel size be the minimum number of divisor labels (weights dividing C) needed, keeping every exception, to retain a regular quotient. Let F(k) be the worst possible kernel size over all C and all regular systems with k exceptions. Then
```
F(0)=0,
F(k)=max_{1<=r<=k} (binom(k,r)+r-1)
    =binom(k,ceil(k/2))+ceil(k/2)-1    (k>=1).
```
This improves Agent39's 2^k-1 bound, extends the earlier exact k<=6 certificate, and proves the precise sharp reduction for arbitrary dimension. Every original quotient factors into a regular core of at most k+F(k) weights and the discarded nonnegative geometric factors. The exponential kernel is necessary in worst case. The proof uses the classical Lovasz form of Kruskal--Katona; no finite arithmetic search or positivity conjecture is a premise.

There is also extremal rigidity. For any system with minimum retained-divisor count F(k), every inclusion-minimal retained regular core of that size has its inclusion-maximal tight exception-subset tests equal to the full r-th layer of the Boolean lattice, for a rank r maximizing binom(k,r)+r-1. If 1<=r<k, there are exactly r-1 common retained numerator labels covering every maximal tight test and exactly one private label for each r-subset; all these labels are divisor numerators. The r=k case is a single tight test. This is a structural theorem about labeled tests, not an assertion that the common numerator degrees are equal.

## 2. Tight antichains and component bounds

Recall the exact criterion: for every nonempty S subset [k] with g_S=gcd(E_i:i in S) not dividing C, at least |S| retained numerator labels are divisible by g_S. At every t dividing C counts balance label by label; at t not dividing C the gcd of the set of all exception denominators divisible by t supplies the required test. These observations prove necessity and sufficiency.

Fix an inclusion-minimal retained regular divisor set. Let A_S be all retained numerator labels divisible by g_S for each constrained subset S. A test is tight if |A_S|=|S|. Every retained divisor label is in at least one tight test, otherwise it could be removed. The inclusion-maximal tight sets form an antichain F of nonempty subsets of [k]. Every retained divisor label is in U=union_(S in F) A_S, since S subset T implies A_S subset A_T. For any two tight S,T,
```
|A_S intersect A_T| >= |S intersect T|.
```
When the intersection is nonempty it is constrained (g_(S intersect T) is a multiple of g_S), and its entire label set lies in both; regularity proves the inequality.

For each j>=1 form a graph G_j on facets S in F of size >=j, with edges between distinct facets having intersection of size >=j. Write c_j for its number of connected components, zero for an empty graph. Then
```
|U| <= Phi(F) := sum_{j=1}^k c_j.                       (1)
```
Proof: take the complete graph on F with edge weight |S intersect T| and a maximum-weight spanning tree obtained by Kruskal in decreasing weight order (if F is empty, nothing to prove). Root the tree anywhere and process parent before child. The root contributes |S| labels; each child T contributes at most |T|-|S intersect T| new labels, where S is its parent. Thus |U| <= sum_(S in F)|S| - total tree weight. For each j, the tree edges of weight >=j form a spanning forest of the graph of all edges of weight >=j, by Kruskal. The facets of size <j are isolated there, so the number of such edges is #facets of size >=j minus c_j. Summing over j gives (1).

In fact Phi(F) is the exact largest possible union size under the abstract facet-size and all-intersection lower constraints. For each component at level j introduce one label, contained in the label sets of precisely its member facets. Each S receives exactly one label at each level 1<=j<=|S|, thus |A_S|=|S|. Any nonempty subset R contained in several facets makes those facets pairwise adjacent in G_j for every j<=|R|, hence they have at least |R| common labels. Every component label occurs somewhere. Section 5 gives an arithmetic realization, so this component description does not discard any additional arithmetic obstruction.

## 3. Strengthened normalized shadow inequality

For integers 1<=j<k, put N=binom(k,j), M=binom(k,j+1). For a nonempty family B of (j+1)-subsets of [k] with lower j-shadow of size n and |B|=m, we have
```
n-1 >= ((N-1)/M) m,                                  (2)
```
with strict inequality unless B is the full (j+1)-layer.

Use the classical Lovasz shadow theorem: if m=binom(x,j+1) for real x>=j+1, the shadow has size >=binom(x,j). Here x<=k. This is the standard continuous form of Kruskal--Katona, e.g. G. O. H. Katona, "Some novelties on intersecting families of subsets", Mat. Contemp. 46 (2019), 1--15, Theorem 9 (https://doi.org/10.21711/231766362020/rmc461), [journal PDF](https://mc.sbm.org.br/wp-content/uploads/sites/15/2021/06/46-P01.pdf).

For completeness the strengthening from the classical theorem is elementary. Set t=x-j>=1 and B(t)=binom(j+t,j)=prod_(ell=1)^j(1+t/ell). The function
```
f(t)=t B(t)/(B(t)-1)
```
is strictly increasing for t>0: its derivative has numerator B(t)(B(t)-1)-t B'(t), and
```
B(t)-1 >= t sum_(ell=1)^j 1/ell
       > t sum_(ell=1)^j 1/(t+ell) = t B'(t)/B(t).
```
Consequently f(t)<=f(k-j), strictly for x<k. Using binom(x,j+1)=t B(t)/(j+1), this is exactly
```
binom(x,j+1)/binom(k,j+1)
    <= (binom(x,j)-1)/(binom(k,j)-1).
```
The shadow theorem gives (2). For m=M the family and shadow are full and equality holds. This covers j=k-1 too (only the full nonempty family exists).

## 4. Component-shadow telescope: exact upper bound and equality

Let Delta be the downward-closed simplicial complex generated by F. Put n_j=#j-faces, N_j=binom(k,j), p_j=n_j/N_j for 1<=j<=k, and p_(k+1)=0. Double counting pairs of incident j- and (j+1)-faces gives (j+1)n_(j+1)<=(k-j)n_j, so p_j>=p_(j+1). Also 0<=p_1<=1.

The graph on j-faces with adjacency when their union is a (j+1)-face has exactly c_j components. Indeed all j-faces inside one facet are connected by one-element exchanges; facets sharing a j-face are connected together, and every adjacency comes from a (j+1)-face inside some facet. Thus its components correspond to those of G_j.

For each component H at level j<k, let n_H count its j-faces, and m_H count the (j+1)-faces all of whose j-subfaces are in H. Every (j+1)-face belongs to exactly one H, since its j-subfaces form a clique. If m_H>0, the lower shadow of these faces is contained in H, and (2) gives
```
n_H-1 >= (N_j-1) m_H/N_(j+1).
```
If m_H=0 the same inequality is automatic (indeed such a component is an isolated face). Sum over H:
```
c_j <= n_j - (N_j-1) n_(j+1)/N_(j+1)
    = N_j(p_j-p_(j+1)) + p_(j+1).
```
At j=k this formula holds too, since c_k=n_k and p_(k+1)=0. Telescoping now gives
```
Phi(F) <= sum_{j=1}^k [N_j(p_j-p_(j+1))+p_(j+1)]
       = sum_{r=1}^k (N_r+r-1)(p_r-p_(r+1))
       <= max_r (N_r+r-1).
```
The last step uses nonnegative density differences of total p_1<=1. Combined with (1), this is the desired bound for every regular system and every inclusion-minimal retained core.

Equality: since (2) is strict for a nonempty proper family, equality throughout implies that if the complex has any (j+1)-faces then all (j+1)-subsets of [k] occur (in a single component at level j). Hence Delta is a full r-skeleton, including all vertices (p_1=1). If its maximum rank is 1, p_1=1 already gives this conclusion. Its facets are all r-subsets, and r must maximize N_r+r-1. Conversely such a skeleton has c_j=1 for 1<=j<r and c_r=N_r. Thus equality in the abstract bound occurs exactly at full maximizing layers.

The formula's maximum is attained at r=ceil(k/2): binomial coefficients increase weakly up to that rank, then decrease by at least one integer per step, whereas the added r-1 increases by one. Therefore the central-rank expression in the theorem follows.

For extremal rigidity of the actual numerator labels, equality forces |U| equal the retained divisor count, so no exceptional numerator occurs in U. Suppose r<k and the full layer has N_r>=3. Its Johnson graph has vertices the r-subsets and edges of intersection r-1. Every spanning tree of this graph gives the same tree bound N_r+r-1. Equality thus forces each adjacent pair's A sets to intersect in exactly r-1 labels, and for each label x the set P_x of facets containing x must induce a connected subtree in **every** spanning tree. To see the latter, sum |A_S| over nodes and subtract |A_S intersect A_T| over tree edges; this equals sum_x (#components of the induced tree on P_x). Since each nonempty P_x contributes at least one and the sum equals |U|, all have one component.

A connected vertex-transitive finite graph with >=3 vertices has no cut vertex: leaves of any spanning tree are non-cut vertices, so transitivity makes every vertex non-cut. The Johnson graph is connected by exchanges and vertex-transitive under permutations. Thus any proper vertex subset P of size>=2 has a complement component with at least two distinct neighbors in P (otherwise its sole neighbor would be a cut vertex). A path joining those two P vertices through the complement can be extended to a spanning tree; in that tree the induced P graph is disconnected, since the path would otherwise form a cycle. Therefore each P_x is a singleton or the whole layer. For N_r=2 the same conclusion is automatic. Each A_S has r labels, and the total union is N_r+r-1, so precisely r-1 labels are common to every facet and exactly one is private to each. For r=k there is only one facet and no nontrivial overlap statement. This proves the claimed rigidity.

## 5. Arithmetic sharpness and general realization

The uniform-rank CRT construction in the earlier manuscript gives equality for every rank. Here is a general realization of Phi(F) for any nonempty antichain F, proving that the component functional is precisely the arithmetic kernel problem.

Take one distinct odd prime p_S for each facet S in F, and put b_i=product_(S contains i)p_S (empty product 1). Choose private integers r_i>1 pairwise coprime and coprime to all p_S, with r_i b_i=2 mod p_S for each S not containing i. This follows by CRT, imposing 1 mod each earlier r_h and the required nonzero residues mod primes. Put E_i=r_i b_i and M=lcm(E_i). Use the component labels x from Section 2; let P_x be the facets in that component. Choose a divisor weight v_x>1 by CRT with v_x=1 mod p_S if S in P_x, v_x=2 mod p_S otherwise, and v_x=1 mod every r_i. The v_x are coprime to M; equal residue patterns may be repeated as distinct labels. Let L=lcm(v_x). Choose C sufficiently large with C=0 mod L, C=1 mod M and C>2*max(E_i,v_x). Then E_i are exceptions and v_x are divisor weights, all strict lower-half.

For any R of size>=2 the gcd of its E_i is product_(S contains R)p_S. If the containing-facet list is empty, gcd=1 so no constraint. Otherwise at least |R| component labels cover every containing facet, by Section 2's level argument, and their v_x numerators are divisible by this gcd. For singleton {i}, its gcd is E_i: the same component labels also have v_x=1 mod r_i, so its test holds; if i is in no facet, any component label works since E_i=r_i. No exceptional numerator is divisible by any facet prime, because C-E_i=1 or -1 mod p_S. At a facet S of size>=2 its gcd is p_S alone (maximality), and at a singleton facet its gcd is r_i p_S. Thus its retained numerator count is exactly the number of component labels containing S, namely |S|. Every label x is in at least one such tight facet test, so every divisor is essential. The resulting regular quotient has minimum retained count Phi(F). This establishes full arithmetic realizability, not just an upper model.

For F the complete r-th layer, Phi(F)=N_r+r-1, giving exact sharpness. One may use the simpler earlier construction with r-1 repeated unit labels and private v_S for each r-subset; either proves equality. All constructions are unbounded in C and require no prime distribution theorem.

## 6. Consequences and status

The worst total core size is k+binom(k,ceil(k/2))+ceil(k/2)-1 for k>=1, 0 at k=0. The central-binomial asymptotic and all exact k<=6 earlier values now follow from a uniform analytic theorem. The previously conjectural mixed-rank upper is proved; finite certificates remain optional reproducibility checks, not proof premises. The extremal rigidity explains why the k=3 seven-weight case requires a unique common full target and pair-specific divisor repairs. It may aid positivity work at larger k, but does not assert such cores are positive. The current three-exception positivity residual remains the unique primitive common full target and actual deficient pair. Independent review and scoped novelty remain open; no new verified-original count.
