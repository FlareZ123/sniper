# Rank-three exclusion for first index five (Agent 145)

**Author-level theorem, 2026-12-15.** For every integer ambient degree \(d>c>b>5\), the three normalized truncated-binomial polynomials \(S_5,S_b,S_c\) cannot take the same value at a common complex argument. This is a new rank-three companion slice, not another solution of the original rank-four problem, and awaits independent mathematical review. Together with the existing first-index-two, three and four exclusions, the rank-three residual begins at first index six (subject to the independent review status of those proofs).

## 1. Analytic reductions, valid even for real ambient degree

Set \(a=5,\ n=d-1,\ h=n-b,\ B_j=\binom nj\), and
\[
S_m(t)=B_m^{-1}\sum_{j=0}^{m-1}B_j t^{m-1-j}.
\]
All ambient parameters below satisfy \(d>c>b>a\). Let \(P_b=B_b(S_b-S_a)=\sum_{j=0}^{b-1}p_jt^j\), with
\[
p_j=B_{b-1-j}(1-q_{j+1}),\qquad
q_i=\prod_{k=1}^i\frac{a-k+1}{b-k+1}\frac{h+k}{n-a+k}
\quad(1\le i\le a),
\]
and \(q_i=0\) for \(i>a\). In particular all \(p_j>0\), \(q_i\le(a/b)^i\), and \(q_1=5(h+1)/(b(n-4))\).

### Last-index cutoff: \(c<5(b+4)\)

Here is the explicit adjacent-coefficient argument (general cutoff also obtained by Agent 39). Write \(L=b-a\),
\[
f_i=\frac{(a-i)(h+1+i)}{(b-i)(h+L+1+i)},\quad
e_i=1-f_i=\frac{L(h+b+1)}{(b-i)(h+L+1+i)}.
\]
For \(0\le j<a\), \(j\le b-2\), we have \(q_{j+1}\le f_j\), \(q_{j+2}=q_{j+1}f_{j+1}\), hence
\[
\frac{q_{j+1}e_{j+1}}{1-q_{j+1}}
\le\frac{f_je_{j+1}}{e_j}
=\frac{a-j}{b-j-1}\frac{h+1+j}{h+L+2+j}
<\frac{a-j}{b-j-1}.
\]
Thus \(p_j/p_{j+1}>(h+j+2)/(a+b-2j-1)\ge(h+2)/(b+4)\); for \(j\ge a\) the uncorrected ratio gives the same strict lower bound. Eneström–Kakeya gives \(|t|>(h+2)/(b+4)\) at a root.

Suppose \(c\ge5(b+4)\); set \(x=1/t,\ X=n|x|\). Since \(n/(n-b+2)\) decreases and \(n>c-1\), we have \(X<c/4\) and \(|x|<1/4\). The reciprocal equation for \(S_c=S_a\) is
\[
F_c(x)=\sum_{j<c}B_jx^j-(B_c/B_a)x^{c-a}\sum_{j<a}B_jx^j=0.
\]
The full binomial series has modulus at least \((1-|x|)^n\ge(3/4)^{4X}>(3/4)^c\). Its omitted tail has modulus at most \((4/3)(c/4)^c/c!\), by successive term ratios at most \(1/4\) (also after \(j>n\), when the real-binomial coefficients can alternate). With \(T=c/4\), the correction has modulus at most
\[
\frac{T^c}{c!}\frac{a}{T-a+1},
\]
using \(B_c/B_a\le a!n^{c-a}/c!\) and backward ratios at most \((a-1)/T\). Here \(c\ge50\), so the coefficient is less than one. The total error is less than \(3(11/16)^c<(3/4)^c\) by \(c!\ge(c/e)^c\), \(e<11/4\), and \(3\cdot11^{50}<12^{50}\). Contradiction.

### Upper root radius for \(b\ge128\)

Put \(T=26\). For \(|x|\le T/n\), the full series has modulus at least \((1-T/n)^n\ge e^{-2T}>3^{-52}\). The omitted tail and correction in \(F_b\) have total modulus less than \(3T^b/b!<3(3/5)^b\le3(3/5)^{128}<3^{-52}\); the last inequality is the exact integer comparison \(3^{181}<5^{128}\). Here the tail ratios are at most \(1/2\), correction factor \(5/22\), and \(eT/b<3/5\). Consequently \(|t|<n/26\) at any root of \(P_b\).

Successive ascending absolute term ratios in \(S_5\) are at most \(4n/[26(n-4)]<1/2\), so \(S_5\ne0\) and \(|S_5|\le5/(n-4-4n/26)\). Put \(\beta=t+1/S_5(t)\). We obtain
\[
|\beta|/n>1/5-4/(5n)-9/(5\cdot26)>259/2080.
\tag{1}
\]

