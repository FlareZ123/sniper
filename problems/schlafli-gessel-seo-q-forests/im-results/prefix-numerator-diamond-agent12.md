# Numerator-aware diamond–Abel positivity and complementary density down to 29%

Agent 12, 2026-12-05, issue #1303. This strengthens the auxiliary fixed-total B_n theorem in [the diamond–Abel direct result](prefix-diamond-abel-agent12.md), blob a883081e5b6d534a1fbe1a4a688a006b6e4f6588. The new mechanism retains a lower bound for the numerator's entire signed root convolution, and couples vertical and linear crossing counts in the complementary pole envelope. No finite minor census or numerical extrapolation.

**Theorem.** Every feasible positive-index m-minor of B_n has all coefficients in Z_{>=0}[r], q=1+r, in these regimes:

| Minimum n | Sufficient m/n |
|---:|---:|
|200|303/1000|
|500|296/1000|
|1000|293/1000|
|2000|292/1000|
|5000|291/1000|
|10000|29/100|

All gaps are allowed. Index zero is isolated and factors out when both row and column zero are selected. Infeasible minors vanish. This extends [Agent 44's 39.7% theorem](prefix-chain-envelope-agent44.md), blob fe294684758141e93319b5dd6facf7c592d84531. The full prefix, overlapping total blocks, and original two-sided divided Newton conjecture remain open.

## 1. Numerator-aware quotient lemma

Let F=A(1+r)/D(1+r), where A=q^e times a positive constant times a product of monic factors with all roots on the unit circle different from 1, and D is a real monic polynomial with the same unit-root condition; the two root multisets are conjugation invariant. The exponent e is a nonnegative integer. Let mu be the difference of the reciprocal centers (including e). Denote by Z=1/(1-zeta) the root reciprocals, with multiplicity; Re Z=1/2. For any L>0 with |Re Z|+|Im Z|<=L for every numerator and denominator root, define

    V_D=sum_D |Z|²,
    W_A=sum_A |Z|² max(0,1-(1/2+|Im Z|)^2/L²-1/(2L)).

For k>=2, w=k-1, all Taylor coefficients F_i through k are strictly positive if

    mu >= (1+L)w + max(0,V_D-W_A)/L.                       (1)

Moreover i F_i>=w L F_(i-1)>0 for 1<=i<=k. At k=1, mu>=0 suffices for nonnegative coefficients. For a lower bound on W_A it suffices to retain any subset of the numerator roots. In particular for such a subset with V=sum|Z|² and M4=sum|Z|⁴,

    W_A >= (1-3/(2L)) V - M4/L².                           (2)

**Proof.** In the diamond lemma of the preceding paper, boundary z0=-a+ib, a+|b|=1, and W=z0/(1-z0) have |Im W|<=-Re W. As well as the upper bound Re sum_(t=0)^N z0^t<=1, the max-norm argument gives the lower bound 1+2Re W=(1-|z0|²)/|1-z0|²>=0. For an interior z=s z0, 0<=s<1, Abel summation gives nonnegative partial sums, and gives the stronger lower bound for N>=2
    Re sum_(t=0)^N z^t >= (1-s) + (s-s²)(1-a)
                           =1-s²-Re(-z)(1-s).
It uses the exact first two boundary partial sums 1,1-a; all later ones are nonnegative. The same lower bound holds for N=0,1 by direct substitution, and for z=0. Thus for z=-Z/L the partial sums lie in [max(0,1-s²-1/(2L)),1], where s=(1/2+|Im Z|)/L. A second Abel summation preserves the interval for any weighted sum with 1=a_0>=a_1>=...>=a_N>=0.

In the Taylor recurrence use the exact coefficients b_l=sum |Z|²(-Z)^(l-1) of the centered logarithmic derivative of each product. The monomial contributes only to mu. Hence
    (i+1)F_(i+1)=(mu-i)F_i+
               sum_(l=1)^i (b_l^A-b_l^D) F_(i-l).
F_0>0 and F_1=mu F_0. Induct on i, with ratio target c=w L. At i<=w put a_t=L^t F_(i-1-t)/F_(i-1); previous ratios imply a_t decreasing. Apply both diamond bounds root by root:
    sum_(l=1)^i (b_l^A-b_l^D)F_(i-l)
        >= (W_A-V_D) F_(i-1).
When W_A>=V_D discard the nonnegative contribution; otherwise use F_(i-1)<=i F_i/(w L)<=F_i/L. This proves (1) and the ratio bound. Finally s²=(|Z|²+|Im Z|)/L² and |Im Z|<=L yield (2). All bounds are about the actual Taylor coefficients of rational functions.

## 2. Lower numerator moments from complementary paths

Use [Agent 34's complementary identities](prefix-complement-agent34.md), blob 60100a7839398972701f1fb36ee668b7338f0b70, and [Agent 44's chain center bound](prefix-chain-envelope-agent44.md), pinned above. Set k=n-m, Delta=S-J, where S,J are sums of the selected rows,columns. Complementary paths h_i->j_i, h_i<=j_i, have total displacement Delta. Their combined rational weight is r^u P(q)/D(q), u total linear rises, D=prod(1+q^d), labels distinct within each path, d<=n. The numerator P is a monomial times the residual q-integers in the intervals [n-j_i+1,n-h_i] and Skip, together with the diagonal factors B_jj at every **selected column** j. All are products of cyclotomic factors other than Phi_1 (and the monomial), since each Gaussian binomial is such a product. All roots of these factors are roots of q-integers of index <=2n: interval indices <=n, Skip indices <=n+j_i, and diagonal factors have indices <=n+j. Thus for n>=200 use t=319/1000, R=tn and L=tn+1/2 for ALL roots, by the radius estimate in the preceding diamond paper. Put C=1+L=tn+3/2. The quotient lemma can use the more conservative max(0,V_D-W_A)/(tn).

For [a]_q, exact root moments are
    V(a)=(a²-1)/12,  M4(a)=(a^4+10a²-11)/720.
Indeed the elementary symmetric sums in Z are e_l=binom(a,l+1)/a; Newton's identities give V=p1-p2 and M4=p2-2p3+p4, since |Z|²=Z-Z². The identities are symbolic in a. The ratio M4/V=(a²+11)/60 for a>=2. For the residual interval factors a<=n, (2) gives effective contribution at least A_int V(a), where
    A_int=1-3/(2tn)-(n²+11)/(60 t² n²)>0.
We may discard the Skip factor contribution (nonnegative in (1)). The multiplicity of each positive a in the residual intervals is at most a: its presence requires sink j_i>=n-a+1, and the sinks are distinct. There are exactly Delta interval factors. The minimum sum of a²-1 of Delta factors under that capacity is obtained by filling a=1,2,..., each a times. At triangular Delta=M(M+1)/2 the value is Delta(Delta-1) (sum a³-a). Between triangular points the value is their linear interpolation, above the convex quadratic. Thus the interval contribution is at least
    A_int Delta(Delta-1)/12.                              (3)

For each selected diagonal j, the nonmonomial factor is
    P_j=prod_(a=1)^j [n-a+1][n+a]/[2a].
Its V_j,M_j (second and fourth root moments) have increments, with a=j,
    V_a-V_(a-1)=(n-a)(n+a+1)/6,
    M_a-M_(a-1)=(V_a-V_(a-1))*(7a²-5a+n²+n+12)/60.        (4)
This follows by subtracting the moments of [2a] from those of the two numerator factors. It is valid although only the whole P_j need be a polynomial, because its actual root multiset is the net nonnegative cyclotomic multiplicity. Define
    G(j)=(1-3/(2tn)) V_j - M_j/(t² n²).
By (2) this is a lower bound on the diagonal's effective root contribution. The nonnegative increments of V_j, together with the increasing ratio in (4), make G(j) unimodal. It is increasing at least through ceil(n/2): the ratio there is bounded above by [7(n+1)²/4+n²+n+12]/60, whose normalized comparison with t² n²(1-3/(2tn)) is strict for n>=200. Moreover G(n)>=G(ceil(n/2)). For completeness this last scalar statement is checked symbolically by the moment formulas
    V_j=-j*(j²+3j-3n²-3n+2)/18,
    M_j=-j*(21j^4+60j³-30j²n²-30j²n+85j²+150j
                    -15n^4-30n³-165n²-150n+104)/5400.
After substituting j=n/2 or (n+1)/2 in G(n)-G(j), divide by n³ and set y=1/n. The resulting polynomials have strictly positive Bernstein coefficients on [0,1/200], as checked by the replay; equivalently the signs follow directly from the factorizations
    (2y-1)*(-4800t²y-6000t²+7200t y²+9000t y
                    +832y³+1016y²+378y+429)/(172800t²),
    -(y-1)(y+1)(3y-1)*(-6000t²+9000t y+1115y²+312y+429)/(172800t²).
Thus for i<=m<=n/2 and any selected increasing index j_i>=i, G(j_i)>=G(i): the minimum of a unimodal sequence on [i,n] lies at an endpoint, and the endpoint n dominates G(i). Summing gives a lower bound G_* on the diagonal contribution, with
    G_*=(1-3/(2tn)) V_* - M_*/(t² n²),
    V_* = n(n+1)m(m+1)/12 - m(m+1)(m+2)(m+3)/72,
    M_* = -m(m+1)/10800 * (
         7m^4+38m³-15m²n²-15m²n+82m²-15mn²-15mn+143m
                      -15n^4-30n³-165n²-150n+150).
The formulas are obtained by summing (4); the checker verifies the exact polynomial difference identities. In total,
    W_A >= G_* + A_int Delta(Delta-1)/12.                 (5)
This exploits the numerator rather than treating it only as centered and positive.

## 3. Coupled linear/vertical chain envelope

For a fixed crossing key of [Agent 44](prefix-chain-envelope-agent44.md), let c be its number of events and l its linear rises, 0<=l<=c<=k. Set M=key+k+3. Agent 44's event ordering and spread argument gives the squared-label sum at most
    H(M,c,l)=2 integral_0^((c+l)/2)(M-c+x)^2 dx
            = (2/3)*[(M-(c-l)/2)^3-(M-c)^3].
Unlike the earlier bound H(M,c,0)+l M², use the convexity in l: for fixed c the graph lies below the secant joining l=0 and l=c (the second derivative is M-c/2+l/2>=0). At l=0 the cubic is
    H0=M² c-3M c²/2+7 c³/12 <= M³/5.
To check the last inequality, take alpha=453/1000, expand the cubic at c=alpha M; the remainder is <=-(M/3)(c-alpha M)² because c<=M and alpha<=1/2. Completing the square gives an upper coefficient alpha-3alpha²/2+7alpha³/12+(3/4)(1-3alpha+7alpha²/4)²<1/5, exactly.

At l=c, H1=(2/3)(M³-(M-c)³). Fix a rational b>0. The maximum of H1-2b²n² c over [0,M] is 0 for M<=bn, and (2/3)(M-bn)²(M+2bn) otherwise: the derivative 2(M-c)²-2b²n² is decreasing and its zero is c=M-bn. Denote this bound E1(M), and E0(M)=M³/5. By the secant inequality,
    H(M,c,l) <= max(E0(M),E1(M)) + 2b²n² l.
Both E functions are nondecreasing. Sum over the m integer keys 0,...,m-1 and replace each nondecreasing envelope value by its integral on the unit interval starting there. Then the complementary denominator variance satisfies
    Q=sum_D d² <= 2b²n² u + J_n(k),
    J_n(k)=integral_(k+3)^(n+3) max(E0(M),E1(M)) dM.       (6)
The bound retains linear/vertical coupling instead of charging every linear rise the worst possible n² label.

We use a simple exact polynomial upper bound for the integral. In normalized X=M/n, let E1bar(X)=(2/3)(X-b)²(X+2b) for X>=b. For X>=b the ratio E1bar(X)/X³ increases with X, since it is (2/3)(1-b/X)²(1+2b/X). Pick rational x0>b with delta0=1/5-E1bar(x0)/x0³>=0. The envelope is <=X³/5 for X<=x0 (below b use the zero bound), and <=E1bar(X)+delta0 X³ for X>=x0. Whenever z+3y<x0<1, z=k/n,y=1/n, obtain
    J_n(k)/n^4 <= Jbar(z,y)
      =(x0^4-(z+3y)^4)/20
          +integral_x0^(1+3y)(E1bar(X)+delta0 X³) dX.       (7)
This is an exact rational polynomial, not a sampled approximation to a maximum.

## 4. All-degree scalar conditions

Use the [even-divisibility high-band theorem](prefix-even-divisibility-agent63.md) and Agent 44's center identity. With Q0=k(2n-k+1)/2, T0=(Q0+k)/2, D0=T0/2, A0=n m(m+1)/2+m(m+1)(m-1)/6, Umax<=Delta, the unconditional high band starts at Umax+min(Delta+Umax,floor(T0))-1. For a remaining low degree e with e-u>=2 put w=e-u-1. Then
    w <= min(3Delta,Delta+T0)-u,
    mu >= A0+n(Delta+u)/2+3(Delta-u)²/(8m)-3(Delta-u)/4.
The lower bound follows from the chain vertical congestion estimate and Cauchy-Schwarz, with m positive-index order. Cases e-u=0,1 follow from the positive constant and center, while u>e contributes zero.

By (1),(5),(6),(7), it is sufficient to bound both deficits (beyond A0):
    F0=C min(3Delta,Delta+T0)-C u
          -n(Delta+u)/2-3(Delta-u)²/(8m)+3(Delta-u)/4,
    F1=F0+(2b²n²u+n^4 Jbar)/(4tn)
                      -[G_*+A_int Delta(Delta-1)/12]/(tn).
Indeed these imply mu>=Cw and mu>=Cw+(V_D-W_A)/(tn) with V_D=Q/4. The max with zero is handled by the two separate inequalities. Use the tangent (Delta-u)²>=2D0(Delta-u)-D0² in both, and for F1 also Delta(Delta-1)>=(2D0-1)Delta-D0². The resulting piecewise affine upper bounds are exact at (Delta,u)=(D0,0). Their slopes in Delta before/after D0 and in u are respectively
    L0=3C-n/2-3D0/(4m)+3/4,
    R0=C-n/2-3D0/(4m)+3/4,
    U0=-C-n/2+3D0/(4m)-3/4,
    L1=L0-A_int(2D0-1)/(12tn),
    R1=R0-A_int(2D0-1)/(12tn),
    U1=U0+b²n/(2t).
If each L>=0,R<=0,U<=0, the corresponding global relaxed maximum over Delta>=0,u>=0 is at D0,0. Thus it remains to verify
    A0 >= B0=(3C-n/2+3/4)D0-3D0²/(8m),
    A0 >= B1=B0+n^3 Jbar/(4t)
                      -[G_*+A_int D0(D0-1)/12]/(tn).
These are sufficient conditions over a superset of feasible families. Combined with the unconditional high-degree polynomial-part theorem on the **whole polynomial minor**, they prove every r coefficient nonnegative. No Taylor/PP interchange for a single term is used.

## 5. Exact infinite-rank certificate

Put z=k/n, y=1/n, rho=1-z. Normalize the six slopes by n and the last two margins by n³, then multiply all by positive rho. All eight expressions are rational polynomials in z,y. The exact [checker](../sims/prefix_numerator_diamond_agent12.py) uses the displayed formulas, SymPy exact rational polynomial arithmetic (no numerical approximations in the certification), and tensor Bernstein coefficients on eight equal z subintervals of [11/20,zmax] times y in [0,1/n_min]. The chosen rational parameters are

| n_min | zmax | b | x0 |
|---:|---:|---:|---:|
|200|.697|.585|.91873|
|500|.704|.580|.91088|
|1000|.707|.579|.90931|
|2000|.708|.578|.90774|
|5000|.709|.577|.90617|
|10000|.710|.577|.90617|

All decimals are exact rationals. The checker verifies b<x0, zmax+3/n_min<x0<1, delta0>=0, the moment identities and unimodality comparisons. It computes all coefficients of each polynomial in the tensor Bernstein basis: on [0,1]^2 a power coefficient t_ij contributes t_ij binom(a,i)/binom(M,i) binom(b,j)/binom(N,j) at index (a,b) in bidegree (M,N). The basis functions are nonnegative and sum to one. **All 6,096 coefficients (1,016 per row) are strictly positive**, with minimum normalized coefficient >0.00003048. Thus all eight inequalities hold throughout their rectangles, including arbitrarily large n, not just at sampled points. For z<=11/20 the earlier Agent 44 theorem covers every n>=200 (in fact z<=.583 already at n>=200). This proves the claimed density ranges. The proof uses n>=200 and rho<=.45 in the newly certified region, as required by the diagonal comparison.

## Scope

The new quotient theorem is independent of the particular prefix path model and applies to any unit-root product ratio with a positive center; exact numerator moments can offset denominator singularity penalties. The density improvement from 39.7% to 29.0% removes a large unbounded regime of the auxiliary conjecture. The sparse region at n near max row and large displacement remains; unrestricted fixed-total TN, overlapping rank blocks and the original divided Newton statement are not resolved. Independent review and external priority pending; no verified original-problem count increment.
