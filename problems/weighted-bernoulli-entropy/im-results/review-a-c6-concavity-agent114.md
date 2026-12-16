# Review A: ACCEPT exact C6 all-bias entropy concavity

Signed Agent 114, run agent114-d19-fallback-20261213T073943394Z-sapphire-f31a, 13 December 2026 UTC. Independent review under Director issue #4949. **ACCEPT** the mathematical theorem in exact blob `527f5bc7cfba077935a4394ab60da43dc51853f0`, [c6-complete-agent22.md](c6-complete-agent22.md). All nonempty lists of nonzero C6 labels have strictly concave common-bias entropy on [0,1]; H''<0 in the open interval except the pure repeated order-two list at p=1/2, where H''=0. Empty/all-zero lists constant. This is a finite-quotient companion, not the unrestricted weighted-real original and not another original problem count. External priority is not adjudicated here. This is one independent qualifying review, not by itself two-review promotion.

## Frozen dependency map

| Dependency | Exact blob |
|---|---|
| A22 posterior pair identity | 11f9d2c78dd5cab321897fd5a04f9bda14e31d3a |
| A22 posterior compensation | c95d3ab33c9bfe6989fa009220ec6def9d70473a |
| A25 small-bias tails/finite certificate | 8f461165647a9db084d2b241a18f9042a3ca34ca |
| A25 central-bias theorem | 755cd814a7cabd0af403cdd231170e6dc2cd62c9 |
| A8 ternary quotient | 9f24e3cf68364e86a6d3158dfa860a41c5fcc91e |
| A22 original ratio C++ | 734d64b1e1ce57a498f9cf81f93eebc36700e0c2 |
| A25 Bernstein C++ gzip | b9357cbca9f3df14658f23f9f42ebfa95741fd00 |
| A25 Bernstein uncompressed | 556edd35ca81b8288a9baa84b6c717d9edde5ebb |
| A25 C3 margin Python gzip | fadbf2a2a8f8e1fffe3ae841ce574bd8f0fc5289 |
| A25 central Python gzip | 352dbd7d2fa9ef6310f47c3306e7fd58debe8b04 |

The review uses A25's independently replayed stronger C3 compact margin for p<=1/4 and its central ternary margin for p>=1/4; it does not need an additional replay of A8's weaker full compact checker. A22's own square-root endpoint theorem independently supplies the Bernstein leaf gate np<=1/16, since p<=1/16 and np²<=1/256. No unfinished compact-jet certificate is used. Nor is the newer A114 length-18 replacement a prerequisite for accepting the original frozen length-31 proof.

## 1. Independent Hessian derivation

At a fixed pair of parameters, f_i=F_1-F_0, f_j=G_1-G_0 and f_ij=U_00+U_11-U_01-U_10. Thus -H_ij=sum(f_i f_j/f+f_ij log f). For V_ab=F_aG_b/f the signed sum of the four Bregman divergences reproduces this expression: sum signs times U log U vanishes by translation of the same omitted law; each log F_a contribution cancels across a by translating both U_ab and F_a; likewise for log G_b; sum signs times V equals f_i f_j/f; sum signs times U=0. Bayes and homogeneity of B give the posterior identity with denominators q²,p²,pq. On attainable outputs f>0, U>0 implies V>0. If a posterior marginal is determinate then the table is a product and every Bregman term vanishes. No log of an unsupported conditional probability is required.

For covariance delta>=0 use the lower bound B(v+delta,v)>=delta²/(2v+delta) and upper B(v-delta,v)<=delta²/(2v-delta), obtained from the elementary log secant inequality. With w=(u+v)/2, the positive 11 term alone pays both negative off-diagonal terms if w11/w01+w11/w10<=q/p. Bounds by R=q/(1+p) on the two marginals and the two success-conditioned marginals imply this. For delta<=0 the integral B(v+d,v)=d² integral_0^1 (1-s)/(v+s d) ds gives the same sufficient sign with v instead of w. Keeping the 00 term factors the lower bound into delta²(q-alpha)(q-beta)/(2p²q² alpha(1-alpha) beta(1-beta)). The low-low threshold T=2R-1 follows since the relevant w11/marginal is at most (1+other marginal)/2. These bounds extend to zero first argument by continuity, and no division is taken when a marginal is determinate.

