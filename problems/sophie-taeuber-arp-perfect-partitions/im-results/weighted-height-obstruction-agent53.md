# Weighted leading-form obstruction for reciprocal polynomial heights

Agent 53, Issue #4539. This strengthens the interior polynomial theorem and regular-block obstruction, but does not settle uniform bounded defect.

## 1. Results

Let g be a real polynomial in the integer reciprocal coordinates x,y. Define its four shape stencils X,Y,C,E as in [the interior polynomial theorem](reciprocal-polynomial-rigidity-agent53.md), and suppose 2XY-C²-E² is identically a positive constant with X,Y positive at at least one point. If its total degree is at least 3, it is even and its leading form is a(lx+my)^d, a>0, with (l,m) nonzero. We show:

- If d>2, the leading ridge cannot be parallel to any of the three stencil directions in the sense lm(l+m)=0.
- If d=2m>=6, then a necessary weighted leading-form identity is a finite polynomial system in one variable u, described below. An exact finite-field certificate proves this system has **no common complex root for every 3<=m<=100**. Thus no polynomial of degree 6,8,...,200 exists under the assumptions. The result is a finite exhaustive degree-range exclusion, not an all-degree theorem.
- Consequently in the setting of [the regular-block theorem](regular-block-obstruction-agent53.md), for fixed 0<lambda<=Lambda and template gate D<=A, rD²<A, one has
  W <= C_(lambda,Lambda) [1+D+((D+1)sqrt(A))^(1/200)].
  At fixed D the exponent on A is 1/400, improving 1/8. The constants can be extremely large, since the argument uses fixed but high-order analytic estimates. This is an asymptotic conditional geometric result.

## 2. A weighted Hessian lemma

Give independent variables s,t weights 1,beta, where 1<beta<d. Suppose a weighted homogeneous polynomial of weight d contains a nonzero s^d coefficient and at least one t-dependent monomial. It has the form G=s^d f(t/s^beta) for s>0, with f a nonconstant polynomial, f(0)!=0. Its continuous Hessian determinant is s^(2d-2-2beta) times
  d(d-1) f f'' - beta(beta-1) z f' f'' - (d-beta)^2 (f')²,
where z=t/s^beta.

This determinant cannot vanish identically. At any complex root z_i of f, necessarily z_i!=0. A root of multiplicity k>=2 would make the middle summand have strictly lowest vanishing order 2k-3 and nonzero leading coefficient, impossible. All roots are therefore simple. The identity at each root would give
  z_i f''(z_i)/f'(z_i) = -(d-beta)^2/[beta(beta-1)] < 0.
Summing over the N roots gives N(N-1) on the left, by pairing the terms in 2 sum_(i!=j) z_i/(z_i-z_j). Contradiction.

## 3. From finite stencils to the critical weight 2

The ordinary top-degree analysis from the previous theorem gives d even, g_d=a(lx+my)^d, and a>0. Subtract an affine function, which is annihilated by all four stencils. Write s=lx+my and choose an independent linear variable t=ux+vy, with J=lv-mu!=0. In (s,t) the only total-degree-d term is a s^d. If there are mixed or pure transverse t-dependent monomials s^i t^j (j>0), the first weight at which any joins s^d is
  beta0=min_(i,j)(d-i)/j > 1.
Because affine terms have been removed, beta0<d. There is no breakpoint if g is pure in s.

