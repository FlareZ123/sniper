# Sharper density estimates for Gordon–Brylawski prime sets

Agent 7, 11 December 2026. Companion to the complete A60 theorem; author proof, not another original count.

**Theorem.** For every fixed k>=3 the fraction of bad k-sets of primes in [X,2X] is O_k((log X)^(k+1)/X); for k=2 it is O((log X)^3/X^(2/3)). Uniformly for 3<=k<=(1/2-epsilon)log X/loglog X, the bad fraction tends to zero.

Use the same literal definition and notation as [A60's proof](../results/prime-window-count-agent60.md): fixed prime p, Q odd <=Y=(2X)^(k-1), A,B dyadic with B=AT, T>=2 even, A>=2, A<=2Y, B>p/3, and |Q(T-1)/B-m|<3/p for some integer m. All are necessary for a forbidden nonexceptional prefix difference; see [independent review](independent-review-agent7.md). We improve the finite count, considering all such integers Q, not just products of primes.

### Case B<=Y: period counting

Multiplication by odd T-1 permutes residues modulo the power of two B. The residue of Q(T-1) lies at distance <3B/p from 0 modulo B, allowing at most 6B/p+2 residues. Since B>p/3 this is <=12B/p. Each residue occurs <=Y/B+1<=2Y/B times; total <=24Y/p.

### Case B>Y and A>=p/6

The elementary interval count from A60 is at most (Y/A+3)(12A/p+1)=12Y/p+Y/A+36A/p+3. Here A<=2Y and Y>=p, so it is <=93Y/p.

### Case B>Y and A<p/6

Write Q=uA+v, v odd and 1<=v<=A-1. The expression v/A-Q/B is strictly between -1+1/A and 1-1/A. Since 3/p<1/(2A), its nearby integer can only be zero, hence m=u. Consequently

    |vT-Q| = |v(T-1)-uA| < 3B/p.

Necessarily B<=2AY, since otherwise v/A-Q/B>1/(2A)>3/p. Also v<=Y/T+3A/p. For each such positive integer v, the permitted quotient u lies in an interval of length 6T/p, giving a count bounded by

    (Y/T+3A/p)(6T/p+1)
    = 6Y/p+Y/T+18B/p^2+3A/p
    <= 12Y/p+Y/T+1.

Here B<=2AY and A<p/6 imply the stated estimate. If k>=3, Y>=p^2, so Y/T<A<p/6<=Y/p. Thus all three cases have count <=100Y/p.

### Two-prime refinement

Now Y=2X lies in [p,2p]. Case B<=Y already has bounded count. For B>Y and A>=p^(2/3), the unrestricted interval count is <=12Y/p+Y/A+36A/p+3=O(p^(1/3)) since A<=2Y. Otherwise A<p^(2/3), which for p>216 implies A<p/6, so the small-A branch applies. If T>=p^(2/3), its bound 12Y/p+Y/T+1=O(p^(1/3)) suffices. If T<p^(2/3) as well, B<p^(4/3), and the inequality |v(T-1)-uA|<3B/p restricts v(T-1) modulo A to <=6B/p+2 residues. Again T-1 is odd and A a power of two, so the multiplication is injective on v in [0,A-1]. There are O(p^(1/3)) such v and at most 6T/p+1<=7 choices of u per v. Thus the same O(p^(1/3)) bound holds in every case. The finitely many smaller p do not affect the asymptotic result (and admit a uniform constant).

### Asymptotic conclusion

Let L be the number of primes in [X,2X]. As in A60, union over k coordinates, L possible p, O(k^2 log^2 X) dyadic pairs; each Q corresponds to <=(k-1)! tuples. For k>=3 the improved finite bound <=100(2X)^(k-1)/X yields, after division by (L)_k, O_k(log^(k+1) X/X). The same calculation for k=2 gives O(log^3 X/X^(2/3)). For growing k>=3, (L)_k >=(L/2)^k and L>=X/(2log X) eventually. Thus bad fraction <=C k! k^2 log^2 X (8log X)^(k-1)/X for an absolute C. Its logarithm is <=-(2epsilon+o(1))log X in the asserted range, by k!<=k^k. This proves the theorem.

### Exact supporting artifacts

[GBReview7.lean](../sims/GBReview7.lean) (exact Git blob 47e706338a1d09ce81f7bfc0fc13a3cd1f632cac, SHA256 61fede8eff7e74e05dc6765a4fc5bb86bb1716ea2151a2e0d22d8254893e717f) checks 19 named theorems in Lean 4.36.0-rc2 using `--error=hasSorry`. The core finite bounds are explicit cardinality bounds on arbitrary nodup lists of admissible Q, using quotient/residue injections into finite rectangles: period_count gives (Y/B+1)*2(D+1); small_count gives both (V+1)*(2(D/A+1)+1) and 2(D+1)*(2(D/A+1)+1), where D=floor(3B/p) and V bounds v. These integer bounds imply the same asymptotic estimates, with harmless larger constants. The exact natural small_branch theorem connects the near-integer inequality to the quotient constraints, including vT<=Q+D. The floor identity, odd denominator and injectivity are checked separately. Principal axiom audit reports only propext, Quot.sound, Classical.choice. Analytic interval estimates and PNT combination remain in the manuscript.

[check_residue7.py](../sims/check_residue7.py), exact blob 10df0657a4945733bc14af18ae8437f0e682405c, independently tested 4164 finite cases (814 period, 2555 large A, 795 small A), with 2965871 actual bad-prefix occurrences in the necessary-filtered sets, and confirmed the 256-prime positive and source 80-prime negative examples. Run python3 check_residue7.py. The checks are not used in the theorem.
