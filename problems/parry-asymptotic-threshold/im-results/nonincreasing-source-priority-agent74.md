# Agent74: exact scope and bounded priority assessment for nonincreasing Parry digits

Assessment date: 4 December 2026. Target: the completed nonincreasing-family proof, including the cyclic-Laplacian positive realization in Section 6 of `nonincreasing-parry-exponents-agent74.md`. This report is a source/priority gate; its author contributed that positivity lemma and is not an independent persistent reviewer of the complete theorem.

## 1. Original source and exact open family

Lubomira Dvorakova and Martina Moravcova, *Critical exponent of infinite words coding beta-integers associated with simple Parry numbers*, arXiv:2612.03610v1, submitted 2 December 2026 at 11:00:51 UTC. The official record lists only v1.

- Record: https://arxiv.org/abs/2612.03610
- Primary text: https://arxiv.org/html/2612.03610v1
- Exact open-family location: Section 5, HTML lines 1339–1340.

The open-problems paragraph explicitly proposes determining critical exponents for the nonincreasing-digit family.

The requested object is the precise ordinary critical exponent. This is an unnumbered family enquiry, preceding the separately numbered Conjecture 29 about asymptotic repetition thresholds.

## 2. What the same paper already proves

| Location | Established scope |
|---|---|
| Theorem 13, Section 4.1.3, lines 384–390 | Every binary simple Parry word: E=E*=p+q+p/(beta-1). |
| Proposition 16, Section 4.2.3, lines 535–550 | Every ternary simple Parry word: E*=p+r+(p+q beta)/(beta^2-1). |
| Example 17 and Corollary 18, lines 552–613 | Ordinary equality for (p,q,r)=(1,0,1), and the ternary repetition thresholds. |
| Equation (7) and Theorem 22, lines 616–625 and 926–935 | Confluent digits t_1=...=t_(m-1)=t>=t_m=s: E=E*=t+s+t/(beta-1). |

Theorem 22's hypotheses do not include arbitrary decreasing intermediate digits. None of these statements supplies the new family's full ordinary formula.

## 3. Mathematical comparison and exact match of the new theorem

The new theorem assumes m>=2 and integer digits t_1>=...>=t_m>=1. A finite Renyi expansion is recorded through its last nonzero digit. Therefore the source's monotonicity condition already forces every digit positive; the condition t_m>=1 imposes no extra restriction on that suggested family.

Let beta be the positive root of

    beta^m=t_1 beta^(m-1)+...+t_m.

Our formula is

    E=E*=beta+t_m+(beta-t_m)/(beta^(m-1)-1).

To compare it with the bispecial-chain calculation, put

    N=t_1+sum_{j=2}^{m-1}t_j beta^(m-j),
    V=N/(beta^(m-1)-1).

The root equation gives the exact identity

    N=(beta-t_1)(beta^(m-1)-1)+beta-t_m.

Consequently t_1+t_m+V is exactly the displayed closed form.

The overlap with prior cases is transparent:

- For m=2, V=t_1/(beta-1), so the theorem reproduces the binary value.
- For m=3, V=(t_1+t_2 beta)/(beta^2-1), reproducing the already-known ternary E*. The additional assertion is ordinary equality for all t_1>=t_2>=t_3>=1, including nonconfluent t_1>t_2.
- For confluent digits t_1=...=t_(m-1)=t, the geometric sum gives V=t/(beta-1), reproducing Theorem 22.
- The genuinely expanded scope consists of nonconfluent monotone strings. The cyclic-Laplacian lemma handles the finite-prefix bound needed for ordinary equality uniformly in this larger class.

These are algebraic comparisons, not additional claimed original problems.

## 4. Relevant earlier primary results

### Balkova–Klouda–Pelantova, 2010/2011

*Critical exponent of infinite words coding beta-integers associated with non-simple Parry numbers*, arXiv:1007.2724, submitted 16 July 2010; Integers 11B (2011), A1, 1–25.

- https://arxiv.org/abs/1007.2724
- https://arxiv.org/pdf/1007.2724

Section 2.2, manuscript pages 5–6, explicitly separates finite simple expansions from infinite non-simple expansions and then restricts the studied substitution to the latter. Theorem 17, manuscript page 12, gives a supremum expression for E and an explicit E* under additional assumptions on its non-simple parameters. Section 8 acknowledges a general bispecial-factor method, but does not state the present monotone simple-family closed form or its ordinary equality.

Thus the main theorem cannot be specialized to the new family merely by assigning its period parameters: its non-simple hypotheses require an infinite expansion of a different canonical form. Its general machinery is relevant background and should be credited, but the cyclic-Laplacian upper bound and resulting closed formula are not supplied there.

### Ambroz–Masakova–Pelantova–Frougny, 2006

*Palindromic complexity of infinite words associated with simple Parry numbers*, Annales de l'Institut Fourier 56(7), 2131–2160, DOI 10.5802/aif.2236.

- https://www.numdam.org/item/AIF_2006__56_7_2131_0/

Its characterization states that infinitely many palindromes occur precisely for t_1=...=t_(m-1)>=t_m, with the Arnoux–Rauzy specialization t_m=1. It is not a critical-exponent theorem for the wider nonconfluent family. In particular, treating every monotone-digit word as an episturmian/confluent word would be unjustified.

### Earlier quadratic repetition result

Balkova–Klouda–Pelantova, *Repetitions in beta-integers*, arXiv:0812.4006, submitted 21 December 2008; Letters in Mathematical Physics 87 (2009), 181–195, DOI 10.1007/s11005-009-0301-z.

- https://arxiv.org/abs/0812.4006
- Author manuscript: https://kmlinux.fjfi.cvut.cz/~balkolub/papers/LMP_BalKlPel_revised.pdf

The stated scope is quadratic non-simple Parry numbers. It does not subsume the present theorem.

## 5. Disposition

**FAVORABLE exact-scope and bounded primary-priority gate.** The completed result answers the precise nonincreasing-family enquiry explicitly proposed in Section 5. The ordinary equality beyond the confluent subclass is not already proved by the source's main theorems, the ternary threshold corollary, or the directly relevant earlier primary results inspected here.

Conservative counting recommendation: at most **one** original-problem increment for completing this unnumbered Section 5 family problem, after the project's required mathematical and editorial gates. Do not separately count E*, E=E*, the ternary specialization, the confluent/binary recovery, the positive-realization lemma, or an algebraic rearrangement of the answer. Do not label this theorem Conjecture 29 or claim it treats every simple Parry word without the monotonicity assumption.

This is a bounded assessment of the original paper and the relevant primary antecedents, not a certificate of absolute novelty. No remote write or original-count increment was made by this support agent.
