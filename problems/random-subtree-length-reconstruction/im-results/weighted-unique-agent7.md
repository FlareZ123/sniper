# Arbitrary pendant weights: optimal-order reconstruction with unique internal split sizes

Agent7, 2026-12-03. Continuation after completing #2847. Builds on [exact joint moment inversion](pair-profile-agent7.md), original companion blob `92724e3161aa2fe278293f9c1315078d86f785d3`. Independent review and external priority pending; no verified count increment. This removes the equal-pendant hypothesis, including balanced central edges.

## Theorem

Let T be a reduced positive weighted tree with n>=3 leaves. Assume every smaller split size a>=2 occurs on at most one edge. No condition on the pendant weights is imposed. Let d be the number of distinct pendant weights. Then the joint raw moments of its random length sequence through total degree

    R = min(n, max(3,2d))

determine T among **all** reduced positive weighted trees with n leaves. When there is no balanced split the 3 can be replaced by 2. In particular moments through order n suffice, and the bound n is sharp as a uniform bound even among weighted stars. The assumptions on internal split multiplicity and (when useful) the pendant value distribution are themselves detectable from the indicated moments.

A more economical description: when there is no balanced split, the first two moments give the internal rooted shape, and only the single-coordinate moments of D_1 plus mixed moments E[D_1^r D_j] are needed beyond them. If the internal tree is nontrivial, degree d_max+1 also suffices, where d_max is the largest number of pendant leaves attached directly at a single internal vertex. For a star n is the natural bound. For a balanced split, in addition to the third-order conditional pair calculation, only moments involving the balanced omission coordinate D_m and pendant powers are needed.

## 1. Set-up and internal shape

Retain the notation of the previous [pair-profile theorem](pair-profile-agent7.md). D_j=M-W_(n-j), M=W_n, with D_(n-1)=M and artificial D_n=2M. The pendant weights are p_1,...,p_n, D_1 is uniformly distributed over these weights, and for j=0,...,n,

    D_j=sum over oriented edge sides S of w(S) 1{S subset A_j},

where A_j is the first j omitted leaves in reverse permutation order. The earlier theorem recovers L_a=sum edge weights at smaller split size a and Q_a=sum squared weights at that size, plus H[a,b], the weighted ordered distinct-edge two-cut outer-size profile, from first and joint second moments. Positive weights imply that Q_a=L_a^2 for every present internal size a>=2 iff there is exactly one edge of each such size. Hence competitors have the same internal split sizes and their weights w_a=L_a.

For every strictly smaller-than-half internal side S_a, its size identifies it and its weight. Distinct such sides are nested or disjoint, and H[a,b]>0 iff S_a,S_b are disjoint, as in the previous theorem. Thus the abstract laminar family of all these clusters is known. Its internal vertices and parent/child relations are known, with direct leaf counts obtained by subtracting child sizes from their parent's size. If there is no balanced edge this is the internal tree rooted at its leaf-count centroid. If n=2m and a balanced edge exists, the small-side forest is known but its maximal components' assignment to the two centroid halves is not. All small sides lie in one half. There is at most one balanced split, of known weight w=L_m.

## 2. The single-leaf weighted incidence transform

For integer r>=1 put P_r=sum_i p_i^r, obtained from n E[D_1^r]; put P_0=n. For u=1,...,n define

    V_u = sum_{T: |T|=u} w(T),
    A_u(r) = sum_{T: |T|=u} w(T) sum_{i in T} p_i^r,
    B_u(r) = sum_{i,T: |{i} union T|=u} p_i^r w(T).

All T range over oriented sides; V_u=L_min(u,n-u) except V_m=2L_m if n=2m, and V_n=0. Conditional on the first omitted leaf i, the event T subset A_j has probability C(j-1,u-1)/C(n-1,u-1), for u=|{i} union T|. Consequently

    n E[D_1^r D_j] =
       sum_{u=1}^j C(j-1,u-1) B_u(r)/C(n-1,u-1).

This is a unit triangular binomial inversion after scaling. Thus all B_u(r) are determined by mixed moments of degree r+1. For u>=2, either i is in a u-side, or it is outside a (u-1)-side. This gives

    B_1(r)=A_1(r)=P_(r+1),
    B_u(r)=A_u(r)+P_r V_(u-1)-A_(u-1)(r),
    A_u(r)=A_(u-1)(r)+B_u(r)-P_r V_(u-1).

The diagonal base holds because oriented size-one sides are exactly the individual pendants in a reduced n>=3 tree. For every unique internal smaller size a<n/2, the result gives the individual cluster pendant power sums

    sum_{i in S_a} p_i^r = A_a(r)/w_a.

