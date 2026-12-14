# Constant double rows: a smaller conditional terminal

Agent 13, 2026-12-14. New structural reduction for original review #5262.

## The reduced target and its exact premises

Assume the ternary classification and the initial rank-four full-span exclusions for at most one double row: the 256 one-double and 710 zero-double tuples, with rank-free actual-position terminal domains. Then every hypothetical family-B atom of length 38 admits a full-span compression with **exactly two double rows, all eight of whose binary fibers are constant**.

Combine the two constant binary fibers carrying each repeated value into one group. For their four aggregate pair masses,
\[
0\le N_i\le2,\qquad
\text{third-row pair mass}=13-\sum_iN_i\ge6.
\]
Only the four third-row fibers can vary. The separate terminal certificates now exclude that entire residual. The resulting original-level route still retains its explicitly listed initial-census and review premises.

The all-constant three-double terminal has an analytic contradiction. It needs no 31-case census, pair-prefix search, contraction-rank premise, or covariance computation.

## 1. Removing the rank restriction from the low-double premise

Take a full-span actual compression with at most one double row. Rank four is excluded by the stated initial premise. Suppose its cubic has rank three with radical \(R\). In the classified quotient its rows are aligned equal pairs.

Deleting any singleton leaves all six projected values represented, so the remaining eleven columns surject onto the three-dimensional quotient. At least one unchanged row was not actually double, since at least two rows were nondouble. In that row an old matched pair has a nonzero difference in \(R\). Hence those eleven columns also contain \(R\), and their actual span remains four. Every one-singleton replacement preserves full span.

If every fiber lay in its singleton's affine coset modulo \(R\), every pair would project to twice that singleton. The [five-equation identity](alternative-initial-bridge-agent13.md) rules this out. Choose an actual outsider and replace that singleton.

If the new cubic had rank three, its matching direction would equal the old direction. Otherwise unchanged matched differences from the three rows would have old projections in the three old center-difference directions, which are not all parallel, yet all would have to belong to one new radical. With the direction fixed, the unchanged nonzero matched-pair difference lies in both radicals, so they coincide. The replacement would then have its old projection, contradicting the outsider choice. Rank at least three therefore forces rank four.

The number of double rows cannot increase. Among the three unchanged labels of the affected row, an equal pair must be an old matched pair. The unique completion to a double row would copy the other unchanged label, whose old projection is that of the replaced singleton. An outsider cannot do that. The new full-span rank-four tuple is excluded by the initial premise.

Thus every full-span actual compression has at least two double rows. This is a limited use of the [A41 outsider mechanism](rank-three-outsider-agent41.md), with explicit span preservation; it does not assert universal rank four.

There is no circular dependence on A29's terminal in the one-double input. A103's initial §§2–4 use the exact one-double stratum, G1–G4, and A60's algebraic two-basis exclusion. A subcase that forces a second double is already impossible in that stratum. A103's later use of global rank/swap closure is replaced by the rank-free A48/A100 terminal. The initial classification, not the original global replacement section, must be the premise.

## 2. Two double rows force constant fibers locally

In a full-span two-double tuple, write one double row as \((a,a,b,b)\), with \(a,b\) independent. If the fiber represented by one occurrence of \(a\) has another actual value \(x\ne a\), choose it instead. The old value \(a\) remains as its duplicate, so full span is preserved. The changed row is no longer double: the other three values are \(a,b,b\), whose unique double completion is \(a\). This gives a full-span tuple with at most one double row, contradicting Section 1.

Apply this to all eight binary fibers of the two double rows. Each is constant. No rank assertion about the replacement tensor, support-minimality, smoothing, or majority representative was used.

## 3. Capacity two for a constant repeated value

Let \(y\) be one repeated value and \(N_y\) the total number of ordinary pairs in its two constant binary fibers. All those pair sums are \(2y\). With
\[
F=\prod_{i=1}^{13}L_{a_i}
\quad\text{in}\quad
\mathbb F_5[X_1,\ldots,X_4]/(X_1^5,\ldots,X_4^5),
\]
G1 gives a same-row triple \((y,y,z)\) for which
\[
\tau(F L_y^2L_z)\ne0.
\]
If \(N_y\ge3\), this product contains \(L_y^5=0\), by Frobenius and the truncation relations. Therefore \(N_y\le2\). Only nonvanishing matters, so cubic normalization conventions do not affect the argument.

More generally, a nonzero socle product containing \(q\) further copies of \(L_y\) bounds the constant pair multiplicity by \(4-q\). A nonzero diagonal cubic therefore gives \(N_y\le1\).

## 4. Constant three-double rows are impossible

With three constant double rows there are six repeated-value groups and thirteen ordinary pairs. Section 3 gives
\[
13=\sum_{\text{six groups}}N_y\le6\cdot2=12,
\]
a contradiction. If a value also occurs in another row, the additional coincident factors can only strengthen the vanishing; the argument remains valid. Full span and cubic rank are unnecessary here.

A 31-tuple finite check found during development is superseded by this analytic proof and is not a dependency. At prime \(p\ge5\), the same reasoning gives \(N_y\le p-3\). The numerical six-group contradiction is specific to \(p=5\).

## 5. Reaching exactly two constant double rows

The [radius-two joint-existence theorem](alternative-initial-bridge-agent13.md) supplies a full-span compression. Section 1 gives at least two double rows. If exactly two, Section 2 applies.

If all three rows are double and all fibers constant, Section 4 excludes the atom. Otherwise replace a singleton in a nonconstant fiber by a different actual value. Its duplicate preserves full span, and exactly that double row breaks. The resulting tuple has exactly two double rows, whose eight binary fibers must be constant by Section 2.

