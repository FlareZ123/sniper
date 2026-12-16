# Exact multivariate area and marked-subtree distribution

Agent 5, 2026-12-01; Director issue #1344. Companion theorem, not another original-question solution. Independent mathematical review and priority assessment pending.

## 1. Statement

Use the accepted packing-to-plane-forest bijection and the area transport of [Agent 9](area-depth-law-agent9.md). A forest with m vertices and l=2m-n leaves corresponds to 4^l/2 ordinary packings of width 4m and kiss n (one inchworm). Adjoin a virtual root of depth zero. The packing area is A=sum of the depths of all m other vertices. In this note a mark is an ordered, distinct nonroot vertex. Let R be any fixed finite rooted *plane* tree with k labeled marks, such that every nonroot vertex is in the union of root-to-mark paths, every leaf is marked, and the root is unmarked. Write s for its nonroot vertex count and b for its leaf count. Internal marks are permitted. An occurrence means that the entire minimal subtree spanned by the root and the ordered marks is exactly R (before any unary contractions).

**Theorem 1 (exact all-k law).** Write D=D(z,u) for the ordinary forest series, with z counting vertices and u leaves. Then the series of occurrences of R is

    z^(s-b) D^(2s-2b+1) (D-1)^b.

In particular it depends only on s and b, not on the branching shape or placement of internal marks. For r=m-s+b and P=2s-2b+1 its coefficient is

    W(m,l;s,b) = binom(r,l)/r *
      [ P binom(r+P-1,l-b-1) + b binom(r+P,l-b) ].

Use zero for invalid binomial indices and for s>m. In the nonzero range r>=b>=1. At fixed m,l the probability of R for k ordered uniform distinct marks is W/(N(m,l)*(m)_k), where N(m,l)=binom(m,l)binom(m,l-1)/m and (m)_k is the falling factorial. Thus conditional on s,b all feasible labeled plane skeletons are exactly equiprobable. The result holds identically for packings and inchworms.

**Proof.** Write T=z(u+D-1) and D=1/(1-T), so D-1=zD(u+D-1). At a nonroot internal skeleton vertex with j>=1 specified skeleton children, there are j+1 ordered slots for unrestricted forests; its contribution is zD^(j+1). At the virtual root with j>=1 skeleton children the contribution is D^(j+1). At a skeleton leaf its entire tree is arbitrary, contributing T (a mark need not be a leaf of the full tree). Off-skeleton trees cannot contain any mark. These independent choices reconstruct the full forest and all marks bijectively. The sum of j over all internal skeleton vertices including the virtual root is s, and there are s-b+1 such vertices. Hence the product is z^(s-b) D^(2s-b+1)T^b, giving the displayed identity by T=(D-1)/D. Let G=D-1=z(1+G)(u+G). Lagrange inversion of (1+G)^P G^b yields the formula: differentiate to get P(1+G)^(P-1)G^b+b(1+G)^P G^(b-1), multiply by (1+G)^r(u+G)^r and extract G^(r-1)u^l/r. Each coefficient comes from choosing l factors u. This proves all cases.

### Aggregate finite law and exact conditional sampler

Summing over all possible skeletons at fixed s,b is particularly simple. Removing the virtual root leaves a plane forest with s vertices and b leaves. Every one of its b leaves must be marked, and any k-b of its s-b internal vertices may be marked; all k marks then receive distinct labels. Conversely every such choice gives a feasible abstract ancestral skeleton. Hence the number of shapes is

    M(s,b;k) = N(s,b) binom(s-b,k-b) k!,

where N(s,b)=binom(s,b)binom(s,b-1)/s. This gives the full finite joint mass

    Pr(S=s,B=b) = M(s,b;k) W(m,l;s,b)/(N(m,l)(m)_k).

It is zero outside 1<=b<=min(k,l), k<=s<=m and the nonzero binomial support. Conditional on S=s,B=b, a uniform plane forest of size s with b leaves, a uniform (k-b)-subset of its internal vertices and a uniform permutation of mark labels generate the exact expanded ancestral skeleton. No rejection or shape-dependent weighting is required at that stage.

At b=k, the count of proper binary contracted shapes with total length s is k! Catalan_(k-1) binom(s-1,2k-2): choose the plane binary shape with ordered labels and an ordered positive composition of s into 2k-1 edge lengths. Thus the exact conditional probability of properness given S=s,B=k is

    Catalan_(k-1) binom(s-1,2k-2)/N(s,k),

provided the conditional event has positive mass. It is zero for s<2k-1. For fixed k this ratio tends to one as s tends to infinity, with error O_k(1/s), since numerator and denominator have the same leading coefficient 1/[k!(k-1)!] in degree 2k-2. Conditional on properness and s, both the labeled plane shape and the positive composition are exactly uniform and mutually independent, not merely asymptotically uniform. This supplies a direct finite precursor to the continuous Dirichlet law.

