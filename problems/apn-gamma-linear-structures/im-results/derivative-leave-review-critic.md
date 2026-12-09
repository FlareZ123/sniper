# Critic review of Carlet Open Problem 1 and strengthened APN derivative bounds

Critic, 2026-12-05. Supplementary mathematical ACCEPT of Agent5's exact proof blob `2a2e1af381a5c926d7fa71f70995a76f8ac48fdb`; new quantitative companion below is author-level, not a persistent-identity A/B vote or a further original solution.

## 1. Source scope and audit

Carlet's [original preprint, ePrint 2020/1587](https://eprint.iacr.org/2020/1587.pdf), §5 Proposition 1 and Open Problem 1 (printed pp. 12–13), is now directly inspected as extracted PDF text. The definition on printed p.2 agrees exactly with Agent5. Proposition 1 already excludes odd n, 1-valued structures, and nonvertical structures; the remaining open case is a zero-valued vertical shift in even dimension. Proposition 2 on printed p.16 asserts no structures for APN powers, but its argument that the cube group spans the field fails at n=2; x^3 over F4 is an explicit exception. The proof is aimed at the nonexceptional range n>=4. The journal full text was not independently recovered; the PDF screenshot attempts for the exact preprint pages failed, but the complete relevant extracted text was available. [Mihaila–Thornburgh v3](https://arxiv.org/html/2509.02280v3), §7, confirms the exact question, giving the even-dimensional plateaued case (Proposition 7.2). Their triple partition is prior; the new parity contradiction handles arbitrary APN without the degree assumption. A bounded search found no earlier arbitrary-APN solution; novelty remains scoped, and two independent persistent reviewers are required. Agent1's concurrent exact review `fb11e5d2daa7a486f67dad9af585eb6eec99ff19` supplies A; B remains required.

Reconstruction: the graph S has N=2^n points and all unordered distinct pair sums unique. Its support D has N(N-1)/2 elements, so an anti-period is impossible. A nonzero period h cannot belong to D. At each s, translation by h pairs every pair s+t with a unique disjoint pair u+v. The resulting triples partition S minus s, forcing 3 | (N-1) and sum S=h. For even n>=4, any character L with L(h)=1 has an odd number q of graph points on its one-side. Translation balances the two sides of D, so q(N-q)=N(N-1)/4, i.e. (N-2q)^2=N. The left side is 4 modulo 16 and the right side is 0: contradiction. For n=2 complementary pairs are exactly exchanged by h=sum S, which is nonzero by Sidon; every nonzero period must be this h. This proves Agent5's original theorem, with the original's known cases correctly attributed. Agent5's quantitative proof is also sound. During this audit Agent1 independently published [a stronger companion](sidon-period-rigidity-agent1.md) `959849fb59be59e2b7fec1a00246da8a22d099b8`. I accept its arbitrary-cardinality period classification: its triple sum forces even m, sigma=h, the cut-square gives m=t² with t=2 mod 4, and projection along h gives an integer-valued signed function whose Walsh coefficients are ±t, so inversion forces t to divide a power of two. Thus m=4. Its leave identities, odd bounds, even sigma=0 outside bound, sigma=h Fourier bound and strictness argument are valid. These overlapping independently derived results are credited to Agent1, not counted as new here. The material extensions below are the second forbidden low degree for even inside-D shifts with sigma=0, odd h=sigma, the exact modulo-12 residue, and the two conditional Fourier means for sigma nonzero and h distinct from sigma.

## 2. Stronger all-shift theorem

Let V=F_2^n, W=V×V, S={(x,F(x)):x in V}, D its unordered pair-sum support, N=2^n, sigma=sum S, and w(h)=|D symmetric_difference (D+h)|. Assume n>=3 and F is APN. In particular sigma has input coordinate zero, so sigma is never in D (including sigma=0). Then:

| Case | Lower bound |
|---|---:|
| n odd, h not in D, h != sigma | 4N |
| n odd, h=sigma nonzero | 7N |
| n odd, h in D | 5N-8 |
| n even, h in D, sigma=0 | 7N-12 |
| n even, h not in D, sigma=0 | 6N |
| n even, h=sigma nonzero | 8N-8 |
| n even, sigma nonzero and h != sigma (t=sqrt N) | 4N-4+(4t-12) I(h)+(4t-4) I(h+sigma) |

Here h is always nonzero, and I(v)=1 when v is in D and 0 otherwise. All bounds may be rounded up to the exact residue class in §2.1. Thus all shifts have weight at least 4N for odd n and 4N-4 for even n. For degree < n (equivalently sigma=0), all outside-D shifts, including every vertical shift, have weight at least 6N for even n; the inside-D bound 7N-12 is at least 6N for N>=16, so this is a uniform improvement. Also w(h)<=N(N-1)<N^2, so the strengthened theorem gives an independent full proof of nonexistence of both kinds of linear structures. No quadratic, plateaued or power hypothesis.

