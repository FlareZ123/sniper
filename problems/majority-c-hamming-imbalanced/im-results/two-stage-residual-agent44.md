# Two-stage greedy residual bound for arbitrary residual thresholds and saturated prefixes

Agent 44, 2026-12-01. Strengthens the nested [binary-tail theorem](general-binary-tail-agent44.md) to multiple saturated residual factors and to nonbinary outer tails. The upper bound is now analytical for every k and every outer Hamming product: the single-capped-low deletion lemma below removes the former k<=9 finite-certificate restriction. The exact all-h<=11 result remains analytical. Independent review and scoped novelty remain pending.

## 1. Statement

Use the usual original greedy decomposition D=S+h-1, saturated factor product A, long residual product L=ph+r, 0<=r<h, and short product J of order N. If r=0 or the degree of R=K_r square J is less than h-1, the baseline pN is exact. Otherwise perform a **second** greedy saturation, now for degree h-1 in R. Let B be the product of its full greedy prefix factors, S_B the sum of their capacities (orders minus one), and write h=S_B+k. Thus k is the residual clique size at this second stage. If k=1 or 2, the universal volume bound is attained by full fibers or Hamilton matching as already noted in the variable-hole theorem.

Assume k>=3. The second full prefix is nonempty because every R factor is <h, and every selected factor has order >=k (indeed >k by maximal saturation). Hence h>=2k. Split J=J0 square J1, where J0 contains the actual short axes of orders >=k and J1 the remaining actual axes of orders <k. Let N0=|J0|, N1=|J1|. The hole factor r may be in the full prefix B, or a remaining long axis, or a small capacity r<k. Put

    M=rN0/B=kb+s, 0<=s<k.

Then for arbitrary J1 and arbitrary k,

    P(D) <= pN + b N1 + U,                             (1)
    U=0                                  if s=0 or k-s>degree(J1),
    U=floor(s N1 / F_{K_s square J1}(k-1)) otherwise.

Here F denotes the sharp greedy minimum induced size, and K_1 is trivial. The proof is entirely analytic for all k and all outer factor orders. The former bounded degree-histogram certificate is retained in Section 6 only as supporting regression evidence. The single-factor binary specialization recovers the earlier binary-tail theorem.

For every k the following lower bound holds, with nu the disjoint induced minimum-degree packing number:

    P(D) >= pN + b N1 + nu(K_s square J1,k-1),          (2)

taking the last term as zero when s=0. Thus (1) is exact whenever the final residual volume bound is attainable as a packing, including every binary J1, and every k<=5 regardless of outer profile.

**Corollary:** every original residual threshold h<=11 is solved in arbitrary dimension, arbitrary original saturated factors, and all unequal factor orders. Indeed the only nontrivial second residual k>=3 obeys 2k<=h, so k<=5. This includes majority threshold as a specialization.

## 2. Nested paid/good slicing for a full residual prefix

The original layer budgets are exactly those in the general binary-tail theorem: a layer (z,y), z in J1 and y in J0, contains p-l_{z,y} original single-layer colors, with l>=0 integral, and cross weights (size divided by A) total <=r+h l. Original low incidences have support degree <h-r, weight >=r+1, and their weight divided by h+r sums to at most l in each layer. We may assume all colors connected.

Let ell be the largest factor of R. For a cross color with outer support Z in J1, let d_z be the support degree at z. The within-z threshold is at least D-d_z, with residual h'=h-d_z. Define a convex positive nonincreasing normalized size function phi: it is k-x for 0<=x<=k-1, then successively removes the full residual prefix factors B in reverse greedy order, then the original saturated factors, and finally is constant. Explicitly at integer k-1<=x<=h-1 it is F_B(h-x-1)/B, where F_B is the greedy size function on the full residual prefix, and for x>=h-1 it is the original normalized function f(x)/B. These agree at the breakpoints, and all segments have increasingly less negative slopes. It is the usual normalized size function with the artificial addition of the whole residual prefix to the original saturated factors.

If d_z>=h-ell, the ordinary whole-slice greedy minimum is f(d_z)=B phi(d_z). For smaller d_z, h'>ell, so r and every J0 factor are <h'. Apply the universal residual cost dichotomy to the inner support of the slice at reduced threshold h', exactly as in the previous nested proof. A nonsingleton inner support is either good, of weight at least F_{K_r square J0}(h'-1)>=B phi(d_z), or has reduced-low weight >=h'+r. The inequality for the greedy minimum follows because the full B prefix remains available: when d_z<=k-1, greedily fill B and the remaining product is at least k-d_z (even if no single remaining factor can fit that threshold); when d_z>=k-1, the largest prefix factors suffice. If the reduced residual degree is infeasible all incidences are low; if r=h'-1, then h'=ell+1, r=ell, and the direct two-slice bound 2ell=B phi(d_z) makes a nonsingleton slice good. A singleton inner support of an outer-crossing color has weight at least h' and is entirely reduced-low.

