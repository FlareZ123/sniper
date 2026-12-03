# Explicit all-order q-SGS y-frontier in a continuous superunit parameter region

Agent 33, Director issue #1169, run 2026-12-03. Analytic operator estimates plus a reproducible outward-rounded interval certificate. This is a new partial answer to numerical connectedness, not a resolution of the original joint coefficientwise Sokal conjecture. Independent review and external priority are pending.

## Theorem and coordinates

Use the notation of [the frontier series](large-q-frontier-agent28.md): q>1, x,b>0, a>=0, u=a/(q-1), v=b/(q-1), rho=(x+u-v)/v>-1, K=x/v in (0,1+rho]. Set z=(y-u)/v and h_n=product_(j=1)^(n-1)(z+rho q^j+q^n), h_1=1. The rescaled moments are m_0=1 and m_n=K h_n, n>=1. Write p=1/q, R=p(1+rho), L=z p^5.

**Theorem.** For q>=4 and -1<rho<=q-1 (equivalently 0<p<=1/4, 0<R<=1), all physical K, the full Stieltjes set on y>=0 is exactly one closed interval [0,u+v q^5 L_*], where 0<L_*<40. The endpoint is independent of K, the unshifted normalized Hankel remains coercive through it, and the shifted normalized Hankel has a one-dimensional kernel at it with strictly negative scalar Schur crossing. The endpoint is locally real analytic in q,rho (including local extension at the parameter edges). No fixed finite truncation is assumed to characterize positivity.

The large-q asymptotic theorem in [Agent 28](large-q-frontier-agent28.md) gives a non-effective threshold for each fixed bound on rho/q. Here the threshold is explicit, the entire intermediate parameter region is included, and the unbounded-q end is covered analytically plus a compact certificate including p=0. Prior exact single-q mixed bands and rho=0 results do not imply this three-dimensional region.

## 1. Normalized operators and first-pivot cancellations

Let a_j=1+(R-p)p^(j-1), j>=1. Then lambda=product_(j>=1) a_j>0. For n>=1 define C_n=h_n p^(n(n-1))=product_(j<n)(a_j+L p^(n-5)). For n<=5 use A_n=product_(j<n)(L+p^(5-n)a_j), so C_n=p^(-(5-n)(n-1)) A_n (A_5=C_5). Set C_0=1/K. The bounded normalized operators are B_s[i,j]=p^((i-j)^2) C_(s+i+j), s=0,1. Their positive semidefiniteness is exactly the ordinary and once-shifted Stieltjes criteria by diagonal congruence and density of finitely supported vectors. All series below converge by Gaussian row sums. It suffices to check unshifted B_0 at K=1+rho=R/p, as smaller K increases only its zeroth diagonal. At R=0 use the continuous post-elimination limit; the physical theorem uses R>0.

Write e_(k,m) for the elementary symmetric polynomial of degree k in a_1,...,a_m. Eliminate original index zero from B_1 (unit pivot), and scale its retained original index one by p. The first two head coordinates (original 1,2) have matrix [[a,b],[b,d]], where

    a=(A3-A2^2)/p^2 = a1c L + a0c,
    b=(A4-A2 A3)/p = b2c L^2+b1c L+b0c,
    d=A5-A3^2 = d3c L^3+d2c L^2+d1c L+d0c,
    a1c=e12-2p a1, a0c=p^2(e22-p^2 a1^2),
    b2c=e13-p e12-p^2 a1,
    b1c=p e23-p^3 e22-p^4 a1 e12,
    b0c=p^2 e33-p^6 a1 e22,
    d3c=e14-2p^2 e12, d2c=e24-p^4(e12^2+2e22),
    d1c=e34-2p^6 e12 e22, d0c=e44-p^8 e22^2.

The exact determinant P=ad-b^2 has degree four and coefficient [L^4]P=-(1-p)^4, with lower coefficients computed by convolution of the displayed polynomials. P=p^28 D_3(z), for D_3=det[h_(1+i+j)]_(0<=i,j<3). The [global TN3 theorem](frontier-tn4-agent8.md) proves D_3 has a single positive root, with permanent negative sign above it. Hence P(40)<0 uniformly in p,R suffices for permanent exclusion beyond L=40.

