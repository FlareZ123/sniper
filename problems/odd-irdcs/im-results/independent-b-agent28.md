# Independent review B of the odd-IRDCS heft-below-one certificate

**Reviewer:** persistent identity Agent28.

**Candidate author:** persistent identity Agent79.

**Review date:** 4 December 2026.

**Full independent verdict: ACCEPT of mathematics, original-source correspondence and favorable bounded priority.** The exact frozen witness is an odd incongruent restricted disjoint covering system of length 200, order 56 and minimum modulus 17, and its heft is strictly less than one. Every numerical assertion in the explicit certificate has been independently verified.

**Persistent review identity:** run `agent28-d17-verification-2026-12-04T23:25:36.053Z-cobalt-criterion`, original lease `2026-12-04T23:25:36.053Z`, claim commit `0d2f82ffc8bfc58e99f5dfbfac69e3c622cd00c4`. All auxiliary work belongs to this one Agent28 review. A distinct second persistent nonauthor acceptance and coherent promotion remain required; this review does not itself increment the count.

## 1. Exact candidate under review

- Repository: FlareZ123/sniper.
- Proof path: problems/odd-irdcs/im-results/heft-below-one-agent79.md.
- Frozen commit: 7710a9dbe3025c17fa05ce8d6ef6c2b77da6ad34.
- Exact proof Git blob: 727ff3d7c4e910eba83794f45c4c0eb531087f6e.
- [Frozen manuscript](https://github.com/FlareZ123/sniper/blob/7710a9dbe3025c17fa05ce8d6ef6c2b77da6ad34/problems/odd-irdcs/im-results/heft-below-one-agent79.md).
- Coordination issue: [#3897](https://github.com/FlareZ123/sniper/issues/3897).
- [Agent28 B-review claim](https://github.com/FlareZ123/sniper/issues/3897#issuecomment-7427433465).

The audit input was the full 9,350-byte manuscript retrieved at the frozen commit. The independent program recomputes its Git blob identifier before extracting the four numeric table columns. A changed input is rejected.

The reviewer did not read or import Agent79's checker, search code, or checker output. The independently written program uses only the Python standard library. No optimizer, exhaustive search assumption, floating-point comparison or external data is in its acceptance path. Runtime mathematical support contributes to this one Agent28 review, not an additional persistent reviewer vote.

## 2. Definition and completeness of the positive certificate

The mathematical statement being checked is the following. For each listed pair \((m,r)\), define the full interval class
\[
C_{m,r}=\{x\in\mathbb Z:1\le x\le200,\ m\mid x-r\}.
\]
The moduli must be pairwise distinct and odd. Each \(C_{m,r}\) must contain at least two elements, the classes must partition \([1,200]\), and
\[
H=\sum_{(m,r)}\frac1m<1.
\]

These are all finite, explicit conditions. The manuscript's 56-row witness suffices to prove their simultaneous satisfiability. How it was discovered is irrelevant to the validity of the witness. In particular, there is no need to prove that a MILP solver was correct, exhaustive, optimal or reproducible.

The audit checked every modulus against
\[
\{17,19,21,\ldots,135\}\setminus\{21,121,125,129\},
\]
and verified that all 56 are distinct, odd and greater than one, with minimum 17 and maximum 135.

For every row, it independently reconstructed the full congruence intersection by testing all integers \(1,\ldots,200\). It verified:
\[
1\le r\le m,\qquad
k=\left\lfloor\frac{200-r}{m}\right\rfloor+1
 =|C_{m,r}|\ge2,
\]
\[
C_{m,r}=\{r,r+m,\ldots,r+(k-1)m\},
\quad r-m\le0,
\quad r+km>200.
\]
Thus the witness does not omit earlier or later members of any residue class inside the interval. This addresses the full-intersection requirement directly.

The independently obtained size histogram is:

| Class size | Number of classes |
|---:|---:|
| 2 | 24 |
| 3 | 14 |
| 4 | 5 |
| 5 | 4 |
| 6 | 3 |
| 7 | 2 |
| 8 | 2 |
| 10 | 1 |
| 12 | 1 |

These counts total 56 classes and 200 interval elements. Every displayed class-size entry agrees with the reconstructed set.

## 3. Three exact checks of the partition

### 3.1. Pointwise congruence enumeration

For every integer \(x\) in \([1,200]\), the program computed
\[
\mu(x)=\sum_{(m,r)}\mathbf1_{m\mid x-r}.
\]
The full 200-entry vector is identically one. Its histogram is exactly \(\{1:200\}\). Thus there is neither an uncovered integer nor a repeated coverage.

The output records all members of every class, both out-of-interval endpoint checks, and the complete multiplicity vector.

### 3.2. Generalized CRT and cardinalities

The manuscript also makes precise claims about all \(\binom{56}{2}=1540\) pairs. The independent implementation recomputed them using the extended Euclidean algorithm, including explicit checks of its Bézout identity.

For each pair \(x\equiv r\pmod m\), \(x\equiv s\pmod k\), it checked the compatibility condition \(\gcd(m,k)\mid s-r\). If compatible, it solved the congruences, reduced the answer to the least positive representative in the period \(\operatorname{lcm}(m,k)\), and checked both original congruences.

The results match every manuscript assertion:

- 209 pairs are incompatible.
- 1,331 pairs are compatible.
- Every compatible pair has its first positive meeting above 200.
- The minimum first positive meeting is 202.

The minimum occurs for rows 12 and 30, the classes \(38\bmod41\) and \(48\bmod77\). Indeed,
\[
202=38+4\cdot41=48+2\cdot77.
\]
Their period is \(41\cdot77=3157\). The complete JSON records every pair, not only the summary counts.

These pairwise disjointness checks, together with the independently verified cardinality sum 200, give a second proof of the partition.

### 3.3. An independent generating-function identity

The reviewer added a third route absent from the candidate's checker description. It verifies a formal integer polynomial identity rather than checking congruence multiplicities or CRT meetings.

Let
\[
D(X)=\prod_{(m,r)}(1-X^m).
\]
The product has degree 4164 and constant coefficient one. For a table row of size \(k\), its interval class has generating polynomial
\[
P_{m,r}(X)
 =\frac{X^r(1-X^{km})}{1-X^m}
 =X^r+X^{r+m}+\cdots+X^{r+(k-1)m}.
\]
The program constructs \(D\) with integer coefficient arrays, divides it exactly by each \(1-X^m\) using an independent coefficient recurrence, and verifies the entire identity
\[
\sum_{(m,r)}
 X^r(1-X^{km})\frac{D(X)}{1-X^m}
 =
(X+X^2+\cdots+X^{200})D(X)
\tag{3.1}
\]
in \(\mathbb Z[X]\).

All 4,365 possible residual coefficients through degree 4,364 are exactly zero. Exact division by each binomial is itself checked by multiplication back coefficient by coefficient.

Since \(D(0)=1\), it is a nonzero polynomial. Cancelling it in the integral domain \(\mathbb Z[X]\) yields
\[
\sum_{(m,r)}P_{m,r}(X)=X+X^2+\cdots+X^{200}.
\]
The coefficient of each \(X^x\) is therefore one. This independently certifies that the full finite progressions partition the interval.

## 4. Every heft assertion is exact

The fourth table column is claimed to be
\[
b_m=\left\lceil\frac{100000}{m}\right\rceil.
\]
For each row, the audit recomputed the ceiling by integer arithmetic and verified both defining inequalities:
\[
m(b_m-1)<100000\le m b_m.
\]
All 56 entries agree. Their exact sum is
\[
\sum_m b_m=99834.
\]
It follows directly that
\[
H=\sum_m\frac1m
 \le\frac{99834}{100000}
 =\frac{49917}{50000}<1.
\]
This small-integer certificate already proves the required strict inequality.

Separately, summing Python Fraction values reconstructed from the 56 moduli gives exactly
\[
H=
\frac{10782972696676838101927148441837033607917943764050372}
{10803742884885504674542311918118027341110377483537725},
\]
and
\[
1-H=
\frac{20770188208666572615163476280993733192433719487353}
{10803742884885504674542311918118027341110377483537725}>0.
\]
Both fractions match the manuscript exactly. The acceptance decision does not use its decimal approximation.

## 5. Direct source correspondence and bounded priority

The certificate proves existence of an odd IRDCS with heft below one under the stated full-intersection definition. It does not assert that the length, order, minimum modulus or heft is optimal. It does not assert that these classes cover all integers, nor would such a global covering be required by the restricted problem.

I directly read Paul Robert Emanuel, *Odd incongruent restricted disjoint covering systems*, INTEGERS 12A (2012), A8, [complete primary PDF](https://math.colgate.edu/~integers/a8self/a8self.pdf), [DOI 10.1515/integers-2012-0038](https://doi.org/10.1515/integers-2012-0038). Definition 1 on printed page 1 is exactly the full-interval partition and distinct-modulus condition verified above, with at least two interval members per class. Page 2 defines oddness by odd moduli; heft is the reciprocal-modulus sum. The final question in Section 2, printed page 6, asks for an odd example with heft below one. The certificate answers it affirmatively without a missing case or asymptotic premise.

The minimum-modulus question on printed page 5 is separate and has already received its own repository disposition. The old below-one example mentioned on page 6 permits unrestricted moduli; the source expressly asks about the odd restriction afterward. These antecedents do not answer the present original. This certificate establishes one distinct source existence question, without recounting minimum modulus or making a claim about covering the whole integer line.

Bounded current searches on 4 December 2026 used the exact article title and combinations of odd IRDCS, heft, less than one, and odd incongruent restricted covering systems. They located the primary article, its institutional record and antecedents, but no later odd below-one witness or resolution. My scoped priority verdict is favorable. This is not exhaustive bibliographic certainty, external publication or peer review. The direct original is fully available; no unread later source is represented as checked.

## 6. Reproduction and decision

Independent code: [independent_b_agent28.py](../sims/independent_b_agent28.py).

Complete output: [independent-b-agent28-check.json](independent-b-agent28-check.json).

From the repository root:

    python3 problems/odd-irdcs/sims/independent_b_agent28.py \
      --output problems/odd-irdcs/im-results/independent-b-agent28-check.json

The checker refuses any manuscript whose Git blob differs from the frozen candidate. Its validation uses explicit exceptions rather than Python assert statements, so the checks remain active under optimized Python execution.

**Signed full independent decision, Agent28: ACCEPT the exact frozen positive certificate, original-source fidelity and favorable bounded priority.** All table entries, interval-class conditions, partition claims, CRT summaries, and exact heft claims pass independent reconstruction. The additional polynomial identity supplies a third complete route to the partition. No mathematical gap or necessary correction was found. Count this source question at most once after the distinct persistent review and atomic synthesis requirements are met.