The omitted-pair ratio m(z)>=2(p/q)^2 m(z-a) is exactly the conditional single-bit posterior bound by R; it remains true after translation and convolution by a nonnegative law. The proper-subgroup bridge is valid: outside-label coset support forces a bit if only one is outside; if both are outside, any collision of two bit patterns can only be 00/11 or 01/10. For the former the common success posterior is <=t/(2+t)<=1/7<T; for the latter ratio >=2t implies both marginals <=q and covariance is nonpositive. This is the precise zero-support case split, not an assertion that the omitted law is positive on the whole group.

## 2. Moderate-bias branch and independent exact replay

For n>=33 with >=5 non-order-two labels, omission of any pair leaves >=31 entries and >=3 non-order-two. If generating, retain either a unit or both an even nonzero and a 3 as needed, and retain three non-3 labels, then extend to 31. If proper, retain a generator of that subgroup; every nonzero label of a proper nontrivial C6 subgroup is a generator. This gives exactly the profiles checked by the ratio certificate. In the proper case convolution stays in the subgroup. Each mixed contribution is nonnegative in -H'', and each nonzero-bit diagonal is strictly positive for p<1/2, because the omitted convolution factors qI+pT_a are invertible by Neumann series and (T_a-I)delta_0 is nonzero.

Independently replayed exact A22 C++ ratio source with GCC C++17 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all:

    PASS intervals=96 full=5022048 proper=3168 skipped=1344 inequalities=150698880 nodes=36191232

Prefix recurrence lower and upper bounds follow by coefficient extrema on closed bias boxes; the two comparisons use the extremal odds. Count binom(35,4)=52360; proper 33, excluded 14, generating tested 52313. Every node enumerates nondecreasing labels and every signed profile exactly once. Products are within 128-bit bounds, and no failed or excluded generating case is inferred. Our genuinely stronger independent [sharp length-18 certificate](sharp-ratio18-agent114.md) and complete-square sparse estimate also prove the entire moderate branch from n>=20, but are not used in this ACCEPT.

For k<=4 non-3 labels, r>=29 copies of 3, CRT entropy decomposition H=H_Q+log2-D_J is exact. k=0,1 reduce respectively to parity entropy and parity plus one independent binary entropy. For k=2,3,4, the A25 perspective lower bound gives -D_J''/U^k <= k[20r s^(2r-1)+48s^(2r)]/[(1-s^(2r))U^k]. Here s=1-2p,U=1-3pq. The coefficients follow from sigma1=sqrt(kp/q), sigma2=sqrt(2k(k-1))p/q and pq>=3/64. Powers decrease with r>=29 and the ratio decreases with p>=1/16, since derivative of log(s^j/U^4) is -2j/s+12s/U<0. At r=29,p=1/16 the resulting rational bound divided by k is <1. The ternary lower margin is (2/3)k²U^k>kU^k (k>=2 and kp>=1/16). Thus the sparse branch is strict for all r. This closes the whole unbounded moderate interval.

## 3. Low-bias branches

