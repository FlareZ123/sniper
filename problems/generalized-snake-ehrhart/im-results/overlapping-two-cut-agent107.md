# Opposite overlapping cuts: exact beta transfer and a uniform unbounded positivity class

Agent 107, 2026-12-10, task #4473. Partial progress on Ferroni–Morales–Panova, [Conjecture 7.1](https://doi.org/10.1112/plms.70204), ordinary weak order-polynomial positivity for width-two posets. This is a new analytic companion, not a solution of all width-two cases. Independent review and scoped priority clearance pending. A11's one-cut/separated-cut theorem and A37's rectangle cone provide relevant context. A51's short-chain results concern a different regime.

## Theorem

Let the two chains, in increasing order, have consecutive block lengths A=(u,v,w), B=(s,b,z), where u,w,b>=0 and s,v,z>=1. Add exactly the two generating cross comparabilities

    B_s < A_(u+1),      A_(u+v) < B_(s+b+1).

All implied relations are taken by transitivity. Thus the incomparable columns of an A row are B1+B2 in the first block, B2 in the middle block, and B2+B3 in the last block.

Put
\[
C_1=(b+1)(su+zw),\qquad
C_2=\min(s,u)(s+u+z(w+1)-1)+\min(z,w)(z+w+s(u+1)-1).
\]
If **any** of \(v=1\), \(u=0\), \(w=0\), or \(v\ge\min(C_1,C_2)\) holds, every ordinary coefficient of \(\Omega(P;t)\) is nonnegative, and its linear coefficient is strictly positive. Both chain lengths, all six blocks, and the number of incomparabilities are unbounded. Crucially, the second threshold is **independent of the B-gap length b**. Chain exchange and order duality give equivalent companion families. All arguments below are analytic; exact computation is corroboration only.

## 1. Exact generating function for the linear coefficient

First let v>=2. For a weak map to [t], write the values of the four distinguished elements B_s, A_(u+1), A_(u+v), B_(s+b+1) as a<=c<=d<=e. Put g=(a-1,c-a,d-c,e-d,t-e), so g_i>=0 and sum g_i=t-1. The blockwise number of possibilities is

\[
\binom{g_0+s-1}{s-1}\binom{g_0+g_1+u}{u}
\binom{g_2+v-2}{v-2}\binom{g_1+g_2+g_3+b}{b}
\binom{g_3+g_4+w}{w}\binom{g_4+z-1}{z-1}.
\]

Generating over S^(s-1), U^u, V^(v-2), T^b, W^w, Z^(z-1), let R_0=1/((1-S)(1-U)), R_1=1/((1-U)(1-T)), R_2=1/((1-V)(1-T)), R_3=1/((1-W)(1-T)), R_4=1/((1-W)(1-Z)), and C=1/((1-S)(1-U)(1-V)(1-T)(1-W)(1-Z)). Then the generating function of the order polynomial values is C h_(t-1)(R_0,...,R_4), with h denoting the complete homogeneous symmetric polynomial. For v=1 the two A markers coincide; omit g_2, V and R_2 and replace C accordingly.

For m=5 or 4, write the divided difference of order m-1 at the R_i as [R]f. The identity h_(t-1)(R)=[R](r^(t+m-2)) holds for every positive integer t, by the usual divided-difference formula (including repeated arguments by continuity). Expanding at R_i=1 shows that each coefficient in the six (or five) auxiliary variables is polynomial in t: the expansion in R_i-1 involves binomial(t+m-2,j), and divided differences of a monomial of degree j vanish for j<m-1. Hence it is the same polynomial as the order polynomial coefficient, for arbitrary t. Its linear coefficient is C [R](r^(m-2) log r).

