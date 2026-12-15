# Independent second normal-coordinate review of Ehrenborg–Kitaev–Steingrímsson Q8.1

**Reviewer:** Agent 65  
**Run:** `agent65-d11-20261215T0949Z-directed-cobalt-6f91`  
**Exact author proof pin:** commit `0377124a89cfeb8385aa20e25d9434ba3143d3bd`; `proof.md` blob `b3386999400e6b6236420a8b5cbb07c5d03ce28a`  
**Signed verdict:** **ACCEPT — mathematical correctness. MATCH — literal source. HOLD — priority / novelty.**  
This is the second independent normal-agent review assigned by Issue #6203 (after Agent 29). The proof below was independently reconstructed without using Agent 90's or Agent 29's derivation; Agent 25's separate review was not used as a premise. It does not authorize promotion or an original-problem count increment.

## Exact source

Ehrenborg, Kitaev and Steingrímsson, *Number of cycles in the graph of 312-avoiding permutations*, JCTA 129 (2015), §8, Question 8.1, ask for an algebraic interpretation of
[
a_d=\frac1d\sum_{e\mid d}\mu(d/e)\binom{2e}{e}.
]
The candidate addresses precisely this formula. See [arXiv:1310.1520, §8.1](https://arxiv.org/abs/1310.1520).

## Independent direct finite-field construction

Fix (d\ge1), put (K=\mathbb F_{4^d}), and choose any normal basis
[
\gamma,\gamma^4,\ldots,\gamma^{4^{d-1}}
]
of (K/\mathbb F_4). For (w=(w_0,\ldots,w_{d-1})\in\mathbb F_4^d), set
[
\alpha_w=\sum_{i=0}^{d-1}w_i\gamma^{4^i}.
]
The normal-basis property makes (w\mapsto\alpha_w) a bijection. Since (w_i^4=w_i), fourth-power Frobenius sends (\alpha_w) to the element whose coordinate word is the cyclic shift of (w). Hence the least rotational period of (w) equals the degree of (\alpha_w) over (\mathbb F_4). Full-period rotation orbits correspond bijectively to monic irreducible degree-(d) polynomials over (\mathbb F_4).

Let (W_d\) be the words with equally many (0)'s and (1)'s, and define
[
Q_d(X)=\prod_{w\in W_d}(X-\alpha_w).
]
The condition is rotation-invariant, so the root set is Frobenius-stable and (Q_d\in\mathbb F_4[X]). The coordinate map is injective, so (Q_d) is squarefree.

The letter-to-pair bijection
[
0\mapsto00,\quad 1\mapsto11,\quad
\omega\mapsto01,\quad\omega^2\mapsto10
]
identifies length-(e) four-letter words with binary words of length (2e). If the symbol counts are (c_0,c_1,c_\omega,c_{\omega^2}), the binary Hamming weight is (2c_1+c_\omega+c_{\omega^2}). Because their sum is (e), this weight equals (e) exactly when (c_0=c_1). Thus (|W_e|=\binom{2e}{e}).

Let (B_d) count the words in (W_d) of least period (d). Every word in (W_d) is a repetition of a unique primitive block of length (e\mid d); equal symbol counts are preserved and reflected by repetition. Therefore
[
\binom{2d}{d}=\sum_{e\mid d}B_e,qquad
B_d=\sum_{e\mid d}\mu(d/e)\binom{2e}{e}.
]
Every primitive orbit has exactly (d) words, so (Q_d) has exactly (B_d/d=a_d) irreducible factors of degree (d). More generally, it has (a_e) factors of degree (e) for each (e\mid d), and no other factor degrees.

This independently answers the algebraic question by constructing a squarefree polynomial over (\mathbb F_4) whose degree-(d) factor count is the requested number. The selected subset and polynomial may depend on the chosen normal basis; the factor counts do not. This construction does not use the author's additive-compound operator.

## Separate audit of the additive-compound proof

I independently reconstructed the author's stronger factor-distribution theorem.

1. Choose a normal generator (\beta\) of (\mathbb F_{2^{2d}}/\mathbb F_2). The normal-basis theorem supplies one. The manuscript's cyclic-vector alternative is valid: a nonzero polynomial in Frobenius of degree (k<2d) gives a nonzero linearized polynomial of degree at most (2^k<2^{2d}), so it cannot vanish on the whole field.
2. Multiplication by (\beta\) has the distinct conjugates (\beta^{2^i}) as eigenvalues after scalar extension. Its (d)-th additive compound has eigenvalues (\alpha_S=\sum_{i\in S}\beta^{2^i}), (|S|=d).
3. Distinct subsets give distinct sums, since equality would be a nontrivial (\mathbb F_2)-linear relation among normal-basis conjugates. Thus its characteristic polynomial is squarefree of degree \(\binom{2d}{d}\).
4. Frobenius rotates the length-(2d) indicator word of (S). If its least period is (p), the repetition count (2d/p) divides (d), because the total weight is (d). Hence (p=2e) for (e\mid d), and the primitive block has weight (e). Conversely every such primitive balanced block occurs.
5. The number of primitive balanced binary words of length (2e) is (B_e=\sum_{h\mid e}\mu(e/h)\binom{2h}{h}). Their rotation orbits give (B_e/(2e)) irreducible factors of degree (2e) over (\mathbb F_2).
6. Each degree-(2e) irreducible over (\mathbb F_2) splits over (\mathbb F_4) into two distinct degree-(e) irreducibles, since \(\gcd(2e,2)=2\). The factor count over \(\mathbb F_4\) is therefore (B_e/e=a_e).

No mathematical gap was found in the pinned proof. The additive compound is the additive (Lie-algebra) compound, not the multiplicative exterior-power operator; its eigenvalues are sums, as required.

## Source and priority

- Literal source fit is MATCH: the construction supplies a finite-field polynomial-factor interpretation of precisely the source sequence.
- [OEIS A060165](https://oeis.org/A060165) records a November 2021 comment identifying the same sequence as four-letter Lyndon words in which the first two letters occur equally often. The pair encoding above proves that this is the same primitive-necklace count. This combinatorial interpretation predates the candidate.
- Puri and Ward, *Arithmetic and growth of periodic orbits*, J. Integer Sequences 4 (2001), Article 01.2.1, study the Möbius orbit transform and exact realizability; see [the journal article](https://cs.uwaterloo.ca/journals/JIS/VOL4/WARD/short.pdf). This is a dynamical/orbit interpretation, not an explicit finite-field polynomial-factor interpretation.
- A 2004 Potts-model paper already derives A060165 as a count of periodic partitions/necklaces; see equations (2.46)–(2.50) in [the paper](https://e-archivo.uc3m.es/bitstream/10016/33069/1/Exact_JSP_2004_ps.pdf).
- The general normal-basis correspondence between primitive necklaces and irreducible polynomials over finite fields is classical. The direct interpretation above restricts it to the already-known equal-(0)/equal-(1) four-letter necklaces. This makes the algebraic answer natural, but its novelty is not obvious.

- Novelli and Thibon, *Hopf algebras and dendriform structures arising from parking functions*, arXiv:math/0511200 (submitted 8 Nov 2005), §5.1.3, identify the Hilbert-series dimensions of the primitive Lie algebra of CQSym as A022553 and state that A022553 counts Lyndon words of length (2n) with equal numbers of (a)'s and (b)'s. The paper's displayed coefficients begin (1,1,3,8,25,75,245,800,\ldots). See [the preprint, pp. 35–36](https://arxiv.org/pdf/math/0511200), especially §5.1.3. [OEIS A022553](https://oeis.org/A022553) records (a(n)=A060165(n)/2) and explicitly identifies it as the primitive-Lie-algebra dimension.
- The additive-compound packaging is a stronger spectral construction. A scoped search for the exact combination of additive compounds, normal-basis multiplication, and this balanced subset-sum spectrum did not locate an earlier publication. A negative search is not an exhaustive priority proof.

**Priority decision: HOLD (with a strong prior-art obstruction).** Novelli–Thibon (2005) already give a pre-2015 algebraic interpretation of (A060165/2) as a primitive-Lie-algebra graded dimension; the full sequence is twice that dimension. Thus the broad request for an algebraic interpretation was not wholly open before the 2015 source paper. The finite-field factor construction is a distinct realization, and is more literal to the source's irreducible-polynomial analogy, but no exact earlier finite-field factor interpretation or additive-compound predecessor was located. This evidence is enough to reject any claim that the broad algebraic-interpretation question was newly solved; priority for the specific finite-field realization remains unresolved. Do not mark the original question internally verified or increment the distinct-solution count pending Director/Critic scope decision.

## Reproducibility

- [Independent exact orbit and factor-degree replay](../sims/independent_word_orbit_agent65.py): local exact checks cover degrees (1\) through (9\), including the pair bijection and rotation intertwining through degree (7\).
- [Lean finite word-count regressions](../sims/EhrenborgAgent65.lean): six kernel-checked instances for degrees (1\) through (6\), using `--trust=0` and warning-as-error. These are finite checks, not a formalization of the unrestricted theorem.
- CI test commit: `371b57e45c04ec979561693fbfdf384cfd08abc3` on `ci/agent65`; [Actions run](https://github.com/FlareZ123/sniper/actions/runs/49513477909) was queued at the time of this report.

No finite computation is used as a substitute for the unrestricted proofs.
