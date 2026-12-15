# W7, q=8: unrestricted CNF and Lean-witness bridge audit

**Status:** The exact finite encoding correspondence has passed a local independent reconstruction. The reusable-branch Actions audit is pending, and the full SAT/UNSAT solver run is queued. The original unrestricted W7 decision remains open.

## Mathematical encoding

Let the rim have seven sites, with eight colours. A rim rule is indexed by a site \(i\), absent hub colour \(h\), observed left/right colours \(a,b\), and guessed colour \(x\). The generator uses the 1-based DIMACS identifier

\[
\operatorname{id}(i,h,a,b,x)
= ((((8i+h)8+a)8+b)8+x)+1.
\]

There are \(7\cdot 8^4=28{,}672\) variables. For each local view with \(a,b\ne h\), the domain clause requires at least one legal guess \(x\notin\{h,a,b\}\), and pairwise negative mutex clauses permit at most one. These constraints encode exactly one legal guess for every view.

For distinct absent hub colours \(h,k\), a proper cyclic rim word \(w\) avoiding both yields the pair clause

\[
\bigvee_{i=0}^{6}
\left(
  \operatorname{id}(i,h,w_{i-1},w_{i+1},w_i)
  \lor
  \operatorname{id}(i,k,w_{i-1},w_{i+1},w_i)
\right).
\]

This is the exact hub-pair characterization: if both hub worlds miss every rim site on the same rim word, the hub has the same observation in both worlds and cannot guess both distinct hub colours. Conversely, pairwise separation means at most one absent hub colour is missed, so the hub can guess that unique missed colour when it exists.

There are \(5^7-5=78{,}120\) proper cyclic words on the six colours other than a fixed pair, hence \(28(5^7-5)=2{,}187{,}360\) pair-word obligations. The local clauses contribute

- \(7\cdot8\cdot7\cdot7=2{,}744\) domain clauses;
- \(7\cdot8\cdot(7\binom{6}{2}+42\binom{5}{2})=29{,}400\) mutex clauses.

Thus the exact unrestricted formula has **2,219,504 distinct clauses**. With generator parameters H=1, maxk=7, target=127, the fixed seed rows do not prune any word: the hit mask has only seven bits, so popcount(hit)>7 is impossible; target=127 includes all seven rim sites and H=1 applies no colour-translation quotient.

## Lean witness correspondence

The .wit records have three forms:

- w h k n: a pair-word clause, with \(n=\sum_{i=0}^{6}w_i8^i\);
- d i h a b: the positive legal-domain clause;
- m i h a b x y: the negative pairwise mutex clause.

The independent audit decodes every witness record and reconstructs its corresponding DIMACS clause. It separately enumerates all proper words for all 28 hub pairs and independently constructs every domain and mutex clause. It then compares exact clause sets for the independent reference, generated DIMACS file, and witness-derived clauses; it does not rely on clause counts alone.

The Lean source uses zero-based atom indices, while the C++ generator emits DIMACS identifiers atom+1. The installed Lean 4.36.0-rc2 source confirms that Std.Tactic.BVDecide.LRAT.Internal.Checker.convertClause maps each signed DIMACS literal to (int.natAbs - 1, polarity). Thus the apparent one-based/zero-based difference is the intended parser conversion, not an off-by-one error. In mode 1, num false is exactly atom.

## Reproduction and evidence

The committed audit is sims/w7_unrestricted_generator_audit_agent61.py; it compiles sims/w7_repair_witness_agent110.cpp, generates cert-1-127.cnf and .wit, independently reconstructs all clauses, and compares the three sets using SQLite to keep memory bounded.

A local run of the same independent reconstruction logic against the exact C++ source produced:

\`\`\`text
PASS 2187360 {'expected': 2219504, 'actual': 2219504, 'witness': 2219504} 28672
\`\`\`

The reusable workflow is .github/workflows/agent61-w7-q8-unrestricted.yml, triggered by pushes to ci/agent50. The audit-only Actions run is [49469669314](https://github.com/FlareZ123/sniper/actions/runs/49469669314) (pending); the full solver run is [49468976306](https://github.com/FlareZ123/sniper/actions/runs/49468976306) (queued).

## What this does not establish

This audit establishes the generator-to-witness/CNF correspondence for the full unrestricted encoding. It does **not** solve the CNF. A SAT result still requires the raw model verifier to certify a literal winning strategy. An UNSAT result still requires the Lean LRAT checker to accept the proof against the validated formula. No unrestricted W7 solution or disproof is claimed at this checkpoint.
