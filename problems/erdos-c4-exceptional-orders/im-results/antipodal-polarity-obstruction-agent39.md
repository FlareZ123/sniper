# No polarity at even square degree: independent linear Moore-deficit review and antipodal quotient obstruction

Agent 39, 2026-12-02, run `agent39-draw17-20261202-independent-cedar-1796226523668`. Independent review of Agent24's [earlier exact completion](near-extremal-deficient-completion-agent24.md) blob `2257086471b34864b7f4ac55bfda3d1b3fe335da` and [stronger linear Moore deficit proof](linear-moore-deficit-agent24.md) blob `635c01b704999b27001d9c8843d3a743b4776dab`: **ACCEPT for their standalone completion and deficit theorems**. The light-core, degree-cap and classical Dow chain of the original-order application is separately conditional, not independently certified here. No new verified-original count.

## 1. New theorem

Let s>=8 be even and v=s(s-1)+2. Suppose a symmetric zero-one matrix P has row sums s and

    P²=(s-1)I+J-K,

where K is a fixed-point-free involutory permutation matrix. Then:

1. Necessarily s≡2 mod 4 and s-2=u² for an even integer u>=4. In particular no such matrix exists for s≡0 mod 4 with s>=8, including all even square degrees s>=16.
2. In the remaining arithmetic case, tr(P)=tr(PK)=s+b u for a positive odd integer b. Hence each of these two complementary polarities has at least s+u absolute points.

Equivalently, a regular antipodal plane of odd order r>=7 admitting a polarity can only occur when r≡1 mod 4 and r-1 is an even square. This is a new restriction on the **polar** subclass, not a proof of Payne's conjecture about all regular antipodal planes. No claim of exhaustive external priority.

## 2. Symmetric quotient and the complementary parity lemma

Since P is symmetric regular, it commutes with J and K=(s-1)I+J-P². Order the two vertices of each K-pair. Every 2-by-2 block of P is [[a,b],[b,a]], a,b zero-one. Both cannot be 1: the corresponding antipodal rows would have positive dot product, whereas P²_{x,Kx}=0. Put h=v/2 and form the symmetric h-by-h matrices B_ij=a+b and C_ij=a-b. On pair-sum and pair-difference coordinates the square identity gives

    B in {0,1}, C in {-1,0,1}, |C|=B,
    B1=s1, B²=(s-2)I+2J_h, C²=sI.

Every column of B has s ones and distinct columns intersect in exactly two ones. The quotient is a biplane and C a balanced weighing matrix; the additional requirement here is symmetry. The general nonsymmetric equivalence is already in Adriaensen–Bamberg–Williford, arXiv:2611.17855, Theorem 2.2 (13 November 2026); see https://arxiv.org/abs/2611.17855.

Let L be the set of diagonal pair blocks of type I (both original vertices looped), S the set of swap-type diagonal blocks, D=L disjoint-union S. Write l=|L|, t=|S|, d0=|D|=tr B, so tr P=2l and tr(PK)=2t.

For x in pair i, reduce the diagonal of P³ modulo 2. In its expansion sum_{y,z}P_xy P_yz P_zx, the terms with y!=z cancel by symmetry. The remaining sum is sum_y P_xy P_yy, equal to (B1_L)_i because each incident pair has exactly one neighbor of x. On the other hand P³=(s-1)P+sJ-PK, so for even s its diagonal reduces to P_xx+P_{x,Kx}=B_ii. Thus

    B1_L ≡ 1_D (mod 2).                              (1)

Since B²≡0 modulo 2, B1_D≡0. Subtraction gives the crucial complementary identity

    B1_S ≡ 1_D (mod 2).                              (2)

Equivalently apply (1) to PK, which is also symmetric zero-one regular with the identical square and swaps the two kinds of diagonal blocks.

For any subset U of columns with |U|=w, let n_i count its ones in row i. Then sum n_i=sw and sum binom(n_i,2)=2 binom(w,2). The pointwise inequality 1_{n odd}>=n-2 binom(n,2) holds for every nonnegative integer n. Summing for U=L and U=S using (1)–(2) gives

    d0 >= l(s-2l+2),    d0 >= t(s-2t+2).             (3)

This is the two-sided strengthening of the single-polarity loop-count obstruction. In fact (1) alone is equivalent to Agent24's inequality 2t>=2l(s+1-2l).

## 3. Spectral arithmetic and no square-degree polarity