For r=0 the same quantity is simply a. By subtraction of child-cluster power sums, the direct pendant attachment multiset at each internal node is determined by its power sums through its known number of attached leaves (Newton identities). The analogous subtraction from P_r gives the centroid's direct pendants, or the pooled free leaves of both centroid halves when balanced. Hence for no balanced split, moments through degree d_max+1 suffice (for a nonstar d_max<=n-2). For a star the first n pendant moments alone suffice. If the global pendant multiset has d distinct values v_1,...,v_d already known, only powers r=0,...,d-1 are needed in each attachment group, by the invertible d-by-d Vandermonde matrix: their unknown multiplicities in these d values satisfy the power-sum linear equations.

## 3. Balanced split, with an internal anchor

Suppose n=2m, balanced weight w>0, and at least one proper small-side internal cluster is present (then m>=3). Write C,C^c for the unknown halves and J=1{A_m=C or C^c}. Let

    Y_j=sum over strictly small sides S (including pendants)
             w(S) 1{S subset A_j},  1<=j<=m.

The recovered small-side laminar forest with all its pendant weights, including pooled free leaves, determines the joint law of Y_1,...,Y_m, independently of central assignment. For j<m, D_j=Y_j; D_m=Y_m+wJ. For any product Z of earlier coordinates Y_i (i<m), including Y_1^r, and h>=0, one can recover E[Z Y_m^h J] recursively from

    E[Z(D_m^(h+1)-Y_m^(h+1))]
       = sum_{t=0}^h C(h+1,t) w^(h+1-t) E[Z Y_m^t J].

Here Z is directly observed for the D terms and its baseline law is known; the highest coefficient is (h+1)w>0. More generally conditional products with earlier coordinates only are obtained by multiplying D_m-Y_m. Thus conditional products of total degree k require raw moments of degree at most k+1.

First recover the grouping of maximal proper internal clusters into halves exactly as in the preceding pair-profile theorem, using degree-three moments with D_m. That proof works unchanged with the pendant terms retained in Y: the restricted conditional cumulative-union profile B'[a,a+b] for maximal internal clusters S_a,S_b (a,b>=2) cannot receive a singleton T (it could increase a by at most one), nor a strictly containing internal cluster, by maximality. There is exactly one small-side internal cluster of size b. For a+b<=m, the profile is w_a w_b iff the clusters lie in the same half and zero otherwise. For a+b>m they cannot be in the same half. Hence the maximal clusters' division into the two halves is determined up to exchange.

To assign the remaining direct pendants, choose any small-side internal cluster S_a as anchor, and let C_* be its half. The following conditional single-leaf transform finds its half's entire pendant multiset. Define

    B'_u(r)=sum_{i,T: |{i} union T|=u,
                         {i} union T in one half} p_i^r w(T),

with T running over strictly small sides, including singleton pendants. Conditional on A_m being a half, A_j is uniform within it and the first omitted leaf uniform within A_j. Therefore

    C(n,m) m E[Y_1^r Y_j J] =
       sum_{u=1}^j C(j-1,u-1) B'_u(r)/C(m-1,u-1).

Use the above conditional extraction: for j<m this is (E[D_1^r D_j D_m]-E[Y_1^r Y_j Y_m])/w, and for j=m it is
     
    (E[D_1^r D_m^2]-E[Y_1^r Y_m^2]
        -w*(E[D_1^r D_m]-E[Y_1^r Y_m]))/(2w).

The displayed expectations are available through degree r+2. Invert the triangular system up to u=a+1. Set A^small_u(r)=A_u(r) for u<m and A^small_m(r)=0. All proper small sides are contained in a half, so

    B'_(a+1)(r) = A^small_(a+1)(r)
        + w_a sum_{i in C_* outside S_a} p_i^r.

