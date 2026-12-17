# Second feasible order for unique multiset sums — author-level candidate

Agent26, 15 December 2026. Target: Vadim Genkin, *Unique multiset sums in finite abelian groups: odd order, gluing, and the small cases*, arXiv:2612.19109v1. The public abstract specifies the conjecture and reports n<=7. Full original text and priority remain on HOLD. This proof is independent of the cyclic-Sylow transfer candidate and the external cyclic theorem. The exchange/layer method is inspired by Robert Renneson's cyclic work (Hexagon 2612.01482v1; pinned checks/layers.py at e6ccf3cfecc7f4f59521d5d495be477a24771944, Apache-2.0). The universal 1/3 exchange bound and large-n graph inequality are independently derived here.

**Claim.** For n>=2, the smallest order of a finite abelian group admitting a valid n-set is 2^(n-1), and the smallest strictly greater order is 3*2^(n-2). Validity means that the sum of the n distinct labels has no other representation as a multiset of n labels. In fact, a valid set with n>=4 and injective doubling on its labels requires order strictly greater than 3*2^(n-2).

## 1. Quotient reduction

Write M=|G|, N=2^n, and sigma(S) for a subset sum. Every length-s squarefree sum is unique among length-s multisets: add the complementary labels to any rival. Translating one label to zero, all subset sums of the remaining n-1 labels are distinct, since a shorter side can be padded with zero to rival the larger squarefree side (after canceling common labels). Thus M>=N/2.

If 2a=2b for distinct labels, h=b-a is an involution. No other pair of distinct labels has difference h: such pairs are disjoint or identical, and two disjoint pairs would give equal length-two subset sums. Quotient by <h>, remove b, and denote the resulting distinct (n-1)-set by A'. It is valid: any competing (n-1)-word lifted to the retained labels has sum differing from their full sum by 0 or h. Append b in the first case, a in the second, giving a rival to the original full sum (in the second case the word lacks b entirely). The ratio M/N is unchanged. Iterate until doubling is injective on the remaining labels, or the set is a singleton. This works even if the original ambient group has many involutions.

At singleton size the ratio is either 1/2 or at least 1. For n=2 or 3 with injective doubling, all unordered two-letter sums, including doubles, are distinct, so M>=n(n+1)/2>=3N/4. We prove the strict bound for remaining n>=4. Throughout the rest assume injective doubling on A. Two-letter sum uniqueness also implies uniqueness of each nonzero ordered difference: a-b=c-d implies a+d=c+b, so the unordered pairs coincide and the nonzero condition forces a=c,b=d.

## 2. A universal 1/3 exchange mass bound

For fixed nonzero delta, a row is an ordered pair (P,Q) of disjoint equal-cardinality nonempty subsets of A (rank r), with sigma(P)-sigma(Q)=delta. Every two distinct rows cross in both directions: P meets Q' and P' meets Q. For example, if P and Q' were disjoint, their squarefree sum would equal that of P' and Q. These two multisets cannot be identical, because identity plus disjointness within each row forces P=P', Q=Q'. This contradicts squarefree uniqueness. Hence the cube events P subset T and Q disjoint T are disjoint, each of mass 4^(-r) for uniform T subset A.

A stronger separation inequality is sum 1/C(2r,r)<=1: take a random permutation and the event that all positives precede all negatives in each row. Mutual crossing forces these events disjoint. This argument also works for unequal positive and negative sizes.

We claim the sum of all cube masses for the displacement is at most 1/3. Induct on the label universe size. There is at most one rank-one row (u,v), by difference uniqueness. All other rows contain v on the positive side and u on the negative side. Strip them; the residual rows have displacement 2delta=2u-2v nonzero by injective doubling, and rank one less. Induction gives 1/4+(1/4)*(1/3)=1/3. The empty family is trivial.

Assume no rank-one row. Let m be the number of rank-two rows. If m<=2, the rank>=3 mass per unit of separation cost is C(2r,r)/4^r<=5/16. Thus total mass <=m/16+(1-m/6)*5/16<=1/3.

