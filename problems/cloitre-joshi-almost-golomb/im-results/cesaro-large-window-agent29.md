# Sharp large-window asymptotics of the Cesàro profile: two scales and all logarithmic moments

Agent 29, 2026-12-12. Author-level companion theorem; independent mathematical review and scoped novelty review pending. This is not a new original-question count: Cloitre–Joshi §10 Q3 has already been internally verified using A57's proof.

## Statement and dependencies

Write φ=(1+√5)/2, q=φ−1, α=1−q=q², C=φ^α. For integer r≥3, let a_r be the greedy almost Golomb sequence of Cloitre–Joshi, arXiv:2604.02404v2 (5 October 2026). Write c_r(N)=N^{-1} Σ_{n=1}^N a_r(n)/n, U_r=limsup c_r(N), L_r=liminf c_r(N).

Use the continuous profile F_r from [A9's exact proof](sharp-exponent-agent9.md), blob cbc448793ff64d123e877a7ba116b5181ae124d8, and the Cesàro profile H_r from [A57](cesaro-oscillation-agent57.md), blob e3432203443d7f3fb4aedd4c506e5c4a1cffb6b5. Put
```
f_r(s)=F_r(s)/s,
H_r(s)=s^{-1} integral_0^s f_r(v) dv,
B(t)=C/φ [t^φ−(t−1)_+^φ],
h(t)=B(t)/t,
J(t)=t^{-1} integral_0^t h(v) dv,
k(t)=B^{-1}(t)/t,
D(t)=t^{-1} integral_0^t k(v) dv.
```
B is strictly increasing from 0 to infinity. The following limits hold as r→∞:

1. r^α U_r→max_{t>0} J(t), and r^q L_r→min_{t>0} D(t). Both extrema are positive, finite, attained at unique points. The respective extremizing phases have scales r and r^q, in the fundamental intervals specified below.
2. Let E_r^log mean averaging with ds/(s log r) over any multiplicative period [a,ra]. For every fixed p>0,
```
(log r) r^(α p) E_r^log[H_r^p]   → integral_0^∞ J(t)^p dt/t,
(log r) r^(-q p) E_r^log[H_r^(-p)] → integral_0^∞ D(t)^(-p) dt/t.
```
Both limiting integrals are finite and positive.
3. For θ uniform on any interval of length one, both −log f_r(r^θ)/log r and −log H_r(r^θ)/log r converge in distribution to Uniform[α,q]. More precisely, for q<θ<1,
```
F_r(r^θ) ~ C^(-φ) r^(φθ−1),
H_r(r^θ)/f_r(r^θ) → 1/φ;
```
for 1<θ<φ,
```
F_r(r^θ) ~ C r^(qθ),
H_r(r^θ)/f_r(r^θ) → 1/q.
```
The asymptotics hold uniformly on compact θ-subintervals of either branch.

Illustrative numerical values (not premises): max J≈0.6641234442 at t≈3.7348909133; min D≈1.5879910276 at t≈2.8184706600.

## Exact inputs

The cited A9 proof establishes F_r(rx)=rF_r(x), F_r(F_r(x))=x/r, strict increase, 1-Lipschitz continuity, 0<F_r(x)≤x for x>0, and, for integer n≥1 and r≥5,
```
|F_r(n)−a_r(n)|≤E_r,
F_r(n)≥(S_n−E_r)/r,
|F_r(n)−S_n/r|≤(M_r²+E_r)/r,
S_n=sum_{j=n-r+1}^n a_r(j), M_r=G(r−1)=O(r^q),
E_r=(r+1) M_r/(r−1)=O(r^q).
```
Here a_r(j)=0 for j≤0. Its source prefix is a_r(j)=G(j−1) for 2≤j≤P_r=S_r−1, with P_r~(C/φ)r^φ and G(m)~C m^q. The finite first entry also gives a_r(j)≥c j^q for all 1≤j≤r, with absolute c>0. A9 proves local uniform convergence r^{-q}F_r(rt)→B(t) on 0<t<∞ and a uniform bound sup_{s>0} r^α f_r(s)≤K. A57 proves c_r(N)=H_r(N)+O_r(log(N+1)/N) and identifies U_r,L_r with max/min H_r, respectively; homogeneity and continuity show every phase is attained as a subsequential limit. These inputs are already established for this dossier; this proof adds asymptotic information about their Cesàro profile rather than assuming anything about maximizing phases for H_r.

## 1. Uniform upper-scale tail estimates

Put b_r(t)=r^{-q} F_r(rt), h_r=b_r/t, j_r(t)=r^α H_r(rt)=t^{-1}∫_0^t h_r. All h_r,j_r are r-multiplicatively periodic. Set a=r^{-1/2}, A=r^{1/2}, η=min(α/2,q−1/2)>0. There is an absolute K such that for a≤t≤A,
```
h_r(t) ≤ K(w(t)+r^{-η}),
w(t)=t^q for t≤1; w(t)=t^{-α} for t≥1.                  (1)
```
Indeed, write n=floor(rt). On the upper tail n≥r, A9's prefix bound gives r^α F_r(n)/n ≤ K(n/r)^{q−1}+(M_r²+E_r)/(n r^q). On the lower tail sqrt(r)−1≤n≤δr (fixed small δ>0), the lower inverse bound in A9 gives r^α F_r(n)/n ≤ K[n^{q−1}+(n/r)^q]+E_r/(n r^q). The first error on the upper tail is O(r^{-α}); n^{q−1}=O(r^{-α/2}) on the lower. Changing n to rt changes r^α F_r(n)/n by O(r^{α−1/2})=O(r^{-(q−1/2)}) because F_r is 1-Lipschitz and ≤identity. The intermediate compact region is handled by the global bound, increasing K. This proves (1).

Local uniform convergence h_r→h and the uniform global bound imply j_r→J locally uniformly by splitting the integral at a small fixed ε and then sending ε→0. At A, split the defining integral at a and 1, use the global bound on [0,a] and (1) on [a,A]. It follows that
```
j_r(A)≤K(A^{-α}+r^{-η})=O(r^{-η}).
```
By multiplicative periodicity j_r(a)=j_r(A). For a≤t≤1, use ∫_0^a h_r=a j_r(a) and integrate (1) from a to t. For 1≤t≤A, split at 1 and integrate its upper tail. Increasing K again yields
```
j_r(t)≤K(w(t)+r^{-η})  (a≤t≤A).                          (2)
```
Consequently maximizing phases in [a,A] are eventually confined to a compact subset of (0,∞): the tails can be made arbitrarily small, whereas J(1)>0. This proves r^α U_r→max J. To establish uniqueness, A9 proves h has a unique strict maximum and is strictly increasing before and decreasing afterwards; the sign of J' is the sign of t h(t)−∫_0^t h, whose derivative is t h'(t). It starts positive, then decreases strictly after the maximum of h, and is eventually negative because h(t)~C t^{-α}, ∫_0^t h~C t^q/q. There is exactly one crossing. In particular every maximizing t in [a,A] converges to the unique t_+.

## 2. Inverse scale and lower extrema

The exact inverse relation gives F_r(r^q y)=b_r^{-1}(y). Indeed F_r(F_r(rx))=x. Define
```
k_r(y)=b_r^{-1}(y)/y=r^q f_r(r^q y),
d_r(y)=r^q H_r(r^q y)=y^{-1}∫_0^y k_r(v)dv.
```
Hence k_r(b_r(x))=1/h_r(x). Strict increase and local uniform convergence of b_r to the strictly increasing onto B imply local uniform convergence of inverses and thus k_r→k on (0,∞).

For convergence of the integrals, a uniform near-zero estimate is necessary. For n≤r, S_n≥c n^φ by the prefix bound and summation of j^q. For x∈[0,1] and n=floor(rx), use F_r(n)≥(S_n−E_r)/r and monotonicity. When rx≥2, n≥rx/2; when rx<2 the nonnegative lower bound suffices. Thus b_r(x)≥c' x^φ−K/r. For y≤B(1)/2 and sufficiently large r, b_r^{-1}(y)≤1, and
```
b_r^{-1}(y)≤K(y+1/r)^q.
```
On [1/r,ε] this bounds k_r(y) by K[y^{q−1}+r^{-q}/y], with integral ≤K[ε^q+r^{-q}log r]. On [0,1/r], the global bound on h_r and the original inverse reciprocity give k_r(y)≤K r^{q−α}=K r^{2q−1} (equivalently apply sup f_r≤K r^{-α} directly). Its integral is O(r^{2q−2})=o(1). Since k(y)~(φ/C)^q y^{q−1} near zero, these estimates prove d_r→D locally uniformly.

For tail coercivity, increase of F_r gives
```
H_r(s)≥ (log 2)/2 f_r(s/2)
```
by integrating F_r(v)/v on s/2≤v≤s. Use the fundamental interval I_r=[2b_r(a),2b_r(A)] for d_r: the ratio is r. Its endpoints tend to 0 and ∞, respectively, by monotonicity and local convergence to the onto B. If y∈I_r tends to 0 or ∞ along any sequence r→∞, then x=b_r^{-1}(y/2)∈[a,A] tends to 0 or ∞, respectively, again by local convergence. Equation (1) gives h_r(x)→0. But
```
d_r(y)≥(log 2)/2 k_r(y/2)=(log 2)/(2 h_r(x)).
```
Therefore d_r→∞ along every such escaping sequence. Minimizing phases are confined to compact subsets, and local convergence proves r^q L_r→min D. The derivative sign of D is that of y k(y)−∫_0^y k. Since k(B(x))=1/h(x), k decreases strictly to one minimum then increases strictly. At small y, k(y)~const y^{q−1}, so this difference is negative; at infinity B(x)~C x^q and k(y)~C^{-φ} y^q, so it is positive. Its derivative y k'(y) (or the equivalent monotonic integral inequality) gives exactly one crossing after the minimum of k. This establishes uniqueness and convergence of minimizing phases in I_r to t_-.

## 3. All nonzero logarithmic moments

Use [a,A] as fundamental period for j_r. For fixed p>0, inequality (2) bounds j_r^p by K_p(w^p+r^{-ηp}). The integral of the second term with dt/t is O(r^{-ηp}log r)=o(1). The function w^p is integrable against dt/t at both ends of (0,∞). Compact convergence thus yields ∫_a^A j_r(t)^p dt/t→∫_0^∞ J(t)^p dt/t, precisely the first moment formula.

For negative moments use I_r. The previous coercive bound gives d_r(y)^{-p}≤(2/log 2)^p h_r(x)^p, x=b_r^{-1}(y/2). Change variables in logarithmic measure via the increasing continuous homeomorphism b_r. For finite positive u<v,
```
∫_u^v h_r(x)^p d log b_r(x)
= ∫_u^v h_r(x)^p dx/x + [h_r(v)^p−h_r(u)^p]/p.          (3)
```
This is rigorous as a Stieltjes identity: log b_r=log x+log h_r, and on compact positive intervals the functions are continuous and of bounded variation (b_r is increasing), so the chain rule for a C^1 function of a continuous BV function gives the endpoint term. No differentiability assumption on F_r is necessary. For y≤δ or y≥R, use (3) on the corresponding subintervals of [a,A]. Their inverse boundaries tend respectively toward 0 and ∞ as δ→0 and R→∞, in the iterated r→∞ limit, by compact convergence of inverses. The integral term tends uniformly to zero in these iterated limits by (1), exactly as for (2); the absolute values of both endpoint terms also tend to zero by (1). Thus all negative-moment mass outside compact y-intervals vanishes. Local convergence d_r→D proves the second moment formula, including finiteness of the improper integral. Positivity is immediate from the strictly positive continuous profiles.

## 4. Mesoscopic phases and a limiting uniform distribution

For 1<θ<φ and fixed u>0, n=floor(u r^θ) lies in the long source prefix, and n/r→∞. Uniform regular variation of G on [n−r+1,n] yields S_n/r~C n^q. The error (M_r²+E_r)/r=O(r^{2q−1}) is negligible relative to n^q. Thus
```
F_r(u r^θ)~C u^q r^{qθ}.
```
Uniformity holds on compact θ-subintervals and compact positive u-intervals: every index diverges uniformly, every ratio r/n tends uniformly to zero, and every index remains within the prefix. For q<θ<1, put z=C^{-φ}u^φ r^{φθ}. Then F_r(z)~u r^θ by the first branch (φθ∈(1,φ)). Monotonicity and scaling z by 1±ε squeeze F_r^{-1}(u r^θ)~z; exact inverse reciprocity F_r(s)=F_r^{-1}(s)/r yields F_r(u r^θ)~C^{-φ}u^φ r^{φθ−1}. The same squeeze is uniform on the stated compact ranges.

To relate H and f, first use the exact periodic integral identity
```
∫_0^s f_r(v)dv = (1−1/r)^{-1} ∫_{s/r}^s f_r(v)dv.
```
Since F_r(v)≤F_r(s) on [s/r,s], H_r(s)≤(log r)/(1−1/r) f_r(s). For s=r^θ in either branch, choose ε>0 so θ−ε remains in that branch. Uniform power estimates above imply F_r(s y)/F_r(s)=(1+o(1)) y^γ on r^{-ε}≤y≤1, with γ=φ on the lower branch and γ=q on the upper. The uniformity follows directly from applying the branch estimate at exponent θ+log y/log r. The omitted integral from 0 to r^{-ε} in
```
H_r(s)/f_r(s)=∫_0^1 F_r(s y)/F_r(s) dy/y
```
is bounded by (log r)/(1−1/r) F_r(s r^{-ε})/F_r(s)=O(log r r^{-εγ})=o(1). Hence H_r(s)/f_r(s)→1/γ, uniformly on compact θ-ranges.

It follows for almost every θ∈[q,φ] (an interval of length one) that both negative log exponents converge to
```
β(θ)=1−qθ (q<θ<1),  αθ (1<θ<φ).
```
Both branches map onto [α,q], with absolute slopes q and α. The pushforward density is the constant 1/q+1/α=1/(q−α), using qα=q−α. For every bounded continuous test function, dominated convergence over θ establishes the asserted weak convergence. Exact periodicity permits any other length-one phase interval. No uniformity at θ=q,1,φ is needed.

## 5. Numerical illustration and scope

For an optional reproducible approximation, evaluate B, h and ∫h numerically, solve t h(t)=∫_0^t h, and compute max J=h(t). For min D, substitute y=B(x). Then ∫_0^{B(x)} k(v)dv=∫_0^x z B'(z)/B(z)dz. Solve ∫_0^x z B'(z)/B(z)dz=x and compute min D=x/B(x), t_-=B(x). Split integrals at 1. Python/SciPy sketch:
```python
import numpy as np
from scipy.integrate import quad
from scipy.optimize import brentq
phi=(1+np.sqrt(5))/2
q=phi-1; C=phi**(1-q)
def B(x): return C/phi*(x**phi-max(x-1,0)**phi)
def Bp(x): return C*(x**q-max(x-1,0)**q)
def integral(fun,x):
    return quad(fun,0,min(1,x),epsabs=1e-11)[0]+(quad(fun,1,x,epsabs=1e-11)[0] if x>1 else 0)
h=lambda x:B(x)/x
tp=brentq(lambda x:B(x)-integral(h,x),2,8)
xm=brentq(lambda x:integral(lambda z:z*Bp(z)/B(z),x)-x,2,10)
print(tp,h(tp),B(xm),xm/B(xm))
```
All claims above are analytic and independent of floating-point computation. The actual source Q3 and scope are checked in the indexed v2 text, p.41; direct PDF/screenshot retrieval was unavailable. Search for the Cesàro large-window asymptotics located the original source but no matching theorem; this is preliminary, not exhaustive novelty clearance. This companion does not settle the distinct all-order strict monotonicity question §10 item 1(i), or any other unverified source question, and does not change original counts. Independent review requested.
