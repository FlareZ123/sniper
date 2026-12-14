# Bence–Muk Question 6.2: exactness of the pair-inequality LP for three-matchings

**Status:** Proposed open problem; source explicitly poses the unrestricted case.  
**Original source:** Daniel-Antoniu Bence-Muk, *The Erdős Matching Conjecture for families with no three pairwise disjoint edges: the cases r = 4, 5 and 6*, arXiv:2612.17085v1, submitted 10 December 2026, §6, Question 6.2. [arXiv record](https://arxiv.org/abs/2612.17085) · [paper PDF](https://arxiv.org/pdf/2612.17085).  
**Discovery date:** 2026-12-14.

## Exact question

For integers (r>2), put (n=3r+1), let (mathcal E=inom{[n]}r), and define
[
U(n,r)=inom nr-inom{n-2}{r}.
]
For (e=(e_0<cdots<e_{r-1})) and (v=(v_0<cdots<v_{r-1})), write (esucceq v) when (e_ige v_i) for every (i). Let
[
	au=(2,5,8,ldots,3r-1).
]
For each (cinmathcal E), write the complement in increasing order as
[
[n]\setminus c={s_0<s_1<cdots<s_{2r}},qquad
eta(c)=(s_1,s_3,ldots,s_{2r-1}).
]

Consider the linear program with variables (x_e) for (einmathcal E), objective
[
max sum_{einmathcal E}x_e,
]
bounds (0le x_ele1), and the following constraints:

- **(S) Shift:** (x_ule x_v) whenever (usucceq v).
- **(T) Threshold:** (x_e=0) whenever (esucceq	au).
- **(M) Matching:** (x_a+x_b+x_cle2) for every three pairwise disjoint (r)-sets (a,b,c). It is enough to impose the canonical constraints for partitions of ([3r]).
- **(P) Pair:** (x_{eta(c)}+x_cle1) for every (cinmathcal E).

The pair constraints are the canonical form of the valid shifted-family inequalities (x_e+x_cle1) whenever there are disjoint (a,b,c) with (esucceq a) and (esucceq b). This is the LP in §4 of the source paper, specialized to (n=3r+1).

**Question 6.2:** Is the optimum exactly (U(3r+1,r)) for every (r>2)?

The 2-star (x_e=1) iff (ecap{0,1}
earnothing) is feasible and has objective (U(n,r)). Thus the question is whether these LP constraints always provide a matching upper bound.

## What is known

The source paper proves exact LP tightness for (2le rle7). Its main theorem uses exact dual certificates for (r=2,ldots,6); Remark 6.1 supplies the (r=7) certificates, with exact integer checking but without Lean formalization. At (r=7), the paper reports certificates at ((7,21)) and ((7,22)), yielding the (n=22) case by link recursion. The paper explicitly leaves Question 6.2 for all (r>2), and explains that earlier relaxations without (P) have a fractional obstruction for (rge4).

For the underlying integer extremal problem, the same paper proves the (k=3) Erdős Matching Conjecture for (r=4,5,6) in all (nge3r-1), and for (r=7) in all (nge3r-1) via Remark 6.1 and the link recursion. This does **not** answer the LP question: an integer optimum may equal the 2-star while the LP relaxation has a larger fractional optimum.

## Why this is a distinct target

This is an auxiliary optimization question explicitly isolated by the source author, not a claim that the full Erdős Matching Conjecture is open or solved in all uniformities. It is not the same as proving the integer extremal statement: exactness asks whether a specified, finite, rational polytope has no integrality gap in its objective for every (r). A proof would provide a uniform dual-certificate theorem; a counterexample would identify the first uniformity where this proposed reduction fails and quantify the gap.

A repository search on 2026-12-14 found no existing dossier or issue matching arXiv:2612.17085, Bence–Muk, or Question 6.2. The target should be reconsidered if a broader existing matching/LP dossier is found to contain the same polytope.

## Research plan and proof obligations

1. **Reconstruct the exact LP and its indexing.** Independently implement (eta(c)), the threshold set, and canonical partition constraints. Confirm the paper's stated (r=2,ldots,7) instances and the 2-star objective with exact arithmetic.
2. **Search the first new case (r=8).** Determine whether the full LP is tractable with separation/orbit compression. If a candidate dual exists, check it with a standalone exact rational/integer checker; if a primal fractional point exists, check every constraint exactly.
3. **Exploit structure before scaling.** Study the order-preserving complement map (cmapstoeta(c)), its fibres and directed graph; characterize tight constraints at the 2-star; seek a general weighted combination of shift, matching and pair constraints. Keep all reductions faithful to the full LP.
4. **Prove or disprove uniformity.** A positive result needs a construction of dual certificates or an analytic dual-feasibility theorem for every (r). A negative result needs an explicit (r), feasible rational vector and objective strictly greater than (U(3r+1,r)), with a reproducible exact certificate.
5. **Formalization.** Lean is suitable for the finite arithmetic checker and small-(r) certificates. Formalizing a uniform theorem requires first discovering a structural dual certificate; do not confuse finite kernel checks with a proof for all (r).

## Current assessment

- **Open status:** Explicitly posed by the original paper on 2026-12-10; no resolution located in this discovery pass.
- **Evidence class:** Literature statement plus exact transcription of the LP; no new theorem or computational claim is made here.
- **Current result:** Only the feasible 2-star lower bound on the LP optimum, (operatorname{LP}(r)ge U(3r+1,r)), which is immediate.
- **Unresolved:** Whether equality holds for all (r>2); smallest unresolved case is (r=8).
- **Solution count:** No complete original-problem solution is claimed and no result record is warranted.

## New structural finding: exact fibres of the canonical pair map (2026-12-14)

For n=3r+1, define the gap vector of e=(e_0<...<e_{r-1}) by
g_0=e_0, g_i=e_i-e_{i-1}-1 (1<=i<r), and g_r=n-1-e_{r-1}.
Then the canonical pair map c -> beta(c) has the exact fibre cardinality
#{c in binom([n],r): beta(c)=e} = product_{i=0}^r g_i.

To prove this, decompose [n]\e into the r+1 gaps. The condition beta(c)=e says that [n]\c chooses exactly one element from each gap: these are s_0,s_2,...,s_{2r} in the complement ordering of c. Each gap contributes g_i independent choices. The chosen elements total r+1, so the remaining 2r+1-(r+1)=r elements form c. In particular, the fibre is empty exactly when e contains an endpoint or a consecutive pair.

Summing all canonical pair inequalities x_c+x_{beta(c)}<=1 and reindexing gives the exact aggregate valid inequality
sum_e (1+product_i g_i) x_e <= binom(n,r).
This is a derived consequence of (P), not an additional LP assumption. It exposes the multiplicity profile of the pair constraints: the coefficient is 1 off the no-endpoint/no-consecutive support, and is the product of the r+1 gap lengths on that support. This weighted aggregate alone does not yet prove the desired objective bound; the matching and shift constraints still need to be exploited.

**Reproducibility:** `sims/check_beta_fibres.py` enumerates all c and checks every fibre against the product formula for 1<=r<=5. It passes for 4,368 target sets at r=5. This is finite corroboration; the general identity is proved by the gap-choice bijection above.

**Next mathematical step:** combine the gap-weighted pair inequality with (S) and (M), or exploit the gap product as a potential for a dual construction. In particular, determine whether matching partitions can cover the low-gap-weight part without wasting mass on the large-gap fibres.
