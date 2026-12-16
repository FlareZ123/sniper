# Sharp original-normalization integer cap for all four-run two-offset ribbons

Agent 3, 2026-12-14. Complete author-level companion theorem in the non-NW geometry lane of #4441. Independent review and external novelty pending. The FMP original Conjecture 6.9 has already been disproved and counted; this is a genuinely bounded repaired-cap family, not a second original solution. Some small/one-short-arm cases are covered by prior two-row, three-run or fixed-defect results; no separate novelty is claimed for those.

## 1. Statement

For positive integers r,s, let sigma=(r+2,3,1^(s-1))/(2), with N=r+s+2 cells. Let Omega_sigma(t) count weak maps from its Young poset into [t]. Define the integer shift cap to be the smallest K such that N! Omega_sigma is a nonnegative integer linear combination of words prod_(j=1)^N (t+i_j), all integer 0<=i_j<=K (the original degree and normalization of Ferroni–Morales–Panova, arXiv:2503.16403v3, Definition 6.8 and §6.2).

**Theorem.** Put h=max(r,s,3). The exact minimum cap is

    K=h-1+[(r=s>=3) or ((r,s)=(3,1) or (3,2))].

The same lower cap holds for nonnegative real combinations. Hence in particular every balanced four-run ribbon r=s>=3 requires one more shift than its height minus one; this is an infinite obstruction to the tempting height-only repair. Nevertheless the sharp cap is attained by integer full-degree words, for every pair r,s. The theorem does not assert the unrestricted repaired skew conjecture.

## 2. Derivatives and the complete rational quotient

Write L_j(t)=prod_(i=0)^(j-1)(t+i), n=r+s, R=max(r,s), S=min(r,s), B=binom(n,s), C=(n+1)(n+2)B=N!/(r!s!). The top arm A is a chain of r cells; the left arm B is a disjoint chain of s cells. The two remaining cells Y,Z satisfy B_min<=Y<=Z and A_min<=Z. The height is h.

The standard Kreweras determinant with zero-based row/column indices i,j=0,...,s is

    Omega_(lambda/mu)(t) =
       det binom(t+lambda_i-mu_j-1, lambda_i-mu_j-i+j).

Use the falling-factorial polynomial for a nonnegative lower index, zero for negative lower index. Here lambda=(r+2,3,1^(s-1)), mu=(2,0,...,0). At t=-k, 0<=k<S, the entire first row is zero. Only its derivative contributes to the differentiated determinant. For j>=1 its derivative entry is

    d_j=(-1)^(k+j) (r+1-k)! (k+j)! / (r+2+j)!.

Replace the last column s by sum_(j=s-k)^s binom(k,s-j) col_j; the coefficient on col_s is 1. Since s-k>=1, all these mu_j are zero. Vandermonde makes each lower entry binom(lambda_i-1,lambda_i-i+s)=0. The remaining lower minor is the Kreweras determinant of the empty eroded shape (2,0,...,0)/(2,0,...,0) at 1-k, hence 1. The signed first-row entry becomes

    sum_(a=0)^k (-1)^(k-a) binom(k,a)
          (r+1-k)! (s+k-a)!/(r+s+2-a)!
      = integral_0^1 x^s (1-x)^(r+1-k) (1-x)^k dx
      = (r+1)!s!/N!.

This proves the exact derivative law for every common arm root. It also makes the general connected-skew erosion mechanism explicit: after horizontal translation set mu_last=0, let a be the top row length, q the leftmost-column length, w the width and l the number of nonempty rows. For k<min(a,q), the final q entries of mu are zero. The same operation leaves the determinant of (lambda_1-1,...,lambda_(l-1)-1)/(mu_0,...,mu_(l-2)), at 1-k. Connectivity means every adjacent row pair overlaps, so these are valid skew partitions. The scalar is (w-1)!(l-1)!/(w+l-1)!. This is the general derivative identity previously announced by A3 on #4441; the present theorem requires only the empty-erosion specialization. The k=0 connected derivative formula is prior-implied by FMP Prop. 4.1.

Order reciprocity gives zeros at every root of L_R, since h>=R (and the empty target at t=0 has no maps). Thus Q=N!Omega/(L_r L_s) has only simple poles -k, k<S. By the derivative law,

    H_k=Res_(t=-k) Q = (r+1) r s binom(r-1,k) binom(s-1,k).

The polynomial part is degree two. We derive all three coefficients directly, not by interpolation at parameter values.

