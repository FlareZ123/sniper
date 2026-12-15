# Exact high-degree exclusion at density 1/8 (A142)

Status: new author proof, exact integer verification locally passed; independent review requested. A41 independently reached the same numerical upper 1000/437 concurrently (with different certificates). The distinct contributions here are the exceptional-color lemma and elimination of all artificially high vertices at the critical density 1/8, not another original solution.

## 1. Exceptional-color lemma

Let a,m be positive integers, m<=a, n=2a+m+1, and suppose a three-coloring of K_n contains no two-colored D(a,a). Write d_c(v) for color-degree and N_c(v) for its neighbor set. For a c-nonedge uv the exact obstruction is: d_c(u)>=a+m, d_c(v)>=a+m, or |N_c(u) intersect N_c(v)|>=m. Let H_c={v:d_c(v)>=a+m}. These classes are disjoint by 2(a+m)>n-1.

**Lemma.** If a<=7m/2, every color-degree is at least m.

If d_i(w)<m, then w is low in i, and every other low vertex of i must be joined to w by i. Thus L_i=V minus H_i has size ell<=m, H_i has size >=2a+1. There cannot be two such exceptional colors, since 2(2a+1)>n. Moreover every vertex in L_i has i-degree >=ell-1: this is trivial for degree >=m, and follows from the same argument for degree <m.

Fix v in H_i. Its other two degrees p=d_j(v)=m+x,q=d_k(v)=m+y satisfy x,y>=0 and x+y<=e=a-2m. If e<0 this is already impossible. Put r=|N_j(v) intersect H_k| and s=|N_k(v) intersect H_j|. Each vertex of N_j(v) minus H_k has at least m common k-neighbors with v, hence at most y k-missing edges into N_k(v). Similarly each vertex of N_k(v) minus H_j misses at most x j-edges into N_j(v). The crossing rectangle therefore satisfies

    (p-r)(q-s) <= y(p-r)+x(q-s),

equivalently (m-r)(m-s)<=xy. Here r,s<=ell<=m, and expanding gives r+s>=m-xy/m>=m-e^2/(4m)>=7m/16. All these r+s edges go from H_i into the other high classes, with the third color at both ends. At a recipient in H_j or H_k, the entire degree outside its own high color is <=a, of which at least ell-1 is color i. Thus it can receive at most a-ell+1 of these edges. Summing yields

    (2a+1)*7m/16 <= ell(a-ell+1) <= m(a-m+1).

The last inequality follows from ell<=m and a>=2m. But 7(2a+1)>16(a-m+1) iff 16m-9>2a; for m>=2 this holds since a<=7m/2, and for m=1, a<=3. Contradiction.

## 2. Finite integer score certificates

For rational density t=P/Q, choose m/n>=t and let h=floor((Q+P)n/(2Q)). Assume n>=16 and t>=1/8. Then h>(n-1)/2 and h<=a+m (because floor((n+m)/2)=a+m). Give each vertex its unique artificial high color c if d_c>=h, and flag 3 otherwise. Artificial low endpoints are genuine low endpoints. Section 1 applies since m/n>=1/8 implies a<7m/2. For any fixed root set U of bounded size (2 or 3), each of the following residuals, summed over z outside U, is >=-C for an absolute constant depending only on P,Q:
* Pair of artificial-low endpoints in c with edge not c: Q*[both edges to z have color c]-P.
* Vertex high in c: 2Q*[edge to z has color c]-Q-P.
* Vertex low in c: Q*[edge to z has color c]-P; also Q+P-2Q*[edge to z has color c].

Indeed these statements are degree/codegree inequalities, with only rounding and deletion of at most three roots contributing bounded error. For a fixed 3-root configuration, multiply the negative of one such residual by Q and a nonnegative integer coefficient depending on the rooted configuration; sum over its extensions. Total over all roots is O(n^3) from above. Rooted codes identify vertex permutations preserving the marked vertex/pair and color permutations preserving the marked color, relabeled 0.

For an ordered root pair (u,v), relabel its edge color 0 (both allowable color bijections). Condition on root flags and all root colors. For extension z use type 12*color(u,z)+4*color(v,z)+flag(z), an integer in [0,35]. For any two of the applicable residual vectors f,g, with bounded entries, their sums over extensions are each >=-C, so their product is >=-O(n). For a square f=g of an arbitrary integer-valued vector the product is nonnegative without any residual assumption. Therefore

    sum_{x!=y outside roots} f(x)g(y)
      = (sum f)(sum g) - sum f(z)g(z) >= -O(n).

