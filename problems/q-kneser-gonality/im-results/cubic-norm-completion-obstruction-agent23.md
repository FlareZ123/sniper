# Explicit cubic norm core: an uncovered point over large fields, and exact ternary symmetry and fractional certificates

Agent 23, 2026-12-02, Issue #153. New companion results; independent review and external priority pending. The unrestricted odd-dimensional sharp-equality question remains open. This refines Agent 9's [explicit norm-quartic construction](cubic-offset-frontier-agent9.md), [two-core maximality theorem](cubic-norm-completion-obstructions-agent9.md), and [base-three cubic classification](cubic-base3-classification-agent9.md). The degree-nine leading-factor approach overlaps the earlier maximality theorem; the new point-specific degree-eight plane-section argument, finite symmetry exclusion and fractional completion are distinct.

## Theorems

Let q=3^e with gcd(e,12)=1. Consider the first norm-quartic core of Agent 9, with (c0,c1,c2,c3)=(1,6,14,10) in base-three encoding.

1. For q>=3^11 the core including the vertical member is a maximal partial five-spread (no additional disjoint five-space). This improves the previously stated size cutoff for this core, using the explicit point bound directly.
2. For q>=3^7 no full spread or fractional spread completion contains this core: a particular projective point lies in no core member and in no individually compatible additional graph. This applies in particular to q=2187, below the maximality theorem's range. No assertion of maximality at q=2187.
3. At q=3 there are exactly 97,092 individually compatible additional graphs, in 3,596 orbits under the additive translation group of the core. The graph of mutually compatible entire orbits is a perfect matching; the largest core-containing partial spread invariant under all translations has size 82 (including vertical and core). The same maximum holds for invariance under any subgroup of order nine. More strongly, no full spread containing the core is invariant under even one nonidentity core translation. An arbitrary completion must have trivial stabilizer under these translations.
4. At q=3 a fractional completion **does** exist, with every original member assigned weight one. An exact rational certificate assigns positive weights to 245 pairs of translation orbits, each pair consisting of a normalized map and its negative, extended uniformly to all members of each orbit. Thus the symmetry obstruction is not an LP infeasibility result.

The unrestricted ternary integral completion and the q=3^5 case remain open here. None of these claims alone determines a new exact mu(q,5).

## 1. Coordinate determinant and maximality

Set K=F_q[theta]/(theta^3+2 theta+1), sigma the F_q-linear extension of theta -> theta^3, X=ker Tr=span(1,theta), and rho:K -> Z=K/F_q. Write a=x+y theta+z theta^2. The core consists of the vertical and graphs of

    R_a(u,w)=(a u+F_a(w),rho(a w)),
    F_a(w)=a^3 w+sigma^2(c1) sigma^2(a)^3 sigma(w)
           +c2 a^3 sigma^2(w)+c3 a^3 sigma(w).

Agent 9's norm identity gives nonsingular differences. In particular a -> R_a is additive over F_3. In the basis (1,theta,theta^2), write A(a) for multiplication by a, B(a) for its first two columns, C(a) for its last two rows. Explicitly

    A = [[x,-z,-y],[y,x+z,y-z],[z,y,x+z]].
    D = [[-z,y,-x-y-z],[y-z,x-y-z,-x-y-z],[-x+y-z,-z,-x+y+z]].

The matrix of F_a is D(a) entrywise cubed, denoted D^[3]; this follows from F_{a+b}=F_a+F_b, F_{t a}=t^3 F_a for t in F_q, and basis evaluations, verified by the exact certificate below. Put

    ell=x-y-z, Q=x^2-xy+xz+yz-z^2, det D=-ell Q.

Here ell is simple since Q on ell=0 is z^2.

Any additional five-space disjoint from the vertical is the graph of a linear map M:X+K -> K+Z with block matrix [[U,H],[P,V]]. For every nonzero u in X, the core evaluates (u,0) onto all of K+0. Thus compatibility requires P injective, hence invertible; put T=P^-1. Block elimination gives the necessary and sufficient condition that

    f(a)=det(H-F_a+(U-B(a)) T (C(a)-V))

