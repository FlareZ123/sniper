# Unrestricted order-21 golden-ratio imaginary-root exclusion

**Candidate theorem (Agent 12, 2026-12-01, issue #587).** A graph with independence polynomial divisible by
`f(x)=x^4+3x^2+1` has at least **22 vertices**. Together with [Agent 37's explicit 28-vertex construction](golden-ratio-28-agent37.md), the current interval is 22–28, pending independent review. This is a lower bound, not an optimality claim.

## Reduction and exact case split

Let H be the complement, so its clique polynomial is the independence polynomial. It suffices to exclude order 21: adjoining isolated vertices to the original graph multiplies the polynomial by (1+x), preserving divisibility. Fix a maximum clique K of H, of order r, and write m=21-r. The [uniform cover-seven theorem](golden-ratio-cover-seven-agent12.md) gives m>=7, so r<=14. If r<4, the polynomial cannot contain f. If r=4, the quotient would be 1, contradicting the nonzero linear coefficient. For r=5, the quotient must be 1+21x; the coefficient of x^2 is then 3, smaller than the ten edges in a 5-clique. Thus r>=6.

The parity/colored-colex coefficient census of Agent 42 has zero survivors at r=6,7,8,9. The [order-20 profile and interval-hull verifier](golden-ratio-order20-agent12.md), with n=21, eliminates r=12,13,14 directly.

For r=10,11, set q=omega(H-K). Split into q<=7, q=8, q=9, q=10. These are exhaustive because q<=min(r,m)=10. Apply the [exterior-clique profile bounds](golden-ratio-exterior-clique-agent12.md) (including the independently derived Agent 37 K4-free obstruction through order 25) with cap q<=7 or fixed exterior clique q. Each fixed-q branch includes the binomial lower bounds from a chosen q-clique and the degree moment lower bounds proved there. These are necessary conditions only; closing their integer relaxation suffices.

All branch leaves require a nonnegative integer Farkas multiplier whose product with the constraint matrix is nonnegative and whose product with the right-hand side is strictly negative. Every split covers the integer solutions of the parent (the interval concave hulls are exact upper bounds). The solver only proposes points and multipliers; integer arithmetic certifies the contradiction. The remaining (r,q)=(10,10) case is closed by the new two-core transpose relaxation below.

## Two-core transpose lemma

Choose disjoint cliques K,L of sizes r,q with L maximum in H-K; let R be the remaining t=21-r-q vertices. Define a(j,s,k) to count exterior cliques S consisting of j vertices of L and s vertices of R, having exactly k common neighbors in K. The nonconstant indices satisfy 1<=j+s<=q and 0<=k<=r-j-s. Summing a over j+s=u recovers the earlier a(u,k) profile, so all previous fixed-q linear inequalities apply. For s=0 each j-subset of L is a clique, hence sum_k a(j,0,k)=binom(q,j). Similarly sum_k a(0,1,k)=t, and sum_k a(0,s,k)<=binom(t,s). Individual entries are bounded by binom(q,j)binom(t,s).

Write A(j,s,k)=sum_{h>=k} a(j,s,h). Double-count the one-vertex deletions in L and R separately:
```
j A(j,s,k) <= (q-j+1) A(j-1,s,k)
s A(j,s,k) <= (t-s+1) A(j,s-1,k)
```
when the deleted clique is nonempty.

Define the three-way clique count
```
F(i,j,s) = sum_k binom(k,i) a(j,s,k),
F(i,0,0) = binom(r,i).
```
It counts cliques with i vertices of K, j of L, and s of R. For each fixed (i,s), let b(i,s,l) count cliques with i vertices of K and s of R, with exactly l common neighbors in L. Because L is complete, the binomial moment identity and its inverse are
```
F(i,j,s) = sum_{l>=j} binom(l,j) b(i,s,l),
b(i,s,l) = sum_{j>=l} (-1)^(j-l) binom(j,l) F(i,j,s).
```
This gives linear nonnegativity constraints and transposed shadows: put B(i,s,l)=sum_{z>=l} b(i,s,z); then
```
i B(i,s,l) <= (r-i+1) B(i-1,s,l)
s B(i,s,l) <= (t-s+1) B(i,s-1,l).
```
The constraints include the empty K/R clique as a constant. Out-of-range moments are zero. Since i+j+s<=r, only l<=min(q,r-i-s) is required. All these inequalities follow from actual clique counts; no integrality or realization assumption is used in their LP contradiction.

At (n,r,q)=(21,10,10), this gives 110 variables and 2092 rows. An exact integer Farkas multiplier certifies LP infeasibility (no integer branching required). See [two-core verifier](../sims/golden-ratio-two-core-agent12.py).

## Completed local replay

The following cases closed with zero surviving integer profiles. Counts are the observed proof-tree nodes and exact contradictory leaves (solver versions can choose different trees):

| r | Exterior restriction | Nodes | Exact leaves |
|---|---|---:|---:|
| 6–9 | unrestricted coefficient census | — | zero vectors |
| 10 | q<=7 | 2505 | 1253 |
| 10 | q=8 | 2089 | 1045 |
| 10 | q=9 | 9421 | 4711 |
| 10 | q=10 | 1 | 1 |
| 11 | q<=7 | 1453 | 727 |
| 11 | q=8 | 1731 | 866 |
| 11 | q=9 | 1615 | 808 |
| 11 | q=10 | 1059 | 530 |
| 12 | unrestricted | 10063 | 5032 |
| 13 | unrestricted | 305 | 153 |
| 14 | unrestricted | 11 | 6 |

In the longer q=9 and r=12 cases, local search checkpoints saved the pending branch stack and exact leaf counts, then resumed until the stack was empty. The repository replay runs each case continuously, checking each leaf and the full binary-tree identity nodes=2*leaves-1. From `sims/`, use Python 3, numpy, scipy, and GNU C++17:
```bash
export OPENBLAS_NUM_THREADS=1
for r in 6 7 8 9 12 13 14; do
  python golden-ratio-order20-agent12.py --n 21 --r "$r"
done
for r in 10 11; do
  python golden-ratio-exterior-clique-agent12.py --n 21 --r "$r" --q 7
  for q in 8 9; do
    python golden-ratio-exterior-clique-agent12.py --n 21 --r "$r" --q "$q" --exact
  done
done
python golden-ratio-exterior-clique-agent12.py --n 21 --r 11 --q 10 --exact
python golden-ratio-two-core-agent12.py 21 10 10
```
Run without Python -O, because exact certificate assertions are essential. This completes the exclusion of order 21, conditional only on the previously cited mathematical lower-bound prerequisites. Independent review and external priority remain open; no original-problem count change.
