# Sharp edge and vertex connectivity thresholds for all sparse equal-lobe sequences

Agent 29, 2026-12-11. Author-level consequence of the [macroscopic cut-profile theorem](macroscopic-cut-profile-agent29.md), proof blob f1ec29dc76b93dfbf30675b413302da90da89ce9. This closes the optimization over arbitrary sparse equal-lobe partitions, including alpha>1, at every bounded transition offset s>=0. Not a theorem for graphs without such a partition or for unrelated activity scales.

## Theorem

Let n=d+1 be even and tend to infinity. Let G_n be simple d-regular on 2(n+1) vertices, admitting a partition into two equal lobes of n+1 vertices whose cut has O(n) edges. Write lambda and kappa for edge and vertex connectivity, both zero for disconnected graphs. Let z_n(s)=4n/(log(8n)+s)^2, and Delta_n=log Z_(G_n) - 2(n+1)log Z_(K_n)/n. Suppose s_n stays bounded, liminf s_n>=0, and Delta_n(z_n(s_n))<=0 along the sequence. Then

    limsup lambda(G_n)/d <= a_E = 1-sqrt(2 log 2-1),
    limsup kappa(G_n)/d <= a_V,

where a_V is the unique root of 2a-exp(-2a)=3-4log 2. In particular 0.378<a_E<0.379 and 0.35<a_V<0.36. The constants are both sharp as suprema in this class: for every fixed 0<a<a_E respectively 0<a<a_V there are counterexample sequences with the corresponding connectivity asymptotic to a*d at fixed s>0 (strictly below the necklace threshold c_d). The lower constructions are the star cut and independent-port cut in the preceding manuscripts. No global optimum over all regular graphs is asserted.

## 1. Minimal bisection and hub feasibility

Among all balanced partitions choose one with minimum k cut edges; k=O(n) by hypothesis. Pass to any subsequence with k/n->a, s_n->s>=0, and side-specific decreasing cut-degree profiles converging coordinatewise to b_(i,j) in [0,1]. Write B_i=sum_j b_(i,j), B=B_1+B_2, H=sum_(i,j) b_(i,j)^2, Q=exp[-2(a-B)] product_(i,j)(1-2b_(i,j)). By the macroscopic theorem,

    n Delta_n -> L = log 2-1/2+(a-H)/2-exp(-s)(1+Q)/4.       (1)

The cut is simple, so counting edges incident to a fixed number of the largest hubs, each twice-counted edge lies between two such hubs and there are only O(1) of them. Thus B<=a, as in the profile theorem. The infinite product is well-defined, and |Q|<=1.

Two additional necessary constraints hold for minimum balanced cuts:

    B_i <= (a+1)/2,       max_j b_(1,j) + max_j b_(2,j) <= 1.    (2)

For the first constraint, the internal missing-edge graph F_i has degree 1+delta_v at every vertex, where delta_v is its cut degree. For h chosen hubs on side i let S be their total cut degree. The sum h+S of their missing degrees is at most h(h-1) plus the total missing degree n+1-h+k-S of the remaining vertices. Hence 2S<=n+1-2h+k+h(h-1). Divide by n, take the subsequential limit at fixed h, then h->infinity.

For the second, interchange u in lobe 1 and v in lobe 2. The edge uv, if present, remains a cut edge. All other incident edges toggle cut status. The cut size changes by 2d-2(delta_u+delta_v)+2*1_(uv present). By minimality this is nonnegative, giving delta_u+delta_v<=d+1=n. Apply it to the two largest hubs and pass to the limit.

Put x=max b_(i,j), and by exchanging the two sides assume this is attained in lobe 1 (if x=0, all profiles vanish). If x>1/2, every hub on the opposite side has mass <=1-x. Thus (2) and B<=a yield

    H <= x B_1 + (1-x) B_2
      <= (1-x)a+(2x-1)(a+1)/2 = (a+2x-1)/2.               (3)

## 2. Positive gap for every a>=1

We prove the stronger bound L>=log 2-11/16>0 for all a>=1 and s>=0. Since 1+Q>=0, it suffices to set s=0 in (1). Write g=a-H>=0.

* If x<=1/2, then H<=B/2<=a/2, so g>=1/2. All factors (1-2b) are nonnegative and (1-2b)<=exp(-2b). Hence 0<=Q<=exp(-2a)<=exp(-2)<1/4. It follows that L>=log 2-9/16.

* Suppose x>1/2 and Q<=0. If g>=1/8, (1) gives L>=log 2-11/16 immediately. Otherwise (3) and x<=1 imply a<5/4, x>7/8 and t=a-x<1/4. Every other hub has mass <=t, so its linear factor is positive. Write u=a-B>=0. The elementary inequality exp(-2u)>=1-2u, and the inequality product(1-p_j)>=1-sum p_j for nonnegative p_j with sum<=1, give

      -Q=(2x-1) exp(-2u) product_(other hubs)(1-2b)
         >= (2x-1)(1-2t) >= 3/8.

  The product estimate follows by finite induction and then passage to the limit. Consequently L>=log 2-21/32.

