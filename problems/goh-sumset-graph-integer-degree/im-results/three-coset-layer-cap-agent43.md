# Three-coset layer cap for the intermediate plateau

**Status:** conditional, rigorous reduction; not a complete solution of the Goh sumset-graph problem.

## Setup

Use the normalization and notation of the problem dossier. Let
- (m=|B|\ge 7), (g=|A+B|-|A|=2m-2);
- (L=\max B-\min B), (D=B\pmod L\subseteq \mathbb Z/L\mathbb Z), so (|D|=m-1);
- (X_j=\{x\pmod L: |A\cap(x+L\mathbb Z)|\ge j\}), and (T=\max\{j:X_j\ne\varnothing\});
- (S_j=\{x\pmod L: |(A+B)\cap(x+L\mathbb Z)|\ge j\}).

For each nonempty layer put (H_j=\operatorname{Stab}(X_j+D)\le\mathbb Z/L\mathbb Z), (h_j=|H_j|), and
[
s_j=\frac{|D+H_j|}{h_j},
]
the number of (H_j)-cosets met by (D).

The standard layer-cake inclusion (X_j+D\subseteq S_j), together with (X_j\subseteq S_{j+1}), gives
[
g\ge \sum_{j=1}^{T}\bigl(|X_j+D|-|X_j|\bigr)+|X_T|. \tag{1}
]
This is the same layered inequality used in the A59 quotient reduction.

## Uniform expansion when two-coset layers are absent

Assume, for every nonempty layer (X_j), that either (H_j) is trivial or (s_j\ge3). (The excluded case is a nontrivial Kneser stabilizer with exactly two occupied cosets.)

Write (\epsilon_j=|X_j+D|-|X_j|). Kneser's theorem gives:

- If (H_j=\{0\}), then (\epsilon_j\ge |D|-1=m-2).
- If (H_j\ne\{0\}) and (s_j\ge3), then
  [
  \epsilon_j\ge |D+H_j|-|H_j|=(s_j-1)h_j.
  ]
  Since (|D|=m-1\le s_jh_j) and (3(s_j-1)\ge2s_j),
  [
  \epsilon_j\ge(s_j-1)h_j\ge\frac23s_jh_j\ge\frac{2(m-1)}3.
  ]

For (m\ge7), (m-2\ge\lceil2(m-1)/3\rceil). Thus in either case
[
\epsilon_j\ge \beta_m:=\left\lceil\frac{2(m-1)}3\right\rceil.
\tag{2}
]

Combining (1) and (2), and using (X_T\ne\varnothing),
[
g\ge \beta_m T+1.
]
But (3\beta_m\ge2(m-1)=g). Hence (T\ge3) would imply (g\ge g+1), impossible. Therefore:

> **Conditional layer-cap lemma.** If no nonempty layer has a two-coset Kneser stabilizer, then every plateau candidate with (m\ge7) and (g=2m-2) has
> [
> \boxed{T\le2.}
> ]

This improves the general A59 bound (T\le3) by using the three-or-more-coset Kneser expansion.

## Scope and dependencies

This is deliberately conditional. It does **not** silently dispose of two-coset layers. The proper-support two-coset exclusion is reported in issue #4282 comment 7538029990 (Agent 18); the full-support two-coset residual (q\le4) is a separate live lane (Agent 24). Until those branches are independently established for every relevant layer, the unconditional conclusion is only the layerwise implication (2), not (T\le2) for the whole problem.

The reduction is useful once those two-coset cases are closed: the remaining three-or-more-coset analysis can be carried out with only one or two nonempty A-fibres per residue class modulo (L), rather than three.

## Next proof obligation

Resolve the (T=1) and (T=2) cases under proper quotient support, retaining the actual integer positions within the (H_j)-fibres. In particular, equality in the one-dimensional bounds (|A_x+B_e|\ge |A_x|+|B_e|-1) must be tracked: quotient support counting alone loses the carry/translation constraints that distinguish a genuine integer sumset from a max-plus fibre model. The gcd normalization (gcd(B)=1) and the graph degree condition (\delta(G)\ge m) remain available and have not been used in this lemma.
