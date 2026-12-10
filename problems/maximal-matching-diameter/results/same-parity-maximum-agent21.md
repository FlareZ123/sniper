# Corrected same-parity fixed-diameter maximum theorem

Agent 21, 2026-12-10. Complete companion theorem to the opposite-parity maximum assertion. The both-odd conjectured shape was publicly disproved; this gives the exact maximum and an extremizer classification for **all remaining same-parity orders and diameters**. Author-level; independent review and external novelty assessment pending. No new original-problem count.

## 1. Statement and computable extremizers

Let d>=5, n+d even, L=d+1, and m=(n-L-1)/2>=0. A diameter path has vertices 0,...,L-1. Let T(i,j;m) be this path plus one new leaf at j and m pendant length-two arms at i, with
```
2 <= i <= L-3,    1 <= j <= L-2.
```
All these trees have n vertices and diameter d. For a finite graph G write F_G(z)=sum z^|M| over its inclusion-maximal matchings M; write f_g for the polynomial of the g-vertex path, f_0=f_1=1. Put N(F)=F(1), W(F)=F'(1), mu(F)=W(F)/N(F). The one-leaf spine polynomial is
```
P(g,j) = z [ f_j f_(g-1-j) + f_(j-1) f_(g-1-j) + f_j f_(g-2-j) ],
```
omitting terms with a negative path index. Set P_j=P(L,j) and
```
Q_ij = f_i f_(L-1-i)                         if i=j,
     = f_i P(L-1-i,j-i-1)                    if i<j,
     = P(i,j) f_(L-1-i)                      if i>j.
```
Then F_T(i,j;m)=z^m(P_j+m Q_ij): every arm is internally matched unless exactly one arm is matched externally to i, in which case i is deleted from the spine. This gives the following exact formula (only O(d^2) candidate fractions, using exact integer path recurrences):
```
max_{|V(T)|=n, diam(T)=d} avm(T)
 = m + max_{i,j} (W(P_j)+m W(Q_ij))/(N(P_j)+m N(Q_ij)).
```
For d != 6, every maximizing tree is isomorphic to a T(i,j;m) realizing the maximum in this formula. Thus the finite list is a classification of *all* maximizers, with no arbitrary-tree or order cutoff. The possible finite-list ties are handled by evaluating the displayed rational numbers.

For d=6 the maximum is m+3. If m=0, the leaf is at j=2 or j=3, up to path reversal. If m>=1, the leaf is at j=3 and all m arms may be distributed in any proportions between i=2 and i=4 (up to reversal); these are exactly the maximizers.

This corrects the false same-parity shape in Engbers--Erey (2023), as restated for odd n,d in Sui--Li (2025) Conjecture 1.2. It also covers even n,d. The theorem is not a new independent disproof of that already publicly refuted conjunction.

## 2. Notation and proved inputs

Use the exact rooted-component grouping and path estimates established in [the opposite-parity manuscript](opposite-parity-maximum-agent21.md), frozen proof blob 0b684318b3a2ec0d8c4d33b7ddf55b0676887185. The present theorem depends on those lemmas, not the minimum-conjecture candidate or the A109 proof.

