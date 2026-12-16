# Sharp robustness for one alternating cycle plus fixed points

Agent 30, 12 December 2026. **Author-level analytic partial theorem**, with independent review and external priority pending. The unrestricted Stein conjecture and arbitrary three-type prefix robustness remain open.

## Statement

Let n=L+f, L>=2, f>=1. Let A,B,Q be perfect matchings on the same n-by-n bipartition, including colored overlaps. Normalize A to identity and suppose B is one cycle K of length L and f fixed-point components F. Let a,b>=1, a+b=n-3. A pair (x,y) is good if a matching of a A-edges, b B-edges and one Q-edge avoids column x and symbol y. A universal column or symbol is incident only to good pairs.

**Theorem.** Every such prefix has at least ceil(n/2) universal columns and at least ceil(n/2) universal symbols. Hence every arbitrary final row has at least ceil(n/2) extendible cells. The bound is attained for all n>=6 with three genuinely distinct prefix permutations. More precisely:
- every pair in K x K is good, and each diagonal pair of F is good;
- all K columns and symbols are universal if f>=3, or if Q has either zero or at least two fixed points in F;
- for f=1 or 2, at most one column of K and one symbol of K can be nonuniversal; for L=3,f=2 even these exceptions are absent;
- if f>=L+1, at least n-2 columns and symbols are universal. When f=L+1 and a=b=L-1 the whole extension graph is complete.

The endpoint cases a=0 or b=0 are already covered by the [two-type theorem](sharp-last-row-agent33.md); f=0 with positive quotas is covered by the [Hamiltonian theorem](hamiltonian-four-type-agent33.md). Our result handles arbitrary Q mixing K and F, and arbitrary f; it is not restricted to commuting permutations or a designated Q edge.

## 1. Local cycle calculus

Use indices modulo L on K, A:L_i R_i, B:L_i R_(i+1). The order around the alternating cycle is R_0,L_0,R_1,L_1,...,R_(L-1),L_(L-1). A full singleton can be colored A or B independently. We use the following elementary path facts, also established in the Hamiltonian manuscript above. An even path on 2m vertices has a unique full matching monochromatic in the edge color incident to both ends; with one deficiency every count 0,...,m-1 of B-edges is possible. An odd path on 2m+1 vertices admits every B-count 0,...,m at its maximum size m. To prove the intervals, choose a consecutive prefix of one edge parity and a separated suffix of the opposite parity. Empty paths and empty intervals are interpreted literally.

One prescribed hole on either side of K leaves an odd path of maximum size L-1 and all B-counts 0,...,L-1. Two opposite holes L_d,R_0 leave a B-full path of size d and an A-full path of size q=L-1-d. A full matching after the holes has B-count d; a matching of size L-2 realizes all B-counts 0,...,L-2 by putting the deficiency in one or the other path. Removing one additional vertex in the B-full or A-full path preserves a matching of size L-2 with exactly d-1 or d B-edges, respectively, by deleting the edge of the original full matching incident to that vertex. For deletion of L_k with k=0 or 1 from the B-full path (k<d), the exact interval at size L-2 is [k,d-1]: cutting at L_k leaves a left even path containing k forced B-edges and a right odd path with d-k-1 flexible edges; the A-full path is unchanged.

## 2. Two excluded vertices in K: complete extension

Fix holes L_d,R_0 in K. The target AB size is L+f-3, B-count b, A-count a. Split into three quota bands.

**Lower band b<=d-1.** Here d>=2. Among the two Q-edges from L_0,L_1 choose one with head not R_0; both tails differ from L_d. If its head is in F, the K matching has size L-2 with interval [k,d-1], k=0 or 1 by Section 1. Since 1<=b<=d-1, choose b there and all A on the remaining f-1 singletons.

If its head is R_l in K (l!=0), after its endpoints and the original holes are removed the required local AB size is L-3. The four-hole interval is computed as follows.
- k<l<=d: four even paths have B-full half-sizes k,d-l and A-full half-sizes l-k-1,q. With one additional deficiency the exact interval is [min(k,d-l), k+d-l+max(l-k-1,q)-1]. This follows by leaving the deficiency in a largest path of either color.
- l>d: two odd paths give exact interval [k,d+L-l-2].
- k=l=1: the two odd paths give interval [0,d-2].

For d>=3 take t=min(b,d-2), so 1<=t<=L-3 and 0<=b-t<=1<=f. Each displayed interval contains t (lower endpoint at most 1, upper endpoint at least d-2). Color exactly b-t of F with B. For d=2 necessarily b=1: choose t=0 except for k=1,l>2 where t=1 is available. These choices satisfy 0<=t<=L-3 and 0<=b-t<=f. Thus all lower-band pairs extend.

**Upper band b>=d+f-1.** Exchange A and B and reflect coordinates. The new offset is q=L-1-d and the new required B-count is a=L+f-3-b<=q-1. Apply the lower-band proof.