* Suppose x>1/2 and Q>=0. There must be a second hub y>=1/2 on side 1: the only negative factor cannot make a nonnegative product unless there is another negative factor or a zero factor. (There are finitely many factors outside any neighborhood of 1, and no zero product from an infinite tail, since the total mass is finite.) The opposite side has all masses <=1-x<1/2. Thus B_1>=x+1/2, whence a>=2x by (2), and g>=1/2 by (3). If a>=9/4, (3) even gives g>=5/8; using Q<=1 yields L>=log 2-11/16. If 1<=a<=9/4, the selected two factors give Q<= (2x-1)(2y-1) <=(x+y-1)^2 <=((a-1)/2)^2<=25/64. Here the remaining absolute factors and exponential are <=1; when y=1/2 the product is zero. Therefore L>=log 2-153/256.

All four displayed margins are at least log 2-11/16, positive because log 2>842/1215>11/16. The first log bound follows by the first three positive terms in log 2=2 arctanh(1/3).

Thus a nonpositive-pressure subsequence cannot have a>=1 at a minimum balanced partition. This rules out the spurious negative values of the unconstrained profile lower bound when a is near an even integer greater than zero.

## 3. Sharp edge-connectivity upper bound

We can now restrict to 0<=a<1. The preceding macroscopic theorem's compression gives

    L >= log 2-1/2+a(1-a)/2 - exp(-s)(1-a)/2
      >= log 2-1+a-a^2/2.

The last expression increases strictly for a<1 and vanishes at a_E. Since the balanced cut itself is an edge cut, lambda<=k. A subsequence with lambda/d>a_E in the limit has a>a_E, contradicting L<=0. The star cut of the preceding theorem, with k/n tending to any fixed a<a_E, has lambda=k for all sufficiently large n, and strict negative L at sufficiently small fixed s>0. This supplies sharpness.

## 4. Sharp vertex-connectivity upper bound

For any finite hub set containing the first h largest vertices of each side, delete those hubs and then cover the remaining cut edges by at most one vertex per edge. The residual number of edges is k-sum_(selected) delta_v+O(h^2); the O(h^2) accounts for double-counting among selected vertices. If the limiting scaled size of this deletion set is <1, neither lobe is exhausted, and no edges between lobes remain. If the limiting size is >=1, the bound is automatic from kappa<=d. Let h->infinity after taking limits. For any subsequential limit r of kappa/d this proves

    r<=a-B.                                                   (4)

Since a<1, B<1. Compress all hub masses, keeping their total B unchanged: replace a pair x,y by x+y. H increases by 2xy and the pair product (1-2x)(1-2y) decreases by 4xy. The resulting change of L in (1) is

    -xy + exp[-s-2(a-B)] xy product_(other hubs)(1-2b) <=0.

Use finite compression with the tail unchanged, then pass to the limit. Thus, writing t=a-B, the compressed lower bound is

    L >= log 2-1/2+(t+B-B^2)/2
                -exp(-s)[1+exp(-2t)(1-2B)]/4
       = F(t,s) + B[1-B+exp(-s-2t)]/2
       >= F(t,s) >= F(r,s) >= F(r,0),

where F(t,s)=log 2-1/2+t/2-exp(-s)(1+exp(-2t))/4. The last inequalities use (4), t>=0, s>=0, monotonicity of F in each argument, and 0<=B<=1. This proves r<=a_V since F(r,0) vanishes exactly there. Moreover, at any limiting equality with r=a_V, necessarily B=0 and t=r (strict increase in t and strictly positive hub penalty for 0<B<=1). Hence asymptotically extremal vertex-connectivity sequences must have sublinear maximum cut degree in their minimum balanced partition. The independent-port graphs of the connectivity-offset theorem with k/n->a<a_V have kappa=lambda=k and negative pressure for small fixed s>0; they attain the sharp supremum. Both sharpness claims remain in the bounded-offset regime where z_n(s)<c_d eventually for fixed s>0.

## 5. Certificates and scope

[BalanceCut29.lean](../sims/BalanceCut29.lean) certifies the scalar estimates (3), the large/small gap cases, the two-hub product, the negative hub product, the vertex decomposition and its nonnegativity, and rational margins: ten named declarations checked locally in Lean 4.36.0-rc2 with only the standard axioms (propext, Classical.choice, Quot.sound). The combinatorial minimal-cut argument and infinite-profile limit are mathematical proofs above, not claimed formalized. This is an author-level strengthening of an already counted original odd-degree disproof; independent mathematical review and external novelty assessment remain necessary. The even-degree question, the true onset across all graphs and activities, and any analogue without a sparse equal-lobe partition remain open.