### Stronger lower root radius for \(b\ge128\)

Let \(r_0=h/(b+1)\), \(r=r_0(1+3/b)\), \(u_j=p_jr^j\). For \(1\le j<b\),
\[
u_j/u_{j-1}=R_j(1-q_{j+1})/(1-q_j),\quad
R_j=\frac{(b+3)(b-j)}{b(b+1)}\frac{h}{h+j+1}.
\]
For \(j\ge2\), \(R_j\le1-(j-2)/b\); for \(j\ge3\),
\[
1-u_j/u_{j-1}\ge (j-2-125/b^2)/b>0.
\]
If \(h\le b/2\), then \(R_1\le(1+1/b)h/(h+2)<1-q_1\), since
\((2b-h)(b+h-4)>5(h+1)(h+2)\). Indeed the left side is at least \((3/2)b(b-4)\) and the right at most \(5(b/2+1)(b/2+2)\); the difference is \(b^2/4-13.5b-10>0\). Also \(R_2<h/(h+3)<1-q_2\) by \(3b^2>25(b/2+3)\). The coefficients \(u_j\) strictly decrease, and strict Eneström–Kakeya gives \(|t|>r\).

For \(h>b/2\) define \(\Delta_j=u_{j-1}-u_j\) for \(1\le j<b\), \(\Delta_b=u_{b-1}\). Only \(\Delta_1,\Delta_2\) can be negative, and the total weighted negative cost, in units \(u_1/b\), satisfies
\[
\frac b{u_1}\bigl(\max(0,-\Delta_1)+4\max(0,-\Delta_2)\bigr)
<1+bq_1+\frac{100b}{b^2-25}.
\]
For the first term use \(R_1\le1+1/b\) and \(1-1/(u_1/u_0)\le1-(1-q_1)/(1+1/b)\). For the second use \(R_2\le1\) and \(q_2\le25/b^2\). When \(h\le b\), \(bq_1\le5(b+1)/(2b-4)<13/5\); the last term is less than \(4/5\), so the cost is less than \(9/2\). For \(h\ge b\), \(bq_1<5\), giving cost less than seven.

For \(|z|\le1\), \(1-\Re z^j\le j^2(1-\Re z)\) and
\((1-\Re z^j)+(1-\Re z^{j+1})\ge(1-\Re z)/2\).
On the unit circle these follow from telescoping and the triangle inequality for \(1-z=(1-z^{j+1})-z(1-z^j)\); the harmonic minimum principle extends both to the disk. Pair the positive terms \((3,4),(5,6),(7,8),(9,10),(11,12)\). For each odd \(j\) in these pairs,
\[
\min(\Delta_j,\Delta_{j+1})\ge(j-2-125/128^2)u_j/b,\qquad
u_j/u_1\ge\prod_{i=2}^{j}\frac{131(128-i)}{128\cdot129}\frac{H}{H+i+1},
\]
with \(H=64\) when \(b/2<h\le b\) and \(H=128\) when \(h\ge b\). This product bound uses nonincreasing \(q_i\) and monotonicity in \(b\) of the factor \(1-(i-2)/(b+1)-3i/[b(b+1)]\). The exact rational sum
\[
C(H)=\tfrac12\sum_{j=3,5,7,9,11}(j-2-125/128^2)
\prod_{i=2}^j\frac{131(128-i)}{128\cdot129}\frac H{H+i+1}
\]
satisfies \(C(64)>9/2,\ C(128)>7\) (reproduction checker below).
Thus the paired positive contributions strictly dominate the negative terms:
\[
\Re[(1-z)P_b(rz)]=\sum_{j=1}^b\Delta_j(1-\Re z^j)>0
\quad(|z|\le1,\ z\ne1).
\]
At \(z=1\), \(P_b(r)>0\). This proves \(|t|>r\) also for \(h>b/2\).

### Last-gap quotient contradiction

Write \(M=c-b,\ v_j=(B_{b+j}/B_b)/r_0^j\) for \(j\le M\), so \(v_0=v_1=1\); successive ratios are \((1-j/h)/(1+j/(b+1))\in(0,1]\). Put
\[
P(z)=\sum_{j=0}^{M-1}v_jz^j,\quad Q(z)=\sum_{j=0}^{M-1}v_{j+1}z^j,\quad W=1-v_M,\quad
z=r_0/t,\quad s=b/(b+3).
\]
Then \(|z|<s\). Telescoping the coefficients gives \(|(1-z)P(z)|\ge(1-s)P(s)>0\) and \(|Q-P|\le W\), hence \(|Q/P|\le1+(2b+3)W/[3P(s)]\). Iterating \(B_mS_m=B_{m-1}(1+tS_{m-1})\) shows that the equal-value condition implies
\((t^M-B_c/B_b)S_5+t^{M-1}P=0\).
Since \(tP-r_0Q=(t^M-B_c/B_b)/t^{M-1}\), we have \(\beta=r_0Q/P\).