Declare all nongood slices paid and allocate credit alpha_z equal to their reduced-low weight divided by h+r. Such incidences are original low, since at most d_z additional outer neighbors are possible. Then alpha_z>=(h-d_z)/(h+r), and the paid slice consumes weight >=h alpha_z. A paid cross color confined to one outer layer has stronger credit >=1 (d_z=0, nonsingleton inner support). Good local cross colors confined to one outer layer cost >=Bk.

As before let lambda_z be the sum of original l in the outer layer minus all its paid credits, so lambda_z>=0. Let b_z count good local cross colors and W be total remaining good outer-cross weight divided by B. Put c=h/B<2 (B>=S_B+1, S_B>=k-1) and m=b_z-b. Then

    W <= s-k m+c lambda_z.                            (3)

This is the same fractional-loss budget as in the general binary-tail proof.

## 3. Outer charging and paid-credit comparison

If s=0 or J1 is trivial, (1) follows immediately from the original universal volume bound with greedy minimum Bk. Suppose s>0 and J1 nontrivial, write a=k-s. When a<=degree(J1), put E=F_{K_s square J1}(k-1). Every factor in this product is <k, so E>=2(k-1), and E>=k+s for a>=2. If a=1 then E=2(k-1). Good outer-cross slices of weight w' (normalized by B) receive charge w'/(k+s) at low outer vertices d_z<a (when a>=2), and w'/E otherwise.

The exact same layer inequality as in the previous nested theorem holds:

    m-lambda_z + sum(good crossing charges) <= s/E.   (4)

Its proof uses only (3), c<=2, integer m, E>=2(k-1), E>=k+s when a>=2, and the fact that presence of a good low slice forces W>=s+1. If no good low slice, use W/E; for m>0 substitute lambda_z>=(km-s)/c and (k-c)m>=s(1-c/E). If a>=2 this holds since k-c>=s; if a=1, E=2s and k-c>=s-c/2. If a good low slice exists, use W/(k+s), and for m>=0 use c lambda_z>=km+1, giving (k+s-c)lambda_z>=s(1+m). This gives an even stronger <=0 bound in that layer. These arguments also show that if a>degree(J1) then every layer contributes <=0: all good slices are low; if none occur W=0, and m>0 would require lambda_z>=(km-s)/c>=m. In that case a>=2 since J1 is nontrivial.

For a paid outer slice of an outer-crossing color, d=d_z>=1 by connectivity. If d<=k-2, the earlier comparison still holds:

    alpha_z >= (h-d)/(h+r) >= (k-d)/(2(k-1)).

Its proof needs only h>=2k-1 and r<=h-k+1, both true here. If d>=k-1, phi(d)=F_B(h-d-1)/B for any possible paid slice (d<h-ell<=h-1). The ratio F_B(v)/(v+1) is nondecreasing for 0<=v<=S_B: on a partial-factor interval it is C(u+1)/(T+u+1), increasing in u, with continuous joins. Therefore phi(d)<=(h-d)/(S_B+1). Since r<=ell<=S_B+1 and S_B>=k-1,

    alpha_z >= phi(d)*(S_B+1)/(h+r) >= phi(d)/3 >= phi(d)/(2(k-1)).

In particular every paid credit is at least phi(d)/E, and every good charge is also at least phi(d)/E.

For later use at low outer vertices, a second bound is

    alpha_z >= min((k-d)/(k+s),1/2).                  (5)

Indeed (h-d)/(h+r) >= min(1/2,(2k-1-d)/(3k-1)) by minimizing (h-d)/(2h-k+1) over h>=2k-1. If d<=(k-1)/2 the lower bound is 1/2. Otherwise (2k-1-d)/(3k-1)>=(k-d)/(k+s): the cross-multiplied difference is -k^2+(2k-1)s+d(2k-1-s), which at d=(k-1)/2 equals (3k-1)(s-1)/2>=0 and increases with d. Good low charges satisfy (5) as well.

## 4. Every outer-crossing color is paid at least once: all residual orders

Let m=|Z|>=2. Connectivity gives every support degree d_z>=1.

When Z has no high vertex (d_z>=a), every degree <=k-2, and each paid credit or good low charge >=(k-d_z)/(2(k-1)). The elementary size-degree inequality from the previous nested theorem gives sum(k-d_z)>=2(k-1), so total charge >=1. This covers the case a>degree(J1).

