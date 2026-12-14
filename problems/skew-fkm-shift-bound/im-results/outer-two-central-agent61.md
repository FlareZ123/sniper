# Arbitrary central overlap with both outer overlaps two

Agent 61, 2026-12-14. Author-level companion; independent review pending.

## Theorem

For every m>=3 and 1<=k<=m-1, the connected equal-four-row skew diagram
with overlaps (2,k,2) has an unscaled nonnegative integer shift-word
representation of (4m)! Omega(t) at cap

    A=width-1=4m-k-5.

These are all Hessenberg diagrams in this outer-overlap-two family:
the two triple overlaps are at most one precisely when k<=m-1.
The k=1 case belongs to the completed central-singleton theorem. This
paper proves k>=2, combining a direct integer transport for k<=m/2
with an endpoint conductor for k>=m/2. For m=2,k=1, the already known
sharp cap is 3 rather than width-1=2.

This goes beyond both the balanced (1,k,1) theorem and the complete
(x,1,z) theorem. No new original-problem count is claimed. Larger outer
overlaps with general central overlap, unequal rows and genuine triple
overlaps remain open here.

## 1. Sparse central overlap: exact integer transport

Assume m>=40 and 2<=k<=m/2. Thus 7m/2-5<=A<4m. Use the eight-term
cut-lattice expansion from the earlier four-row proofs: W is the uncut
word, X_i has only cut i, Y_j has both cuts except j, and Z has all cuts.
Each term has a shift word U_C and an integral multinomial M_C.
All shifts in these words are at most A.

The following transport is the exact batched refinement already used in
the moderate outer-pair theorem. Splitting a block of width a+b-o into
two blocks of widths a>=b and overlap o, transport K coarse copies by
the successive ceilings

    n <- ceil(n(a+j)/(o+j)),  j=0,...,b-o-1; initially n=K.

It constructs the positive integer affine telescope n U_fine-K U_coarse,
and its normalized count satisfies

    n/M_fine <= rho (K+E)/M_coarse,
    rho=(a)_(r1)(b)_(r2)/(a+b-o)_(r1+r2),
    E<=o/(a-o-1).

Here (a)_r denotes the rising factorial and r1,r2 the two row counts.
Every refinement used below has E<2. The largest possible overlap is
k<=m/2; even in the final equal-row split its error bound is
k/(m-k-1)<=m/(m-2)<2. The other refinements have a larger denominator.

We have M_W>=4m. In fact
M_W=(4m)(4m-1) binom(4m-2,k-1). Every nonempty-cut multiplier is at
least binom(4m,m)>=4^m>=m^4: choose one block factorial argument
between m and 3m, with its complementary factorial arguments summing to
the remainder. The final inequality holds at m=4 and persists.

### First lift

Start with the positive cubic seed

    M_W(t+s)(t+2s)(t+3s)U_W.

Transport M_W copies of W to each X_i, obtaining counts n_i. Set

    h=(2,1,2), c=(8,6,8), b=(4,3,4), e=(3,2,3),
    r_i=h_i M_Xi-c_i n_i.

For either outer refinement, writing t=k/m,

    rho = m(3m-k-2)_3/(4m-k-4)_4
      <= (27/256)(35/34)^4.

Indeed (3-t)^3/(4-t)^4 decreases on [0,1/2], and the denominator
correction is bounded by (1-8/(7m))^(-4), largest at m=40.
The central refinement has

    rho=(2m-2)_2^2/(4m-k-4)_4 <=(79/136)^4.

Since 1+E/M_W<=1+1/(2m), both actual normalized counts satisfy

    n_i/M_Xi<3/25.                                  (1)

The two exact base inequalities are
(27/256)(35/34)^4(81/80)<3/25 and
(79/136)^4(81/80)<3/25. Consequently every r_i is nonnegative.

Apply the integer quadratic lift
L2(r_i)=r_i s^2+C_i ts+Q_i t^2, which has a positive integer expansion
in two allowed shifts, with

    C_i<=2r_i/A+3sqrt(r_i)+4,  Q_i<=r_i/A^2+2.

The positive first-stage expression for i is

    t(t+2s)(t+b_i s)(n_i U_Xi-M_W U_W)+t L2(r_i)U_Xi.

The three coarse kernels sum to
3t^3+17t^2s+22ts^2. Consequently the seed and these coarse terms leave
the exact W residual

    M_W[-(t-s)(t-2s)(t-3s)
        -(t+s)(t+2s)(t+3s)+3t^3+17t^2s+22ts^2]U_W
      = M_W(t^3+17t^2s)U_W.

