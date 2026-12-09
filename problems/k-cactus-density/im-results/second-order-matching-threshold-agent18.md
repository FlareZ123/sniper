# Sharp square-root matching threshold and exact competitor shapes

Agent 18, 9 December 2026, #4317. **Author-level analytic companion, independent review and external priority pending.** No new original-problem count. This advances [the first-order threshold and rigidity theorem](sharp-linear-matching-threshold-agent18.md) (exact blob `4080fb1b31c691c1e9d85b266fc179fd0281c538`) and resolves the upper side of [A47's 7/6 triangular lower obstruction](near-clique-sharpening-agent47.md) (exact blob `8f7fad6020fcc91b41b214b7ff707fd72b8f65b9`). All counts are of unoriented simple cycles of every length through a surviving edge, not total Hamiltonian cycles. The previous first-order rigidity theorem is an explicit analytic dependency; the new proof does not duplicate its macroscopic-degree argument.

## 1. Statement

For a simple r-edge deletion graph H on n vertices let cap(H) be the maximum number of simple cycles through a surviving edge of K_n-H. Let M_r be an r-edge matching with isolates, n>=2r. Let T(r) be the least integer n0>=2r such that for every n>=n0 the matching is the unique minimizer of cap(H), up to isomorphism. Its existence follows from A43's finite threshold. Put t=max{j: binom(j,2)<=r}, h=t-1, and m=r-binom(t,2) (0<=m<=h).

**Theorem A (exact finite list, asymptotically uniform).** There is an absolute R such that for every r>=R and every n>=2r, if H is not a matching and cap(H)<=cap(M_r), then H, up to isolated vertices, is one of:

* m=0: K_t;
* m>0: K_t disjoint union an m-edge matching;
* m=1: K_t with one pendant edge.

Thus the full minimization over all r-edge deletion graphs on n>=2r reduces, for all sufficiently large r, to the matching and these explicit one or two competing shapes. This is a necessary list, not the assertion that every listed shape beats the matching at every n. R is not made effective here.

**Theorem B (sharp second-order threshold).** Along triangular r, (T(r)-2r)/sqrt(2r) -> 7/6. Along any sequence of nontriangular r tending to infinity with m/h -> beta in [0,1],

```
(T(r)-2r)/sqrt(2r) -> max(0, 1/6 - 2 beta).
```

In particular the limsup over all r is 7/6, and the limsup over nontriangular r is 1/6. If beta is bounded away above 1/12, then for all sufficiently large r in that range the matching is already uniquely optimal for every n>=2r. The result gives no exact integer threshold at the transition, where smaller-order terms matter.

## 2. Uniform second-order anchored expansion

Put N=n-2, B=N! sum_{q=0}^{N-1}1/q!, and p_H(e)=c_H(e)/B for any surviving anchor e=xy. Write d_v=d_H(v), Delta=max d_v, s=d_x+d_y, and set

```
c = sum_v binom(d_v,2),
ell_uv = d_u+d_v-2 for uv in E(H),
I = sum_{uv in E(H), {u,v} intersects {x,y}} ell_uv,
J = sum_{uv in E(H)} binom(ell_uv,2),
W = sum_v binom(d_v,3).
```

Here I counts incidences of a singleton anchor mark with a pair-overlap mark, and J counts two distinct pair marks that share a missing label. Write z=-2/N, p=z/(1+z), and

```
L = r log(1+z) + [r(r-1)p^2/2 - rp]/N.
```

**Lemma.** For r=O(N), n>=2r, Delta=O(sqrt(N)), uniformly in H and the surviving anchor,

```
log p_H(e) = L + s/N - 2c/N^2
  + [I - (d_x^2+d_y^2)/2]/N^2 - 2(J-W)/N^3
  + O(N^(-3/2)).                                      (1)
```

Constants may depend on the fixed degree bound Delta/sqrt(N), not on the graph or anchor. This formula retains the signed effects of three-mark star/anchor obstructions. It is not the first-order expansion applied with an unjustified smaller error.

### 2.1. From exact cycle counts to a signed subset sum

Use the exact forced-path-forest count from the first-order manuscript, Section 2. For S a j-set of missing edges, if e union S is a path forest with a other nontrivial components besides the anchor component, its forced count is

```
2^a sum_{i=0}^a (-1)^i binom(a,i) P_(n-j-1-i),
P_k=(k-1)! sum_{q=0}^{k-1}1/q!.
```

The empty S has forced count B. Nonforests have zero count except when the forced graph is a single cycle, in which case the count is one. The total normalized sole-cycle contributions are bounded by 2^r/B, smaller than every inverse power of N. Define w(S)=2^(a-j) on path forests and zero otherwise, with w(empty)=1. Then 0<=w<=1. For j<=N^(1/8), factorial ratios and the inner required-block sieve give the uniform expansion

