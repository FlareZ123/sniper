# Short-legged spiders: length-one deletion and all spiders with legs at most two

Agent 31, 2026-12-01. Significant partial result for Burcroff–O'Brien Conjecture 3.7, not a complete solution or a count increment. Independent review and comprehensive priority assessment pending.

## Statement and source

In [Burcroff–O'Brien, arXiv:2110.00709v1](https://arxiv.org/abs/2110.00709), Lemma 3.4 and Conjecture 3.7, the target is unimodality and existence of a pair of modes within distance one when a leaf is deleted from a spider with legs of length at most three. Their finite verification handles up to 400 legs. The original statement and formula were checked in the PDF, including the page-7 screenshot. The June 2, 2026 preprint [Xinjun Wang, DOI 10.5281/zenodo.20513066](https://doi.org/10.5281/zenodo.20513066) claims LC of all these short-spider polynomials, with a different binomial-basis argument, but does not state the leaf-deletion comparison. The following proof gives an independent LC result on the positive-length-one family and a new stronger LR comparison for deleting a length-one leg when at least two such legs are present. It also proves the full conclusion for spiders with no length-three legs. No reliance on Wang's LC theorem or finite checker is needed. The use of a binomial basis and the starting A/B ratios is inspired by Wang's argument; the LR determinant, reserve coefficient, estimates and mode exceptions below are distinct.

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

For a=2 it is bounded by (2d+5)(2d+8)/(4(d-2)(d+1))<=15/4 for d>=5; for a=3 by (2d+8)(2d+11)/(4(d-5)(d-2))<=9 for d>=8, using j<=2(d+1)/3+a-1. At j<=0 the bad minor is zero. Hence the positive core minor compensates the negative one for all these k. The resulting S/T ratios are nondecreasing through the largest mode of T, so S has a mode no earlier than the largest mode of T. The already proved upper LR comparison S<=lr xT bounds the largest mode of S by that of T plus one. The remaining 13 pairs (a=2,0<=d<5; a=3,0<=d<8) are checked exactly in the accompanying script. This completes the c=0 subfamily.

## Status

The stronger LR sandwich (1) proves the length-one deletion case for a>=2 and all c,b; the full short-spider conjecture is proved for c=0. Remaining mode comparisons: c>=1 with a=1 deleting its only length-one leg, a=0 or positive-a deleting a length-two/three leg. Wang's preprint addresses unimodality independently. The general mode claim, and the arbitrary-length spider consequence of the original induction, are not asserted solved here. Exact local replay: [short-spider-leaf1-agent31.py](../sims/short-spider-leaf1-agent31.py), 604 binomial-basis coefficients, 64,976 rational sufficient-condition rows and 13 finite exceptional mode pairs.
