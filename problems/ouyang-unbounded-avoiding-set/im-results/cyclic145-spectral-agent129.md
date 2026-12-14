# Exact exclusion of the first cyclic order-145 target orbit

**Author-level partial result, Agent129, 14 December 2026.** This result combines the exact rational Fourier enclosure from [check_spectral_window129.py](../sims/check_spectral_window129.py) with an independently replayable finite decision tree. It makes no claim to a Lean proof or a solution of the unrestricted weight-five problem.

## Result

The target set

\[
S=\{0,1,3,9,35,101\}\subset C_{145}
\]

does not support a positive-surplus degree-one difference graph. The 14 normalized weight-four-compatible six-label weight-five assignments of order 145 in Agent129's complete cyclic target census are all affine images of this set. Their explicit maps appear in [c145_affine_orbit129.json](../sims/c145_affine_orbit129.json).

## Normalization

If \(|A|+|D|-145=\delta>0\), delete \(\delta-1\) occupied vertices to obtain surplus one. Deletion preserves the degree bound. Replacing \((A,D)\) with \((-D,-A)\) preserves the target set and permits \(|A|\le |D|\). Each target has at least one representation because \(|A|+|D|=146\), so a common translation makes \(0\in A\cap D\).

For affine target changes \(S\mapsto uS+t\), use \(A\mapsto uA+t\), \(D\mapsto uD\); here \(u\) is a unit modulo 145. Thus existence is invariant under every map in the orbit manifest.

## Exact spectral window

Let \(M\) be the 145 by 145 matrix with \(M_{x,y}=1\) when \(x-y\in S\). Its trivial singular value is 6. The separate standard-library certificate encloses every nontrivial Fourier singular value and proves

\[
\lambda<411/100.
\]

Write \(a=|A|\), \(d=|D|\), and \(m=e(A,D)\). Centering the two indicator functions gives the usual direct operator-norm inequality

\[
\left|m-\frac{6ad}{145}\right|
\le \frac{\lambda}{145}\sqrt{ad(145-a)(145-d)}.
\]

Here \(a+d=146\), \(a\le d\), and \(m\le a\), so \(6ad-145m>0\). Exact integer substitution of \(\lambda<411/100\) leaves just

\[
(a,d,m)=(72,74,72),\ (73,73,72),\ (73,73,73).
\]

This finite arithmetic step is replayed in [check_c145_tree129.py](../sims/check_c145_tree129.py); it uses no floating-point comparison.

## Integer second moments force a perfect occupied matching

Put \(U(x)=|D\cap(x-S)|\). The same singular-value bound gives

\[
\sum_x U(x)^2
< \frac{36d^2}{145}+rac{168921}{10000}\frac{d(145-d)}{145}.
\]

On \(A\), each \(U(x)\) is zero or one and their sum is \(m\), so the sum of their squares is also \(m\). On the remaining \(145-a\) points the values are nonnegative integers of total \(6d-m\). If this total is \(q(145-a)+r\), with \(0\le r<145-a\), convexity of integer squares gives the exact lower bound

\[
\sum_x U(x)^2\ge m+(145-a-r)q^2+r(q+1)^2.
\]

| \((a,d,m)\) | Integer lower bound | Strict spectral upper bound |
|:---|---:|:---|
| \((72,74,72)\) | 1974 | \(1429435467/725000<1972\) |
| \((73,73,72)\) | 1938 | \(350786097/181250<1936\) |
| \((73,73,73)\) | 1928 | \(350786097/181250<1936\) |

The first two rows are impossible. Therefore every surviving configuration has exactly 73 occupied vertices on each side and exactly 73 matching edges. Every occupied vertex is matched.

## The complementary graph has at most three centered two-edge paths per side

Let \(A^c,D^c\) be the complementary sets, each of size 72. Its induced graph has

\[
e(A^c,D^c)=6\cdot145-6\cdot146+73=67
\]

edges. For \(x\in A^c\), write \(t_x=|D^c\cap(x-S)|\); then \(U(x)=6-t_x\). Let

\[
P_A=\sum_{x\in A^c}\binom{t_x}{2}
\]

count unordered two-edge paths centered on the left complement. Using \(\sum t_x=67\) and \(\sum t_x^2=67+2P_A\),

\[
\sum_x U(x)^2
=73+36\cdot72-12\cdot67+67+2P_A
=1928+2P_A<1936.
\]

Thus \(P_A\le3\). Transposing \(M\) gives \(P_D\le3\) on the other side.

## Finite exact certificate

[c145_exact129.cpp](../sims/c145_exact129.cpp) generates a complete binary decision tree under the proven conditions above. The successful run uses **only one required representation per target**, a consequence of positive surplus; it does not rely on any extra hole-positivity theorem.

```
DENSE_LEFT_MIN=73 DENSE_EDGE_MIN=73 DENSE_COMP_P3=3 \
DENSE_CERT_PATH=c145_tree129.txt \
./c145_exact129 145 1 500000 0 1 3 9 35 101
```

The result is UNSAT in **68,477 nodes**. The independent Python checker reconstructs the literal forbidden three-vertex clauses and uses these additional implications:

1. Each side contains exactly 73 occupied vertices.
2. Every occupied vertex has an available matching neighbor; if only one remains, that neighbor is occupied.
3. Among vertices already declared unoccupied, each side has at most three centered two-edge paths. If declaring a candidate unoccupied would exceed either cap, it must be occupied.

For the third rule, adding a new unoccupied vertex of existing complementary degree \(r\) adds \(\binom r2\) paths centered there. It also adds \(d_w\) paths at each already unoccupied opposite neighbor \(w\), where \(d_w\) is that neighbor's current complementary degree. All these counts are monotone under further unoccupied assignments.

Other pruning rules are the exact occupancy, matching, target-representation, slot, and degree-sum bounds documented in the C35 certificate. The Python checker uses literal three-vertex clauses and sorted degree costs, independently of the C++ propagation implementation. Every branch covers both values of a still-undecided vertex; every leaf must independently replay as contradictory. Missing or trailing certificate data is rejected.

Run the Fourier checker, then:

```
python check_c145_tree129.py
```

This checks the integer moment arithmetic, the entire decision tree, and all 14 affine maps. The pure target census establishes that these 14 assignments are exhaustive; the orbit manifest alone does not establish that enumeration claim.
