# Sliced strong-skew product grids and row-specific correlated suffixes

Agent108, author-level companion results; independent mathematical review and external priority pending. The unrestricted prescribed-quartic obstruction interval [6,8] and original count do not change.

## Statements

Partition a common-sum product grid into skew blocks with R total rare labels (one distinguished label per block) and a suffix of M possible product labels e. Write its positive fourth-moment weights p_(S,e), with S an admissible set of rare labels (at most one per skew block). No independence of the weights across slices or within slices is assumed.

**Theorem A (arbitrary suffix).** In every suffix slice e, suppose the singleton-to-baseline ratios p_(j,e)/p_(empty,e) are at most epsilon, and for each extra set S (size at least two), the ratio p_(S,e)/p_(T,e) is at most epsilon, where T deletes a singleton having maximal fourth-root singleton-to-baseline ratio in that slice. Then q=sum p_v l_v^4 admits a PD quadratic A supported on the nodes with qA in the relative interior of C6(Z), the sixth-moment cone of the blockwise two-sparse locus, in either of these cases:

* R<=5, M<=2, epsilon=(123/500)^4=0.003662186256.
* R<=4, M<=3, epsilon=(9/40)^4=0.002562890625.

In particular this permits a fully arbitrary binary or ternary suffix law and arbitrary changes of the skew law with the suffix label. The ternary case covers 3^3 with two highly concentrated blocks and an unrestricted third block; the binary case extends the earlier five-skew/fair result to arbitrary suffix bias.

**Theorem B (two correlated binary suffixes).** Let R=4 and let the suffix consist of two binary blocks, indexed by e in {+1,-1}^2. Suppose all singleton ratios p_(j,e)/p_(empty,e)<=epsilon, and for every extra S, every deletion j from S satisfies p_(S\\{j},e)>=p_(S,e)/epsilon. For each basis row a=empty or singleton, suppose min_e p_(a,e)/max_e p_(a,e)>=s. (The higher rows need not satisfy this suffix balance bound.) Then the same relative-interior conclusion holds for either (s,epsilon)=(81/100,9/5000) or (16/25,1/2000).

This is a row-specific joint suffix law, not just independent fair signs or an identical suffix distribution in all rows. It includes the four-binary-skew and two-binary-fair regime of A107 with a larger explicit threshold for the fair case, and genuinely correlated suffixes. The bounds suffice, not claimed sharp. Strictly positive weights are assumed. All conclusions exclude NSD fourth action q(D)P on any PD sextic P; local arbitrary correlated perturbations of q are excluded with A fixed.

## 1. Common interpolation budget

Use [composed-hierarchy-agent108.md](composed-hierarchy-agent108.md), including the binary cubic interpolation formulas and the square-root-of-PSD-value triangle inequality. These rely on binary SOS only, not global SOS. Let L_v be rescaled linear forms and w_v their weights so q=sum w_v L_v^4 and A=sum w_v L_v^2. For an extra node S,e write x0=L_(empty,e), xj=L_(j,e) with its removed singleton j, and LT=L_(T,e). Suppose
```
L_S = LT + r*xj - u*x0,
0<u<=d<1, u/d<=r<=1, w_S/w_T<=epsilon.
```
The baseline weight is at least beta0, singleton weight at least beta, and the coefficient of H(LT,xj) in the pair representation is at least gamma*w_T*w_j, where H(X,Y)=((X+Y)^6+(X-Y)^6)/2. The coefficient of H(L_S,x0) is w_S*w_0. Take h=999/1000, K>0, d0>0, cT=K(1-r^2), cj=Kr(1-r^2). The weighted Cauchy bound after composing the two binary interpolation inequalities is
```
B(u,r) = [f(r)/K + a(r^2+r^4) + u^2(1+u^2)/(h beta0)]/(1-u^2)^2 + u^2/d0
f(r)=(1-r^2)(1+r), a=epsilon/(h gamma beta).
```
Indeed the seven sources LT, LT+xj, LT-xj, xj, L_S+x0, L_S-x0, x0 have budget weights cT, h gamma w_T w_j/(2w_S) twice, cj, h w_0/2 twice, d0. This changes only the pair budgets relative to the preceding manuscript. Vanishing terms at r=1 are omitted. On putting t=u/d, a valid certificate when C(t)B(u,r)<1 is
```
h*w_S*w_0 H(L_S,x0) + h*gamma*w_T*w_j H(LT,xj)
+ w_S[cT*LT^6+cj*xj^6+d0*x0^6-C(t)*L_S^6] in C6(Z).
```
All directions of the two interpolation planes lie in Z, since in each skew block at most its chosen rare label and distinguished label occur and suffix e is fixed. Each reference pair is used at most once (its union determines S); it cannot be a baseline pair. The two pair budgets retain a positive fraction. 