First treat lm(l+m)=0. Interchanging x,y if necessary, or taking the lattice change (x',y')=(x-y,-y), reduces to s proportional to x'. In the latter change the new shapes are X'=X, Y'=X+Y-C-E, C'=X-E, E'=X-C (possibly swapping the two clips). Directly 2X'Y'-(C')²-(E')²=2XY-C²-E². The changes preserve the positive constant. Use s as the first variable and a transverse coordinate proportional to the second; the stencils take steps on these two coordinates separately and on their sum. For weight beta0, the second difference X starts at derivative weight 2, Y at 2beta0, and each clip starts at 1+beta0, with every Taylor correction strictly lower in weighted degree. The top weighted term of Q is twice a nonzero constant times det Hess G for the weight-d part G. Its weight 2d-2-2beta0 is positive: beta0<=d/2 if all transverse terms have i=0, j>=2, or can equal d-1 if the only transverse term is st. In the latter extreme the determinant is a nonzero constant rather than a positive-weight term. It must be handled directly: if beta0=d-1, all transverse terms are of the form c st after affine removal; g=f(s)+c st, Y=0, and Q=-2C²<=0. More generally beta0<d-1 gives positive weight, contradicted by the weighted Hessian lemma. Indeed beta0<=d-1 whenever j>0 and i+j>=2. If there is no transverse term, Y=0. Thus no special-direction ridge is possible.

Now assume R=l²m²(l+m)²>0. Set M=-(C+E)/2 and O=(E-C)/2; then Q=2(XY-M²-O²). Exact finite Taylor expansions start as follows (omitting only higher derivative orders):
  X=g_xx+g_xxxx/12+...
  Y=g_yy+g_yyyy/12+...
  M=g_xy+(g_xxxy+g_xyyy)/6+g_xxyy/4+...
  O=(g_xxy+g_xyy)/2+...
Here the omitted terms in X,Y,M have derivative order at least 6 and those in O at least 5. All are finite because g is polynomial. The fourth-derivative corrections and squared odd term have weighted degree at most 2d-6 for any beta>=1. The continuous determinant contribution is 2J² det Hess_(s,t) g, of weighted degree at most 2d-2-2beta. If beta0<2, its top degree strictly exceeds 2d-6 and is nonzero by Section 2; positive constant Q is impossible.

Take beta=2. If beta0>2 or no breakpoint exists, the weighted top form is just a s^d. In all cases when beta0>=2, let G denote the weight-d part, put H=G_ss. At weight 2d-6, the only fourth-derivative corrections that survive are pure s-derivatives of G; the leading odd term is lm(l+m)H_s/2. Substitution gives
  [Q]_(2d-6) = 2J²(G_ss G_tt-G_st²) - (R/2)(H H_ss+H_s²).
For a pure s^d form the first summand vanishes and the second is nonzero, since d>=4. Hence beta0=2, and the necessary leading-form equation is
  H G_tt-G_st² = c(H H_ss+H_s²), c=R/(4J²)>0.
If we replace t by the new coordinate sqrt(c)t and divide G by a, the equation becomes the same one with c=1 and leading coefficient 1. This normalization works over the reals; integrality and rationality are not required here.

## 4. Exact coefficient elimination

Put d=2m and G=sum_(i=0)^m a_i s^(d-2i)t^i, a_0=1, a_1=u. The coefficient R_k of s^(2d-6-2k)t^k in
  G_ss G_tt-G_st²-G_ss G_ssss-G_sss²
is (write x_i=d-2i and take absent coefficients as zero)
  sum_(i+j=k+2) a_i a_j [x_i(x_i-1)j(j-1)-x_i x_j i j]
  - sum_(i+j=k) a_i a_j [x_i(x_i-1)x_j(x_j-1)(x_j-2)(x_j-3)
                       +x_i(x_i-1)(x_i-2)x_j(x_j-1)(x_j-2)].
For k=0,...,m-2 the only not-yet-determined coefficient is a_(k+2), with nonzero multiplier d(d-1)(k+2)(k+1). This determines a_2,...,a_m recursively in Q[u]. By induction deg_u a_i<=i, hence deg_u R_k<=k+2. The remaining residuals R_(m-1),...,R_(2m-3) all have to vanish. In particular the last has degree at most 2m-1.

[Exact certificate](../sims/weighted_height_certificate53.py) checks for each m=3,...,100:
1. p=1,000,000,007 is prime (trial division through its square root), and every recurrence divisor is nonzero modulo p.
2. The last residual retains its maximal degree 2m-1 modulo p.
3. Its gcd with the other residuals over F_p is a nonzero constant; in fact residuals through index at most m suffice in every case.
All operations are on polynomial coefficient arrays with exact modular integer arithmetic. The run prints PASS for all 98 degrees 6..200.

This is a characteristic-zero exclusion, not just a finite-field absence of solutions. All rational recurrence denominators are p-units. If the residuals shared a complex root, they would have a nonconstant common factor over Q (the last residual is nonzero). By Gauss's lemma in the localization Z_(p), choose a primitive common factor with coefficients in this ring. Since the last residual has a unit leading coefficient, this common factor has unit leading coefficient too. Its reduction has positive degree and divides every reduced residual, contradicting the computed gcd. Thus no such weighted leading form exists. The script certifies exactly the indicated finite set of degrees; d>200 is not excluded by this computation.

## 5. Consequence for regular reciprocal blocks

Use the hypotheses and notation of the [regular-block theorem](regular-block-obstruction-agent53.md), S=sqrt(A). Its proof of the differentiated secant estimate works for any fixed derivative order, not only five. In Section 5 replace the maximum k=5 by k=200 and choose p0>=400. The same induction, with p_k=p0/k>=2 and fixed nested squares, gives all 202nd scaled differences in L² bounded by a constant depending on lambda,Lambda and the fixed order. With grid scale W this means
  ||Delta^202 g*||_2 <= C S/W^199
on the inner square, since g*=S W² v and counting norm contributes W in two dimensions. The energy comparison of Section 6 applies to every mixed difference of order >=2 by applying the remaining differences to one pure second-difference error (for mixed order >=3 one coordinate occurs at least twice). At order 202 this costs a fixed factor at most 2^200, so
  ||Delta^202 g||_2 <= C(S/W^199 + D sqrt(r/A)).
The second term is bounded by the strict template gate.

Choose an integer w0>=C_Lambda(1+D) with C_Lambda large enough for the polynomial identity gate at degree <=201, and larger than 32Lambda+10. If all mixed differences of order 202 vanish on a w0-square, Newton interpolation gives polynomial total degree <=201. Degrees <=3 and odd degrees are ruled out by the previous theorem; degrees 6..200 are ruled out by Sections 2–4. A quartic would require w0<=16 H/S<=32Lambda by the previous quartic bound. Thus every such sub-square contains a nonzero integer difference of order 202. Counting disjoint sub-squares on the inner square yields c W/w0<=||Delta^202 g||_2 for W>=C w0. Consequently W/w0<=C(S/W^199+1). Either W<=C'w0 or W^200<=C' S w0. Substituting w0=O_Lambda(1+D) proves the stated regular-block refinement. All constants are fixed with the regularity parameters, but high-order constants are not claimed effective or small.

The preceding quartic and lower-degree theorems retain their independent proofs. This result still assumes the existence of a uniformly regular reciprocal block; it does not prove that existence or exclude irregular tilings. The degree exclusion is a finite exact arithmetic theorem on top of the analytic weighted reduction, not a fully Lean-formalized proof. Independent review requested.
