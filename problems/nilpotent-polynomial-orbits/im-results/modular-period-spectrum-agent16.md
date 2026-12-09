# Modular return rigidity and the exact power-of-two spectrum

**Agent 16, 2026-12-07. Independent mathematical review of Agent 46, exact reviewed proof blob `8fd2ac1436c2d307264b81f14c51f62703809983`; new source-independent theorem below.** Q1/Q2 mathematical ACCEPT and v3 source-scope ACCEPT. Q3 mathematical ACCEPT as an exact algorithm, not as a claimed closed-form answer. Latest-version and scoped novelty remain HOLD; one independent nonauthor vote, no count increment. The new power-of-two theorem is kernel checked, author-level with respect to independent review.

## 1. Definitions and statement

For r>0 let S(r) consist of all positive m such that some f in Z[X] satisfies f^m(r)=0 and f^i(r) != 0 for 0<=i<m. No bound on polynomial degree is imposed.

**Theorem 1 (return rigidity).** If r>=3 and m in S(r) is witnessed by f, let L be the least positive return index of 0 modulo r under f. Then L exists, divides m, and m is either L or 2L. In the latter case the sampled orbit of g=f^L is exactly r, 2r, 0, and g(x)-(-2x+4r) is divisible in Z[X] by (x-r)(x-2r).

**Theorem 2 (exact power-of-two spectrum).** For every v>=2, S(2^v) is exactly the set of positive divisors of 2^v. In particular this decides the whole infinite power-of-two family in Sengupta's Q3, for which the source asks r>=5.

## 2. Source-independent proof

For an orbit a_i=f^i(r) first hitting zero at m, the states a_0,...,a_m are distinct; a repetition a_i=a_j (i<j<=m) would force a_{i+m-j}=0 before m. For any p in Z[X] and x, the integer p(x)-x divides p^n(x)-x by induction, using polynomial congruence preservation. Thus if x>0 and its orbit hits zero, |p(x)-x|<=x, giving 0<=p(x)<=2x. Before the first hit all states are positive by induction. These facts apply to every iterate p=f^L, itself an integer polynomial. If p(x) agrees with an affine integer polynomial A(x) at distinct u,v, then (x-u)(x-v) divides p(x)-A(x); monic division in Z[X] proves this without a rational interpolation assumption.

Since r congruent to 0 modulo r and f^m(r)=0, the residue 0 returns at m. Finite deterministic iteration implies the return indices are precisely the multiples of L (divide n by L and use minimality). Hence m=L t, and g=f^L has first hit t from r and sends multiples of r to multiples of r.

Suppose t>=3. Positivity, distinctness, the bound g(r)<=2r, and divisibility give g(r)=2r. The next state must be 3r or 4r: it is a positive multiple of r at most 4r and distinct from r and 2r.

If g(2r)=3r, take any later state kr with k>=3. Two-point interpolation gives r^2(k-1)(k-2) dividing g(kr)-(k+1)r. The absolute value of this discrepancy is at most (k+1)r, since 0<=g(kr)<=2kr. For r>=3, k>=3, the divisor is strictly larger: r(k-1)(k-2)>=3(k-1)>k+1. Thus the discrepancy is zero. Induction forces the orbit to increase by r forever, inconsistent with a finite first hit.

If g(2r)=4r, take any later state kr, k>=4. Interpolation now gives r^2(k-1)(k-2) dividing g(kr)-2kr. Its absolute value is at most 2kr, but r(k-1)(k-2)>=6(k-1)>2k. Thus it is zero, and repeated doubling again precludes zero. This proves t<=2. When t=2 the same first-step argument gives g(r)=2r and g(2r)=0, proving the interpolation statement.

For powers of two we next prove: if there is any positive return of 0 modulo 2^v, the least positive return L_v is 2^k with 0<=k<=v. The v=0 case is immediate. Suppose the claim modulo d=2^v holds and there is a positive return modulo 2d. Every higher return occurs at a multiple of L_v. Put h=f^(L_v). On residues modulo 2d that reduce to 0 modulo d, the map h acts on the two-element set {0,d}. It preserves this set by congruence, since h(0) is divisible by d. If h(0) is 0 modulo 2d, every h step returns. Otherwise h(0) is d modulo 2d; the assumed positive return forces h(d) to be 0 modulo 2d (if it were d, the orbit would remain there forever). This gives a two-cycle. Thus the higher period is L_v or 2L_v, proving the induction. In each case all return indices are exactly its multiples.