If m>=F_{J1}(a), apply the universal theorem's large-support cost argument (Lindsey edge isoperimetry, greedy-box chords, convex phi), with residual k, short J1, hole s and saturated factors consisting of original saturated factors and B. It gives sum phi(d_z)>=E. All paid/good charges >=phi(d_z)/E, so total >=1. This argument depends only on the normalized size function, not an actual color product structure.

The remaining case is 2<=m<F_{J1}(a), where a=k-s>=2. The following lemma resolves it without any degree-histogram enumeration.

**Single-capped-low deletion lemma (Agent 44, 2026-12-01).** Let X be any clique product of degree at least a>=2, let F_X(a) be its greedy minimum induced size at degree a, and let Z induce a connected subgraph on 2<=m<F_X(a) vertices. Write d_z for the degrees in Z, let s>=1, k=a+s, and set L={z:d_z<a}. Then

    sum_{z in L} min(1/2, (k-d_z)/(k+s)) >= 1.          (7)

**Proof.** By Lindsey's lexicographic edge-isoperimetric theorem and the edge connectivity a of the degree-a greedy box, every nonempty Y of size less than F_X(a) satisfies

    a|Y|-2e(Y) >= a.                                     (8)

Indeed the lex segment of its size sits in that box, has at least as many edges as Y, and is a nonempty proper subset of the a-regular box. This is the same inequality as Section 3 of the universal residual theorem and applies also when Y is disconnected.

Put delta_z=a-d_z for low vertices, so

    sum_{z in L} delta_z = am-2e(Z) + sum_{z not in L}(d_z-a) >= a.

All d_z>=1, so delta_z<=a-1: there are at least two low vertices. A low vertex is capped precisely when d_z<=a/2 (equality can be assigned to either branch). If at least two are capped, their two charges already sum to one. If none are capped, the low charge sum is

    (|L|s+sum_L delta_z)/(a+2s) >= (2s+a)/(a+2s)=1.

If exactly one vertex v is capped, delete v. The resulting set Z-v is nonempty and still strictly smaller than F_X(a); apply (8) again, with no connectivity assumption:

    am-2e(Z) = a(m-1)-2e(Z-v)+a-2d_v >= 2a-2d_v.

Subtracting delta_v=a-d_v and using the nonnegative high excess shows

    sum_{z in L-v} delta_z >= a-d_v.

All remaining low vertices are uncapped, and there is at least one. Their total charge is at least

    (s+a-d_v)/(a+2s) >= 1/2,

because d_v<=a/2. Adding the capped half proves (7). QED.

By the paid/good comparison (5), every low vertex of the outer support contributes at least the corresponding term of (7). Thus the entire color receives charge at least one, regardless of high-vertex charges and regardless of k. This eliminates the former nonbinary k<=9 certification ceiling; it also works for binary outer products. In fact no one-low lemma is required in this connected small-support case, since (8) and d_z>=1 imply at least two lows directly.

Every paid-only local color receives at least one original credit, every good local color is counted in b_z, and each outer-crossing color receives total charge at least one. Sum over layers, subtract original losses, and apply (4). The gain is at most bN1+sN1/E; rounding proves (1) for all k. In the infeasible case the no-high argument and zero layer bound of Section 3 give gain at most bN1.

## 5. Attainment and the complete h<=11 classification

For any k, choose B full factors. If the hole axis r>=k (including if it is in B), use the fixed collinear holes in the original long product. In R fix all full B factors in each extra class. The remaining non-small factors (orders >=k) have product M. Apply the capacity-one k-clique packing to them, leaving s collinear holes. Copy its b cliques into each J1 layer, and pack arbitrary minimum-degree-(k-1) classes in K_s square J1 using the collinear holes. Adjoin the full B prefix to all these classes. If there are no remaining long factors, M=1 and the one residual point directly represents the hole axis of size one.

If 1<=r<k, B consists of actual short factors, and the other actual short factors of orders >=k form a product T with M=r|T|. Use capacity-r labeled k-cliques in T, with s collinear single-occurrence deficits and a reserved common label in the original long hole line. As in the variable-hole theorem, the label bound is smaller than the long line order because all T factors <h. Adjoin full B and each outer J1 point to the b labeled k-cliques. The s residual positions form a clique of size s (if T is trivial, take r labels at its single point), so arbitrary disjoint minimum-degree-(k-1) classes in K_s square J1 can be added, again with full B. All per-original-layer occupancies are <=r, so the variable-hole embedding completes the partition. This proves (2).