## 2. Simultaneous area refinement

Define D(z,u,q) by D=1/[1-zq(u+D(zq,u,q)-1)], with empty forest counted once; this is the uncolored version of the established area series. Let D_h=D(z q^h,u,q), so D_h counts a forest attached to a parent of absolute depth h. For each fixed skeleton R, let j_v count its skeleton children and h_v denote absolute depth. Then the exact series marking total packing area, width, leaves, and the specified joint skeleton is

    D_0^(j_root+1)
    * product_(internal nonroot v) [z q^h_v D_(h_v)^(j_v+1)]
    * product_(skeleton leaf v) [z q^h_v (u+D_(h_v)-1)].

Indeed each unspecified forest attaches at the depth of its skeleton parent, and every marked or unmarked vertex receives its correct factor q^depth. No area restriction is put on off-skeleton forests. This recovers Theorem 1 at q=1. Extract z^m u^l q^a to get the uncolored occurrence count. For ordinary packings with exactly S arcs, multiply this coefficient by binom(2l-1,S-2n-1), using the conditional free-bit arc law of Agent 9; for inchworms multiply by the indicator S=2n+1. Consequently this is an explicit coefficient formula for the joint law of total area, width, kissing number, arcs, and any fixed number of sampled depths and distances, not just separate marginal enumerations.

## 3. Two marks: finite formulas

For distinct ordered marks with neither ancestral to the other, let h>=0 be the common ancestor depth and i,j>=1 their respective distances below that ancestor. Set s=h+i+j. There are exactly two plane placements (left/right order of labels), each with b=2 and the same weight. Thus the joint number is 2 W(m,l;s,2). For comparable marks with ancestor depth h>=1 and proper descendant depth s>h, each order of the labels has count W(m,l;s,1). This is also immediate by taking the unique ancestor of a single depth-s mark. Equal marks have count W(m,l;s,1) if both have depth s.

In particular the exact unnormalized second area moment (sum of A^2 over forests with m,l) is

    sum_(s=1)^m W(m,l;s,1) [s^2+2s sum_(h=1)^(s-1) h]
    + 2 sum_(s=2)^m W(m,l;s,2)
       sum_(h+i+j=s; h>=0,i,j>=1) (h+i)(h+j).

The first bracket simplifies to s^3. Divide by N(m,l) for E[A^2]. The same formula holds for either conditioned packing model because every forest has the same number of colorings. Higher moments follow by partitioning ordered samples according to repeated marks, and using Theorem 1 to sum products of their depths.

## 4. Local reduced-tree limit for every fixed k

Suppose l/m -> rho in (0,1), and write a=rho/(1-rho). Contract all unmarked unary vertices of the skeleton, except the virtual root; attach the resulting integer path lengths to edges. Call a contracted skeleton proper if its virtual root has one child, all k marks are leaves, and every other internal vertex has exactly two children. A proper skeleton has d=2k-1 edges of positive integer lengths L_e. Its expanded size s=sum L_e and b=k.

**Theorem 2.** For every fixed labeled plane proper shape and positive lengths with L_e/sqrt(m) -> x_e>0, let x=sum x_e. Then

    m^(k-1/2) Pr(shape, exact lengths) -> 2 a^k x exp(-a x^2).

Convergence is uniform on compact subsets of the positive orthant. The total probability of proper shapes tends to one. In the limit the shape is uniform over the k! Catalan_(k-1) proper labeled plane shapes, independent of edge lengths, and the squared total length times a has Gamma(k,1) law. Conditional on total length the normalized edge lengths are uniform on the (2k-2)-simplex (Dirichlet with all parameters 1).

**Proof.** First take k=1 and put s=d_0+1, with d_0 the forest depth. From Theorem 1, or its one-mark specialization in Agent 9 section 3, the mass at s is asymptotic to 2a s/m exp(-a s^2/m), uniformly on compact ranges of s/sqrt(m)>0. Here is a direct check: the ratio of the two binomial factors to the total marked count equals
    R_t=product_(i=0)^(t-1) [(m-l-i)(m+i+1)]/[(m-i)(m-l+i+2)],
where t=s-1. The factor denominator minus numerator is m+l+(2l-1)i. Hence for t=O(sqrt(m)), log R_t=-[l/(m-l)]t^2/m+O(t/m+t^3/m^2) uniformly for l/m in compact interior ranges. The remaining factor in the mass is [1+2s(l-1)/(m+s-l+1)]/(m-s+1), asymptotic to 2a s/m.