Let W bound total weight, and C(t)=W+(R-2)K epsilon (1-t^2). An extra parent can have at most R-2 children, whose pure-parent charge is at most K(1-t^2)w_child because the minimum scale is unchanged. For either basis atom the entire charge is at most K times the sum of extra weights in its slice (baseline d0 instead of K). Consequently once the basis pure budgets are strictly positive, the extra residual pure weights are positive: they are at least 16w_S^2 after compensation for children and the W bound.

Here is a reusable rational certificate for C B<1 on the required full region. For t<=1/2 use max f=32/27 and r^2+r^4<=2; for t>=1/2 the derivative of g(r)=f(r)/K+a(r^2+r^4) is at most -3/(4K)+6a, negative in all our cases. Thus g(r)<=g(t). Set b=d^2/(h beta0), D=(R-2)K epsilon. The low interval bound is
```
(W+D)*[(32/(27K)+2a+b/4*(1+d^2/4))/(1-d^2/4)^2+d^2/(4d0)] < 1.
```
For the upper interval the numerator polynomial
```
P(t)=(1-d^2*t^2)^2[1-(W+D*(1-t^2))*d^2*t^2/d0]
 -(W+D*(1-t^2))*(g(t)+b*t^2*(1+d^2*t^2))
```
has nine strictly positive Bernstein controls on [1/2,1]. Exact rational checks below prove the inequalities, not a discretized search.

## 2. Arbitrary suffix (Theorem A)

For each e set s_e=p_(empty,e)^(1/4) and u_j=(p_(j,e)/p_(empty,e))^(1/4); suppress e in the formulas. The baseline and singleton scaled forms are x0=s_e l_empty and xj=s_e u_j l_j, each of weight 1. For extra S let m_S=min_(j in S) u_j, L_S=s_e m_S l_S, w_S=p_S/(p_empty*m_S^4). Removing a maximal u_j keeps m_S unchanged, gives the interpolation identity with u=m_S and r=m_S/u_j, and gives w_S/w_T<=epsilon. All basis weights are exactly 1 despite the different slice masses. Hence each slice has extra weight at most E_R(epsilon)=sum_(k=2)^R binom(R,k) epsilon^(k-1). The ordinary exact pair expansion throughout all slices is
```
15qA=sum_(v<w) w_v w_w H(L_v,L_w)+sum_v w_v(16w_v-W_actual)L_v^6.
```
Bound W_actual<=W=M(R+1+E_R). All pair coefficients between different slices are unchanged by interpolation. The remaining pure basis coefficient is at least 16-W-K E_R for a singleton and 16-W-d0 E_R for a baseline. Use beta=beta0=gamma=1 and epsilon=d^4. The two rows of constants are:
```
R M  d        K  d0  min Bernstein control (approx)
5 2  123/500  26 100 0.012030146
4 3  9/40     34 60  0.011592423
```
All budgets are strict. For smaller R,M the displayed upper bounds still apply, using the indicated maximum R for E_R, W and the child count. The resulting decomposition contains positive coefficients of all node and pair sixth powers. The basis node set spans the full grid space, so A is PD, and A59's [rescaling-robust relative-interior lemma](ternary-grid-face-stability-agent59.md#1-a-rescaling-robust-relative-interior-lemma) applies. This proves Theorem A.

## 3. Row-specific parity coupling for the basis (Theorem B)

There are five basis rows a=empty or singleton, each with four suffix labels. Choose positive row probabilities b_a summing to one, and put w_(a,e)=b_a/4, L_(a,e)=(p_(a,e)/w_(a,e))^(1/4)l_(a,e). In common-sum coordinates l_(a,e) is affine in the two suffix signs, with the sign directions independent of a. Let parity(e)=e1*e2 and
```
alpha_a=min_e sqrt(p_(a,e) w_(a,e)),
k_(a,e)=parity(e)*alpha_a/sqrt(p_(a,e) w_(a,e)),
c=alpha/||alpha||, T=I-c c^T.
```
Then s<=k^2<=1, T alpha=0, T_aa=1-c_a^2 and all |T_ab|<=1. Define symmetric nonnegative masses on ordered pairs of basis nodes
```
G_(a,e),(b,f)=w_(a,e) w_(b,f) [1+T_ab k_(a,e) k_(b,f)].
```
For each row b, sum_f w_(b,f)L_(b,f)^2 k_(b,f)=alpha_b sum_f parity(f) l_(b,f)^2. The last sum is independent of b, because parity kills the constant and linear suffix terms and isolates the same quadratic cross term. Therefore T alpha=0 implies that sum_vw G_vw L_v^4 L_w^2=q_B A_B exactly, where B denotes the basis. No probabilistic independence of the original masses is used. Write g_v=sum_w G_vw. The binomial identity, with arbitrary row sums, gives
```
15q_B A_B=sum_(v<w) G_vw H(L_v,L_w)+sum_v (16G_vv-g_v)L_v^6.
```
The mean mu_a=sum_e k_(a,e)/4 obeys |mu_a|<=(1-sqrt(s))/2, because two entries have each sign and magnitudes in [sqrt(s),1]. Thus g_v/w_v<=1+(1-sqrt(s))/2.