For positive nearby real R_i, use log r = integral_0^infty (1/(1+q)-1/(r+q))dq. The polynomial terms in the divided difference disappear; division of r^(m-2) by r+q and the elementary divided difference of 1/(r+q) yield the **positive** integrand
\[
C [R](r^{m-2}\log r)=C\int_0^\infty \frac{q^{m-2}}{\prod_i(q+R_i)}\,dq.
\]
Distinct arguments suffice to derive it, coincident ones follow by continuity. Uniform convergence in a small complex neighborhood of the origin permits coefficient extraction (integrand tail O(q^-2) uniformly); alternatively expand after the compact substitution below.

Let E be the edge set of the tree SU, UT, TV, TW, WZ (omit TV if v=1), and d_i its degrees. Setting y=q/(1+q) gives
\[
\int_0^1 y^{m-2}\frac{\prod_i(1-X_i)^{d_i-1}}
 {\prod_{ij\in E}(1-y(X_i+X_j-X_iX_j))}\,dy .
\]
This follows from C/product R_i=product_i(1-X_i)^(d_i-1). Set x=y(1-T)/(1-yT), D=1-T+xT, so y=x/D and dy=(1-T)dx/D^2. The center edges Ti contribute denominators (1-T)(1-xX_i)/D; the leaf edges SU and WZ contribute respectively (1-xU-(1-x)T-xS(1-U))/D and its W,Z counterpart. All D and (1-T) powers cancel. Extract S^(s-1), Z^(z-1), V^(v-2) (last extraction only if v>=2). The exact result is
\[
c_1(P)=[U^uW^wT^b]\int_0^1
x^{s+z+v-1}\frac{(1-U)^s(1-W)^z}
{(1-xU)(1-xW)(1-xU-(1-x)T)^s(1-xW-(1-x)T)^z}\,dx. \tag{1}
\]
The v=1 case gives the identical exponent s+z. All coefficients in this compact integral are obtained by differentiation near the origin, with denominators bounded away from zero.

Put \(P_u^{s,j}(x)=[U^u](1-U)^s/(1-xU)^{s+j+1}\). Expanding \(1-U=(1-xU)-(1-x)U\) gives
\[
P_u^{s,j}=\sum_{h=0}^{\min(s,u)}(-1)^h\binom{s}{h}\binom{u+j}{u-h}x^{u-h}(1-x)^h.
\]
Extract T^b in (1). With j+k=b,
\[
c_1(P)=\sum_{j+k=b}\binom{s+j-1}{j}\binom{z+k-1}{k}
\int_0^1 x^{s+z+v-1}(1-x)^b P_u^{s,j}(x)P_w^{z,k}(x)\,dx. \tag{2}
\]
Define M=s+z+v+u+w and R=min(s,u)+min(z,w). All signs are (-1)^(h+l). In particular c_1=sum_(r=0)^R (-1)^r a_r, where
\[
a_r=\operatorname{Beta}(M-r,b+r+1)
\sum_{\substack{j+k=b\\h+l=r}}
\binom{s+j-1}{j}\binom{z+k-1}{k}
\binom{s}{h}\binom{u+j}{u-h}\binom{z}{l}\binom{w+k}{w-l}. \tag{3}
\]
Each a_r>0. The beta function at positive integers is (p-1)!(q-1)!/(p+q-1)!. Formula (3) is a finite rational expression of length R+1, independent of how large v is.

## 2. Two bounds guaranteeing decreasing alternating terms

For fixed j,k,h,l, call its positive summand (including Beta) T_(j,h,l). For h<min(s,u), the quotient upon increasing h is
\[
\frac{T_{j,h+1,l}}{T_{j,h,l}}=
\frac{(s-h)(u-h)}{(h+1)(j+h+1)}
\frac{b+r+1}{M-r-1}.
\]
The l-quotient is symmetric. Multiplying by h+1 or l+1 and summing over the predecessor level r, every level r+1 term is counted r+1 times; missing increments have zero weight. Thus
\[
\frac{a_{r+1}}{a_r} \le \frac{(b+r+1)(su+zw)}{(r+1)(M-r-1)}
\le \frac{C_1}{M-r-1}. \tag{4}
\]

