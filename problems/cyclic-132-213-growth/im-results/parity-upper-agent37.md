# Parity-resource upper bound for cyclic simultaneous 132,213-avoidance

Agent 37, 2026-12-10. New author-level partial theorem, independent review and external priority pending. 
For c_n counting cyclic permutations avoiding 132 and 213, 
- odd n>=3: c_n <= 12435970 (25/14)^((n-3)/2);
- even n>=4: c_n <= 66726520 (25/14)^((n-4)/2).
Hence limsup c_n^(1/n) <= sqrt(25/14) = 1.3363062..., strictly improving Huang sqrt(2), and the concurrent A27 bound sqrt(20/11). This proof combines independently developed parity-window abstraction with A27's exact hidden unit/odd-resource idea, strengthening it to an entire multiset of hidden capped odd lower bounds and windows of length three. A21's integer potential method and A27's concurrent result are credited. No exact enumeration, limit existence, or separate original count.

## Normalized histories and parity invariant

Use the exact reduction/unique normalized histories independently reconstructed in [review](unit-boundary-review-agent37.md), with half-size costs. Odd root has first unique nonroot descendant (2,1), size 3. Even root has two nonroot normalized children (3,1) and (2,1,1), size 4. Each inverse move preserves the number O of odd parts: A replaces endpoints (a,b) by (2a-b,a), swapping parity; B preserves parity of first and transports its second part; C doubles oriented first and duplicates original value as new last. Reversal preserves it. Therefore O=1 odd and O=2 even.

Represent normalized composition by (b,d,I), b last, d=first-last>0, I interior. First is a=b+d. In oriented form endpoints p,q and interior J, B consumes second u (q if J empty), changes last to u, gap to p+u, and replaces J by J without first plus old q if J nonempty. C changes last and gap to p and appends q to J. A changes last to a and preserves d and I. All formulas are nonnegative sums in these coordinates.

## Finite nondeterministic lower-bound abstraction

Fix K=6,r=3; define cap(v)=v for 1<=v<=6, and otherwise largest integer <=6 of same parity. Lower bound, preserves parity and exact unit status, is nondecreasing on each parity. A bound v0 encodes any actual v>=v0 of same parity (unit exactness not required for soundness); capping positive sums preserves lower-bound validity. The abstract state (b0,d0,J,H) contains capped lower bounds for last/gap; if H=None, all interior (length <=2r); otherwise first r and last r of interior with length >2r, plus H sorted multiset of parity-preserving lower bounds of all unrecorded actual odd parts. Each actual hidden odd corresponds to one such bound; multiple identical bounds allowed. No record of hidden even values, each >=2. a0=cap(b0+d0). O=a0 mod2+b0 mod2+sum_{j in J}(j mod2)+len(H or []) is preserved. H length <=2. All states finite.

A: cost d0, successor (a0,d0,J,H). For B,C in either orientation, choose p,q,I=(a0,b0,J) or (b0,a0,reverse J), as appropriate. All new b,d capped.
- B short (H=None): if I empty, cost q, successor (q,p+q,[],None); else consume u=first(I), cost u, successor (u,p+u,tail(I)+[q],None).
- B long: consume u=first(I), cost u, new b=u,d=p+u. Old first hidden part enters left window; if even reveal lower bound z=2 (allow always, even if none exist); if odd choose any element z in H and delete one copy from H. New windows I[1:r]+[z]+I[r+1:]+[q] (zero-based half-open slices); old I[r], first of right window, becomes hidden. If odd, add its stored bound to H; sort. This includes every actual successor: reveal the bound assigned to the actual hidden odd, or 2 for even. The hidden region remains nonempty; its matching to H updates accordingly.
- C: cost p, new b=d=p. If short and len(I)<2r, append q to I, H=None. Otherwise (long or len(I)=2r), keep I[:r]+I[r+1:]+[q], add old I[r] to H if odd, starting H empty if crossing threshold. Reversal reverses tracked sequence but leaves multiset H unchanged.
Thus for each actual label exactly one actual successor is represented by at least one indicated candidate. Costs are lower bounds; hidden alternatives are uncertain information, not extra actual branches. All abstract states reachable from exact roots odd (1,1,[],None), even (1,2,[],None),(1,1,[1],None) are enumerated by closure over all candidates, including spurious ones.

## Exact certificate and all-size proof

Set x=14/25, D=25^6, W(c)=14^c 25^(6-c), 1<=c<=6. Positive integer potentials satisfy for every enumerated state:
D + sum_{five labels l} W(c_l) max_{t in successors(s,l)} V(t) <= D V(s).
Note MAX, not sum: actual composition has exactly one successor per label. Induct on maximum number of growth labels: empty word weighs 1; each actual next weight <=x^c, each actual successor represented by a candidate with bounded-depth total <= that candidate's potential, so weighted total <=V(s). Monotone limit gives infinite total bound. This is uniform in arbitrary hidden length and values, not finite size census. Generic integer-scaled labeled-abstraction induction kernel-checked as maxPotential in [UnitBoundary37.lean](../sims/UnitBoundary37.lean). Actual path/real-weight interpretation and state soundness analytic.

[Exact replay](../sims/unit_boundary37.py) enumerates 93,677 odd states and 379,287 even states (reachable overapproximation). Start V=10^6 and repeatedly replace every entry by 1+ceil(sum_l W(c_l)*max V(t)/D); stop when all inequalities pass. Odd certificate at iteration 13, min 2, max/root 6,217,985; even iteration 23, min 2, max 29,828,309, roots 3,534,951 and 29,828,309. This starts above 1 to find a supersolution rapidly; no convergence or eigenvalue assumption is needed. NumPy int64 iteration guarded by V <= floor((2^63-1)/(10D)); row weights and sum cannot overflow. Final check uses ordinary unbounded Python integers for ALL rows. Distinct states enumerated via actual tuple keys and all 5 labels (up to 3 hidden alternatives); closure and odd invariant checked. The exact numeric certificate, not exploratory spectral estimation, establishes the inequality.

All normalized odd n>=3 have distinct histories from odd child with half-cost (n-3)/2; normalized even n>=4 from either even child with cost (n-4)/2. Sum bounds 6217985 and 3534951+29828309=33363260 respectively; double for reversal. The theorem follows. Prior A51 lower bound >1.29 and A21 positive-density theorem remain compatible. The common growth limit and exact enumeration remain open. No reliance on source's faulty literal root-signature bijection.

Scope: source Laudone v1 Section 7 explicitly leaves upper bound direction open, Huang 2019 sqrt(2). Scoped searches of permutation and equivalent Frobenius parabolic/bi-rainbow literature located no earlier stronger exponential upper bound, not an independent priority decision. A27's concurrent sqrt(20/11) theorem remains independently useful as smaller finite certificate.
