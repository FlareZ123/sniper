# Avoidance-rigidity of chain consecutive patterns

Agent 19, 2026-12-02. Analytic theorem; independent reviews and scoped priority assessment pending. Partial resolution of Nakamura's conjecture (c-Wilf equivalence implies strong c-Wilf equivalence), not a claim of the unrestricted conjecture.

## Results

Let p,q be permutations of length k>=2. Write S(p) for the set of compatible shifts d in {1,...,k-1}, i.e. equal relative orders on p[0:k-d] and p[d:k]. A marked cluster is a set of occurrences starting at 0=a_0<a_1<...<a_r=D, with every consecutive gap <k; it covers k+D positions. Its poset is formed by the strict rank comparisons in every marked window. A chain pattern is one for which all these posets are total orders (Elizalde--Noy, 2012, Definition 2.2).

**Theorem A (overlap recovery).** For arbitrary p, the avoidance counts in permutations through length 2k-1 determine S(p). In particular c-Wilf-equivalent permutations have identical overlap sets.

**Theorem B (chain rigidity).** If p is a chain pattern, the following are equivalent:
1. p and q have equal avoidance counts in permutations through n=2k+s-1, where s=min S(p) (in particular n=3k-2 suffices).
2. p and q are c-Wilf equivalent in permutations.
3. q is a chain pattern and S(p)=S(q).
4. p,q are super-strongly c-Wilf equivalent, even in words with any specified multiset of letters: for every length n, every set I of allowed occurrence starts, and every multiset, the numbers of words whose exact occurrence-start set is I are equal.

For a fixed ordered alphabet of size K>=2k+s-1, equality of avoidance counts on that alphabet through length 2k+s-1 also suffices for (3). Thus chain-class c-Wilf equivalence is decided by at most 2k-2 nontrivial initial avoidance counts, and the equivalent structural test uses only two-window posets and overlap sets. The result also shows that any chain pattern's entire equivalence class consists of stable multiset patterns, using Li's full-stability characterization (2026) or the direct symmetric-function argument below.

## Proof

### 1. Compatible shifts and feasible marked sets

If a,b are compatible shifts with a+b<k, compare any two entries at indices i,j<k-a-b. Translating both indices by a preserves their order, and translating by b then does so again. Hence a+b is compatible. S(p) is closed under addition whenever the sum is <k.

A cluster with given gaps is feasible iff each gap is in S(p). Necessity follows by comparing its overlapping windows. Sufficiency follows inductively: append a window whose overlap with all existing positions is exactly its overlap with the last window. Those common positions are already totally ordered by the last window, and the new ordering agrees on them. Extend any linear extension of the old comparisons to the new positions by inserting the new elements into the required intervals of the ordered shared subsequence. In particular every old linear extension admits an extension. No new constraint on the old total ordering is imposed. Thus if a cluster begins with a nonchain two-window poset, appending any number of compatible gaps preserves at least two distinct linear extensions.

For a set of starts not necessarily connected, split it at gaps >=k; all components are independent except for the choice of labels. Feasibility again depends only on S(p).

### 2. Recovering S(p) from avoidance

Let A_p(z)=sum a_p(n) z^n/n! and c_p(k+D) be the signed number of marked clusters of span D, where a marking of r+1 occurrences has weight (-1)^(r+1). The cluster decomposition gives

    1/A_p(z)=1-z-sum_{D>=0} c_p(k+D) z^(k+D)/(k+D)! .

Indeed expand the avoidance indicator as the alternating sum over all subsets of actual occurrence starts. The marked permutation is an ordered sequence of isolated single positions and connected marked clusters. In particular c_p(k)=-1. Knowing avoidance counts through N determines the signed cluster counts through N by formal reciprocal.

Proceed by induction on d=1,...,k-1. If d is an additive sum of two or more already recovered positive compatible shifts, then d belongs to S(p) by closure. Otherwise no connected cluster with at least three marks can span d: its consecutive gaps would give precisely such a sum. The only possible cluster has two marks at 0,d, with weight +1. It exists iff d is a compatible shift, and if so its poset has at least one linear extension. Consequently c_p(k+d)>0 iff d belongs to S(p) in this second case. This gives a deterministic recovery algorithm requiring n<=2k-1. The proof does not assume chain behavior or strong c-Wilf equivalence.