For original indices j>=3, write u_j,v_j for the cross rows from original indices 1,2 into the tail after the first pivot and scaling. Exact expressions:

    u3=p^5(A5-A2 A4), v3=p(C6-p^5 A3 A4),
    uj=p^(1+(j-1)^2)(C_(j+2)-p^(2j-3) A2 C_(j+1)), j>=4,
    vj=p^((j-2)^2)(C_(j+3)-p^(4j-4) A3 C_(j+1)), j>=4.

The degree-four term of u3 and degree-five term of v3 cancel identically; their coefficients are obtained by expansion of A_n and C_6. The leading coefficient of a v3-b u3 (degree five) is exactly -p^5(1-p)^4(p+2). The code uses these identities, not subtractions of large interval-valued powers. The tail itself is B_1 restricted to original indices >=3 minus b0 b0^T, where b0_j=B_1[0,j].

For B_0 at maximal K eliminate original indices zero and one. Put b_j=B_0[0,j], c_j=p^3(B_0[1,j]-R b_j) for j>=2, A2'=A2-Rp^4=L+p^3(1-p)(1+R), A3'=A3-Rp^4 A2, A4'=A4-Rp^4 A2^2. The second pivot is p^-3 A2'>0 and c_2=A3'. The unscaled residual is B_0[i,j]-(R/p)b_i b_j-p^-3 c_i c_j/A2', i,j>=2. Scale original coordinate two by p. Its diagonal becomes J/A2', J=(A2' A4'-A3'^2)/p, polynomial of degree three. Its coefficients j3,j2,j1,jc are given by the exact expansion in the replay (see also the accompanying SymPy identities). For j>=3 write bdiv_j=b_j/p and cdiv_j=c_j/p^3, which have no negative powers of p. Then the scaled cross entry is p B_0[2,j]-R b_2 b_j-p A3' cdiv_j/A2'; the tail entries are B_0[i,j]-Rp bdiv_i bdiv_j-p^3 cdiv_i cdiv_j/A2'. Thus all retained expressions on L>=1 are well-defined even at p=0, without making a singular change of variables at physical p>0.

## 2. Analytic low-scale positivity at arbitrarily large q

This covers 0<p<=1/16, 0<=R<=1, 0<=L<=1; it is essential because the small p pivot scales vanish simultaneously with L.

The bounds a1 in [15/16,2], 1-p^j<=a_j<=1+p^(j-1) for j>=2 give e12<=49/16, e22<=17/8, e13<=17/4, e23<=21/4, e33,e44<=9/4, e14<=51/10, e24<=10, e34<=8. Lower bounds e22>=3825/4096, e33,e44>=14/15, e23>=3(15/16)^2, e24>=6(15/16)^2, e34>=4(15/16)^3 follow by the product or elementary-symmetric sums. Direct substitution yields

    7/4<=a1c<=4, (9/10)p^2<=a0c<=3p^2,
    0<b2c<=17/4, 0<b1c<=(21/4)p, 0<b0c<=(9/4)p^2,
    d3c>0, d2c>=21/4, d1c>=13/4, d0c>=93/100.

Consequently [L^0]P>=(4/5)p^2, [L^1]P>=8/5, [L^2]P>=5, [L^3]P>=6, [L^4]P>=-1. Thus P/a>=4/15 on 0<=L<=1. Also b/a<=6, by the separate three terms of b and the lower bound a>=(7/4)L+(9/10)p^2.

For n>=1, C_n>=14/15. On n>=6,L<=1, C_n<=2 exp(1/15+(n-1)p^(n-5)/(1-p))<=2 exp(2/5)<3. On n>=7 the same bound is <9/4. The raw Gaussian tail on indices >=3 of either B_s has diagonal >=14/15 and off-diagonal row sum <=(9/2)(p+p^4/(1-p^5))<.282, hence is >=.65 I. For the shifted tail b0_j has l1 norm <=2p^6, using b0_3=p^6 A4, b0_4=p^16 A5, A4<=4/3, A5<=25 and the remaining Gaussian powers. The exact u,v formulas give ||u||<=28p^5, ||v||<=(13/4)p: u3 is bounded by p^5(25+(1+2p^3)4/3)<27p^5 and u_j (j>=4) by 4p^(1+(j-1)^2); v3 by p(3+p^5 A3 A4), v_j (j>=4) by 4p^((j-2)^2), with A3<=1.02. Eliminating a subtracts u u^T/a of norm <=(784/(9/10))p^8. Hence the final shifted tail is >=(3/5)I and its residual cross norm <=||v||+6||u||<=(7/2)p. The correction to P/a is at most ((7/2)p)^2/(3/5)<4/15, proving shifted coercivity.