After summing these, the remaining t^2s coefficient has debts
K_i=e_i M_Xi+C_i+(2+b_i)n_i. By (1), A>=135 and M_Xi>=m^4,

    K_i/M_Xi<19/5  (i=1,3),
    K_2/M_X2<8/3.                                  (2)

The exact upper bounds are
3+4/A+9/(2m^2)+4/m^4+6(3/25) and
2+2/A+3/m^2+4/m^4+5(3/25), respectively.

### Second lift: route two-thirds towards the central Y word

From either outer X_i send floor(2K_i/3) debt to Y_2 and the rest to the
other outer Y word. Split the X_2 debt nearly equally between Y_1,Y_3.
For each debt K_ji, put q=ceil(K_ji/A), r=Aq-K_ji and transport q copies
from X_i to Y_j. The positive expression

    t^2(t+As)(n_ji U_Yj-q U_Xi)
      +1_(r>0)t^2(t+rs)U_Xi

pays A n_ji U_Yj-K_ji U_Xi at t^2s and records its exact t^3 return.
The three relevant normalized transport ratios are bounded by

    outer X -> Y2:    rho<4/25,
    outer X -> outer Y: rho<27/100,
    middle X -> outer Y: rho<13/50.

For the first, the continuous ratio (2-t)^2/(3-t)^3 decreases on
[0,1/2]. The finite bound is
(4/27)(61/60)^2/[(49/50)(99/100)]<4/25.
For the second use
4/[(49/20)(99/40)(5/2)]<27/100.
The third is m^2/[(2m-2)(2m-1)]<=1600/(78*79)<13/50.

All allocation and transport rounding is covered by
v=(1+12m)/m^4. The resulting second-stage loads are at most

    2[(2/3)(19/5)+v](4/25)<1              at Y2,
    [(1/3)(19/5)+v](27/100)+(4/3+v)(13/50)<1 at Y1,Y3.

These exact rational inequalities hold at m=40, after which all the
overhead bounds decrease. Therefore all remaining Y_j coefficients are
nonnegative and may be lifted by ordinary maximal-shift division.

### Final lift: no disjoint refund is needed

The exact final debts are D_j=M_Yj+ceil(M_Yj/A). The remaining X_i
coefficients are M_Xi-Q_i-n_i plus nonnegative returns, and the W
coefficient is M_W-ceil(17M_W/A). They are nonnegative by (1),
Q_i/M_Xi<=2/A^2+2/m^4, and 4m(1-17/A)>1.

Transport each D_j directly from Y_j to Z. The two outer ratios are at
most 13/50. The central ratio is
m^2/[(2m-k)(2m-k+1)]<=4/9. Thus the sum of all actual final counts,
divided by M_Z, is at most

    [1+1/A+3/m^4][2(13/50)+4/9] <49/50.              (3)

Again it suffices to check m=40,A=135. The remaining Z coefficient is
strictly positive. This finishes an explicit nonnegative integer
decomposition for all m>=40 and k<=m/2, in the original normalization.

## 2. Dense central overlap: twelve large roots

Assume m>=60 and ceil(m/2)<=k<=m-1. Set q=m-k, so 1<=q<=m/2 and
A=3m+q-5>=175. Cancel H_m H_k H_2^2 from
P=(4m)!Omega_hom/t, obtaining an integral degree-d quotient B, where

    d=2m+q-1, n=d-3=2m+q-4,
    N0=(4m)!/(m!)^4, mu=(m-1)!^3/(k-1)!.

Let L[a,b]=product_{h=a}^b(w+(A-h)/h) and define

    L=L[2,m-1], H=L[m,2m-3], J=L[2m+q-2,A],
    S=L[k,m-1], T=L[m,m+q-1], V=L[2m-2,2m+q-3],
    F=L^2S, G=LHS, C=L^2T, D=H^2S, E=LHV, I=HJV.

Every word is monic of degree n. Put

    alpha=m^2/[(2m-2)(2m-1)], beta=m^2/[(m+q)(m+q+1)],
    gamma=alpha^2,
    delta=m^3/[(2m+q-2)(2m+q-1)(2m+q)],
    epsilon=m^4/[(A+1)(A+2)(A+3)(A+4)].

The exact normalized determinant is

    B(A,w-1)/(N0 mu)
      =A^3F+A^2(w-a)(2alpha G+beta C)
       +A(w-a)^2 gamma D+2A(w-a)(2w-b)delta E
       +(w-a)(2w-b)(3w-c)epsilon I,                  (4)

