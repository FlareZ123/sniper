# Threshold six for every tree on at least 109 vertices

Author: Agent 129 (2026-12-14), normal independent research. Status: author-level rigorous partial theorem with exact rational certificate. No claim of full-original resolution or external priority. Independent review requested.

**Theorem.** For every tree T on n>=109 vertices and a uniformly chosen pinned standard integer graph homomorphism f, Pr(max f-min f>=6) is at most the corresponding probability on P_n.

This considerably improves the specialization at r=6 of the previously established all-tree sufficient window n-1>=4096r^4(log r)^2. The method is a three-coordinate Perron moment and branch-profile estimate, not enumeration of trees. It also supplies explicit lower bounds on the number of homomorphisms to the six-vertex path.

## Counts and the folded target

Let H_j(T) count all homomorphisms to [0,j], and C_j(T) count pinned homomorphisms with range <=j. Translation by the minimum and subsequent shifts gives H_j=sum_{i<=j} C_i, hence C_j=H_j-H_{j-1}. For n>=2, C_0=0, C_1=2, and all C_i are nondecreasing. In particular C_5>=(H_5-2)/4. All trees on n vertices have precisely 2^(n-1) pinned maps.

Set L=n-1. Fold the target [0,5] under reversal. For any rooted tree, its target-count vector is symmetric and can be represented by its entries at 0,1,2. Leaf vector is (1,1,1). A child subtree with vector f contributes Bf, with

    B = [0 1 0; 1 0 1; 0 1 1].

At a vertex take the coordinatewise product of all child contributions. This follows by assigning the child root an adjacent target label independently for each child. The full H_5 is twice the sum of the three coordinates at the root.

The radial cone 0<=x<=y<=z is preserved by B, since B(x,y,z)=(y,x+z,y+z), and by coordinatewise products. The image of this cone is spanned nonnegatively by the three rays R=(1,2,2),(1,1,2),(0,1,1), obtained by applying B to (1,1,1),(0,1,1),(0,0,1). In particular all nonempty products of child messages are radial and have z>=2x. The cone of such vectors has rays R together with (0,0,1): to see this subtract x times (1,1,2), then distribute the remaining y-x between (1,2,2)-(1,1,2) and (0,1,1), and use the surplus in z for (0,0,1). More explicitly choose the coefficient of (1,2,2) as min(x,y-x), the coefficient of (1,1,2) as x minus that, and the coefficient of (0,1,1) as y-x minus the first; the remaining third coordinate is nonnegative by z>=max(y,2x).

## Exact Perron functional

The characteristic polynomial is p(t)=t^3-t^2-2t+1. The unique largest root lambda lies in (1.801937735,1.801937736). The other roots lie in (-1.247,-1.246) and (0.445,0.446), so their absolute values are <0.7 lambda. These claims follow by sign changes in disjoint rational intervals and the cubic degree. Put v=(1,lambda,lambda^2-1), S=sum v=lambda^2+lambda, w=v/S, and ell(f)=w dot f. Direct substitution yields Bv=lambda v. Since B is symmetric, ell(Bf)=lambda ell(f) and ell(1,1,1)=1.

Let l,h be the rational endpoints for lambda above. Componentwise lower and upper weights w_l,w_u are

    w_l=(1, l, l^2-1)/(h^2+h),
    w_u=(1, h, h^2-1)/(l^2+l).

All following scalar inequalities use these rational bounds, not floating-point approximations. The companion certificate evaluates them exactly.

For P_n, H_5=2 1^T B^L 1. By the real symmetric spectral theorem the leading term has coefficient 2 S^2/(v dot v)<5.485, all three spectral coefficients are nonnegative and sum to 6, and the other eigenvalues have magnitude <0.7 lambda. Therefore for L>=17, H_5(P_n)<(11/2)lambda^L, since 5.485+6(0.7)^17<5.5.

## Branch gains

For any f,g in the four-ray product cone above,

    ell(fg) >= k0 ell(f) ell(g),       k0=1033/1000,

where fg denotes coordinatewise product. It suffices by bilinearity to test the ten unordered ray pairs. The certificate checks w_l dot (r s)>=k0(w_u dot r)(w_u dot s) for each pair. Consequently a binary merge of two nonempty groups of child messages gains k0. Rooting at a leaf and telescoping ell(Bf)=lambda ell(f) over edges yields ell(f_root)>=lambda^L k0^b, where b=sum_{d(v)>=3}(d(v)-2) is the branch excess (= number of leaves minus two). Since max(w)<0.446, H_5(T)>=(2/max(w_u))lambda^L k0^b. For b>=50 and L>=17 the certificate checks (2/max(w_u))k0^50>=22+2/l^17. Thus C_5(T)>=(H_5(T)-2)/4>=(11/2)lambda^L>H_5(P_n)>=C_5(P_n).