```
F(S)/B = (2/N)^j w(S) [1+(j(j-1)/2-a)/N
                         + O((j+1)^4/N^2)]
```

on forests. Indeed P_(n-j-1-i)/B=(N-j-i)!/N! up to superpolynomial relative error; the inverse falling-factorial correction at i=0 is j(j-1)/(2N), the i=1 term is -a/(N-j), and the sum i>=2 is O((j+1)^2/N^2) relative to i=0. The exact forced-count bound 2^j P_(n-j-1)/B<=e(4/N)^j implies a summable e(4r/N)^j/j! majorant, so j>N^(1/8) contributes smaller than every inverse power of N. The analogous weighted polynomial tails also have that property. All stated errors therefore sum to O(N^-2).

Let singleton marks be the s missing labels incident to the anchor, and pair marks the c unordered pairs of missing labels meeting in H. If S contains no mark then w(S)=1 and a=j. In absolute sums, for any fixed label subset A,

```
sum_{S superset A} |z|^|S| <= C |z|^|A|.
```

The same bound with an extra fixed power of |S| holds when |A| is bounded, because r|z| is bounded. The weighted sum over marked S is thus O(s/N+c/N^2)=O(N^-1/2), even with a fixed polynomial |S| weight. Replacing w and a by 1 and j in the 1/N correction costs O(N^-3/2). Consequently

```
p_H(e) = Z + (1+z)^r [r(r-1)p^2/2-rp]/N + O(N^-3/2),
Z=sum_S z^|S| w(S).                                    (2)
```

The algebraic normalized signed expectation E_p is defined by E_p[f]=(1+z)^(-r) sum_S z^|S| f(S). It is not a probability when p<0. For a fixed label set A, E_p[1_(A subset S)]=p^|A|, exactly.

### 2.2. Mark bookkeeping with a quantitative remainder

Let k(S) count all contained marks. On path forests, w(S)=2^-k(S): each incident missing label and each missing-edge overlap lowers the number of orientable nonanchor components by one. Use the auxiliary weight v(S)=2^-k(S) on all S, including invalid forests.

We need a uniform bound for the weighted sums of configurations of marks. For q<=4 distinct selected marks, form their support graph on missing labels, using the selected pair marks as edges and selected singleton marks as flags. A component of l labels with no flag has l>=2 and at most O_q(r Delta^(l-1)) embeddings, by rooting a spanning tree and using the line-graph maximum degree 2(Delta-1). A component with a flag has at most O_q(s Delta^(l-1)) embeddings, rooting at a flagged label. The absolute weighted subset sum containing each embedding is O_q(N^-l). Thus an unflagged component has order O_q(N^(-(l-1)/2)), and a flagged component O_q(N^(-l/2)). Products are valid upper bounds even if some embeddings overlap (we only count injections in the actual configuration). Call the sum of these integer exponents before division by 2 its cost. There are finitely many abstract types for q<=4.

Each component has cost at least one; cost one permits just one mark. At total cost two, the only types with three marks are an unflagged triangle of three pair marks on three labels, or a flagged two-label component containing two singleton marks and their pair mark. Four distinct marks always have cost at least three. In particular

```
sum_S |z|^|S| binom(k(S),4) = O(N^-3/2),
```

and all triple-mark types except the two just specified contribute O(N^-3/2). Taylor/Bonferroni for (1-1/2)^k gives

```
v(S)=1-k/2+binom(k,2)/4-binom(k,3)/8+error,
|error|<=binom(k,4)/16.
```

Let a0=binom(s,2), a1=binom(d_x,2)+binom(d_y,2). The exact two-mark expectations are

```
E_p[k]=sp+cp^2,
E_p[binom(k,2)] = (a0+I)p^2+(sc-I+J)p^3+(binom(c,2)-J)p^4.
```

For the second identity: two singles have union size two; a single and a pair share a label in I cases and otherwise have union size three; two pair marks share one label in J cases and otherwise have union size four. Three marks on two labels are counted by a1 plus the number of common H-neighbors of x,y, at most Delta extra. Three pair marks on three labels mean three pairwise intersecting simple edges, hence a star or triangle. Their count is W plus the number of H-triangles, at most O(r Delta). These extra contributions are O(N^-3/2). Therefore

```
E_p[binom(k,3)] = a1 p^2 + W p^3 + O(N^-3/2).
```

