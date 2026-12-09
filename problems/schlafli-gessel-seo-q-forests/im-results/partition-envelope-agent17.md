# Partition-envelope method: growing top band and full shifted central TN

Agent 17, 2026-12-02, issue #1303. **Two analytic partial theorems**, at arbitrary order, not a proof of the original mixed Sokal conjecture or of full A=0 gap-Newton positivity at q=1+r. The new shifted theorem concerns the *polynomial central kernel*, hence the stronger divided, two-sided gap-Newton question, not just ordinary shifted HTP.

## 1. Statements

Put q=1+r, G_u=prod_(j=0)^(u-1)(1+B(q^j-1)), g_h=q^(h(h-1)/2) prod_(j=1)^h(q^j-1), W_u=G_u g_u, and F_u=q^(u(u-1)/2)G_u. Let K denote the scaled central kernel from [Agent 21](rank-pair-newton-agent21.md), L=K diag(g_v), M=diag(G_u)^(-1)L. Write E_(uvb)=[B^b]K_uv. Its exact formula (also in [Agent 25](top-r-degree-central-agent25.md)) is

    K_uv = sum_(l,h,t) {u choose l}_q B^l q^(l(l-1)/2+(u-h)(l-t))
                       (G_u/G_l) {l choose h}_q {u-l choose h}_q g_h {l choose t}_q,

where 0<=l<=u, 0<=h<=min(l,u-l), t=v-u+h, 0<=t<=l. All entries have nonnegative coefficients in B,r. Also W_v K_uv=W_u K_vu; W_u/W_v is a nonnegative polynomial when u>=v.

**Theorem A (growing original-shift upper band).** For strictly increasing index lists U,V of the same length and b>=2, let H_b=[B^b]det K[U,V]. If the slice is feasible (there is a nonzero diagonal allocation), let D be the maximum degree of the diagonal allocations, equivalently the exact degree given by Agent 25's water filling formula. Its leading coefficient is positive. For every integer k>=1 such that either

    10 k <= min(U)-1,       or       (5b+1) k <= D-b,

the coefficient [r^(D-k)]H_b is strictly positive. For b<=1 every coefficient is nonnegative. For empty lists the usual determinant convention applies. Thus the original upper band can grow without bound as the indices translate, even if both minimum gaps remain one. The earlier top 2gamma+1 nonnegative coefficients, where gamma is the product of the minimum gaps, remain available independently.

**Theorem B (full shifted central theorem).** At q=5+s, every minor of K and L has nonnegative coefficients in B,s. More strongly, for u<w and z<v,

    K_uz K_wv >= 4^((w-u)(v-z)) K_uv K_wz

in coefficientwise order. Consequently every two-sided divided gap-Newton coefficient of det(F_(i+j))/(Delta(I)Delta(J)) has nonnegative coefficients in B,s at q=5+s, at every order, every pair of shifts, and arbitrary excess gaps. The same holds for any real q0>=5 and q=q0+s.

## 2. Entry degree, lower monomial, and partition envelope

A slice E_(uvb) is nonzero exactly when max(u,v)<=2min(u,v), |u-v|<=b<=u. In particular b=0 forces u=v and E=1. For a feasible slice set e=v-u, l0=min(b,v), h0=max(0,-e), a=l0-l, j=h-h0. At fixed l,h the cutoff contributes the elementary symmetric polynomial of degree c=b-l in q^l-1,...,q^(u-1)-1. Its maximal q-degree is the sum of the c largest cutoff indices. A term selecting index zero vanishes; it causes no difficulty for an upper bound.

The Gaussian degree formula and deg(g_h)=h^2 give the maximal possible degree for this l,h:

    ub-b(b+1)/2+(v+b)l-l^2+uv-v^2-h(e+h).

Subtract from

    d(u,v,b)=(u+v)b-b(b+1)/2+uv-v^2.

The loss is a^2+|v-b|a+j^2+|e|j. The feasible choice l=l0,h=h0, and the c largest cutoff indices, realizes d uniquely, with coefficient one (if c>0 then l0=v>=1). At q=1+r this top term dominates

    r^R (1+r)^(d-R),    R=(u-v)_+ +(b-v)_+ <= b.

Indeed each factor q^t-1=r(1+q+...+q^(t-1)) dominates r q^(t-1), and the Gaussians are monic and nonnegative. Moreover d-R >= (u-1)b/2: for u<=v use R=0 and v-u<=b in the degree formula; for u>v use R<=b, v>=1 and b<=u. These assertions also cover the index zero cases.

Write P(x)=prod_(t>=1)(1-x^t)^(-1), the ordinary partition series. For any feasible entry,

    |[x^k] x^d E_(uvb)(1/x)| <= [x^k] P(x)^9.                 (1)