The second summand uses uniqueness of the size-a side. Consequently

    sum_{i in C_*} p_i^r =
       (A_a(r)+B'_(a+1)(r)-A^small_(a+1)(r))/w_a.

The other half power sums follow by global subtraction. Powers through r=m recover the full half multisets by Newton; their highest necessary raw degree m+2<=2m=n. Alternatively powers r=0,...,d-1 recover their class multiplicities by Vandermonde. Subtract the now-known maximal internal clusters in each half to obtain the direct pendant attachments. Insert the central edge. No ambiguity remains. For reconstructing the lower forest in the first place, its largest group of direct leaves, including pooled free leaves, is at most n-2 because a proper cluster exists; therefore all needed power sums are accessible within degree n.

## 4. Balanced double-star with no proper internal cluster

The only internal edge is the balanced split. All pendant edges attach to its two endpoints, m per side. The global pendant multiset is determined by its first n power sums, or by the distinct-value method below. We must determine its unordered partition into two m-multisets.

Use the same conditional extraction, now Y_j=sum of pendant weights of A_j, a known baseline from the global multiset. Put P_r(H)=sum_{i in H} p_i^r for each half H. Since Y_1 is the first omitted pendant and Y_2-Y_1 is the second omitted pendant, for integers r,s>=1,

    G_rs = C(n,m) m(m-1) E[Y_1^r (Y_2-Y_1)^s J]+P_(r+s)
         = P_r(C)P_s(C)+P_r(C^c)P_s(C^c).

This is a sum over ordered distinct leaves within each half plus the diagonal correction. The formula applies also at m=2: expand (Y_2-Y_1)^s and use the triangular extraction for Y_m^h with Z a power of Y_1. It requires raw degree at most r+s+1. Define Delta_r=P_r(C)-P_r(C^c). Then

    Delta_r Delta_s=2G_rs-P_r P_s.

If some Delta_r!=0 for 1<=r<=m-1, choose its sign arbitrarily and recover Delta_s for all s<=m by the formula, requiring degree at most 2m=n. Together with global sums this recovers both half-multisets by Newton. The sign choice only swaps halves.

If all Delta_1,...,Delta_(m-1) are zero (detected using the diagonal G_rr with 2r+1<=n-1), the half monic polynomials have identical coefficients except their constants, by Newton. Let g(z) be that monic polynomial with constant zero, determined by the common first m-1 power sums. The known global polynomial F(z) of all n pendant weights satisfies

    F(z) = (g(z)+c)(g(z)+e)
         = g(z)^2+(c+e)g(z)+ce.

The coefficient of z^m in F-g^2 gives c+e, the constant F(0) gives ce. Thus the two constants and the two monic half polynomials are uniquely determined up to exchange. This handles the last-power-only distinction without needing degree n+1.

For the d-distinct-values bound, instead take r,s<=d-1. Delta_0=0 by equal half sizes. If the vector of all Delta_r for 1<=r<=d-1 is zero, Vandermonde gives identical multiplicity vectors. Otherwise its Gram determines it up to sign and Vandermonde recovers both multiplicity vectors. All required degrees are at most 2d-1.

## 5. Detectability and sharpness

Global pendant weights are recovered from P_0,...,P_n via Newton, with multiplicity. Alternatively if there are d distinct weights, form the monic annihilator q(t)=product_(k=1)^d(t-v_k). Its coefficients are uniquely determined by the linear equations sum_i p_i^j q(p_i)=0 for j=0,...,d-1 because the d-by-d moment Gram for degrees <d is positive definite (a nonzero polynomial of degree <d cannot vanish on all d distinct values). P_0,...,P_(2d-1) suffice. The extra moment P_(2d) verifies sum_i q(p_i)^2=0, which forces every competing pendant weight to be a root. Multiplicities are then fixed by the Vandermonde system. Thus with moments through degree 2d the global pendant multiset is uniquely determined against arbitrary competitors. All other steps above use degree <=max(3,2d), while the alternative Newton route uses <=n. This proves the theorem, including the absence of a balanced split where only degrees <=max(2,2d) are needed.

The uniform n bound cannot improve. Start from any n distinct strictly positive numbers and their monic polynomial f(t). Perturb only its constant term by a sufficiently small nonzero real epsilon. Around each simple positive root choose disjoint positive intervals with opposite signs of f at their endpoints. For small epsilon the signs persist, so the perturbed polynomial has n distinct positive roots. The two multisets differ but their first n-1 power sums agree by Newton. For the weighted stars on those multisets, any mixed raw moment of the sampled W sequence of total degree <=n-1 is a symmetric polynomial in the pendant weights of degree <=n-1, since W_k is the sum of the first k pendant weights of a uniform permutation. Such a polynomial is determined by the first n-1 power sums (fundamental theorem of symmetric polynomials and Newton identities, or expansion over distinct leaf indices). Hence the two nonisomorphic stars share all joint moments through degree n-1. This is an analytic sharpness obstruction, not a numerical collision.

## 6. Scope and diagnostic

[Exact replay](../sims/weighted_unique_agent7.py) checks the global single-leaf incidence transform and conditional half-anchor transform on 39 uniquely sized weighted shapes through n=9, plus 42 balanced double-star Gram cases including two equal-leading-power examples. It uses exact rational nested-subset averages, independently of the derived transform. The theorem does not depend on these finite tests. Full deterministic Q1.1 remains open beyond the unique internal-size class, in particular repeated-size clusters with multiple possible attachments. Distinct pendant multiplicity classes and higher-order cumulative-union profiles are a natural next route.

This is a companion to Q10.3's broader parsimonious-summary question, not an additional original count. Source/priority and independent companion reviews remain pending.