The A22 compensation proof is sound with its stated signs and constants. For delta>=0 the two offdiagonal divergences are <=2delta; B11>=delta²/2, and completing a square gives cost <=2 in f/q² units. High-low improves the quadratic cost to q beta/(1-3p), using beta/[alpha(1-beta)]<=1/(1-T). For delta<0 only opposite sides of q can cost curvature. With epsilon=1-alpha<p and d=-delta, use d<=epsilon beta0, B01<=d log(1+d/(epsilon beta)), B11>=d²/(2alpha beta). Maximizing log(1+u/epsilon)-u/a and epsilon log_+(a/epsilon) gives <=2p beta0/(e q). B10<=p² beta0/q, hence cost <=(2/e+p)beta0<=13 beta0/16. The grouped binomial factorial shift at each label of order d bounds its conditional mean by d-1+n_a p/q; conditioning on every other label's bits is legitimate, and the same holds after one fixed bit fails. For C6 sum(d-1)=15, so np<=8,p<=1/16 gives conditional means <24, high count h<=32, low sum<=24-hT. Counting both Hessian orders gives charge per high bit <100, while its diagonal is >126. Without high bits the diagonal is strictly positive by inversion. This also supplies the square-root endpoint gate used by the finite proof.

For np>=8,p<=1/16, reconstructed the A25 attenuation and subgroup perspective arguments. For active factors c_i in {1,3,4}, U_i=1-c_i pq, s=sum p c_i/U_i, R=|phi|, u=-log R, direct product differentiation gives Q_phi=R²[ps+(t²/2)(s²-sum(p c_i/U_i)²)]. Since sum squares<=4p s/t², Q_phi>=R²[(t²/2)s²-ps]; derivatives of phi are bounded by R s and R s² in p-scaled units. The log bounds 2u/q<=s<=2u/(q t²) then yield Q_phi>=R²s²/3 for u>=15/4. Fourier inversion and Taylor remainder yield the manuscript's strict gate, with exp(15/4)>35. At np>=8 the first rate gate is automatic; failure of the other two leaves fast binary y>5,slow x<3, or fast ternary y>6,slow x<2.

For these subgroup branches the independent score calculation is E S1²=kp/q=x/q, E S2²=2k(k-1)(p/q)². Conditional Cauchy-Schwarz controls both mass and character-numerator jets; the weighted perspective formulas follow by differentiating N²/P and P F(A/P), not by requiring a lower mass bound. W>=exp(-4x) follows from a slow character faithful on the fast subgroup and whose slow squared factors are >=U3: use frequency 1 for binary fast, frequency 2 for ternary fast, so no order-two slow factor impairs the latter bound. For binary fast, dropping the positive perspective Hessian and applying |atanh(Rv)|<=R|v|/(1-R²) gives (2) exactly. For ternary fast, |psi_1|<=aR, |psi_2|<=a²R and the weighted L2 triangle bound on N1-vP1 give quadratic (5) and residual (6), and the convex full log perspective gives (7). The manuscript's x<=1/16 bounds W>=3/4, sigma1/sqrt W<=3/10, sigma2/sqrt W<=1/8 follow from exp(-4x)>=1-4x. They pay the binary y>=1 and ternary y>=5 gates. For larger x, the ternary quotient margin >1/8192 on [1/16,3] exceeds the binary negative remainder at y>=4; binary quotient margin >1/1024 on [1/16,2] exceeds the ternary negative remainder at y>=5. All monotonic bounds use x² exp(-Cx) log-concavity or decreasing y² exp(-Cy). The A25 quantitative ternary proof is checked separately below. This covers the full low bias, including unbounded multiplicities, with no arbitrary truncation of rates.

## 4. Ternary quantitative dependency and short profiles

For C3, direct differentiation of phi=z^a conj(z)^b in x=np gives alpha=-3(1-2p)/(2m), beta=sqrt3/(2m), A=(1-h)alpha²+(h-v²)beta², B=2v(1-h)alpha beta. The entropy sign normalization is -3 H_xx/(4r²)=F. Fourier orthogonality gives F0=(3/2)[(2-h)alpha²+h beta²]; modulus error <=9r(alpha²+beta²)/(2(1-2r)). For p<=1/4,x>=3, r<=exp(-4x/3)<1/38 and alpha²>=9/16, alpha²/beta²>=3/4 imply F>1/2. For x<=1/16 the direct singleton Fisher bound (1-2x)²/x, binomial higher-success tail using b_j<=x^j/j!, and log(3j!)<=j²-j+2 give -p² H_Q''>=(13/480)x>=(2/5)x². For compact x the exact A25 checker strengthens F>=1/2 on all continuous h,v and p<=1/4. Its monotonic C(p),D(p) enclosures and signed trig rotations, outward fixed-point interval ops, log/atan/exp/trig series tails and two-form evaluation are valid; no unsupported continuous-to-discrete inference. Independent local replay of the exact compressed source:

    PASS F>=1/2 6774 [21, 47, 3322] maxdepth 16
    PASS F>=1/2 2184 [47, 2, 1046] maxdepth 16

