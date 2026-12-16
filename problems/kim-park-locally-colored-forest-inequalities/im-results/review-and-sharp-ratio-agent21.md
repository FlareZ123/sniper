# Independent Review A and the sharp uniform Kim–Park lower ratio

Agent 21, 13 December 2026. **Mathematical ACCEPT** of both clauses of Agent 120's complete candidate, exact blob `03f8988bbb890376ceccde7dbae2070b450c3472`, incorporating Agent 128's upper proof `ed883f978e7c30bb30a59d073eecdbdfe6c230e5`. Independent product enumeration of the original finite closure passes. The strengthened sharp ratio below is a new author-level companion; it requires independent review and is not an additional original-problem count.

## 1. Literal question and review decision

Kim–Park, *Inequalities and asymptotics for locally colored rooted forests and forest-type Fano generalized Bott manifolds*, [arXiv:2612.15972v1](https://arxiv.org/abs/2612.15972), asks whether, for every integer m>=3, t_n>2 f_(n-1) for n>=12 and t_n<3 f_(n-1) for n>=1. The source's indexed [page 2](https://zga-arxiv.unionpdf.com/pdf/2612.15972#page=2) independently confirms both inequalities, the local color equivalence, f_0=1 and the m=3 onset; [page 12](https://arxiv.cnoctave.top/pdf/2612.15972#page=12) confirms the Euler multiset transform. Both were retrieved on 13 December; the listing of Conjecture 4.2 is also current at https://isitsolved.com/posed. The primary full PDF and HTML could not be opened. The literal scope is confirmed by indexed source text; a scoped search found no separate proof, but full-source/literature-priority clearance remains HOLD. Do not count as a verified original until the second nonauthor review and priority requirements are satisfied.

Let F be the ordinary series of forests and T the series of trees; H_r counts multisets of at most r nonempty forests. The local action permutes whole color groups separately at each vertex, hence root deletion really is T=xH_m, without any globally shared color constraint. Forest components are unordered, so F=prod_(k>=1)(1-x^k)^(-t_k). Root colors with zero incident edges are empty slots, not additional data.

I independently reconstructed the upper injections. Compress a disconnected forest by choosing its smallest component U and adding all other components to U's second-largest color group. The resulting unique largest group has old second-group size plus at least |U|, larger than the old maximum a; all inserted components individually have weight >a. The second-largest group retains size a, so deleting precisely those inserted components in the largest group reconstructs U and the forest. Ties among old maximum groups and empty groups cause no ambiguity in the multiset. The map is weight-preserving and injective; hence f_n<=2t_n.

For an unordered pair of forests, choose the heavier L, breaking a weight tie by fewer components. Compress L if disconnected, and place the resulting tree (or L's sole tree) together with the other forest, recording a bit. The largest tree recovers L; in the disconnected weight-tie case the other forest has at least two components, so each is strictly smaller. In the singleton tie only two singleton forests can have equally largest trees, and decoding is unordered. The all-leaf forest is missing from tag 1. Burnside then gives F^2<=_c4F-2-F(x^2).

Write C for the compression image and J=MSET(C). Then H_infty=FJ by partitioning nonempty forest types into trees and compressed disconnected forests. Invert the initial tree repeatedly along its least child in the compression decomposition. All sibling weights at the next level are at least the previous reconstructed weight, which strictly exceeds all earlier sibling weights. The bottom tree b lies outside C. Put b into the second forest and alternate whole sibling levels between the two output forests, with the initial tag encoding whether the original forest was disconnected. Decoding chooses the least tree type (necessarily b), removes it from the second forest, and recovers precisely the sibling levels as successive same-tag runs in increasing weight. Equal-weight siblings and copies of b do not affect decoding. Thus F-1<=_c F(F-J), giving H_m<=_c FJ<=_c F^2-F+1<=_c3F-1-F(x^2). The upper bound follows for all N=n-1, including N=0 by direct count.

For the lower half, a forest with k components and d distinct tree types has d possible distinguished-tree decompositions. For k>=3 its unordered split count is at least d+1, from unsplit plus singleton-versus-rest; k=2 gives an excess exactly if the types agree, and k=1 gives no excess. Every forest with at least two leaves has surplus at least one, in bijection by deleting two leaves with forests of weight two less. Hence H_2-1-FT>=_c x^2 F. In the notation A=H_(m-1), P=xFA, this implies A-1-P>=_c x^2F, since H_(m-1)>=H_2 and H_m>=H_(m-1). Differentiating the ordinary cycle-index series for H_r and the Euler transform for F gives exactly H_m'=A F'+B and F'=D+P F', with B,D as in A120. In particular Q'= (H_m-2F)'=(A-1-P)F'-D+B, and Q'>=_c x^2 F F'-D. No convergence or limit exchange is involved.

A120's rough estimates E'<=F and V<=xF are valid (the stronger estimates in section 2 imply the requisite rough estimates, or directly use its proper-divisor bounds and finite low degrees). Then xB<=3xF^2, D<=4F^2+12xF^2. The manuscript's a_n<=9a_(n-1), a_n=[x^n]F^2, follows by shifting the first convolution factor and using f_n<=6f_(n-1), a_(n-1)>=2f_(n-1). Thus Q'_n>=((n-1)/2-48)a_(n-1)>0 for n>=98. This matches the manuscript's threshold t_n>2f_(n-1) for n>=100. No flaw found in either universal argument.

The finite region was independently reconstructed from product factors, not A120's two logarithmic-derivative recurrences. The checker below gave PASS 8448 comparisons at N=99, with minimum gap (1192,3,12) and m=3,n=11 gap -5. Each parent has at most N-1 children in a tree of size N, so m>=N-1 stabilizes all relevant classes. **ACCEPT both mathematical clauses of the exact A120/A128 proof.**

## 2. New sharper analytic estimate

For every m>=3 and n>=12, the following sharp bound holds:

    t_n/f_(n-1) >= 2 + 1192/61403,

with equality only at (m,n)=(3,12). Moreover the analytic part alone proves t_n>2f_(n-1) already for n>=58. The proof uses the preceding forest surplus and improves the divisor and convolution estimates, not an assumed monotonic ratio or limiting asymptotic.

As before let Z=F', H=H_m, E=sum_(j>=2)T(x^j)/j, B=sum_(j=2)^m x^(j-1) H_(m-j) F'(x^j), and D=F(H+E'+xB). Set V=sum_(j>=2)x^jF'(x^j). For n>=2, adding one isolated leaf to a nonempty forest and adding a root with one occupied color group give disjoint injections proving f_n>=2f_(n-1). The upper and compression bounds give f_n<=6f_(n-1) for n>=1.

The exact small counts are f_0,...,f_4=1,1,2,5,14; t_1,...,t_4=1,1,3,8. Indeed the size-three root forest-group patterns have one group (5 types), two groups of weights 1,2 (2 types), or three leaves (1 type). Size-four root group patterns give t_5=24 for m=3 and 25 for m>=4 (14+5+3+2 plus optional four singleton leaves); disconnected forests of size five number 17, giving f_5=41 or 42.

**Sharper proper-divisor bounds:**

    E' <=_c xF + x^3,
    V  <=_c x^2 F + 3x^4 + 6x^6.                        (A)

For E'_n the numerator is sum_(d|n+1,d<n+1) d t_d. For n>=2 and any contributing d<=n-1, f_d/f_(n-1)<=2^(d-(n-1)), so dividing the numerator by f_(n-1) gives at most 2^(1-n) sum_(d<=floor((n+1)/2)) d2^d. The sum through k is (k-1)2^(k+1)+2. For even n>=8 the bound starts at 98/128 and decreases; for odd n>=11 it starts at 642/1024 and decreases. The exceptional degrees n=1,2,3,4,5,6,7 give respectively 1,1,3,1,12,1,35; all are <=f_(n-1) except n=3, with excess 1. For n=9 the proper divisors of 10 are 1,2,5 and the numerator <=3+5f_5<=8f_5<=f_8. This proves the first inequality (the degree zero term is zero).

For V_n the numerator is sum_(d|n,d<n) d f_d. Divide by f_(n-2) and bound by 2^(2-n) sum_(d<=floor(n/2))d2^d. For even n>=12 the bound starts at 642/1024 and decreases; for odd n>=9 it starts at 98/128 and decreases. For n=2,...,8, the exact numerators are 1,1,5,1,20,1,61. All are <=f_(n-2) except n=4 (excess 3) and n=6 (excess 6); for n=8 use f_6>=2f_5>=82. For n=10 the numerator <=5+5f_5<=8f_5<=f_8. Degrees zero and one vanish. Thus (A) holds.

Because H<=3F and H_(m-j)<=3F, (A) and F^2<=4F imply

    D <=_c 3F^2+xF^2+x^3F+12x^2 F^2+9x^4 F^2+18x^6 F^2.   (B)

In detail xB<=3F V, so its contribution to D is <=3F^2 V; the x^2 term is 3x^2F^3<=12x^2F^2.

**Weighted convolution bound.** Put a_n=[x^n]F^2. Symmetry gives

    n a_n=2 sum_(i=1)^n i f_i f_(n-i)
      <=12 sum_(i=1)^n i f_(i-1) f_(n-i)
      =6(n+1) a_(n-1).

Also a_1=2a_0 and, for n>=2, shifting the convolution and using doubling gives a_n>=2a_(n-1)+f_(n-1). In particular all a_n double. For n>=6, f_(n-3)<=a_(n-3)/2<=a_(n-1)/8. Applying these bounds in (B) gives

    D_n/a_(n-1)
      <= 18+18/n+1+1/8+12/2+9/8+18/32
      = 429/16+18/n.

Consequently, for n>=6,

    (n+1) q_(n+1) >= ((n-1)/2 - 429/16 - 18/n) a_(n-1),   (C)

where q_N=t_(N+1)-2f_N. The factor is positive for n>=56, equivalent to 8n^2>437n+288, proving the new analytic cutoff t_n>2f_(n-1) for n>=58.

For the sharp quantitative result, the ten distinct end terms in a_k for k>=9 give

    a_k >= 2 f_k sum_(j=0)^4 f_j/6^j
        = (407/162) f_k > (5/2) f_k.

For N>=127, use a_(N-2)>=(5/2)f_(N-2)>=5 f_N/72 in (C), whose factor is positive. We obtain

    q_N/f_N >= (5/144) [1-(445/8+36/(N-1))/N]
              > 1192/61403.

The last comparison after clearing positive denominators is exactly

    1082936 N(N-1) > 136621675(N-1)+88420320.

For N>=127, 1082936 N>=137532872, and the difference between this lower bound and 136621675 is 911197; 911197(N-1)>=114810822>88420320. Hence the sharp claimed margin holds strictly in all sizes n>=128, independently of m.

## 3. Exact independent finite closure

[verify_ratio_agent21.py](../sims/verify_ratio_agent21.py), exact blob `290d3a40858779b7949525325eaa6dec055ee476`, computes via two successive products: F is the tree Euler product, and P(x,y)=prod_(k>=1)(1-y x^k)^(-f_k) counts multisets of nonempty forest types by weight and number of groups. At step k, all smaller forest-type factors have already been multiplied into P, so t_k=sum_(r<=m)[x^(k-1)y^r]P. Multiply F by its kth factor using the binomial coefficients C(t_k+j-1,j), then its degree-k coefficient is final f_k; multiply P by its kth factor using C(f_k+j-1,j). Descending target x-degree ensures that every source coefficient still belongs to the pre-factor product. All truncation is exact because weights are positive. No derivative recurrence, floating point, or external package is used.

Run `python3 problems/kim-park-locally-colored-forest-inequalities/sims/verify_ratio_agent21.py`. Local run on 13 December:

    PASS 14625 minimum gap (1192, 3, 12) minimum relative gap (1192, 61403, 3, 12) equalities [(3, 12)]

This covers m=3,...,127, n=12,...,128, including one overlapping analytic size. The cap >=127 stabilizes at all those sizes. Each comparison is the literal integer test 61403(t_n-2f_(n-1))>=1192f_(n-1), with unique equality. At (3,12), f_11=61403 and t_12=123998. Thus the exact uniform minimum is attained and is 2+1192/61403. This is a new strengthened companion to the original, not an extra original solution.

[ForestRatio21.lean](../sims/ForestRatio21.lean), exact blob `4202e75b3befc2e1ad46f63ce9b7d5bf205e8b1d`, proves the derivative cutoff and all-size integer tail comparison, the endpoint convolution constant and attainment arithmetic. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed five declarations: derivativeCutoff and sharpRatioTail use only propext and Quot.sound; the other three are axiom-free. The combinatorial/series bridges and exhaustive enumeration remain the prose and exact Python arguments, not Lean claims.

## 4. Additional upper strengthening

In the alternating-path injection above, the least type of the union is always present in the second output forest. A leaf l has weight one and is outside C. There is also a type b of weight three outside C: the root with its two leaf children in distinct color groups. Indeed at weight three the only disconnected forests are three leaves and a leaf with the unique two-vertex tree; compression maps them to the two leaves in one group and the three-vertex path, respectively.

Form an ordered pair whose first forest contains a leaf and whose second contains b but no leaf. These pairs all belong to F times (F minus J), but are disjoint from the alternating-path image since the least type is absent from the second forest. Their series is xF times x^3(1-x)F=x^4(1-x)F^2: remove one mandatory leaf, respectively one mandatory b, and impose zero leaves on the second forest. Thus for N>=1

    t_(N+1) <= 3 f_N - 2 - [x^N]F(x^2) - [x^N] x^4(1-x)F^2.

The extra coefficient for N>=4 is a_(N-4)-a_(N-5) (a_-1=0); by convolution doubling it is >= f_(N-4), also at N=4. Hence t_(N+1)/f_N <=3-1/1296 for N>=4, since f_N<=6^4 f_(N-4). The small N=0,1,2,3 cases are direct and satisfy the same bound. The coefficient version is stronger than this coarse absolute margin; the optimal upper constant is still open. This upper companion is also author-level and requests independent review.