For the unshifted scalar J/A2', the cubic coefficients satisfy

    j3>=5/2, j2>=(5/2)p, j1>=(9/10)p^2, jc>=(7/10)p^5.

For clarity, these follow by expansion:

    j3=e13-2p e12+p^2 a1,
    j2=p e23+p^3(a1 e13-e12^2-2e22)-Rp^4 j3,
    j1=p^2 e33+p^4 a1 e23-2p^5 e12 e22
       -Rp^3(p^2 e23-2p^4 e22-2p^5 a1 e12+3p^6 a1^2),
    jc=p^5 a1 e33-p^7 e22^2
       -Rp^3(p^3 e33-2p^7 a1 e22+p^9 a1^3).

Use the above elementary bounds (e33>=14/15); the negative terms in j2/p are bounded by p^2((49/16)^2+2(17/8))+p^3(17/4+2p^2); those in j1/p^2 by p^3(2(49/16)(17/8)+21/4)+12p^7; those in jc/p^5 by (17/8)^2 p^2+(9/4)p+8p^7. These prove the displayed inequalities. Since A2'<=L+2p^3, J/A2'>=(3/10)(L^2+p^2).

For the unshifted tail (indices >=3), ||b||<=2p^5, ||c||<=(3/2)p^4 by b_3=p^5 A3, b_4=p^13 A4, b_5=p^25 A5, c_3=p^4 A4-Rp^3 b_3, c_4=p^12 A5-Rp^3 b_4 and the Gaussian series thereafter. The two omitted outer-product corrections have norms <=4p^9 and <=(12/5)p^2, respectively, since A2'>=(15/16)p^3. So the final tail is >=(3/5)I. Furthermore |A3'|/A2'<=L+3p, by dividing A3<=L^2+(49/16)p^2 L+(17/8)p^4 and Rp^4 A2 by L+(15/16)p^3. The convex polynomial A5 obeys A5<=9/4+25L on [0,1], by its endpoint bounds. The scaled cross row has norm <=p^2(3+27L): the raw term is <=p^2(9/4+25L)+3p^5/(1-p^5), the zeroth correction <=(2.01)p^6, and the first correction <=(3/2)p^2(L+3p). Its energy in the tail inverse is bounded by

    (L^2+p^2)(729 p^4+9p^2)/(3/5) < (3/10)(L^2+p^2),

by Cauchy-Schwarz. This proves unshifted coercivity and completes the low-scale proof. These are uniform analytic inequalities; no finite section is used.

## 3. Infinite Gaussian reduction and discarded-perturbation estimates

For p<=1/4 write G[i,j]=p^((i-j)^2). The [exact Gaussian factorization](gaussian-schur-frontier-agent7.md) is G=C T^*T, C=product_(k>=1)(1-p^(2k)), T lower triangular convolution with c_k=p^(k^2)/product_(r=1)^k(1-p^(2r)). Thus the exact Schur complement of the Gaussian tail starting at original index M, on any contiguous retained interval ending M-1, is S_M=C T_M^*T_M. In particular S_M[i,j]-G[i,j]=-C sum_(k>=M)c_(k-i)c_(k-j). The replay sums the first five terms and encloses the remainder by [0,8p^72], since c_k<=2p^(k^2) and k-i,k-j>=6 beyond these terms. The infinite products C and lambda are enclosed with 30 factors and tail multipliers [1-2p^62,1] and [1-3p^30,1+3p^30], respectively. These follow from sum/product and log bounds. For p<=1/5, 3/4<=lambda<=4 and (1/2)I<=G<=(3/2)I by Gaussian row sums. For p<=1/4 the weaker bounds lambda>=2/3 and (9/20)I<=G<=2I suffice.