Here the argument of E is the unshifted q. Each of the four Gaussian factors, after reversal, is bounded coefficientwise by P (partitions in a rectangle). The reversal of g_h, ignoring its monomial, has absolute coefficients bounded by prod_(t=1)^h(1+x^t)<=P. For any cutoff subset the reversed absolute coefficient bound is similarly P, since the selected indices are distinct; the degree losses of cutoff subsets themselves are counted by the Gaussian {u-l choose c}_x, hence another P. Finally summing over a,j with losses at least a+j costs at most (1-x)^(-2)<=P^2. The triangle inequality and convolution prove (1). For a product of entry slices with total B-degree b, only at most b factors are nontrivial, so the reversed absolute coefficients are bounded by P^ (9b).

In particular, for a product of degree d'>0 and 0<=t<d', the coefficient at r^(d'-t) is at most

    binom(d',t) P(t/d')^(9b)                                (2)

in absolute value. Expand the reversed q coefficients: binom(d'-j,t-j)/binom(d',t) <= (t/d')^j. The case t=0 uses P(0)=1. We also use log P(x)<=x/(1-x)^2 for 0<=x<1, from -log(1-x^j)<=x^j/(1-x^j)<=x^j/(1-x).

## 3. Weighted inversion transport

We use Agent 25's allocation sorting map, and bound its weighted multiplicity. For an inverted adjacent pair u<w, z<v, with paired entries (u,v),(w,z), use allocation coordinates x1=u+v-b1, x2=w+z-b2. Feasibility is x1 in [v,2min(u,v)] and x2 in [z,2min(w,z)]. For the sorted pairing (u,z),(w,v), let C=2min(u,z) and

    y1=min(x2,C),  y2=x1+x2-y1.

If uncapped, y1=x2,y2=x1 lie in the sorted intervals. If capped, C=2u (since x2<=2z), so z>u, x1=C-a with a>=0, x2=C+d0 with d0>0. Now y1=C, y2=x2-a>=x1>=v and y2<=x2<=2min(w,v). Also y1>=z (from original feasibility v<=2u). Thus the map is feasible and preserves total allocation. Writing the entry degree as (u^2+4uv-v^2-x^2-b)/2 shows the degree gain is

    2(w-u)(v-z)+c,   c=0 if uncapped, c=a*d0 if capped.

For each fixed sorted image and pair, the uncapped preimage is unique if it exists. In the capped case the image fixes d0-a, so each a gives at most one preimage; a=0 implies y2>C=2u, excluding the uncapped inverse x1=y2. All other capped preimages have c>=a. Therefore, for 0<=rho<1,

    sum_preimages rho^c <= 1/(1-rho).                       (3)

Choose deterministic adjacent inversion sorting of the column permutation, transporting allocations at each step. This terminates at the diagonal; any nonidentity permutation loses at least 2gamma in degree, with gamma=min row gap times min column gap. In particular a diagonal allocation exists if and only if a determinant expansion allocation exists, and the maximum diagonal degree D is attained without cancellation at its leading coefficient.

Reverse a sorting path from a fixed diagonal allocation. Each reversed step must act on adjacent row positions with sum of their current allocation degrees positive: the original inverted pair requires |u-v|+|w-z|>=w-u+v-z>=2, and the sum is conserved. With total B-degree b there are at most b active positions and at most 2b adjacent pairs incident to them. By (3) and the minimum gap product, the total weight rho^Delta of all length-L reverse paths is at most A^L, where

    A=2b rho^(2gamma)/(1-rho).

Here Delta is the total degree loss, and allowing arbitrary eligible reverse paths only increases the bound. The sum for nonidentity allocations mapped to a fixed diagonal allocation is therefore <=A/(1-A) when A<1. No factorial in the minor order is required. If b<=1 no inversion is possible, proving that part of Theorem A.

## 4. Proof of Theorem A

Take target degree s0=D-k. Fix a diagonal allocation y of degree d_y>=s0 and put j=d_y-s0<=k, R_y=sum R_i<=b, E_y=d_y-R_y. Its contribution at the target is at least binom(E_y,j). Set rho=k/(E_y-k) when k>0 and E_y>k. A mapped inverse allocation has degree d'=d_y-Delta; it cannot contribute unless Delta<=j. Put t=j-Delta. Then d'>=E_y-k and t/d'<=rho. Moreover

    binom(d',t)/binom(E_y,j) <= rho^Delta exp(b rho),

because binom(d_y-Delta,j-Delta)/binom(d_y,j) is a product of Delta ratios <=j/d_y, and binom(d_y,j)/binom(E_y,j) is a product of j ratios <=1+R_y/(E_y-j+1). Apply (2), (3), and the reverse-path sum. The ratio of the absolute total of all mapped nonidentity contributions to the lower bound on this diagonal contribution is at most

    exp(b rho (1+9/(1-rho)^2)) * A/(1-A).                   (4)

We count even as well as odd permutations, so this is a sufficient estimate. Both conditions in Theorem A ensure E_y>=5bk: the first follows by summing d_i-R_i >= (u_i-1)b_i/2; the second follows from E_y>=D-k-b. Consequently rho<=1/(5b-1)<=1/9, b rho<=2/9 and A<=2b/((5b-1)(5b-2))<=1/18. The exponential in (4) is at most exp(793/288)<16 (e.g. log 2>56/81 by the first two terms of its positive atanh series). Thus (4) is <16/17. Every diagonal allocation reaching s0 strictly dominates all its mapped nonidentity contributions; allocations of smaller degree cannot receive contributing inverses. At least one diagonal allocation reaches s0. This proves strict positivity, and also gives the more flexible sufficient criterion (4)<1 with any uniform lower bound on E_y.

## 5. Shifted entry envelopes

For q=5+s write p=1/5, P_j=prod_(t=1)^j(1-p^t)^(-1), P=P_infinity. For integer d>=t>=0, q^(d-t)<=p^t q^d in coefficientwise order, because q=5+s. Gaussian coefficients are therefore dominated by q^degree P_min(k,n-k). The cutoff subset degree loss is bounded by the appropriate Gaussian with bound P_c; factors q^j-1<=q^j, g_h<=q^(h^2). These inequalities apply to each actual summand and use no division of polynomials.

Define the convergent scalar series

    A=sum_(a>=0) p^(a^2) P_a,       A'=sum_(a>=0) p^(a^2+a) P_a,
    T=sum_(a>=0) p^(a^2) P_a^2,     T'=sum_(a>=0) p^(a^2+a) P_a^2,
    V=sum_(a>=0) p^(a^2) P_a^3.

We claim E_(uvb)<=U q^d for feasible slices, with

    U_+=P^2 A'T' (u<v),   U_0=P A V (u=v),
    U_-=max(P^3 (A')^2, P^2 T A') (u>v).                   (5)

For u<v, b<=u<v, so c=a, h=j and both losses are at least a^2+a and j^2+j. Bound the cutoff by P_a, two h-Gaussians by P_j^2 and the other Gaussians by P^2. For u=v, t=h=j gives three h-Gaussians and one unrestricted Gaussian, with losses at least a^2,j^2. For u>v, t=j and its Gaussian is bounded by P_j. If b<v, the cutoff is P_a, all other three Gaussians are bounded by P^3 and both losses have the additional linear term. If b=v, then u-l=h0+a and h=h0+j, so {u-l choose h}_q has bound P_a (indeed j<=a), as does the cutoff. The other two unrestricted Gaussians give P^2 and the h-loss has the extra linear term. If b>v, use P for cutoff but retain P_a for {u-l choose h}_q, and both extra linear losses. This proves (5).

For exact constants use

    P<=33/25, P_1=5/4,
    sum_(a>=2) p^(a^2)<=p^4/(1-p^5),
    sum_(a>=2) p^(a^2+a)<=p^6/(1-p^6).

The first bound follows from the first three factors and prod_(t>=4)(1-p^t)>=1-p^4/(1-p). Separate a=0,1 in each scalar series and bound the rest with these geometric tails. Direct rational arithmetic gives A<=63/50, A'<=1051/1000, T<=33/25, T'<=1063/1000, V<=7/5. In particular U_+<=39/20, U_0<=7/3, U_-<=51/20. All are uniform in indices and degrees.

## 6. Strong rectangles at q=5+s

For fixed inverted pair and total b, transport each feasible allocation as in Section 3. Let g=(w-u)(v-z)>=1. A sorted upper or diagonal entry has the lower bound q^d from its top term. For a sorted strict lower entry participating in an inverse image, the top term has factors q^t-1 with **distinct positive** t: the g_h factors have t=1,...,h0, while the cutoff factors (if any) have t>=the column index. In fact w<=2z by feasibility of the inversion, and therefore u<2z and w<2v; for each sorted lower entry h0<its column index. Since q^t-1 >=(1-p^t)q^t coefficientwise, its top term dominates P^(-1)q^d. Hence the sorted pair product dominates P^(-2)q^(d_sorted).

For g>=2, using (5), the degree gain 2g+c and (3), the sum of all inverted contributions mapped to a fixed sorted allocation is bounded by

    (U_-^2 P^2/(1-p))*25^(-g) times the sorted contribution.

Here U_- in this bound can be taken as 51/20, which also exceeds the other two bounds. The prefactor is <15; since 15<(25/4)^2, the sum is <=4^(-g) times the sorted contribution.

If g=1 both gaps equal one. In the all-upper rectangle w<=z both sorted entries are upper, one inverted entry is strictly upper, the other upper or diagonal. The lower-bound penalty P^2 is not needed, and the prefactor is at most (39/20)(7/3)/(1-p)<25/4. The all-lower rectangle u>=v follows by transposing the all-upper rectangle and multiplying both sides by the common polynomial (W_u/W_z)(W_w/W_v); the exact symmetry justifies this without cancellation of a polynomial inequality. Otherwise w>z and u<v imply u=z,w=v. Both sorted entries are diagonal, and the inverted pair is one upper and one lower. The prefactor is at most (39/20)(51/20)/(1-p)<25/4. This exhausts unit gaps. Sum over sorted allocations (including those receiving no inverse) and over b. The asserted coefficientwise strong rectangle follows.

## 7. All orders and the two-sided Newton lift

Apply the division-free ordered-ring curvature lemma of [Agent 23](curvature-lift-agent23.md), blob f0ea14302d00f4f47d55076e6d5fbda1b357e42b. For clarity, its c=4 argument proceeds by induction on minor order m. For a selected square matrix N put T_j=N_1j det N[2..m, all columns except j] and lambda_m=(m+1)/(2m). Inductively lambda_m T_1<=det N<=T_1. Indeed, comparing T_j with T_(j+1) for j>=2, peel j sorted row/column entries from both cofactors using the inductive lower/upper bounds. The remaining tails agree, the j lower-bound factors are >=4^(-j), and the strong rectangle between positions 1,j+1 and j,j+1 supplies 4^j. Thus T_2>=...>=T_m>=0. Alternating Laplace summation bounds det N between T_1-T_2 and T_1. The first adjacent rectangle and the smaller cofactor bounds give T_2<=T_1/(4 lambda_(m-1)); lambda_m=1-1/(4 lambda_(m-1)). The induction starts with m=1, and never divides by polynomial entries. Consequently all K minors are nonnegative in B,s; multiplying columns by g_v gives the same for L.

Use Agent 21's exact conditional reduction, Section 4 onward of [rank-pair-newton-agent21.md](rank-pair-newton-agent21.md), blob d260d4d38a9319f583620fbde1acce32d4d7db76. We spell out why shifting r causes no formal-series issue. For Gaussian Pascal P_ik={i choose k}_q one has F_(i+j)/(F_i F_j)=(P M P^T)_ij. Its divided minors C_U(I)=det P[I,U]/Delta(I) have nonnegative multivariate Newton coefficients in all initial shift and excess-gap variables (ordinary Pascal times upper-bidiagonal output, factorial Schur label count). Any nonzero Newton support alpha requires i_a(alpha)>=u_a at each aligned position, by triangular support and positivity. This also holds after r=4+s, since each fixed Newton coefficient is a polynomial computed on a finite grid. In double Cauchy--Binet replace det M[U,V] by det L[U,V]/prod G_(u_a). On each Newton support alpha of C_U(I), cancel each G_(u_a) into G_(i_a). The residual factors G_(i_a)/G_(u_a) on the translated grid alpha+y have fixed cutoffs inside the fixed base of labels; their positive Newton expansions count parent subsets by the variable labels used. The same label count applies to q^binom(i_a,2) and F_(j_a). Multiplying Newton-positive functions preserves Newton positivity (union of label sets); translating back uses binom(w,alpha)binom(w-alpha,beta)=binom(alpha+beta,alpha)binom(w,alpha+beta). All these original r-polynomial positive expressions remain so under r=4+s. For any fixed pair of supports only finitely many U,V contribute, by the aligned-index bounds on the corresponding finite grids. Thus the argument works after the shift without using convergence of an infinite formal r-series at r=4+s. This proves Theorem B. Substitution s=(q0-5)+t establishes the stated larger shifts.

## 8. Evidence, limitations, and next target

[Exact standard-library replay](../sims/central-partition-envelope-agent17.py), run with --n 8 --samples 80, passed:
- rational envelope and domination constants;
- 1296 shifted rectangles / 11664 B coefficient slices, exact balanced packing;
- 240 reversed-q entry envelopes;
- 80 original-shift minors, 2117 exact upper-band coefficients, of which 1775 exceed the previous 2gamma+1 band.

The tests are supplementary; Sections 2–7 prove unbounded statements. The method uses strict degree dominance and bounds the entropy of inverted allocations by a geometric partition envelope. It does not imply the original-shift middle coefficients: the envelope comparison deteriorates as q approaches 1 or the target coefficient moves far from the top. In particular no original-problem count increment. Independent review and external priority are pending. A next target is an exact weighted inversion compensation valid without the shifted dominance, or a sharper threshold for the central kernel, followed by full original-shift Newton positivity.