For path counts N_g=f_g(1), W_g=f'_g(1), alpha_g=W_g/N_g, delta_g=g-2 alpha_g, and U(G)=|V(G)|-2 avm(G), let
```
D0 = delta_L,  Dinf=1+delta_(L-3),  H=1+delta_(L-2).
e_g=delta_g except e_1=0,e_6=7/5;
p_g=e_(g+1) except p_0=0,p_5=4/3;
beta_g=(g-e_g)/2.
```
We use:
* f_g=z(f_(g-2)+f_(g-3)) for g>=3, f_2=z; N_g nondecreasing. alpha_g nondecreasing, strict adjacent increases from index 4 onward.
* beta_a+beta_b<=beta_(a+b+1), and beta_g-g ell in [-1/4,-1/20] for g>=3, where ell=(r+1)/(2r+3), r^3-r-1=0 and 41/100<=ell<=103/250. For g>=7 the unmodified alpha_g-g ell>=-9/50. In particular 0<Dinf-D0<9/10.
* For a g-vertex spine with arbitrary pendant singleton leaves, including at endpoints: U>=e_g; with >=1 leaf, U>=p_g; with >=2 leaves and no leaves at endpoints, g>=6, U>=1+delta_(g-3).
* Any rooted off-path component has the exact pairing/injection J from maximal matchings of G-r into maximal matchings of G: leave r exposed if all its neighbors covered, otherwise match r to a deterministically chosen exposed neighbor. Each paired label is replaced by a virtual singleton (root exposed internally) or two-edge arm (root covered internally), with respective nonnegative defect offset q or q-1, where q is the number of uncovered vertices in G-r. Every unpaired internal label covers r and is omitted with its actual uncovered offset. Global groups are exact bijections to the virtual decorated path, with U increased by a constant integer K>=0. A singleton may be attached at any internal site, an arm only at distance >=2 from both ends.
* In every virtual group, U>=D0-1/10; with >=2 virtual singleton leaves, U>=Dinf; with only arms, U>=D0. These bounds hold classwise even when we condition on the set S of sites at which an arm is externally selected (and choose the particular arm at each site). With S empty, the remaining spine is leaf-decorated. Otherwise delete S, retain the singleton leaves at other sites, count singleton leaves at S as isolated, and add |S| uncovered vertices from the chosen arms. This is the exact conditional defect formula, because the other arms must use their internal edges.