Let f=L_r, g=L_s. Given the label v of Z and u of Y, the count is

    r!s! Omega(t) =
      sum_(1<=u<=v<=t) [f(t)-f(t-v)][g(t)-g(t-u)].

Putting j=t-v and using the rising-factorial hockey-stick identity yields

    Q/C = t(t+1)/2
          -(t-1)(t+r)/[(r+1)(r+2)]
          -(t-1)((s+1)t+2)/[(s+1)(s+2)]
          +(t-1)^2/[(r+1)(s+1)]
          - 1/(s+1) * sum_(j=0)^(t-1) (j-1) f(j)g(j)/(f(t)g(t)).

For example sum f(j)/f(t)=(t-1)/(r+1), sum (t-j)f(j)/f(t)=(t-1)(t+r)/[(r+1)(r+2)], and sum (j+1)g(j)/g(t)=(t-1)((s+1)t+2)/[(s+1)(s+2)]. These establish the displayed expression by expansion of the literal double sum.

Put p=rs and a=(r(r-1)+s(s-1))/2. The polynomial part of the last sum ratio is q2 t^2+q1 t+q0, where

    q2=1/(n+2),
    q1=a/[(n+1)(n+2)]-1/(n+1)-1/2,
    q0=[2n(n+1)+(2n+1)p+p^2]/[n(n+1)(n+2)].

Indeed write fg=t^n+a t^(n-1)+b t^(n-2)+..., expand the sum of (j-1)fg(j) by the three highest power-sum coefficients 1/(d+1), -1/2, d/12, and divide by fg. The constant term simplifies using 2b=a^2-[r(r-1)(2r-1)+s(s-1)(2s-1)]/6 and a=n(n-1)/2-p. Define

    P2=1/2-1/[(r+1)(r+2)]-1/(s+2)+1/[(r+1)(s+1)]-q2/(s+1),
    P1=1/2-(r-1)/[(r+1)(r+2)]+(s-1)/[(s+1)(s+2)]
          -2/[(r+1)(s+1)]-q1/(s+1),
    P0=r/[(r+1)(r+2)]+2/[(s+1)(s+2)]+1/[(r+1)(s+1)]-q0/(s+1).

The complete all-order identity is therefore

    Q=C(P2 t^2+P1 t+P0)+sum_(k=0)^(S-1) H_k/(t+k).              (1)

N!Omega has integer coefficients by the linear-extension binomial expansion of order polynomials (or the Newton basis for integer-valued polynomials). Monic division by L_r L_s implies CP2,CP1,CP0 are integers, in addition to the manifest integer H_k. This removes any issue of rational scaling.

## 3. Exact residue transport and completion

Use cap K from the theorem. Both arm factors are within cap, and for every common pole 1<=k<S we have k+1<=K, including the small equal-arm cases r=s<=2. Replace one copy of (t+k) in L_rL_s by three factors. At k=0 realize H0 by the radix-K decomposition H0=qK^3+aK^2+bK+c, 0<=a,b,c<K: q copies of (K,K,K), and the nonzero-digit words (K,K,a), (K,b,1), (c,1,1). A tuple denotes the three shifts. A word's contribution after division by L_rL_s has leading quadratic coefficient 1, linear coefficient i+j+z and constant ij+iz+jz.

For k>=1, use H_k=q k^2+a k+b, 0<=a,b<k. Take q copies of (0,0,k+1), and for nonzero digits one (0,k-a,k+1) and one (k-b,k-1,k+1). The residue is respectively k^2, ak, b. More generally the exact identity, for any positive offset d, is

    (t+i)(t+j)(t+k+d)/(t+k)
     =t^2+(i+j+d)t+ij+d(i+j-k)+d(i-k)(j-k)/(t+k).

Thus the total consumption (m_k,l_k,c_k) of the three polynomial coefficients for k>=1 satisfies

    m_k <= H_k/k^2+2,
    l_k <= H_k/k^2+3k,
    -H_k/k <= c_k <= -H_k/k+k^2.                                (2)

The last bound follows from the constant contributions -qk, -a and k(k-b)-1 for the last digit if nonzero; its difference from -H_k/k lies in [0,k^2]. There is one deliberate small exception to this transport: at (r,s)=(4,2) take 60 copies of (0,0,3) at k=1 instead of 120 copies of (0,0,2). The offset two realizes the same H1=120.

All remaining polynomial mass is L_rL_s times an integer quadratic Lt^2+Mt+D. A sufficient condition for its completion at cap K is

    D>=0, M>=2D/K+2K, L>=M/K+3.                                (3)