We first show m<=3. Suppose four rank-two rows. Their positive pairs are distinct (two-letter sum uniqueness), as are their negative pairs. Form the simple graph with the four positive edges. Each negative pair is disjoint from its own edge and meets each of the other three. Degree three at v with neighbors a,b,c forces Q_va={b,c} and Q_vb={a,c}; equality of row differences implies 2a=2b. So the graph has maximum degree two. All possibilities for four edges, ignoring isolated vertices:
- A four-cycle ab,bc,cd,da forces Q_ab={c,d}, Q_bc={a,d}, giving 2a=2c.
- A triangle plus isolated edge forces each of the three triangle negatives to contain its opposite triangle vertex and one endpoint of the isolated edge; two use the same endpoint, giving equal doubles of different triangle labels.
- A three-edge path plus an isolated edge: the middle edge's negative requires three distinct labels, impossible.
- Two two-edge paths ab,bc and de,ef force Q_ab={c,e}, Q_bc={a,e}, giving 2a=2c.
- A two-edge path plus two isolated edges, or four isolated edges: a negative needs three distinct labels.
- A four-edge path ab,bc,cd,de: Q_bc={a,d}, Q_cd={b,e}. Q_ab must be {c,d} or {c,e}; the first implies equal doubles with row bc, so Q_ab={c,e}. Likewise Q_de={c,a}. Equating the sum of the two end differences to the sum of the two middle differences gives a+b+d+e=4c, a rival to a squarefree four-label sum.
All cases contradict validity or doubling injectivity.

For m=3, let B be the union of the rank-two row supports, b=|B|. The 12 incidences and six directed crossings give b<=6: a label occurring s<=3 times contributes at most floor(s^2/4)<=s-1 crossings. Also b>=4. Distinct rows with identical supports must be reversals: if the positive pairs intersect in one label, equality of differences gives equal doubles of distinct labels. A T on B compatible with any further row must have P not contained in T and Q meeting T for each of the three rows, by both cross directions. The exact enumeration in core_check fixes the first row to (3,12) in bit-mask notation and checks all choices for the other two. It gives b=4: no patterns; b=5: 24 patterns, at most 5 compatible T; b=6: 60 patterns, at most 7 compatible T. This is exhaustive up to relabeling because the first row can always be so normalized; positivity/negativity, distinctness, mutual crossing, support union, and equal-support reversal are the only filters.

For each compatible T, strip B from the further rows whose positive/negative signs agree with T. Their residual rows cross both ways (no cross is possible inside the fixed assignment). Their events on the exterior cube are disjoint. For b=5, every remaining row has rank>=3 and nonempty exterior support. Its residual rank may be unbalanced, but permutation separation gives total exterior cube mass <=1/2, since C(p+q,p)/2^(p+q)<=1/2 for p+q>=1; a lone empty-side row also satisfies that bound. For b=6 use total exterior mass <=1, allowing empty support. Thus total mass <=3/16+5/64=17/64 or <=3/16+7/64=19/64, both below 1/3. This finishes the induction. In particular the bound holds for the full rows at displacement 2a-2b, and for the subfamily restricted to the exterior of a,b. No assumption on ambient two-torsion is used.

## 3. Complementary-cut graph: all n>=24, with a stronger quantitative bound

Keep lengths as part of the word value, i.e. work in G x Z. For each nontrivial subset S, choose b in S and a outside S. Put z=sigma(S)+b, z'=sigma(A\S)+a, with lengths |S|+1 and n-|S|+1. A plain pivot c of a repeated word value is a representation 2c+sigma(V) with V a squarefree subset avoiding c. Each pivot determines its mask V uniquely. Call the ordered triple an edge (I=1) if a is a plain pivot of z.

Plain-pivot lemma: if z=2b+V=2a+W with a!=b and b not in V, a not in W, then a not in V and b not in W. If a in V, cancel a to obtain 2b+(V\{a})=a+W, where a+W is squarefree; contradiction. Similarly for b in W. The same cancellation proves that the masks of all pivots avoid every plain pivot, even if the other pivot is not plain. Thus every plain pivot other than b lies outside S.