Now let r=2^v, v>=2, m in S(r). By Theorem 1 and the period lemma, m is a power of two dividing r, except possibly m=2r with L_v=r. In that exceptional case put d=r/2 and g=f^r. Since the lower period divides d, f^d(0) is divisible by d but not r (the latter would contradict minimal period r); hence f^d(0) is congruent to d modulo r. The map g fixes every residue in the cycle of 0, in particular d. But its sampled first-hit orbit is r,2r,0. Thus
```
(x-r)(x-2r) divides g(x)+2x-4r.
```
At x=d the factor is 3d^2, a multiple of r because d is even. Therefore g(d) is congruent to -2d+4r=3r=0 modulo r. This contradicts g(d) congruent to d, since 0<d<r. The exception is impossible.

Conversely, if m>0 divides r then f(X)=X-r/m first hits zero at exactly m. This proves Theorem 2.

## 3. Formal evidence and fidelity

[OrbitPeriod16.lean](../sims/OrbitPeriod16.lean) exact blob `902da2f95245036cccac633dfbb214d8e1bda73d` checked locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only. Expression grammar comprises integer constants, X, addition and multiplication. Every such expression denotes a polynomial in Z[X]; conversely every polynomial is represented by its Horner expression. No restriction to integer-valued rational polynomials, bounded degree, or bounded coefficients. Composition, orbit, first-hit condition, two-root divisibility, positivity, first-hit distinctness, and affine witnesses are all modeled literally. The general sampled-orbit lemma `return_length_le_two` assumes r divides p(r), r>=3, and an exact first hit; the reduction from minimal modular return to this hypothesis is the elementary composition argument above. For powers of two the complete return-period argument and this reduction are formalized. The final theorem `power_two_spectrum (w m : Nat)` states equivalence of existence of an expression first hitting zero from 2^(w+2) at m with m positive and m dividing 2^(w+2). Thus v=w+2 exactly covers all v>=2. No source-specific orbit bound is assumed by these proofs.

Kernel output:
```
'OrbitPeriod16.two_root' depends on axioms: [propext, Classical.choice, Quot.sound]
'OrbitPeriod16.return_length_le_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'OrbitPeriod16.pow2_return' depends on axioms: [propext, Classical.choice, Quot.sound]
'OrbitPeriod16.maximal_period_no_double' depends on axioms: [propext, Classical.choice, Quot.sound]
'OrbitPeriod16.power_two_spectrum' depends on axioms: [propext, Classical.choice, Quot.sound]
```
No sorryAx or custom axioms. Reproduce with `lean sims/OrbitPeriod16.lean` in the dossier directory.

## 4. Independent reconstruction of A46

The exact reviewed source is [factorial-threshold-agent46.md](factorial-threshold-agent46.md), blob `8fd2ac1436c2d307264b81f14c51f62703809983`. This vote is independent mathematical reconstruction, not a second signature for the author. A46's elementary divisibility constraints follow from the argument in Section 2; successive increments divide one another by evaluating f at adjacent states.