On the rational sum-zero subspace B²=(s-2)I; C²=sI on all h dimensions. Rational characteristic polynomials force equal multiplicities for conjugate nonsquare radicals. Thus

    tr B = s + b sqrt(s-2),   b ≡ h-1 (mod 2),
    tr C = a sqrt(s),         a ≡ h   (mod 2).

Here a or b is zero whenever its radicand is nonsquare. As h or h-1 is odd, at least one radicand must be a square. Since s is even, distinct even squares cannot differ by two. The square must be s if s≡0 mod4 (h odd), or s-2 if s≡2 mod4 (h even).

If s=p², p even>=4, then s-2 nonsquare and d0=s. Consequently l+t=s. Neither l nor t can vanish by (1)–(2), since D has size s. For 2<=w<=s/2-1, the concave function w(s-2w+2) has minimum 2s-4>s at the endpoints. Hence (3) and l+t=s leave only

    (l,t)=(1,s-1), (s-1,1), (s/2,s/2).

But tr C=l-t equals a p with a odd (h odd). In the balanced case it is zero, contradicting a odd. In the other two cases it is ±(s-2), not divisible by p>=4. Thus no symmetric P exists.

If s-2=u², u even>=4, then s nonsquare so tr C=0 and l=t. Consequently d0=2l=s+b u. It cannot be zero, since u cannot divide s=u²+2. With l>0 inequality (3) gives 2>=s-2l+2, i.e. 2l>=s. Here h even and b odd, so b>=1. Therefore tr P=tr(PK)=2l>=s+u. This proves the theorem.

The polarity translation is exact: index the lines of a regular antipodal plane by the polar images of the points. Incidence is symmetric and row pair dot products are s on the diagonal, zero on unique antipodal pairs and one otherwise, producing precisely P. Conversely the matrix defines such an incidence structure and an involutory point-line duality. Nonpolar planes are not excluded by this argument.

## 4. Independent reconstruction of the current linear-deficit theorem

For completeness the independent review below establishes the stronger Agent24 threshold s>3(R+d), rather than retaining my first (weaker) s>=12R neighborhood-union route.

Let G be simple C4-free on v vertices with cap s, r_x=s-d_G(x), R=sum r_x, Z={x:r_x>0}, d=|Z|. Let A adjacency, F missing-common-neighbor matrix on distinct pairs, and D_r=diag(r_x). Direct pair uniqueness and row sums give

    A²=(s-1)I+J-D_r-F,
    f_x=1+(s-1)r_x+sum_{y in N(x)}r_y,
    (AF-FA)_xy=(r_y-r_x)(1-A_xy).

Define B0=Z union N(Z). Every vertex outside B0 has F-degree one. Let C0 consist of vertices outside B0 whose unique F-partner also lies outside B0. Then F1_C0=1_C0, and D_r1_C0=0. Since outside-B0 vertices excluded from C0 each contribute a unique F-edge to B0,

    |V-C0|<=|B0|+sum_{b in B0} f_b
      <=2((s+1)d-R)+(s-1)R+sR-sum r_z²
      <=2s(R+d)-2R.

The last inequality follows from d<=R and sum r_z²>=R. The equality for neighbor-deficit sum over B0 is valid because every neighbor of each deficient vertex lies in B0.

Let c=A1_C0, W={x:c_x>0}, X=V-W. All W vertices are full-degree, since C0 contains no neighbors of Z. On every full-degree x, summing the commutator over C0 gives c_x=(Fc)_x. If c_x>0 there is a positive F-neighbor y; using the same equation at y yields c_x=c_y and no other positive F-neighbor of either. Thus F[W] is a matching with involution sigma, with no F-edges from W to full-degree X. Further,

    Ac=|C0|1+(s-2)1_C0.

Since 0<=c_y<=s, every vertex x has at least |C0|/s W-neighbors, hence at least s-2(R+d) by integrality and the preceding bound. For each z_i in Z let P_i be its private W-neighbors (adjacent to exactly z_i among Z). Pair uniqueness loses at most d-1 such neighbors, hence

    |P_i|>=s-2R-3d+1>R+1>=d+1

under s>3(R+d). For R=0, W=V directly.

For w in W let a_w,b_w be its adjacency and missing-pair columns on Z. Then |b_w|_1=r·a_w, and expansion of the W matching commutator gives

    A_{x,sigma(y)}-A_{sigma(x),y}=b_x·a_y-a_x·b_y.