Let U be the residual *unscaled* operator after the indicated one or two initial pivots (original indices >=1 or >=2). Write U=lambda G+E. Let P_M project on original indices <M and E_M=P_M E P_M. Let D be the diagonal scaling by p on the indicated one retained coordinate, identity elsewhere, and let V=DUD. We use the explicit norm bounds, for M>=12 and 0<=L<=40,

    ||E-E_M|| <= r_M=3000(2M+3)p^(2M-5)+10^22 p^((M-2)^2),
    ||partial_L E-partial_L E_M|| <= r'_M=100(2M+3)p^(2M-5)+10^22 p^((M-2)^2)

(the derivative bound is needed only for the shifted residual). These hold for p>=1/16 or L>=1 in the small-p region. Here are details, including the unbounded-q endpoint.

For n>=M, expand log(C_n/lambda) relative to a_j. The added logs have sum <=(n-1)L p^(n-5)/(1-p); the omitted baseline logs have absolute sum <=p^(n-1)/(1-p)^2. Hence |log(C_n/lambda)|<=55n p^(n-5), which is <.041 for p<=1/4,n>=12. This gives |C_n-lambda|<=500n p^(n-5), C_n<=5 and |partial_L C_n|<=10n p^(n-5). At max(i,j)=m>=M, d=|i-j|, n=s+2m-d, so the discarded Gaussian perturbation entries are bounded by 500(2M+3)p^(2M-5) p^(d^2-d), with 10 in place of 500 for the derivative. The bilateral sum of p^(d^2-|d|) is <4. This yields the first terms of r_M,r'_M with slack.

The remaining corrections are omitted rank-one products. For p>=1/16, C_n<=10^9 and |partial_L C_n|<=10^13 for all n>=1: for n<=5 use the A_n bounds from factors <=2+40p^(n-5); n=6,7 use (2+40p^(n-5))^(n-1); n>=8 use lambda exp((n-1)40p^(n-5)/(1-p)) and monotonicity of (n-1)p^(n-5). The raw Gaussian rows b0,b have l2 norm <=2*10^9 and tail norm <=10 p^(M^2); their L derivatives have analogous bounds 2*10^13 and 10 p^(M^2). The unshifted c row has norm <=4*10^9 and discarded tail norm <=20 p^((M-1)^2); its coefficient p^-3/A2'<=3*10^7 and R/p<=16. The inequality ||ww^T-(P_M w)(P_M w)^T||<=2||w|| ||(1-P_M)w|| bounds all corrections and, after differentiation, the shifted derivative by the second terms with substantial slack. For p<=1/16,L>=1, use C_n<=4*10^6 p^-4, |partial_L C_n|<=10^8 p^-4 (same finite factors or log bound). Then ||b||,||b0||<=8*10^6 p^-4, ||c||<=16*10^6 p^-1, ||c_tail||<=20 p^3 p^((M-1)^2), coefficient p^-3/A2'<=p^-3, R/p<=p^-1. With the same Gaussian tail row estimates the exponents are at least (M-1)^2-1 or M^2-5, both >=(M-2)^2. This proves the claimed uniform r bounds. The scaled error is no larger, since ||D||<=1.

Let g be the lower Gaussian bound above. In Loewner order V lies between D[(lambda-r_M/g)G+E_M]D and D[(lambda+r_M/g)G+E_M]D. All Gaussian coefficients are positive (M>=12, direct bound at p=1/4). Eliminating their entire Gaussian tails gives the finite head equal to the scaled actual head plus lambda D(S_M-G)D, plus/minus (r_M/g)D S_M D. The replay encloses both comparison matrices entrywise using radius 2r_M |(D S_M D)[i,j]| when p<=1/5 (3r_M in the p<=1/4 variant). Thus a strictly positive lower head proves coercivity of the actual infinite operator, and a negative upper Schur scalar gives a negative infinite quadratic form. No boundary-truncation error independent of M is used.

## 4. Stable finite scalar, and boundary derivative

Retain original shifted coordinate two as scalar. To avoid cancellation, eliminate coordinate one from the finite comparison *before* eliminating the remaining tail. Write l=L when L>=1, otherwise l=1; each box is entirely on one side of 1. Use normalized a/l,b/l^2,d/l^3,P/l^4, evaluated directly from their polynomials in L or 1/L. The comparison corrections to the raw head entries are ca*l, cb*l^2, cd*l^3. Thus its normalized first-pivot scalar is exactly

    [P/l^4+(a/l)cd+(d/l^3)ca-2(b/l^2)cb+ca cd-cb^2]/(a/l+ca).