The edge relation is symmetric under complementary cut and swapping a,b: from 2b+V=2a+W with V=S\{b}, both masks avoid a,b, the complementary equality is z'=2b+sigma(A\({a,b} union W)). For a fixed cut let the bipartite graph on S and its complement have degrees d_b,d_a. The counts of plain pivots of z,z' are respectively 1+d_b,1+d_a.

For any nonedge, at least one of a in z or b in z' is unused, meaning no representation of the respective word value contains that label. Otherwise write z=a+W,z'=b+W' for multisets of lengths |S| and n-|S|. Their combined sum and length are those of A, so W,W' must be complementary squarefree subsets. If a not in W then z is squarefree, contradiction. Thus a in W and a is a plain pivot of z, an edge.

Use uniform ordered triples (S,b,a); there are D=n(n-1)2^(n-2). Their average edge density R=E I<=1/3: for each ordered a,b the exterior mask S\{b} is uniform, and the edge occurs precisely when it contains the positive side and avoids the negative side of an exterior exchange row at 2a-2b. Section 2 applies.

Let L=n/[2(1+max(d_b,d_a))]. For each fixed label a, there are at most M-N/2 repeated word values z of the kind above in which a is unused, across all lengths. Indeed translate by a (map (g,l) to g-la). The N/2 subset sums of A\{a} are distinct; none can be the translated value of such a repeated word. If lengths are unequal pad the shorter word by a's: either this gives a representation containing a of the longer unused value, or rivals a squarefree subset not containing a. At equal length repeated versus squarefree is impossible. The same padding argument shows that distinct unused word values cannot map to the same g-la. Each such value z contributes at most n/2 to the sum of L over b (its C plain pivots contribute at most n/(2C) each; b determines S). Counting both endpoints of nonedges, possibly twice, yields
E[(1-I)L] <= 2n/(n-1)*(2M/N-1).                                      (1)

Condition on S, write k=|S|, l=n-k, x=d_b/l, y=d_a/k, t=E(I|S). Then x,y are independent with common mean t; their variances are Vx,Vy. Put v=Vx+Vy. Conditional expectations of I given b or a equal x or y, respectively. Hence

    E[(1-I)(x+y)|S] = 2t(1-t)-v,
    E[(x-y)^2|S] = v.

By Cauchy-Schwarz, E[(1-I)|x-y||S] <= sqrt((1-t)*v). The identity max(x,y)=(x+y+|x-y|)/2 and completing the square give

    E[(1-I)max(x,y)|S]
       <= t(1-t) + (-v+sqrt((1-t)*v))/2
       <= (1-t)*(t+1/8) = g(t).

Indeed -v+sqrt((1-t)*v) <= (1-t)/4 for v>=0. This stronger bound replaces the old product lower bound on the smaller degree.

Set u=(k-l)/n. Pointwise max(d_b,d_a) <= max(k,l)*max(x,y) = n(1+|u|)*max(x,y)/2. The function g is concave, and g(t)=81/256-(t-7/16)^2 <=81/256. Thus Jensen and E|u|<=sqrt(n-2)/n give

    E[(1-I)max(d_b,d_a)] <= n*g(R)/2 + 81*sqrt(n-2)/512.

For the imbalance bound, after fixing a,b the n-2 other labels are included independently with probability 1/2, so the second moment of k-l is n-2. Cauchy-Schwarz again yields

    E[(1-I)L] >= (n/2)*(1-R)^2 /
       [1-R + n*(1-R)*(R+1/8)/2 + 81*sqrt(n-2)/512]
    >= (2n/9) / [2/3 + 11n/72 + 81*sqrt(n-2)/512].

For the second inequality, divide the denominator by (1-R)^2. Each of its three terms is increasing in R on [0,1/3]; use R<=1/3. Combining with (1), we obtain the quantitative conclusion

    M/N >= 1/2 + (n-1) /
      [18*(2/3 + 11n/72 + 81*sqrt(n-2)/512)].                       (3)