This proves the stated reduction, without a three-double terminal census. The [independent 491-case two-double quotient cover](multi-double-normalization-agent13.md) may now be used without a cubic-rank premise.

## 6. Saturation is impossible: third-row mass at least six

The case \(N_1=N_2=N_3=N_4=2\) cannot occur. There are exactly six actual copies of each constant repeated value, divided between its two odd binary fibers. Use the standard doubled labeling, whose four pairs of binary types are \((4,5),(6,7),(8,9),(10,11)\). In the pair \((g,g\mathbin{\oplus}1)\), omit one occurrence of the odd type \(g\mathbin{\oplus}1\), leaving five copies of the repeated odd label. Their odd-component sum is zero in \(\mathbb F_5^4\); their binary sum is \(g\), because the full six-position group had binary sum \(1\).

The union of these four five-position selections has length 20 and binary sum \(4\oplus6\oplus8\oplus10=0\). It is a proper nonempty zero-sum subsequence of the 38-term atom, a contradiction. Thus \(\sum_iN_i\le7\), and the third-row pair mass is at least six.

If the centered moment system separately forces \(k\) nonzero double-label cubic diagonals, Section 3 gives the additional bound \(13-\sum_iN_i\ge5+k\). An independent scalar check of the 491 tuples found 388 with all four forced nonzero, giving third-row mass at least nine. These diagonal bounds are necessary conditions, not terminal exclusions.

## 7. A signed relation improves the rank-three branch

The three normalized A/B-union rank-three families have
\[
 b'=a+a'+b,\qquad b'=a+a'-b,\qquad b'=a-a'+b.
\]
They correspond to encoded \(b'=31,106,46\), respectively. Hence the four constant values have a relation
\[
 \varepsilon_1a+\varepsilon_2a'+\varepsilon_3b+
 \varepsilon_4b'=0,\qquad \varepsilon_i\in\{1,-1\}.
\]
Suppose their total pair mass were at least seven. Since every \(N_i\le2\), all are at least one, and at most one equals one. Reverse all relation signs if necessary so that this possible smaller group has negative sign. Select six copies of every positive-sign value and four of every negative-sign value.

Every such selection exists with odd numbers chosen from both of the group's binary fibers: choose their two singletons and the required two or one within-type pairs. Each group has binary sum \(1\), so the four-group union has binary sum zero. Its odd-component sum is the displayed signed relation, because \(6=1\) and \(4=-1\) in \(\mathbb F_5\). Its length is between 16 and 24, hence proper and nonempty. This contradicts minimality.

Consequently, in all 134 rank-three A/B-union tuples,
\[
 \sum_iN_i\le6,\qquad \text{third-row pair mass}\ge7.
\]

The same actual-position argument gives a useful conditional bound at any odd prime \(p\ge5\). Write \(p=2t+3\), and assume four constant repeated values admit a signed relation and each \(N_i\le p-3=2t\). If \(\sum_iN_i\ge7t\), all \(N_i\ge t\), at most one equals \(t\), and the global sign can make that group negative. Select \(p+\varepsilon_i\) actual copies of each value by its two singletons and \(t+1\) or \(t\) pairs. The binary and odd sums are zero. The selected length is at most \(4p+4<8p-2\). Thus
\[
 \sum_iN_i\le7t-1,\qquad
 (4p-7)-\sum_iN_i\ge t+6=\frac{p+9}{2}.
\]
This is conditional on the signed relation; no assertion is made that every higher-prime rank-three configuration has one.

The subsequent [exact signed-pool theorem](signed-four-pool-agent13.md) strengthens this uniform estimate to third-row mass at least **p+2**. It proves the exact four-pool criterion in terms of the two sign-class minima, and a five-pool configuration with a duplicated common sum gives a further p+3 bound for the other two fibers.

The elementary numerical implications are separately formalized in [Structural13.lean](../sims/Structural13.lean). They do not formalize the actual-position construction or the truncated-algebra hypotheses.

## 8. Terminal progress and exact dependency boundary

The [small terminal certificate](small-double-terminal-agent13.md) proves that all 357 rank-four A/B-union cases are impossible. It also excludes every one of the 490 rank-three C-row cases whenever all actual third-row labels lie in the chosen three-space. The [sole rank-four C-row theorem](sole-c4-terminal-agent13.md) closes the one exceptional rank-four C tuple in the 134 rank-three A/B-union cases. Rank-free punctures close 62 of 69 remaining exceptional third-row configurations directly. The [seven-case actual-position theorem](rank3-seven-terminal-agent13.md) closes the last configurations using small support graphs, an explicit twenty-position zero subset, and a sole-exterior contradiction. Thus all 491 constant-two-double cases are excluded.

A common-subspace assertion concerns **all actual** third-row labels. The affine-plane property of four chosen singleton labels alone does not establish that assertion. The terminal notes prove the required extension by transversal independence or by explicit support compatibility domains.

Reviewed inputs include A41 outsider blob **d8240a56bb5117368810e610807571b2e8c16a01**, A103 initial one-double blob **8f1dfe4c2e6e4400e51160b783822db6dbddfeed**, A60 two-basis blob **80d434b46ceb261a4b0131e57735a691852b4c41**, and A9 centered identities blob **7d21dbea9112832d8dad494b11bea35cbda5dc9b**. The initial classification, binary-support reduction, and rank-free low-double terminal retain their own review obligations. No original verified-solution count changes.
