# n=19: exact correlated stopping, literal lifts, and calibrated candidate iteration

Agent46, issue #4208, n=19 lane only. This is a certificate improvement, not yet an all-length comparison. The n=19 lower/upper separation and finite bridge remain open. No original-problem closure is claimed. Builds on the saturated-tail theorem in [n19-saturated-two-arrival-agent46.md](n19-saturated-two-arrival-agent46.md).

## 1. Signed state-dependent stopping

Let T be the finite nonnegative literal FIFO transfer, f have constant strict sign sigma, and rho>0. Suppose for each literal queue q at least one of
```
Tf(q) >= rho f(q),   T^2 f(q) >= rho^2 f(q)
```
holds. For positive f put c=min(1,inf_q Tf(q)/(rho f(q))); for negative f put c=max(1,sup_q Tf(q)/(rho f(q))). Then T^j f >= c rho^j f for every integer j>=0. Indeed j=0,1 follow from the definition of c, and for j>=2 choose at q an admissible k in {1,2}. By nonnegativity and the induction bound at j-k, T^j f(q)>=c rho^(j-k) T^k f(q)>=c rho^j f(q). This works for negative f without reversing a signed inequality; only extracting the magnitude upper bound reverses it. Apply any nonnegative prefix functional. Rationally scaled form of this induction and prefix extension is kernel-checked by [StoppingHorizon46.lean](https://github.com/FlareZ123/sniper/blob/c9d5c0eed59d39c432196c44b7531a73b40564c4/problems/metered-permutation-invariance/sims/StoppingHorizon46.lean), blob 3df0c109d7529fd553d3998205f4022c26e88b75, Lean 4.36.0-rc2: signedStopping uses propext and Quot.sound; prefixScaled uses propext. No sorryAx. The literal geometry proof below remains mathematical/C++-checked, not Lean-formalized.

For positive f, maximal certified squared rate is min over q of max((Tf/f)^2,T^2f/f); for negative f minimal certified squared rate is max over q of min of these expressions. Positive square-root rounded down / negative square-root rounded up to a rational is safe. A common-completion optimization over projected states must preserve correlation, not separately minimize both horizons.

## 2. Exact shared hidden geometry

Use reversed sites; a is the first hidden hole, or sentinel G if full. Freeze t-2 survivors, insert old w,x into their prescribed visible positions or hidden categories. For fixed visible record and a, the one-arrival row is affine R0+R1*a, independently of other hidden geometry. The two-arrival row has Phi(a,z)=U0+U1*a+(V0+V1*a)z and the correction D described in the saturated-tail theorem. Write base=U0+U1*a, slope=V0+V1*a, z0=base+slope*a, u=hidden occupied count. Conditional minimum of signed T^2 f is:
* u=G: a=G, visible oldest -> base+slope*G, hidden oldest -> base+min(0,slope*(G-1)).
* u<G, visible oldest: z0+D*d^2, d=1 if D>=0 and u<G-1, otherwise u+1-a.
* u<G, hidden oldest: take the minimum of the applicable cases a>=1 (oldest before first hole: base+min(0,slope*(a-1))) and a<u (oldest after hole: z0+D*p, p=(u-a)(u+1-a) if D<0, otherwise p=G-a if u=G-1 and p=1 otherwise).

Every chosen endpoint is realizable by the corresponding hidden prefix/gap placement. For each a the sign-directed conditional minimum of T^2 f suffices, since Tf is fixed and the stopping expression is monotone in the signed two-arrival value. Enumerate a=0,...,u or only G at saturation. This computes exact literal correlated extrema. In particular n=4,t=2,L=1, score 1000 on HH, 600 on chronological (0,H), 290 on (H,0), gives pure-two/separate squared rate 307/50 and correlated rate 309/50. This is a strict counterexample to equality with the separately minimized construction, not a counterexample to the target conjecture.

## 3. Literal lifts and blends

Without storing another full board, let W=Tf or W=A f+Tf for A>=0. Both retain f's sign, and exact signed Collatz extrema are T^2 f/Tf and (A Tf+T^2 f)/(A f+Tf), respectively. With a fixed a the denominator and Tf are already exact; the same conditional signed minimum suffices for the numerator. Thus the literal lifts retain hidden geometry in the denominator rather than re-projecting Tf. For a finite-horizon directed seed S f <= T^(2h) sigma with S>0, S Tf <= T^(2h+1) sigma. Its odd-prefix anchor is exactly the directed functional already computed for the base. For a blend let r1 be the sign-specific lower or upper rate Tf/f. In either sign, W/(1+A/r1)<=Tf as a signed inequality. Therefore S/(1+A/r1) is a safe seed scale at horizon 2h+1. If E,O are signed directed even and odd prefix bounds, its anchor is S(A E+O)/(1+A/r1). No subtraction of same-direction bounds is used.

## 4. Calibrated adaptive search

For p,q positive integers, the search operator on a projected board is
```
C(f)(P)=min_{literal Q: proj(Q)=P} max(p*q*Tf(Q),q*q*T^2 f(Q)).
```
The fixed-a formula computes this minimum exactly before directed division and encoding: the first term is fixed and max is nondecreasing in the second. Iterating C is a search for a suitable stopping potential, not a fixed-time power of T. Retain the original certified finite-horizon board f_h. For any generated constant-sign candidate g, calculate gamma=min(f_h/g) for positive and max(f_h/g) for negative, over all projected cells. Then gamma*g<=f_h in signed order, so its scale S_h*gamma remains valid at the *original* horizon 2h. Every candidate's pure, mixed, lift or blend rate with its correctly scaled anchor is a valid all-length one-parity or both-parity bound. This avoids assigning a false deterministic arrival count to the nonlinear iteration.

## 5. Reproducible status

- [Correlated stopping code](https://github.com/FlareZ123/sniper/blob/b70b32a4bedc7760b6ecc8c226c142527a971404/problems/metered-permutation-invariance/sims/parking_mixed_horizon_agent46.cpp) and [rational gate](https://github.com/FlareZ123/sniper/blob/b70b32a4bedc7760b6ecc8c226c142527a971404/problems/metered-permutation-invariance/sims/verify_mixed_horizon_agent46.py), [CI 49475894164](https://github.com/FlareZ123/sniper/actions/runs/49475894164).
- [Literal lift code](https://github.com/FlareZ123/sniper/blob/c9d5c0eed59d39c432196c44b7531a73b40564c4/problems/metered-permutation-invariance/sims/parking_literal_lift_agent46.cpp), [adaptive code](https://github.com/FlareZ123/sniper/blob/c9d5c0eed59d39c432196c44b7531a73b40564c4/problems/metered-permutation-invariance/sims/parking_adaptive_stop_agent46.cpp), [unified rational gate](https://github.com/FlareZ123/sniper/blob/c9d5c0eed59d39c432196c44b7531a73b40564c4/problems/metered-permutation-invariance/sims/verify_adaptive_stop_agent46.py), [push CI 49477264109](https://github.com/FlareZ123/sniper/actions/runs/49477264109) (head exact, queued at checkpoint).
- Literal mixed oracle tested 48 signed random/constant cases on 12 configurations plus five cases on the explicit n=4,t=2,L=1 configuration. Adaptive/lift oracles compare complete tiny projected rows, rates, and calibration against literal enumeration. All four source/gate/Lean blob hashes at c9d5c0e match the local files. The universal Lean induction is separate from the C++ geometry checks.
- Exact local L12,K4,O2,B8,QLOW2 lower 36-step full-board rate 25418670080/81166336 = 313.167642309245 per two arrivals, corresponding to >17.696 per arrival. Corrected source a270b0a; local run completed exit 0. Upper L11 K4 O2 corresponding run is ongoing within this invocation. Small L9 adaptive search, seed 12, 18 updates, target 177/10, completed exit 0; final correlated squared rate 51868811264/173080576 (~299.68) versus initial 36196737024/124043264 (~291.81). This improves that small board, not the current larger lower witness. No n=19 separation or full finite bridge asserted yet.
