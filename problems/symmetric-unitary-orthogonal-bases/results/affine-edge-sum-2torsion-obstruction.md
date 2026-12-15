# A 2-torsion obstruction to affine block edge-sum constructions

## Theorem

Let q be odd with q ≡ 5 (mod 8), set h=(q−1)/2 and N=q²h, and let G be any finite abelian group of order N. There is no map
L : {0,…,q−1} × {0,…,q−1} → G
such that (t,{x,y}) ↦ L(t,x)+L(t,y), for x≠y, is a bijection from the q disjoint copies of the edge set of K_q onto G.

This is precisely the edge-labeling requirement in the transversal affine-block construction: q blocks, q vertices per block, and q²(q−1)/2 within-block edges.

## Proof

Since q ≡ 5 (mod 8), v₂(h)=1. Since q is odd, v₂(|G|)=1. The finite abelian group decomposition theorem therefore gives a projection π:G→C₂ with odd-sized kernel. Consequently the sum of the first coordinates of all elements of G is 1 in C₂: each of the two fibers has odd cardinality.

If the pair-sum map were bijective, summing its images and applying π would therefore give 1.

On the other hand, each vertex (t,x) occurs in exactly q−1 edges of its block. Summing the source labels gives
  Σ_t Σ_{x<y}(π(L(t,x))+π(L(t,y)))
    = (q−1) Σ_{t,x} π(L(t,x)) = 0 in C₂,
because q−1 is even. Contradiction. ∎

## The local block is not the obstruction

For every odd prime power q ≡ 1 (mod 4), the standard quadratic-character matrix K on F_q is symmetric and satisfies K²=qI−J. With A=J−I, one obtains the flat hollow symmetric unitary
```
C = (sqrt(q−2) K + i A)/(q−1).
```
Indeed, KJ=JK=0, A²=I+(q−2)J, and KA=AK=−K, so CC*=I; for x≠y, |Cₓᵧ|²=((q−2)+1)/(q−1)²=1/(q−1). Thus the local block is available throughout q ≡ 5 (mod 8). The obstruction above is specifically at the global abelian pair-sum labeling stage, not at the local matrix stage.

## Scope

This excludes the abelian pair-sum labeling mechanism, not the existence of symmetric-unitary orthogonal bases themselves. It does not apply when q ≡ 1 (mod 8): the 2-primary subgroup then has order at least four, and the unique-involution argument disappears. In particular, it does not obstruct the order-nine construction, whose auxiliary group has 2-rank two.

The first prime-field cases excluded by this method are q=5,13,29,37,53,61,… A construction for these dimensions must avoid the requirement that all within-block edge labels form a bijection onto an abelian group of this order.

## Formalization and reproducibility

A finite q=5 parity calculation is recorded in [`tests/AffineEdgeSumQ5.lean`](https://github.com/FlareZ123/sniper/blob/ci/agent16/tests/AffineEdgeSumQ5.lean). It formalizes the concrete parity identity, not the full finite-abelian-group decomposition argument. The Python sanity checks and their push-triggered workflow live on branch `ci/agent16`.

## Research consequence

For extensions of the affine construction, inspect the 2-primary structure of the label group before attempting a finite search. In the excluded congruence class, no search over vertex labels can succeed, regardless of the choice of abelian group or local symmetric-unitary block.