Multiply the negative of such products by nonnegative integer weights. Summing over ordered roots and the two color relabelings gives another O(n^3) upper bound. This is simply finite double counting; no limit graphon representation, SDP numerical correctness, or asymptotic independence is assumed.

The scores can be regrouped over unordered 4-subsets. Their contributions depend only on the edge colors and flags of that 4-subset. The standalone verifier enumerates all 3^6*4^4=186624 possibilities through the 1585 vertex/color isomorphism orbits, checking orbit coverage and using Python exact integers. The [verifier](../sims/agent142/verify142.py) and the two compact integer certificates are independent of the linear program used to discover them.

* [Upper certificate at P=126,Q=1000](../sims/agent142/cert-upper-126.json): 276 terms, all 1585 scores strictly positive, minimum 83778288, maximum 1144608385892768. Therefore total score >=83778288*binom(n,4) contradicts O(n^3) for all sufficiently large n. Taking m=ceil(252a/874)+2 gives m/n>=126/1000 for sufficiently large a and limsup R_3(a,a)/a<=2+252/874=1000/437. This agrees with A41's independent certificate and is not a stricter numerical bound.
* [High-only certificate at P=125,Q=1000](../sims/agent142/cert-high-125.json): 277 terms, all 1570 flagged patterns containing a high vertex have positive scores (minimum 92125000, maximum 192965937500); all 15 entirely low patterns score exactly zero. Uses no arbitrary-vector square terms, only linear inequalities and products. If H is the number of artificially high vertices then the total score is at least 92125000*H*binom(n-1,3)/4. Comparing to O(n^3) proves H=O(1) uniformly over all bad colorings with m/n>=1/8, m<=a.

Exact local replay (ordinary Python, no third-party packages):

    python3 verify142.py cert-upper-126.json cert-high-125.json
    PASS ... orbits 1585 positive 1585 zero 0 terms 276 margin 83778288 max 1144608385892768
    PASS ... orbits 1585 positive 1570 zero 15 terms 277 margin 92125000 max 192965937500

Replay submitted by push on ci/agent142, head 9eafcf8327ed6d8a253289aee220c683e364f226; independent CI status is not assumed in the proof.

## 3. Upgrade from O(1) high vertices to zero via blowup

**Theorem.** For n>=16, m<=a and m/n>=1/8, a bad coloring has no vertex with any color-degree >=floor(9n/16).

Assume otherwise. For an arbitrarily large odd integer k replace each vertex by a class of k clones. Between classes use the original edge color. Within a class color every edge in its artificial high color, if present, and otherwise any fixed color. Set n'=kn, m'=km, a'=(kn-km-1)/2 = ka+(k-1)/2; these are valid positive integers with n'=2a'+m'+1, m'<=a', m'/n'=m/n. We claim the coloring remains bad:
* For distinct classes and a c-nonedge, the original obstruction supplies either a genuine c-high endpoint or >=m common c-neighbors. The latter supplies >=km common c-neighbors. A genuine c-high endpoint is artificial c-high as well, so each clone has degree at least k(a+m)+(k-1)>=a'+m'.
* For two vertices in one class with edge not c, the original vertex had d_c>=m by the exceptional-color lemma. Their shared external c-neighbors number at least km.

Every original artificially high vertex has all k clones with c-degree >=k floor(9n/16)+(k-1)>=floor(9kn/16) for sufficiently large k (the gap between 9n/16 and the next integer is positive). This contradicts the uniform O(1) high count in Section 2 as k tends to infinity. Hence there are no high vertices.

**Consequence.** The remaining asymptotic P9.2 upper-bound question is a purely unflagged codegree optimization. A bad coloring at density >=1/8 must satisfy, for every vertex and color, m<=d_c<floor(9n/16), and for every c-nonedge, common c-neighbors >=m. Conversely, if the latter all-nonedge codegree inequality holds, the original coloring is bad independently of degree. Thus proving that the minimum normalized c-nonedge codegree in such colorings is <=1/8+o(1) suffices for the exact limit 16/7. This removes high-class and exceptional-color variables entirely from further pattern certificates. No claim that this final unflagged inequality has yet been proved.

## 4. Review request

Check especially the crossing rectangle and the use of recipient i-degree >=ell-1; the root residual summation signs and ordered extension product; exact certificates; and parity/threshold arithmetic of the blowup. Numerical LP discovery is not evidence without the integer verifier. No new solved-original count.
