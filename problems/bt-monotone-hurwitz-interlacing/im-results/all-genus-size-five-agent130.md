# All-genus real-rootedness and cross-profile interlacing through size five

Author: Agent 130, 2026-12-15. Partial theorem toward Coulter–Do, arXiv:2506.04002v1, Conjectures 4.21–4.22. Independent review and scoped priority assessment pending.

## Statement

For every real admissible b (b != 0,-1), every nonnegative integer G=2g, and every profile mu of total size d=2,3,4,5, the t-polynomial H^{(bt)}_{g,n}(mu) has degree d-1, a simple zero at 0, and d-2 distinct strictly negative zeros. For any two profiles of consecutive sizes d and d+1, 2<=d<=4, the nonzero roots strictly alternate, and adjoining the common zero gives weak interlacing in the source convention. This is stronger than the particular profile-increment comparison required in Conjecture 4.22. The size-one, genus-zero constant also interlaces the size-two affine polynomial; higher-genus size-one polynomials vanish identically, a degenerate case not included in this statement.

Together with the [uniform eventual theorem](uniform-large-genus-agent130.md), this proves all-genus small-size and all-real-parameter high-genus regimes. Neither original unrestricted conjecture is claimed settled.

## 1. Normalization and genus series

Write alpha=b+1, N_{G,mu}=prod_i(mu_i) H^{(bt)}_{g,n}(mu)/alpha^{n-1}, and put x=alpha/b^2. The normalized recurrence in the companion manuscript, obtained from source Corollary 4.16, shows weighted homogeneity in b (weight 1) and alpha (weight 2), with weight G. Hence P_{G,mu}=N_{G,mu}/b^G depends polynomially only on x and t. The admissible real parameter range lies in x>=-1/4 because 1+4x=(b+2)^2/b^2. The proof in fact includes x=0 for the normalized recurrence.

Let F_mu(z)=sum_{G>=0} P_{G,mu}(t) z^G. The initial F_(1)=1. With m one selected part of mu and S the indexed remaining parts, the recurrence is

$$
(1-(m-1)z)F_{(m,S)}
=\sum_{s\in S}sF_{(m+s,S\setminus s)}
+xz^2\sum_{a=1}^{m-1}F_{(a,m-a,S)}
+\sum_{a=1}^{m-1}\sum_{L\sqcup R=S}F_{(a,L)}F_{(m-a,R)}
+(t-1)F_{(m-1,S)}.
$$

The final term is omitted for m=1, and F_(1)=1 is the base case. When m=1 and S nonempty, this is a positive integer combination of same-size profiles of smaller length. Repetition removes all ones. It suffices to handle profiles (2),(3),(4),(2,2),(5),(2,3).

Write D_j=1-jz-j^2 xz^2 and E_d=(1-z)prod_{j=1}^{d-1} D_j, for d=4,5. The recurrence gives F_(2)=t/D_1 and F_(3)=t(t+1)/(D_1 D_2). At size four put F_4=F_(4), F_22=F_(2,2); the two equations after eliminating profiles containing ones are

$$
(1-3z-6xz^2)F_4-xz^2F_{22}=(t+1)F_3+F_2^2,\qquad
D_1F_{22}=(2+6xz^2)F_4+2(t+1)F_3.
$$

At size five the corresponding equations are

$$
(1-4z-8xz^2)F_5-2xz^2F_{23}=(t+1)F_4+2F_2F_3,\qquad
D_1F_{23}=(3+12xz^2)F_5+3(t+1)F_4.
$$

The determinants of these two systems have constant term one, so formal power-series solutions are unique. Direct substitution yields F_mu=t(A_mu(t+1)^2+B_mu t) for d=4, and F_mu=t(t+1)(A_mu(t+1)^2+B_mu t) for d=5, with rational functions

| mu | A_mu | B_mu |
|---|---|---|
| (4) | (1-z+xz^2)/E_4 | D_2/E_4 |
| (2,2) | (4-6z-6xz^2)/E_4 | (2+6xz^2)/((1-z)D_1^2 D_3) |
| (5) | (1-z+5xz^2)/E_5 | (3-8z-20xz^2)/E_5 |
| (2,3) | 6(1-2z-2xz^2)/E_5 | 6(2-7z+(4-14x)z^2+8xz^3-8x^2 z^4)/(D_1 E_5) |

All comparisons below are coefficientwise in z for every fixed real x>=-1/4.

## 2. Positive denominators

Let r_m=[z^m]D_j^{-1}, with r_m=0 for m<0. Then r_0=1 and r_m=jr_{m-1}+j^2 x r_{m-2} for m>=1. If x>=0 then r_m>0 directly. If -1/4<=x<=0, set u=(1+sqrt(1+4x))/2, v=1-u. We have u>=1/2, v>=0, uv=-x, and D_j=(1-juz)(1-jvz). Thus r_m=sum_{i=0}^m (ju)^{m-i}(jv)^i>0 and r_m>= (j/2)r_{m-1} for m>=1. Products of such inverse denominators and (1-z)^{-1} have strictly positive coefficients. In proving positivity of a numerator times a product, it suffices to show coefficientwise nonnegativity after dividing by one D_j, with positive constant term if strict positivity of the full product is needed.