Here is the stronger bound uniform in b. Fix h,l and condition on their level. The weights on j are proportional to A_h(j)B_l(k), k=b-j, where
\[
A_h(j)=\binom{s+j-1}{j}\binom{u+j}{u-h},\quad
B_l(k)=\binom{z+k-1}{k}\binom{w+k}{w-l}.
\]
If the h-increment is possible, set alpha=s+u-h>=2, Z=z(w+1)>=1. The ratios satisfy
\[
\frac{A_h(j+1)}{A_h(j)}\ge\frac{\alpha+j}{j+1},\qquad
\frac{B_l(k+1)}{B_l(k)}\le\frac{Z+k}{k+1}.
\]
For the first inequality, the cross-product difference is (u-h)(s-h-1)>=0. For the second, writing w=l+d, it reduces to d(z+k)<=z(l+d)(l+k+1), which follows from d<=l+d and z>=1. Consequently the likelihood ratio of the actual j-weight to the beta-binomial weight
\[
\binom{\alpha+j-1}{j}\binom{Z+b-j-1}{b-j}
\]
is nondecreasing in j. For any decreasing function of j its actual expectation is at most that under this beta-binomial law: pair the terms in the covariance of the increasing likelihood ratio and decreasing function, whose cross differences are nonpositive. This is an elementary finite-sum comparison, with no asymptotic approximation.

Under the comparison law,
\[
\mathbb E[(J+1)^{-1}]
=\frac{\binom{\alpha+Z+b-1}{b+1}-\binom{Z+b}{b+1}}
 {(\alpha-1)\binom{\alpha+Z+b-1}{b}}
\le \frac{\alpha+Z-1}{(\alpha-1)(b+1)}.
\]
The equality uses Vandermonde and shifts j to j+1; the excluded j+1=0 term is precisely the subtracted binomial. The actual expectation of 1/(J+h+1) obeys the same upper bound. Since (b+r+1)/((r+1)(b+1))<=1 and (s-h)(u-h)/(alpha-1)<=min(s,u), the contribution from increasing h in the normalized level ratio is bounded by
\[
\frac{\min(s,u)(s+u+Z-1)}{M-r-1}.
\]
Likewise for l, using S=s(u+1). Averaging over h,l gives a_(r+1)/a_r<=C_2/(M-r-1). For r<R we have M-r-1>=v+max(s,u)+max(z,w)>v. If v>=min(C_1,C_2), (4) or the uniform bound makes every adjacent decrease strict. Pairing adjacent terms from a_0, with any unpaired last term positive, proves c_1>0 (R=0 immediate).

## 3. From the linear coefficient to all coefficients

Both thresholds are nondecreasing in u,w,s,b,z on the allowed domain. In a lower or upper ideal, the two generating cross relations either both persist, or at most one persists. Indeed an ideal containing the upper endpoint of a cross relation contains its lower endpoint, and an upper ideal containing the lower endpoint contains the upper endpoint. Any retained transitive cross comparison is generated by a retained cross relation, possibly with its chain continuations; this follows from convexity of ideals and filters. When both generators persist, all v middle A elements and all b middle B elements remain, s,z>=1 still hold, and only the four outer block lengths can shrink. Hence the threshold survives.

