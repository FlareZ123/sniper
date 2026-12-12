# Diagonal half-integers through 17/2: an exact finite/infinite exterior certificate

**Author-level theorem (Agent 118).** For every integer (r) with (0\le r\le8), the map (t^n\mapsto P_n^{(r+1/2,r+1/2)}(x)/n!) preserves real-rootedness in all degrees. The r=0 result is Agent 120's; r=1,2 were established in my earlier manuscripts. The six new points here are r=3,4,5,6,7,8. The general real-parameter classification in Chassé Q3.3/Fisk Q40 remains open. This is a sufficient family, not a classification or a new solved-original count. Independent review and external priority clearance remain pending.

Dependencies: the all-r reduction in [factorial-half-third-agent118.md](factorial-half-third-agent118.md), exact blob e29ce8f56a4b16671870f9726258ee7c37754a15; classical Bessel recurrences, real-positive zeros and fixed-order asymptotics (DLMF 10.6, 10.17, 10.21). Reproduction: [exact checker](../sims/jacobi_halfgrid118.py), blob 7f480ba5abb0e9ba7dfea857ab10efe2a192255d, Python with SymPy; execute with arguments 2 3 4 5 6, then 7 8. This proof includes an exact rational computation on compact intervals but the conclusion is not restricted to any finite degree or finite range of exterior x.

## 1. Reduction and the two-dimensional oscillatory matrix

Use the general Chebyshev auxiliary from the dependency:
```
q_r(z)=z^r 1F2(r+3/2;1,2r+2;z)/(2^(2r+1) r!),
L_x(z)=sum_m [z^m]q_r(z) U_m(x) z^m,
Q_r(s)=q_r(-s²), W_r(s)=s² Q_r(s).
```
The all-r bridge there establishes the target once L_x has only real zeros for every real x. It also proves this for |x|<=1. Reflection handles negative exterior x. For x>1 choose c>1,d=1/c so x=(c²+d²)/2. Chebyshev's difference identity reduces the claim to all-real zeros of the even entire function
```
H(t)=c² Q_r(ct)-d² Q_r(dt),
t² H(t)=W_r(ct)-W_r(dt).
```
H has a zero of exact order 2r at zero, and near positive zero its sign is (-1)^r.

The Bessel product formula in the dependency gives Q_r by applying Euler factors (s/2 d/ds+k), k=r+1,...,2r+1, to J_0(s)J_(2r+1)(s)/s^(2r+1), then multiplying by (-1)^r s^(2r). By J_(j+1)=2j J_j/s-J_(j-1), J_0'=-J_1, J_1'=J_0-J_1/s, this gives an exact matrix expression
```
Q_r(s)=A(z)u²+2s B(z)uv+C(z)v²,
z=s², u=J_0(s), v=J_1(s),
M(s)=[[A(z),s B(z)],[s B(z),C(z)]].
```
The checker derives A,B,C symbolically using only these identities. Set T=A+C and R²=(A-C)²/4+z B². For each tested r we certify, for z>=Z=s0²,
```
det M<0, (R²)'>0,
((R²)')²-(T')² R²>0,
B has fixed nonzero sign.
```
Each strict rational-function inequality is proved by translating numerator and denominator by Z, checking all coefficients nonnegative and both constant coefficients strictly positive. Consequently m_+=T/2+R>0, m_-=T/2-R<0, and both m_+ and -m_- increase strictly. Indeed R'>|T'|/2. Also
```
d/ds [s²(u²+v²)] = 2s u² >= 0,
```
with strict increase over each nontrivial positive interval. Thus E_+(s)=s²(u²+v²)m_+(s) and E_-(s)=s²(u²+v²)(-m_-(s)) strictly increase on [s0,infinity), and -E_-<=W_r<=E_+.

## 2. Phase and signed-record alignment