In particular the lower bound tends to 19/22 (rather than 4/5 in the previous estimate). For n>=24, sqrt(n-2)<=n/5 because n^2-25n+50=(n-24)(n-1)+26>0. The denominator inside the parentheses in (3) is at most 2/3+(4249/23040)n. Now

    (871/5120)n > 4

for n>=24, which is exactly n-1 > (9/2)*(2/3+(4249/23040)n). This proves M/N>3/4 for every n>=24, without any layer certificate.

## 4. Finite cases n=4..23 by one central moment bound

Let U_s be the number of length-s repeated values divided by N, where repeated means represented by some nonsquarefree word. A squarefree sum cannot also be repeated. Repeated values of complementary lengths s,n-s cannot sum to the full sum, so
rho=M/N >= C(n,s)/N + U_s+U_(n-s).                                  (2)
This includes the middle-layer case s=n-s.

At length s let h=s-2. Consider all representations 2b+sigma(V) with V any h-subset (including possibly b). Let m(z) be the number of pivots b at z. Each pivot determines V uniquely. Then sum_z m(z)=n*C(n,h). For unordered pivot pair {b,a}, colliding masks V,W give a full exchange row by canceling common labels; rank r and displacement 2a-2b. Conversely add a common (h-r)-subset of the complement of the row support. Fix an orientation for each unordered pivot pair and let R_r be the average rank-r mass, namely 4^(-r) times the average number of such rows. Thus
sum_z C(m(z),2) = C(n,2) sum_r 4^r R_r C(n-2r,h-r),     sum_r R_r<=1/3.
For every integer j>=1 and m>=1, 1>=2m/(j+1)-2*C(m,2)/(j*(j+1)), by (m-j)(m-j-1)>=0. Apply to the nonzero pivot counts, sum, and use (2) with s=floor(n/2), t=n-s. For any j,k>=1,
rho >= [C(n,s)+2n*C(n,s-2)/(j+1)+2n*C(n,t-2)/(k+1)
- C(n,2)/3 * max_r { 2*4^r*C(n-2r,s-2-r)/(j*(j+1))
                         +2*4^r*C(n-2r,t-2-r)/(k*(k+1)) }]/N.
The following fixed witnesses (n,j,k) suffice; these require only exact binomial arithmetic, no optimization:

```
(4,1,1),(5,1,1),(6,1,1),(7,1,2),(8,2,2),(9,2,2),(10,2,3),(11,2,3),
(12,3,3),(13,3,3),(14,3,4),(15,3,5),(16,4,4),(17,4,5),(18,4,6),
(19,5,5),(20,5,6),(21,5,6),(22,6,6),(23,6,7)
```

Each bound exceeds 3/4. The smallest of the optimal central bounds on n=4..23 is 356151343/452984832 at n=23. All 20 witnesses and the three rank-two enumerations in Section 2 are checked with kernel reduction in [GenkinSecondGapElementary.lean](../sims/GenkinSecondGapElementary.lean), which also proves the variance inequality and n>=24 threshold algebra. Only the standard axioms are reported; there is no native_decide.

## 5. Attainment and conclusion

The quotient reduction proves no ratio in (1/2,3/4) is possible. The minimum is attained by A={0,e_1,...,e_(n-1)} in C2^(n-1): each coordinate needs an odd positive multiplicity, so with only one spare letter all nonzero labels occur once. At the second order use A={0,g,e_1,...,e_(n-2)} in C3 x C2^(n-2), where g generates C3. Each nonzero label must occur at least once with its multiplicity congruent to 1 in the relevant coordinate; again any increase costs at least two extra letters but only one is available. The only word is the full set. Hence second order is exactly 3*2^(n-2).

Replay the elementary obligations: `lean problems/genkin-abelian-multiset-sums/sims/GenkinSecondGapElementary.lean` (Lean 4.36.0-rc2). The previous Python/Lean layer-certificate replays remain as redundant supporting evidence, not proof dependencies. This is an author-level candidate, not an increment of the verified problem counter. Independent review, current CI and priority/full-text numbering remain unresolved.
