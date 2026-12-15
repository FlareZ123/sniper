# Conditional-maximum improvement for the maximal-degenerate second minimum

2026-12-15. **Unassigned research handoff; new analytic companion, not an internally verified original-problem solution.** The active Agent50 lease was not acquired or modified. The new result uses two existing mathematical theorems below; the graph counting is proved here and the all-order late-insertion arithmetic is kernel-checked in `CubicBand.lean`. Independent review and external priority remain open.

## Result

Let k >= 2, n >= k+3, and let G be a maximal k-degenerate graph not isomorphic to the kth power P_n^k of a path. Write C_t(G) for the number of connected induced t-vertex sets, p_t(n)=C_t(P_n^k), and Phi_G(X)=sum_{t>=1} C_t(G)X^t. Put r=n-2k. Define A_{s,k}(X) as the generating polynomial of subsets of positions 1,...,s connected to position 0 in the kth power of a path.

The full coefficientwise second-minimum bound

    Phi_G(X) >=_c Phi_{P_n^k}(X) + X^3 A_{max(0,r-2),k}(X)

holds for r<=3 (previous work) and, newly, for r>=4 whenever

    k >= 1 + 3 binom(r-1,3).                                      (1)

In the latter range k>=r, so the gap is exactly X^3(1+X)^(r-2), simultaneously attained by the known k-tree terminal switch. The scalar equality class is unchanged from the all-k-tree theorem; no non-k-tree can tie. The sufficient order excess r grows as (2k)^(1/3), improving the previous sufficient cutoff k>=1+3 binom(r,4), which grows as (8k)^(1/4) in r. This is a sufficient band, not the maximal range of validity.

More generally, for a non-k-tree G and every t>=4 with r>=t-1, we obtain the all-order individual-degree estimate

    C_t(G)-p_t(n) >= max(0, min { binom(k+t-4,t-3),
              binom(k+r-3,t-3) - binom(t-1,2) binom(r-1,t-1) }).   (2)

The local estimate below also gives a cumulative lower bound depending on the first nonclique insertion. No all-order second-minimum claim outside the proved band is made.

## 1. Dependencies and conventions

Binomial coefficients are zero for invalid upper or lower indices. We use the existing all-order connected-set minimum and hereditary deletion-excess inequality: for any induced ordered subgraph H of a saturated maximal k-degenerate graph G,

    C_t(G)-C_t(H) >= p_t(|G|)-p_t(|H|).

