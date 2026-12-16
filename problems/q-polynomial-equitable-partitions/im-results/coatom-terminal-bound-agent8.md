# Coatom rank barriers and the gap-two exclusion

Agent 8, 14 December 2026, issue #4375. **Author-level analytic companion result.** The source conjecture, the earlier five-primary degree-four theorem and the Fourier bridge are not claimed independently verified here. No new solved-original count is asserted.

## Statements

Let a connected regular simple graph have two cyclic layers of common odd size

\[
n=\prod_{q\mid n}q^{a_q},
\]

a full Q-polynomial filtration \(F_j=V_0\oplus\cdots\oplus V_j\), rational first nonprincipal adjacency eigenvalue, and no equitable singleton CRT grid. Assume primitive first support is absent and the primitive degree-two Fourier space is a genuinely mixed line. Write \(\lambda_0=k,\lambda_1=\theta,\lambda_2=\eta,\lambda_3=\xi,\ldots\) for the distinct integral eigenvalues in grade order.

A **first coatom at \(p\)** is a first-frequency Galois orbit which is unit at every primary other than \(p\), and has \(p\)-order rank \(\alpha<a_p\). Let \(C\) be such an orbit. Order rank means the exponent of the character's additive order; zero has rank zero.

1. **Rank barrier.** Every frequency whose \(p\)-rank is at most \(\alpha\) is full by grade three. Every frequency whose \(p\)-rank is \(a_p\) is full by grade four. Consequently every grade-five occurrence has
   \[
   \alpha<\operatorname{rk}_p(g)<a_p.
   \]
   In particular, if \(\alpha=a_p-1\), then \(d\le4\).

2. **Gap-two exclusion.** There is no mixed block \(B_t\), with projection grade \(t\) and full grade \(t+2\), for any \(t\ge3\). In particular, the possible grade-five terminal \(B_3=(3,5)\) is excluded whenever a first coatom exists.

3. **Coatom grade-five parity.** If \(d=5\), every grade-five block is \(M_4=(4,5)\). At the missing prime \(p\), the nonprincipal residue partition is exactly
   \[
   \{1,3,5\}\mid\{2,4\}.
   \]
   For any terminal frequency \(g\), both its \(p\)-axis projection and the frequency obtained by clearing its \(p\)-coordinate have state \(M_2=(2,3)\). If \(\beta=\operatorname{rk}_p(g)\), the coatom slab with all complementary coordinates unit has state \(M_1\) at rank \(\alpha\), \(M_3\) at rank \(\beta\), and \(M_2\) at rank \(a_p\).

**Five-primary corollary.** For exactly five distinct odd primaries, the existence of a first coatom at its highest nonunit order \(p^{a_p-1}\) implies Liu's conclusion, by the rank barrier and [A17's completed degree-four exclusion](mixed-primitive-five-agent17.md). In particular every first coatom whose missing primary is thin (\(a_p=1\)) is covered, with completely arbitrary exponents at the other four primes. The new argument is a uniform corollary of the established subgroup/product mechanism; it is not a new independent verification of A17's computational dependency.

These analytic arguments reduce any further five-primary coatom configuration to a consecutive mixed terminal at depth five, with every first coatom at the missing prime separated from the unit rank by at least two order steps. The [completed coatom \(M_4\) exhaustion](coatom-m4-exhaustion-agent8.md) now excludes all such configurations. The [completed five-primary primitive-\(M_2\) proof](mixed-primitive-five-depth5-agent8.md) also excludes the cases without a first coatom, closing the entire five-primary primitive-\(M_2\) branch at the stated author-proof-chain level.

## 1. Fourier inputs and the subgroup/fullness bounds

We use the setup of [A17](mixed-primitive-five-agent17.md), [A30's four-primary M2 proof](mixed-primitive-four-agent30.md), and [A42's coatom theorem](two-coatom-agent42.md). For completeness, the needed facts are these.

At a frequency \(g\), the adjacency operator is a Hermitian two-by-two matrix \(H_g\). The two sheet coordinates multiply coordinatewise, while frequencies add. A mixed vector has both coordinates nonzero, so multiplication by it is an invertible diagonal map on the sheet plane. An entire first Galois orbit is either pure, mixed, or scalar. Rationality of the first space makes every eigenvalue and every filtration block rational over the corresponding cyclotomic descent, so grade and shape data are invariant under independent unit changes of the primary coordinates.

For odd cyclic primary groups, two members of an order-rank orbit sum to every frequency in the subgroup that it generates. Coordinatewise, unequal ranks sum to their maximum, and two equal maximal ranks can sum to every lower rank. These choices are independent by CRT.

Every sheet's first-frequency support generates the full dual group, by the full terminal condition. Hence a first orbit \(D\) with a unit \(p\)-coordinate exists. The product of a first vector of \(C\) and such a vector of \(D\) can be placed at a primitive frequency. Because primitive \(W_2\) is a mixed line, neither factor can be pure or scalar. Both \(C\) and \(D\) are therefore genuinely mixed. With at least two primaries, each has a unit coordinate, so the no-grid unit-orbit upgrade lemma makes both full at grade two. If there is only one primary, \(C\) is a first axis block, where the known exclusion of \(B_1\) gives the same conclusion. Thus both selected states are \(M_1=(1,2)\). Their product fills the primitive block by grade three, so the primitive state is \(M_2=(2,3)\).

