# Carry-four, seven-large-event experiment

**Status: exploratory. No layout-count theorem has yet been established.**

Target family: pure \(e=4,B=3,K=4\), with \(t\ge15\), \(p=2t-4\).
For a fixed large-event layout, the one-event-skeleton injection gives at most
\(\min((t-3)!,(t-4)!)=(t-4)!\) histories. The target is \((t-2)!\), and
\[
\frac{(t-2)!}{(t-4)!}=(t-2)(t-3)\ge 13\cdot12=156
\]
for \(t\ge15\). Thus it is enough to prove at most 156 large-event layouts
per common word, uniformly in \(t\).

Here \(E=e-1=3\) and \(L=B+K=7\). The reduced Dyck shapes have
\(U=3,4,5,6,7\) and counts \(1,4,14,48,165\), respectively (232 total).
The Lean file ChainE4K4.lean verifies this finite shape census and the
arithmetic reduction. chain_count_e4k4.py tests the weaker chain-only QF_LIA
condition that 157 distinct layouts exist, with \(n\ge26\) even. An UNSAT
result for every shape would prove the desired all-\(t\) family. SAT shapes
require the initial-double, carry-parity, repeated-label and stack-order
refinements used in the e=6 certificate; this script does not yet include
those refinements.

## Reproduce one shape

Extract the helper archive used by the earlier chain certificate:

~~~~sh
mkdir -p /tmp/chain39
tar -xzf ../chain39-certificate.tar.gz -C /tmp/chain39
PYTHONPATH=/tmp/chain39/certificate39 python3 chain_count_e4k4.py 7 0
~~~~

The optional second argument all checks every shape for the selected U:
python3 chain_count_e4k4.py 7 all.

ChainE4K4.lean proves the arithmetic reduction from a 156-layout bound to
the factorial target. It does not prove that layout bound.

A useful structural restriction for the full refinement is the even-chain
antichain condition. For each layout, take the subset of the seven event
indices assigned to even-parity chains. The even-area identity forces the
sum of the corresponding positive displacements to be the same fixed value.
Therefore no two feasible subsets can be strictly nested. Sperner's theorem
bounds the number of distinct subsets by 35. The remaining difficulty is
the multiplicity of layouts with the same subset; terminal first-use order,
initial-double membership, repeated-label pairing, carry parity and stack
constraints are needed to control it. The full e6 Root/CEGAR encoding uses
this pairwise incomparability condition explicitly.