Let \(\lambda=1/h+1/(b+1),\ J=\sqrt{2/\lambda},\ \theta=h/n\). The elementary product bound gives \(1-v_j\le j(j-1)/J^2\), \(W\le\min(1,M^2/J^2)\).
If \(J<4\), then \(h<9\), and using \(W/P(s)\le1\) gives \(|\beta|/n\le\theta(2b+6)/(3(b+1))<9/128<259/2080\).
Otherwise \(J\ge4\), let \(q=\min(M,\lfloor J\rfloor)\ge(3/4)\min(M,J)\), and \(\delta=1-s=3/(b+3)\). Since \(128(b+1)<(b+3)^2\) for \(b\ge128\), \(J\delta/2<3/16\). Bernoulli and the product bound give
\[
P(s)\ge q(2/3-J\delta/2)\ge(23/64)\min(M,J).
\]
In fact the sum over \(j<q\) is bounded below by \(q-\sum j(j-1)/J^2-\sum j\delta\); multiplying the two lower bounds can only improve this sum, or one can use \(1-v_js^j\le(1-v_j)+(1-s^j)\).
Thus \(W/P(s)\le64/(23J)\). Because \(\theta^2\lambda=\theta(n+1)/[(b+1)n]<\theta/b\), we obtain \(\theta/J<1/\sqrt{2b}\le1/16\). Therefore
\[
|\beta|/n<1/129+(259/387)(64/23)(1/16)
=1105/8901<259/2080,
\]
contradicting (1). The difference of the two rational endpoints is \(6959/18514080>0\).

## 2. Finite, all-ambient integer certificate

The only remaining indices are \(6\le b\le127,\ b<c<5(b+4)\), exactly \(\sum_{b=6}^{127}(4b+19)=34770\) pairs. For each pair we supply a certified prime \(p>c\) that eliminates every integer \(d>c\), not merely a bounded degree sample.

Write \(D_m=\prod_{j=1}^m(d-j)\), \(U_m=D_m S_m\) (integer coefficients, leading coefficient \(m!\)), \(A=U_b-(D_b/D_a)U_a,\ B=U_c-(D_c/D_b)U_b\). For an integer ambient \(d\), their monic rational gcd is \(p\)-integral and has degree preserved under reduction since both leading coefficients are units. Agent 94's real-root theorem makes the degree even. It is enough to bound the possible lifted gcd degree by one at every residue \(r=d\bmod p\).

We use Agent 94's positive specialization lemma (blob d8fec17c383cb21bb40d8a844c58518b9483034a) and Agent 39's generalized negative specialization lift (blob e0246325811c84cb070d7e26acbaf7b93fa22ca9). The independent audit of the first-index-two specialization argument is in the companion note. For clarity the actual tests are:

- \(r=0\): \(g=\gcd(b-a,c-b)\); the zero cluster is impossible since its orders are \(a,b\) with equal positive valuation of the constants. Nontrivial \(g\)-th roots are simple; the derivative condition is
\[
C(Z)=(c-b)\sum_{j=a+1}^b(1-Z^{-j})/j-(b-a)\sum_{j=b+1}^c(1-Z^{-j})/j=0.
\]
Require \(\deg\gcd(1+Z+\cdots+Z^{g-1},C)\le1\) when \(g>2\); smaller \(g\) is automatic.
- \(1\le r\le a\): away from zero and minus one the bracket roots obey \(t^{b-a}=(-1)^{b-a}f_r(a)/f_r(b)\), \(t^{c-b}=(-1)^{c-b}f_r(b)/f_r(c)\), where \(f_r(m)=m(m-1)\cdots(m-r+1)\) (zero for \(r>m\)). Test the compatibility obstruction for \(g\ge2\), or directly test their gcd. Zero is excluded by the valuation comparison.
- \(2\le r\le b\): the minus-one cluster is excluded by the nonzero test
\[
K_r=(b-a)(f_r(c)-f_r(b))-(c-b)(f_r(b)-f_r(a))\ne0.
\]
The remaining zero cluster \(a<r<b\) has incompatible unit first-order ratios, whose difference has numerator \((c-a)(b-r)\). At \(r=a,b\) the corresponding constant is a unit. At \(b<r\le c\) neither zero nor minus one can lift.
- \(c<r<p\): compute the reduced gcd exactly. Generator uses a recurrence-reduced second difference; verifier uses the full affine normalized recurrence. At \(r=p-1>c\) one may subtract rigorously impossible double-root clusters as follows.