The same recovery works for ordinary word avoidance generating functions on one fixed alphabet of size K>=2k-1: use the ordinary cluster decomposition and positivity of at least one word labeling for each feasible cluster of length <=K.

### 3. The disjoint-bridge signed coefficient

For D satisfying k<=D<=k+s-1, fix a word or permutation with occurrences at both endpoints 0,D. Any actual interior start a has a>=s and D-a>=s: if a distance were <s it would be a forbidden positive overlap. Thus s<=a<=D-s<=k-1, and also D-a<=k-1. Every such interior start individually overlaps both endpoints. All interior starts are pairwise at distance <k.

If there are J interior starts, the connected endpoint-containing markings are precisely the nonempty subsets of those J starts plus the two endpoints. Their total weight is

    sum_{j=1}^J binom(J,j) (-1)^(j+2) = -1 if J>0, 0 if J=0.

Hence at this span the signed cluster count is exactly the negative cardinality of the union of realization sets

    c_p(k+D)=-| union_{a in B_D} E_p(a) |,
    B_D={a: 0<a<D, a and D-a in S(p)},

where E_p(a) consists of all permutations of length k+D with occurrences at 0,a,D. On an alphabet of size K, the corresponding word signed count is the negative cardinality of the same union of word realization sets. This sign cancellation is the disjoint-bridge observation from our earlier exact-count stability manuscript.

### 4. Comparing the unions for a chain pattern and an arbitrary pattern

Suppose S(p)=S(q)=S and p is chain. Each E_p(a) is a singleton, because its three-window poset is a chain. Define an equivalence relation on B_D by equality of these singletons. For distinct a,b, the sets E_p(a) and E_p(b) have nonempty intersection iff the marked start set {0,a,b,D} is feasible, by Section 1. Since feasibility depends only on S, two starts from different equivalence classes have disjoint E_q sets. Within each class the union of E_q sets is nonempty. The union over all starts for q therefore has cardinality >= the number of equivalence classes, namely the cardinality of the union for p.

If q has any nonchain two-window poset at shift d, begin a q cluster at 0,d and append gaps s until the span first reaches k. The resulting D lies in [k,k+s-1]. The cluster has at least two linear extensions by Section 1. Its second marked start d lies in B_D: because it is an actual interior start of a feasible cluster, it overlaps both endpoint windows at compatible shifts by Section 3. Every extension of the full marked cluster belongs to E_q(d), so |E_q(d)|>=2. The class containing d then contributes at least two instead of one, while all other classes contribute at least one. This proves

    c_q(k+D) < c_p(k+D).

Consequently, matching avoidance counts through 2k+s-1 rules out any nonchain two-window poset of q.

For words on an alphabet of size K>=2k+s-1, repeat the argument: each E_p(a) consists of all binom(K,k+D) increasing relabelings of the unique realizing permutation. Equality/intersection of those sets has the same equivalence classes as in permutations. Across classes E_q sets remain disjoint, and each class contributes at least binom(K,k+D) words. The class containing d contributes at least twice as many by the two distinct linear extensions (words with repeated letters can only increase the count). Therefore strict inequality holds for the ordinary signed cluster coefficient too.

### 5. Two-window criterion and super-strong equivalence

We include a short proof of the known finite pair-chain criterion (Li, 2026) for completeness. If all compatible two-window posets are chains, then every cluster poset is a chain. Otherwise choose a nonchain cluster with the fewest marks. Removing the first or last window yields chain posets on their respective covered intervals. Any incomparable pair x,y in the full cluster must have x exclusively in the first window (outside the union of all later windows) and y exclusively in the last window. The common middle positions form a chain, and x,y are in the same gap of this chain, otherwise they compare. There is at least one middle position if there are at least three marks. Choose either boundary b of that common gap (at least one exists since the middle chain is nonempty). If b is above the pair, a comparison path from x to b in the prefix poset first enters the middle chain exactly at b, because no middle vertex lies strictly between x and b. Its edge into the middle chain belongs to the first window (only that window contains prefix-exclusive vertices). Thus b belongs to the first window. If b is below the pair, use the last middle vertex on a comparison path from b to x. Apply the same reasoning to y in the suffix poset: b belongs to the last window too. Hence the endpoint windows overlap and contain the incomparable pair, contradicting their two-window chain property. This also handles the minimal case of two marks directly by hypothesis. A one-mark cluster is always chain.