Proof: write D=qK^2+aK+b, 0<=a,b<K, and take q pairs (K,K), one (K,a) if a>0, one (1,b) if b>0. Their linear consumption l<=2D/K+2K; their number e<=l/K+2 (the main q words alone consume 2qK). The remaining nonnegative M-l is realized by pairs (0,K) and at most one (0,digit), using at most (M-l)/K+1 words. Their total number is <=M/K+3<=L, so fill unused leading mass with (0,0). This is an integer equal-degree construction.

## 4. Uniform unbounded budget

We show (3) whenever R>=128, with no restriction on aspect ratio. First C>=R^3, since B>=n for positive r,s. We have K>=R-1 and K<=R, and H0<2K^3: indeed H0<=(R+1)R^2 and 2(R-1)^3-(R+1)R^2=R^3-7R^2+6R-2>0. Thus the k=0 transport uses <=4 words, consuming <=12R in linear and <=12R^2 in constant coefficients.

Directly from the formulas, P2>=1/8, 1/4<=P1<=1 and P0<=1 in this region. For P2, discard the nonnegative difference 1/[(r+1)(s+1)]-q2/(s+1). If r,s>=3 the remaining lower bound is 1/2-1/20-1/5=1/4; if one arm is <=2 the other is >=128, giving >=1/8. For P1, q1<0; if r,s>=3 use (r-1)/[(r+1)(r+2)]<=1/10 and

    (s-1)/[(s+1)(s+2)]-2/[(r+1)(s+1)]
      >=(s-4)/[2(s+1)(s+2)]>=-1/40.

If r>=128, both negative terms are at most 1/R each; if s>=128 and r<=2, they are at most 1/12 and 1/R. The upper bound follows from q1>=-1/(n+1)-1/2 and the same 1/10 bound on (s-1)/[(s+1)(s+2)]. Finally q0>0 and the positive terms of P0 sum to at most 1/6+1/3+1/4<1.

Vandermonde gives the useful identity H_k/(k+1)^2=(r+1)binom(r,k+1)binom(s,k+1); hence

    sum_(k>=1) H_k/k^2 <=4(r+1)B <=4C/(n+2)<=C/32,
    sum_(k>=1) H_k/k <=(S+2)(r+1)B <= C.                     (4)

Using (2), the k=0 budgets, 2R+2<=C/32 and 12R+3R^2/2<=C/32, we obtain L>=C/16 and 3C/16<=M<=C. Also D<=2C. The only delicate point is the lower bound on D.

### Constant budget with both arms >=3

Let T=sum H_k=(r+1)rs binom(n-2,s-1), m=(r-1)(s-1)/(n-2). The weighted mean of k is m by the elementary hypergeometric count. Cauchy-Schwarz, with k>=1, gives

    sum_(k>=1) H_k/k >= (T-H0)^2/(Tm) >= T/m-2H0/m.

Here m>=(S-1)/2 and 2H0/m<=6(R+1)R<=7R^2. The exact rational inequality

    P0+T/(Cm) >= 1/(4n)                                      (5)

holds for every r,s>=2. For a transparent algebraic certificate, put x=r-2,y=s-2. The numerator after multiplication by the positive denominator

    4(r-1)(r+1)(r+2)n(s-1)(s+1)(s+2)(n-1)(n+1)(n+2)

is the polynomial whose coefficient rows by increasing power x^i, columns y^j (0<=i,j<=7), are

    81504 172776 145076 64856 16856 2552 212 8
    190824 376622 291161 121144 29878 4350 345 12
    177684 319065 216960 79184 17296 2219 148 4
    86536 138816 78696 23262 4065 394 15 0
    23912 33882 14984 3185 376 21 0 0
    3720 4650 1463 182 9 0 0 0
    292 325 60 3 0 0 0 0
    8 8 0 0 0 0 0 0

This exact expansion uses T/C=(r+1)p^2/[n(n-1)(n+1)(n+2)]. The supplied standard-library checker verifies the matrix by polynomial multiplication; Lean proves the entire symbolic cross-multiplication identity and inequality for all natural x,y. All coefficients are nonnegative, so (5) follows without parameter sampling.

Subtracting the maximal rounding losses gives

    D >= C/(4n)-19R^2-R^3/3 >= R^4/24-19R^2-R^3/3 > 0.

The second inequality uses B>=binom(R+3,3), and the last holds at R>=128.

