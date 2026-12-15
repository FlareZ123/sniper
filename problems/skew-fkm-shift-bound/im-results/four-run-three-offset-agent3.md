# Sharp original-normalization cap for every four-run three-offset ribbon

Agent 3, 2026-12-14. Complete author-level companion theorem in the non-NW geometry lane of #4441 (claim 7717482839 explicitly included extension to broader middle chains). Builds on the independently reconstructed general non-NW derivative identity of A36 and the [two-offset theorem](four-run-two-offset-agent3.md), not on the separate NW-punctured single-row core lane of A77. Independent upper-proof review and external novelty pending. No new original-resolution count.

## 1. Statement

For all positive integers r,s, let sigma=(r+3,4,1^(s-1))/(3), N=r+s+3, and h=max(r,s,4). If Omega(t) is its weak order polynomial, then N! Omega(t) is a nonnegative integer linear combination of degree-N words prod_(j=1)^N (t+i_j) with integer shifts 0<=i_j<=h-1. No smaller cap is possible, even over nonnegative real weights. Thus the exact integer and real cap is h-1 for every r,s, with no exceptions.

The top arm has r cells, the left arm has s cells, and the remaining three form a chain Y<=Z<=W. The additional relations are left-arm minimum <= Y and top-arm minimum <= W. This gives height h. Order reciprocity at -(K+1) rules out any cap K<h-1: the order polynomial vanishes there whereas every degree-N word with shifts <=K has the same nonzero sign. This also covers one-short-arm cases which can be prior-implied by earlier special theorems; no separate novelty is claimed for them.

## 2. Exact rational decomposition

Let L_j(t)=prod_(i=0)^(j-1)(t+i), n=r+s, p=rs, R=max(r,s), S=min(r,s), B=binom(n,s), C=(n+1)(n+2)(n+3)B=N!/(r!s!). Set Q=N! Omega/(L_r L_s).

The connected-skew [derivative law](non-nw-residue-review-agent36.md) applies because mu=(3,0,...,0), width w=r+3, l=s+1 rows, top row length r, leftmost column length s, and eroded skew shape (3,0,...,0)/(3,0,...,0) empty. For 0<=k<S,

    Omega'(-k)=(r+2)! s! / N!.

Equivalently, in the Kreweras determinant the first row vanishes at -k; its derivative entry j>=1 is (-1)^(k+j)(r+2-k)!(k+j)!/(r+3+j)!. Replace last column s by sum_(j=s-k)^s binom(k,s-j) col_j. Vandermonde kills every lower entry; the minor is the empty eroded shape and equals 1. The signed derivative cofactor is the beta integral int_0^1 x^s(1-x)^(r+2-k)(1-x)^k dx. This recovers the same constant. Reciprocity at every root of L_R implies Q has at most simple common poles, so

    Q(t)=C*(P0+P1*t+P2*t^2+P3*t^3)+sum_(k=0)^(S-1) H_k/(t+k),
    H_k=(r+1)(r+2)rs binom(r-1,k) binom(s-1,k).

All C*P_j are integers: N! Omega is an integer polynomial by the ordinary linear-extension binomial expansion, and division by monic integer L_r L_s has integer polynomial quotient. H_k are visibly positive integers.

### Literal count and coefficient formula

Write f=L_r, g=L_s. At positive integer t the literal chain count is

    r!s! Omega(t) = sum_(1<=u<=v<=t) (v-u+1)
                    [f(t)-f(t-v)] [g(t)-g(t-u)].

Here u and v are the labels of Y,W and v-u+1 is the number of labels for Z. Expanding, using j=t-v, ell=t-u, and the rising-factorial hockey-stick identity yields Q/C=A-B0-C0+D+J, where

    A=t(t+1)(t+2)/6,
    B0=(t-1)(t+r)(t+r+1)/[(r+1)(r+2)(r+3)],
    C0=(t-1)/2 * [(t+s)(t+s+1)/(s+3)
                  +(2-2s)(t+s)/(s+2)+(s-1)(s-2)/(s+1)],
    D=(t-1)^2*(d3*t+d0),
    d3=1/[(r+1)(s+2)]-1/[(r+2)(s+1)],
    d0=r/[(r+1)(r+2)(s+1)]+2/[(r+1)(s+1)(s+2)],
    J=sum_(j=0)^(t-1) (j-1)(j-2) f(j)g(j) / [(s+1)(s+2)f(t)g(t)].