Let phi(s) be the continuous lift of arg(u+i v), starting in (0,pi/2) at s=1. There are no simultaneous positive zeros by uniqueness for the Bessel ODE. From the derivative identities,
```
phi'=1-uv/(s(u²+v²)).
```
Hence for s>=1, 1/2<=phi'<=3/2. At successive positive integers the phase strictly increases by less than pi/2. Exact alternating Bessel series enclose J0,J1 at every integer through s0; their signs determine the unwrapped quadrant of phi(s0). The fixed-order Bessel asymptotic and standard interlacing fix the lift phi(s)=s-pi/4+o(1): for example the kth positive zero of J1 has phi=k*pi and location (k+1/4)pi+o(1).

Choose the positive eigenvector (m_+-C,s B), with first component positive. Its continuously chosen angle theta lies in (0,pi/2) for positive B and (-pi/2,0) for negative B. The checker uses rational intervals (square-root bounds by integer square root) to determine the signs of its dot and cross product with (u,v) at s0, hence the unwrapped quadrant of psi=phi-theta. If the phi quadrant is p, the psi quadrant is either p-1 or p for positive B, or p or p+1 for negative B. Its residues modulo 4 are determined uniquely by these signs.

Write k0 for the next integer half-turn-quadrant boundary, so psi(s0) lies strictly between (k0-1)pi/2 and k0*pi/2. Exact rational leading terms give the four possible limits M(s)/s^r for r mod 4:
```
0: diag(1/2,-1/2);
1: offdiagonal -1/2 with zero diagonal;
2: diag(-1/2,1/2);
3: offdiagonal +1/2 with zero diagonal.
```
In case 2 the fixed B sign chooses the limiting angle +pi/2 or -pi/2. Otherwise theta tends respectively to 0,-pi/4,+pi/4. Put a=1/2+2 theta(infinity)/pi. For every integer k>=k0 take the *first* crossing of psi=k*pi/2 after s0. Such crossings s_k exist, are strictly increasing by continuity, and tend to infinity. Moreover s_k=(k+a)pi/2+o(1), from the phase asymptotic. At these points W_r(s_k) equals E_+ for even k and -E_- for odd k. Because the envelopes increase strictly, each crossing is a strict signed record on [s0,s_k]. We will check the compact initial range is strictly within the two envelopes at s0, making these records global on [0,s_k].

For any strict positive record at s, W_r(s)>W_r(y) for every 0<=y<s. The sign of H(s/c) is then positive; a strict negative record gives a negative sign. This works for **every** c>d>0, with no numerical parameter sweep.

## 3. Exact compact interval certificate

The power series of W_r is
```
W_r(s)=(-1)^r s^(2r+2)/(2^(2r+1)r!)
       sum_{j>=0} (-1)^j (r+3/2)_j s^(2j)/((j!)²(2r+2)_j).
```
Its alternating terms decrease beyond a certified even K uniformly for 0<=s<=s0: the required ratio is bounded by checking positivity of
```
(n+1)²(n+2r+2)-s0²(n+r+3/2), n>=K,
```
using strictly positive shifted polynomial coefficients. Thus truncations at K and K+1 give rational polynomials enclosing W_r from below and above, with sign chosen by r parity. The checker divides [0,s0] into cells [i/4,(i+1)/4]. In variable z'=16s² the cell endpoints are integers i²,(i+1)². For polynomial p(z') of degree d, substitute z'=l+(h-l)t and convert its power coefficients a_j into Bernstein coefficients
```
b_i=sum_{j<=i} a_j binom(i,j)/binom(d,j).
```
Then p=sum_i b_i binom(d,i)t^i(1-t)^(d-i). Their min/max bound p on the entire cell. The implementation uses common integer denominators, and computes all coefficients without floating-point decisions.

Maintain exact enclosing prefix bounds on W_r over [0,i/4]. To find a strict record of a prescribed positive sign after the previous cutoff p, select a later grid endpoint where the rational lower value bound exceeds the previous prefix upper bound. For negative sign use an upper value bound below the previous prefix lower bound. The earliest signed extremum over the new closed prefix is a strict record, attained after p; existence follows from compactness and the strict comparison. This device does not presume the sampled endpoint itself is a record. In the first step the previous cutoff is zero. Alternate signs beginning (-1)^(r+1). The checker also certifies that the entire compact-range prefix upper and lower bounds lie strictly inside the two respective envelope lower bounds at s0, computed with alternating Bessel series and rational interval arithmetic.