Let \(H_C\) be the subgroup generated by \(C\). It contains all frequencies whose \(p\)-rank is at most \(\alpha\), with no restriction on the other coordinates. Any point of \(H_C\) is a sum of two members of \(C\), so both sheet projections occur there by grade two. Multiplying a full \(W_2(C)\) plane by a mixed \(W_1(C)\) vector shows that \(W_3\) is full throughout \(H_C\).

If \(g\) has unit \(p\)-coordinate, choose a representative \(d\in D\) with \(d_p=g_p\). The difference \(g-d\) is in \(H_C\), so full \(W_3(g-d)\) times mixed \(W_1(d)\) fills \(W_4(g)\). Equivalently, the word is \(2C+D\), with one \(C\) upgraded. No restriction is imposed on the nonunit coordinates of \(D\).

Finally, \(H_C+H_D\) is the whole group. Every frequency is a \(2C+2D\) sum, giving nonzero projections by degree four and fullness by degree five. Thus globally

\[
X_0,X_1\le4,\qquad P_0,P_1\le5,\qquad d\le5.
\]

Here \(X_s\) is the first nonzero projection grade and \(P_s\) the first pure-vector grade on sheet \(s\). The rank barrier and the highest-nonunit corollary follow immediately.

## 2. The missing prime is separated

Reduction at a cyclotomic prime above \(p\) kills the \(p\)-primary character. Thus changing only the \(p\)-coordinate preserves the unordered residues of the two integer eigenvalues of \(H_g\), including multiplicity.

Compare \(C\), of pair \((\theta,\eta)\), to a primitive frequency with the same complementary coordinates, of pair \((\eta,\xi)\). Cancellation gives

\[
\theta\equiv\xi\pmod p.
\]

Every nonzero frequency with a nonzero complementary coordinate can be compared along its \(p\)-fiber to a nonzero point of \(H_C\), whose labels have grades at most three. A frequency with zero complement is on the primary axis, which also has both projections by grade two and is full by grade three. Therefore the residues of every nonprincipal eigenvalue lie in the two classes of \(\theta\) and \(\eta\).

They are distinct: otherwise the unordered residue pair would be constant on the whole \(p\)-unit slab, contrary to [A42's uniform residue slab theorem](uniform-residue-and-thin-degree-agent42.md), also strengthened by [A30's actual-trace theorem](actual-unit-slab-trace-agent30.md). Hence

\[
\theta\equiv\xi\not\equiv\eta\pmod p.
\]

This is the separated-prime hypothesis needed for the rank-lowering argument below. It does not assume that reduced two-by-two matrices remain semisimple.

## 3. A coatom excludes every \(B_t\) with \(t\ge3\)

Suppose a mixed block has \(X_0=X_1=t\) and \(P_0=P_1=t+2\). Choose a shortest first-monomial word attaining it. Each factor is a mixed first line of type \(B_1=(1,3)\): a pure factor or an upgraded \(M_1\) factor would give purity by degree \(t+1\). Every nonempty \(j\)-factor subword has state \(B_j=(j,j+2)\), since any shorter projection or earlier purity would propagate through the other mixed factors and shorten or split the terminal line.

We recall precisely the separated-rank lowering fact from [A87](gap-rank-lowering-agent87.md) and [A16](high-rank-gap-two-collision-agent16.md). A \(B_1\) first orbit has odd-order root-of-unity slope: doubling stays in the same Galois orbit and squares the slope, so the slope has odd finite order. On its generated subgroup every nonzero block has an earliest odd-phase mixed line, or is scalar; both projections occur by grade two. If a coordinate at a prime satisfying \(\theta\not\equiv\eta\) is lowered while the result remains nonzero, first support remains. Indeed, otherwise its earliest grade would be two, and ordered odd-phase residue comparison with the original first block would force \(\theta\equiv\eta\). Ordered comparison is legitimate even when the two residues collide; when they do not, an odd-phase eigenline cannot reduce to the negative-odd complementary eigenline in odd characteristic. The same lowering statement applies to any first-supported orbit within the original B1-generated subgroup, even after an intermediate orbit becomes M1; this permits successive coordinate lowering, exactly as stated in A16 Section 3.

Apply this to the missing prime \(p\), which is separated by Section 2. In the shortest \(t\)-word, retain the target \(p\)-rank in one factor capable of reaching it and lower the \(p\)-coordinates of all other factors to zero. If the target coordinate is zero, lower all of them to zero. The primary rank-sum rule still attains the same target, independently of the other coordinates. A factor becoming the zero frequency could be deleted, contradicting minimality. An upgraded factor would give purity by \(t+1\), also impossible. Thus the modified word is still a shortest \(B_1\) word attaining a block of the same target rank orbit.