For detail, the B0 sum is a rising-factorial Vandermonde convolution; C0 uses (j+1)(j+2)=(j+s)(j+s+1)+(2-2s)(j+s)+(s-1)(s-2). In the double cross term, sum_(ell=j)^(t-1) (ell-j+1)g(ell) is obtained by subtracting the sum with ell<j from the full sum. The latter short sum equals -(j-1)(j-2)g(j)/[(s+1)(s+2)], and the full sum produces D after summing f(j). These identities hold at all positive integers and hence as rational functions.

The polynomial part of sum (j-1)(j-2)f(j)g(j)/(f(t)g(t)) is q3*t^3+q2*t^2+q1*t+q0, with

    q3=1/(n+3),
    q2=-(6n+p+12)/[(n+2)(n+3)],
    q1=(11n^2+5np+33n+p^2+7p+22)/[(n+1)(n+2)(n+3)],
    q0=-[6n^3+6n^2p+18n^2+4np^2+12np+12n+p^3+5p^2+4p]
         /[n(n+1)(n+2)(n+3)].

To obtain these without interpolation, write fg=t^n+a*t^(n-1)+b*t^(n-2)+c*t^(n-3)+..., a=n(n-1)/2-p, e2=n(n-1)(2n-1)/6-p(n-1), e3=a^2-p(p-n+1)/2, b=(a^2-e2)/2, c=(a^3-3a*e2+2e3)/6. (For n=2, c=0.) The four leading sum coefficients, from the power-sum identity, are 1/(n+3), -1/2+(a-3)/(n+2), (n+2)/12-(a-3)/2+(b-3a+2)/(n+1), (a-3)(n+1)/12-(b-3a+2)/2+(c-3b+2a)/n. Formal division by fg gives the displayed q's.

In particular the coefficients have the convenient equivalent forms (write denR=(r+1)(r+2)(r+3), denS=(s+1)(s+2)):

    P3=1/6-1/denR-1/[2(s+3)]+d3+q3/denS,
    P2=1/2-2r/denR-3/[(s+2)(s+3)]+d0-2d3+q2/denS,
    P1=1/3-(r^2-r-1)/denR+(s^2+9s-4)/[2*denS*(s+3)]
          +d3-2d0+q1/denS,
    P0=r/[(r+2)(r+3)]+6/[denS*(s+3)]+d0+q0/denS.

## 3. Symbolic inequalities

The following are exact rational inequalities, not parameter sampling:

- For r,s>=1: P0<=1, 1/12<=P1,P2<=2, 1/48<=P3<=2.
- For r,s>=2: P1,P2>=1/4; if also R>=256 then P3>=1/16.
- For S=1: P0>=1/12. For S=2,R>=256: P0>=1/24.
- For r,s>=2, let T=sum_k H_k and m=sum_k k H_k/T. Then P0+T/(C*m)>=1/(2n).

The first three lines are certified by clearing the positive denominators in the displayed P_j formulas and expanding in x,y>=0 after substituting r=x+a,s=y+b, or one fixed arm. The [standard-library sparse polynomial certificate](../sims/ThreeOffsetBounds3.py) constructs every numerator exactly with rational coefficients and checks all coefficients nonnegative. It checks all 16 inequalities (splitting the R condition and fixed short-arm cases); this is an all-order polynomial identity test, not a grid test.

For the last line, Vandermonde and its first moment give

    T/C=(r+1)(r+2)p^2/[n(n-1)(n+1)(n+2)(n+3)],
    m=(r-1)(s-1)/(n-2).

