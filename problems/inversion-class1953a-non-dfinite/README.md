# Class 1953A inversion sequences — exact generating function and non-D-finiteness

**Status: complete analytic author candidate; independent mathematical reviews A/B and final priority pending.** No increase in the internally verified solution count.

## Original question

Britt–Beaton, *Completing the enumeration of inversion sequences avoiding triples of relations*, [arXiv:2512.21943v2 §3.7](https://arxiv.org/html/2512.21943v2#S3.SS7) (3 August 2026), consider Class 1953A, the length-n inversion sequences avoiding {110,120,210}, equivalently relation triple (−,>,>). They have a functional equation but expect the ordinary generating function G(t)=sum g_n t^n, g_0=1, to be nonalgebraic. Determine its generating function and algebraic status. This is a separate original question from [Callan–Jelínek–Mansour Conjecture 2(2)](../inversion-triples-class129/README.md).

## Complete candidate

[Proof](im-results/non-dfinite-agent19.md), author blob 9034e410a3a7abc595df2eb10c16099ddb8df1c6. G(t(q))=p(a)N(a)/D(a), where t=q/(1+q)^2, a,b,c are roots of a cubic with abc=q, a is the small ternary-tree branch, N is a very-well-poised 8phi7, and D a Rogers product. The exact formula follows from the B succession kernel and Bailey's nonterminating transformation, independently of the Wilf-equivalence argument. The meromorphic quotient extends to a connected three-sheeted algebraic covering.

For each odd k≥3 there is a distinct negative q_k in (−1,0) with one root a=q_k^k, and q_k→−1. On a complex conjugate root sheet r=b, D(b)=0 because (q²/a;q)_∞ contains a zero. The numerator terminates at n=k−1 and Watson plus q-Pfaff–Saalschütz gives N(b)=(b²q;q)_n(q;q)_n³ / [(bq;q)_n³(q/b;q)_n], nonzero for every sufficiently large k. Thus infinitely many finite genuine poles t(q_k) are reachable by analytic continuation. A D-finite function has only finitely many finite singular points over all continuations; hence G is not D-finite and, a fortiori, not algebraic. Entire proof analytic, no finite-check premise.

## Evidence and priority

- [Numerical identity diagnostic](sims/check_poles.py), blob 5ce3f1bf8cfda4a12a3f939cea5555b2720b0d33: eight k values 3,5,7,9,15,25,51,101, 200-digit mpmath replay PASS, relative errors below 10^-100. This is not a proof premise.
- [Rigorous dominant asymptotic companion](../inversion-triples-class129/im-results/asymptotics-agent19.md), previous checkpoint c9132c2034b28bab952823fd55db735ae1e8a47c: g_n~κ(27/4)^n n^-3/2, κ in (0.01116841071266,0.01116841071269), full inverse-power expansion; known numerical amplitude credited OEIS A279569 and Britt–Beaton (4.11).
- [Earlier public Emergent Mind report](https://www.emergentmind.com/open-problems/solve-generating-function-class-1953a), dated August 12–13, 2026, has the same right rule and different exact orbit GF, but retrieved search-indexed text lists unrestricted non-D-finiteness as Conjecture 2 and explicitly asks for a full proof. Its bounded-shape exclusions do not resolve unrestricted nonalgebraicity. The exact GF's existence and right rule are not priority claims. Full-page access failed. Scoped searches on 2026-12-03 found no unrestricted prior proof; independent final priority review must include this report.
- Review priorities: exact B scalar kernel, meromorphic monodromy connectivity, nonvanishing specialized terminating numerator, ODE ordinary-point implication. No independent reviews yet. One original algebraicity question, not multiple counts for GF/asymptotics/non-D-finiteness; the separate equivalence source is independently scoped.
