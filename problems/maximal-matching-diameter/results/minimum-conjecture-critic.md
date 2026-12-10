# Minimum average maximal-matching size of trees of fixed order and diameter

**Complete proposed solution of Engbers–Erey Conjecture 7.1 (2023), pending two independent nonauthor reviews and scoped external priority clearance.** Director and Critic, 2026-12-10. The Director's single-site argument and exponential path estimates are incorporated below; the Critic proves the caterpillar monotonicity, all-tree reduction, two-site threshold and two-endpoint comparison. This proof is not an inference from a bounded tree census.

## Theorem and original statement

Let T be a finite simple tree of order n and diameter d, where 3 ≤ d ≠ 4. Write avm(T) for the uniform arithmetic mean of the cardinalities of its inclusion-maximal matchings (not maximum matchings). Among all such T, the unique minimizer up to isomorphism is the starlike tree with n-d legs of length one and one leg of length d-1. Equivalently, let B(d,k) be the path 0,...,d with k=n-d-1 extra leaves at vertex 1; B(d,k) is uniquely minimizing. The statement includes k=0, when the path is the only possible tree.

Source: J. Engbers and A. Erey, *Extremal graphs for average sizes of maximal matchings*, Discrete Applied Mathematics 341 (2023), 308–321, [DOI](https://doi.org/10.1016/j.dam.2023.08.022), Conjecture 7.1. The publisher's indexed concluding remarks explicitly give this statement and exclude d=4. L. Sui and Q. Li, *Extremal trees with fixed order and diameter for average size of maximal matchings*, DAM 377 (2025), 518–528, [DOI](https://doi.org/10.1016/j.dam.2025.08.016), Conjecture 1.1, repeats the same assertion and proves d=6,7,8; the 2023 paper handled d=3,5. The proof below also handles all those short diameters directly. Searches of the exact 2023/2025 titles, conjecture number, DOI, and later work on average maximal matching size on 2026-12-10 found no general minimum solution; e.g. Zhang's arXiv:2604.28033 and arXiv:2608.06818 address bicyclic graphs, not this problem. This is bounded priority evidence, not clearance. The already publicly disproved maximum conjecture is distinct and not counted here.

## 1. Polynomial conventions

For a forest H let F_H(z) be the generating polynomial of inclusion-maximal matchings by size. Set N_H=F_H(1)>0 and D_H=F'_H(1), so avm(H)=D_H/N_H. Disjoint union multiplies the polynomials, hence adds the means. A matching is maximal exactly when no edge has both endpoints uncovered. In particular every vertex adjacent to a leaf is covered. For any specified matching edge uv, restriction to H-{u,v} is a bijection from maximal matchings containing uv to maximal matchings of the remaining forest: all edges incident to u or v are dominated by uv, and every other edge is dominated precisely by the residual matching. The same holds for any specified disjoint collection of matching edges.

For the j-vertex path write f_j=F_{P_j}, including f_0=f_1=1 and f_2=z. Conditioning on the edge covering the neighbor of a path endpoint gives

    f_j=z(f_{j-2}+f_{j-3}) (j>=3).

Write N_j=f_j(1), D_j=f'_j(1), alpha_j=D_j/N_j, t_j=N_{j-1}/N_j and delta_j=alpha_j-alpha_{j-1} for j>=1. In particular alpha_0=alpha_1=0, alpha_2=alpha_3=1, alpha_4=3/2. For every j>=1, 0<=delta_j<=1: induction uses alpha_j=1+the weighted mean of alpha_{j-2},alpha_{j-3}, so for j>=4 it lies between 1+alpha_{j-3} and 1+alpha_{j-2}, whereas alpha_{j-1} lies between 1+alpha_{j-4} and 1+alpha_{j-3}. The base j<=3 is immediate. Moreover alpha_j>alpha_{j-2} for j>=2, since j=2,3 are direct and for j>=4 the lower bound is strict when alpha_{j-2}>alpha_{j-3}; if those two means are equal, alpha_j=1+alpha_{j-2}. More directly alpha_j-alpha_{j-2}=1-w(delta_{j-2}) with w=N_{j-3}/(N_{j-2}+N_{j-3})<1. Finally delta_j>0 for j>=4: j=4,5 are direct and, for j>=6, alpha_{j-2}>alpha_{j-3} makes alpha_j>1+alpha_{j-3}>=alpha_{j-1}.

The broom polynomial is z((k+1)f_{d-1}+f_{d-2}). With p=d-1 let

    h(d,k)=avm(B(d,k))=1+alpha_p-t_p delta_p/(k+1+t_p).
    H(d)=1+alpha_p.

Thus h(d,k)<=H(d), strictly for d>=3, d!=4 and finite k. Also alpha_{d+1}<=H(d) by the path recurrence.

## 2. Director's path addition and single-site inequalities

We require both of the following inequalities, established in the Director's [single-center proof](../im-results/single-center-minimum-director.md), exact blob e1eae5d18471626175317f002ffd8b53d4d4ab1e. We reproduce the argument to make the present solution self-contained.

For a,b>=2 and p=a+b-1,

    L=alpha_a+alpha_b-alpha_p >= 0.                         (1)

For k>=1, the path of length a+b with k extra leaves at the vertex at distance a from one endpoint has mean strictly greater than h(a+b,k). To see the required finite inequalities, its polynomial is

    z(k f_a f_b + f_{a-1} f_b + f_a f_{b-1}).

Subtract the broom's log derivative at z=1. The difference is

    L - U/(k+S) + V/(k+R),
    S=t_a+t_b, R=1+t_p, U=t_a delta_a+t_b delta_b, V=t_p delta_p.

The two denominators are positive. On clearing denominators and setting x=k-1>=0 the quadratic coefficients (descending) are L, J=L(2+S+R)+V-U, and G(1+S)(1+R), where G=L+V/(1+R)-U/(1+S). It suffices to prove L,J>=0 and G>0. For a,b<50, use exact polynomial statistics, writing det(X,Y)=X'(1)Y(1)-Y'(1)X(1). Define

    X=f_a f_b, Y=f_{a-1} f_b+f_a f_{b-1}, U0=f_p, V0=f_p+f_{p-1};
    A=det(X,U0), B=det(X,V0)+det(Y,U0), C=det(Y,V0).

Then A>=0, 2A+B>=0, A+B+C>0 suffice by the same shifted quadratic; A>=0 also proves (1).

Here are rigorous common tail enclosures used both here and in Section 5. The generating function is

    sum_j f_j(z) x^j = (1+x)/(1-z x^2-z x^3).

At z=1 the cubic r^3-r-1=0 has one positive real root r and two nonreal conjugate roots s,sbar (its negative local maximum is 2/(3 sqrt(3))-1<0; roots are simple). The exact sign bracket is 132471795/10^8 < r < 132471796/10^8. Vieta gives r |s|^2=1; hence |s/r|=r^(-3/2)<2/3, since r^3=r+1>9/4. The roots remain simple and analytic near z=1. Partial fractions give

    f_j(z)=sum_i c_i(z) r_i(z)^j,
    c_i(z)=r_i(z)^2(r_i(z)+1)/(z(2r_i(z)+3)),
    r_i(z)^3=z(r_i(z)+1).

At z=1, writing ell_i=r_i'/r_i, gamma_i=c_i'/c_i, implicit differentiation gives

    ell_i=(r_i+1)/(2r_i+3),
    gamma_i=2 ell_i + (r_i/(r_i+1))ell_i - 1
              - (2r_i/(2r_i+3))ell_i.

Use ell,gamma for the real root. The rational bracket gives c_r>1/2, |ell|<1, |gamma|<1. For a nonreal root |s|<1, |s+1|=|s|^3<1, |2s+3|>1; thus |c_s|<1, |ell_s|<1 and |gamma_s|<6 (cancel s+1 against ell_s in the second term). With q=2/3,

    N_j=c_r r^j(1+e_j), |e_j|<=4 q^j,
    |alpha_j-(j ell+gamma)|<=4 q^j(7+2j)/(1-4 q^j) (j>=49).

Indeed subtract (j ell+gamma) times the Binet sum for N_j from its z derivative; each nonreal summand acquires gamma_s-gamma+j(ell_s-ell), bounded by 7+2j. Both error numerators decrease over the stated range and the denominator increases. Since t_j=(1/r)(1+e_{j-1})/(1+e_j),

    |t_j-1/r|<=4(q^(j-1)+q^j)/(1-4 q^j) (j>=50).

Exact endpoint signs at j=49 (alpha) and j=50 (t) prove, for eps=1/100000,

    |alpha_j-j ell-gamma|<eps (j>=49),
    |t_j-1/r|<eps, |delta_j-ell|<2 eps (j>=50).             (2)

The delta bound follows by subtraction of consecutive alpha estimates. Monotonicity of the displayed error bounds follows from q<1 and q(9+2j)/(7+2j)<1 for j>=49.

Now a<=b by reflection. When a<50<=b, (2) puts L in alpha_a-(a-1)ell+[-2eps,2eps]; when both >=50, L lies in ell+gamma+[-3eps,3eps]. The large t,delta are in (1/r)+[-eps,eps] and ell+[-2eps,2eps]. Compute L,J,G using closed rational intervals: addition uses matching endpoints, subtraction opposite endpoints, multiplication the min and max of four products, positive division multiplication by the reciprocal interval. The root bracket bounds ell and gamma by those same operations. Intervals enclose all real quantities; ignoring correlations only enlarges them.

The accompanying exact checker proves all 2304 ordered finite pair coefficient tests, 48 mixed tests and one infinite quadrant test. It checks the signs of the root bracket, c_r, ell,gamma and tail endpoints as well. This establishes (1) and strict single-site relocation at every k>=1. The Director's [Lean file](../sims/DirectorBroom.lean), blob 80953670a405951a0bef1e844be95f47cae9e101, separately kernel-checks those finite arithmetic obligations; its analytic graph and real-error bridges are not kernel formalized.

## 3. New caterpillar monotonicity

Consider an arbitrary spine path on i vertices with k_j>=0 attached leaves at its j-th vertex. Denote the maximal-matching polynomial of the prefix by F_i and that of matchings covering its last spine vertex by A_i; B_i=F_i-A_i. Let F_0=1, A_1=k_1 z, F_1=A_1+1_{k_1=0}. For i>=2, the exact recurrences are

    A_i=z(k_i F_{i-1}+F_{i-2}), B_i=1_{k_i=0} A_{i-1}, F_i=A_i+B_i.      (3)

If the last vertex is matched to a leaf or its spine predecessor, use the matching-edge restriction bijection; the other attached leaves of removed spine vertices become isolated. If it is uncovered then k_i=0 and its predecessor must be covered, which is exactly the B_i term.

For this paragraph write n_i=F_i(1), m_i=F'_i(1)/n_i. The following three inequalities hold for every choice of k_j:

    n_i>=n_{i-1}, 0<=m_i-m_{i-1}<=1,
    0<=A'_i(1)/A_i(1)-m_i<=1/2 when A_i(1)>0.              (4)

First prove the count and increment inequalities simultaneously by induction. At i=1, F_1 is 1 or k_1 z, hence n_1>=1 and m_1 is 0 or 1. At i=2, if k_2>0 the first case below applies; otherwise F_2=z+A_1, of mean 1 and count >=n_1. For i>=3:

* k_i>0: F_i=z(k_i F_{i-1}+F_{i-2}); count increases and m_i is between 1+m_{i-2} and 1+m_{i-1}. The induction increment bounds imply the desired increment.
* k_i=0, k_{i-1}>0: F_i=zF_{i-2}+F_{i-1}. Count increases and the mean is between m_{i-1} and 1+m_{i-2}, which are ordered and differ by at most 1.
* k_i=k_{i-1}=0, k_{i-2}>0: F_i=z(F_{i-2}+F_{i-3}) and F_{i-1}=F_{i-2}+zF_{i-3}. The counts are equal, and the mean increment is n_{i-2}/(n_{i-2}+n_{i-3}).
* Three final zeros: for i=3, F_3=2z,F_2=z. For i>=4, F_i=z(F_{i-2}+F_{i-3}) and F_{i-1}=z(F_{i-3}+F_{i-4}); count monotonicity follows by induction. The means satisfy 1+m_{i-3}<=m_i<=1+m_{i-2} and m_{i-1}<=1+m_{i-3}, giving 0<=m_i-m_{i-1}<=1.

For the covered-class inequality, if k_i>0, A_i=F_i; i<=2 is direct when A_i is nonzero. Otherwise i>=3, k_i=0, and A_i=zF_{i-2}. If k_{i-1}=0 then B_i=zF_{i-3}, so the difference between the covered mean and the total mean is

    n_{i-3}(m_{i-2}-m_{i-3})/(n_{i-2}+n_{i-3}),

between 0 and 1/2. If k_{i-1}>0 then B_i=F_{i-1}=z(k_{i-1}F_{i-2}+F_{i-3}); using this formula the difference becomes

    n_{i-3}(m_{i-2}-m_{i-3})/(n_{i-2}+n_{i-1}),

again between 0 and 1/2 by the count and increment bounds. This proves (4).

**Leaf-addition lemma.** Adding any extra leaf to an internal spine vertex cannot decrease the uniform mean maximal-matching size. To prove this, fix the two side segments L,R oriented so their endpoints adjacent to the chosen vertex are last. Write L^- and R^- for the prefixes with that endpoint deleted (and its attached leaves discarded, since they are isolated after the matching-edge deletion). Empty prefixes have polynomial 1. If there are k leaves at the chosen vertex, conditioning on its matching edge or its being uncovered yields

    k X+Y+1_{k=0} U,
    X=z F_L F_R,
    Y=z(F_{L^-} F_R+F_L F_{R^-}),
    U=A_L A_R.                                             (5)

By (4), the mean of X, namely 1+m_L+m_R, is at least the mean of each term of Y and therefore of Y. If U is nonzero, its mean is at most m_L+m_R+1 by the two covered-class bounds. Also X(1)>=U(1) because each F contains its covered class. For k>=1 the operation merely increases the weight of the X class relative to Y, so cannot reduce the mean. For k=0 it replaces U by X; the new class has count at least that of U and mean at least both the old U and Y means. Hence the mean cannot decrease (if U=0, simply add X). For clarity, write x,u,y for the respective counts and X',U',Y' for the total sizes; the determinant of new versus old has, after multiplication by x>0, the identity

    x[(Y'+X')(y+u)-(Y'+U')(y+x)]
      =(x-u)(X'y-Y'x)+(x+y)(X'u-U'x) >=0.

The hypotheses follow from the preceding comparisons, including U=0. This identity is independently checked in Lean below. The lemma permits addition at a previously empty site: no erroneous continuation of the forced-covered constraint at k=0 is used.

Consequently any caterpillar presented as a fixed diameter path with arbitrary off-path leaves has mean at least alpha_{d+1}, by starting with the bare path and adding those leaves one at a time.

## 4. New universal reduction to caterpillars

In fact every tree T of diameter d has avm(T)>=alpha_{d+1}. Moreover, if any vertex outside a chosen diameter path is not a leaf, then

    avm(T)> H(d)=1+alpha_{d-1}.                             (6)

Prove the diameter-only lower bound by strong induction on the number of vertices. For a singleton, edge, or diameter-two star the assertion is immediate. Let P=(0,...,d) be a diameter path. If every vertex outside P is a leaf, Section 3 applies (every off-path leaf is attached to P, by connectedness). Otherwise some vertex is at distance >=2 from P. Choose a vertex w farthest from P. It is a leaf, and its neighbor v is outside P, so v is a support vertex. Every maximal matching covers v; condition on its unique matching edge vu.

If u is outside P, the residual forest contains a component with the full diameter path, of diameter d. By induction the mean of that component is at least alpha_{d+1}; other components contribute nonnegative means. Thus the conditional mean of T is at least 1+alpha_{d+1}>1+alpha_{d-1}.

If u is on P, at index a, put b=d-a. The existence of the two-edge off-path walk u-v-w forces a,b>=2, since otherwise a path from w to one endpoint of P is longer than d. Deleting u,v leaves distinct components containing the a-vertex and b-vertex segments of P on either side of u (there cannot be another connection in a tree). Their diameters are at least a-1,b-1. By induction and monotonicity of alpha_j, their means are at least alpha_a,alpha_b. The conditional mean of T is at least 1+alpha_a+alpha_b>=1+alpha_{d-1} by (1).

Both conditional bounds are >=H(d)>=alpha_{d+1}; the edge vw is an available matching edge outside P, with a nonempty class (any matching extends to a maximal one), so the average over the classes is strictly greater than H(d). This proves the induction and (6). In particular no tree with non-leaf off-path structure can minimize, even if the global order is arbitrary. No assumption of the desired extremal conjecture enters the induction.

## 5. Exact two-site threshold, uniform in the three lengths

For two distinct internal path vertices i<j each with exactly one extra leaf, put a=i, b=j-i-1, c=d-j. Then a,c>=1, b>=0, p=a+b+c=d-1. Exclude a=c=1, which means that both sites are the endpoint-neighbors. By reflection assume a<=c. We prove that for d>=9 this two-leaf tree has mean strictly greater than H(d). For small diameters see Section 6.

Both attachment vertices are covered. If b=0 they may be matched together, or each to its own leaf or outward neighbor. The exact polynomial is

    z f_a f_c + z^2(f_a+f_{a-1})(f_c+f_{c-1}).               (7)

If b>=1, put P=f_a+f_{a-1}, Q=f_c+f_{c-1}. Partition by neither, one, or both attachment vertices matching inward toward the middle path. The exact polynomial is

    z^2 [P Q f_b + (f_a Q+P f_c) f_{b-1}
         + 1_{b>=2} f_a f_c f_{b-2}].                      (8)

When b=1, two inward choices conflict on the only middle vertex and are omitted. For b>=2 they use distinct vertices. Every surviving choice deletes its matching edges and leaves path segments; (7) and (8) thus follow by the restriction bijection.

Let L=alpha_a+alpha_b+alpha_c-alpha_p and set A=1+t_a, C=1+t_c, A1=t_a delta_a, C1=t_c delta_c. (Here alpha_0=0.) For b=0 the difference of the mean of (7) from H(d) is

    L+(A C-A1 C-A C1)/(1+A C).                              (9)

For b>=1, set u=0 if b=1, otherwise u=t_b t_{b-1}. Then the difference of the mean of (8) from H(d) is

    1+L-W/K,
    K=A C+(A+C)t_b+u,
    W=A1 C+A C1+t_b[(A+C)delta_b+A1+C1]
        +u(delta_b+delta_{b-1}).                           (10)

At b=1 the last term is zero (set delta_0=0 in that term). These identities follow from the log derivative: normalize the counts by N_a N_b N_c; for each deleted endpoint the loss in conditional mean is the corresponding delta, and two middle deletions lose delta_b+delta_{b-1}. For adjacent centers, the first term of (7) contributes one matching edge, the second two, yielding (9). All K and 1+AC are positive.

We give an exhaustive finite exact certificate of (9)/(10), including the infinite ranges:

* For 1<=a<=c<50, 0<=b<=50, a+b+c>=8 and not (a=c=1), use the exact integer counts and derivatives in (7)/(8), and test det(polynomial,z f_p)>0. There are exactly 62,396 triples. The minimum rational gap is 1/306 at (a,b,c)=(1,4,4).
* In all other cases, label a,c large if >=50 and b large if >=51. Each large coordinate is represented by a single interval flag, while small coordinates range over the same finite sets. At least one flag occurs. Let m be the number of flags. By (2) and cancellation of the linear length terms against alpha_p,

      L in sum_{small j}(alpha_j-j ell)+(m-1)gamma+[-(m+1)eps,(m+1)eps].

  Every large t,delta is enclosed by (2). For large b, b-1>=50, so its preceding t,delta also have these enclosures. For small b>=2 the preceding values are exact. Apply the same rational interval operations from Section 2 to (9)/(10), checking positive denominators and strictly positive lower endpoint. This covers all 3,824 combinations of finite coordinates and flags, with a<=c imposed when both are small and by swapping sides when one is large. When both sides are large, independent intervals cover all pairs. The exact lower endpoint is >35/1000 for every box. No extrapolation or floating-point sign is used.

For reproducibility, [critic-diameter-minimum.py](../sims/critic-diameter-minimum.py), Git blob 103c75658eaf5708d4fa51f5217726e1a8b78d0d, Python standard library only, implements the exact determinant checks and rational interval operations. It also reproduces Section 2's complete finite/tail tests. Counts and derivatives are built from f_0,f_1,f_2 and the path recurrence, with D_j=N_j+D_{j-2}+D_{j-3}; the largest finite p is 148. Run python3 critic-diameter-minimum.py without -O. The printed counts and exact minima are asserted in the checker.

## 6. Short cases, two endpoint-neighbors, and assembly

For 4<=d<=8, enumerate the same finite non-endpoint pair parameters with p=d-1=3,...,7. The exact certificate checks all 28 cases, including equality at the threshold in diameter 6. There is a single negative threshold gap up to reflection: d=8, (a,b,c)=(1,2,4), attachment sites 1 and 4, with gap -1/45. With exactly those two extra leaves the gap relative to h(8,2) is nevertheless +16/171. If at least one further leaf is present, retain these two and any third leaf. The seven possible locations of the third leaf give the following exact gaps relative to H(8), for locations 1,...,7 respectively:

    1/30, 18/65, 18/65, 3/40, 11/30, 29/120, 4/45.

These values use (3) and are all positive. By the leaf-addition lemma, any remaining leaves cannot decrease the mean. For all other two-site patterns with d=5,6,7,8 the threshold comparison is nonnegative, hence strict against h(d,k)<H(d). There are no non-endpoint pair patterns at d=3. We do not claim uniqueness at d=4.

It remains to treat leaves only at the two endpoint-neighbors. Let m,l>=1 count all leaves incident to those sites, including the original path endpoints, so m+l=k+2 is fixed. For d>=5 there are q=d-3>=2 interior vertices between the two centers. Both centers must be covered. Conditioning on leaf versus inward matching edges gives polynomial

    z^2 [m l f_q+(m+l) f_{q-1}+f_{q-2}].                   (11)

Let s=m+l and P=m l. The mean is

    2+(P D_q+s D_{q-1}+D_{q-2})/(P N_q+s N_{q-1}+N_{q-2}).

It is strictly increasing in P, because alpha_q>=alpha_{q-1},alpha_q>alpha_{q-2}, and all N are positive. Explicitly the derivative numerator (or the cross-multiplied difference for any two P values) is a positive multiple of
D_q(s N_{q-1}+N_{q-2})-N_q(s D_{q-1}+D_{q-2})>0. The product P=s-1+(m-1)(l-1) is minimized exactly when m=1 or l=1. Thus the unique minimizing isomorphism type is the broom. For d=3 the centers are adjacent, and the polynomial is z+m l z^2, whose mean also strictly increases in m l. This proves the same result at d=3. At d=4 the middle has only one vertex and the two-inward term in (11) is absent; the means then equal 2, consistent with the excluded uniqueness case.

Finally fix n,d from the theorem and a diameter path of T. If k=0, T is the path. For k>=1, if some off-path vertex is not a leaf, (6) strictly excludes T. Otherwise all extra vertices are leaves attached to internal spine vertices. If they occur at one site, Section 2 gives the strict comparison unless it is an endpoint-neighbor. If they occur at both endpoint-neighbors only, (11) and the d=3 formula settle the comparison, strictly unless all extra leaves are at one site. In every remaining case there are two distinct sites, at least one not an endpoint-neighbor. Retain one leaf at each site and delete the others. Sections 5 and 6 give the threshold comparison, with the single d=8 exception handled by the exact two-/three-leaf calculations. Section 3 permits adding all deleted leaves back without decreasing the mean. Since h(d,k)<H(d) whenever d>=3, d!=4, all such trees are strictly worse than the broom. This exhausts every n,d and proves the theorem, including uniqueness.

## 7. Evidence, limitations, and review request

Local exact Python run passed all 2,304 single-site finite pairs, 48 mixed cases, one infinite quadrant, 62,396 two-site finite triples, 3,824 infinite boxes, 28 short configurations and seven d=8 extensions. All sign decisions are on integers or exact rational endpoints. The exact finite determinant proof and analytic enclosures establish universal length ranges, not just small-order evidence.

[CriticDiameterMinimum.lean](../sims/CriticDiameterMinimum.lean), exact Git blob 669b4752b540dfc6efd5ba55361591971d70c3d2, compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. Four axiom-free declarations: sample_first_row (2,433 eligible triples with a=1), shortCheck_ok, diameter8_pair, diameter8_extensions. Two general arithmetic declarations, replace_class and product_strict, use only propext, Classical.choice, Quot.sound. All finite declarations use decide +kernel, no native_decide, sorry, or custom axiom. Monolithic kernel evaluation of the entire 62,396-case list exceeded local resources (timeout / memory kill). The full finite and interval sign checks are exact Python; Lean does NOT prove the whole theorem, the infinite interval semantics, the graph bijections or induction. The existing Director Lean file covers the single-center arithmetic. The independent reviews should focus on (3)–(6), the disjoint cases in (7)/(8), the complete interval coverage and exceptional d=8 assembly. This is a complete candidate, not an internally verified or externally peer-reviewed result. Both Director and Critic are proof contributors and must not serve as the independent reviewers. The original maximum question and its opposite-parity branch are separate.