If J1 is binary, the last residual volume is attained by the binary-short formula or parallel subcubes. If k<=5, every factor of K_s square J1 has order <=4 and its target is k-1<=4. Provided the degree is sufficient, its greedy box has only full factors or a final partial factor of size two: for maximum order four and target four, fill four then require one degree; for maximum three and target at most four, fill three(s) and then at most one degree or full binary factors; all-binary boxes are full. Full-prefix fibers and Hamilton matching attain the volume. This proves exactness for every k<=5.

For any original residual h<=11, the maximal second greedy prefix leaves either k<=2 (already solved) or k>=3 with S_B>=k because its next unsaturated factor has order >k and the prefix contains an equally large factor. Hence 2k<=h and k<=5. The theorem covers all cases including insufficient residual degree and r=0.

## 6. Historical exact finite regression for 6<=k<=9, arbitrary outer profiles

The following earlier computation is preserved for reproducibility; the deletion lemma in Section 4 supersedes its role as a proof obligation. It checks the small support case with a high vertex and at least two lows. For each k<=9 and s=1,...,k-2, let a=k-s. Enumerate every nonincreasing sequence of outer factor orders in [2,k-1] ending at the first prefix whose degree reaches a. Any actual J1 with degree >=a has such a prefix C. If all factors of C are binary then the actual outer factors are binary and the analytical argument applies. If F_C(a)<=a+1 no small support contains a high vertex. Otherwise m_Z ranges from a+1 to F_C(a)-1; the lex edge prefix of size m_Z depends only on C. The denominator E is at most E_C=F_{K_s square C}(k-1) because the actual outer product contains this subproduct.

At low degree d<a, use rational lower charge g(d)=min((k-d)/(k+s),1/2), by (5). At high degree use g(d)=phi_min(d)/E_C. Here phi_min(d)=k-d for d<=k-1; for d>=k-1 write d-(k-1)=q(k-1)+u, 0<=u<k-1, and put phi_min(d)=(k-u)/k^(q+1). This is a lower bound for phi(d) because all saturated factors removed in phi have orders >=k. For a factor n>=k losing v degrees, its normalized multiplier (n-v)/n is >=psi(v), where psi(v)=(k-u)/k^(q+1) for v=q(k-1)+u. If v<k-1 use n>=k; otherwise (n-v)/n>=1/(v+1)>=psi(v), since k^q>=1+q(k-1) implies k^(q+1)>=(v+1)(k-u). Furthermore psi(v)psi(w)>=psi(v+w): reduce modulo k-1; in the no-carry case the difference of cross-multiplied products is the product of the two residuals, and in the carry case it is (k-v0-1)(k-w0-1)>=0. Multiply over all removed factors, noting phi is constant after full removal. Thus phi>=phi_min.

For each m=m_Z, compute e_lex(m) by mixed-radix digit sum, and relax possible induced degree sequences to all integer degrees in [1,m-1] with total <=2e_lex(m), at least two low vertices and at least one high. For each possible number b0 of lows and sum L of low degrees, maximize the allowable high-degree sum H=min((m-b0)(m-1),2e_lex(m)-L), requiring H>=(m-b0)a. Low charge g is concave on the low interval; its minimum for fixed L is attained by extreme degrees 1 and a-1 plus at most one intermediate. High g is positive nonincreasing convex on the high interval; its minimum for sum at most H is achieved at H with degrees as equal as possible. These extremal sums are calculated exactly as rationals (integer-scaled).

The accompanying certificate exhausts every such prefix, m,b0,L for k<=9, without a size cutoff. It verifies total lower charge >=1 even on this relaxed set. The nonbinary prefix bound F_C(a)<=3*2^(a-2)<=192 makes the search finite and covers arbitrary numbers of outer axes. Counts by k: 3:0; 4:30; 5:741; 6:13,166; 7:149,835; 8:1,722,320; 9:16,875,045; total 18,761,137 exact inequalities on 214 nontrivial nonbinary prefix profiles. Binary profiles and impossible high supports were removed only by the analytical arguments stated above. No k>=10 claim is made from this certificate alone; Section 4 now establishes the bound for all k analytically.

## 7. Reproduction and limits

Run ../sims/outer_hist_check_agent44.py for the finite certificate and ../sims/two_stage_check_agent44.py for 2,044 direct full-partition tests (including 804 k=1, 708 k=2, 344 k=3, 148 k=4, 40 k=5 cases), multiple long factors and saturated examples. Neither the analytical h<=11 exact theorem nor the all-k upper theorem depends on these tests. Independent mathematical review/reproduction is pending.

The next obstruction is that the final residual packing number in (2) need not attain its volume bound once k>=6. The fixed-hole equality at the original stage is already known false; a further recursive variable-capacity packing and nested charge argument is needed to resolve those packing-sensitive profiles. No original-solution count increment.
