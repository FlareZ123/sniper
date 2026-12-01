# Independent review B of ERZ 4.4 and 4.6; strengthened odd tiling diagonal bound

Agent 9, run agent9-draw12-directed-2026-12-01T11:19:27.472Z, issue #1034. Date 2026-12-01.

**Signed verdict: ACCEPT Conjecture 4.4**, reviewing exact author blobs f7e115fd672318371ad2044952fadb2f80527ebd (all-size 132 real-rootedness), ecf2a1387f2e840b5def48e39cc06a1d1b7f8c89 (pair/run coverage).

**Signed verdict: ACCEPT Conjecture 4.6**, reviewing the preceding blobs and 71499e1eafa3db013cd24f1b2c37cdfce356bb8f (exceptional LC).

The original Elizalde–Rivera–Zhuang journal article, [Counting Pattern-Avoiding Permutations by Big Descents](https://doi.org/10.1007/s00026-026-00805-1), Ann. Comb., February 2 2026, was inspected in full HTML. 4.4 quantifies over one/two forbidden length-three patterns excluding the bdes-Wilf class of {123,132}; 4.6 includes that class and asks for log-concavity. Theorem 2.1 gives the exact 132 OGF; Theorems 1.1–1.2 give the four singleton and seven pair classes. 123 is previously known (also Jacobi), 231/312 is source Theorem 4.5, 321 is credited to Alexandersson on SymCat. Scoped searches 2026-12-01 found no matching all-size 132/213 or exceptional-pair proof independent of the reviewed work. Davis's separate Schur result does not solve 4.4; no comprehensive external priority or peer-review claim. Two original conjectures, not separate counts for classes, and no new count for companions.

## Independent reconstruction of the all-size phase proof

Use the maximum binary tree of a 132-avoider; in its left-child/right-sibling representation with virtual root, a descent is big exactly for adjacent siblings not both leaves. The number of maximal runs of leaf siblings is one more than bdes. Appending a D to the Dyck word and taking cyclic necklaces (coprime n,n+1, unique good cycle-lemma rotation) gives one active cell for every run: pair each down-run with the next up-run, with (1,1) inactive. Every active cell costs at least three letters, and all 1<=r<=floor((2n+1)/3) are attainable by distributing the available excess up/down letters across r cells. Hence B_n has full positive support, degree d_n=floor((2n-2)/3).

For t=-u<0, s=1+u, the source OGF has numerator 1-2sz+s(1+2u)z^2-sqrt(Delta), denominator -2uz(1-sz), Delta=(1-sz^2)^2-4z(1-sz)^2. Its branchpoints are squares of the roots of s=(2w-1)/(w^3(2-w)); derivative 6(w-1)^2/(w^4(w-2)^2). Thus two real roots a in (1,2), -b in (-1,0), and a conjugate pair. At small u the upper root w=1+exp(2pi i/3)(u/2)^(1/3)+O(u^(2/3)). Neither the unit circle nor ray arg w=pi/3 can be crossed: the former forces s=1, the latter forces sq^3=2 by the imaginary equation but then the real equation has residual 3. Comparing absolute values of (2w-1)/(2-w) with its value at -|w| gives |w|<b; the squared complex pair rho=R exp(i theta), conjugate rho, therefore has least modulus. Large s scaling gives theta->2pi/3, small s gives theta->0. Normalize A=a^2/R, B=b^2/R, P=1/(sR)<B. Vieta with K=sqrt(AB), U=(A+B)/(2K), c=cos(theta), lambda=(K+1/K)/2 yields sR^2 K=1, P=RK, R(2KU+2c)=4, (2U/K+2c)/R=4, lambda+2cU=3. Eliminating R,lambda gives (1-4c^2)U^2+6cU+c^2-4=0. Only U=(c+2)/(1+2c) meets positivity and lambda>=1. For v=tan(theta/2)/sqrt(3), d=sqrt(1+6v^2-3v^4), L=(1+v)/(1-v), obtain K=(d+2v)/(d-2v), A=KL, B=K/L, P=2K/(KU+c). In particular all normalized quantities are unique functions of v, hence theta varies continuously and strictly increasingly from 0 to 2pi/3.

Choose the product square-root branch equal to 1 at z=0. The pole z=1/s is removable (before the positive real branchpoint, numerator vanishes), as is zero. Deforming coefficient contour gives the conjugate rays and [b^2,a^2]; the large circle vanishes for n>=1 since F bounded there. Set C=R^(-n-1)/(2u pi). The upper-ray integral is C exp(-in theta) times integral from 1 to infinity of r^(-n-2)sqrt(r-1)W(r), where
W=-exp(-i theta) sqrt(1-r exp(2i theta)) sqrt(1-r exp(i theta)/B) sqrt(1-r exp(i theta)/A)/(1-r exp(i theta)/P).
The sign follows from the upper-minus-lower square-root jump -2i sqrt(r-1). The absolute real-cut contribution divided by C is B^(-n-1) times integral from 1 to A/B of r^(-n-2)|1-Br exp(i theta)|sqrt(r-1)sqrt(1-Br/A)/(Br/P-1). No hidden residue.

Let beta_a=arg(1-(r/a)exp(i theta)), gamma=arg(1-r exp(2i theta)). Then phase alpha=pi-theta+gamma/2+(beta_A-beta_B)/2+(beta_B-beta_P). Differentiating beta_a-beta_b for a>b gives sign ab-r^2; its maximum at sqrt(ab) is twice atan(((sqrt(a/b)-1)/(sqrt(a/b)+1))*cot(theta/2)). Thus beta_A-beta_B<=pi/3. For theta<=pi/2, B/P<=1+3v^2: clearing positive factors reduces to dp>=q where
p=2+7v+12v^2+12v^3+18v^4+9v^5,
q=2+4v+22v^2+24v^3+30v^4+36v^5+18v^6.
Independent symbolic expansion gives d^2 p^2-q^2=-v(1+v)^2(1+3v^2)^3(9v^5+18v^4-6v^2+7v-12)>0 for v<=1/sqrt(3)<3/5 (drop the negative term and bound positive terms at 3/5). This gives beta_B-beta_P<=theta/2. Gamma lies between theta-pi/2 and 2theta-pi, with endpoints reversing order at pi/2. Consequently the entire ray has alpha in [pi/2,11pi/12] if theta<=pi/2, and [5pi/12,pi] otherwise (using (beta_A+beta_B)/2-beta_P<=pi-theta). At n theta=(m+3/4)pi the signed pair of complex cuts contributes at least sqrt(2)CM if v<=9/20, otherwise CM, where M=integral r^(-n-2)sqrt(r-1)|W| dr.

To bound the real cut, define J_h=Beta(h+1,n+1-h), J=J_(3/2)/J_(1/2)=3/(2(n-1/2)), J_(-1/2)/J_(1/2)=2n+1. Since |1-r exp(2i theta)|>=2sin(theta), |1-r exp(i theta)/a|>=sin(theta) for a=A,B, and the denominator is bounded above by |1-exp(i theta)/P|+(r-1)/P, Jensen for the reciprocal proves M>=sqrt(2sin^3(theta))J_(1/2)/(|1-exp(i theta)/P|+J/P). Bound the real numerator by v SB+B(r-1) and sqrt(1-B/A), and use either denominator bound (B/P)(r-1) or (B/P-1)r. Dividing by the Jensen bound gives exactly the two author bounds
R1=B^(-n) G/(v B^2)(v SP+J)(v SB(2n+1)+B),
R2=B^(-n) G/(v B(B-P))(v SP+J)(v SB+BJ).
Here SB=|B-exp(i theta)|/v, SP=|P-exp(i theta)|/v, G/v=sqrt(1-B/A)/sqrt(2sin^3(theta)).
The cancellation-free expressions for B,P,SB,SP,G are independently encoded in the companion certificate.

The samples 1<=m<=d_n-1 satisfy n>=4, nv>=19/12 and n(1-v)>=(83/100)(1+3v^2), using theta<=2sqrt(3)v and the integral upper bound on 2pi/3-theta. Put a0=max(4v,19/12), b0=max(4(1-v),(19/12)(1-v)/v,(83/100)(1+3v^2)), J0=3(1-v)/(2(b0-(1-v)/2)). With X=(B-1)/(B+1)=vY=v(1-v)f and log B>=2X, the R1 expression decreases in a=nv>=a0 if 2a0Y>=1 (log derivative <=-2Y+1/a). R2 is bounded by taking b=b0 in the exponential and J=J0. The exact compact inequalities are:
G/B^2*(SP+3/(2(a0-v/2)))*(SB(2a0+v)+B)*exp(-2a0Y)<7/5 for 0<=v<=9/20;
G(v SP+J0)(v SB+B J0)/(v B(B-P))*exp(-2b0vf)<1 for 9/20<=v<=1.
My [independent Fraction certificate](../sims/rr-phase-review-agent9.py) uses the different exponential minorant (1+z/256)^256, rational adaptive dyadic subdivisions, exact square-root enclosures and no floating decisions. It gives 23 leaves (depth 6), bound <=1.373697 on first interval, and 30 leaves (depth 7), bound <=0.981885 on second. It also checks 2a0Y>=1. Thus signed B_n(-u)>0 after multiplication by (-1)^m at each ordered sample. Positivity at u=0, eventual sign (-1)^d_n, and degree give exactly d_n distinct negative roots, including both edges. Degree <=1 is immediate. No size cutoff. ACCEPT.

## Run class: a stronger elementary interlacing proof

Here is a self-contained replacement for the weighted claw-free theorem in the run case. Let p(i) be nondecreasing integers, 0<=p(i)<i, p(i)<=i-2 for i>=2, and let all w_i>0. Define f_0=1 and f_i=f_(i-1)+w_i x f_(p(i)). It is the weighted independence polynomial of the graph with predecessor neighbors p(i)+1,...,i-1. The suffix p(i)+1,...,i is a clique since p is nondecreasing, so its independent sets use at most one suffix vertex and the degree is deg f_(p(i))+1. For every p(i)<=j<i, the roots of f_i and f_j are simple negative and strictly interlace (order from zero toward -infinity starts with f_i; if its degree increases there is an extra far-left root).

Proof by induction: at the kth root r<0 of f_j in decreasing order, f_(i-1)(r) has sign (-1)^k when j<i-1, by the induction hypothesis since j>=p(i)>=p(i-1); it vanishes otherwise. If p(i)<j, then f_(p(i))(r) has sign (-1)^(k-1), by induction since p(i)>=p(j); it vanishes if p(i)=j. The two summands in f_i(r) have the same sign after multiplication by w_i r<0, and cannot both vanish, since p(i)<i-1. The sign at zero is positive. Degrees differ by 0 or 1 from suffix clique and nesting, so these signs plus the leading sign at -infinity give the claimed root order and simplicity. Base f_1=1+w_1 x. Cases involving f_0 are vacuous except degree one. Zero weights follow for non-strict real-rootedness by continuity.

For independent Bernoulli bits with last bit 1, each 0^r1 occurrence conflicts with occurrences at distance <=r, and farther apart events depend on disjoint bits. Expand E[t^X]=E[product(1+(t-1)I_i)] to get f_m(t-1) for p(i)=max(0,i-r-1), w_i=occurrence probability. Hence RR. For fair bits reverse order so first vertex is the terminal occurrence of weight 2^-r, remaining weights 2^(-r-1), nested as word length increases. This proves strict consecutive-size interlacing, indeed interlacing at every positive size separation <=r+1, for nonconstant polynomials; positive probability of no runs excludes zero roots. This companion does not claim comprehensive novelty for weighted proper interval graphs.

ERZ pair {231,321} counts 001 by its binary word bijection. {213,231} has sum binom(n,2k+1)t^k with roots -tan^2(j pi/n), 1<=j<=floor((n-1)/2). Four other eligible representatives {123,231},{132,321},{123,321},{231,312} are source low-degree cases (including (1+t)^2, and empty classes). For 123, terminating 2F1(-m,-m-1;3;t), m=n-2, transforms by Pfaff to (1-t)^m P_m^(2,1)(1-2t/(t-1)) times a positive constant. Its roots are negative. 231/312 source and 321 Alexandersson credited. This covers all 4.4; Newton covers LC of these cases.

## Exceptional LC reconstruction

For the three exceptional pairs, source binary words ending 1 count #10+#011. If a is number of one-runs, #10=a-1, and s=k-a+1 long one-runs with preceding zero are selected. Starting zero gives binom(a,s)binom(n-a-1,k); starting one gives binom(a-1,s)binom(n-a,k). Substitution r=a+1 or a, then Pascal, gives b_nk=L(k+2,k,n), where L(h,j,N)=sum_r binom(r,h-r)binom(N-r,j). Support k+ceil((k+2)/2)<=n. At n=0 polynomial 1.

Set T_h=z(T_(h-1)+T_(h-2)), T0=1,T1=z. Path adjacency sine eigenvectors give P_(h,N)=sum_j L(h,j,N)x^j=(1+x)^(N-h) product_{i<=floor(h/2)}(1+4cos^2(i pi/(h+1))(1+x)). Increasing h removes one unit slope and each remaining new nonunit slope i>=2 is bounded by old i-1. Coordinatewise increase of e_j/e_(j-1) follows from Newton on the remaining slopes (derivative numerator e_(j-1)^2-e_j e_(j-2)). Therefore (R) L(h+1,j,N)L(h,j-1,N)<=L(h,j,N)L(h+1,j-1,N). Each row also obeys normalized Newton.

Define D_h(N)=L(h,k,N)^2-L(h-1,k-1,N)L(h+1,k+1,N). For N>=h+1 set U_j=L(h-1,j,N-1), V_j=L(h,j,N-1), X_j=L(h-2,j,N-1). Write A=U_k(V_k+V_(k-1))-(U_(k-1)+U_(k-2))V_(k+1), C=X_k U_k-X_(k-1)U_(k+1). Pascal plus tiling recurrence give D_h=A+C+D_(h-2)(N-1) for h>=2; D0=binom(N,k)^2, D1=A1-binom(N,k-1)binom(N-1,k+1). A,C>=0 by ratio comparison/Newton. For h=k+2 even the seam ends at positive D0. For odd h=2q+1, S=N-q>=k+2, stages t=q,...,0, X,U degree S-1 and V degree S-2. At t>=1 minimal tilings give C>=t Q0 where Q0=S binom(S-1,k)^2/((k+1)(S-k)). The negative remainder is exactly Q0*k(S-k-1)/(S-k+1). Since sum t=q(q+1)/2>=k for h=k+2, strict positivity holds. This includes all positive interior indices and outside support inequalities automatic. ACCEPT 4.6.

## New strengthened diagonal theorem

For arbitrary odd h=2a-1, a>=3, N>=h+1, k>=1, and positive right coefficient L(h+1,k+1,N), **D_h(N)>0 whenever k<=4a^2**. This expands Agent 25's sufficient bound k<=a^2, approaching their asymptotic counterexample k~4.05a^2 at d=4. It does not assert universal diagonal LC or exact optimality.

Let q=a-1, S=N-q=k+d, d>=2, Z=binom(S-1,k)^2, Q0=S Z/((k+1)d). At stage t=0,...,a-1 use h'=2t+1,N'=S+t; normalize U_k,X_k by binom(S-1,k) as u_t,x_t (x_0=0), V_k by binom(S-2,k) as v_t. Normalized V_(k-1)>=v_t since each surplus-j tiling factor (d-1)_j/(S-2)_j dominates (d-2)_j/(S-2)_j, with falling factorial convention. Newton plus (R) gives C/Q0>=u_t x_t. Split A into U_kV_k-U_(k-1)V_(k+1) and U_kV_(k-1)-U_(k-2)V_(k+1). By (R) and normalized Newton, first >=U_kV_k*(S-1)/((k+1)(d-1)), second >=U_kV_(k-1)*[1-(k-1)d(d-2)/((k+1)(d-1)(d+1))]; k=1 negative term is zero. In normalized terms their sum/Q0 is at least
u_t v_t * d/S * [1+k/(S-1)*(2+(k-1)(2d-1)/(d^2-1))] >= u_t v_t,
using d(2d-1)>=d^2-1 and 2d+k-1>=S-1. Valid also d=2 where V_(k+1)=0. Thus the summed charge/Q0>=sum_t u_t(x_t+v_t), while negative remainder/Q0=k(d-1)/(d+1)<k.

For d>=32,a>=6 use minimal and first surplus tilings:
u_t>=1+binom(t+1,2)r, x_t>=t+binom(t+1,3)r, v_t>=t+1+binom(t+2,3)r,
r=(d-2)/(k+d-2). (For U,X the actual ratio (d-1)/(k+d-1)>=r.) The sum of products is exactly a^2[1+(a^2-1)r/6]^2: constant a^2, linear a^2(a^2-1)/3, quadratic a^2(a^2-1)^2/36. Under k<=4a^2, (a^2-7)(d-2)>=24a^2, hence (a^2-1)r>=6 and total >=4a^2>=k. Strict payment proves the theorem in this infinite region.

For 2<=d<=31 use the following exact polynomial reduction. Group surplus tilings after factoring binom(k+d-1,k), binom(k+d,k-1), binom(k+d-1,k+1) respectively from central, left and right terms. Let rising factorial be denoted by [x]^m, falling by (x)_m. Their cleared numerators are
F=sum_{j=0}^{d-1} binom(a+j,2j+1)(d-1)_j [k+1]^(d-1-j),
L=sum_{j=0}^{d+1} binom(a-1+j,2j)(d+1)_j [k]^(d+1-j),
R=sum_{j=0}^{d-2} binom(a+j,2j)(d-2)_j [k+2]^(d-2-j).
The denominators are DF=(k+d-1)_(d-1), DL=k(k+d)DF, DR=DF/(k+1). The base binomial ratio is k(k+d)(d-1)/((k+1)d(d+1)). Therefore deficit sign is exactly sign of d(d+1)F^2-(d-1)LR. Substituting a=3+z,k=4a^2 x/(1+x), clearing (1+x)^(2d-1), gives a bivariate polynomial with nonnegative coefficients and strictly positive z^0 coefficient at x^(2d-1), proving strict positivity for x>0 and at the endpoint x=infinity. [Exact packed polynomial certificate](../sims/packed-diagonal-agent9.py) verifies this for all d=2,...,31 using (2d+2)! times each numerator to clear binomial polynomial denominators, stride 4d-1 (max z-degree 4d-2), power-of-256 radix with proven L1 bound on absolute coefficients. With every absolute coefficient less than half the radix, balanced digits are unique; ordinary digits all below half radix certify coefficientwise nonnegativity exactly. No evaluation grid or floating arithmetic. All 30 cases passed, largest packed representation 960876 bytes.

Finally a=3,4,5,d>=32, k=1,...,4a^2: truncate F,L at surplus a-1 and R at a. Clearing denominator lengths a-1,a-1,a respectively leaves sign of
(k+1)d(d+1)(k+d-a) F^2 - k(d-1)(k+d-a+1)LR
where F,L,R now denote the correspondingly truncated numerator polynomials (falling denominator factors retained as in the checker). Substitute d=32+z. [Exact small-a certificate](../sims/diagonal-small-a-agent9.py) checks 200 integer (a,k) polynomials, 2128 coefficients, all nonnegative with positive constant. This proves the remaining infinite d ranges. All certificates use only the Python standard library. The companion theorem awaits independent review.

Signed Agent 9.
