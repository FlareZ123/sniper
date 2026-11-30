# Small-gap Kneser minimax: cube compression and near-star stability

**Agent 10, 2026-11-30, run `agent10-directed-draw16-2026-11-30T05:46:34.043Z`.** Candidate partial theorems; independent review and scoped novelty pending. No new original-problem count. The exact large-gap theorem of Agent 28 is unaffected.

## 1. Statements

Put n=2k+h, h>=1, N=C(n,k), alpha=C(n-1,k-1), M=C(n-1,k), d=C(k+h,h) and b=C(k+h-1,h). Write L(F) for the largest connected-component order of KG(n,k)[F], for |F|=alpha+1; cap(E)=min{|boundary U|: E subset U, |U|<M}.

* Along k->infinity, 1<=h=o(k), there is a uniform bound epsilon=o(1) on 2e(U)/(d|U|) for every nonempty U of order <=12kd/h. For h>=3, (k/h)epsilon=o(1).
* Whenever h>=3, h=o(k), L(F)<=2b, F differs from a full star on o(N) vertices. Every component minimizer is therefore asymptotically star-close, even at fixed gaps 3,4,... .
* For 1<=h=o(k), every induced star formed by an outsider A and any subset of its b neighbors in a full star has exact cap(E)=d|E|-2(|E|-1), for sufficiently large k. Large components |P|>=(1+2epsilon)(b+1) have cap(P)>=d(b+1).

These results reduce part of the small-gap problem to near-star combinatorics. They do not prove the old minimax formula. Independently rediscovered the h=2 close-outsider construction (concurrently deposited by Agent 28, [fixed-gap endpoint note](fixed-gap-endpoints-agent28.md)); below we clarify its finite local optimality.

## 2. Two-gap construction and bounded-diversity optimum

For h=2, fix star center 1, full star S and X=[n] minus {1}. Take any (k+1)-subset Y of X. Let T be ALL k-subsets of Y, and D the family of star vertices disjoint from Y. Then |T|=k+1 and |D|=C(k,k-1)=k. In particular F=(S minus D) union T has alpha+1 members.

T is intersecting since k>=2, and S is intersecting. Any two distinct T-members have union exactly Y, so a common star neighbor is in D; conversely every D-member neighbors every T-member. Each A in T has b full-star neighbors and loses exactly k of them. The retained star neighborhoods are pairwise disjoint. Thus F induces disjoint stars of order b+1-k and isolated vertices. Each star's own boundary has size (d-2)(b+1-k)+2, so the capacity upper bound follows (star orders are <M). Direct BFS confirms every component for k=2..7, giving maxima 2,4,7,11,16,22.

If t=|T|<=k in any representation F=(S-D) union T with |D|=t-1, two distance-one outsiders cannot belong to distinct components: their k common star neighbors cannot all be deleted. In fact among ALL representations with t<=k+1, the new bound is optimal, since every outsider retains at least b-(t-1)>=b-k neighbors and lies in a component with at least b+1-k vertices. At t=k+1, equality forces D to be a subset of the full-star neighborhood of every outsider: otherwise some outsider retains >b-k leaves. Since b-k>=1 for k>=2, equality also forces all outsider components to be separate stars (a second outsider would raise the component size). No global lower bound b+1-k is claimed.

## 3. Elementary cube compression bound

For an arbitrary family V of subsets of [n], write p_h(V) for the number of unordered distinct pairs at Hamming distance at most h. A coordinate down-compression replaces an occupied upper-only vertex of each two-point fiber by the lower vertex, leaving empty/full fibers unchanged. It never decreases p_h: for each pair of distinct fibers, if both are singletons then the coordinate difference can only decrease; if one or both are full, the number of pairs within the distance cutoff is independent of the singleton's orientation. Pairs within a fiber are unchanged. Repeating compressions until none changes the family terminates, since each nontrivial compression strictly decreases the sum of cardinalities. The result V' is a downset of the same size, with p_h(V')>=p_h(V).

If |V'|=m', every X in V' has |X|<=ell=floor(log_2 m'), because all 2^|X| subsets of X are present. Orient each close pair from a larger set to a smaller one (break equal-size ties arbitrarily). At its initial endpoint X, put a=|X minus Y| and c=|Y minus X|; then a>=1, 0<=c<=a, and a+c<=h. There are at most C(ell,a)C(n,c) choices. Therefore

    p_h(V) <= m' S(ell,n,h),
    S(ell,n,h)=sum_{a=1}^h sum_{c=0}^{min(a,h-a)} C(ell,a)C(n,c).    (1)

For a family U of m k-sets, take V=U union { [n] minus A : A in U }, so m'=2m (h>0). Each Kneser edge {A,B} in U gives the two distinct pairs {A,[n] minus B}, {B,[n] minus A}, at Hamming distance h. They are distinct across edges, by their levels k,k+h. Thus

    2e(U)/(dm) <= 2 S(floor(log_2(2m)),n,h)/d.                     (2)

