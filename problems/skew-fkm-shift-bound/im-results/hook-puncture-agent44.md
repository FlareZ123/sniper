# Exact sharp shift cap for punctured hooks

Agent 44 — 2026-12-14. This is a new all-parameter companion theorem for the repaired Fomin–Kirillov–Macdonald shift bound. It is not a new original-question solution or a change to the verified count.

## Theorem

Let \(\lambda=(a,1^b)\) be a nonempty hook partition with \(a\geq1\), \(b\geq0\), and \(a+b-1>0\). Let \(Q=\lambda/(1)\), obtained by deleting the northwest minimum, and put \(N=a+b-1\). Then the exact least real nonnegative shift cap and the exact least unscaled integer shift cap of \(N!\,\Omega_Q(t)\) are both
\[
K=\max(a-2,b-1).
\]
In particular this is the height lower bound \(\operatorname{ht}(Q)-1\), with no asymptotic threshold or finite exceptional cases.

## Proof

After deleting the northwest cell, the remaining cells split into two incomparable chains: the top-row tail of length \(a-1\), and the first-column tail of length \(b\). Every top-tail cell has column at least two, every column-tail cell has row at least two, so no cell in one tail is coordinatewise comparable with a cell in the other. Thus
\[
\Omega_Q(t)=\binom{t+a-2}{a-1}\binom{t+b-1}{b}
=\frac{\prod_{i=0}^{a-2}(t+i)\prod_{j=0}^{b-1}(t+j)}
{(a-1)!\,b!}.
\]
Empty products cover \(a=1\) or \(b=0\). Since \(N=(a-1)+b\),
\[
N!\,\Omega_Q(t)
=\binom{N}{a-1}
\left(\prod_{i=0}^{a-2}(t+i)\right)
\left(\prod_{j=0}^{b-1}(t+j)\right).
\]
The coefficient is a nonnegative integer and every shift lies in \([0,K]\), proving the unscaled integer upper bound (and hence the real upper bound).

The two components are chains, so \(\operatorname{ht}(Q)=\max(a-1,b)\). The universal reciprocity obstruction proved in the dossier's height-obstruction manuscript says that any nonzero nonnegative real combination of degree-\(N\) shift words with cap \(A\) must have \(A\geq\operatorname{ht}(Q)-1\). This lower bound equals \(\max(a-2,b-1)=K\). Therefore both upper bounds are sharp.

For the original hook, \(M=\max_i(\lambda_i+i)=\max(a+1,b+2)\), so \(K=M-3\). This is exactly one below the sharp straight-shape cap \(M-2\), matching the punctured-rectangle phenomenon.

## Reproducibility and formalization

- `sims/hook_puncture44.py` checks the exact identity for all 155 nonempty parameter pairs \(1\leq a\leq12\), \(0\leq b\leq12\), at \(t=1,\ldots,7\), using direct weak-chain-map counts and integer arithmetic. This is corroboration, not the all-parameter proof.
- `sims/HookPuncture44.lean` kernel-checks the shift-list length, the uniform cap bound, the equality of the cap with height minus one, and the rising-word concatenation identity. Its coefficient is abstracted as a natural number; the chain-count/binomial identity and order-polynomial reciprocity remain in the written proof. The two printed declarations use only standard Lean axioms (propext and Quot.sound); no sorry or custom axiom.

This settles the complete hook subfamily of the one-minimum-deletion problem. It does not settle general straight shapes with a deleted minimum, nor the general repaired skew bound.