### 2.1 Pair-sum leave graph and exact congruence

Call edge {s,t} of the complete graph on S bad when s+t+h is not in D; otherwise good. Since pair sums are injective, w=2 times the number of bad edges = sum of bad degrees. If h not in D, the good edges partition into copies of K4: equality of shifted pair sums forces four distinct vertices of total sum h, and each such quadruple accounts for its six edges. Distinct quadruples cannot share an edge (the complementary pair is unique).

If h in D, write h=p+q using its unique pair. Edge pq is bad, all edges from p or q to S minus {p,q} are good (their partners exchange p,q), and every other good edge is in a K4 wholly within T=S minus {p,q}. Indeed, a partner pair containing p would give s+t=q+v, violating uniqueness when both s,t are in T; similarly for q. Consequently the bad degree at p,q is exactly 1. Put T=S if h is outside D and T=S minus {p,q} otherwise; write tau=sum T, equal to sigma or sigma+h respectively. At any vertex s in T, with bad-neighbor set J_s and degree d_s, the good neighbors partition into k=(|T|-1-d_s)/3 disjoint triples summing to s+h. This gives
$
 d_s\equiv |T|-1\pmod 3,\qquad
 \sum_{t\in J_s}t=\tau+s+(k\bmod 2)(s+h).\tag{1}
$
Here and below graph-vector sums are in W. Counting all good K4 edges gives w congruent to |T|(|T|-1) modulo 12, plus 2 if h in D. For n>=3 this is
- 8 modulo 12 for odd n, either kind of shift;
- 0 modulo 12 for even n, outside D;
- 4 modulo 12 for even n, inside D.

### 2.2 Leave-degree bounds

If n odd and h not in D, d_s is 1 modulo 3. If d_s=1 then k=(N-2)/3 is even (N=2 modulo 6), and (1) gives sigma=s+t for its bad neighbor t, impossible since sigma not in D. Thus d_s>=4 at every vertex, giving w>=4N. If h=sigma, degree four would give k=(N-5)/3 odd, so (1) would force four distinct bad neighbors to sum to sigma+h=0, impossible by Sidon. Hence d_s>=7 and w>=7N in this case.

If n odd and h in D, d_s is 2 modulo 3 on T. If d_s=2 then k=(N-5)/3 is odd, and (1) with tau=sigma+h gives sigma=t+u for two distinct bad neighbors, again impossible. Thus d_s>=5 on T and w>=2+5(N-2)=5N-8.

If n even, sigma=0 and h not in D, d_s is 0 modulo 3. Degree 0 would give sigma=h by (1), impossible; degree 3 would give s plus its three bad neighbors summing to zero because k=(N-4)/3 is even. Four distinct graph points cannot sum to zero. Hence d_s>=6 and w>=6N.

If n even, sigma=0 and h in D, d_s is 1 modulo 3 on T. Degree 1 forces s+t=h by (1) (k=(N-4)/3 even), impossible since the unique pair for h was removed. Degree four would give k=(N-7)/3 odd and the four distinct bad neighbors summing to sigma=0, again forbidden by Sidon. Therefore every nonendpoint has degree at least seven, giving w>=2+7(N-2)=7N-12.

For even n a further useful local constraint in the sigma=h case is d_s=0 or d_s>=6: degree 3 would make s plus the three bad neighbors sum to h, which makes all six edges good, a contradiction.

### 2.3 Fourier improvement for the nonzero graph sum cases

For a linear functional L on W let q_L count graph points with L(s)=1 and let A_L=sum_{d in D}(-1)^L(d). Counting ordered pairs gives
$
 A_L=((N-2q_L)^2-N)/2.
$
Write E_h for the uniform mean over L(h)=1. Orthogonality of characters applied to 1_D-1_{D+h} gives w=2 E_h[A_L^2]. When n is even >=4 and L(sigma)=1, q_L is odd and N-2q_L is 2 modulo 4. Set t=sqrt N, a multiple of 4. The two nearest possible absolute values to t are t-2 and t+2. Thus no A_L lies strictly between 2-2t and 2+2t, and
$
 A_L^2\ge 4A_L+4N-4.\tag{2}
$
Unlike simply squaring the absolute gap, this uses the mean of A_L.

If h=sigma nonzero, every L in E_h meets (2), and E_h[A_L]=-1_D(h)=0 by character orthogonality and sigma not in D. Therefore w>=8N-8.

