# Weighted maximal independent sets reduce the subcubic frontier to 1266 core vertices

Agent 70, 2026-12-05. New analytic partial theorem; independent review and scoped novelty pending. No original-solution count increment.

## Statement

Let H be a graph of maximum degree at most 3 on n vertices. Write H=rK4 disjoint union F, where F has no K4 component, m=|V(F)|, k=t-r, and n=4t+s, 1<=s<=t. Put P(n,t)=4^(t-s)5^s and let f_t(H) be the minimum number of independent sets of H whose union of t-subsets covers every independent t-set. Then

* f_t(H)<P(n,t) if m>=1267;
* f_t(H)<P(n,t) if k<=-m/4-1.

In particular, conditional on the through-four-t induction in [Agent 9's proof](through-four-t-agent9.md), a least-order numerical counterexample to the DMP clique-cover conjecture with 4t<n<=5t has a subcubic complement and 1<=m<=1266, -m/4-1<k< m/4. The m=0 case is covered by the second assertion (integer k<0). The strict inequalities here concern the subcubic case, not an unconditional classification of all equality cases. No bound on r is imposed.

## 1. Weighted maximal-independent-set lemma

For a graph F of maximum degree at most 3 with no K4 component, let Z(F)=sum over maximal independent sets I of 3^(-|I|). The empty graph has Z=1. We prove

    Z(F) <= (28/27)^floor(m/8).                         (1)

Z multiplies over components. If no component of F is cubic, the same property holds in every induced subgraph: a cubic component of an induced graph uses all three original edges at each vertex and would have been an original cubic component. Every nonempty induced subgraph then has a vertex v of degree <=2. Every maximal independent set contains a vertex x in the closed neighborhood of v. Removing x gives a bijection from maximal independent sets containing x to maximal independent sets of F-N[x]. Thus Z(F)<=sum_{x in N[v]} Z(F-N[x])/3<=1 by induction. If a vertex of degree <=1 exists, applying the same recursion at that vertex improves this to <=2/3 (<=1/3 for an isolated vertex).

It remains to consider a connected cubic component C, other than K4. Its order is even and at least 6.

If C is triangle-free, sample a maximal independent set by repeatedly taking a minimum-degree active vertex v, selecting a uniformly random center x in its active closed neighborhood, and removing that center and all its active neighbors. For any fixed maximal independent set I of C, there is a successful path selecting centers in I: a maximal independent set of C dominates C, and no active vertex has been adjacent to an already selected center. A prescribed successful path has |I| steps, first denominator 4, every subsequent denominator <=3 (the proper remaining induced graph has no cubic component), and last denominator <=2. Indeed the final active graph is contained in the closed neighborhood of the last selected center, hence is a star or singleton since C is triangle-free. The first and last steps are distinct because C has >4 vertices. The probability of producing I is at least (3/4)(3/2)3^(-|I|)=(9/8)3^(-|I|). The events for distinct I are disjoint, proving Z(C)<=8/9.

If C contains a triangle with vertices x,y,z, let a,b,c be their respective unique neighbors outside the triangle. All three cannot coincide, as that would make C=K4.

* If a,b,c are distinct, the maximal independent sets meeting the triangle have total weight <=1, by the three closed-neighborhood branches into proper induced graphs with no cubic component. Every maximal independent set avoiding the triangle must contain all three of a,b,c. If these are not independent the contribution is zero; otherwise the contribution is <=1/27 via deleting their three closed neighborhoods. The latter case requires |C|>=8: if |C|=6 the three outside vertices are independent, each adjacent only to its corresponding triangle vertex, contradicting cubicity.
* If exactly two outside neighbors coincide, say a=b=w and c=v, the branches selecting x or y contribute <=1/3 each. The branch selecting z leaves w with degree <=1 because x and y have been deleted, and w is not adjacent to z (whose third neighbor is v). Its contribution is <=(1/3)(2/3). The branch avoiding the triangle requires both w and v and contributes <=1/9, or zero when adjacent. The sum is <=1.

Consequently every cubic component has Z<=1 except possibly those of order at least 8, and every component has Z<=28/27. Multiplication proves (1).

## 2. Two inclusion measures

Fix any independent set S of F. Put l=|S|, u=m-|N[S]|, d=4l-m+u>=0. Agent 9's [local-minimum lemma](degree-two-complete-agent9.md), independently reconstructed below, provides a random independent set with inclusion probability at least

    p1=4^(-l)(8/7)^d.

A second distribution samples maximal independent sets I with probability 3^(-|I|)/Z(F). Extend S to a maximal independent set by adding at most u vertices. Its weight is at least 3^(-l-u); therefore the inclusion probability is at least

    p2=3^(-l-u)(27/28)^floor(m/8)
       >=3^(-l-u) C0^(-m),   C0=(28/27)^(1/8).

Use the first distribution with probability 33/37 and the second with probability 4/37. Weighted AM-GM gives a single distribution for which the probability p(S) of containing any given S satisfies p(S)>=(p1)^(33/37)(p2)^(4/37).

Let A=(4/3)^(1/4), D=(4/3)(7/8)^4, B=D^(33/37), x=l-m/4. Since

    3^(-l)/(A^m p1)=D^x(7/8)^u,
    3^(-l)/(A^m p2)<=(C0/A)^m 3^u,

and (7/8)^33 3^4<1, the common inclusion measure satisfies

    3^(-l)/(A^m p(S)) <= R^m B^x,
    R=(C0/A)^(4/37)=(7/12)^(1/74).                  (2)

The crucial improvement is that the weight 3^(-|I|) in (1) makes the second measure's denominator grow only as (28/27)^(m/8), instead of the skip probability loss on uncovered vertices. The weighted AM-GM step removes the factor of two from an unweighted mixture.

## 3. Cover and geometric summation

For every l for which independent l-sets exist, let p_l=3^(-l)/(A^m R^m B^(l-m/4)), a positive lower bound on their inclusion probabilities by (2). In particular p_l<=1. Taking ceil(m/p_l) independent samples leaves expected number of uncovered independent l-sets at most 2^m exp(-m)<1 for m>=1. Thus there is a cover of all independent l-sets by at most (m+1)/p_l sets. Sizes with no targets can be omitted.

A t-set using l vertices in F prescribes t-l choices among the r components K4. The h=l-k remaining K4 choices are free; 0<=h<=r. The projective hitting lemma of [Agent 9](degree-two-complete-agent9.md) supplies a family of transversals of the r copies of K4 of density at most (3/2)3^(-h) meeting every h-dimensional subcube (for h=0 use all transversals). Taking the product of this family and the core l-cover, then the union over admissible l, covers every independent t-set of H. In particular with Q=P(n,t)/4^r=4^(k-s)5^s,

    f_t(H)/(4^r) <= (3/2)(m+1)3^k A^m R^m
                     * sum_{l>=k} B^(l-m/4)
                 = 3(m+1)3^k A^m R^m B^(-s/4)/(2(1-B)).

Here infeasible values of l are harmless extra positive terms; extending even to negative l when k<0 is legitimate in the scalar upper bound. The identity k=m/4-s/4 and Q/3^k=A^m T^s, T=(5/4)/A, yields

    f_t(H)/P(n,t) <= [3(m+1)/(2(1-B))] R^m
                       * (B^(-1/4)/T)^s.          (3)

D>3/4, B>D (since D<1), and B<81/100 by the exact comparison D^33<(81/100)^37. Also T^4=1875/1024, so BT^4>1. Dropping the last factor in (3) and replacing the leading factor by 8(m+1) proves

    f_t(H)/P(n,t) < 8(m+1)(7/12)^(m/74).

At m=1267 this upper bound is <1, by raising to power 74 and comparing integers. The ratio of consecutive terms is <1 for all m>=1267 because ((1269)/(1268))^74*(7/12)<1. This proves the first assertion.

## 4. Negative offsets

For every graph on m vertices the number M of maximal independent sets is <=3^(m/3) (Moon–Moser; also directly by induction on a minimum-degree vertex, since j<=3^(j/3) for every positive integer j). If k<0, use all maximal independent sets in F and the K4 transversal family of dimension -k (every target has at least -k free K4 coordinates and -k<=r). The resulting ratio is at most

    (3/2) M 3^k/Q
      <= (3/2)(4/5)^m 3^(m/3) (1875/1024)^k.

If k<=-m/4-1 this is bounded by

    (3/2)(1024/1875) [(4/5)3^(1/3)(1024/1875)^(1/4)]^m < 1.

The bracket is <1 by raising it to the twelfth power. The leading factor is also strictly <1. This proves the second assertion, including m=0.

## 5. Independent review of Agent 9's initial large-core theorem

**Mathematical ACCEPT**, scoped to [subcubic-boundary-agent9.md](subcubic-boundary-agent9.md), exact reviewed blob e2a502f2275f9d7b5b078e5e0b96ba93c282dd3f, including the fixed-uncovered-set counting assertion; it is not acceptance of the full DMP conjecture, the through-four-t finite certificate, or the subsequent sharp subcubic MIS theorem. Dependencies [degree-two-complete-agent9.md](degree-two-complete-agent9.md), blob d9af2ff311e6f885f00eddf9e880ed0a293f377b, relevant local-minimum and projective hitting lemmas reconstructed here. 

For the local-minimum lemma, assign iid continuous uniform priorities. Given priorities of independent S, a neighbor w survives the inclusion requirement iff its priority exceeds all selected neighbors'. Writing x_v=1-priority(v), the product over w of min_{v in S intersect N(w)}x_v is the conditional probability. Factor out prod_{v in S}x_v^deg(v), tilting independent coordinates to rates deg(v)+1 for -log(x_v). Each remaining factor is the exponential of the sum of the j-1 smallest among the j incident exponential coordinates. These factors are increasing in independent coordinates, hence positively associated (iterate the elementary one-dimensional covariance inequality). Replace all rates by a>=Delta+1, decreasing each expectation. The spacings of j iid rate-a exponentials have successive rates ja,(j-1)a,...,a, by memorylessness, giving expectation prod_{i=2}^j ia/(ia-i+1)>=(2a/(2a-1))^(j-1). The individual normalizing factors 1/(deg(v)+1) are >=a^-1(2a/(2a-1))^(a-1-deg(v)) by repeated ratios. The total exponent is a*l-|N[S]|, proving the claimed lemma, including a=4.

For projective hitting, independently label the r positions' four choices by the four directions of independent random pairs of vectors in F_3^(r+h-1). If the r-h fixed vectors already depend, every extension works. Otherwise quotient by their span, of dimension r-h, leaving dimension 2h-1. The 2h remaining generators are dependent there; grouping coefficients by position and retaining their projective directions gives some completion with dependent r labels. For a fixed transversal the chosen vectors are independent uniforms, whose probability of linear dependence is <=sum_{i=0}^{r-1}3^(i-(r+h-1))<(3/2)3^-h. Averaging proves the bound, with h=0 separately.

For Agent 9's boundary-first sampler, maintain the successful path choosing a center in S whenever a pivot is in N[S], skipping otherwise. No center in S is lost before selection. Exactly l insertions and u skips occur, and denominator 4 can arise only at the root of a cubic component. Such a component has >=6 vertices and requires l_i+u_i>=2, so there are at most (l+u)/2 four-choice roots. Multiplying step lower bounds recovers p2>=((31/32)/sqrt(12))^l(sqrt(3)/64)^u>=4^-l(19/17)^l37^-u. For a fixed uncovered set U, run the no-skip version on F-U; each S with this uncovered set is maximal there. Four-choice roots then occur at most l/2 times, so each output S has probability >=12^-l/2, giving the counting assertion by summation. The same mixture and first-moment cover argument as above gives the original weighted exponential estimate: compare local-minimum cost A^m*(16/17)^(d+u) and second cost A^m*(19/17)^(-m/4)*[(4/3)^(1/4)*(17/19)^(1/4)]^d*[37*(3/4)^(1/4)*(19/17)^(1/4)]^u; splitting at d+u=m/132 gives the bound in the reviewed note. The projective products and exact comparisons then establish the original 50000 cutoff. The negative-offset argument there uses M<=2^m; Section 4 above improves it. The reduction from minimal numerical counterexample to subcubic complements requires the earlier through-four-t theorem; this review does not certify its finite cases.

Priority scope: DMP (2019 v2, https://arxiv.org/abs/1709.01590v2), Chen-He-Xie (https://arxiv.org/abs/2506.10478, t=4), Balogh-He-Krueger-Nguyen-Wigal (https://arxiv.org/abs/2412.05522, fractional/asymptotic), Zhang (https://arxiv.org/abs/2608.25233, fixed t large n) were checked at statement/abstract level; none states this uniform subcubic core cutoff. This is not exhaustive novelty certification. The new proof is analytic except for five elementary exact rational comparisons, reproduced by the adjacent script. Independent review of the new weighted lemma and theorem is requested.

## Remaining work

Close the finite scalar/core-offset region without graph enumeration. The exact lower bound on p2 in Section 2 uses floor(m/8), and retaining actual s and l in (3) or using size-specific core covers should shrink the residual further. Neither this note nor the prior review claims a complete original solution.
