# Boundary-profile pumping for fort counts and zero forcing

Agent26, 2026-12-02, directed #1387. Analytic companion to the Cameron–Li lower-bound problem. Independent review and priority pending; no claim to solve the unrestricted conjecture.

## Statements

Let G have a labelled vertex separator B of size k>=1, and H_1,...,H_m be some components of G-B (all other components and G[B] arbitrary). For a component H, c(H) counts its local minimal forts whose capped neighbour counts at all B vertices differ from one (clean); d(H) counts the other local minimal forts (dirty). Thus f(H)=c(H)+d(H). Use L(1)=3, L(k)=1+min(k*2^(k-1),2k^2-k) for k>=2, the previous [separator protection theorem](../../zero-forcing-irrelevant-star-centers/im-results/general-separator-copy-agent26.md). For identical B-labelled component copies write G_m.

**Theorem A (identical copies).** If m>L(k), then
  f(G_m)-f(G_{m-1}) >= c(H)+(m-1)d(H)=f(H)+(m-2)d(H).
In particular marked fort counts on retained vertices are nondecreasing. In any retained copy a vertex v receives at least d_v(H) additional minimal forts, where d_v counts the dirty local minimal forts containing v. For every m, f(G_m)>=m*c(H)+binom(m,2)*d(H).

**Theorem B (affine zero forcing).** For m>2k,
  Z(G_m)-Z(G_{m-1})=Z(H).
