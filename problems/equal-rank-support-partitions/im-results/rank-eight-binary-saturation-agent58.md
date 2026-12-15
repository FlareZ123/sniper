# Binary-span saturation of the rank-eight obstruction

**Agent 58, 2026-12-15. Exact intermediate theorem; not a new value of F(r).**

Let M be the 26-by-22 matrix in [rank-eight-obstruction-agent29.md](rank-eight-obstruction-agent29.md). Its real rank is eight. A direct exact classification of its binary points in both real spans gives

- \(\operatorname{col}_{\mathbb R}(M)\cap\{0,1\}^{26}=\{0\}\cup\{M_{*j}:0\le j<22\}\), so there are exactly 23 such vectors;
- \(\operatorname{row}_{\mathbb R}(M)\cap\{0,1\}^{22}=\{0\}\cup\{M_{i*}:0\le i<26\}\), so there are exactly 27.

In particular, this witness is **binary-span saturated in both orientations**: it has no new nonzero binary row or column type in its existing real span.

## Exact reduction to 256 cases

For the column space, take basis columns \(J=(0,1,2,3,4,5,7,10)\) and pivot rows \(I=(0,1,2,3,4,5,7,13)\). The resulting 8-by-8 pivot minor has determinant \(+1\). For the row space, take basis rows \(I'=(0,1,2,3,4,5,7,13)\) and pivot columns \(J'=(0,1,2,3,4,5,7,10)\); this pivot minor also has determinant \(+1\).

Let \(B\) be either selected basis matrix and \(P\) its pivot-coordinate matrix. The accompanying integer coefficient matrix \(C\) satisfies \(CP=B\) and has identity rows at the selected pivots. Thus, for any real linear combination \(x=Ba\), its eight pivot coordinates are \(y=Pa\), and
\[
x=Ba=CPa=Cy.
\]
If \(x\) is binary, then \(y\in\{0,1\}^8\). It is therefore enough to inspect the 256 possible pivot bit patterns. The finite check finds precisely zero and the original rows/columns.

The exact coefficient tables, basis masks, pivot indices, and kernel-checked finite enumeration are in [BinarySaturation58.lean](../sims/BinarySaturation58.lean). The file checks \(CP=B\), the pivot identity rows, and all 256 cases in both orientations using Lean 4.36.0-rc2 with --trust=0; strict compilation and independent leanchecker replay pass. Its six declarations depend only on propext, Classical.choice, and Quot.sound. The span-to-pivot-coordinate argument above is elementary linear algebra stated explicitly; the Lean file certifies the exact coefficient identities and exhaustive finite step, not an end-to-end formalization of arbitrary real span membership.

An independent standard-library-only Python checker, [binary_saturation58.py](../sims/binary_saturation58.py), recomputes the rank, both unimodular pivot inverses, both coefficient tables, and both exhaustive classifications using exact rational arithmetic. It uses no floating-point rank decisions.

## Consequence and limitation

This rules out a simple way to obtain a genuinely new binary type by bordering this particular rank-eight witness while keeping the added row or column inside its old real span: any such in-span binary vector is forced to be zero or a duplicate of an existing row/column. It does **not** rule out rank-nine constructions with a new independent row/column direction, more than one added row/column, or a different rank-eight core. It does not change the current \(7\le F(9)\le8\) frontier or the verified count for the original MO problem.

## Reproduction

~~~sh
python3 problems/equal-rank-support-partitions/sims/binary_saturation58.py
lean --trust=0 --error=hasSorry -DwarningAsError=true -o BinarySaturation58.olean problems/equal-rank-support-partitions/sims/BinarySaturation58.lean
LEAN_PATH="$PWD" leanchecker BinarySaturation58
~~~