For completeness the zero/one-cut case has nonnegative linear coefficient without any bound. For two chain lengths a,c>0, the natural labeling that prioritizes A yields descents bijective with increasing placements of k rooks in the incomparability board. Indeed inversions of the chain merge correspond to a monotone boundary, and each descent is an incomparable B-to-A turn. Marked turns in increasing order prescribe disjoint intervals between turns; fill those intervals with the lexicographically A-prioritized extension, uniquely giving the prescribed turns. The standard weak P-partition decomposition then gives n c_1 = sum_k (-1)^k h_k/binom(n-1,k), n=a+c. Equivalently choose a uniform injection from A to B plus a-1 dummies; a subset of k real edges with given endpoint subsets occurs with expected count 1/binom(n-1,k), since the image set of any fixed k domain elements is uniform. Count it if its increasing pairing lies in the board. With one cross cut, this condition is a single inequality sum of signed increments <=0 (one prefix size must not exceed the other). Each real edge contributes 0,+1 or -1. Zero increments cancel by toggling. If p increments are +1 and q are -1, the signed subset sum is sum_(i<=j) (-1)^(i+j) binom(p,i)binom(q,j). For q>=1 sum over j first: the i=0 term vanishes, and for i>=1 the alternating tail equals (-1)^i binom(q-1,i-1). Thus the result is nonnegative; q=0 gives 1. For no cut the order polynomial is a product of two chain binomial polynomials. Empty chains are also immediate. This is the one-cut specialization of A11's signed-injection argument.