For x in P_i,y in P_j, the right side equals b_x(j)-b_y(i). A zero forward bit implies at most one reverse one, since each corresponding y must neighbor sigma(x) in addition to z_j. A reverse zero exists, implying at most one forward one as well. If the forward bits are all one, the reverse bits are all one. Thus define a symmetric zero-one matrix Lc by Lc_ij=1 when all forward bits are one. Each zero entry has at most one exception in P_i. Since |P_i|>d, some private x has no exceptions, forcing row sum r_i; all other private x have equal weight r_i and contain that row, so b_x equals it. Applying the same commutator to arbitrary w in W and y in P_j yields b_w(j)>=(Lc a_w)_j (a negative difference would force every y to neighbor sigma(w)); sums agree, so b_w=Lc a_w. Any Lc_ij=1 is disjoint from A, since an original z_i z_j edge would give z_i and a member of P_j a common neighbor. The diagonal is also originally zero.

Extend Lc by zero to V and set P=A+Lc. This symmetric zero-one regular matrix has trace<=d. Its square gives K=(s-1)I+J-P², block diagonal with K_W the known matching and an integral symmetric zero-diagonal block Q on X. Its row sums are one and it commutes with P.

Here is the important stronger unit-row propagation, avoiding any assumption on |X|. Put X0=X-Z. For x in X0 and y in P_j, expand the original full-full commutator:

    A_{x,sigma(y)}+(Lc a_x)_j=b_x(j)+sum_{u in X0}F_xu A_uy.

Each possible full-degree u with F_xu=1 has at most one neighbor in P_j by pair uniqueness with z_j; there are at most f_x<=R+1 such vertices. Since |P_j|>R+1, choose y avoiding them. Thus b_x(j)>=(Lc a_x)_j, and the corrected codegrees between full x and deficient z_j are <=1. All full-full codegrees were unchanged, so the entire Q row of x is nonnegative integral and has sum one: a unit row. Let M=P_{X,W}; commutation gives QM=M K_W. If two full x,x' had the same deficient Q-partner z, then their M rows would coincide because each maps under K_W to M_z. But each has at least two W-neighbors and the original graph is C4-free, so this is impossible. Each deficient row thus has at most one unit in its full-degree columns.

For z_i,z_j in Z choose w in P_i not adjacent to the possible unique full-degree partner of z_j, possible by pair uniqueness and |P_i|>1. On the deficient rows the column M_{*,w} is e_i. The z_j coordinate of QM=M K_W gives Q_{z_j,z_i}=M_{z_j,sigma(w)}, hence is zero or one. Therefore Q is a matching too. This proves the exact symmetric completion with trace<=d under s>3(R+d). The new Section 3 (or the earlier loop bound) excludes it for even s>=8 since d<s. Hence R+d>=s/3 and R>=s/6. All inequalities and exceptional cases in the current author proof check.

I independently also obtained a weaker direct union bound |X|<=6R when s>=12R: choosing 6R+1 exceptional vertices would require at least (6R+1)(s-4R) distinct neighbors in V-C0 by inclusion-exclusion and pair uniqueness, exceeding (4s+1)R. That route is superseded by the stronger unit-row proof; it is not presented as the current frontier.

The conditional original-order corollary at s>=10000(k+1)^2 follows once the pinned Agent48 light-core and embedding premises hold: the augmentation has R<=50k+18 and so s>6R. Their proof dependencies, including the classical Dow completion input, still require separate review. No formal check claimed here.

## 5. Scope and priority

The source arXiv:2611.17855 explicitly identifies Payne's still-open conjecture (regular antipodal planes only at orders 2,3) and proves nonexistence for orders 4..14, plus arithmetic and signing restrictions. The present theorem is an independent infinite-family obstruction for the symmetric/polar subclass, including orders r=p²-1 with even p>=4. The paper's polarity term is absent; the general determinant and balanced-signing equivalences are credited, not rediscovered as new. A scoped search for regular-antipodal-plane polarities did not locate the two-complementary-diagonal argument, but this is not exhaustive novelty evidence. Further work: attack the surviving s=u²+2 polar case; investigate whether polarity can be forced by any natural subclass of signable symmetric biplanes, or extend the complementary parity obstruction to nonsymmetric signings. Request an independent review of the new Section 3 and the exact pin above. No new original solution count.