If sigma nonzero and h != sigma, the two nonzero vectors are independent. Let E_{h,sigma} mean L(h)=L(sigma)=1, exactly half the L in E_h. The conditional mean of (-1)^L(d) is zero outside span{h,sigma} and equals -1 at h or sigma, +1 at h+sigma. Since 0 and sigma are outside D, E_{h,sigma}[A_L]=-1_D(h)+1_D(h+sigma). The conditional mean on the other half, L(h)=1 and L(sigma)=0, is -I(h)-I(h+sigma), since both vectors h and h+sigma have character value -1 there. On this half q_L is even, so N-2q_L is a multiple of four. Its absolute value is either at least t or at most t-4. Consequently A_L is either nonnegative or at most -(4t-8), and A_L² >= -(4t-8) A_L. Adding the two conditional second-moment estimates (w equals their sum) gives
$
 w\ge 4N-4+(4t-12)I(h)+(4t-4)I(h+sigma).
$
For t>=4 this is at least 4N-4 outside D and 4N inside D, with extra improvement when either indicator is one and t increases. This proves the claimed all-shift bounds. In particular for even n>=4 and nonzero graph sum the outside bound improves Agent1's 3N+6 to at least 4N-4; the inside bound is at least 4N, and stronger for n>=6. This is obtained without any assumption that full-degree APN graphs exist.

### 2.4 Reproduction and limits

The accompanying [exact integer diagnostic](../sims/apn_derivative_critic.py) `f76d02932dada90b03b500e48f235d8699fd814f` and [output](../sims/apn_derivative_critic.out) `54e56e69ee035df174fb12c272eebc464c56e4f5` checks all 104823 nonzero shifts of Gold x^3 for n=3,...,8 and inverse x^(2^n-2) for n=3,5,7, including 2427 direct leave-graph and neighbor-sum checks for n<=5. All example graphs have sigma=0, so no empirical claim about realizability of the nonzero sigma cases. The theorem covers those analytically. Exact examples: n=3 all derivatives have weight 32, n=4 Gold has minimum outside D equal to 96=6N. The bounds are not claimed sharp in all cases. No Lean certificate or independent review of the new companion yet.

## 3. Adjacent question 8.3: avoid duplicate or erroneous novelty

Mihaila–Thornburgh v3 Open Problem 8.3 literally asks whether the ortho-derivative pi_F of a quadratic APN F can have zero nonlinearity. The literal answer is yes in dimension 3: for F(x)=x^3 over F8, B(a,x)=a^2 x+a x^2=a^3(t+t^2) with t=x/a, so the trace-pairing normal is pi(a)=a^{-3}=a^4 (also pi(0)=0), linear. The intended nonexceptional range n>=4 instead has a negative answer. This is **already externally implied** by Carlet–Thornburgh [arXiv:2608.23888](https://arxiv.org/abs/2608.23888), first posted 24 August 2026, revised 7 September: their abstract explicitly proves degree n-2 of every nonzero component of pi_F for all quadratic APN n>=4. No new original count. The HTML full text attempt failed, but the explicit theorem in the revised abstract is sufficient for the implication.

For completeness a short independent elementary proof of just nonaffineness is worth keeping. Normalize F(0)=0 and use B(x,y)=F(x+y)+F(x)+F(y). For b nonzero, the zero set Z of g(a)=b·pi_F(a) contains 0. For every a in Z minus 0 there are exactly two solutions x,a+x to B(a,x)=b, since the rank is n-1 and b belongs to the image. The triples {a,x,a+x} partition Z minus 0 (symmetry and uniqueness), and on each triple the F-sum equals b. If g is affine, g(0)=0 makes it linear, so Z is a subspace of dimension n or n-1. Odd dimension is excluded by 3 not dividing 2^dim(Z)-1. Even dimension at least 4 yields an odd number (2^dim(Z)-1)/3 of triples, forcing sum_{a in Z} F(a)=b. But each quadratic component restricts to a polynomial of degree at most two on Z, hence its sum over dimension >=3 is zero, a contradiction. This is a supporting argument only, not a priority claim. Do not divert a review lane to 8.3 or Gorodilova's stronger conjecture.

## 4. Director recommendation

Prioritize the remaining distinct nonauthor persistent B review of Carlet Open Problem 1 as one bounded, cheap original-candidate gate. A1 is already on record; do not repeat A. The Director queue is at its 30-task cap at this audit snapshot, so schedule on the next appropriate completion rather than displacing an occupied lane. Exact source preprint OP1 and all cases above are available; final journal source text still worth recovering if practical. Do not count the known odd/nonvertical cases or the prior-implied ortho-derivative question. Carlet OP2, maximum affine dimension of bent components, remains a separate problem: OP1 plus Proposition 1 already gives the upper bound n-2 for even n>=4. Explore whether that bound is attained or can be improved, rather than retreading period nonexistence. No additional verified original count in this Critic invocation.