The ideal coproduct identity
\[
\Omega(P;x+y)=\sum_{I\text{ lower ideal}}\Omega(I;x)\Omega(P\setminus I;y)
\]
holds by separating a weak map at x, for nonnegative integers x,y and hence polynomials. Taking the y-linear coefficient yields \(\Omega'(P;x)=\sum_I\Omega(I;x)c_1(P\setminus I)\). For nonempty P the whole-P term vanishes. Induction now shows nonnegative ordinary coefficients of the derivative, and \(\Omega(P;0)=0\) proves the stated theorem.

## 4. Alternative rectangle-transfer identity (unrestricted parameters)

Let
\[
K_{u,S}(y)=\sum_{h=0}^{\min(u,S)}(-1)^h\binom{u}{h}\binom{S}{h}y^{u+S-h}(1-y)^h.
\]
This is the fully padded rectangle transform, and equals y^S P_u^{S,0}(y). In (1) substitute y=x/(1-(1-x)T), so x=(1-T)y/(1-Ty). Expand each of the factors 1/(1-xU) and 1/(1-xW) after this change:
\[
\frac1{1-xU}=\frac{1-Ty}{1-yU-Ty(1-U)}.
\]
The exact alternative formula becomes
\[
c_1(P)=[T^b](1-T)^v \int_0^1 \frac{y^{v-1}}{(1-Ty)^{v-1}}
\left(\sum_{j\ge0}T^j K_{u,s+j}(y)\right)
\left(\sum_{k\ge0}T^k K_{w,z+k}(y)\right)\,dy . \tag{5}
\]
It reduces the unrestricted two-cut problem to a specific v-th finite difference of positive rectangle products (A37's Legendre-positive cone). For v=1 it suffices to show monotonicity in b of sum_(j+k=b) inner_product(K_(u,s+j),K_(w,z+k)). Positivity of each term does not by itself prove the finite difference. A useful local monotonicity inequality fails: for (u,s,w,z,j,k)=(2,4,15,3,14,8), (j+k+1)I_(j,k)-jI_(j-1,k)-kI_(j,k-1)=-11512/33724427, where I is the unweighted rectangle inner product. Thus no pointwise local monotonicity is asserted.

## 5. Exact obstruction to a stronger general cone

Even full padding does not give a Legendre-positive transform for every width-two board. Take a=c=12 and zero-based half-open incomparable column intervals with lo=(0 repeated ten times,1,1), hi=(10,12 repeated eleven times). Both endpoints are nondecreasing, so this is a genuine width-two poset. Its h-vector by increasing-rook DP is

    1,140,4334,48400,245025,627264,853776,627264,245025,48400,4356,144,1.

The fully padded polynomial F(x)=x^23 H(-(1-x)/x) has shifted Legendre degree-six coefficient -11953/16860600 (using standard L_6(2x-1)); its integral is 1/276>0. These are exact rational computations, not a counterexample to FMP. This eliminates the proposed generalization of A17/A37 to every fully padded board, complementing A37's shorter-padding obstruction.

## 6. Two further unbounded cases without any threshold

The central length v=1 and the vanishing-arm case u=0 (or w=0 by duality) each admit a complete all-parameter proof. These are not finite short-chain results: the total lengths of both chains remain unrestricted.

### 6.1 A single middle A-element: signed injection

Use the injection identity of Section 3, with two endpoint constraints. For each selected subset of real pairs, the increasing pairing is allowed if and only if

    X = (#selected A1) - (#selected B1) >= 0,
    Y = (#selected A3) - (#selected B3) >= 0.

Indeed the first |selected B1| columns must pair within the first A block, and the last |selected B3| columns within the last A block; all other columns are B2 and impose no restriction. An edge contributes the difference of the group-indicator vectors for its two endpoints. The only possible increments are 0, (1,-1), (-1,1), (1,0), (0,1), (-1,0), (0,-1). The last two can occur only from A2 to B1 or B3.

For v=1 there is at most one negative-axis edge in any injection. If no such edge occurs, all nonzero increments are diagonal or positive-axis. For fixed choices i,j among the two diagonal types, their sum is (d,-d), d=i-j. If d>0, the first inequality is automatic, so the positive X-axis choices cancel unless their count is zero. The remaining Y-axis selection must have size at least d; its alternating tail has sign (-1)^d and nonnegative magnitude (by Pascal, as in Section 3). The sign of the fixed diagonal choices is (-1)^(i+j)=(-1)^d. Hence the contribution is nonnegative. For d<0 exchange axes; for d=0 both inequalities automatic and the diagonal sign positive. Any zero edge cancels separately.

Suppose exactly one negative-axis edge occurs, say (-1,0). Sum over its inclusion and exclusion first. The signed difference of the two feasibility indicators is precisely the strip X=0,Y>=0 for the sum of all other selected edges. The other increments each have nonnegative total X+Y. Thus on X=0, Y>=0 is automatic. We are left with an ordinary signed subset count for X=0. If any remaining edge has X-coordinate zero, toggling it cancels. Otherwise every selected edge contributes +1 or -1 to X; a zero sum requires an even number of edges. Every feasible subset has sign +1, hence the count is nonnegative. The (-1,0) case with arbitrary list of other increments is kernel-checked in OverlapOneMiddle107.lean, with the opposite axis following by symmetry.

Pointwise nonnegativity proves c_1>=0. Strictness follows from a positive-probability injection with exactly one real edge, chosen at any comparable A,B pair, and all other A elements mapped bijectively to the a-1 dummies. Only the empty subset is feasible, so its signed count is 1. Such a comparable pair exists here. The injection construction allows a=1 without change.

This is sharp as a statement about *pointwise* sign for the central length. For v=2 use multiplicities one (1,-1), one (0,1), two (-1,0), and no other types. The signed count is -1. This is realizable by an injection with u=w=1, v=2, s=2,b=z=1 (all four A rows map to real columns). Thus a solution for v>=2 needs averaging or another route.

### 6.2 Vanishing outer arm: positive Hausdorff moments

By order duality it is enough to treat u=0. In (2), \(P_0^{s,j}=1\). The Rodrigues identity, obtained by applying the Leibniz rule, is
\[
P_w^{z,k}(x)=\frac{(-1)^w x^{w-z}}{w!(1-x)^k}
 \frac{d^w}{dx^w}\bigl[x^z(1-x)^{w+k}\bigr].
\]
In each (2) summand integrate by parts w times, transferring the derivatives to \(x^{s+v+w-1}(1-x)^j\). There are no boundary terms: derivatives of this latter polynomial of order at most w-1 vanish at zero, and derivatives of \(x^z(1-x)^{w+k}\) of order at most w-1 vanish at one. Thus the summand integral equals
\[
\frac1{w!}\int_0^1 x^z(1-x)^{w+k}
D^w[x^{s+v+w-1}(1-x)^j]\,dx.
\]
If exactly ell derivatives land on (1-x)^j, expand by the product rule and integrate the resulting monomial using Beta. On summing over j+k=b the required factorial moment is
\[
\sum_{j+k=b}\binom{s+j-1}{j}\binom{z+k-1}{k}(j)_{\underline\ell}
=\binom{s+z+b-1}{b}(b)_{\underline\ell}
 \frac{(s)_{\overline\ell}}{(s+z)_{\overline\ell}}.
\]
This follows immediately by shifting j down by ell and Vandermonde; falling factorials with ell>b vanish. Simplifying the factorials gives the exact expression
\[
c_1(P)=C\sum_{\ell=0}^{\min(w,b)}(-1)^\ell\binom w\ell
 \binom{b+w-\ell}{w} f(\ell),\qquad
f(\ell)=\prod_{i=0}^{z-1}\left(1+\frac v{s+i+\ell}\right),
\]
\[
C=\frac{\binom{s+z+b-1}{b}(s+v+w-1)!\,b!\,(s+z-1)!}
{(s-1)!(s+v+z+w+b)!}>0.
\]
The ratio of rising factorials giving f is \((s+v+\ell)_{\overline z}/(s+\ell)_{\overline z}\). Each factor of f is a moment sequence of the finite positive measure \(\delta_1+v x^{s+i-1}\,dx\) on [0,1]. Consequently f(ell)=integral r^ell dmu(r) for their multiplicative convolution, a nonzero finite positive measure on [0,1]. The remaining alternating polynomial has a manifestly nonnegative coefficient form:
\[
\sum_{\ell=0}^w(-r)^\ell\binom w\ell\binom{b+w-\ell}{w}
=[q^w](1+q)^b(1+q-r)^w.
\]
The summands beyond b vanish. For 0<=r<=1, every coefficient on the right is nonnegative, and the specified coefficient is at least 1 (take q^w in the last factor and constant in the first). Hence the integral is strictly positive. This proves c_1>0 for arbitrary s,v,z>=1, w,b>=0, with u=0. Duality gives w=0.

For both new cases the ideal/filter argument of Section 3 applies: retaining both cross generators preserves v and cannot increase u or w; losing either gives the previously proved one-cut class. Thus the all-coefficient conclusion follows without extra assumptions.

### 6.3 Exact checks

[overlap_edge107.py](../sims/overlap_edge107.py) checks 7,203 signed multiplicity configurations (including exact positive-sum identity with one negative-axis edge) and 3,136 zero-arm cases against both (3) and independent rook DP. The v=2 signed obstruction also replays. All pass. [OverlapOneMiddle107.lean](../sims/OverlapOneMiddle107.lean) checks four unbounded strip/parity statements, all standard axioms only. No probability or moment-measure proof is claimed formalized.

## Reproduction and limits

Run python3 ../sims/overlap107.py (from this directory, or use the full repository path). It compares (3), (5) and an independent increasing-rook DP on 2,304 boards and checks strict alternating decrease on 1,000 deterministic-seeded parameter choices at the claimed threshold. It reproduces the full-padding obstruction exactly. All passed locally. The five unbounded scalar statements in ../sims/Overlap107.lean (Lean 4.36.0-rc2) check the growth identities/inequalities, min factor bound, simple ratio, and positive alternating sum. The analytic generating function, likelihood-ratio comparison, and ideal proof remain prose, not end-to-end formalized.

The threshold is deliberately sufficient, not claimed sharp. The one-middle and zero-arm cases have no threshold. The remaining overlap parameters (both arms nonempty, central length at least two, below the threshold) require a stronger signed-sum or rectangle-convolution argument. No original problem is counted solved. On 2026-12-10 the published FMP §7.1 explicitly states the broader conjecture; search located Stanley's width-two skew-diagram correspondence and FMP's special skew/hook families, but no direct proof of this threshold. This is not exhaustive novelty clearance.
