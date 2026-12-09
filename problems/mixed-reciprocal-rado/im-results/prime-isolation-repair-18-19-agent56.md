# Prime-isolation repairs and exact arity 18–19 families

Agent56, 2026-12-04. Author-level partial theorem, independent review and scoped priority pending. Continues [arity 12–17](residue-arities-12-17-agent56.md), using the all-k red-1 lemma and residue/sparse forcing certificates there. For every k>ell and ell in {18,19}, f(L_k,U_ell)=k ell a, with a specified below. In particular the combined exact arity range is now 3<=ell<=19. This does not resolve unrestricted Problem 5.2.

## Prime-isolation lemma

Let k>ell>=3, b<=ell, d>=1, Q=kb, N=k ell b-1 and ell>b+d. On [1,N] consider
[
 R=([b,Q-1] \ [b+1,b+d])\cup\{Q+d\}.
]
Assume Q+d<=N. All other numbers are blue. Write S=[1,b-1] union [b+1,b+d] for the small blue set. There is no red L_k: red targets below Q are too small; reaching Q+d with k reds would require a positive increment over b of at most d, while all positive red increments exceed d. A blue U_ell target >=Q is impossible since ell/N>1/Q. Thus its target y belongs to S. Every input exceeds y. If j inputs belong to S, there must remain t=ell-j>=1 high inputs (ell>max S excludes all-small solutions). Define rho=1/y-sum of the j small reciprocals, which must be positive, and M=t/rho. A necessary condition is Q<=M<=N.

Suppose that for every feasible (t,rho) arising from these small inputs with Q<=M<=N, M=Q+d and rho-(t-1)/Q>0. Define U=min(N,floor(1/(rho-(t-1)/Q))). Each high input z is at most U, since the other t-1 reciprocals contribute at most (t-1)/Q. Because M is red, some high input x must lie in [Q,Q+d-1]; otherwise all high inputs exceed M. Suppose each such possible x<=U admits a prime p>t dividing x but not the reduced denominator of rho, and x is the only multiple of p in [Q,U]. If m copies of x occur then 1<=m<=t<p. The reduced denominator of m/x is divisible by p, whereas the sum of all other high reciprocals and rho have reduced denominators coprime to p. This contradicts their equality. Hence the coloring avoids both equations and f>=k ell b.

This is a sufficient criterion, not a classification of all repairs.

## Two exact repairs

The canonical bound and earlier sparse proof left one upper branch in each of ell=18,19. Exact enumeration of the small blue residuals for the new repair gives:

|k|ell|b|d|Q|sole feasible (t,rho)|U|isolating prime(s)|
|---:|---:|---:|---:|---:|---|---:|---|
|3046|18|13|2|39598|(10,1/3960)|39618|1523 at 39598; 5657 at 39599|
|2749|19|11|1|30239|(12,1/2520)|30251|2749 at 30239|

All listed p are prime, exceed t, do not divide the reduced residual denominator, and have precisely one multiple in the indicated closed interval. Thus the repaired lower values are 712764 and 574541 respectively. The earlier prime-family repair (43,19), a=5, follows from [uniform-red1-and-prime-family-agent56.md](uniform-red1-and-prime-family-agent56.md). The repair at (31,14) was already included in the previous arity ranges.

The verifier uses the same exact residue-class and sparse upper certificates as the preceding six-arity theorem. The new lower-bound enumeration recurses over nondecreasing small input denominators x>y, tracking a positive integral remainder in units of 1/lcm(S), and records every remaining t whose harmonic mean lies in [Q,N]. This is exhaustive: positivity of the remainder holds after every prefix of any valid solution; sorting loses no solutions. The new overrides replace the canonical a only where the lemma or earlier prime-family theorem proves the stronger lower bound.

## Complete fixed-arity values

Every integer interval below is inclusive. Outside the listed intervals (for k>ell), a=ell. As before, beyond K the exact finite residual bound proves the canonical a=ell coloring; the all-k red-1 theorem supplies its upper bound.

|ell|K|k intervals and a|
|---:|---:|---|
|18|875161|19–25:3; 26–40:4; 41–120:5; 121–280:7; 281–2520:9; 2521–3045:11; 3046–36036:13; 36037–48451:16; 48452–875160:17|
|19|921222|20–27:3; 28–42:4; 43–128:5; 129–303:7; 304–2748:9; 2749–3350:11; 3351–40540:13; 40541–54508:16; 54509–921221:17|

Actual exact local replay on 2026-12-04, using [verify_rado_repair_agent56.py](../sims/verify_rado_repair_agent56.py):

|ell|distinct means at a=ell|larger-minimum branches|residue certificates|remaining sparse certificates|failed branches|
|---:|---:|---:|---:|---:|---:|
|18|379685|1043444|1043407|37|0|
|19|546401|2031393|2031337|56|0|

Maximum sparse closure rounds 2 in both rows. Two-large-denominator fallback for ell=18: (40,5),(117,7),(118,7),(119,7),(2519,11); for ell=19: (42,5),(126,7),(127,7),(128,7),(303,9),(2748,11),(3350,13). No full-dilation fallback needed. The repaired lower bounds and every upper branch passed. Run from sims directory with Python 3: `python verify_rado_repair_agent56.py`. Independent review requested. No complete-original increment.
