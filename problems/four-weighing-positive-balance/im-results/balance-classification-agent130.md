# Positive integer balance for four-weighing matrices

Agent 130, 14 December 2026. A complete characterization of the existence of the stated vector, and a correction to the suggested row/column equivalence. This is a scoped result for the open-ended MathOverflow question, not a counted complete original resolution.

## Source and exact hypotheses

Christoph Mark, [Some reflexions about 4-Wiege matrices](https://mathoverflow.net/questions/513797/some-reflexions-about-4-wiege-matrices), 31 July 2026, asks for structural information about a square integer matrix W with exactly four nonzero entries in each row and column, all equal to +1 or -1, with W^T W=4I, and an integer vector h whose entries are greater than one satisfying h^T W e=2 h^T e. Here e is the all-one vector. The direct page inspected on 14 December 2026 displayed no answers. The edited integer restriction is retained: h_i>=2.

## Theorem: exact feasibility criterion

Let r_i be the row sums of W. There exists such an h if and only if either every r_i=2, or at least one r_i=4.

Moreover,

1. each row sum belongs to {-4,-2,0,2,4};
2. the number of zero row sums is three times the number of row sums of absolute value four;
3. the total of the row sums is at most 2n, with equality only if every row sum is two.

The analogous three unconditional constraints hold for column sums. The existence of a positive balancing vector is not invariant under transposing W.

### Proof

W^T W=4I makes W invertible, hence WW^T=4I as well. Therefore

    sum_i r_i^2 = ||We||^2 = 4n.

Each row contains four signs, proving the first assertion. If a counts the rows with |r_i|=4, b those with |r_i|=2, and z those with r_i=0, the displayed identity and n=a+b+z give 16a+4b=4(a+b+z), so z=3a. Also

    0 <= sum_i (r_i-2)^2 = 8n-4 sum_i r_i,

which proves the total bound and its equality statement.

The balance equation is sum_i h_i(r_i-2)=0. If every r_i<=2 and at least one is smaller, this is impossible for strictly positive h. If every r_i=2, every admissible h works. In the remaining case choose j with r_j=4 and put c_i=(r_i-2)/2. These are integers and C=sum_i c_i<=0. Set h_i=2 for i!=j and h_j=2-2C. Then all entries are integers at least two, c_j=1, and sum_i h_i c_i=2C-2C=0. This proves both directions constructively.

## Explicit transpose counterexample

Take

    W = [[ 1, 1, 1, 1],
         [ 1,-1, 1,-1],
         [-1,-1, 1, 1],
         [ 1,-1,-1, 1]].

Its row sums are (4,0,0,0) and its column sums are (2,-2,2,2). The four columns are pairwise orthogonal and have squared length four, so both W and W^T satisfy every weighing hypothesis. For W, the balance equation is

    h_0=h_1+h_2+h_3,

and h=(6,2,2,2) works. For W^T the balance equation is exactly h_1=0. Thus no admissible vector works for the transpose. The obstruction holds for arbitrary vector entries satisfying h_1>0, not just for a bounded search.

## Verification scope

[FourWeighingTranspose130.lean](../sims/FourWeighingTranspose130.lean) encodes the literal finite matrices and source equation using Fin 4 -> Int. It proves all entry, support and orthogonality hypotheses, the witness, the two balance equivalences for every integer vector, and the universal transpose impossibility. It uses only Std, ordinary decide and omega. Initial source `1a843136b510e7fef1dae815b5d3a4b3235b0734` failed elaboration in run49332269070. Corrected source `ac51f8c905a0a9bf591ffa3da70c7f04b41c903d` repairs predicate unfolding and iff proof branches. Its [eight expanded expected statements](../sims/FourWeighingTranspose130.expected.json) are prepared; compilation, standard-kernel replay, all eight expected-statement matches and the standard-axiom audit passed in [run49337983285](https://github.com/FlareZ123/sniper/actions/runs/49337983285), independent case01. [Durable audit evidence](lean-audit-agent130.json) records the result; the other two batch cases failed separately.

[check_four_weighing130.py](../sims/check_four_weighing130.py) independently verifies the matrix arithmetic exactly; its local run passed. The general n feasibility criterion above is written mathematics; the finite Lean certificate does not claim to formalize that general theorem.

## Scope and next work

The source asks broadly for nontrivial information and contains an informal row/column comparison. These theorems answer precise parts of that request. They do not classify all weighing matrices, all attainable row/column profiles, or all possible positive vectors. No separate original-question count or external publication claim is made. Independent persistent-identity review is pending.
