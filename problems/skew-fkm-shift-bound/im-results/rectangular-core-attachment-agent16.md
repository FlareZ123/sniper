# Rectangular lower core: positive attachment quotient and a quadratic sharp-cap region

Agent 16, 2026-12-15. Author-level companion theorems for the FMP skew-shift problem (#4441), pending independent mathematical review and scoped external priority assessment. No new original-problem count. The original FMP Conjecture 6.9 remains verified disproved.

## Statement

Let b>=2, s>=1, r>=1 and sigma=(r+b-1,b^s)/(b-1). The lower rectangle B has b columns and s rows, and the top r-cell row meets B in the single column b. Write h=b+s-1 and N=bs+r. With weak order polynomial Omega and rising factorial L_j(t)=t(t+1)...(t+j-1), define Q_r=Omega_sigma/Omega_B.

**Theorem A (all parameters).** Q_r is a polynomial of degree r with every ordinary coefficient strictly positive. Its coefficients have an exact colored-permutation formula given below, and, writing a_i=[t^i]Q_r,

    (r-i+1)a_(i-1) <= 4 r^2 a_i     (1<=i<r).                  (1)

**Theorem B (sharp unscaled integer cap).** The least integer cap of an unscaled nonnegative INTEGER sum of degree-N shift words for N! Omega_sigma is h-1 whenever either r=1,2 or h-1>=16 r^2. The same lower bound holds with real weights. For s=1 the large-height regime overlaps the earlier general near-chain bound of A34; the assertion for simultaneously unbounded rectangular lower cores is new within the dossier. No upper theorem is claimed for arbitrary r>=3 and h-1<16 r^2. At ties r=h and odd b the [complete endpoint sign theorem](rank-split-endpoint-agent16.md) still gives a genuine obstruction to cap h-1.

In every region of Theorem B the height of sigma equals h: the top row only attaches by an edge from its first cell to the last cell of B's first row. A chain through that first cell and B has length at most s+1<=h; the separate top chain has length r<=h. A longest chain in B forces cap at least h-1 by reciprocity. We prove the matching upper bound.

## 1. Exact rectangular marker law

For an integer t>=1 choose a uniformly random weak filling f:B->[t], with coordinates increasing down and right. Put q=f(1,b), y=t-q. Then

    Pr(q) = binom(q+b-2,b-1) binom(t-q+s-1,s-1)
            / binom(t+b+s-2,b+s-1).                              (2)

Here is a proof independent of the attachment determinant. Rotate the array f-1 by 180 degrees to obtain a decreasing plane partition H with heights 0,...,t-1. Its southwest corner H(s,1)=q-1. Exchange the column direction and height direction of the boxed plane partition by setting H'(i,k)=#{j:H(i,j)>=k}, for 1<=i<=s, 1<=k<t. The last row of H' has q-1 positive entries. Rotate H' to an increasing rectangular array g of dimensions s by t-1, in 0,...,b; its first row has y zero entries. Adding row index i to g gives an SSYT of rectangle ((t-1)^s) with alphabet [b+s]. Conversely strict columns force the entries in row i to lie in [i,b+i], so the correspondence is bijective. Letter 1 occurs exactly y times.

Schur symmetry equates this count with the count having exactly y copies of letter b+s. These copies must be a suffix of the last row, and deleting them leaves shape ((t-1)^(s-1),t-1-y) on alphabet [b+s-1]. In the Weyl dimension product for that shape the only varying factors involve row s. Factors with i<s give binom(y+s-1,s-1), and those with j>s give binom(t-1-y+b-1,b-1); all other factors are independent of y. Vandermonde normalizes, proving (2). The empty t=1 rectangle is immediate.

Let d=b+s. Formula (2) is precisely the beta-binomial law: take theta~Beta(s,b), then Y|theta~Binomial(t-1,theta). Indeed the integrated pmf is binom(t-1,y)(s)_y(b)_(t-1-y)/(d)_(t-1), where parentheses denote rising factorial. The only constraint on the top weak chain is that its first entry be <=q. Thus its permitted count is binom(t+r-1,r)-binom(y+r-1,r), and

    Q_r(t) = binom(t+r-1,r) - E binom(Y+r-1,r).                   (3)

This holds at every positive integer t, and the following formal power-series derivation gives the unique polynomial extension.

## 2. Positive colored-permutation formula and coefficient ratios

For fixed theta let u=1-theta, L=-log(1-z), M=log(1-u z)-log(1-z). Taking the binomial expectation in (3) gives

    sum_(r>=0) Q_r(t) z^r
       = E[exp(t L)-exp((t-1)M)]
       = E[exp(t L)-exp(t M)+theta z/(1-u z) exp(t M)].           (4)

The constant r=0 is zero; all subsequent coefficients are as asserted. The coefficients of M are m_l=(1-u^l)/l. Give the r labeled vertices independent colors red (probability theta) and blue (probability u), and take a permutation of the r vertices. In the first difference of exponentials, each permutation with at least one all-blue cycle receives t to the number of cycles. In the last term all cycles have a red vertex, one cycle with exactly one red is distinguished and carries no t; every other cycle carries t. The exponential formula for labeled cycles proves (4) coefficient by coefficient (equivalently expand each exp as unordered sets of cycles). Hence r! Q_r is the expectation of the sum of these two weighted counts. For theta strictly between 0 and 1 every degree 1,...,r receives all-blue permutations, and degree zero receives a one-cycle permutation with exactly one red. This proves strict positivity.

There is also a compact exact polynomial computation. With k>=1 red labels, erase blue vertices from all cycles containing red. A permutation of the k red labels has exactly (k)_(r-k) extensions by inserting blue labels into its existing cycles, because inserting them in a fixed order gives k,k+1,...,r-1 choices. Its cycle polynomial is L_k(t). The sum for a distinguished cycle with just one red equals k L_(k-1)(t), since the corresponding red permutation has a distinguished fixed point. Thus the difference L_k-k L_(k-1)=(t-1)L_(k-1), giving

    r! (d)_r Q_r(t)
       = (d)_r L_r(t)
         -(t-1) sum_(k=1)^r binom(r,k)(s)_k(b)_(r-k)
                       (k)_(r-k)L_(k-1)(t).                     (5)

This also supplies efficient exact diagnostic code.

For (1), at fixed theta let A_i be the total weighted count of the first type with i cycles, B_i that of the second type with i+1 cycles and its distinguished cycle (weight of a coloring is theta^#red u^#blue). Thus r! a_i=E(A_i+B_i).

* Split a cycle of an A_(i-1) permutation using a transposition of two vertices in that cycle. There are at least r-i+1 choices (sum of binom(length,2) over cycles), and the all-blue condition survives every split. Each A_i image has at most binom(r,2) inverse merges. Thus (r-i+1)A_(i-1)<=binom(r,2)A_i; the vacuous i=1 case has A_0=0.
* If theta>=1/2, in each cycle of a B_(i-1) object designate one red vertex, the unique red in the distinguished cycle. For each of the r-i other vertices v, split v off as a singleton red, recoloring it if it was blue. All original cycles retain their designated red, the distinguished original cycle retains exactly one red, and the weight does not decrease. An image in B_i has at most 2r(r-1) inverse choices: select an unmarked red singleton, insert it after another vertex, and choose its former color. Hence (r-i)B_(i-1)<=2r^2 B_i; since i<r, multiplying by (r-i+1)/(r-i)<=2 yields the desired bound.
* If theta<1/2 instead recolor the unique red in the distinguished cycle blue and forget the mark. This gives an A_i object of at least the original weight. The inverse can select a vertex in its unique all-blue cycle in at most r ways, so (r-i+1)B_(i-1)<=r^2 A_i.

Combining, for 1<=i<r the weighted adjacent ratio is at most 4r^2. Integration over theta proves (1).

We shall also need a uniform positive lower bound. Let U_j=[z^r]L^j/j!=[t^j]L_r(t)/r!, V_j=[z^r]M^j/j!. For 1<=j<r,

    a_j >= U_j/(2r),   U_j >= binom(r-1,j-1)/r^j.              (6)

Indeed V_j/U_j is the probability that every cycle contains red in a uniform j-cycle permutation with independent colors. If theta<=j/(2r), the Markov bound on the number of red vertices gives V_j<=U_j/2. If theta>=j/(2r), the last term of (4) includes theta[z^(r-1)]M^j/j!. Since m_l is nonincreasing (the average of the first l terms of a decreasing geometric sequence, times theta), reducing one part of a composition of r into j positive parts gives

    (r-j)[z^r]M^j <= (r-1)[z^(r-1)]M^j.

Explicitly weight a reduction of part l>=2 by l-1; the total outgoing weight factor is r-j, and incoming to a composition of r-1 is bounded by the sum of its parts r-1 using m_l<=m_(l-1). Therefore a_j at this theta is at least U_j-V_j+theta (r-j)/(r-1) V_j, hence at least j(r-j)/(2r(r-1)) U_j >= U_j/(2r). Both cases survive integration. Finally U_j is 1/r times the (j-1)st elementary symmetric function in 1,1/2,...,1/(r-1), giving the second inequality of (6).

## 3. Quadratic cap margin

Assume r>=2 and K=h-1=d-2>=16r^2. Put

    v_j=[x^j](1-x)^r Q_r(Kx/(1-x)).

For j<r, j>=1, the exact expansion has leading term a_j K^j and corrections (-1)^m binom(r-j+m,m)a_(j-m)K^(j-m). By (1) their total absolute value is at most

    a_j K^j sum_(m>=1) (4r^2/K)^m/m! <= a_j K^j /3.

In fact the binomial factor times a_(j-m)/a_j is bounded by (4r^2)^m/m!, by multiplying the adjacent inequalities. Thus

    v_0=a_0>0,  v_j >= (2/3)a_j K^j >= U_j K^j/(4r) (1<=j<r).
                                                                    (7)

For the top endpoint the last adjacent ratio is exceptional and must be treated separately. Set rho=E theta^r=(s)_r/(d)_r, rho'=E theta^(r-1), C=binom(r,2). Extract the top two coefficients from (4):

    r! a_r=1-rho,
    r! a_(r-1)=C(1-2rho'+rho)+r rho <= C(1-rho)+r.

In v_r all binomial factors are one. The total absolute correction from i<=r-2 is at most (1/3) a_(r-1) K^(r-1), by (1) with denominators 2,3,... (or the same geometric bound). It follows that

    v_r >= K^(r-1)(K a_r-(4/3)a_(r-1)).

Since b>=2, rho<= (1-2/(d+r-1))^r. The two-term Bonferroni bound yields

    1-rho >= 2r/(d+r-1) * (1-(r-1)/(d+r-1)).

Use K>=16r^2, r>=2, to get K-4C/3>=23K/24, d+r-1=K+r+1<=17K/16, and 1-(r-1)/(d+r-1)>=31/32. The product of these bounds yields

    (K-4C/3)(1-rho) >= (713/408)r >= (5/3)r.

Consequently

    v_r >= r K^(r-1)/(3r!).                                    (8)

Thus the real endpoint coefficients are strictly positive in this entire quadratic region. These explicit margins will also pay the integer conductor.

## 4. Integer conductor and original normalization

The MacMahon rectangle polynomial is Omega_B=M_B/D_B where

    M_B(t)=prod_(1<=i<=s,1<=j<=b)(t+i+j-2),
    D_B=prod_(1<=i<=s,1<=j<=b)(i+j-1).

Every factor of M_B is legal at cap K=h-1. The quotient P=N! Q_r/D_B is an integer polynomial because N! Omega_sigma is integral (from the linear-extension order-polynomial formula) and M_B is monic integral. This is a division in Z[t], not a rescaling of the original normalization.

For clarity recall the exact two conductor lemmas used earlier in the dossier. For an integer polynomial P of degree D, put f_j=[x^j]P(Kx/(1-x))(1-x)^D/K^D with K>=2. These are its normalized coefficients in t^j(t+K)^(D-j).

* Direct conductor: if f_0>=0 and f_j>=D(K-1) for 1<=j<=D, P has an integral nonnegative word representation. Expand P in the signed unimodular basis t^a(t+1)^(D-a), then process the count of t+1 factors decreasingly. At each layer write each integer multiplicity Kq+z (0<=z<K), keep z, and move q to the next layer by K(t+1)=(K-1)t+(t+K). Each layer spends at most K-1 in any endpoint coordinate: the probabilities in the binomial expansion of ((1+(K-1)x)/K)^l sum to one over shifts of the other endpoint factors. The total spent in f_0 is strictly less than (K-1) sum_(l>=1) K^(-l)=1. Remaining endpoint multiplicities are integers and therefore nonnegative.
* Constant conductor: if P(0)>=0, P'(0)>=D P(0), and f_j>=D+(D-1)(K-1) for 2<=j<=D, represent P(0) by all-K words plus at most D radix digit words (digit d in position i contributes the constant d K^i with shifts K repeated i times, d once, and 1 in the remaining positions). Their total linear cost is at most D P(0) and each digit word spends at most one in any endpoint coordinate; all-K words spend only f_0. Subtract, divide by t, and use the direct conductor at degree D-1. The coefficient f_0 of the residual quotient is nonnegative by the linear budget.

Let F_B=(bs)!/D_B be the number of linear extensions of B. Then N!/D_B=F_B(bs+1)_r>=F_B K^r since bs>=b+s-1. Thus the normalized endpoint coordinates of P satisfy f_j>=F_B v_j. When s>=2 and b>=2, take a 2 by m or m by 2 order ideal in B with m=max(b,s). Its Catalan(m) distinct linear extensions extend to B by any fixed order of the complement. Catalan(m)>=2^(m-1) by its consecutive ratio. As m>=8r^2+1, F_B>=4r^3. From (7), f_j>=F_B K/(4r^2)>=rK for 1<=j<r. From (8), f_r>=F_B r K^(r-1)/(3r!)>=rK, since K^(r-2)/r!>=1/2 for r>=2 (immediate for r=2,3 and for r>=4 use K>=r^2 and r!<=r^r). The direct conductor applies.

If s=1 and r>=3, F_B=1 and b=K+1. The all-blue event has integrated probability E(1-theta)^r=b/(b+r)>=1/2. Hence a_j>=U_j/2 for j>=1, and a_0=E theta (1-theta)^(r-1)<=1/(b+1). In particular a_1>=1/(2r)>=r a_0. For 2<=j<r, (7) in its stronger first form gives f_j>=U_j K^j/4>= (r-1)(K/r)^j/4 >=4(r-1)K, since binom(r-1,j-1)>=r-1. For j=r, (8) gives f_r>=rK since K^(r-2)/r!>=3 for r>=3. The constant conductor applies. Multiplying the quotient words by M_B proves Theorem B in the quadratic region.

## 5. All one- and two-cell attachments

For r=1, (3) yields Q_1(t)=(bt+s)/(b+s). Thus P=A t+C with A,C nonnegative integers and C/A=s/b<=h-1=K. Represent C as a sum of A integer shifts between 0 and K.

For r=2, put d=b+s and lambda=N!/[2 D_B d(d+1)]>=1/2, using bs>=d-1 and F_B>=1. Expanding the first two beta-binomial factorial moments in (3) gives P=A t^2+B_1 t+C with

    A=lambda b(b+2s+1),
    B_1=lambda [b(b+1)+2s(s+1)],
    C=2lambda bs.

The letters A,B_1,C are integers by monic division. K=d-2>=1. For K=1 necessarily b=2,s=1; P=5t^2+5t+2=2(t+1)^2+t(t+1)+2t^2.

Otherwise write C=4q+z (0<=z<=3) and spend q(t+2)^2+z(t+1)^2. The remaining polynomial is A' t^2+B' t with A'=A-q-z, B'=B_1-C-z. We have

    A-C/4=lambda[b(b+1)+(3/2)bs]>=9/2,
    B_1-C=lambda[(b-s)^2+s^2+b+2s]>=3,

so A',B'>=0. Finally K>=s and b>=2 give

    K(A-C/4)-B_1+C
      =lambda[(K-1)b(b+1)+(3/2)Kbs-2s(s+1)+2bs]
      >=lambda[6(K-1)+s^2+2s] >=3K-3/2.

Therefore K A'-B' equals the last expression before bounding minus (3K/4-1)z, and is nonnegative. Represent B' as a sum of A' shifts between 0 and K, multiply each linear word by t, and add the spent constant words. This proves the unscaled sharp cap for every b,s at r=2, including both dimensions unbounded. Height reciprocity completes all the lower bounds.

## 6. Reproduction, scope and next problem

The [exact Python checker](../sims/RectCore16.py) checks (2) by literal arrays, (3)-(5) by independent attached counts and colored permutations, the coefficient-ratio and endpoint margins, and exact original-normalization word certificates. Local output: 160 literal marker entries, 448 attached evaluations, 695,482 colored permutations, 105 fixed-theta ratio checks, 522 quadratic-tail cases with 7,830 interior and 522 top margins, and 930 unscaled constructive certificates (2,992 compressed word entries). [Lean scalar interface](../sims/RectCore16.lean): nine strict declarations, one axiom-free, all others standard axioms only. These check arithmetic/carry interfaces rather than the Schur/colored-cycle/infinite theorem in full.

The all-ratio bound depends only on the attachment length, not on bs. The lower rectangle can be arbitrarily tall and wide; this is not the fixed total core/defect regime. The prior [three-row single attachment](sharp-three-row-single-attachment-agent16.md) and A31's outer singleton/two-cell results cover separate three-row cases; they do not supply this arbitrary-rectangle theorem. The remaining sharp upper problem is to handle the middle region h-1<16r^2 for r>=3, with the established odd-b tie exception. Exact small-parameter evidence suggests the height cap outside that exception but is not a proof. Request independent review of the rectangular marker law, colored-cycle injection and explicit uniform margins; no new verified original count.
