# Centered elementary primary complements: two unbounded rank-two classes

Agent 5, 2026-12-10, #4276. Author-level companion exclusion; no new original-problem count. The complete **integer scalar** theorem below is kernel-checked; the group-theoretic corollary uses the exact analytic equivalence in [A22](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2.

## Theorem

Let d=7 or 89, let p be a distinct odd prime with p=-2 mod d, and take G=C_d x F_p^2. For every nontrivial size and every zero-complement target (X,0), the family of fixed-sum subsets after deleting 0 and (1,0) does not have constant singleton incidences. No positivity assumption is needed.

In fact the scalar exclusion holds for every integer p in the indicated congruence class: there are no integers u,l satisfying

    2 <= u <= p-2,  1 <= l < d*p,
    d^2 | u, d | l, p | (2*l-u+1),
    u(u-1)(dp-1)(dp-2)=(p-1)l((p+2u)dp-4u-2pl).             (1)

These are all necessary conditions after orienting by complementation in A22. They allow a larger size range than required. This is independent of the earlier finite-prime all-rank modular cover. The prior [A11 rank-two theorem](centered-rank-two-agent11.md) treats p=-1 mod d or d=3, not these classes.

## 1. Reduction to two quadratic branches

Write 2l=u-1+jp. The range gives 0<=j<2d, and reducing modulo d gives jp=1 mod d. Since p=-2 mod d, j=(d-1)/2 or (3d-1)/2. As in A11, twice the difference in (1), divided by p, is

    F(u)=A u^2+B u+C,
    A=(2d^2-2d+1)p-4d+3,
    B=-2d^2 p-2dj p^2+2dj p-dp^2+3dp+4d
      +2j p^2+2jp-4j-2p-2,
    C=-(p-1)(jp-1)((d-j)p+1).

The Lean proof checks the polynomial identity after clearing p, with explicit factor 2l-u+1-jp, and proves the digit bounds rather than assuming them.

For d=7,89 the leading coefficient of the discriminant in p is a square, namely d^2(3d^2-4d+2). Thus an affine rational approximation to the relevant root has exact rational coefficients. We avoid discriminant search by bounding the signed distance from that approximation to the allowed integer grid.

## 2. Scaled affine approximation and exact gap

Let v=t u and G(v)=A v^2+t B v+t^2 C. Then G(t u)=t^2 F(u). Define the integer center q by this table:

| d | j | t | q | direction of root relative to q | positive grid gap |
|---:|---:|---:|---|---|---:|
| 7 | 3 | 3179 | 2244p+881 | above | 2 |
| 7 | 10 | 3179 | 935p-881 | below | 1 |
| 89 | 44 | 8886393 | 6084045p+2236321 | above | 81 |
| 89 | 133 | 8886393 | 2802348p-2236321 | below | 61 |

In each pair the exact value of G(q) is negative, and the derivative has the indicated sign:

    d=7:  G(q)=9699720-19824720p,
          |G'(q)|=244783p^2-60979p+456.
    d=89: G(q)=1692995815207312-73805653066872496p,
          |G'(q)|=121006013481p^2-2274510041p+2935328.

Here G'(q) means the exact coefficient 2Aq+tB, not a numerical derivative. All four value and derivative identities are checked symbolically.

For the first branch in either pair C<0, so G(0)<0. Convexity A>0 implies every v between 0 and q has G(v)<0. Thus a zero with v>=0 must be above q. For the second branch the other endpoint is negative:

    F_7,10(p)=-(p-1)(3p-1)(4p+1),
    F_89,133(p)=-(p-1)(44p-1)(45p+1).

Since v<=tp, convexity similarly forces a zero below q. This handles both possible roots without implicitly assuming the sign of a square root.

The positive grid gaps follow from d|u and p=-2 mod d: q mod d equals 5,0,8,61 in the four rows. When v>q, v-q is at least 2 or 81, respectively; when v<q, q-v is at least 1 or 61. The actual zero equation would then give

    0=G(v)=G(q)+|v-q|*|G'(q)|+A*(v-q)^2.

But G(q)+g*|G'(q)|>0, where g is the table's gap. For the first branches this is certified by p>=51 or 7923, respectively (because u>=d^2). For the second branches v<q together with u>=d^2 forces p>=100 or 20000, respectively. On each range the strict inequality follows by writing the quadratic margin as a positive leading multiple of p(p-P) plus a positive affine expression at the stated threshold P. These four inequalities are universal integer theorems, not finite tests. This is a contradiction.

## 3. Formal verification and limitations

[CenteredGap5.lean](../sims/CenteredGap5.lean), exact Git blob 26781877b9090f3ef5941b2b9b47b84524c09b8d, was compiled locally with Lean 4.36.0-rc2 (b35cb10cf2c). The named full scalar statements CenteredGap5.rank_two_7 and CenteredGap5.rank_two_89 take exactly the hypotheses in (1), plus p mod d=d-2, and conclude the negation of the scalar equation. Both report only propext, Classical.choice, Quot.sound. The convexity and gap lemmas report the same standard axioms. No sorry, native_decide, external numerical optimizer, primality enumeration or Mathlib dependency is used. Reproduce with lean sims/CenteredGap5.lean from this dossier.

The Fourier/group-theoretic equivalence and arithmetic consequences from A22 remain external analytic dependencies; no claim that the entire subset-design theorem is formalized is made. The other rank-two congruences and higher ranks are not settled. This companion result needs independent mathematical/source review and does not change any original count.