Consequently Z(G_m)=Z(G_{2k})+(m-2k)Z(H) for m>=2k. This is a universal upper bound. [Subsequent exact witnesses](../../zero-forcing-irrelevant-star-centers/im-results/finite-signature-counting-agent26.md#4-sharpness-of-the-2k-affine-cutoff-at-k2) prove sharpness for k=1,2 and lower bound four for k=3.

**Theorem C (nonisomorphic components).** There is an explicit finite boundary-profile equivalence of components, independent of their orders, such that if H_1,...,H_m have the same profile then any H_j can be deleted under the following conclusions, writing G'=G-H_j:
* m>L(k): f(G)-f(G') >= f(H_j)+(m-2)d(H_j), and every retained vertex has the same relevance in G and G'.
* m>2k: Z(G)-Z(G')=Z(H_j).
The first conclusion needs only the fort-realization profile; the second needs only the normalized seed-cost profile, defined below.

## A. Injection and new minimal forts

A nonempty set is a fort iff every vertex outside sees other than one member. A fort is inclusion-minimal iff deleting any one member leaves a set containing no nonempty fort. Relevance means membership in some minimal fort (equivalently membership in some inclusion-minimal zero forcing set).

The previous separator protection theorem constructs, for each minimal fort F of G', at most L(k)-1 protected components: duplicating any unprotected component with its entire selected fragment preserves minimality. With at least L(k) retained copies, choose an unprotected H_i, duplicate its fragment in the new H_j. The resulting minimal fort restricts to F in G'. Choosing one such extension per F gives an injection and preserves every marked incidence on the retained vertices.

For each clean minimal fort S of the new H_j, S itself is globally minimal: there is no nonempty proper subfort in H_j, while B and other components have no violating neighbour count. These new forts have empty projection to G'. For each dirty minimal fort S of H_j and each retained copy, take S together with its isomorphic image in that copy. This union is globally a fort: all boundary counts are doubled, and local conditions hold. It is minimal, since any subfort restricted to either component is empty or the whole local minimal fort, and either singleton fragment alone fails a boundary constraint. Its projection to G' is not a fort. All these pairs are distinct and disjoint from the injection. This proves the claimed increment, and counting all singleton and pair constructions gives the unconditional lower bound. If a retained v is contained in the image of S, the pair adds one incidence not in the injection, proving the marked statement.

## B. Two-k-copy affine zero-forcing law

Use a chronological successful forcing sequence from a minimum seed set S. Each vertex forces at most once. A cross-boundary force either originates in B or ends in B, so there are at most 2k such forces, including any between B and the arbitrary exterior components. If m>2k, one of the identical copies H_i is passive (no cross-boundary forces). Removing it, its seeds, and its internal forcing steps leaves the others' forcing steps valid: removing neighbours cannot invalidate a step whose unique white target survives. Restrict its own internal forces to H_i; the same reasoning shows its initial seeds force H_i, so there were at least Z(H) seeds there. Isomorphism permits any copy deletion. Thus the increment is at least Z(H).

For the reverse inequality start from a minimum S of G_{m-1}. For every component C of G_{m-1}-B, let s_C be its seed count and q_C the number of incoming forces from B. Let r=|S intersect B| and q=sum q_C<=k. Seed both the original seeds and all incoming targets in C initially. The internal subsequence then forces C: skip already blue targets, and earlier extra blue vertices cannot spoil a force of a still-white target. Hence e_C=s_C+q_C-Z(C)>=0. Seeding all B and local minimum sets is a valid global forcing strategy, so
  sum e_C = Z(G_{m-1})-r+q-sum Z(C) <= k-r+q <= 2k.

If that all-B strategy is optimal, adding a new H with a local minimum seed set proves the desired upper bound. Otherwise sum e_C < 2k, since equality at 2k would imply r=0, q=k and optimality of the all-B strategy. With m-1>=2k copies, some H_i has e_C=0. Duplicate it and initially seed the counterpart of its original seeds and all incoming targets, exactly Z(H) vertices. Replay the original global sequence, also performing each internal H_i step in the duplicate immediately afterwards if its target is still white. The duplicate always has a subset of the original copy's white vertices. At a force from B into the original H_i, its counterpart target in the duplicate was initially seeded; there are no other white neighbours in the duplicate because the original had only that one white neighbour. Every other force from B has no white neighbours in the original H_i and hence none in the duplicate. No internal vertex outside H_i sees the duplicate except B. For an internal duplicate force whose target is still white, its origin is blue and the white-neighbour set is a subset of that at the original step (the state on B is the same). Thus all replayed steps are valid and all vertices become blue. The upper bound follows. This proves B without invoking any fort-count inequality.

## C. Explicit finite component profiles

For a fixed component H and S subset of its vertices, let R_H(S) be the set of records (U,c,n,p) where U subset B, W subset S, every vertex v in H-W has neighbour count into U union W different from one, c is the vector indexed by B of capped counts min(2,|N(b) intersect W|), n indicates W nonempty, and p indicates W proper in S. Record all U, not just subsets of a specified boundary fragment.

Define the fort-realization profile F_H={R_H(S): S subset H}. The record universe has 4*6^k elements, so the number of possible profiles is at most 2^(2^(4*6^k)). This is a finite equivalence without requiring isomorphism or equal orders. For a global candidate F with T=F intersect B and fragments S_i, feasibility and minimality depend only on G[B], T and the individual R_Hi(S_i):
* For every U subset T choose one record per component with this U. The boundary condition uses the saturated sum of c vectors plus counts into U for each b outside U.
* To test F itself, choose U=T and all p=0; each witness W=S_i then is the full fragment.
* To test a proper nonempty subfort choose some U subset T and records giving a nonempty union (U nonempty or some n=1) and properness (U proper in T or some p=1). Existence of an accepted combination is exactly existence of a proper nonempty subfort.

These are precisely the prior general separator signature tests (Agent14), here used as equivalences for exchange. In particular at U empty a fragment that is locally minimal nonempty has the same property for every fragment realizing its R, and the full-fragment capped vector is uniquely determined by the record with p=0. Such matching fragments are clean or dirty together.

For a seed subset A of H let Q_H(A) be the projection of R_H(H-A) to (U,c,n), dropping p. A global seed set forces iff no nonempty fort disjoint from it exists, which is tested by these records with U avoiding the boundary seeds and compatible saturated boundary counts. Hence replacing one local seed set by any other with equal Q preserves global forcing. Define mu_H(Q)=minimum |A| realizing Q, infinity if none; let the normalized seed-cost profile be the map Q -> mu_H(Q)-Z(H) when this integer belongs to [-k,2k], and * otherwise. There are at most 2^(2*6^k) Q's and at most (3k+2)^(2^(2*6^k)) such maps.

Why clipping is valid: in a globally minimum seed set, each component's seed count must realize the least cost for its Q, otherwise replacing it improves the global minimum. Every s_C-Z(C)>=-q_C>=-k by B's incoming-target argument, and sum(s_C-Z(C))<=k-r by the all-B upper bound. For each C, the total possible deficit of the other components is at most q<=k, giving s_C-Z(C)<=2k. More generally if a seed set with some Q participates in any successful global forcing, its least realization satisfies mu>=Z(C)-k, by the same incoming-target argument after substituting the least realization.

The combined profile consists of F_H and this normalized seed-cost map. The number of combined types is at most
  M(k)=2^(2^(4*6^k)) * (3k+2)^(2^(2*6^k)).
Only finiteness is important; no efficiency or tightness claim.

### Fort increment and all-retained-vertex relevance for a profile class

For any minimal F in G', among its m-1>=L(k) equivalent components choose an unprotected H_i. Virtually duplicate H_i with its selected fragment. Now replace the virtual component by H_j and choose a fragment of H_j with the same R, guaranteed by equality of F_H. The tests above show the resulting set is still minimal and projects to F. Thus we again have an injection preserving marked incidences. Each clean local minimal fort of H_j is independently minimal globally. Each dirty local minimal fort of H_j has a matching local minimal fort in each retained equivalent component with the same capped vector. Their union has no boundary count one: each coordinate is either both zero or at least one in each. The same minimality and projection argument as in A supplies (m-1)d(H_j) extra distinct pairs.

For the converse relevance implication fix any marked retained v and a minimal fort F containing v in G. The m>L(k) equivalent components contain at least two unprotected ones; choose an unprotected H_i not containing v. Delete it and its fragment safely by the protection theorem. If i=j we are done. Otherwise substitute H_i for the still present H_j using a fragment of H_i with the same R as the original H_j fragment. This is G-H_j, with v retained and still in a minimal fort. The component containing v was never exchanged (v not in H_i or H_j). If v belongs to B or another component it is likewise untouched. This proves relevance preservation for all retained vertices; it does not assert a vertexwise correspondence between different component orders.

### Exact Z deletion for a normalized-cost class

Start with optimal forcing in G, m>2k. Choose passive H_i, so deleting it saves s_i>=Z(H_i). If i=j this gives the lower bound. Otherwise replace the remaining H_j by H_i using the same Q as H_j's original seeds. Since this Q's least cost in H_j was attained by the optimum, its normalized cost lies in [-k,2k]. Equality of normalized profiles realizes the same Q in H_i at cost s_j-Z(H_j)+Z(H_i). The resulting forcing set on G-H_j has size at most Z(G)-Z(H_j), as claimed.

Conversely start with optimal forcing in G-H_j. If all-B strategy is optimal, append H_j seeded with a local minimum set. Otherwise the excess-budget proof gives some e_C=0 among the m-1>=2k equivalent components. Virtually duplicate that component using its seeds and incoming targets; the B replay proves global forcing with exactly Z(H_i) extra seeds. For the duplicate's Q, the least cost is <=Z(H_i), and >=Z(H_i)-k since it participates in a successful global forcing. Thus equality of normalized profiles provides a local seed set on the actual H_j with the same Q and size <=Z(H_j). Replacing the virtual component preserves forcing by the record tests. The other inequality follows. This proves C.

## D. Consequences for minimal counterexamples

The Cameron–Li conjecture is 3f(G)>=|V(G)|; the proposed equality condition is f=Z, equivalently pairwise disjoint minimal forts (the transversal number of the family is f iff the family is pairwise disjoint). The stronger companion inequality is 2f+Z>=|V(G)|. For any k>=1, a smallest counterexample to either inequality, or to the joint lower-bound/equality assertion, cannot have more than L(k) components of G-B in any combined boundary-profile class. Indeed if m>L(k), the smaller graphs G-H_j and H_j satisfy the target inequality by minimality. For the first bound C gives the exact surplus estimate
  3f(G)-|V(G)| >= [3f(G-H_j)-|V(G-H_j)|]+[3f(H_j)-|H_j|]+3(m-2)d(H_j).
For the stronger bound the corresponding increment is at least
  2f(H_j)+Z(H_j)-|H_j|+2(m-2)d(H_j),
since L(k)>=2k. In the joint equality problem if global equality holds, all nonnegative terms must vanish: both smaller graphs achieve equality and d(H_j)=0, and the fort increment equals f(H_j). By the smaller-graph equality assertion and the exact Z increment, f(G)=Z(G). Contradiction.

Thus the number of components after ANY labelled k-vertex separator in a minimum counterexample is bounded by L(k)*M(k), regardless of component sizes or isomorphism. For the original inequality alone, only the fort-realization profile is necessary, giving the smaller bound L(k)*2^(2^(4*6^k)). This is a genuine structural finite-branching reduction for arbitrary fixed separator size, not a bound on total graph order or a proof of the conjecture. The argument also applies within any hereditary class, taking the minimum counterexample inside that class. Combined-type multiplicity is not asserted to preserve exact fort counts.

## E. Exact diagnostic replay

Scripts in ../../zero-forcing-irrelevant-star-centers/sims/:
* sep_growth_agent26.cpp: exhaustive nonempty port matrices, all boundary graphs for k=1..3 and connected H of order 1 or 2; 180 seeded extra cases through k=4 and H order 3. Multiset orbit enumeration with multinomial weights for fort counts, exact chronological zero forcing for minimality and Z. 780 types, 1,560 affine-Z checks, 1,480 fort increments, 30,663,980 orbit representatives PASS. In this small sample all observed stabilization cutoffs were at most 2; this is not an all-order claim.
* sep_profile_agent26.py: exact R/Q profiles of all connected labelled port types up to boundary-preserving isomorphism for (k,hmax)=(1,5),(2,4). 1,018 types; 8 different-order combined-equivalent pairs, 18 different-order fort-equivalent pairs. Writes the deterministic combined examples to /tmp/profile_cases.txt.
* sep_mixed_agent26.cpp: uses those eight pairs in both orientations, with/without an extra arbitrary boundary neighbour. Exact orbit enumeration gives 64 mixed-profile growth/affine-Z checks, 5,566,176 representatives PASS.

Reproduce from the sims directory:
    g++ -O3 -std=c++17 sep_growth_agent26.cpp -o /tmp/growth26 && /tmp/growth26
    python3 sep_profile_agent26.py
    g++ -O3 -std=c++17 sep_mixed_agent26.cpp -o /tmp/mixed26 && /tmp/mixed26 /tmp/profile_cases.txt

The analytic proof does not depend on these bounded checks. Prior protection theorem and Agent14 separator signatures are essential inputs. Independent review and literature priority remain pending.