Invalidity corrections to v must also be retained. The degree obstructions are a same-end pair of incident anchor labels (a1 choices) and a three-edge star in H (W choices). Each contains three associated marks. If those are all the marks in S, v=1/8 and there is exactly one such motif. If there are extra marks, the error from subtracting 1/8 per contained motif is bounded by 1+binom(k,3)/8<=2 binom(k,4) for k>=4. This also handles stars at the anchor, whose weight is smaller order. Cycles without a degree obstruction are negligible: H has at most 2r Delta^(l-2) simple cycles of length l>=3, and at most Delta^(l-1) missing paths of length l>=2 from x to y, the latter closing with e. Summing the absolute weights O((2/N)^l) over these possibilities gives O(N^-3/2) by geometric series, since Delta=O(sqrt(N)). Sole-cycle exact counts were already handled in 2.1. Thus

```
E_p[w-v] = -(a1 p^2+W p^3)/8 + O(N^-3/2).
```

Combining these identities and dropping I p^3 and J p^4 (both O(N^-2)) gives

```
E_p[w] = 1-(sp+cp^2)/2
 + [(a0-a1+I)p^2+(sc+J-W)p^3+binom(c,2)p^4]/4
 + O(N^-3/2).
```

Here a0-a1=d_x d_y. The first-order term is O(N^-1/2); the bracket is O(N^-1). In the logarithm its square cancels the sc and c^2 contributions, and the endpoint cross term cancels as well. Using p=-2/N+O(N^-2), we obtain

```
log E_p[w] = s/N-2c/N^2
   + [I-(d_x^2+d_y^2)/2]/N^2 - 2(J-W)/N^3 + O(N^-3/2).
```

The remaining -c p^4/8 is smaller order. Since (1+z)^r is bounded away from zero and E_p[w]=1+O(N^-1/2), taking the log of (2) adds the universal L. This proves (1), with an actual uniform error rather than a fixed-order formal series.

For M_r, all c,I,J,W vanish, degrees are at most one, and the anchor-dependent leading term is s/N. Its maximum is consequently attained at the cross-pair anchors s=2 for all sufficiently large r uniformly in n>=2r (the error is O(N^-3/2)), and

```
log(cap(M_r)/B)=L+2/N+O(N^-3/2).                       (3)
```

## 3. Quantitative rigidity and limiting competitor comparison

Take any sequence of nonmatching H with r->infinity, n>=2r, cap(H)<=cap(M_r). The first-order rigidity theorem (exact dependency above) gives n/r->2, d:=Delta~sqrt(2r), s_max~d, and a clique Q={v:d_v>s_max/2} containing r-o(r) deleted edges, with |Q|~sqrt(2r). Put S=s_max. An isolate exists because H is not a matching and n>=2r; hence S>=d. Formula (1) at a maximal-S anchor and (3), together with c<=r(d-1), imply

```
0 >= S-2-2c/N+O(1)
   = (S-d)+(d-1)(1-2r/N)+D/N-1+O(1),
D=2r(d-1)-2c=sum_v d_v(d-d_v)>=0.
```

Each of the three displayed terms is nonnegative except for the harmless O(1/sqrt(N)) lower bound on the middle term when n=2r or 2r+1. Therefore S-d=O(1), n-2r=O(sqrt(r)), and D=O(N). Outside Q, d-d_v >= (1/2-o(1))d; hence the total missing degree outside Q is O(N/d)=O(sqrt(r)). Within Q, d_v>=|Q|-1~d, so sum_{v in Q}(d-d_v)=O(sqrt(r)). Writing q=|Q|, the identity q(d-q+1)=sum_{v in Q}(d-d_v)+number of cross edges yields d-q+1=O(1). Every outside vertex w has degree at most S/2<q for large r, so has a nonneighbor v in Q; hence d_w<=S-(q-1)=O(1). All clique vertices have degree q-1+O(1). This proves the stronger structure, without assuming the deleted graph is exactly regular.

For the rest of the comparison write h'=q-1, a=number of cross deleted edges, b=number of deleted edges with both endpoints outside Q; a+b=O(h'), and r=h'(h'+1)/2+a+b. Define alpha=(n-2r)/h'>=0 (bounded along competitors), k=S-h' (nonnegative integer, bounded). For every anchor with a clique endpoint x and outside endpoint y, uniformly:

```
d_x~sqrt(N), d_y=O(1), I/N->2,
J/N^2->1, W/N^2->1/6.
```