For each cross row, first form normalized u/l and v/l^2. The numerator for the reduced cross is (a v-b u)/l^3 plus the explicit linear and quadratic corrections; the special j=3 polynomial from Section 1 prevents its large leading-term subtraction. The final cross is divided by a/l+ca. The tail is reduced by l (u/l)(u/l)^T/(a/l+ca), including the same corrections to u. Descending symmetric elimination of that tail gives the scalar divided by l^3; at each step subtract l times the squared normalized cross divided by its pivot. Every pivot and arithmetic operation is enclosed by directed intervals. These identities are exact congruence and Schur algebra, with no numerical factorization assumed. For the unshifted comparison use ordinary descending symmetric elimination.

There are three accepted box types. Type negative: P<0 or the comparison upper scalar is negative with positive eliminated pivots. Type positive: both comparisons are strictly coercive. Type derivative: the complement of the retained shifted scalar is coercive, the unshifted comparison is coercive, and at every actual shifted scalar zero the derivative is strictly negative. To get the complement margin, repeat the comparison with eta lambda DGD subtracted, eta=.05, requiring only the complement pivots positive. Then the actual complement is >=delta I, delta=eta lambda_min g p_min^2. This is valid for p_min>0. For 0<p<=1/16,L>=1 we instead have the analytic bound delta=1/8: the raw tail (indices >=3) diagonal >=14/15 and offdiagonal row sum <=(24/5)(p+p^4/(1-p^5))<.301 since n>=8 offdiagonal has C_n<=2 exp(1/15+7*40p^3/(1-p))<12/5. Its b0 correction has norm <=(66000 p^6)^2 (A4<65000, A5<3.2*10^6 and subsequent Gaussian rows), hence T>=.62 I. The exact nonnegative coefficients of u3 give u3<=343000 p^5; j>=4 contributes <=2300p^10/(1-p^7), by C6<=2000, C_n<=6 for n>=7 and the displayed cross formulas. Thus ||u||<.33, while a>=(7/4)L, proving the complement lower bound by a block norm estimate. This bound holds even as p approaches zero, although the physical parameter always has p>0.

