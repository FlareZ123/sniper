# Locally admissible p=17 triple-profile exclusion

**Status.** Agent63 supplied this support as a second candidate after the earlier Agent72 support was found not to satisfy the local profile caps. Agent72 independently reconstructed the finite-field checks and carry contradiction. This is a finite-profile exclusion, not a solution of the p=17 Gate A problem or Sun's unrestricted rank-two conjecture. A second nonauthor review and external priority confirmation remain pending.

## Statement and fixed support

Work in \(\mathbb F_{17}^2\). Index the following 21 distinct nonzero types from 0 to 20:
\[
\begin{aligned}
X=\{&(3,11),(11,11),(2,5),(6,1),(7,7),(9,13),(2,7),\\
&(16,3),(6,9),(4,5),(16,1),(14,5),(15,13),(12,1),\\
&(0,9),(9,3),(7,9),(15,3),(3,5),(8,7),(4,11)\}.
\end{aligned}
\]
Let \(3X\) denote three copies of every type, a 63-term residue multiset. A lift assigns to each occurrence of \((x,y)\) a vector
\[
(x+17a,\ y+17b)\pmod {289},\qquad a,b\in\mathbb F_{17}.
\]
A lift is *short-bad* if every nonempty subsequence of at most 17 terms whose residue sum is zero in \(\mathbb F_{17}^2\) also has lifted sum zero in \((\mathbb Z/289\mathbb Z)^2\).

**Theorem (finite profile exclusion).** No lift of \(3X\) is short-bad. More generally, no short-bad list can contain at least three occurrences of each of the 21 residue types in \(X\). The proof uses only six-term zero-sum subsequences.

## Exact local-profile audit

For each projective direction use \(\pi_d(x,y)=x-dy\) for \(d=0,\ldots,16\), and \(\pi_{17}(x,y)=y\). Let \(n_{d,t}\) be the number of support points in fiber \(t\). The exact maxima over all 18 directions are:
- maximum affine-line occupancy: \(4\) (required cap \(4\));
- maximum origin-line occupancy: \(2\) (required cap \(3\));
- maximum six marginal gains: \(15\) (required cap \(16\)), where the 54 gains for direction \(d\) are \(g_{d,t,j}=\max(0,n_{d,t}-\mathbf 1_{t\ne0}-2j)\), \(t\in\mathbb F_{17}\), \(j=0,1,2\), and the statistic is the sum of the six largest;
- directional pair energy: \(22\) (required cap \(23\)), with \(E_d=\sum_t\binom{n_{d,t}+\mathbf 1_{t=0}}2\).

For restricted sums over distinct support indices, the five-fold sumset has size \(288\) and omits zero, while the six-fold sumset has size \(289\) and contains zero (hence is all of \(\mathbb F_{17}^2\)). These checks use the vertical direction \(d=17\) explicitly.

There are exactly \(174\) six-element subsets \(I\subseteq\{0,\ldots,20\}\) with \(\sum_{i\in I}x_i=0\) in \(\mathbb F_{17}^2\). Each support type belongs to between \(24\) and \(93\) such subsets. The following witnesses cover every type:
| Witness six-set | Types it witnesses |
|---|---|
| (0,1,10,11,15,17) | 0, 1, 10, 11, 15, 17 |
| (0,2,3,4,10,14) | 2, 3, 4, 14 |
| (0,2,3,5,10,17) | 5 |
| (0,2,6,15,17,18) | 6 |
| (0,2,4,7,11,15) | 7 |
| (0,2,7,8,15,17) | 8 |
| (0,2,9,10,14,15) | 9 |
| (0,2,3,10,12,15) | 12 |
| (0,2,5,10,13,15) | 13 |
| (0,2,10,11,15,16) | 16 |
| (0,2,3,10,18,20) | 18, 20 |
| (0,2,4,10,17,19) | 19 |

## Rigidity and the carry equations

Suppose a short-bad lift existed. Fix a type \(i\) and one of its six-set witnesses \(I_i\). For any two of the three occurrences of type \(i\), choose the same occurrences of the other five types. Both resulting six-term subsequences have residue sum zero, so short-badness says that both lifted sums vanish modulo \(289\). Subtracting gives
\[
17(a_{i,r}-a_{i,s})=0\pmod{289},
\]
and similarly for the second coordinate. Thus all three occurrences of each type have a common carry \((a_i,b_i)\in\mathbb F_{17}^2\).