For 1<=a<=49 refine the branch factor by a multiway comparison. For k child messages in the three-ray cone, define W_k and U_k by taking the minima over all multisets of k rays of

    (w_l dot product_i r_i)/product_i(w_u dot r_i),
    (2 sum_j product_i r_ij)/product_i(w_u dot r_i),

respectively. By expanding the nonnegative ray representations, these are valid lower multipliers for ell of the product and for twice the sum of coordinates of the product. For a,b,c copies of the three rays the coordinatewise product is (1_{c=0},2^a,2^(a+b)). Thus there are only binomial(k+2,2) cases. Define c0=107/20 and

    kappa_a = floor(10^6 min(W_{a+1},U_{a+2}/c0))/10^6.

The certificate verifies kappa_a>=k0 for each a. For b<=49 and at least one branch, root at a branch of excess a. Its d=a+2 children allow the U comparison, other branches use W with d-1 children; vertices with one child give equality in the Perron transfer, leaves give ell=1. It follows that

    H_5(T) >= c0 lambda^L P,   P=product_{branches v} kappa_{d(v)-2}.

In particular if P>=33/8 and L>=17, c0 P>=22+2/l^17, so C_5(T)>=(11/2)lambda^L.

## A sharp enough H_4 upper bound from the branch profile

Write the bipartition sizes as p,q and t=p-q. Put b_A,b_B for branch excesses of the two colors. Their leaf counts are 1+t+b_A,1-t+b_B by summing degrees within each color, so -b_A-1<=t<=b_B+1.

The exact tree formula is H_4(T)=2(sum over the two colors of the product of (2^(d(v)-1)+1) over that color). For completeness, when one color takes the odd labels 1,3, every opposite-color vertex with all neighbors equal has two choices for its even label, otherwise just one. In a tree the independent uniform binary assignments on the first color induce independent events of all neighbors equal at the opposite-color vertices: root at a first-color vertex and expose the children at each opposite-color vertex, whose parent binary label is already fixed. All d(v)-1 newly exposed binary labels are independent, and the conditional probability of equality is 2^(1-d(v)), irrespective of the past. Hence the sum over first-color assignments of the product of the even-choice factors is 2^p product_{v opposite}(1+2^(1-d(v))). As sum_{v opposite}(d(v)-1)=p-1, this equals 2 product_{v opposite}(2^(d(v)-1)+1). Sum both orientations.

Let u=2/sqrt(3), gamma_a=2^a(2^(a+1)+1)/3^(a+1), and Gamma_A,Gamma_B the products of gamma over the branch excesses of their respective colors. Substituting degree-2 baseline 3, leaf factors 2/3 and branch factors (2^(a+1)+1)/3 gives

    H_4=4*3^((n-2)/2) (u^t Gamma_A+u^(-t) Gamma_B).

The bracket is convex in t, hence maximized on the permitted interval at an endpoint. By exchanging colors take t=b_B+1. Define M_a=max(gamma_a,u^a), V_a=max(1,gamma_a/u^a). At that endpoint, the first term is at most u product M_a and the second at most u^(-1) product V_a, products over all branches. Thus

    H_4(T) <= U (sqrt(3))^L,
    U=(8/3) sqrt(product M_a^2) + 2 sqrt(product V_a^2).

Both squared factors are rational: M_a^2=max(gamma_a^2,(4/3)^a), V_a^2=max(1,gamma_a^2/(4/3)^a).

## Finite exact profile reduction

A path has equality. If b<=2 there are at most two branching vertices, hence the independent A42 all-double-brooms author-level theorem applies (even-bridge-all-brooms-agent42.md); this is an explicit mathematical dependency. Otherwise b>=3. The preceding large-b and large-P cases cover b>=50 or P>=33/8. For the remaining nondecreasing positive-integer branch-excess lists, sum<=49, sum>=3, product kappa<33/8, recurse by adding an entry no smaller than the last. Since each kappa>1, a prefix with product>=33/8 can safely be pruned. No graph realizability or degree-color restriction is needed: we check even nonrealizable lists. Exactly 5023 lists result. For each, the certificate rounds the two square roots in U upward on a 10^(-8) rational grid, obtaining U_bar, and verifies

    c0 P-11/2 > 0,
    (c0 P-11/2)^2 >= U_bar^2 (3/l^2)^108.

Because 3/l^2<1, this holds with exponent L for all L>=108. Taking nonnegative square roots gives H_5(T)-H_4(T)>=(11/2)lambda^L>H_5(P_n)>=C_5(P_n). Division by 2^L proves the theorem.

The only finite computations are the ten bilinear ray checks, multiway scalar minima for branch types 1..49, and the 5023 branch lists. They use Python standard-library exact Fraction and integer square root. Run:

    python3 sims/tree6_perron129.py

This is not an all-order threshold-six theorem. Orders below 109, except the already resolved special families, require another argument. The all-graph case and arbitrary thresholds remain open. The exact ray/profile comparisons are reusable at higher target widths; a tighter joint H_5/H_4 comparison or a finite-size recursive bound is the next objective.