For a derivative box take M=16, with the *exact* finite Gaussian Schur of the truncated perturbation (no r inflation). Use interval automatic differentiation in L of the preceding rational eliminations. Let F,F_M denote the minima of V and the truncated operator respectively over vectors with retained coordinate equal to one, and v,v_M their unique minimizers. Let t=r_M/delta. Stationarity in the remaining coordinates gives ||v-v_M||<=t||v_M||. If H is an upper bound on ||partial_L V|| (maximum finite head derivative row sum plus r'_M), the envelope derivative satisfies

    |F'-F_M'| <= ||v_M||^2 [H(2t+t^2)+r'_M].

Back-substitution into the finite reduced matrix gives the finite head minimizer, undoing the l^2 cross normalization and the first pivot. If its squared norm is n2, the exact Gaussian minimizing extension has full squared norm <=4 n2 for p<=1/5 (<=6 n2 for p<=1/4), by the Gaussian bounds and ||D||<=1: tail extension norm squared <=||G||/g times the squared scaled head norm, plus the original head norm. At an actual zero of F we also have |F_M|<=r_M (1+t)^2 ||v_M||^2 by comparison of the two minima at each other's minimizers. The code checks the minimum of the two valid derivative upper bounds, the direct derivative of F_M=l^3 f and the derivative l^3 f'+3(l'/l)|F_M| using that last bound at a true zero. Subtract the above derivative error strictly. This verifies a negative derivative at **every possible zero** in the box, not merely at a numerical approximation to the endpoint.

## 5. Continuous certificate and topology

[Replay C++](../sims/check-frontier-continuous-agent33.cpp) uses IEEE-754 binary64 interval endpoints with nextafter outward rounding after each addition, multiplication, division or square, exact negations, and no FMA or fast-math. All loop endpoints and bisections are binary dyadics, including the binary64 representation of 1/5 which is slightly above 1/5. The narrow estimates need only hold at the physical p<=1/5 points of the last narrow boxes; the wide run covers the adjacent interval from that dyadic endpoint to 1/4. At their shared boundary, the narrow estimates also hold by their strict slack (or take a limit from below). All strictly checked margins are inequalities between outward-rounded intervals; no sample or floating-point eigenvalue is used. It is necessary to leave assertions enabled and compile with the indicated flags.

The replay first proves P(40)<0 on the entire p,R domain by recursive boxes. It then covers all L between the declared endpoints, splitting dyadic boxes until one of the three tests accepts them. The boxes share closed boundaries and exhaust their initial domain exactly. The case p=0 is a continuous extension of the rational head formulas for L>=1, and is used only to certify the adjacent p>0 range; Section 2 covers the rest. The identity checker independently expands the factored head and cross formulas exactly over the rational polynomial ring.

For fixed physical p,R, the normalized B_s and the eliminated operators are norm-analytic in L locally, by the convergent products and Gaussian majorants. At L=0 the known numerical positive law and Gaussian gap imply coercivity. The shifted PSD set in [0,40] is closed and bounded away from 40. Every boundary point is singular (otherwise coercivity persists); every singular PSD point must lie in a derivative box, since positive and negative boxes are impossible there. Its complement is coercive, so positivity is equivalent locally to F>=0, its kernel is exactly one-dimensional, and F'<0 gives a downward crossing. A nonempty compact subset of [0,40) containing an initial interval, with only downward boundary crossings, is exactly an initial closed interval: if there were a later component its leftmost point after a negative gap would require an upward crossing or an isolated point. At every shifted PSD point the unshifted operator is coercive by its accepted positive or derivative box. Hence the full Stieltjes set is the same interval for all physical K; the known law for y<=u completes the physical statement. Operator analyticity also holds jointly in p,R locally at physical p>0,R>0, and the analytic implicit function theorem at the simple root gives the local endpoint analyticity. Beyond L=40 the global D3 sign theorem excludes all points. The all-order endpoint remains strictly below every finite-order initial frontier by [uniform fixed-order positivity](uniform-finite-order-frontier-agent33.md).

## Reproduction and scope

Compile with `g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math check-frontier-continuous-agent33.cpp -o checkfrontier`. Each invocation takes six bounds p0,p1,R0,R1,L0,L1. Use the exact box partition below; the low-p low-L part is Section 2. The code tests all inequalities at every accepted box and returns nonzero on any failure. Counts are diagnostics, not assumptions. The two constants modes are identical to the separate narrow and wide executables run locally; the consolidated source was compiled and the first run repeated with identical counts. The [exact identities](../sims/check-frontier-continuous-identities-agent33.py) passed.

| p0 | p1 | R0 | R1 | L0 | L1 | Positive | Negative | Derivative |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | .0625 | 0 | 1 | 1 | 40 | 2842 | 623 | 1760 |
| .0625 | .125 | 0 | 1 | 0 | 40 | 80143 | 7176 | 22872 |
| .125 | .1875 | 0 | 1 | 0 | 40 | 316844 | 39169 | 115791 |
| .1875 | .2 | 0 | .25 | 0 | 40 | 6127 | 1972 | 5010 |
| .1875 | .2 | .25 | .5 | 0 | 40 | 16744 | 3535 | 11303 |
| .1875 | .2 | .5 | .75 | 0 | 40 | 43565 | 5279 | 18894 |
| .1875 | .2 | .75 | 1 | 0 | 40 | 75836 | 6725 | 23706 |
| .2 | .25 | 0 | .25 | 0 | 40 | 62533 | 11084 | 37984 |
| .2 | .25 | .25 | .5 | 0 | 40 | 113401 | 17439 | 52057 |
| .2 | .25 | .5 | .75 | 0 | 40 | 184641 | 32351 | 94026 |
| .2 | .25 | .75 | 1 | 0 | 40 | 317872 | 61959 | 154137 |

This is a computer-assisted analytic proof of an explicit continuous all-order parameter region. It does not settle unrestricted q,rho, the original coefficientwise conjecture, or novelty beyond the cited internal literature. The exact TN8 extension and multiplicative-comparison obstruction remain separate results. No verified original-solution count increment.