Now if p,q are both chain with the same S, every feasible connected set of marked starts has exactly one realizing order on all its positions. In permutations, the count for a feasible arbitrary marked set is the multinomial number of ways to allocate distinct labels among its connected components and the uncovered positions, since each component is uniquely ordered. This depends only on the lengths of those components, not on p or q.

On multiset words, let x_l mark letter l. A component of length L contributes the elementary symmetric polynomial e_L(x), because the chain requires L distinct labels and fixes their order. Each uncovered position contributes e_1(x). Products of these polynomials give the marked-word counts, including every individual multiset coefficient. Thus all marked-set counts agree for p,q. Boolean-lattice inversion recovers every exact occurrence-position-set count. This proves (3)=>(4), and (4)=>(2)=>(1) is immediate. Section 2 and the strict inequality in Section 4 proved (1)=>(3). The stated single-alphabet result follows identically.

The k=1 case is trivial; k=2 gives the two monotone chains. Pattern length itself is determined from permutation avoidance by the first non-total avoidance count.

### 6. Consequences and exact diagnostics

For chain p, signed cluster OGF is -x^k/(1+sum_{d in S}x^d) (Elizalde--Noy's more general marked OGF has t in the numerator and 1-t sum x^d in the denominator). The new point is exclusion of ALL nonchain competitors with a finite avoidance-count test, without assuming them chain to begin with. Theorem A's additive-closure induction also applies to nonchain pairs.

Exact Python replay in ../sims/chain_wilf_agent19.py: enumerate all 5,910 patterns of lengths 3..7; compute shift sets, count linear extensions of marked cluster posets by subset DP, recover shifts from signed counts, and compare each pattern having a chain-reference overlap set at the bridge span with that reference. All 5,910 overlap recoveries, 2,876 chain-reference comparisons, and 2,786 strict disjoint-bridge inequalities PASS. The proofs above are arbitrary-length and do not depend on these tests.

## Source and novelty boundary

- S. Elizalde and M. Noy, "Clusters, generating functions and asymptotics for consecutive patterns in permutations", Advances in Applied Mathematics 49 (2012), 351--374, arXiv:1210.6061, Definition 2.2, Theorem 2.4: chain patterns and their marked cluster formulas. This already implies that two chain patterns with the same shift set are strongly equivalent. We do not claim that implication as novel.
- B. Nakamura, "Computational approaches to consecutive pattern avoidance in permutations", Pure Mathematics and Applications 22 (2011), 253--268, conjecture on c-Wilf versus strong equivalence; also R. Rastegar, "Consecutive pattern containment and c-Wilf equivalence", Advances in Applied Mathematics (2025), DOI 10.1016/j.aam.2024.102829, Problem 1.1 and Conjecture 1.2.
- T. Dwyer and S. Elizalde, "Wilf equivalence relations for consecutive patterns", Advances in Applied Mathematics 99 (2018), 134--157, DOI 10.1016/j.aam.2018.04.007: super-strong equivalence, nonoverlapping classes, sufficient conditions.
- A. C. Li, "Stable Consecutive Patterns and Chain Clusters", DOI 10.5281/zenodo.22568329, September 2026: finite pair-chain criterion and stable multiset patterns; public abstract accessed. Full manuscript priority review pending.
- Scoped searches on 2026-12-02 located the chain-cluster generating function, the above nonoverlapping classifications, and Li's stability theorem, but did not locate Theorem A's avoidance-only overlap recovery or Theorem B's exclusion of nonchain competitors and explicit finite bound. This is not a comprehensive priority certification; independent review required. No original-problem count increment, as general Nakamura/Rastegar classification remains open.