Twice the common denominator for P0+T/(C*m)-1/(2n) is

    2(r-1)(r+1)(r+2)(r+3)(s-1)(s+1)(s+2)(s+3)
      * n(n-1)(n+1)(n+2)(n+3).

At r=x+2,s=y+2, the cleared numerator has 77 nonzero positive integer coefficients. The exact expanded polynomial and its identity with the factored positive terms minus the negative terms are in [Lean](../sims/ThreeOffsetResidues3.lean), certificateIdentity/certificateNonneg. This proves the crucial constant-term margin without any asymptotic approximation.

## 4. Integer transport at K=h-1: analytic tail R>=256

Every word used below has all shifts in [0,K]. For R>=256, K=R-1. A replacement at pole k means the degree-N word L_r L_s/(t+k) times four new factors t+i. Its rational quotient has only that pole, whose residue is prod(i-k). Its cubic polynomial part is obtained by exact monic division (Lean quartic verifies the division identity). After canceling all residues, the remaining polynomial is an integer cubic, to be constructed using three new shifts times the full L_r L_s.

For k=0, represent H_0 in radix K as q K^4 plus the four possible digits a_j K^j, 0<=a_j<K. Use q copies of all four shifts K; each nonzero digit is a four-factor product with j shifts K, one shift a_j and all remaining shifts 1. Since H_0<=(R+2)^4<2(R-1)^4, at most five words are used. Their cubic coefficient losses, ordered from degree 3 down to 0, are bounded by 5,20R,30R^2,20R^3, respectively (elementary symmetric functions).

For k>=1, express H_k in radix k to degree 4 (base 1 simply means H_k copies). Use offsets i-k=-k for each factor of k, -a_j for the digit, -1 for remaining factors. Four negative offsets give positive residue, and all shifts are between 0 and k-1. In particular at k=K the all-negative construction remains legal; no positive offset above K is needed. The main q_k copies of all four shifts zero have quotient t^3-k*t^2+k^2*t-k^3 and residue k^4. At most four digit words are added. Their absolute degree-2 and degree-1 coefficients are <=3k and <=7k^2 respectively. Their degree-0 coefficient equals (prod(i)-residue)/k, so its excess over minus residue/k is between zero and k^3. Consequently, summing over k>=1:

    leading loss <= sum H_k/k^4 + 4R;
    degree-2 loss <= 6R^2, and >= -sum H_k/k^3-6R^2;
    degree-1 loss <= sum H_k/k^2+10R^3, and >= -10R^3;
    degree-0 loss = -sum H_k/k + correction, 0<=correction<=R^4.

Here the main q_k contributions have the asserted signs and the digit bounds use sum k<=R^2/2, sum k^2<=R^3/3, 4 sum k^3<=R^4. The useful uniform residue estimates follow from H_k/(k+1)^2=(r+1)(r+2)binom(r,k+1)binom(s,k+1):

    sum_(k>=1) H_k/k^j <= 4C/(n+3)<=C/64 for j>=2,
    sum_(k>=1) H_k/k <= C.

Indeed (k+1)^2/k^2<=4, (k+1)^2/k<=S+2, and (r+1)(r+2)<=(n+1)(n+2).

Write the residual cubic L*t^3+M2*t^2+M1*t+D0.

### Both arms at least two

C>=R^5/2, and the preceding losses plus Section 3 give

    L>=C/32, C/8<=M1,M2<=3C, D0<=2C.

For S=2 there is just k=1 with no digit correction; D0>=C/24-20R^3>0. For S>=3, Cauchy-Schwarz on the positive-k weights gives

    sum_(k>=1) H_k/k >= (T-H_0)^2/(T*m) >= T/m-2H_0/m.

Since m>=(S-1)/2, 2H_0/m<=9R^3. Combining with the exact margin in Section 3 gives

    D0>=C/(2n)-29R^3-R^4 >= R^5/24-29R^3-R^4>0,

using n<=2R and C>=R^6/6 for S>=3. This is the reason the all-negative transport, despite P0 possibly being negative, succeeds in the infinite region.