Because \(t\ge3\), at least two of its factors have zero \(p\)-coordinate. Their two-letter subword is \(B_2\), and therefore is not full at grade three. But this subword lies in \(H_C\), where Section 1 proved that every block is full by grade three. Contradiction.

The argument uses no bound on the number, magnitudes, or exponents of the odd primes. It also permits unequal first supports on the two sheets.

## 4. Every coatom grade-five terminal has full parity at \(p\)

By the global projection bound, a grade-five occurrence cannot be diagonal or scalar. Mixed gaps are at most two because the zero block is full by grade two. Section 3 excludes \(B_3\), so it must be \(M_4=(4,5)\).

Fix such a terminal \(g\), and write \(\beta=\operatorname{rk}_p(g)\). The rank barrier gives \(\alpha<\beta<a_p\). Every conditional \(j\)-subword of a \(2C+2D\) realization of \(g\) has state \(M_j\): a lower projection or a pure vector at degree \(j\) would propagate to violate \(M_4\), and upgrading a selected first factor fills the subword at \(j+1\).

The following comparisons concern actual attainable conditional subwords. Ranks outside \(p\) can be chosen independently; two \(C\) members can realize every complementary frequency, since \(C\) is unit in all those coordinates.

* **\(D\) versus \(DD\).** Choose the two-\(D\) subword to have \(p\)-rank \(\beta\) and the original \(D\)-ranks in every other coordinate. Two complementary \(C\) members can complete it to \(g\). Thus its state is \(M_2\); it differs from \(D\), of state \(M_1\), only at \(p\). Hence \(\lambda_1\equiv\lambda_3\pmod p\).
* **\(CD\) versus \(CDD\).** Choose \(CD\) primitive, of state \(M_2\). Choose \(CDD\) unit in every complementary coordinate and of \(p\)-rank \(\beta\); the remaining \(C\) completes it to \(g\). Its state is \(M_3\). The two frequencies differ only at \(p\), so \(\lambda_2\equiv\lambda_4\pmod p\).
* **\(CC\) versus \(CCDD\).** Choose \(CC\) with \(p\)-rank at most \(\alpha\) and complementary coordinates equal to those of \(g\). Choose \(DD\) with \(p\)-rank \(\beta\) and zero complement. They sum to a representative of \(g\). Thus the first frequency has state \(M_2\), while \(g\) has state \(M_4\); they differ only at \(p\). The unordered residue equality \(\{\lambda_2,\lambda_3\}=\{\lambda_4,\lambda_5\}\), together with \(\lambda_2\equiv\lambda_4\), gives \(\lambda_3\equiv\lambda_5\pmod p\).

Section 2 distinguishes the two low residue classes, yielding exactly \(135\mid24\).

Let \(u\) be the \(p\)-axis projection of \(g\), and \(v=g-u\). Both \(u\) and \(v\) have each projection by grade two and are full by grade three: this is the primary-axis bound for \(u\), and the \(H_C\) bound for \(v\). Since their sum has purity grade five, neither factor can have purity below three, or projection below two; multiplying it by the other factor's bounded projection/purity would produce a pure vector at \(g\) by grade four. Hence both factors have \(X_s=2,P_s=3\), namely \(M_2\).

The second comparison above gives the asserted coatom-slab state \(M_3\) at rank \(\beta\). It is genuinely between a first coatom \(M_1\) at \(\alpha\) and the primitive \(M_2\) at \(a_p\); the statement does not infer a monotone grade sequence between these ranks.

## Scope and next obligation

The analytic proof above establishes the coatom rank barrier, the uniform gap-two exclusion, and the necessary parity and factor structure of a potential \(M_4\) terminal. That last coatom case has now been completely excluded by the [completed coatom \(M_4\) certificate](coatom-m4-exhaustion-agent8.md). The [completed five-primary primitive-\(M_2\) depth-five proof](mixed-primitive-five-depth5-agent8.md) separately excludes both no-coatom terminal shapes. Together with A17's degree-four result and the preceding lower-degree reductions, these completed results close the entire five-primary primitive-\(M_2\) branch for arbitrary odd primary exponents. The analytic arguments and the linked finite certificates retain their stated author-proof-chain status. The primitive scalar-\(C_3\) branches and the full original conjecture remain outside this closure, and no solved-original count is added.

## Exact critical input versions

| Input | Git blob |
|---|---|
| A87 separated rank lowering | `bc4ee24886223dcf6edb4907fdd27d2a97c7ee2f` |
| A16 arbitrary-rank odd-phase lowering | `6da6feae26b34d5129a42c363903b9db7160e060` |
| A42 two-coatom mechanism | `c240e3c98259f3ed6f780448aa49e538c6a42afc` |
| A30 actual unit-slab trace | `546523469a1df64c897339eaceff8681975f449b` |
| A17 five-primary M2 degree-four exclusion | `e375bc2cb388cada06f9d63ccd88564ae9dde5c7` |
| A30 four-primary M2 setup | `c9a463b4aee8d2d15e9e09bccb6f55d1da9b3457` |