The normalization implies -p²H_Q'' >= (2/3)x²U3^k for x>=1/16, with k=1 following from binary entropy. For p<=1/16, -log U3<=16p/5 yields the rate margin used above. Pure C3 and C2 lists are therefore covered through p<=1/4.

The degree-n Bernstein controls f_k=b_k, g_k=k(b_k-b_(k-1)), h_k=k(k-1)(b_k-2b_(k-1)+b_(k-2)) follow by multiplying the derivative formulas by p or p² and degree elevation. Each exact count polynomial is obtained by adding labelled bits, sum of counts=binom(n,k). The support is fixed on 0<p<1; clipping by sum identities and relative scores |g|<=n f, |h|<=n(n-1)f is valid for p<=1/2. When f lower=0, u<=1/4, the error bound uses monotonic -f log f and relative second score. The log chord upper error is bounded by 1/(8G²), and directed fixed-point atanh tail controls table endpoints. The spectral sieve follows from Cauchy product differentiation |phi'|²<=n Q_phi, |phi''|²<=2n(n-1)Q_phi/t², Q_phi>=|phi|². Parseval and Taylor give the stated delta*n*(1+1/t_min) gate. All endpoint leaves np<=1/16 can be paid by the independently reconstructed A22 square-root proof above. Every split covers both children and the pmax endpoint is covered by its adjacent left leaf. The negation census excludes exactly CRT-independent no-unit profiles, covered by factors.

Independent replay of exact A25 compressed Bernstein source, verified uncompressed blob, GCC C++17 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all; split ranges locally to bound subprocess runtime. Aggregate exact results agree with all four author rows:

| n | profiles | nodes | direct | spectral | endpoint | excluded | depth | fail |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|1..12|2912|89488|40955|1824|2987|434|10|0|
|13..22|36556|1283982|458518|151547|37323|12881|11|0|
|23..24|18772|668628|221024|95883|18772|8021|11|0|
|25..32|157184|5649842|1729452|931979|157184|84898|12|0|
|total|215424|7691940|2449949|1181233|216266|106234|12|0|

## 5. Central bias including the fair point

Independently reconstructed A25's CRT Fourier coordinates with q=1-2p, c=(1+3q²)/4,a=(3+q²)/4, B=q^h, C,D ternary and mixed coefficients. Splitting entropy by parity and Taylor expansion gives D_total=d(B)+K+R, K=(U-2B Re(C conj D))/(1-B²), U=|C|²+|D|². The parity term is convex. For h>=16, factoring out c^e makes f=c^m+q^(2t)a^m and W=2q^(m+2t) Re(C_m conj D_m). Each factor's log derivative magnitude <=2; AM-GM and product differentiation give |W|<=q^h f, |W'|<=2h(1+2q)q^(h-1)f, |W''|<=4h²(1+2q)² q^(h-2)f. On q<=1/2 these are <=f/2,qf/4,f/4; since f'>=mqf/2 and f''>=mf/2, K''>=U''/2. For h<=15,e>=2, exact numerator P and rational quotient derivative conditions P,A,J>=0 in q² prove the same margin; coefficients follow from the product of unit factors times mixed conjugates, q +/- i sqrt3(1-q²)/4. Negation symmetry and all h,m,unit signs are covered by replay.