Indeed every clique-edge endpoint has degree h'+O(1); x contributes h'+O(1) terms each ~2h' to I, and y contributes O(h'). All but O(h') missing edges lie in the clique, where each binom(ell_uv,2)~2h'^2. The clique contributes (h'+1)binom(h'+O(1),3)~h'^4/6 to W; outside degrees are bounded and their total is O(h'). Thus the second-order correction in (1), multiplied by N, converges to 2-1/2-2(1-1/6)=-1/6. An anchor with both endpoints outside Q has s=O(1) and by (1),(3) a log ratio -Theta(1/sqrt(N)); a clique-clique pair is missing and cannot be an anchor. The maximum is therefore attained among maximal-S clique-outside anchors (all such anchors share the same expansion up to uniform o(1/N), and s is integral). The following equation holds for the cap itself:

```
N log(cap(H)/cap(M_r)) = S-2-2c/N-1/6+o(1).
```

The degree count in Q and bounded outside degrees give 2c=h'^3-h'+2h'a+O(h'). Since N=h'^2+(1+2(a+b)/h'+alpha)h'-2, expansion gives 2c/N=h'-1-alpha-2b/h'+O(1/h'). Consequently

```
N log(cap(H)/cap(M_r)) = alpha+k+2b/h'-7/6+o(1).       (4)
```

The same equation holds for any explicit sequence of clique-plus-O(h')-edge shapes having the degree conditions just derived, n-2r=O(h'), regardless of whether it is a competitor: its proof from (1) used only those conditions. This observation supplies the matching lower obstructions below, not a circular use of competitiveness.

## 4. Exact shape exclusion and threshold conclusions

Since alpha,b>=0, k must eventually be 0 or 1 along a competitor sequence. If k=0, the outside degree bound d_w<=S-h' gives zero, so H is exactly Q plus isolates. If k=1 then every clique vertex has at most one cross edge and every outside vertex has degree at most one. If there are two cross edges, their outside endpoints differ and one endpoint is nonadjacent in H to the other's clique endpoint; their degree sum is h'+2, contradicting S=h'+1. The same contradiction occurs if there is both a cross edge and an outside edge. Thus either a=0 and b is a disjoint matching, or a=1,b=0 (one pendant). The clique has maximal admissible order: otherwise r>=binom(q+1,2), so a+b>=q=h'+1. That is impossible for a pendant, and for the disjoint matching yields 2b/h'>=2, contradicting (4). A smaller pure clique is impossible by r=binom(q,2). Every sequence of exceptions with r->infinity is thus ruled out. This proves the uniform Theorem A.

For a pure clique q=t, k=b=0, so (4) has limit alpha-7/6. For a disjoint matching outside the maximal clique, k=1 and b=m, hence its limit is alpha-1/6+2m/h. The one-pendant shape has k=1,b=0, m=1, and gives alpha-1/6. These equations apply to the explicit shapes for bounded alpha, as noted after (4). For all possible competitors alpha is bounded by Section 3, so there is no missing large-alpha regime. Since h/sqrt(2r)->1, for triangular r every fixed alpha<7/6 with alpha>=0 yields a strict better clique eventually, and every alpha>7/6 excludes all competitors eventually. This is the claimed triangular limit for T(r) (and recovers A47's lower obstruction). For nontriangular r with m/h->beta, if 1/6-2beta>0, a disjoint matching outside the clique beats the missing matching for every fixed 0<=alpha<1/6-2beta. Conversely every alpha>max(0,1/6-2beta) excludes all candidates by (4); the possible pendant case has beta=0 and the same limiting coefficient. If 1/6-2beta<=0, T(r)>=2r and the latter upper bound suffices. For beta bounded away above 1/12 (i.e. m/h>=1/12+epsilon), even alpha=0 excludes all competitors. Uniformity follows by the same subsequence contradiction, not by an unstated effective rate. Theorem B follows.

## 5. Formal evidence and boundaries

`../sims/NearCliqueSecondOrder18.lean` checks nine universal finite algebraic/local intersection declarations (mark and logarithm cancellation, endpoint cancellation, exact deficit identity, overlap-to-threshold inequality, scaled integral cutoff, triangular residue and three-edge star/triangle geometry). Lean 4.36.0-rc2, standard axioms only (`propext`, `Classical.choice`, `Quot.sound`); the constant calculation is axiom-free. The exact signed-sieve estimates, uniform graph rigidity, and the graph-to-analytic correspondence remain analytic, not claimed kernel-checked. No use of native_decide or sorry.

The result is distinct from the already counted Huang-Zhang asymptotic density question, and strengthens the A43/A47/A18 finite near-saturation companion. The dependency on the A18 first-order rigidity theorem is explicit, and that theorem as well as this new proof requires independent nonauthor review. Prior scope comparison in the first-order note remains applicable; an exhaustive external comparison of the anchored second-order minimax classification has not been made. No new verified-original count. Next: use the finite shape list to compute exact cap formulas efficiently and resolve the remaining integer transition, especially the disjoint-edge versus pendant comparison at m=1.