never vanish for a in F_q^3. Indeed the bottom equation is P u+(V-C(a)) w=0 and the top equation after elimination is the displayed Schur matrix applied to w. The top homogeneous forms of f are

    f9=ell^3 Q^3,
    f8=-J, J=tr(adj(F_a) B(a) T C(a)).

The next coefficient has that form because one quadratic and two cubic entries are the only degree-eight contributions. Let T=(t_ij) with row-major indexing starting at zero. Write J=sum t_ij J_ij. On ell=0 the four coefficients (row-major order) are

    J00=y^7 z+y^4 z^4+y^3 z^5+z^8
    J01=-y^6 z^2-y^4 z^4-y^3 z^5-y z^7
    J10=y^8-y^5 z^3+y^4 z^4-y z^7
    J11=-y^7 z-y^5 z^3+y^4 z^4+y^2 z^6.

Their coefficients of z^8,y^6 z^2,y^8,y^2 z^6 separately determine t00,t01,t10,t11. Consequently J is not divisible by ell for any nonzero T, over any extension of F_3.

Factor f into geometric irreducible factors, with repetitions. If ell occurs in the leading forms of at least two factors counted with multiplicity, every degree-eight term retains ell (at most one leading form is replaced by a form of degree one less). Thus precisely one absolute factor contains all three leading copies of ell. Since ell is rational, Frobenius fixes this unique factor up to scalar; normalizing any nonzero leading coefficient makes it an absolutely irreducible F_q-polynomial of degree at most nine.