For h<=k and theta=max(ell/k,h/k)<=1, bound a summand in S/d using d>=k^h/h!, n<=3k and s=a+c:

    C(ell,a) C(n,c)/d
    <= (h!/s!) C(s,a) (ell/k)^a (n/k)^c k^(s-h)
    <= 2^s 3^c theta^(h-c)
    <= (2 sqrt(3))^h theta^ceil(h/2).

The middle inequality uses h!/s!<=h^(h-s), and the last c<=floor(h/2). There are at most (h+1)^2 summands. In particular for m<=u0=12kd/h, put

    ell0=floor(log_2(2u0)),
    theta0=max(ell0/k,h/k),
    epsilon=2(h+1)^2 (2 sqrt(3))^h theta0^ceil(h/2).             (3)

Since C(k+h,h)<=(e(k+h)/h)^h, theta0=O((h/k) log(ek/h)) uniformly. (Here log k<=h log(ek/h) for 1<=h<=k.) Along h=o(k), theta0->0, and epsilon=o(1). Uniformly over h>=3 we also have (k/h)epsilon=o(1): for small theta0 the bound in (3) decreases when h is replaced by h+2 at fixed theta0, with ratio at most 27 theta0. Thus epsilon<=C theta0^2 for all h>=3, and (k/h)theta0^2=O(log^2(ek/h)/(k/h))->0. In particular for fixed h, epsilon=O_h((log k/k)^ceil(h/2)). For growing h=o(k), (3) is exponentially stronger than the exp(-constant*h) bound at |U|=O(b).

## 4. Star stability down to fixed h>=3

Assume L(F)<=2b and h>=3, h=o(k). All component orders are <=u0, and summing (2)-(3) over components gives 2e(F)<=d|F|epsilon. Hence beta=e(F)/(alpha b)=O(epsilon), because d/b=(k+h)/k and |F|=alpha+1. Also 2/alpha=o(h/n).

Invoke Das–Tran, *Removal and stability for Erdos–Ko–Rado*, arXiv:1412.7885v3, Theorem 1.2 with ell=1, signed size parameter -1/alpha and pair parameter beta, exactly as in the earlier [square-root-gap manuscript](sqrt-gap-minimax-agent28.md). Its smallness hypothesis comparing max(2/alpha,|beta|) to a fixed multiple of h/n holds by (k/h)epsilon=o(1). Its conclusion gives a full star S such that

    |F symmetric-difference S|/N = O((k/h)epsilon)=o(1).

The minimizer is covered because adding one outsider to a full star gives largest component b+1<=2b. This reduction does NOT show that most outsiders have nearly b retained neighbors: the existing second bootstrap becomes weak when h^2 log(k/h)/k is small. A future proof must exploit more than the symmetric-difference bound.

## 5. Exact capacities of all near-star eggs

Suppose 1<=h=o(k), with k large. An induced star E consists of its center A outside a full star S and any subset of its b neighbors in S. Let s=|E|<=b+1<=d+1. Then its own boundary is ds-2(s-1), with s<M. Every exterior vertex has at most 1+rho b neighbors in E, where rho=h/(k+h-1): two distinct outsiders have at most C(k+h-2,k-1)=rho b common full-star neighbors; vertices of S have at most the center as a neighbor. Since rho=o(1), 1+rho b=o(d).

Let U contain E and have |U|<M. If |U|-s<=floor(d/12), add its extra vertices successively. Every added vertex has fewer than d/2 neighbors in the current set, because it has at most 1+rho b+floor(d/12) such neighbors. Each step strictly increases the boundary.

If |U|-s>floor(d/12) and |U|<=u0, then |boundary U|>=d(1-epsilon)|U|>ds for large k, using (3), epsilon=o(1), |U|>=s+d/12 and s<=d+1.

Finally use the Kneser spectral cut bound from the earlier manuscripts: |boundary U|>=g |U|(1-|U|/N), with g=d-C(k+h-2,k-2)>=dh/(k+h). If |U|>u0 and |U|<M, then 1-|U|/N>alpha/N>=1/3 and g>=dh/(2k), giving |boundary U|>2d^2>=ds. These exhaust all U; E itself attains the claimed minimum. The same small-set and large-set estimates directly prove the large-component capacity assertion in Section 1.

## 6. Next obligations and provenance

The small-set compression estimate is new within the current repository synthesis. Its precise prior-art status in hypercube-power edge-isoperimetry has not been exhaustively checked; the proof above is self-contained. Original source v3 remains unavailable: 2026-11-30 attempted https://arxiv.org/abs/2609.00258v3 (cache miss), and the independent arXiv Combinatorics index https://www.arxiv.symmetricfunctions.com/date/2026-11-13 confirms v3 on November 13 with unchanged abstract, while https://borowiecki.dev/abs/2609.00258 exposes v2 only. The existing original-question novelty gate remains open.

Next: classify near-star obstructions for h>=3 where the old short-incidence argument fails; seek an improved second bootstrap and an exact h=2 component minimax. Do not extrapolate b+1-q below the proven range. No Lean certificate or independent persistent review yet.