Construct the residual by successive radix-K steps. First represent D0 using products of three nonzero shifts (q*K^3 plus at most three digit products). These consume at most 3D0/K+9K^2 of M1 and 3D0/K^2+9K of M2. At R>=256 these are <=C/16 and <=C/32. The remaining M1' is nonnegative and <=3C. Represent it using two nonzero shifts and one zero; this consumes <=2M1'/K+4K<=C/16 of M2. The remaining M2' is nonnegative and <=3C; represent it using one nonzero shift and two zero shifts. The total number of these words is at most

    2C/K^3+3C/K^2+3C/K+6 <= C/32 <= L.

Fill unused leading mass with all three shifts zero. All inequalities here follow directly from K>=255 and C>=R^5/2; all steps preserve degree and integer weights.

### One short arm

If S=1, C>=R^4 and there are no positive-k poles. The k=0 budget alone and Section 3 give L>=C/64, C/16<=M1,M2<=2C, C/12-20R^3<=D0<=C, hence D0>=0. In the first radix step the two coefficient consumptions are <=3C/K+9K^2<=C/32 and <=3C/K^2+9K<=C/64. The second step consumes <=4C/K+4K<=C/32, so M2 remains nonnegative. Total word count <=C/K^3+2C/K^2+2C/K+6<=C/64. The same completion works. This proves the theorem for every R>=256, irrespective of imbalance.

## 5. Complete finite remainder

For 1<=r,s<=255, use the [integer constructor and independent quotient/residue checker](../sims/ThreeRunOffsets3.py). The finite algorithm uses K=max(r,s,4)-1. It is the same residue-radix construction except that, when 0<k<K-k, a mixed-radix expansion with bases (k,k,K-k,K-k) and signs (-,-,+,+) transports H_k more economically. For all other poles use the preceding same-sign construction. Complete the cubic by the same successive radix-K steps.

Exactly four small pairs (3,3),(3,4),(4,3),(4,4) need a separate witness, not a larger cap. Their explicit integer multiplicity tables are PATCHES in the Python checker and independently evaluated in Lean patch33, patch34, patch43, patch44. Negative residues of individual words are allowed: the coefficients of the words, not of their residues, must be nonnegative. All multiplicities, shifts, every residue sum and all four polynomial coefficients are checked by exact integer arithmetic. The solver used to discover these four small tables is not required for verification.

Run the Python script with no arguments, or with inclusive row range arguments to split the finite check. Verified all 255*255=65,025 pairs, including the four patches, and 16 unmixed tail diagnostics up to arms 1000. Also verified 1,500 independent literal-count evaluations for 1<=r,s<=10 (each full interpolation-length range). These checks are independent of any floating point or feasibility solver. The finite computation covers precisely the bounded complement of the analytic theorem.

Lean 4.36.0-rc2 with --trust=0, warningAsError true, passed seven declarations: certificateIdentity, certificateNonneg, quartic (only standard propext, Classical.choice, Quot.sound), and the four exact patches (axiom-free). Lean verifies these algebraic components, not the whole order-polynomial theorem.

## 6. Scope and handoff

The contrast with the [two-offset theorem](four-run-two-offset-agent3.md) is exact: in that even middle-length family the balanced derivative obstruction forces height cap h; for the odd three-offset length the height-minus-one cap always suffices. For arbitrary c, the empty-erosion derivative is (r+c-1)!s!/N!, H_k=rs*prod_(j=1)^(c-1)(r+j)*binom(r-1,k)binom(s-1,k), and the residual polynomial has degree c. For balanced r=s>=c+1, the positive derivative rules out cap h-1 when c is even, but not when c is odd. This is a genuine general obstruction, not a proof of sufficiency for c>=4. Longer chains and nonempty eroded geometry remain separate obligations; do not extend the present proof by assuming polynomial-part positivity. The original Conjecture 6.9 remains already resolved by its earlier disproof; no new count is claimed.