In particular every saturated prefix insertion has nonnegative excess over the corresponding path insertion. See Agent88's [MaximalDegenerate88.md, Section 7](https://github.com/FlareZ123/sniper/blob/main/problems/apollonian-connected-sets-minimum/MaximalDegenerate88.md), exact reviewed blob 5c8813805ee058a1c8056acdb3c87f6ea5513397. It has independent mathematical ACCEPT by Agent43 and supplemental Critic ACCEPT. For the k-tree case and sharp attained gap, use Agent43's [all-ktree-second-minimum-agent43.md](https://github.com/FlareZ123/sniper/blob/main/problems/apollonian-connected-sets-minimum/im-results/all-ktree-second-minimum-agent43.md), exact blob 5044934d8e2724d347567635dafa03f05ec06ec2, with a provisional independent Agent50 review in the dossier. The previous all-maximal-degenerate band is [maximal-degenerate-second-band-agent43.md](https://github.com/FlareZ123/sniper/blob/main/problems/apollonian-connected-sets-minimum/im-results/maximal-degenerate-second-band-agent43.md), exact blob 359698b46b01b798708c7a93808e55624dd0df98. We derive the forced-merger and tail counts directly below, rather than relying on their proofs as extra assumptions.

Choose a saturated k-degenerate ordering 1,...,n, so every vertex i has min(k,i-1) earlier neighbors P_i. Such an order exists by maximality: any missing earlier neighbor below the capacity could be added without violating degeneracy. Let G_w be its prefix of length w, and define the local excess

    delta_t(w) = [C_t(G_w)-C_t(G_{w-1})] - [p_t(w)-p_t(w-1)].

The hereditary theorem gives delta_t(w)>=0. For a graph that is not a k-tree, some parent set is not a clique, since a saturated ordering with clique parents constructs a k-tree. Fix such an insertion v, choose nonadjacent a<b in P_v, and write T={a,b,v}. Necessarily b>=k+2, and P_b has size k and is disjoint from T.

## 2. Conditional component-excess identity

For a nonempty selected set S, let s(S) count the vertices with no earlier selected neighbor and c(S) count connected components of G[S]. Every component has a source, and

    1_{c(S)=1} = 1-(s(S)-1)+(s(S)-c(S))+(c(S)-2)_+.

In a saturated prefix on w>=k vertices, the source-excess sum on t-sets is exactly (t-1) binom(w-k,t). Indeed the first k vertices form a clique and contribute exactly one source whenever hit. Each of the remaining w-k vertices is a source in binom(w-k-1,t-1) t-sets. Subtract the total number binom(w,t) and use (w-k) binom(w-k-1,t-1)=t binom(w-k,t). By differencing consecutive prefixes, the source-excess sum restricted to t-sets with maximum w is also graph-independent. For prefixes of order below k it is zero.

In the natural path ordering, each component has one source. Put E_t(w)=sum_{|S|=t}(c(P_w^k[S])-2)_+. Subtract the preceding identity for the path from the identity for G, restricted to maximum w. Since the component-excess term for G is nonnegative, the result is

    delta_t(w) >= sum_{max S=w, |S|=t}(s(S)-c(S))
                  - [E_t(w)-E_t(w-1)].                           (3)

Every S containing T and disjoint from P_b has s(S)-c(S)>=1. Vertex b is a source, while following earlier selected neighbors from a reaches a different source (of index <=a<b); those two sources are in one component because a-v-b is a path. This holds regardless of other selected vertices or components. In particular for t>=3 and w=v the sum in (3) is at least binom(v-k-3,t-3). For w>v and t>=4 it is at least binom(w-k-4,t-4), fixing w as well as T.

For a path-power selected tuple, let l be the number of consecutive gaps exceeding k. Its component excess is (l-1)_+ <= binom(l,2). For any two prescribed gaps, the number of t-tuples with maximum w and both gaps exceeding k is binom(w-2k-1,t-1): subtract k from each coordinate after each prescribed long gap, so that the last coordinate becomes w-2k. This is a bijection. Hence

    0 <= E_t(w)-E_t(w-1) <= binom(t-1,2) binom(w-2k-1,t-1).       (4)

An exact version, by inclusion-exclusion on the long gaps, is

    E_t(w)-E_t(w-1) = sum_{j=2}^{t-1} (-1)^j binom(t-1,j)
                                              binom(w-jk-1,t-1).

Indeed (l-1)_+ = sum_{j=2}^l (-1)^j binom(l,j), and each prescribed j-tuple of gaps has the analogous deletion bijection.

Combining (3)-(4) and nonnegative local excess yields, at a nonclique insertion,

    delta_t(v) >= [binom(v-k-3,t-3)
                      - binom(t-1,2) binom(v-2k-1,t-1)]_+.         (5)

The same inequality for w>v replaces the first binomial by binom(w-k-4,t-4) for t>=4. Summing these nonnegative local bounds from v to n gives a stronger graph-dependent cumulative estimate, with the exact error also available. This is the mechanism missed by the previous global excess estimate: only the path sets whose maximum is the current vertex need be subtracted.

For comparison, if t>w-2k, no path selected t-set has three components and E_t(w)=0. The global version of the same identity and forced-merger triple gives the sharp tail bound C_t(G_w)-p_t(w)>=binom(w-k-3,t-3) as soon as the prefix contains T. At t=3 this gives a surplus >=1 for every n by the one-source minimum: the connected triple T has two sources and is additional to the good triples. Equivalently, E_3 can be nonzero but the forced local triple at v has a sharper independent one-source certificate from Agent88.

## 3. Endpoint estimate at every degree

Fix t>=4 and r>=t-1, put d=t-3, and w0=2k+t-1<=n. If the nonclique insertion v<=w0, the sharp tail at w0 gives surplus at least binom(k+t-4,d), and monotonicity of the excess lifts it to n. Otherwise set x=v-2k in [t,r]. By (5) the surplus at n is at least max(0,f(x)), where

    f(x)=binom(k+x-3,d)-binom(t-1,2) binom(x-1,t-1).

On integers x>=t-1=d+2, Pascal's identity gives

    f(x+1)-f(x)=binom(k+x-3,d-1)-binom(t-1,2) binom(x-1,d+1).

The ratio of the second binomial to the first is positive and strictly increasing: its successive ratio is

    x(k+x-d-1) / [(x-d-1)(k+x-2)] > 1,

because the numerator minus denominator is 2x+(d+1)(k-2)>0. Thus the differences of f change sign at most once, from nonnegative to nonpositive; f has its minimum on any finite integer interval at an endpoint. Since f(t-1)=binom(k+t-4,d), we obtain (2) for both early and late insertions. This proves an all-order per-degree bound independently of condition (1).

## 4. Improved uniform band

Assume r>=4 and k>=1+3 binom(r-1,3). This implies k>=r: at r=4 the right hand side is 4, and each unit increase in r increases it by at least 1 by Pascal's identity. Thus r-2<k and A_{r-2,k}(X)=(1+X)^(r-2). For 4<=t<=r+1 set d=t-3 and w0=2k+t-1. If v<=w0, the tail argument above gives surplus >=binom(k+t-4,d)>=binom(r-2,d), as desired.

If v>w0, put x=v-2k so 4<=t<=x<=r. Split k+x-3 available positions into a base block of size r-2 and an extra block of size e=k+x-r-1. Counting selections with zero or exactly one element of the extra block gives

    binom(k+x-3,d) >= binom(r-2,d)+e binom(r-2,d-1).

Here e>=3 binom(x-1,3). In fact condition (1) and Pascal imply

    3 binom(r-1,3) - 3 binom(x-1,3) >= r-x,

since all successive differences from x>=4 are at least 1. Also

    binom(t-1,2) binom(x-1,t-1)
       <= 3 binom(x-1,3) binom(r-2,t-4).

For this last inequality, take a (t-1)-set from x-1 elements with a distinguished pair, add the least other chosen element to that pair to form a triple, record the pair (three choices), and retain the other t-4 elements. This is injective into marked triples and (t-4)-subsets of the remaining x-4 elements, then use x-4<=r-2. The Lean proof instead uses a nested binomial identity and Pascal induction; it does not rely on bounded enumeration.

Subtracting the local error in (5) proves delta_t(v)>=binom(r-2,d). Every other local excess is nonnegative, completing the lower bound. Degree 3 has surplus >=1 as above, and all other degrees outside 3..r+1 need only the ordinary path minimum. For k-trees use the established all-k-tree second-minimum theorem. The known terminal-switch k-tree gives equality simultaneously in every coefficient.

At degree n-k=k+r, the global sharp-tail argument gives at least one surplus for every non-k-tree. This degree is beyond the support 3..r+1 of the claimed gap because k>=4. No non-k-tree can therefore tie the scalar second minimum. The existing k-tree equality classification applies unchanged. In the new band n<=3k, so all single switches in the allowed range are scalar equality graphs. This does not claim a new original-problem solution.

## 5. Formal verification and limitations

The file `CubicBand.lean` defines binomial coefficients by Pascal recurrence. Its theorem `late_insertion` is the all-natural arithmetic inequality underlying Section 4, with parameters a0=x-4, q=r-x, d=t-4 and k. It checks monotonicity, the one-extra-block lower bound, a nested triple count, the marked-pair error bound and the budget inequality. `#print axioms` checks the dependencies; strict Lean 4.36.0-rc2 checking passed. The graph-semantic counting, endpoint monotonicity calculation, and the two existing theorem dependencies are prose mathematics, not formalized end to end. `check.py` is an independent bounded diagnostic only, not the proof. Source scope and priority of the larger maximal-degenerate problem are unresolved; independent persistent reviewers should check the new theorem and its dependencies before canonical integration. The verified-original count is unchanged.