For any zero-sum six-set \(I\), write \(s_x(I)=\sum_{i\in I}x_i=17q_x(I)\) and \(s_y(I)=17q_y(I)\), using the displayed integer representatives. Short-badness then forces
\[
\sum_{i\in I}a_i=-q_x(I),\qquad
\sum_{i\in I}b_i=-q_y(I)\quad\text{in }\mathbb F_{17}.
\]
The following 14 of the 174 equations already contradict the first-coordinate system. The weights are in \(\mathbb F_{17}\); indices are zero-based.
| Row | Weight | Six-set | \((s_x,s_y)\) | \(( -s_x/17,-s_y/17)\) mod 17 |
|---:|---:|---|---:|---:|
| 1 | 1 | (0,2,3,4,10,14) | (34,34) | (15,15) |
| 2 | 15 | (0,2,3,5,10,17) | (51,34) | (14,15) |
| 3 | 15 | (0,2,3,10,18,20) | (34,34) | (15,15) |
| 4 | 7 | (0,2,3,11,14,15) | (34,34) | (15,15) |
| 5 | 12 | (0,2,4,7,11,15) | (51,34) | (14,15) |
| 6 | 2 | (0,2,5,10,13,15) | (51,34) | (14,15) |
| 7 | 1 | (0,2,6,15,17,18) | (34,34) | (15,15) |
| 8 | 5 | (0,2,7,10,11,14) | (51,34) | (14,15) |
| 9 | 4 | (0,2,9,10,14,15) | (34,34) | (15,15) |
| 10 | 2 | (0,2,10,11,13,20) | (51,34) | (14,15) |
| 11 | 4 | (0,2,10,11,15,16) | (51,34) | (14,15) |
| 12 | 13 | (0,3,6,9,13,16) | (34,34) | (15,15) |
| 13 | 3 | (0,4,6,10,11,15) | (51,34) | (14,15) |
| 14 | 1 | (0,4,11,15,17,18) | (51,34) | (14,15) |

For every type \(i\), the weighted coefficient sum \(\sum_j\lambda_j\mathbf 1_{i\in I_j}\) is \(0\) modulo \(17\). The weighted right-hand side is \((7,0)\). Hence the weighted sum of the left sides is \((0,0)\), while the weighted sum of the right sides is \((7,0)\), impossible. Independently, the full \(174\times21\) coefficient matrix has ranks
\[
\operatorname{rank}(A)=19,\quad
\operatorname{rank}[A\mid b_x]=20,\quad
\operatorname{rank}[A\mid b_y]=19
\]
over \(\mathbb F_{17}\).

## Linear orbit

A direct enumeration of all invertible \(2\times2\) matrices over \(\mathbb F_{17}\) finds that the setwise stabilizer of \(X\) is trivial. Thus its \(\mathrm{GL}(2,17)\)-orbit has
\[
|\mathrm{GL}(2,17)|=(17^2-1)(17^2-17)=78,336
\]
distinct supports. Invertible maps permute projective directions, preserve restricted-sumset cardinalities and zero-sum six-patterns, and send the nonzero certificate residual \((7,0)\) to another nonzero vector. Every support in this orbit is therefore also locally admissible and excluded.

## Reproduction and scope

The fixed-support Python checker **sims/verify_p17_admissible_profile_agent72.py** independently enumerates all directions, restricted sumsets, six-patterns, matrix ranks, the explicit certificate, and the full \(\mathrm{GL}(2,17)\) stabilizer. It does not execute the profile search or annealing process. **sims/P17AdmissibleProfile72.lean** kernel-checks the support, the 21 rigidity witnesses, the 14-row certificate, and the generic carry-swap lemma imported from **ShortBadLiftModel.lean**.

The earlier Agent72 support is a separate valid standalone finite exclusion, but the corrected vertical-direction audit shows it fails the local profile caps; it must not be conflated with this replacement. This result excludes only the 78,336 orbit of the present triple profile (and any list containing one of them). It does not settle the remaining p=17 plane census, the full Gate A problem, or Sun's unrestricted rank-two conjecture. It does not change the repository's complete-solution count.