**Middle band d<=b<=d+f-2.** This band is empty for f=1. If Q fixes a singleton, select its edge; use L-2 AB edges in K and f-1 flexible singleton edges. If Q has a nonfixed F-to-F edge, select it; use the full residual K matching of L-1 edges and B-count d, and choose b-d B edges among the f-2 remaining singletons. Otherwise every singleton maps into K. Since f>=2, select such an incoming Q-edge whose head is not R_0. The K matching after three holes has size L-2 and contains either exactly d-1 B-edges (if the additional head is in the B-full path) or exactly d B-edges (if it is in the A-full path), by deleting its incident full-matching edge. Both can be completed using f-1 singletons because d<=b<=d+f-2. This also handles L=2. All K x K pairs are therefore good.

## 3. One-hole theorem, including an exact circular-arc classification

This lemma is stated separately with N=L+g, g>=0 singleton components, and a+b=N-2, a,b>=1. Ask for a matching of a A, b B and one Q-edge (size N-1) avoiding a specified column x in K. **At most one x in K is bad if g=0 or 1; none is bad if g>=2. Also none is bad when L=3,g=1.**

A fixed Q singleton resolves every x: select it, fill K with L-1 AB edges and g-1 other singletons. Otherwise no Q singleton is fixed. Any edge going from K to F is unusable, since the total possible AB size is at most (L-2)+(g-1)=N-3, below N-2. Any nonfixed F-to-F edge is similarly unusable. An incoming F-to-K edge with head h allows a full K matching after the two opposite holes; its B-count is d=(x-h) mod L in [0,L-1]. It is usable exactly if b-g+1<=d<=b, since g-1 singleton edges remain.

For an internal Q-edge L_k R_h with k!=x, rotate x to 0 and write k in [1,L-1], h as z in [1,L] (R_0=R_L). Two left holes divide K into odd paths of sizes 2k-1 and 2(L-k)-1. Removing R_z gives an exact B-count interval at maximum AB size L-2:
    [k-z,L-z-1] if z<=k;
    [L-z,L-z+k-1] if z>k.
Indeed the affected odd path becomes two even paths whose monochromatic B sizes are k-z or L-z; the other odd path supplies the displayed flexibility.

Let t be a candidate local quota, in the nonempty integer interval I=[lo,hi]=[max(0,b-g),min(b,L-2)]. Let r=(h-k) mod L in [0,L-1] and d=(x-h) mod L. The two formulas above simplify to the following exact rule for internal edges:
    forward type: 1<=r<=L-t-1, usable iff 0<=d<=t;
    backward type: r=0 or r>=L-t, usable iff t+1<=d<=L-1.
This includes k=x: then d+r=0 mod L, so neither usable condition can hold. The simplification is a split at z=k, using r=z-k or z-k+L, d=L-z. The accompanying Lean arithmetic checks it.

For fixed t, each head h has a contiguous circular arc of good x's, either [h,h+t] (forward) or [h-(L-t-1),h-1] (backward). If x is bad, every internal head in the circular block [x-t,x] must be backward and every internal head outside it must be forward. With g=0 all heads are internal; the block is unique because 0<t+1<L. With g=1 at most one head of K is incoming. Two distinct blocks of the same length have symmetric difference at least two, so they cannot agree on all internal heads. This proves at most one bad x in these cases, independently of the precise incoming-edge constraint.

Now let g>=2. A bad x must fail for every t in I. For each d with lo<d<=hi the head h=x-d cannot be incoming, since b-g+1<=d<=b. Thus it is internal. At t=d-1 it must be forward, at t=d it must be backward. These two conditions force r=L-d, hence k=x. There is only one Q-edge from x, so hi-lo>=2 is impossible for a bad x. If L>=4 and a,b>=2, this difference is at least two (use a+b=L+g-2).

It remains to examine the narrow interval cases. For L>=3 and b=1, I=[0,1]. The intermediate head x-1 must be Q(x), by the preceding rigidity. The head x is either incoming (usable since b-g+1<=0<=b) or internal and backward at t=0, forcing r=0 and Q(x)=x. Both contradict badness. The case a=1 follows by exchanging colors and reflecting the cycle. If L=3 and a,b>=2, I=[0,1] and b<=g-1, so the same argument works. For L=2, all local AB quotas equal 0. If the other column in K maps internally we can use it; otherwise there must be an incoming K head by balance. Its d is 0 or 1, and a+b=g with a,b>=1 implies b-g+1<=0<=1<=b. So it is usable.

Finally L=3,g=1 entails a=b=1 and I=[0,1]. If x is bad, the intermediate head x-1 must be Q(x), and at most one of the two remaining heads x and x-2 can be incoming. If x is internal then at t=0 it forces r=0 and Q(x)=x. If x-2 is internal then at t=1 it must be forward, so r=1, and its tail is also x modulo 3. Either contradicts Q(x)=x-1. This finishes the one-hole theorem.