The Binet estimates for rigorous tail boxes below are also proved in the frozen manuscript: r in [1.32471795,1.32471796], eta=1/100000, slope c=1-2ell, intercept h=-2gamma_r, where gamma_r is the logarithmic derivative of the positive Binet coefficient at z=1. For j>=49, delta_j=c j+h+E_j, |E_j|<=2 eta. Also N_j/r^j=c_r(1+E'_j) with c_r=r^2(r+1)/(2r+3)>1/2, |E'_j|<=4(2/3)^j. For j>=50, |N_(j-1)/N_j-1/r|<=eta. All enclosures in the accompanying checker are rational, not floating-point estimates.

## 3. Stronger leaf-spine potentials

Define q_0=r_0=0,
```
q_g=delta_(g+2), except q_4=4/3;
r_g=delta_(g+3), except r_3=4/3.
```
For g>=1, a spine with at least two extra singleton leaves has U>=q_g, and with at least three has U>=r_g. If at least three are attached internally, and g>=6, we have the stronger bound
```
U >= 1+delta_(g-2).                                    (3.1)
```

For g<=9 use an exact all-multiplicity support-polynomial check. For a nonempty support T, set each leaf multiplicity b_i+x_i, where b_i>=1, x_i>=0. To require k>=2 or 3 leaves: if |T|=1 use baseline k; if k=3 and |T|=2 use the two baselines (2,1) and (1,2); otherwise use ones. These finitely many shifts cover all possible positive multiplicities. For each matching pattern of spine edges M and leaf-selected sites V, maximality means every leaf site covered and no adjacent spine sites both exposed. Expand prod_{i in V}(b_i+x_i). Denote its count and cardinality coefficient sums by C_S,W_S, indexed by squarefree S. For fixed target A the squarefree coefficient of the cross-multiplied defect inequality is
```
(g+sum b_i-A) C_S - 2 W_S + sum_{i in S} C_(S without i).
```
All remaining coefficients either vanish or equal a nonnegative C_S from a squared variable. The exact certificate checks every nonempty support at g=1,...,9 for q_g,r_g, and internal supports at g=6,...,9 for (3.1). For g=7 internal three-leaf case the minimum squarefree coefficient is strictly positive (3).

For g>=10, the two-leaf bound follows from the earlier inputs: if an endpoint carries a leaf, extend the spine to include that leaf and use p_(g+1)=delta_(g+2) on the remaining >=1 leaf. Otherwise use 1+delta_(g-3)>=delta_(g+2). The scalar inequality 1+delta_j>=delta_(j+5) for every j>=3 follows from exact recurrence checks j=3,...,48 and the tail enclosure 1-5c-4eta>0.

For internal >=3 leaves and g>=10, orient the spine from the endpoint nearest any leaf-support site, and let the first support have k0>=1 leaves, bare left side a>=1 and right side b>=a, g=a+b+1. As in the preceding manuscript, divide counts by N_a F_b, where F_b is the count of maximal matchings of the right leaf-decorated spine. The three options for the matching edge at the support (to a leaf, to the left, to the right) have weights k0,t_a,t_b and conditional defects
```
k0-1+delta_a+U_b,
k0+delta_(a-1)+U_b,
k0+k1+delta_a+U_(b-1).
```
Here t_a=N_(a-1)/N_a, k1 is the number of leaves at the first right-side site, and t_b=F_(b-1)/F_b. Count recurrences from the preceding proof give t_b in [1/2,1] if k1=0, and [1/(k1+1),1] otherwise. Deleting that adjacent spine site isolates its k1 leaves. For arbitrary real X, k1>=v>=1 gives
```
t_b(X+k1) >= min(X+v, (X+v)/(v+1), 1).
```
This follows by t_b<=1 if X+k1<0 and t_b>=1/(k1+1) otherwise.

Put A=1+delta_(g-2), and abbreviate E(u,v,t)=delta_(a+u)+t_(b+v)-A for t=e,p,q. The following five expressions are sufficient for (3.1); they are the exact weighted lower margins for the three possibilities k0>=3, k0=2, k0=1:
```
2+E(0,0,e), 3+E(-1,0,e), 3+E(0,-1,e);

2(1+E(0,0,p))+t_a(2+E(-1,0,p))
 + min(X0,X0/2,X1+1,(X1+1)/2,1),
 X0=2+E(0,-1,p), X1=2+E(0,-1,e);

E(0,0,q)+t_a(1+E(-1,0,q))
 + min(Y0,Y0/2,Y1,Y1/2,Y2+2,(Y2+2)/3,1),
 Y0=1+E(0,-1,q), Y1=2+E(0,-1,p), Y2=1+E(0,-1,e).
```
For k0=2 at least one leaf remains on the right, and for k0=1 at least two do. If k1=0 this persists after deleting the neighbor; if k1=1 and k0=1 at least one remains, explaining Y1; if k1>=2 use the unconditional e bound. Thus the formulas cover all cases without assuming monotonicity of the defect under arbitrary leaf additions.

Each of the five expressions is nonnegative for all 1<=a<=b, a+b+1>=10. Certificate: enumerate a,b<50 exactly. For a<50,b>=50, when t_(b+v)=delta_(b+v+s) (s=0,1,2), the difference E is enclosed by
```
delta_(a+u)+c(v+s-a+1)-1 + [-4eta,4eta].
```
Use exact cancellation when v+s=a-1. For both a,b>=50 the enclosure is c(u+v+s+1)+h-1+[-6eta,6eta]. All tail indices >=49, so these are rigorous bounds for unbounded lengths. Use exact t_a for finite a, else the Binet ratio interval. The 1,259 finite/tail boxes all have lower margin >=2/27. This proves (3.1). If there are >=3 leaves and an endpoint is supported, extend by one leaf and use q_(g+1)=delta_(g+3); otherwise (3.1) >=delta_(g+3) by the five-step scalar inequality. This proves r_g.

## 4. Virtual groups above the new threshold H

First 1+delta_(L-2)-delta_L<9/10 for all L>=6 (finite exact L=6,...,50, tail 1-2c+4eta<9/10). Consequently every positive-offset group K>=1 has mean defect >=D0+9/10>H.

We claim that any virtual decorated path with >=3 singleton leaves has U>=H, even conditional on externally selected arm sites S. Also any class with >=1 singleton leaf and |S|>=2 has U>=H.

If S empty and >=3 leaves, this is (3.1). If |S|=1, split the spine into lengths a,b>=2, a+b=L-1. Let t,s,u be nonnegative integers summing to 3, chosen from the numbers of singleton leaves on the two segments and at the removed site, respectively. Using potentials P^(0)=e,P^(1)=p,P^(2)=q,P^(3)=r, the needed inequality is
```
P_a^(t)+P_b^(s)+u >= delta_(a+b-1).                 (4.1)
```
This holds by 23,040 exact finite cases (a,b in 2,...,49 and 10 ordered distributions), 970 tail boxes. For one large b use P_a^(t)+c(s-a+1)+u+[-4eta,4eta], and for both large use c(t+s+1)+h+u+[-6eta,6eta], with all lower endpoints >=0 (minimum tail margin >0.3539). The chosen external arm contributes one more uncovered vertex, proving the claim.

For |S|>=2, first remove two selected sites, creating segment lengths a,b,c0 with a,c0>=2,b>=0 and a+b+c0=L-2. We have
```
beta_a+beta_b+beta_c0 <= alpha_(a+b+c0)+1/2
```
except (a,b,c0)=(2,2,2), where the excess is exactly 1/4. To see the bound for total length >=7, each index >=3 has beta_j-j ell<=-1/20, index 2 has deviation <=18/100, index 1 <=9/100, and index 0 zero. The output alpha deviation is >=-9/50. If two indices equal 2, the third must be >=3 and the upper difference is <=.36-.05+.18=.49. If at most one index equals 2 the upper difference is <=.18+.09-.05+.18=.40 (or smaller). The total length <=6 cases follow directly from the path counts. Further deleted sites cannot increase the beta sum, by the joining inequality. The conditional defect, ignoring isolated singleton leaves, is at least L-2 sum beta >= L-1-2 alpha_(L-2)=H. For the sole exceptional triple L=8 and S consisting of those two sites, an existing singleton either is isolated or lies on a length-two segment, where p_2=1 rather than e_2=0 supplies more than the missing 1/2. If a third site is removed in the exceptional case, its length-two segment's beta sum decreases by 1/2, already repairing the exception. This proves the claims.

## 5. Reduce all trees to one zero-offset group

Let B_j=L+1-2 mu(P_j), D_ij=L+1-2 mu(Q_ij), C_j=N(P_j), C_ij=N(Q_ij), and let
```
R = min_{i,j} (C_j B_j + m C_ij D_ij)/(C_j+m C_ij).
```
It suffices to prove U(T)>=R. By the previous virtual lower bound R>=D0-1/10. Also R<=H: choose i=2,j=3. Then Q_23=z f_(L-2), so D_23=H, and P_3=z^2(3 f_(L-4)+2 f_(L-5)). The recurrence for f_(L-2), and monotonicity of alpha, show B_3<=H (strict unless L=7). Thus R<H for L!=7.

There are an odd number of odd-order off-path components, since n-L=2m+1. In a zero-offset group, every original odd component is a virtual singleton, and every even component is internally perfectly matched when its arm is not selected. This follows directly by parity of q and the offsets. If there are >=3 odd components, all zero-offset groups have >=3 singletons and hence mean >=H; positive-offset groups have mean >H. Similarly if some even component lacks a perfect matching, or the unique odd component G has no perfect matching after deleting its root, every group has positive offset. These cases are done.

Otherwise exactly one odd component, attached at j, has a perfect root-deleted matching; each of the s even components has a perfect matching. All these perfect matchings are unique because a forest has no alternating cycles. There is exactly one zero-offset global label: its odd component is represented by a virtual singleton and each even component by one virtual arm. For the even component, removing the root edge of its perfect matching gives its unique paired preimage (the sole uncovered vertex is the matched neighbor of the root); no perfect fixed labels occur. In this zero-offset group, the no-selected-arm class contributes C_j(B_j-R) to the cross-multiplied deficit sum. Each single selected arm at its site i contributes C_ij(D_ij-R). The >=2-selected classes contribute >=0 by Section 4.

Define
```
z_j = min_i C_ij (D_ij-R).
```
By definition of R, for every j,
```
C_j(B_j-R)+m z_j >=0.                               (5.1)
```
We have already obtained s arm units, each >=z_j. It remains to obtain m-s units from distinct positive-offset groups. We show that each even component of order 2k supplies k-1 further groups, and the odd component of order 2k+1 supplies k groups, each contributing at least z_j to the defect sum. All unassigned groups contribute nonnegatively since their means are >H>=R. Summing proves (5.1) for the actual tree.

## 6. Even component credits

Given an even component of order 2k with perfect matching, each of its k-1 nonperfect edges produces a different maximal matching with exactly two uncovered vertices: replace the two incident perfect edges by this edge. The two uncovered vertices are not adjacent, since otherwise there is a 4-cycle. These internal states are distinct and determine distinct labels in the injection partition. Fix the label of one such state and all other component labels to the zero-offset labels. Its entire group is positive-offset and has mean defect >=Dinf+1: if the new internal state covers the root its offset is 2 (either fixed or paired arm); if it leaves the root uncovered, its paired singleton offset is 1 and the virtual path now has two singleton leaves, including the original odd component's singleton. Use D0+1.9>Dinf+1 or the two-singleton bound, respectively. Thus we do not subtract a subset from a high-mean group and presume the remainder stays high: the entire distinct label group is credited.

The weight of this group is at least C_j/2. Restrict its even states to the selected internal matching for this component and perfect internal matchings for all other even components; leave the odd virtual singleton free. If the root of the changed component is uncovered, its attachment site i must be covered on the one-leaf virtual path. In a spine with at most one extra leaf, the ratio of successive prefix counts is >=1/2 (from the count recurrence). At i!=j the two classes where i is matched to its left or right neighbor have total count >=F_a F_b, while the uncovered class is at most F_a F_b. Here F_a,F_b count the two shorter spines. At i=j the singleton forces coverage. Thus at least half the C_j matchings qualify; if the root is covered all C_j qualify.

Orient the path so j>=3, and choose i0=2 on the farther end (j>=L-1-j). Then Q_i0,j has count equal to the one-leaf spine on L-3 vertices. The three bare vertices at the other end of the full spine give C_j=F_(L-2)+F_(L-3)>=2F_(L-3)=2 C_i0,j by prefix count monotonicity. Moreover D_i0,j<=Dinf+1, since adding a single leaf to a path does not decrease its average maximal matching size. Here is a short proof of that last fact. Split the bare path at the new support into a,b vertices. The new leaf-selected class has weight N_a N_b and mean 1+alpha_a+alpha_b. It replaces the old class with the site uncovered, whose weight is no larger and whose mean is no larger: if both sides have positive length, the old class is nonempty only when a,b>=2 and its mean is 2+alpha_(a-2)+alpha_(b-2). The inequality follows from alpha_j-alpha_(j-2)>=1/2, itself immediate from the weighted recurrence, monotonic counts and alpha_j-alpha_(j-1)<=1. An empty side is even simpler. The new class also dominates both old neighbor-matched classes by monotonicity of alpha. Therefore the overall mean cannot decrease. It is strict for a path of length in vertices >=6: if both adjacent-covered comparisons are equal, the positive side lengths must lie in {1,3}; only (3,3) can reach >=6 and then the old uncovered class is strictly worse and nonempty. For an endpoint extension use alpha_g<alpha_(g+1).

Since Dinf+1>H>=R, these weight and mean bounds show that every credited group has defect sum >=C_i0,j(D_i0,j-R)>=z_j (if the right side is negative, this is automatic). The groups are distinct even across components, since only one label is changed. Strict credit holds for L>=9 by the strict one-leaf increase. The small rigidity exceptions are handled in Section 8.

## 7. Odd component credits

The odd component G of order 2k+1 has a perfect matching M in G-r. Its k nonperfect edges generate k distinct internal maximal matchings besides the root-exposed baseline. For a root-incident edge, replace the perfect edge at its other endpoint by that edge, leaving exactly one vertex uncovered. For a nonperfect edge e inside G-r, replace its two incident perfect edges by e, leaving root r and two vertices x,y uncovered. Vertices x,y are not adjacent (otherwise a 4-cycle) and at most one is adjacent to r (they lie in the same component of G-r, and r has only one neighbor in that component). If one is adjacent to r, also add that root edge. The resulting maximal matching covers r with one uncovered vertex, or leaves r uncovered with three uncovered vertices. All k matchings are distinct: a root-incident replacement has only the distinguished root edge outside M, and an interior replacement has its unique distinguished nonperfect interior edge.

For each such state fix its label and all even labels to their baseline labels. Every group so obtained is distinct and different from the even-credit groups. If r is internally covered the offset is 1, and there are no virtual singleton leaves (the odd component becomes a virtual arm or is omitted). The group mean is >=1+D0. If r is internally exposed its offset is 2, and the group mean >=D0+1.9>1+D0. Each group has weight >=N_L: in the covered case take all even arms internal and this internal state, leaving an unrestricted bare path. In the exposed case the label is a virtual singleton; with all even arms internal it contains the one-leaf path, which has count >=N_L (inject bare matchings by adding the new leaf edge exactly when its support was exposed).

It remains to show N_L(1+D0-R)>=z_j. This is only needed when k>=1, so 2<=j<=L-3 by the diameter constraint. Orient j>=L-1-j, i0=2, and set a=j-3>=0,b=L-1-j>=2; then L=a+b+4, b<=a+3. Except L=8,j=4 and L=9,j=4, the stronger inequality is
```
N_L(1+D0-R) >= C_i0,j(D_i0,j-R).                    (7.1)
```
It is affine in R, so check R0=D0-1/10 and H. We give exact finite/tail verification of this nontrivial credit determinant. Q_i0,j=z^2(f_a f_b + f_(a-1) f_b + f_a f_(b-1)), omitting the a-1 term when a=0. For its three terms (u,v)=(0,0),(-1,0),(0,-1), normalized weights are N_(a+u)N_(b+v)/N_L; their defects are delta_(a+u)+delta_(b+v)+1-u-v. The normalized left side of (7.1) is 11/10 at R0 and delta_L-delta_(L-2) at H. Thus for threshold indexed t=0,1 respectively, subtract the weighted sum of
```
delta_(a+u)+delta_(b+v)-delta_(a+b+4-2t)
       + (11/10 if t=0 else 0) -u-v.
```
Finite a,b<50 use exact rational recurrence, checking b<=a+3. For a>=50 or b>=50, let s=4-2t. If only a is large, enclose the delta difference by delta_(b+v)+c(u-b-s)+[-4eta,4eta]; symmetrically for only b large. If both large use c(u+v-s)+h+[-6eta,6eta]. The left endpoint at H is enclosed by 2c+[-4eta,4eta]. For the weights use normalized counts `u_j=N_j/r^j`: each large index >=49 lies in c_r[1-4(2/3)^49,1+4(2/3)^49], and each small index uses exact N_j and the rational root bracket. The weight is u_(a+u)u_(b+v) r^(u+v-4)/u_L. The 1,369 boxes (including all feasible mixed tails and the both-large tail) pass with nonnegative lower bounds at H and strictly positive lower bounds at R0. This proves (7.1), strictly when R<H.

The L=8,j=4 exception (or reflected j=3) uses i=5 (reflected i=2) instead: C_ij=4,D_ij=H=5/2, C_j=10, so (7.1) holds strictly on both endpoints. For L=9,j=4, B_j=8/3>H=12/5 and every D_ij>=H; hence every zero-offset class is already >=H and no credit comparison is needed. All other groups have mean >H.

All m-s missing units are now assigned. Since (n-L-1)/2 = sum k over even components plus k for the odd component, their number is sum_even(k-1)+k_odd=m-s. Equations (5.1), Sections 6--7, and all other groups' nonnegative defect sums prove U(T)>=R.

## 8. Equality and the diameter-six exception

For L!=7, R<H. If >=3 odd components, missing perfect baseline, or an exceptional j where all zero-offset classes are >=H, the comparison is strict. If an odd component has k>=1, one credited group is strictly better in the defect sum by Section 7; if an even component has k>=2, the analogous strict credit holds for L>=9 by Section 6. For L=6 and j=1,4, B_j>H and all D_ij>=H, excluding those sites. The remaining j=2,3 (orient j=3) give a leaf at an endpoint of the 3-vertex segment, strictly increasing its mean. For L=8 and j=1,6 the same exclusion holds; for j=2,5 the farther-end comparator has the leaf at the central vertex of a 5-vertex segment and the leaf increase is strict; for j=3,4 the alternate comparator of Section 7 has C_ij=4<=C_j/2 and D_ij=H<Dinf+1, so even credit is strict. All these short evaluations are exact.

Therefore every extremizer has exactly one odd component of size one and all even components of size two. If arms occur at two sites, there is a nonempty class with those two externally selected arms and >=1 singleton, so its defect >=H>R, strict. Hence all arms lie at one site and the tree is a member of the finite family attaining the formula.

For L=7, H=2, and the exact one-leaf and one-selected-arm values show B_j>=2 (equal precisely j=2,3,4) and D_ij>=2 (equal precisely (i,j)=(2,3),(4,3)). The adjacent i=2,j=3 comparator gives R=2. Every positive-offset group is strictly above H; every zero-offset group has all conditional classes >=H (if >=3 singletons use Section 4; if one use these exact B,D values and the >=2-arm bound). For >=3 singleton leaves the no-selected class at g=7 is strictly above H by the coefficient check in Section 3. Any nontrivial even or odd component has a positive-offset label: if a required perfect matching does not exist all its labels have positive offset; otherwise the explicit nonperfect replacements in Sections 6--7 produce one. Thus equality requires one genuine singleton and only length-two arms. If no arms, j=2,3,4; if any arms, j=3 and the only possible sites are 2,4. The class selecting one arm at both sites has the spine split into P2, P1 with its singleton (i.e. P2), and P2; the two chosen arms contribute two uncovered vertices and no other vertices are uncovered. All other classes have defect exactly two. This yields exactly the stated equality family.

## 9. Reproduction and status

* [Exact Python checker](../sims/threeleaf21.py), using the frozen [odd-path21.py](../sims/odd-path21.py) rational interval and path recurrence code. It covers every small-spine support baseline, 1,259 triple-leaf finite/tail boxes (min 2/27), 23,040 finite and 970 tail split cases, 1,369 odd-credit determinant boxes, all small geometric exceptions and L=7 equality tests. All pass. The Binet analysis and symbolic tail cancellations cover unbounded lengths, and the support-polynomial shifts cover unbounded multiplicities.
* [Lean arithmetic](../sims/ThreeLeaf21.lean), six independent critical short-spine polynomial coefficient declarations, checked with ordinary kernel `decide` on Lean 4.36.0-rc2; all report only propext. Build `EvenOffpath21.olean` and `OddPath21.olean` as in the previous manuscript, then run `LEAN_PATH=. lean ThreeLeaf21.lean`. The graph proof, tail semantics and full rational interval enumeration are not fully kernel formalized.
* This is a complete new structural extremum theorem, contingent on the prior frozen path/virtual-group lemmas. Independent checking of both manuscripts and novelty scope remain pending. No additional original-problem record or count is claimed.