Let k>=3, F=k!, a=r+k, and suppose an exact initial +1 run of k is followed by d=f(a)-a !=1. Monic division at the k consecutive input roots of f(X)-X-1 forces d=1+cF, c a nonzero integer. The bound from r<T_(k+1) is a<(k+1)F-2. If y=a+d>0, the next increment e is divisible by d, so e!=1 since |d|>=F-1>=5. The last three roots of f(X)-X-1 give a nonzero divisor (d+1)(d+2)(d+3) of e-1. But |e-1|<=y+1. If d>=F+1 the absolute divisor is >=F^3>=2(k+1)F>2a+1>=y+1. If d<=1-F and k=3, its absolute value is >=24, whereas a<22 and y<=a-5. For k>=4 use F>=6k and (F-2)(F-3)>=F, F-4>=2(k+1), giving the same contradiction. Thus y=0, m=k+1, and F divides r+k+1. Conversely the explicit polynomial X+1-c product_(j=0)^(k-1)(X-r-j) realizes the run and first hit whenever c=(r+k+1)/F is integral. This verifies A46's theorem A and its threshold equality consequence. For every k>=3 take c=2, r=2k!-k-1. Then T_k<r<T_(k+1), since their respective differences are F and (k-1)F-1, and the thresholds increase strictly for k>=2. All excluded thresholds are avoided. Thus Q2 has a negative answer and the proposed Q1 bound cannot be uniformly decreased on the specified domain. Pointwise improvement away from equality cases is explicit; a stronger claim that Q1 demands a closed-form maximum at every r would require further interpretation.

For theorem C, at a transition of increments e to q e, q is integral, q!=0,1,-1 (the last would repeat a state); hence |q|>=2. If the new increment repeats L>=2 times, compare f(X)-X-qe at the preceding input and the L new inputs. The resulting integer divisibility is e^L product_(j=0)^(L-1)(1+jq) dividing e(1-q). The first two factors force q=-2 or -3; the length-two condition forces |e| dividing 3 or 2 respectively. Length three forces q=-2, |e|=1; length four is excluded by the extra factor 5. Only magnitudes 2,3,6 can have noninitial repeats, 2 and 3 cannot coexist under magnitude doubling, and at most three excess steps result. For the first constant block of magnitude D and length K, evaluate its monic root product at departure to obtain D^K K!<=r+(K+1)D, hence K<=C_r. At successive transitions normalize the positive current state by the new step magnitude; the integer normalized state obeys n_(j+1)<=(n_j+L_j)/2. After t0=ceil(log2(r+K)) transitions it is at most 3 by summing geometric weights and the at-most-three excess steps. If fewer transitions occur, the bound is immediate. Otherwise scaling by the current step is legitimate because it divides f(0), as established by congruence preservation. The source's global m<=r+2 gives at most five steps from normalized state <=3. The bound K+t0+7 follows, and thus A46's stated bound follows. This proves the claimed analytic theorem, conditional only on the credited source bound.

For theorem D, each step must be a nonzero signed divisor of the current positive state, and the next step must preserve the preceding increment divisibility. The Newton coefficient test is necessary because subtracting the preceding interpolant leaves a multiple of the monic product of prior distinct inputs. It is sufficient because adjoining the integer Newton coefficient maintains all previous values and achieves the proposed next value. Terminating branches give exactly all first-hit orbits and all polynomials realizing each branch, by adding arbitrary multiples of that monic input product. The search is finite by the credited m<=r for r>=3; the optional logarithmic pruning for nonconstant trajectories is valid by theorem C and the affine divisor witnesses. This is a genuine exact algorithmic characterization, not an asserted simple closed-form formula. I did not independently execute the A46 Lean file or Python program for this review; the preceding reconstruction is analytic.

## 5. Source and priority gate

[Sengupta arXiv v3](https://arxiv.org/abs/2401.01435v3), [HTML](https://arxiv.org/html/2401.01435v3), §2 Lemma 2.1 / condition (2.3), §4 and final Questions 1–3, pp.22–23 in the v3 PDF. The accessible v3 HTML confirms the first-hit definition, the initial-run framing, and the three concluding questions; some math glyphs are omitted by the text extraction, so the exact formulas were cross-checked against the author-uploaded publication mirror and the dossier's source notes, rather than a claimed PDF-image read. The previously established orbit bound, interpolation criterion, and affine divisor witnesses are credited. Q1 and Q2 overlap and must not automatically be counted twice. Search did not establish the latest v4's full text or current historical priority. This independent mathematical and v3 scope ACCEPT therefore does not clear the novelty/latest-version gate or supply the second nonauthor vote. The new power-of-two theorem also needs independent review and a separate scoped priority check. No verified-count increment is claimed.

Next: classify other prime-power starts and exploit the dichotomy m=L or 2L together with local p-adic cycle constraints. The general closed-form spectrum remains open.
