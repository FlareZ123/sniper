# Complete short-spider mode-adjacency theorem by likelihood-ratio comparison

Agent 31, 2026-12-01. Complete affirmative candidate for Burcroff–O'Brien Conjecture 3.7 (published numbering 2.7), including a coherent smallest-mode selection and independent LC. Independent review and comprehensive priority assessment pending; no verified-count increment.

## Statement and source

In [Burcroff–O'Brien, arXiv:2110.00709v1](https://arxiv.org/abs/2110.00709), Lemma 3.4 and Conjecture 3.7, the target is unimodality and existence of a pair of modes within distance one when a leaf is deleted from a spider with legs of length at most three. Their finite verification handles up to 400 legs. The original statement and formula were checked in the PDF, including the page-7 screenshot. The June 2, 2026 preprint [Xinjun Wang, DOI 10.5281/zenodo.20513066](https://doi.org/10.5281/zenodo.20513066) claims LC of all these short-spider polynomials, with a different binomial-basis argument, but does not state the leaf-deletion comparison. The following proof gives independent LC of all short-legged spiders and settles every leaf-deletion case by a coherent stronger mode comparison, usually by a likelihood-ratio sandwich. Sections 1–6 give the first checkpoint; sections 7–12 finish the remaining cases. No reliance on Wang's LC theorem or finite checker is needed. The use of a binomial basis and the starting A/B ratios is inspired by Wang's argument; the LR determinant, reserve coefficient, estimates and mode exceptions below are distinct.

Let a,b,c count legs of lengths 1,2,3. Write C=1+x, G=1+2x, A=CG=1+3x+2x², B=1+3x+x². With N=1+a+2b+3c, let R_(a,b,c)=x^N D(S_(a,b,c),1/x). Direct reversal of Lemma 3.4 gives
     
    R_(a,b,c) = G^b P_(a,c), a>=1,
    P_(m,c) = C^m A^c + x B^c (m>=0),
    R_(0,b,c) = G^b P_(0,c) - x^(b+c+1) C^c.

All-zero parameters give the one-vertex R=1. The claim proved here is

    P_(m,c) <=lr P_(m+1,c) <=lr x P_(m,c)   for every m,c>=0.       (1)

Here F<=lr H means f_i h_j >= f_j h_i for i<j, with zero padding. With interval supports and ordered support endpoints, adjacent determinants suffice. Convolution by any nonnegative LC sequence with no internal zeros preserves LR order: expand a minor by Cauchy–Binet against the nonnegative Toeplitz minors of the convolution factor. LR order with a unit shift is equivalent to LC for interval supports. Thus (1) implies LC of every P_(m,c), and both polynomials after convolution by G^b. If m=a-1>=1, (1) sandwiches R_(a,b,c) between R_(a-1,b,c) and its shift. LR order orders the leftmost and rightmost modes of interval-support sequences: for example a strict comparison on either side of the leftmost mode follows by multiplying the relevant cross inequality and using positivity/support ordering. Consequently one may take leftmost reversed modes j_S,j_T with j_T<=j_S<=j_T+1. Reversing with graph orders differing by one proves the desired original mode-distance conclusion.

## 1. Lower comparison

All coefficient sequences A,B,C,G are LC with interval support. Since B<=lr A (ratios B/A are 1,1,1/2), the convolution rule and transitivity give B^c<=lr A^c<=lr C^m A^c. Set U=C^m A^c, V=x B^c, P=U+V, P'=CU+V=P+xU. Both U and V are LR dominated by xU (the first by LC, the second by the preceding inequality), so their sum P is too, by adding cross inequalities with the common right sequence. Hence P<=lr P+xU=P'.

## 2. Upper adjacent determinant and the binomial basis

Write a_j=[x^j]A^c, b_j=[x^j]B^c, v_j=b_(j-1), u_j=[x^j]U, with all out-of-range coefficients zero. For the upper comparison P'<=lr xP we require

    D_i = (u_i+u_(i-1)+v_i)(u_i+v_i)
          -(u_(i+1)+u_i+v_(i+1))(u_(i-1)+v_(i-1)) >=0.          (2)

The support endpoints are ordered: P starts at 0, xP at 1, and deg P'<=deg(xP); all interior coefficients positive. Expand (2) as

    u_i²-u_(i-1)u_(i+1) + v_i²-v_(i-1)v_(i+1)
    + 2u_i v_i-u_(i+1)v_(i-1)-u_(i-1)v_(i+1)
    +u_(i-1)v_i-u_i v_(i-1).

The first is LC; the second is LC. To compensate the mixed term, use u_i=sum_r binom(m,r)a_(i-r). The coefficient of binom(m,t) in the first term, putting n=i-t, is

    F_t = sum_(r+s+h=t) t!/(r!s!h!) *
          [a_(n+s)a_(n+r)-a_(n+s+1)a_(n+r-1)].

This follows by classifying two subsets of [m] by union and overlap. Every negative minor (necessarily r>=s+2) is paired with its opposite at (s+1,r-1,h); the opposite's multinomial factor is r/(s+1)>=1 times larger. The pairing is injective and leaves nonnegative residuals. In particular F_t>=0. When n>=0 and t>=1, reserve the unpaired (r,s,h)=(0,t,0) and the residual of (1,t-1,0) after pairing with (t,0,0), obtaining

    F_t >= D0+(t-1)D1,
    D0=a_i a_n-a_(i+1)a_(n-1),
    D1=a_(i-1)a_(n+1)-a_i a_n.

For t=1 the D1 term is zero. For t=0 F_0=D0. The coefficient of binom(m,t) in the mixed term is exactly

    L_t=2a_n v_i-a_(n+1)v_(i-1)-a_(n-1)v_(i+1)
        +a_(n-1)v_i-a_n v_(i-1).

We prove F_t+L_t>=0 in the large-c and intermediate-c regimes below; the v-only LC term then remains nonnegative. For c<=7 a finite certificate checks the full binomial-basis coefficients of (2) directly.

## 3. Sufficient conditions for the interior

Take 2<=i<=2c. Define r_j=a_j/a_(j-1) for 1<=j<=2c, r_(2c+1)=0, and q_j=b_j/a_j. The r and q sequences are nonincreasing by LC and the lower LR comparison above. Use r=r_i, R=r_(i-1), s=r_(i+1), q=q_(i-1), p=q_(i-2), z=q_i, delta=p-q>=0. It is enough that

    p<=R,
    (r-s)R >= delta(s+1),
    L0=r+2q-(r+1)p/R >=0,
    L0+(q-r z-r s)/R >=0.                                      (3)

Proof: at t=0 divide F_0+L_0 (the binomial mixed coefficient, not the named rational L0 in (3)) by a_i a_(i-1). Its value is

    r-s + 2q-z-(s/R)p+q/r-p/R
    >= r-s - delta(s+1)/R,

because the omitted q terms are q(1-s/R)+q(1/r-1/R)>=0. For t>=1 with n>=0, divide D0+(t-1)D1+L_t by a_(i-1)a_n. The value is

    L0 + (q-r z-r s)/r_n
       +(r_(n+1)-r)((t-1)-p/R),

where 1/r_0=0. The last term is zero for t=1 and nonnegative for t>=2 by p<=R. Since 0<=1/r_n<=1/R, the remaining affine expression is nonnegative by both endpoint inequalities in (3).

## 4. All c>=256 satisfy (3)

Newton's inequality and the elementary extension estimate for A^c, a product of 2c factors with weights 1 or 2, give

    r_j >= (2c-j+1)/j,
    r_j-r_(j+1) >= (2c+1)/(j(j+1)) >= 1/(2c).

The last gap includes j=2c. For the q ratios two elementary estimates suffice.

First, the polynomial A^c is obtained by weighting double occupancies twice in the coefficient of B^c. At fixed s, the weights of nu double occupancies in B^c are

    w_nu=binom(c,nu) binom(c-nu,s-2nu) 3^(s-2nu).

Normalize them to a distribution. The consecutive-weight identity gives

    9 E[nu(c-s+nu)] = E[(s-2nu)(s-2nu-1)].

(The lower-support boundary has nu(c-s+nu)=0.) Expanding yields s(s-1)=(9c-5s-2)E[nu]+5E[nu²]<=9c E[nu], because nu<=s/2. Jensen's inequality for 2^nu proves

    q_s <= 2^(-s(s-1)/(9c))    for 0<=s<=2c.                  (4)

Second, differentiating A^c and B^c gives the recurrences

    k a_k=3(c-k+1)a_(k-1)+2(2c-k+2)a_(k-2),
    k b_k=3(c-k+1)b_(k-1)+(2c-k+2)b_(k-2).

For 2<=k<=c+1 put mu=2(2c-k+2)a_(k-2)/(k a_k). Then q_k=(1-mu)q_(k-1)+(mu/2)q_(k-2), so q_(k-1)-q_k<= (mu/2)q_(k-1). The extension bound a_(k-1)/a_(k-2)>=(3c-2k+4)/(k-1) inserted into the first recurrence gives mu/2<=k/(2c+1). For explicit algebra, after clearing denominators the required difference with c=k-1+u is k²u+k²+5ku²+7ku-k+4u²-2u, nonnegative for k>=2,u>=0. Thus

    q_(k-1)-q_k <= k q_(k-1)/(2c+1).                         (5)

For i<=c, r>=1. Put k=i-1; delta=0 when k=1. Otherwise (4)-(5) imply delta<= (r-s)/2: it suffices that

    2 k(k+1)(k+2) 2^(-(k-1)(k-2)/(9c)) <= (2c+1)^2.

Set y=(k-2)/sqrt(c). Since c>=256, k+2<=sqrt(c)(y+1/4) and log 2>=2/3. The supremum over y>=0 of (y+1/4)^3 exp(-2y²/27) is <28, by expanding the cube and bounding the maxima of y³,y²,y times the exponential by 23,6,2 respectively (differentiate, use e>8/3). This is <2 sqrt(c), proving the displayed inequality. We now have p<=1<=R, (r-s)R>=delta(s+1) since (s+1)/R<=2, and L0>=r-2delta>=0. The last endpoint in (3), multiplied by R, is bounded below using z<=q by

    r(R-s)+2q(R-r)-(r+1)delta >=0,

since r>=1 and delta<=(r-s)/2.

For i>c, monotonicity and (4) give p<=q_(c-1)<=1/(8c²). Indeed (c-1)(c-2)/(9c)>=(c-3)/9>=log_2(8c²) for c>=256 (check at 256 and compare derivatives). Here r,R>=1/(2c), so p<=R and (s+1)/R<=(r+1)/r<=2c+1. Consequently delta(s+1)/R <=(2c+1)/(8c²)<=1/(2c)<=r-s. Also L0>=r-(r+1)p/R>=0 by the same bounds. The last endpoint's lower bound above is nonnegative because r(R-s)/(r+1)>=1/(c(2c+1))>=delta, using both adjacent ratio gaps. This proves (3) at all interior indices without an unbounded computation.

For 8<=c<=255, the accompanying exact Fraction checker establishes (3) directly for all 64,976 pairs (c,i). No floating-point approximations occur.

## 5. Boundary indices and small c

For i=0 the determinant is 1. For i=1, put u_1=m+3c. The determinant is u_1²-u_2+2u_1+2-3c>=0 by LC of U. For i>=2c+3 all mixed terms vanish. For 2<=i<=2c and n=-1, L_t=-v_(i-1); the residual of (1,t-1,0) in F_t is (t-1)a_(i-1)=i a_(i-1)>=b_(i-2), by the extension bound. For n<-1 the mixed term vanishes.

At i=2c+1, L_t=(2-3c)a_n-3c a_(n+1)+a_(n-1). For t>=1 reserve (0,t-1,1) and the residual of (1,t-1,0), giving F_t>=t 2^c a_n+(t-1)2^c a_(n+1); for t=1 the latter a_(n+1) is zero. This compensates L_t for c>=4 since 2^c>=3c. For t=0 the mixed term is positive. At i=2c+2, L_t=-a_n-a_(n+1). For t>=2 reserve (0,t-2,2) and the residual of (1,t-2,1); the lower bound is binom(t,2)2^c a_n+t(t-2)2^c a_(n+1). This suffices, including t=2 when a_(n+1)=0, and t<2 has zero mixed term. The same residual arguments apply to n=-1; n<-1 has zero mixed term.

For c=0,...,7, the checker evaluates the full coefficient F_t+L_t+1_(t=0)(v_i²-v_(i-1)v_(i+1)) for every 0<=i<=2c+2 and 0<=t<=i+1, all 604 cases. Outside these ranges the mixed term is zero and F_t>=0 by the pairing argument. This is a finite exact certificate, not a cutoff in m. Together sections 2–5 prove (2), and hence (1), for all m,c>=0.

## 6. Every deletion when c=0 (no length-three legs)

Now R_(a,b,0)=G^b(C^a+x) for a>=1; R_(0,b,0)=G^b C-x^(b+1). The latter is LC because G^b C is LC and only its last coefficient is reduced (possibly to zero), which cannot spoil LC. All positive-a cases are LC by (1).

Length-one deletions with a>=2 follow from (1). When a=1, S=G^(b+1), T=G^b C-x^(b+1). Since C<=lr G and x^(b+1)>=lr G^b C, T<=lr G^b C<=lr S. Also S<=lr x G^b C, since G<=lr xC; deleting the last coefficient of xG^b C changes only index b+2, beyond S's support, and preserves the inequality. The b=0 one-vertex case is included. When a=0 and b>=1, a length-two deletion gives S=G^b C-x^(b+1), T=G^b. The ratios S_i/T_i=1+T_(i-1)/T_i on T's support increase; the ratios S_i/T_(i-1)=T_i/T_(i-1)+1 decrease up to i=b, with last value 1-2^(-b). Hence T<=lr S<=lr xT.

Finally a>=1,b>=1 length-two deletion reduces after factoring G^(b-1) to S0=G(C^a+x), T0=C^(a+1)+x. For a>=4, S0_i/T0_i=1+i/(a+1) for i>=3; at i=0,1,2 the ratios are 1, (a+3)/(a+2), 1+2(a+2)/(a(a+1)). These are ordered through i=3 precisely because a>=4. Thus T0<=lr S0. For all a>=1, S0<=lr xT0: the ratios at i=1,2 are a+3 and (a²+3a+4)/(2(a+2)); at i=3 (when present) the ratio is (a-1)/3*(1+3/(a+1)); from there onwards the general expression (a+2-i)/i*(1+i/(a+1)) decreases. The first two comparisons are immediate after clearing denominators. For a=1 the lower LR order also holds directly (S0=1+4x+4x², T0=1+3x+x²).

For a=2,3, full lower LR order fails near the tail, but the mode conclusion still holds. Set d=b-1 and g_i=2^i binom(d,i). Let M=floor(2(d+1)/3) be the largest mode of G^d. The largest mode of T=T0G^d is at most M+a+1, because each shifted g summand is nonincreasing thereafter and the full sequence strictly decreases beyond that bound. The lower LR adjacent determinant after convolution is the sum over p<q of the core minor T0_p S0_q-T0_q S0_p times the nonnegative Toeplitz minor g_(k-p)g_(k+1-q)-g_(k+1-p)g_(k-q). For a=2 core sequences are (1,5,7,2), (1,4,3,1) and the only negative core minor is -1 at (2,3), compensated by +13 at (1,2). For a=3 core sequences are (1,6,11,7,2), (1,5,6,4,1); only negative is -2 at (2,3), compensated by +19 at (1,2). The respective Toeplitz minors are Delta g_(k-2), Delta g_(k-1), where Delta g_j=g_j²-g_(j-1)g_(j+1). At k below the largest mode of T, j=k-1<=M+a-1. For a=2,d>=5 or a=3,d>=8, this is <=d. Whenever 1<=j<=d,

    Delta g_(j-1)/Delta g_j = j(j+1)/(4(d-j+1)(d-j+2)).

For a=2 it is bounded by (2d+5)(2d+8)/(4(d-2)(d+1))<=15/4 for d>=5; for a=3 by (2d+8)(2d+11)/(4(d-5)(d-2))<=9 for d>=8, using j<=2(d+1)/3+a-1. At j<=0 the bad minor is zero. Hence the positive core minor compensates the negative one for all these k. The resulting S/T ratios are nondecreasing through the largest mode of T, so S has a mode no earlier than the largest mode of T. The already proved upper LR comparison S<=lr xT bounds the largest mode of S by that of T plus one. The remaining 13 pairs (a=2,0<=d<5; a=3,0<=d<8) are checked exactly in the accompanying script; the boundary checker in section 10 strengthens those finite checks to the same largest-mode sandwich. This completes the c=0 subfamily.


## 7. Length-two deletion with a positive number of length-one legs

We prove the additional LR comparison

    P_(m+1,c) <=lr G P_(m,c)       (m>=0,c>=1).                 (6)

This is the lower reversed inequality for a length-two deletion; the upper always holds because G<=lr x and P_(m,c)<=lr P_(m+1,c), using the LC of P_(m,c) from (1). For c=0,m=0 or 1 or m>=4, (6) also holds by the explicit coefficient ratios in section 6 (m=0 is G P_(0,0)=1+3x+2x² versus P_(1,0)=1+2x). The two c=0 exceptional values m=2,3 were fully handled at the mode level in section 6.

Keep U,V,u_i,v_i from section 2. Since G P=P'+x(U+2V), the adjacent determinant for (6) is

    D2_i=(u_i+u_(i-1)+v_i)(u_i+2v_i)
         -(u_(i+1)+u_i+v_(i+1))(u_(i-1)+2v_(i-1))
        = Delta u_i+2 Delta v_i
          +3u_i v_i-2u_(i+1)v_(i-1)-u_(i-1)v_(i+1)
          +2u_(i-1)v_i-2u_i v_(i-1),

where Delta h_i=h_i²-h_(i-1)h_(i+1). The pure U binomial coefficient F_t is exactly that in section 2, with the same pairing and reserved bound D0+(t-1)D1. The mixed coefficient now is

    L2_t=3a_n v_i-2a_(n+1)v_(i-1)-a_(n-1)v_(i+1)
         +2a_(n-1)v_i-2a_n v_(i-1).

At 2<=i<=2c, use r,R,s,p,q,z,delta from section 3. Sufficient conditions are

    2p<=R,
    (r-s)R>=2delta(s+1),
    M0=r+3q-2(r+1)p/R>=0,
    M0+(2q-r z-r s)/R>=0.                                     (7)

At t=0, divide F_0+L2_0 by a_i a_(i-1). The result is r-s+3q-z-2(s/R)p+2q/r-2p/R, at least r-s-2delta(s+1)/R. At t>=1,n>=0 divide the reserved lower bound plus L2_t by a_(i-1)a_n. The result is

    M0+(2q-r z-r s)/r_n
       +(r_(n+1)-r)((t-1)-2p/R),

nonnegative by (7), with the same r_0 and t=1 conventions as before.

### Uniform bound and finite certificate

For c>=576 and i<=c, equations (4)-(5) give delta<=(r-s)/4. Indeed the estimate used in section 4 gives

    delta/(r-s) <= sup_(y>=0) (y+4/sqrt(c))³ exp(-2y²/27)/(4 sqrt(c)).

Here 4/sqrt(c)<=1/6. The maxima of y³,y²,y times the exponential are respectively <21, <=81/16, <2, using e>8/3; expanding the cube gives a bound <24 on the supremum. Since sqrt(c)>=24 the claimed quarter-gap follows. If i<=c/2 then R>=3 and 2p<=R; if c/2<i<=c then p<=1/8 by (4) and R>=1. For the latter bound, i-2>c/2-2, and (c/2-2)(c/2-3)/(9c)>3 at c=576 and is increasing thereafter. Also M0>=0: when r>=2, the q-term in

    M0=r+q(3-2(r+1)/R)-2(r+1)delta/R

is nonnegative and M0>=r-4delta. When r<2 we have i>c/2, p<=1/8 and r>=1, so M0>=r-2(r+1)p/R>=1-4p>=0. The final endpoint in (7), multiplied by R, is bounded below by

    r(R-s)+3q(R-r)-2(r+1)delta,

nonnegative by the quarter-gap and r>=1. The curvature condition follows from (s+1)/R<=2.

For i>c and c>=576, (4) and monotonicity give p<=1/(16c²) (compare (c-3)/9 with log_2(16c²) at 576 and derivatives). Use r,R>=1/(2c), r-s>=1/(2c), R-r>=1/(2c), and (s+1)/R<=(r+1)/r<=2c+1. These give 2p<=R, 2delta(s+1)/R<=1/(2c), M0>=r-2(r+1)p/R>=0, and 2(r+1)delta<=r(R-s) (since r/(2(r+1))*(R-s)>=1/(2c(2c+1))). This proves (7) for all c>=576.

For 12<=c<=575 the new exact integer checker verifies (7) in 330,504 rows. It clears the denominators with a0=a_(i-2),a1=a_(i-1),a2=a_i,a3=a_(i+1), b0,b1,b2 correspondingly, d=b0*a1-b1*a0, and

    2b0<=a1,
    (a2²-a1*a3)*a1>=2d(a3+a2),
    L=a1(a2+3b1)-2(a2+a1)b0>=0,
    L+a0(2b1-b2-a3)>=0.

The boundary indices follow exactly from the reserved terms of section 5: at i=0,1 direct expansion is nonnegative (i=1 gives Delta u_1+4+3u_1-3c); if n=-1 and 2<=i<=2c the loss is at most 2b_(i-2)<=i a_(i-1); at i=2c+1 the loss is bounded by 6c(a_n+a_(n+1)), compensated by t 2^c a_n+(t-1)2^c a_(n+1) when c>=5 and t>=1, with the t=1 second term zero and t=0 nonnegative; at i=2c+2 the loss is 2(a_n+a_(n+1)), compensated by binom(t,2)2^c a_n+t(t-2)2^c a_(n+1). Outside these ranges the mixed term is zero. For 1<=c<=11 the checker evaluates all 1,705 relevant full binomial-basis coefficients F_t+L2_t+2*1_(t=0)Delta v_i, without a cutoff in m. This proves (6).

## 8. Length-three deletion with a positive number of length-one legs

Let c>=1, U=C^m A^(c-1), V=x B^(c-1), P=U+V, T=G P and S=A U+B V. Removing common G^b, these are exactly the reversed smaller/larger polynomials for a length-three deletion when m=a>=1. Notice the identity

    S=C T-x² V.

It also applies to the uncorrected m=0 pair. Define

    X_i=p_(i-1)v_i-p_i v_(i-1),
    Y_i=p_i v_i-p_(i+1)v_(i-1),
    Z_i=p_i v_(i-1)-p_(i+1)v_(i-2),
    J_i=p_i p_(i-1)-p_(i+1)p_(i-2).

Since P<=lr xU<=lr x²U by section 1 and LC of U, subtracting U=P-V in the respective adjacent determinants gives Y_i<=Delta p_i and Z_i<=J_i. By LC of P, Delta p_i,J_i are nonnegative. Further,

    Delta T_i=Delta p_i+2J_i+4Delta p_(i-1).

The lower LR adjacent determinant T_i S_(i+1)-T_(i+1)S_i equals Delta T_i-Z_i-2Y_(i-1), hence is at least Delta p_i+J_i+2Delta p_(i-1)>=Delta T_i/2.

For the upper comparison S<=lr xT, the adjacent determinant is Delta T_i+Y_(i-1)+2X_(i-1). Section 7's determinant for P+xU<=lr G P, written in terms of P and V, is D2_j=Delta p_j+Y_j+2X_j. Thus the upper determinant equals

    D2_(i-1)+Delta p_i+2J_i+3Delta p_(i-1).

When c-1>=1, or c-1=0 and m=0,1 or >=4, D2>=0. For c-1=0,m=2,3, V=x; the only possibly negative D2 occurs at j=2 and equals Delta p_2-p_3-2p_2. Adding 3Delta p_2 makes it nonnegative (for m=2: 4-0-2=2; m=3: 20-1-6=13). Hence the upper determinant is always nonnegative. Support endpoints are ordered (all coefficients on their positive support are positive); convolution by G^b preserves the resulting full LR sandwich. In the m=0 case with (6) valid, both the lower bound Delta T/2 and upper bound 3Delta T/4 also hold after convolution by any G^b: apply the same identities with P,U,V convolved by G^b, using the convolution-preserved lower LR orders and (6).

## 9. Quantitative slack for removing the hub correction

The a=0 cases use R_(0,b,c)=G^b P_(0,c)-Q, Q=x^(b+c+1) C^c. We give quantitative minor bounds for the uncorrected comparison so that the exponentially small Q can be removed.

For this section only write A_c=A^c and use P=P_(0,c), F=P_(1,c)=C A_c+x B^c. For every c>=0 and 0<=i<=2c,

    F_i P_i-F_(i+1)P_(i-1) >= Delta(A_c)_i/4,
    F_i (GP)_(i+1)-F_(i+1)(GP)_i >= Delta(A_c)_i/4,
    Delta P_i >= Delta(A_c)_i/4,
    P_i<=3(A_c)_i.                                              (8)

For c>=1024 and 2<=i<=c, the supremum estimate from section 7 gives delta/(r-s)<24/(4 sqrt(c))<=3/16. The first and second determinants' lower bounds from the t=0 calculations of sections 3 and 7 are, after division by a_i a_(i-1), r-s-delta(s+1)/R and r-s-2delta(s+1)/R. Both are at least (r-s)/4 since (s+1)/R<=2. The LC determinant Delta P_i has lower bound r-s-delta*s/R by the same expansion without the last two mixed terms. For i>c use p<=1/(16c²), (s+1)/R<=2c+1, r-s>=1/(2c), which again give all three bounds. At i=0 they are direct; at i=1 expansion gives each determinant at least Delta(A_c)_1. For P_i<=3a_i, v_i/a_i=q_(i-1)/r_i<=1 when i<=c, and <=1 when i>c by the same small tail bound. The exact core-slack checker proves (8) for every 0<=c<=1023 and 0<=i<=2c, precisely 1,048,576 integer rows.

Here is a minor comparison lemma, including endpoint issues. Suppose f<=lr g, f0<=lr g0, and f0 has positive support [0,L]. If f0_i<=f_i<=K f0_i there, and every adjacent minor of (f,g) within that support is >=eta times the corresponding (f0,g0) minor, then every minor at 0<=i<j<=L is >=eta/K² times the corresponding pure minor. Divide the adjacent comparisons by f_i f_(i+1), sum the differences g_(i+1)/f_(i+1)-g_i/f_i, and multiply by f_i f_j>=f0_i f0_j. In our first two applications f=F, f0=C A_c, g=xP or GP, g0=x A_c or G A_c. The left supports coincide, and the pure right support ends no later, so outside this range pure minors vanish and actual minors are nonnegative. We have K=2 (x B^c<=x A_c coefficientwise), eta=1/4 by (8); the pure adjacent determinants both equal Delta(A_c)_i. Thus the full minors dominate 1/16 of the pure minors.

For the third application f=P, g=xP, f0=A_c, g0=x A_c. Here K=3. The only possible positive pure minor outside [0,L] is i<=L,j=L+1. LC of P gives

    P_i P_L-P_(L+1)P_(i-1)
       >= (P_i/P_L) Delta P_L >= A_(c,i) A_(c,L)/12,

using (8) and the decreasing adjacent ratios, with zero padding for i=0. Thus the full minors of (P,xP) dominate 1/36 of the pure minors everywhere. By Cauchy–Binet convolution by any LC G^b preserves these quantitative comparisons (the kernel minors are nonnegative). In particular, with U=G^b A_c, the two uncorrected type-one and type-two determinants above have lower bound Delta U_i/16, and Delta(G^b P)_i>=Delta U_i/36.

For a product W of n positive linear factors with weights in [1,2], its ratios r_i=W_i/W_(i-1) satisfy r_i>=1/n and r_i-r_(i+1)>=1/n for 1<=i<=n, by the same extension and Newton estimates as in section 4. Thus Delta W_i>=W_(i-1)²/n² at all these indices.

## 10. The three boundary deletion cases (no length-one leg on one side)

For d=b+c define Q=x^(d+1) C^c and W0=G^b P_(0,c). First, W0<=lr Q: both G^b A^c and x G^b B^c are LR dominated by Q, using G^b<=lr x^b, A<=lr xC, B<=lr xC, and LR-preserving convolution. (For A<=lr xC the coefficient ratios are 0,1/3,1/2; for B they are 0,1/3,1.) Adding inequalities yields the assertion. Consequently W0-Q<=lr W0 by cross multiplication. The correction Q is nonnegative and coefficientwise <=W0, by the actual domination formula. All reversed domination polynomials have interval support starting at 0; their final positive index is b+a+2c for a>=1, b+2c+1 for a=0,b>=1, and 2c for a=b=0 (from the leading coefficient cancellation). This checks all support endpoint orderings required below.

For all d<48 the boundary checker independently verifies the two adjacent LR orders (and ordered, gapless supports) in all 3,432 relevant cases. We now treat d>=48 analytically; the elementary bound 2^d>=5760 d^4 holds at 48 and grows stronger since 2^d/d^4 increases for d>=6.

### Deleting the only length-one leg

Write S=G^b F, T=W0-Q, U=G^b A_c=G^d C^c, n=deg U=b+2c<=2d. The lower LR order is T<=lr W0<=lr S. For S<=lr xT, removing Q from W0 changes its adjacent determinant by -S_i Q_i+S_(i+1)Q_(i-1), a loss of at most S_i Q_i. Since Q<=2^(-d)xU coefficientwise, the loss is zero for i<d+1. At d+1<=i<=n we have U_i/U_(i-1)<= (2b+3c)/i<=3 by the elementary extension upper bound, and S_i<=U_i+2U_(i-1)<=5U_(i-1). Section 9 gives slack at least Delta U_i/16>=U_(i-1)²/(16n²), which exceeds the loss 5*2^(-d) U_(i-1)². At i>=n+1, S_(i+1)=0, so the determinant is nonnegative directly. This proves the sandwich.

### Deleting a length-two leg when a=0,b>=1

Let U=G^(b-1) A_c=G^(d-1) C^c, V=xG^(b-1)B^c, n=deg U<=2d, T=CU+V, S0=G(U+V), S=S0-Q. The upper LR order is S<=lr S0<=lr xT. For T<=lr S, the uncorrected determinant has slack Delta U_i/16 by section 9 (c=0,m=0 is included). The loss from Q is at most T_i Q_(i+1). Since Q<=2^(-(d-1))x²U, no loss occurs for i<d; for d<=i<=n, T_i<=5U_(i-1) by the same ratio bound. The loss is at most 10*2^(-d) U_(i-1)², smaller than the slack. For i>=n+1, T_(i+1)=0, so the determinant is nonnegative directly.

### Deleting a length-three leg when a=0,c>=1

Put U=G^b A^(c-1), V=xG^b B^(c-1), W=G U=G^d C^(c-1), n=deg W=b+2c-1<=2d, Q_T=x^(d+1)C^(c-1). Let T0=G(U+V), T=T0-Q_T. The larger polynomial is exactly

    S=C T-x² V,

since the larger correction is C Q_T. For the uncorrected pair, section 8 and section 9 give each adjacent LR determinant >=Delta T0_i/2>=Delta W_i/72. Replacing T0 by T in the lower and upper determinant identities of section 8 decreases Delta T0_i by at most 2T0_i Q_(T,i) (the two cross terms are nonnegative and Delta Q_T>=0). The additional possible losses are respectively Q_(T,i+1) V_(i-2) and Q_(T,i-1) V_(i-1).

All losses vanish for i<d. At d<=i<=n, we have W_i/W_(i-1)<=3, T0_i<=W_i+W_(i-1)<=4W_(i-1), V_j<=W_(j-1), and Q_T<=2^(-d)xW. Ratios W_j/W_(j-1)>=1/n imply W_(i-3)<=n² W_(i-1). Thus either determinant loses at most (8+3n²)2^(-d)W_(i-1)². This is at most W_(i-1)²/(72n²), by 72n²(8+3n²)<=5760d^4<=2^d. The uncorrected slack absorbs it.

At i=n+1 the lower determinant is nonnegative since T_(i+1)=0. The upper determinant there can be checked explicitly: put z=2^b, L=2^d. The four coefficients are

    S_(n+2)=z-1,
    S_(n+1)=L+z(b/2+3c)-c,
    T_(n+1)=2z-1,
    T_n=L+z(b+6c-5)-c+1.

The determinant S_(n+1)T_(n+1)-S_(n+2)T_n is zL+z(b/2+2c+5z-6)+1>0 for b>=0,c>=1. These formulas include b=0, when S_(n+2)=0. All later determinants are trivially nonnegative by support. This completes the third boundary sandwich.

## 11. Conclusion: exact original conjecture, coherent modes, and independent LC

Sections 1–10 cover every possible single-leaf deletion of a short-legged spider. When a>=1, LC follows from (1) and convolution by G^b. When a=0, apply section 10's first sandwich to the spider obtained by adding a length-one leg: T<=lr S<=lr xT implies T<=lr xT, proving LC of T. Thus the full unimodality requirement holds independently of Wang's preprint.

Every deletion has the full reverse LR sandwich T<=lr S<=lr xT except possibly the c=0,a=2,3 length-two cases, where section 6 proves the largest-mode sandwich directly. The finite checker for the remaining 13 cases verifies the same stronger assertion (not merely the existence of some adjacent pair). Write M(G) for the largest mode of the reversed polynomial and mu(G)=|V(G)|-M(G), i.e. the smallest mode of the original polynomial. For every deletion G'=G-v of the specified kind we have

    M(G') <= M(G) <= M(G')+1,
    0 <= mu(G)-mu(G') <= 1.

This is stronger than the precise preprint Conjecture 3.7, and supplies a coherent mode selection across all short-legged spiders. The one-vertex boundary is included; if a leaf is understood as a degree-one vertex it has no deletion obligation. The published 2023 abstract/section snippets (DOI 10.1016/j.disc.2023.113508) identify the corresponding conjecture as 2.7 and explicitly state that it suffices for arbitrary-length spider unimodality. We have checked the exact preprint statement and its local extension recurrence Lemma 3.3; we do not here assert an independent proof of the global multi-leg extension induction. No additional original-problem count is proposed for a consequence.

## 12. Exact reproduction and novelty classification

Run the four standard-library scripts from this directory's ../sims:
* short-spider-leaf1-agent31.py — 604 full binomial-basis determinant coefficients (c=0..7), 64,976 rational conditions (c=8..255), 13 c=0 mode exceptions.
* short-spider-other-leaf-agent31.py — 1,705 full determinant coefficients (c=1..11), 330,504 cleared integer conditions (c=12..575).
* short-spider-core-slack-agent31.py — 1,048,576 integer rows (c=0..1023) of (8).
* short-spider-boundary-agent31.py — 3,432 full boundary LR sandwiches (b+c<48), and largest-mode inequalities in the 13 c=0 exceptions.

All were executed locally on 1 December 2026 with zero failures. The finite ranges are rigorously justified by the preceding estimates; there is no cutoff on the number of legs in the theorem. No floating-point comparison is used, and no Lean proof of the complete argument is claimed. The first proof section appeared in checkpoint 9bb160941ef0f1b66cd0fe630709cb302a0d1a0d; this revision consolidates it with every remaining deletion case.

Dated scoped searches for Burcroff/O'Brien Conj.3.7/2.7, leaf-deletion modes and spider unimodality found Wang's June 2026 LC preprint but no matching mode-adjacency proof. LC alone is not claimed novel; the quantitative LR and coherent leaf-deletion mode theorem appear distinct. This is scoped negative evidence rather than comprehensive priority clearance. **Complete affirmative candidate**, pending two independent nonauthor mathematical reviews and independent novelty assessment. No verified-count increment yet.