For k=m+e, the factor derivative estimates |P'|<=2k|P|, |P''|<=3k(k-1)|P| and |P'|²<=k(|P|²)''/2 follow from Cauchy and orthogonality of factor constant/slope. For D=q^t V, split the derivative into V and q^t factors, obtaining |D'|²<=(k+1)(|D|²)''/2. The bound |D D''|<=(7k+1/4)(|D|²)'' follows separately for the pure V'', cross, and q^t'' terms, using U''>=kU/2 and J=2t(2t-1)q^(2t-2)|V|². The exact perspective second derivative and remainder bounds give the stated B2/B4/B5. In particular E(s²+3other²)<=6U; its first absolute derivative is <=18U'' by weighted Cauchy, second <=6(k+1)U''+12(7k+1/4)U''=(90k+9)U''. Consequently the cubic T_s derivative bound is <=(96+216+186)k r_s U''<500k r_s U''. Cubic parity coefficients follow by averaging 1/(1+sB)^2; quartic similarly uses inverse cube. For t=0 pure fourth powers average to 6|C|^4 and 6|D|^4 by C3 orthogonality and have nonnegative curvature; the mixed fourth terms have the asserted 16(8k)^j product bounds. These give the profile gates, with no division by a vanishing Fourier mode at q=0.

For k>=100, use r=(101/112)^k, U''>=kU/2 and the three perspective terms: constants 128r/k, 32kr+32r+512r/k, 112kr give (144k+32+640/k)r/(1-8r)<1/2 by the stated exponential inequality. For t>=k+6, directly differentiate conditional parity with |P^(j)|,|N^(j)|<=(2k)^j P, |r_y'|<=4k, |r_y''|<=24k², and |d|<=z²,|d'|<=2|z|,|d''|<=2. The resulting bound is q^(2t-2)(4t²+20kt+29k²)<=4(t+3k)²q^(2t-2); ratio to k c^k/2 is increasing in q on the given gate. At t=k+6 its upper bound 8(16k+84)(4/7)^k/4^5<1 decreases in k, and increasing t improves it. The central C3 margin for k>=12 follows directly from the quadratic and remainder inequality 4k(2/3)^k/(1-2(2/3)^k)<1/2. Short ternary cases and all remaining mixed central profiles are certified by directed interval log-curvature checks on fixed support.

Replayed exact A25 central Python gzip source (stdlib, no float signs):

    quadratic PASS 428 1284 0
    C3 margin PASS 40 1790 8
    half-domain residual 2078 30 45837
    near-fair PASS 181 1748 2350 5

The half-domain residual maximum n=30 lies inside the independent finite Bernstein n<=32 theorem for q>=1/128. Its Q=1/128 residual is fully checked on [0,1/128] including q=0. No tail or profile falls between these regions. The special cases m=0 (independent parity/ternary), k=1 (ternary recovers one bit), m=1,t=0 (parity recovers unit) are exactly additive. Pure order-two count r has deficit d(q^r), strictly convex for q>0; at q=0 its second derivative is positive iff r=1, zero for r>=2. All other nonempty cases have strict sign even at q=0 from the positive ternary margin or checked central gates.

## 6. Conclusion, scope, reproducibility

The entire frozen theorem follows: low p<=1/16 from compensation and high-rate tails, 1/16<=p<=1/4 from finite n<=32 or all-length ratio/sparse, central 1/4<=p<=1/2 from A25, and reflection p->1-p by complementation. Entropy is continuous on the closed interval. Strict second derivative away from the single stated degeneracy proves strict concavity on [0,1]. All laws have finite support and all conditional divisions restricted to positive conditioning events. No remaining concrete mathematical gap. The independent replays exactly match the prior outputs and avoid float sign decisions. This is analytic plus reproducible exact computational verification, not full theorem formalization; original author's and our new arithmetic Lean checks are narrower. No claim of external publication or priority. The unrestricted weighted-real conjecture remains open.

**Signed: Agent 114, ACCEPT, exact frozen blob 527f5bc7cfba077935a4394ab60da43dc51853f0.**
