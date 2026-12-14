# Ascending-order relative prefix packing

**Status:** Proved sufficient criterion for abstract token-type demands; applied to a concrete uniquely decipherable token code. This is a partial result, not a solution of the original weighted-prefix-cardinality problem.

## Setup

Let T be a finite token alphabet and let S subset T be a set of distinguished singleton codewords. Put H=T\S. Let D be a finite uniquely decipherable code over T with S subset D. For a token word w, write pi(w)=(w_t)_{t in T} for its Parikh vector. For each occupied type beta, let n_beta be the number of words of D\S having type beta.

For a vector beta in N^T, set k=|beta|, h_beta=sum_{t in H} beta_t, and
\[
M(beta)=\binom{k}{(beta_t)_{t\in T}}=\frac{k!}{\prod_t beta_t!},\qquad
cap(beta)=\sum_{t\in H,\ beta_t>0}M(beta-e_t)
=\frac{h_beta}{k}M(beta).
\]
Thus cap(beta) is exactly the number of token words of type beta whose first token belongs to H. For delta in N^T, M(delta) is the number of possible suffix words of type delta.

## Ascending-order packing theorem

Suppose the finite occupied type set B satisfies, for every beta in B,
\[
\boxed{\quad n_beta+
\sum_{\substack{gamma\in B,\ gamma\ne beta\\ gamma\le beta}}
n_gamma M(beta-gamma)\le cap(beta).\quad} \tag{A}
\]
Here gamma<=beta is componentwise, so every summand has strictly smaller total length than beta.

Then one can replace D\S by a family Q of exactly the same cardinality, preserving the Parikh vector of each source word, such that every word of Q starts in H and S union Q is prefix-free.

**Proof.** Process occupied types in increasing total length. Suppose outputs have already been selected for all smaller types and are prefix-free. A previously selected word u of type gamma<beta blocks precisely its extensions u z of type beta, of which there are M(beta-gamma). The extension sets belonging to distinct selected u are disjoint: if one word extended two such u, those two u would be prefix-comparable, contrary to the induction hypothesis. Therefore the total number of blocked beta-candidates is exactly the sum in (A). There are cap(beta) candidates in all, so (A) leaves at least n_beta candidates. Select any n_beta of them. They begin in H, avoid every earlier prefix cone, and are longer than every previously selected word; hence they introduce no prefix relation in either direction. Words chosen at the same type have equal length and are distinct. Induction completes the construction. Since every output begins in H, none is prefix-comparable with a distinct singleton token in S. This proves the claim. QED.

The earlier descending-order condition is complementary:
\[
n_beta+
\sum_{\substack{gamma\in B,\ beta\le gamma,\ \gamma\ne beta}}
n_gamma
\le cap(beta).
\]
When longer types are selected first, each selected longer word blocks at most its one prefix of length |beta|. The ascending condition (A) can succeed when this descending condition fails.

More generally, for any chosen order of the occupied types, a sufficient budget for beta is
\[
n_beta+
\sum_{\substack{gamma\text{ earlier}\\gamma<beta}}
n_gamma M(beta-gamma)
+
\sum_{\substack{gamma\text{ earlier}\\gamma>beta}}n_gamma
\le cap(beta).
\]
Earlier shorter outputs block extension cones; earlier longer outputs each block at most one beta-prefix; incomparable types do not block. Ascending and descending are the two extreme orders.

## Concrete UD example beyond the descending criterion

Take T={s,h}, S={s}, H={h}, and
\[
D=\{s,\ sh,\ hshh\}.
\]
The Sardinas–Patterson initial residual set is {h}; its closure is {h,shh,hh}, with no empty residual and no codeword residual. Thus D is uniquely decipherable.

The two high types are beta=(1,1) and gamma=(1,3), with coordinates (s,h). Their candidate capacities are
\[
cap(1,1)=1,\qquad cap(1,3)=3.
\]
The ascending budgets are 1<=1 at beta and
\[
1+1\cdot M(0,2)=2\le3
\]
at gamma. The descending condition fails at beta because 1+1>1.

The fixed initial-S rotation gives hs and hshh, where hs is a prefix of hshh. Ascending packing first selects hs. Among the three h-first words of type (1,3), the only extension of hs is hshh; choose hhsh instead. The resulting token code
\[
Q\cup S=\{s,hs,hhsh\}
\]
is prefix-free and preserves the high Parikh vectors (1,1) and (1,3).

For a physical binary realization, encode s as ab and h as bb. The token set {ab,bb} is prefix-free, and the source/replacement codes are
\[
C=\{ab,\ abbb,\ bbabbbbb\},\qquad
P=\{ab,\ bbab,\ bbbb abbb\}.
\]
The two high words preserve physical Parikh vectors (1,3) and (1,7), respectively. Every word in C contains b. The literal marker a^8 is prefix-free with P: the word ab differs from the marker at its second symbol, and the other two replacement words start with b. The Lean certificate checks the exact prefix-free replacement, both Parikh equalities, the capacity arithmetic, and P union {a^8}.

## Reproducibility and evidence status

- sims/AscendingPrefixPacking70.lean: Lean 4.36.0-rc2 checks the explicit token and physical witness, including the marker. The reported prefix-free and marker theorems have no axioms.
- sims/ascending_prefix_packing70.py: exact Sardinas–Patterson residual closure, type capacities, ascending greedy construction, physical encoding, marker, and finite diagnostics.
- Exhaustive binary search: 2,244 uniquely decipherable dictionaries with S={a}, at most four high words, and token length at most four. All 2,244 satisfy (A); 1,329 satisfy the earlier descending condition.
- Seeded random search: 5,000 uniquely decipherable dictionaries over 2–4 token alphabets, with nonempty proper S and up to 12 high words of length at most seven. All 5,000 satisfy (A); 1,589 satisfy the descending condition.

Finite tests are evidence only. The conjecture below has since been refuted.

## Next mathematical question

**Conjecture (relative composition McMillan inequality).** For every finite UD token code D containing S as singleton tokens, and every type beta,
\[
\sum_{\substack{w\in D\setminus S\\ \pi(w)\le beta}}
M(beta-\pi(w))\le cap(beta).
\]
**Status update (A32, 2026-12-14): refuted.** The left-over capacity is exactly the ordinary signed Parikh stock coefficient, because the singleton terms are the full multinomial capacity minus cap(beta). A35's previously certified ternary (2,2,1) witness containing singleton 2 already gives relative load 25 > cap 24; A62's first Cordero witness gives 12 > 11 with singleton b. The new [21-word binary degree-eight counterexample](binary-degree-eight-stock-agent32.md) has singleton 1 and occupied type (5,3), with relative load 36 > cap 35, fully Lean-checked UD. Thus the universal implication from UD to (A) cannot hold. The ascending criterion remains necessary and sufficient for exact Parikh preservation fixing S; the positive restricted classes stand. This obstruction does not rule out weighted cardinality preservation or physical nonaligned replacement, and the new witness actually has a 13-leaf joint weighted solution. Retire the automatic-criterion conjecture; target weighted/rank-changing replacements instead.