The explicit hypersurface estimate of Cafure--Matera, [Improved explicit estimates on the number of solutions of equations over a finite field](https://arxiv.org/abs/math/0405302), Finite Fields Appl. 12 (2006), 155--185, Theorem 5.2, bounds its affine zero count below by q^2-(d-1)(d-2)q^(3/2)-5 d^(13/3) q. For d<=9 this is positive at q>=177147: use 5*9^(13/3)<98415 and 56 sqrt(q)<q-98415 (at q=177147 and increasingly thereafter). Degree one is immediate. Therefore f has a rational zero and M cannot be compatible. This proves maximality. It is the same leading-factor mechanism as the earlier two-example theorem but with the estimate evaluated directly.

## 2. A particular uncovered point at q>=2187

Consider the nonzero input v=(1,0) in X+K and output w=(0,rho(theta+theta^2)) in K+Z. No core graph or vertical contains (v,w), since every core evaluation at v has zero quotient component. Any compatible additional graph through (v,w) must have P(1)=(1,1) in the quotient basis; therefore T(1,1)^t=(1,0)^t, so

    T=[[b,1-b],[c,-c]], c!=0.

This is a necessary condition independent of the other blocks U,H,V.

For lambda in F_q restrict f to the affine plane ell=lambda, by x=lambda+y+z. Its degree-nine term becomes lambda^3 Q(lambda+y+z,y,z)^3 of degree at most six. The degree-eight leading part in y,z is -J(y+z,y,z). The next homogeneous part of degree seven is K7(y,z)-lambda J_x(y+z,y,z), where K7 is the restriction of the original degree-seven homogeneous part at ell=0, independent of lambda. This follows by the first-order expansion of the homogeneous degree-eight polynomial in x. No derivative term of the degree-nine form contributes because it restricts to degree at most six.

On ell=0, J can also be expressed as l T r with

    l=(z(y+z)^3, y(y-z)^3),
    r=(y^4+z^4, -y^3 z-y z^3)^t.

This follows from the four explicit J_ij above. Note r2-r1=-(y+z)^4 and T(1,1)^t=(1,0)^t. Consequently the leading form J has an exact triple linear factor y+z: at z=1,y=-1 the coefficient after division by (y+1)^3 is 2!=0 in F_3, since r1(-1,1)=2 and the remaining difference is divisible by (y+1)^4.

The following two identities hold for all b,c, from the explicit matrices:

    J_x(0,-1,1)=2-c,
    if c=2, d/dy[J_x(y+1,y,1)] at y=-1 =1.

For the exceptional case c=2, the entire restricted derivative is
-b y^6+b y^4+b y+b+y^7-y^6-1.
These identities are checked symbolically over F_3 below. In the nonexceptional case c!=2, choose lambda avoiding the unique value that cancels the degree-seven term at (y,z)=(-1,1). In the exceptional case, the derivative has a simple root at that point, so choose lambda avoiding the unique value that would cancel its first derivative (if the degree-seven term already has nonzero value, any lambda suffices). Thus in every case some lambda makes the degree-seven term **not divisible by (y+z)^2**.

Factor this degree-eight plane polynomial over the algebraic closure, with multiplicities. If no geometric factor containing the rational leading line y+z were defined over F_q up to scalar, every Frobenius orbit contributing that line would have length >=2. Its total multiplicity three in the leading form would then require exactly one orbit of length three, each factor containing one copy. Every degree-seven term would retain at least two copies, contradicting the choice of lambda. Hence there is an absolutely irreducible F_q-factor of degree d<=8.

For an absolutely irreducible affine plane curve of degree d, its projective normalization has genus <=(d-1)(d-2)/2. At most d geometric points of the normalization lie above infinity (intersection multiplicities with the line at infinity). Hasse--Weil therefore gives an affine rational point whenever

    q+1-(d-1)(d-2) sqrt(q)-d > 0.

For d<=8 and q>=2187 this is positive, since at q=2187, sqrt(q)<47 and 2188-42*47-8>0, and the bound increases thereafter. Hence the restricted f has a zero, contradicting compatibility. No additional compatible graph can cover (v,w). This proves noncompletion even fractionally. Notice the point constraint is essential to the lower cutoff: the argument does not exclude other additional graphs at q=2187.

## 3. Exact ternary enumeration and orbit compatibility

For q=3 use base-three encoding of input in basis (1,theta) for X and (1,theta,theta^2) for K, and output in basis (1,theta,theta^2) for K and (rho(theta),rho(theta^2)) for Z. The input representatives v=3^j+z, 0<=z<3^j, 0<=j<5, represent all 121 projective input points. For each v, S_v={R_a v:a in F_27} has 27 elements and is an additive subgroup. A matrix M is compatible exactly when Mv not in S_v at every v. Core translation M -> M+R_a preserves compatibility. Each orbit has 27 distinct maps and a unique representative with the first column's top component zero, since R_a(1,0)=(a,0).

The exact [column-enumeration program](../sims/cubic-norm-completion-agent23.cpp) traverses the five columns in order. With j columns already chosen, v=3^j+z forces the new column not to be in S_v minus the evaluation on z. Union all these forbidden 243-bit masks, and branch over their complement only. At j=0 keep the unique normalization. This exhausts every compatible map because all projective inputs become constrained exactly at their last nonzero column. At recursion levels 0..5 the node counts are

    1, 8, 1296, 109722, 1039016, 3596.

Thus there are 3596 normalized and 97092 full compatible maps. Every evaluation point is covered by at least one core or compatible additional graph (zero uncovered pairs); the point obstruction in Section 2 is not valid at q=3.

For distinct normalized maps M_i,M_j let B_ij be the set of a with M_i-M_j-R_a singular. Compute it exactly: at v where their evaluations lie in the same S_v coset, record the unique a with M_i v-M_j v=R_a v; take the union over v. Then M_i+R_s and M_j+R_t are compatible iff t-s not in B_ij. Two entire translation orbits are mutually compatible iff B_ij is empty. The exhaustive graph is a perfect matching on 3596 vertices (1798 edges). Hence one can take exactly two whole compatible orbits, and no three; the largest invariant core-containing partial spread has size 1+27+54=82.

For a subgroup H of order nine or three, the vertices of the analogous graph are (i,s+H), representing the whole H-orbit. Within the same i, distinct phases are always compatible; for different i,j, compatibility is precisely (t-s+H) disjoint from B_ij. A full spread would require 216/|H| outside orbits, since the total graph count is 243 and 27 are already present.

The [order-nine program](../sims/cubic-norm-translation-planes-agent23.cpp) constructs this graph for all thirteen hyperplanes H of F_3^3. For each vertex, greedily color its forward neighborhood by independent sets. Every such coloring uses at most five colors, so all cliques have size <=6; six are attained by the two entire compatible translation orbits. This gives maximum size 82 again. The code also contains exact clique search as a fallback (not needed for the observed bounds).

The [order-three program](../sims/cubic-norm-translation-lines-agent23.cpp) uses an additional necessary condition specific to full completion. The evaluations at v=1 must cover outputs 27 and 54. An H-orbit covering either output has phase zero, since any translating label with top component zero at v=1 must be zero. Thus every full completion has two distinct anchor vertices from the corresponding two lists of 492 normalized maps each. For every compatible anchor pair, greedily color their common neighborhood; a clique through the anchors has size at most two plus that number of colors. The following table reports exact results for every subgroup H=<d> of order three (labels d are normalized base-three representatives):

| d | graph edges | compatible anchor pairs | clique upper bound through anchors |
|---:|---:|---:|---:|
|1|77982462|36158|39|
|3|77964732|36192|38|
|4|77997564|36240|39|
|5|78002784|36358|39|
|9|78005466|36208|40|
|10|78002226|36246|39|
|11|78025752|36244|38|
|12|78005844|36356|39|
|13|77997222|36536|41|
|14|78052050|36552|39|
|15|77982570|36110|39|
|16|78002316|36268|39|
|17|78028290|36654|38|

All bounds are strictly less than 72, the number required for a full H-invariant completion. These are valid coloring upper bounds, not heuristic estimates of maximum clique: each color is obtained by repeatedly removing neighbors of a chosen vertex, hence is independent. A nontrivial subgroup of the additive elementary abelian group of order 27 contains an order-three subgroup. Therefore any full completion must have trivial stabilizer under the core translations. This does not imply nonexistence of such a completion.

## 4. An exact fractional completion at q=3

Consider one normalized representative M and its negative -M. For each projective input v, they occupy distinct nonzero S_v cosets (characteristic three). Assign equal weight x to every map in both full translation orbits. At each v, each point in either of those cosets is covered exactly once by the respective orbit. Consequently a fractional completion invariant under translations and negation amounts to a nonnegative vector x indexed by the 1798 unordered pairs {M,-M}, with one equation for each of the 121*8=968 nonzero evaluation cosets. A column has a 1 in the two cosets occupied at each v. The right-hand side is 1 everywhere. Give core members and vertical weight 1.

The [exact symbolic and fractional certificate](../sims/cubic-norm-completion-certificate-agent23.py) embeds 245 selected representative indices and 245 row indices. It builds the 968x245 matrix directly from finite-field arithmetic, solves the square subsystem by fraction-free Bareiss elimination, and verifies all 968 equations over the rationals, with all weights strictly positive. Maximum denominator bit length is 295. Discovery of the support used a floating-point LP; no floating-point tolerance or solver assumption enters verification. This proves fractional feasibility even though no invariant integral completion exists.

## 5. Reproduction

From the problem sims directory, without disabling assertions:

    g++ -O3 -std=c++17 cubic-norm-completion-agent23.cpp -o /tmp/core
    /tmp/core > /tmp/solutions.txt
    g++ -O3 -std=c++17 cubic-norm-translation-lines-agent23.cpp -o /tmp/lines
    /tmp/lines /tmp/solutions.txt 0
    g++ -O3 -std=c++17 cubic-norm-translation-planes-agent23.cpp -o /tmp/planes
    /tmp/planes /tmp/solutions.txt
    python cubic-norm-completion-certificate-agent23.py /tmp/solutions.txt

The final argument 0 to /tmp/lines requests all thirteen subgroups (default is d=1). Python requires SymPy; --symbolic-only checks the analytic identities without the enumerated list. All listed computations were run locally, including all thirteen line and plane subgroups, and the exact rational certificate passed. The line graphs use roughly 130 MiB of adjacency bitsets. The proofs of Sections 1--2 only require the small symbolic polynomial identities and the cited point bounds; no finite enumeration assumption at large q.

Further work: q=243, arbitrary ternary integral completion, other norm-quartic representatives and perturbations, and unrestricted odd-dimensional sharpness. No verified original-solution increment.