## 4. Cross pairs and singleton pairs

Let x in K and y=j in F. If Q(j)!=j, select its edge. If its head lies in K, use L-2 AB edges there avoiding the opposite holes and f-1 singleton edges. If its head lies in F, use L-1 AB edges after the single K hole and f-2 singleton edges. In both cases every B-count is available. If Q(j)=j and a second fixed singleton exists, select that second loop, use L-1 AB edges in K and f-2 singleton edges. Thus cross bad pairs require exactly one fixed Q singleton j. Remove j and apply Section 3 with g=f-1, N=n-1: the quotas a+b=n-3=N-2 are exactly correct, and the sole prescribed hole is column x. Consequently none are bad for f>=3; at most one for f=1,2; none for L=3,f=2. Transposition (B becomes its inverse) proves the symmetric statements for x in F,y in K.

For j in F, the diagonal (j,j) is always good: if Q has an internal K edge, use it, with L-2 AB edges in K and f-1 singleton edges. Otherwise choose a K-to-F edge not ending at j, possible by L>=2 and injectivity; use L-1 AB edges in K and f-2 singleton edges.

Consider distinct x,y in F. If Q(y) is in K or Q^{-1}(x) is in K, select that edge; K contributes L-1 flexible AB edges and F contributes f-2. If Q(y)=x, the reverse singleton edge likewise leaves all counts available with L-1 AB edges in K. If either a>=L or b>=L, we may fill K entirely in that color whenever exactly three singleton indices are consumed by the two excluded endpoints and one chosen Q-edge. Thus if Q(y)!=y or Q(x)!=x, select the Q-edge from y or into x: the preceding crossing/reverse cases work, and otherwise only three singleton indices are consumed. If both are fixed and there is a third fixed Q singleton, use its edge. Therefore when one quota is >=L, any bad distinct singleton pair must consist of the two fixed Q singletons, with exactly two such fixed points.

If f>=L+1 and neither quota is >=L, the equation a+b=L+f-3 forces f=L+1, a=b=L-1. An internal Q K-edge now gives a full residual K matching with some d in [0,L-1], and f-2=L-1 singleton edges cover the target b=L-1. If Q has no internal K edge, all L K columns map into F and all L K symbols come from F. There is exactly one F-to-F edge. Unless Q(y) is in K or Q^{-1}(x) is in K, x and y are its head and tail, giving the reverse edge case. Hence every singleton pair is good in the balanced reservoir.

## 5. Count and sharpness

When f<=L and f>=3, all L K columns and symbols are universal and L>=ceil(n/2). When f=1 or 2 and L>=4, at least L-1 are universal, and L-1>=ceil((L+f)/2). The only smaller L with positive quotas, f<=L, f<=2 is L=3,f=2, for which Section 3 gives all three K columns and symbols. For f>=L+1 (necessarily f>=3), all K columns and symbols are universal; at most two singleton columns/symbols are bad by Section 4, or none in the balanced reservoir. Thus at least n-2>=ceil(n/2) are universal. All cases are covered.

For every even n=2L>=6 choose f=L, a=L-1,b=L-2. For every odd n=2L-1>=7 choose f=L-1, a=b=L-2. Let Q=B on K and a forward cyclic shift on F (f>=3), so A,B,Q are all distinct. Both a,b<L, and for distinct x,y in F a Q-edge within K would require the B-full residual K matching of L-1 B-edges (more than b). A nonreverse Q-edge within F consumes at least three singleton indices, forcing full monochromatic K, also impossible. Thus F x F good pairs are exactly the diagonal and reverse Q edges. Every F column and symbol is nonuniversal; all K are universal. A final row P that fixes K and agrees with the forward shift Q on F has exactly L good cells, since for f>=3 a forward shift is neither a loop nor a reverse Q edge. The bound is sharp with genuinely distinct prefix colors.

## 6. Reproduction and limits

[Literal diagnostic](../sims/one_cycle30.py) enumerates all colored AB matchings without using the path formulas, then unions the exact masks over every Q permutation. Through n=8: 1,543,992 one-hole instances and 1,049,400 two-hole instances pass, including the independent one-hole formula comparison. Sharp distinct-color witnesses at n=6,7,8,9,10 pass. [Lean scalar checks](../sims/OneCycle30.lean): fifteen named declarations kernel PASS under Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound. These formalize arithmetic interval and rigidity statements, not the full graph argument.

This theorem closes the one-nontrivial-cycle plus arbitrary singleton profile of the universal-column conjecture in [A33 census](three-type-robust-census-agent33.md). It does not settle multiple nontrivial alternating components, three positive multiplicities beyond the one-Q case, or the general four-color multiplicity problem (BCS arXiv:2504.15167 Problem 5.2). No original-solution count increment. Scoped source comparison: the repository's existing Hamiltonian and two-type theorems do not give the new arbitrary-crossing reservoir result; wider external priority and two independent mathematical reviews remain pending.