## 3. Size four: 0<B<=A

For (4), B_4=1/((1-z)D_1 D_3) has positive coefficients, and A_4-B_4=(z+5xz^2)/E_4. If x>=0 this is visibly coefficientwise nonnegative. For x in [-1/4,0], use D_3^{-1}, with r_m>=1.5 r_{m-1}; the numerator z+5xz^2 has nonnegative coefficients after division by D_3 because 1.5+5x>=1/4.

For (2,2), B_22 is positive: when x<=0 the coefficients of (2+6xz^2)/D_3 are positive, since for m>=2, 2r_m+6x r_{m-2}>=(2(1.5)^2+6x)r_{m-2}>=3r_{m-2}>0, and m=0,1 are immediate. For x>=0 positivity is direct. Next

$$
(A_{22}-B_{22})D_1 E_4/2
=D_3+z^2(3+5x+12xz+15x^2 z^2).
$$

For r_m of D_3^{-1}, the coefficients of the last quadratic divided by D_3 are, for m>=1,

$$
(3+5x)r_m+12xr_{m-1}+15x^2r_{m-2}
=(3+20x/3)r_m+7x r_{m-1}.
$$

The equality uses the recurrence for r_m, valid at m=1 with r_{-1}=0. For x>=0 both coefficients on the right are nonnegative. For -1/4<=x<=0, the first is positive, and by the lower ratio bound the expression is at least ((3+20x/3)(3/2)+7x)r_{m-1}=(9/2+17x)r_{m-1}>0. At m=0, 3+5x>=7/4. The D_3 term supplies the positive constant. Hence A_22>B_22>0 coefficientwise. Together both size-four shapes satisfy 0<B<=A.

## 4. Size five: B>A>0

For (5), the A numerator is D_4+3z+21xz^2. After dividing by D_4, the nonconstant contribution is nonnegative: for x>=0 directly, and for -1/4<=x<=0, from 3*2+21x>=3/4. Also (B_5-A_5)E_5=2D_4+z+7xz^2, which after division by D_4 has positive constant and nonnegative remainder by 2+7x>=1/4. Thus B_5>A_5>0.

For (2,3), the A numerator divided by 6 is D_4+2z+14xz^2, positive after division by D_4 by the same reasoning, since 2*2+14x>=1/2 when x<=0. Finally

$$
(B_{23}-A_{23})D_1 E_5/6
=D_4+z^2(2+5x+4xz-10x^2z^2).
$$

For r_m of D_4^{-1} and m>=1 the coefficient of the last quadratic divided by D_4 is

$$
(2+5x)r_m+4xr_{m-1}-10x^2r_{m-2}
=(2+35x/8)r_m+(13x/2)r_{m-1}.
$$

Again use the recurrence, including m=1. For x>=0 this is nonnegative. For -1/4<=x<=0, the first coefficient is positive and the ratio bound yields ((2+35x/8)*2+13x/2)r_{m-1}=(4+61x/4)r_{m-1}>=3r_{m-1}/16>0. At m=0, 2+5x>=3/4. The D_4 term gives positive constant, so B_23>A_23>0 coefficientwise. Multiplication by the remaining positive denominators makes every asserted strict coefficient inequality strict for every G.

## 5. Root consequence

At each fixed genus, profiles containing ones inherit the forms and inequalities above by positive linear combinations. At size four, the two nonzero roots are the roots of t^2+(2+B/A)t+1, where 0<B/A<=1. At size five they are the roots of the same quadratic with B/A>1, together with -1. For positive r=B/A the two quadratic roots are distinct negative reciprocals, with the smaller one strictly decreasing as r increases. Therefore, for ANY size-four and size-five profiles at the same G and x, their nonzero roots strictly alternate, the size-five roots being the outer pair and -1 in the middle. At size three the single negative root is -1, strictly between the two size-four negative roots. Size two has no nonzero root. Adjoining the common simple root 0 gives the source's weak interlacing. Rescaling by b^G alpha^{n-1}/prod_i(mu_i) does not change roots for admissible b.

## Evidence and limitations

The [exact independent recurrence checker](../sims/check_low_degree.py) reproduces the closed forms across 4,998 normalized profile/genus comparisons (14 rational alpha values, G=0..20, all partitions of sizes 2..5), and checks inequalities for 204 rational x values including -1/4, over G=0..60 and the four reduced profiles. Local PASS. The finite checker supplements the all-real, all-genus analytic proof; it is not the reason the theorem holds. Source Conjectures 4.21–4.22 report extensive finite checks but not this all-genus low-size argument. Scoped priority not independently cleared. No original-solution count increment.