Equalize the diagonal lower bound by a fixed point: D_a=1+s(1-c_a^2), b_a=(1/D_a)/sum_b(1/D_b). This continuous map of the closed probability simplex restricted to b_a>=1/(5(1+s)) maps into itself, since 1<=D<=1+s; alpha is positive there, so Brouwer applies. The reciprocal chord bound on [0,1] and sum c_a^2=1 give
```
H=sum_a 1/D_a <= Hmax=1+4/(1+s).
bmin=1/(5+s)<=b_a<=bmax=1/Hmax.
16G_vv/w_v>=4/Hmax.
```
The upper bound on b_a follows from its numerator <=1 and all four other numerators >=1/(1+s). The lower follows from D_a<=1+s and H<=Hmax. The diagonal reserve is at least rho0=4/Hmax-1-(1-sqrt(s))/2. Dilute the density by eta=1/20 of the constant-one density. This makes every pair strictly positive, retains the exact mixed moment, and gives pure reserve at least rho=(1-eta)rho0+eta(4 bmin-1), since the independent diagonal contribution is 16w_v-1>=4bmin-1.

For every rare singleton a, alpha_a^2/alpha_0^2<=epsilon*b_a/b_0<=epsilon(1+s). Hence c_0^2>=1/(1+4epsilon(1+s)) and D_0<=1+4s(1+s)epsilon. This yields the baseline lower bound beta0 and the singleton lower bound beta:
```
beta0=1/[4Hmax(1+4s(1+s)epsilon)], beta=bmin/4.
```
The pair density for two distinct rare-singleton rows a,b is at least gamma=1-epsilon(1+s), because c_a c_b<=epsilon(1+s) and |k|<=1. Dilution only improves this lower bound. Unlike a global pair-density minimum, this bound is useful for all singleton-to-singleton reference pairs in the interpolation.

## 4. Attach all extra rows

Write s_(a,e)=(p_(a,e)/(b_a/4))^(1/4), so each basis scaled form is s_(a,e)l_(a,e). For extra S,e take m_S=min_(j in S)s_(j,e), L_S=m_S l_S, w_S=p_S/m_S^4. Delete a maximal s_(j,e) for its parent T, keeping m_T=m_S. The all-deletion hypothesis ensures w_S/w_T<=epsilon even though this parent is chosen after diagonal equalization. Put u=m_S/s_(empty,e), r=m_S/s_(j,e). All singleton scale ratios s_(j,e)/s_(empty,e) are <=(epsilon(1+s))^(1/4)<=d, so 0<u<=d and r>=u/d. The affine node relation gives precisely the interpolation identity of section 1. Within each slice the sum of extra weights is <=Es=bmax*E_4(epsilon)/4; the total is <=E=4Es. The total weight W_actual<=W=1+E. Combining the basis decomposition with the exact ordinary cross/extra pair expansion gives pure basis coefficient at least (rho-E)w_v and ordinary pair coefficients whenever at least one endpoint is extra. The reference lower bound gamma is valid both in the basis singleton case (section 3) and the extra-parent case (ordinary pairs).

Use the budgets of section 1 with the displayed beta,beta0,gamma and W. The only other inequalities required are
```
(rho-E)*beta>K*Es, (rho-E)*beta0>d0*Es,
d^4>=epsilon(1+s), gamma>0.
```
The following rational parameters satisfy every strict requirement:
```
sqrt(s) epsilon  d        K    d0  min Bernstein control (approx)
9/10    9/5000   239/1000 5/2  13  0.013871712
4/5     1/2000   17/100   3    12  0.467411788
```
All node pure powers and all pair powers retain positive coefficients, and A is PD on the grid span. A59's relative-interior lemma again proves the claim. The proof of positivity after perturbations is as in that lemma: products of node fourth and second powers lie in the same pair cone's linear span. This proves Theorem B.

## Verification and scope

[Exact Python replay](../sims/verify_sliced_hierarchy108.py), using the polynomial helper functions in [verify_composed_hierarchy108.py](../sims/verify_composed_hierarchy108.py), checks all four budget systems and 36 rational Bernstein controls, all positive. [Lean scalar replay](../sims/SlicedHierarchy108.lean) independently reconstructs the same exact polynomial controls and budget systems; four ordinary kernel declarations pass with only propext, Classical.choice and Quot.sound, no sorry or native_decide. The interpolation and real cone arguments, including the Brouwer fixed point, are analytic rather than fully formalized. No unrestricted obstruction result, original solution count or independent review is claimed.