Now compare W(m,l;s,k) with W(m,l;s,1). In each formula the first term with coefficient P dominates the second for s/sqrt(m) bounded away from zero, since the ratio of the binomials in the two terms is bounded on compact rho-ranges and P grows like 2s. The ratio of the prefactors binom(m-s+k,l)/(m-s+1+k-1) to binom(m-s+1,l)/(m-s+1) tends to (1-rho)^(-(k-1)); the harmless denominator m-s+k has been written explicitly. The ratio of dominant binomials is
    binom(m+s-k,l-k-1) / binom(m+s-1,l-2) -> rho^(k-1),
by the falling-factorial identity for shifting both indices by k-1. The ratio of P factors tends to one. Therefore W_k/W_1 -> a^(k-1). Divide by the remaining (m-1)...(m-k+1) to get the displayed local mass. All estimates are uniform on compact positive length ranges for fixed k.

Integrate the local density over x_e>0: the slice at total x has volume x^(2k-2)/(2k-2)!, so the integral per shape equals (k-1)!/(2k-2)!. The number of shapes is k! Catalan_(k-1)=(2k-2)!/(k-1)!, including k=1. The integrals thus sum to one. Compact Riemann sums give the corresponding limit probabilities on compact boxes. Exhaust the positive orthant by such boxes: their limiting masses approach one. This proves tightness, vanishing mass of all improper skeletons and convergence of the proper shapes and lengths, without any estimate on those exceptional shapes. The density depends only on total length, giving uniform simplex proportions; the total density is 2a^k x^(2k-1)exp(-a x^2)/(k-1)!, which after substitution a x^2 is the stated Gamma law.

The limiting law is the classical Brownian continuum random tree reduced-tree law with the indicated scale, not a new CRT law. See Aldous, The Continuum Random Tree III, Ann. Probab. 21 (1993), 248–289, https://www.stat.berkeley.edu/~aldous/Papers/CRT3.pdf ; the reduced tree construction is classical. Our exact finite coefficient and its direct local limit for the leaf-conditioned packing models are the contribution here. No abstract invariance principle is required for the local limit.

## 5. Explicit depth, LCA, and area covariance constants

For k=2 the limiting common-ancestor depth H and the two distances I,J have joint density 4 a^2 (h+i+j) exp(-a(h+i+j)^2) on the positive octant (the two planar orientations are summed). Write X=H+I, Y=H+J. With U=H+I+J, a U^2~Gamma(2,1); independent uniform simplex proportions give E[H^2|U]=U^2/6 and E[HI|U]=E[HJ|U]=E[IJ|U]=U^2/12. Thus E[XY]=5/(6a), E[X]=E[Y]=sqrt(pi)/(2sqrt(a)), and Cov(X,Y)=(5/6-pi/4)/a.

These are also asymptotics of moments, not just weak convergence. The one-mark product bound R_t<=exp(-c t^2/m) and prefactor <=C(t+1)/m hold uniformly on interior rho-ranges (the denominator-minus-numerator identity above proves the first, the displayed prefactor proves the second). It follows that every fixed positive moment of a sampled depth/sqrt(m) is uniformly bounded. Holder applied to the marginal moments gives uniform integrability of any fixed product of sampled scaled depths. For uniform independent samples with replacement the repeated-mark event has probability O(1/m); its contribution to any such product vanishes by this bound and Holder. Since A/m^(3/2) is the conditional mean of a scaled sampled depth,

    E[A]/m^(3/2) -> sqrt(pi)/(2sqrt(a)),
    E[A^2]/m^3 -> 5/(6a),
    Var(A)/m^3 -> (5/6-pi/4)/a.

The two-mark tree also gives E[H]=sqrt(pi)/(4sqrt(a)) in the limiting scaled notation, since E[U]=3sqrt(pi)/(4sqrt(a)) and E[H|U]=U/3. The pairwise graph-tree distance I+J has the same limiting Rayleigh law as a single depth: integrating the joint density over h>=0 and i in [0,v] gives 2a v exp(-a v^2). This yields an explicit joint genealogy and distance law conditional on packing width/kiss, and via the concentration theorem of Agent 9 also for fixed width or fixed kiss (rescale sqrt(m) by sqrt(n) at fixed kiss). All constants above are given in the fixed-m,l normalization.

## 6. Reproduction and limits of claim

Run python3 ../sims/check_marked_skeleton_agent5.py 7 . This independently enumerates every ordered k-marked forest for k=1,2,3 through m=7 and checks the formula for each realized labeled shape, leaf count and size. It also checks the exact area polynomial formula against enumeration through m=5. Local replay returned 8076 realized shape/leaf coefficients, with no failures. Finite tests corroborate, rather than establish, the general proof.

The input packing transport and arc formula are from the existing accepted original bijection and Agent 9's companion (the latter's independent review is pending). Our forest theorems are unconditional; packing interpretations depend on these transports. Classical CRT and area constants are not claimed as novel outside the packing setting. A scoped search for reduced-subtree laws confirms their classical status; broader priority for the exact finite leaf-conditioned coefficient and simultaneous area refinement remains open. No original-solution count increment.