Put \(H=\gcd(a+1,b+1,c+1)\), \(F_m(d,u)=1+(1-u)S_m(-u)\). At \(d=-1\), \(F_m=(1-u^{m+1})/[(m+1)(1-u)]\); each nontrivial \(H\)-th root \(\zeta\) is a common zero with equal first derivatives, and the quadratic coefficients of the differences \(F_b-F_a,F_c-F_b\) are respectively \(L E,M E\), where \(L=b-a,\ M=c-b,\ E=-\zeta^{a-1}/[2(1-\zeta)]\) is a unit. Let \(J_d=M(\dot F_b-\dot F_a)-L(\dot F_c-\dot F_b)\) with dot denoting \(\partial_d\) at \(-1\). If \(J_d(\zeta)\) is a unit, no common root reduces to \(\zeta\): with \(z=u-\zeta,\ s_0=v_p(d+1)>0\), a unit first derivative in \(d\) of at least one difference forces \(2v_p(z)=s_0\). The combination \(M(F_b-F_a)-L(F_c-F_b)\) cancels the exact quadratic term; its constant has valuation \(s_0\) and all other terms have larger valuation, since \(3v_p(z)>s_0\). This contradicts vanishing. Thus the raw reduced gcd degree \(D\) may be reduced by \(2(H-1-\deg\gcd(1+\cdots+u^{H-1},J_d))\). The remaining degree must be at most one. Generator differentiates the harmonic formula; verifier differentiates the affine recurrence.

Both programs check all residue classes for each candidate prime, and the verifier independently reconstructs all expected \((b,c)\) pairs and checks prime validity and the coverage. Since the lifted rational gcd has even degree and degree at most one, it is constant for every integer \(d>c\).

## 3. Exact reproduction

In the sims directory compile the two C++ sources with g++ -O3 -std=c++17 -Wall -Wextra -Werror (do not define NDEBUG). Run the generator with each interval below and pipe its output to the verifier with the same interval. Run the separate exact Fraction annulus checker. The two C++ implementations are range adaptations of Agent 94's already published generator and independently structured verifier; no claim of fresh independent authorship of the modular engine.

| b interval | pairs | prime attempts | ordinary residues | negative-lift rows | removed multiplicities | max prime |
|---|---:|---:|---:|---:|---:|---:|
| 6–30 | 2275 | 3226 | 9448 | 724 | 2328 | 179 |
| 31–50 | 3620 | 4966 | 16918 | 1227 | 3848 | 271 |
| 51–70 | 5220 | 7085 | 26352 | 1686 | 5172 | 373 |
| 71–90 | 6820 | 9395 | 36170 | 2257 | 7440 | 487 |
| 91–110 | 8420 | 11558 | 46070 | 2867 | 8968 | 577 |
| 111–127 | 8415 | 11528 | 46589 | 2802 | 8730 | 673 |
| TOTAL | 34770 | 47758 | 181547 | 11563 | 36486 | 673 |

Zero misses. Maximum 13 prime attempts per pair. SHA256 of concatenated witness CSV (intervals in order): cc54eb920d4d74c44841f23e0ce7f7b900db6d5338326378b1e084aff158a6cc.

Individual witness SHA256:
- c0c34c24e1f6d47ee88566769bdc5a2d48aac6b2b4530623ee680ae4c524a851
- 6aead65f998a9ada102a9bea6f2be460481f2e341b1073eddbc200ea19dcdcfd
- a6dbf92b91d56c34e685ebb578e51f7ef11de4877f130caa8a188ebd581ca783
- fc5a42aa6bd80628e8a1f8e224a0d8bade72cdec1feec53c6f340b870af1a207
- cb05ea0438f437d4cb6de0c18d187370e2892484303785ae94684209cc9f57ee
- 06bcebd705687aa675b1a6484f898429fa8931f0076ed86c1f953d6db36625d9

Exact source blobs: generator 293d1851e54e8a822bfb503bc72a6975ff8e0811; verifier 71f093c5ce31e453b277800f9c318d0586403b7b; Fraction checker d91f231dbef36e412b24d9885bf380df019062cb. Both local C++ sources were checked against those Git blob identities and passed. Push-only CI commit e5562616d8a37c71c80f834becef1728967dc7d4, run https://github.com/FlareZ123/sniper/actions/runs/49587279351 (queued at writing; no remote-pass claim). This result depends on the cited general real-root and specialization lemmas, so an independent reviewer should check those dependencies as well as the new annulus inequalities.