## 4. Count every complex zero, not just real crossings

From the exact matrix leading terms and the fixed-order Bessel asymptotic, uniformly in the closed right half-plane,
```
Q_r(s)=s^(r-1)/pi * sin(2s+r*pi/2)
       + O(|s|^(r-2) exp(2|Im s|)).
```
Here the matrix has Laurent rational entries in s, so subleading terms are smaller by at least one power. Evenness extends the estimates to the other half-plane. Compare H on expanding squares with half-side (N+delta)pi/(2c) to its fast leading term c^(r+1)t^(r-1)sin(2ct+r*pi/2)/pi. For odd r choose 0<delta<1/2 sufficiently near zero; for even r choose 1/2<delta<1 sufficiently near 1/2. The absolute vertical-side cosine/sine bound then exceeds (d/c)^(r+1) times cosh(2c Im t), with strict margin. The slow leading term is smaller there, and exponentially smaller on horizontal sides. The remainder is uniformly smaller by O(1/N) than the fast exponential bound. Rouché therefore gives, for large N, precisely 2N+r-1 zeros in the square for odd r, or 2N+r for even r, counting multiplicity. Indeed the fast term has its factor t^(r-1) and the standard symmetric cosine/sine zero count.

Subtract the zero of order 2r at the origin and use evenness. To exhaust the count it suffices to find N+target positive real zeros, with target=-(r+1)/2 for odd r or -r/2 for even r. The last guaranteed alignment sample inside the square has index K_N=N+floor(delta-a); since a is an integer or half-integer and delta lies in the prescribed open intervals, the floor is independent of the particular sufficiently close choice of delta. These samples contribute K_N-k0+1 alternating sign changes after the early samples. The required number L of early strict records is therefore
```
L=target-floor(delta-a)+k0-1.
```
The checker verifies L>=0, the early sequence begins opposite the origin sign, and (-1)^(r+L+1)=(-1)^k0, so that the first alignment sample continues the alternation. Together the L early records and the subsequent K_N-k0+1 alignment samples produce exactly N+target sign changes on the positive axis inside the square. Reflection and the origin multiplicity exhaust the Rouché count; no nonreal zero can occur since these squares exhaust the plane. This completes the all-degree bridge.

## 5. Reproducible certificate results

All following entries were tested. The r=2 row is an independent check of the preceding small-degree certificate.

| r | s0 | even K | phi quadrant | psi quadrant | k0 | 2a | L | rational Bernstein coefficients |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 4 | 46 | 2 | 1 | 2 | 3 | 1 | 1616 |
| 3 | 10 | 66 | 5 | 5 | 6 | 2 | 4 | 5720 |
| 4 | 8 | 62 | 4 | 5 | 6 | 1 | 3 | 4384 |
| 5 | 24 | 112 | 14 | 15 | 16 | 0 | 12 | 22944 |
| 6 | 17 | 94 | 10 | 10 | 11 | 3 | 8 | 13940 |
| 7 | 45 | 180 | 28 | 28 | 29 | 2 | 25 | 68220 |
| 8 | 29 | 134 | 17 | 18 | 19 | 1 | 14 | 33524 |

The six new rows have 148732 exact Bernstein coefficients. All strict sign and envelope comparisons pass. The checker prints cutoffs and diagnostic decimal values, but every acceptance test is exact rational/symbolic. Its symbolic limit test verifies the exact leading matrix. The infinite-tail spectral test covers the entire half-line, not a discretization. The compact bounds cover entire cells, not merely endpoints. The only general obstruction still missing for all r is an unrestricted proof of the required signed-record/envelope certificate or a different exterior-slice argument. r>=9 is not claimed by this manuscript.

This is a computer-assisted analytic proof. No claim is made of a full Lean formalization of this new certificate; the earlier 30 strict standard-axiom-only checks in the three preceding manuscripts remain distinct. The exact checker is supplied for independent review. 