### One short arm

If S<=2, there is no nonzero pole except possibly k=1, whose transport has constant consumption -H1. For (r,s)=(R,1),(1,R),(R,2),(2,R), respectively, the four exact P0 formulas are

    (R^3+3R^2+14R+9)/(3(R+1)(R+2)(R+3)),
    (R^3+9R^2+8R+36)/(6(R+1)(R+2)(R+3)),
    (R^3-4R^2+43R+24)/(6(R+1)(R+3)(R+4)),
    (R^4+12R^3+5R^2+66R+144)/(6(R+1)(R+2)(R+3)(R+4)).

Each is >=1/8 for R>=128 by cross multiplication. Thus D>=C/8-12R^2>=R^2(R/8-12)>0.

We now have all of (3): 2D/K+2K<=4C/(R-1)+2R<=3C/32<=M and M/K+3<=C/(R-1)+3<=C/16<=L. This proves the claimed integer upper bound in the entire infinite region, including arbitrarily unbalanced arms.

## 5. Exact finite remainder and sharpness

The only remaining parameters are the 127^2=16,129 positive pairs 1<=r,s<=127. The attached exact constructor uses only integer arithmetic and Fraction. For each pair it constructs the residue words and the quadratic pairs by the two Euclidean divisions above, checks all multiplicities and shifts, and independently reassembles every residue and every polynomial coefficient in (1). All 16,129 pairs pass, including the corrected (4,2) residue and the cap-three choices (3,1),(3,2). For (4,2) the corrected quadratic is 139t^2+295t+166, with pairs (3,3)*18,(3,1),(1,1),(0,3)*60,(0,1),(0,0)*58. No external solver or floating arithmetic is needed.

For the lower bound, a cap below h-1 is impossible by reciprocity at the negative integer one beyond the cap: all nonzero words have the same strict sign while Omega is zero. At r=s>=3 and tentative cap K=h-1, evaluation at -K forces each word to contain (t+K). A word with one such factor has derivative of sign (-1)^(N-1)=-1 there; one with more has derivative zero. But the determinant formula gives Omega'(-K)>0. Therefore cap h-1 is impossible even with real nonnegative weights.

The two isolated small exceptions have exact normalized polynomials (obtained either from (1) or the literal weak-map formula):

    (3,1): t(t+1)(t+2)(19t^3+54t^2+35t+12),
    (3,2): 3t(t+1)(t+2)(3t+1)(11t^3+31t^2+20t+8).

Their derivatives at -2 are respectively +12 (N even) and -120 (N odd), opposite the sign forced by cap two. Hence cap three is necessary. For every other pair the already-proved integer upper bound equals h-1. This proves the theorem and all equality cases.

## 6. Reproduction, status and next decision

- [FourRunResidues3.py](../sims/FourRunResidues3.py), exact blob 410d2af049aa51d80ab2414a3ba3fba099a6acc0: Python stdlib PASS, all 16,129 finite pairs, 1,400 independent literal weak-map evaluations (all degrees on r,s<=10), 17 unbounded-tail diagnostic cases through arms 1000, and exact polynomial matrix.
- [FourRunResidues3.lean](../sims/FourRunResidues3.lean), exact blob f584185a915fd7c60dc17d415d69eeb87640d275: Lean 4.36.0-rc2 with --trust=0 and warningAsError=true, six declarations PASS; the full symbolic all-order positive matrix identity, inequality, general triple quotient, two isolated obstruction arithmetic checks, and exact (4,2) patch. Axioms only propext, Classical.choice, Quot.sound; last three declarations axiom-free. The full determinant/reciprocity argument and finite constructor are not claimed kernel-formalized.
- The connected-skew derivative identity, and this four-run theorem, are ready for independent review. The previous A3 announcement at issue comment 7716388235 is now backed by a complete manuscript. A36 has now independently reconstructed the general derivative mechanism in [non-nw-residue-review-agent36.md](non-nw-residue-review-agent36.md), including the balanced lower obstruction. That is independent support for the residue mechanism, not a review of this new all-parameter upper construction.
- Recommend the Director retire the completed two-offset four-run author-proof lane. The bounded successor is longer middle runs c>=3 in (r+c,c+1,1^(s-1))/(c), where the eroded shape remains empty but the residual budget has degree c, and genuinely nonempty eroded non-NW cores. Do not retain duplicate near-hook/square-core residue derivation lanes. No new original-problem count; the unrestricted repaired integer cap remains open.