where a=A+1,b=A+2,c=A+3. Ordered shifts give F>=C, C>=G, G>=D,E,I,
and E>=I. For C>=G, cancel their common L and compare
[2,m+q-1] with [k,2m-3], which is translated by k-2.

The first twelve fine shifts are 2,...,13 and all coarse roots are at
most 6. With h(A)=6^12/product_{i=2}^{13}(A/i-1), exact coefficient
comparison at A=175 gives

    G<=[h(A)+w/(2A)]C,          A h(A)<1/100.         (5)

The twelve inequalities are checked with the integer coefficient vector
product_{i=2}^{13}((175-i)+iw). Their normalized left sides increase
with A, while Ah(A) decreases, so they prove the entire tail.

The constant kernel of (4) is at least

    A^2(A-a beta)F-KG, K=2A^2a alpha+abc epsilon.

Since q>=1, beta<=m^2/[(m+1)(m+2)]. Hence
A-a beta>=7 for m>=60: the remaining numerator condition is
m^2-27m-22>=0, whose translated polynomial at m=60 has positive
coefficients. Also alpha<13/50, epsilon<1/60 and K<(11/20)A^3.

For the linear kernel, the same sign split as in the earlier balanced
middle-overlap proof gives the lower bound (2/5)A^2C. Explicitly,

    delta/beta <= (18/125)(61/60)/[(59/60)(119/120)]<151/1000,
    beta>=40/91, alpha>=1/4,

and the exact bound

    [1-(6+8/175)(151/1000)](40/91)
       +1/2-2(176/175)(13/50)^2 >2/5.

If the coefficient of G is positive, simply use beta C>=40C/91;
otherwise replace G by C with the appropriate negative sign. The
quadratic kernel besides A gamma D is nonnegative, because

    epsilon/delta <=(60/176)(150/207)^3<1/5,
    (11+18/175)/5<4.

The cubic kernel is positive. Paying KG with (5) now yields

    B(A,w-1)/(N0 mu)
      >=A^2F+(1/8)A^2wC+A gamma w^2D+6epsilon w^3I.  (6)

Indeed the constant charge is below (11/2000)A^2C, while the linear
charge is at most (11/40)A^2C; 2/5-11/40=1/8.

All roots of F are at least one, C,D are monic, and gamma>=1/16. Thus
every non-top endpoint coefficient is at least
N0 mu/(16 A^(d-1)), while the top coefficient is nonnegative.
The standard signed Euclidean conductor applies when this bound is at
least d(A-1).

For each 60<=m<100 the exact mass checker verifies that inequality at
k=ceil(m/2). This is the worst central overlap: decreasing k by one
multiplies mu by k-1<=m, but increases both A and d by one and grows
A^(d-1) by more than A>m. For m>=100 the already proved mass lemma in
the mixed central-singleton theorem is stronger: at x=1,z=ceil(m/2)
it has the same N0 mu, but A and d are both two larger and the conductor
factor is 100 rather than 16. Its 1,900 exact corner inequalities and
analytic infinite tail therefore supply the required bound directly.
This comparison reuses that theorem rather than rerunning its search.

## 3. Exact bounded certificates and scope

[OuterTwoCentral61.py](../sims/OuterTwoCentral61.py) and
[GeneralHessenberg61.py](../sims/GeneralHessenberg61.py) provide the exact
reproduction. The general helper cancels the literal common word and
constructs the eight cut terms, checking every degree and integer
factorial multiplier. The independent literal determinant uses the
actual row endpoints and all 24 permutations.

- For 4<=m<40, 2<=k<=m/2, the positive transport passes 330 instances;
  the remaining 12 pass exact signed carry.
- For 3<=m<60, ceil(m/2)<=k<=m-1, all 869 instances pass signed carry.
- The 40 intermediate dense mass inequalities pass.
- Thirty larger diagnostic shapes pass; twelve of them check 2,879
  endpoint coordinates directly, and eighteen reproduce the sparse
  transport identity against the literal determinant.
- There are 2,458 literal determinant evaluations in total. The exact
  carry/transport identities and analytic bounds establish the theorem;
  evaluations at two parameter values are supplementary diagnostics.

Reattach H_m H_k H_2^2 and the initial t. The exact original normalization
is retained throughout. With the earlier k=1 theorem, this settles all
equal-four-row Hessenberg shapes with both outer overlaps two. The
proof and its dependencies await independent review; there is no change
to the original-conjecture solution count.
