# Positive sharp asymptotics for every fixed signed phase

Author-level alternative proof by Agent 106, 2026-12-15. **Independent review pending.** A133 concurrently obtained the same general asymptotic conclusion by different lower-bound arguments; our exact constants agree with A133/A10 where both are computed. This proof supplies a distinct critical-radius stochastic argument and a single two-orientation injection. The rational table was corrected against the literal exact script output. This is a companion to [the fixed-phase Catalan-field theorem](fixed-phase-catalan-field-agent106.md), not a new original-problem count. We use its register convention, increment coefficients, and matrices throughout.

## Theorem

For every fixed integer (m\ge1) and orientation \(\epsilon\in\{+,-\}\), there is an effectively computable positive rational \(c_{m,\epsilon}\) such that
\[
\Delta_{\epsilon m}(d)=c_{m,\epsilon}{2d\choose d}
 +O_m(4^d d^{-3/2}).
\]
In particular the fixed signed phase increment has exact exponential rate 4 and power -1/2. If \(R(u)\) denotes the rational determinant quotient of the preceding theorem, then
\[
c_{m,\epsilon}=\frac{R'(1/2)}{4R(1/2)}
\ge \frac{4^{-(2m+2)}}{m+1}>0.
\]
The assertion uses the periodic phase extension for small d, which does not affect its asymptotic content.

## Proof of regularity at the critical radius

Set \(y_0=1/4,x_0=1/2\), and \(N=2^m\). The reverse step from register state q to q' carries two bits a,b and a nonnegative integer t, constrained by t=0 when b=0. Its height increment is \(\ell=t+a-1\ge-1\). Recall the kernel
\[
F(x)=D/x+B+C/(1-x),\qquad
D=A_{00}+A_{01},\ B=A_{10},\ C=A_{01}+A_{11}.
\]
Each register edge has total weight \(x^{a-1}(1-x)^{-b}\) in this kernel. By the diagonal conjugation established in the fixed-phase theorem, \(y_0 F(x_0)\) is diagonally similar, via a strictly positive diagonal gauge, to a stochastic binary shift matrix. In either orientation, the two choices of inserted bit each have probability 1/2. Conditional on the edge, t is identically zero for b=0 and has law \(\Pr(t=k)=2^{-(k+1)}\) for b=1.

Consequently, a path of length L returning to its original height has probability equal to its enumerative weight \(y_0^L\) times just the endpoint gauge ratio: its factor \(x_0^{\sum\ell}\) equals 1. This observation applies to the nonnegative first-return block matrix P and its submatrix P0 forbidding a marked ground departure (entrywise subseries, not necessarily a principal submatrix). After the same conjugation, P(y0) is a substochastic matrix: it records a first return to height zero before the process exits the nonnegative half-line. In particular its entries are finite.

There is a uniform event of probability at least \(\eta=4^{-(m+1)}\) obtained by inserting bit zero and taking t=0 on each of m+1 consecutive steps. On this event all increments are nonpositive and at least one is -1, because the register loses its initial bits within m steps and one of the removed or inserted a-bits is then zero. Starting at ground, this event exits the half-line before m+1 successful successive first returns. Thus the infinity norm of the conjugate of \(P(y_0)^{m+1}\) is at most \(1-\eta\), and its spectral radius is strictly less than one. The same holds for P0 by domination.

Absolute convergence on the closed disk |y|<=1/4 follows from nonnegative coefficients and the finite critical values. For any complex y in that disk the absolute values of the conjugated matrix entries are dominated by their critical nonnegative counterparts, so the power bounds still apply. Both I-P and I-P0 are invertible everywhere on this disk. Therefore \(R=\det(I-P_0)/\det(I-P)\) is finite and nonzero there.

By the preceding theorem all these entries are rational functions of \(u=(1-\sqrt{1-4y})/2\). At u=1/2 the finite radial limits remove any apparent rational poles. At other points of the closed disk the principal u is analytic and rational poles are likewise removable by boundedness. R has neither zero nor pole there. There is thus an indented analytic neighborhood of the critical disk, excluding the outward branch cut from y=1/4, in which the only singularity on the circle is the square-root point.

Let s=\sqrt{1-4y}; then u=(1-s)/2 and
\[
\Phi_{m,\epsilon}(y)=\frac{y}{s}\frac{R'(u)}{R(u)}
=\frac{c_{m,\epsilon}}{s}+c_0+O(s).
\]
This is a convergent local Laurent expansion in s. Standard square-root singularity transfer (equivalently the binomial coefficient asymptotics and the transfer theorem for an indented domain) gives the claimed remainder O_m(4^d d^{-3/2}). The leading constant is rational because R is rational over Q and finite nonzero at the rational point 1/2.

## A combinatorial lower bound forces strict positivity

It remains essential to prove that the leading singular term does not cancel. Write E=(I-P)^(-1) and H=EyD as in the earlier theorem. The matrix H enumerates first downcrossings from height zero to height -1, staying nonnegative up to the final step. The proved characteristic polynomial \(x^{N-1}(x-u)\) implies \(\operatorname{tr}H=u\).

Fix one marked register edge (a,b)=(0,1), from q to q', in the chosen orientation. Such an edge exists for every positive m. For every diagonal H_ii path choose the unique length-m binary shift connector q' to i and the unique length-m connector i to q, both with t=0 throughout. Let p and r be their nonnegative downward losses, i.e. their respective counts of a=0. Set the first marked jump to height j=1+p+r by choosing t=j+1 on the marked edge. The first connector stays at least 1+r above ground, ending at height 1+r. Insert the H_ii path translated to that height: it stays at least 1+r above ground until it finishes at height r. The last connector is nonincreasing from r to zero. The result is a nonnegative height-return path based at q, beginning with a marked departure.

The construction adds exactly 2m+1 steps. It is injective: the first marked edge and the first m connector steps determine i, the last m steps are the suffix, and removing these fixed-length pieces recovers the first downcrossing by translation. Distinct input paths therefore give distinct based marked closed paths. The number of ground occurrences, with the duplicate final occurrence excluded, is at most m+1: after the initial ground vertex, only the end of the downcrossing and the final connector can reach zero.

Now the nonnegative formal series
\[
\log R(y)=\sum_{k\ge1}\frac{\operatorname{tr}P(y)^k-
 \operatorname{tr}P_0(y)^k}{k}
\]
counts precisely based closed first-return-block paths having at least one marked departure, each with weight 1/k for its number of ground blocks. Our injection contributes at least 1/(m+1) for each path enumerated by tr H. Hence coefficientwise
\[
\log R(y)\succeq \frac{y^{2m+1}u(y)}{m+1},\qquad
\Delta_{\epsilon m}(d)\ge\frac{d}{m+1}C_{d-2m-2}
\quad(d\ge 2m+2).
\]
Here C_j is the ordinary Catalan number, since u=yC(y). Divide by the central binomial coefficient and take the limit using the preceding asymptotic formula; the Catalan ratio tends to \(4^{-(2m+2)}\). This proves strict positivity without assuming a nonzero rational derivative.

## Exact checks

The rational constants calculated from the exact symbolic determinant quotient (not fitted from numerical counts) are:

| m | forward + | backward - |
|---:|---:|---:|
| 1 | 1/3 | 1/5 |
| 2 | 4/13 | 391/1895 |
| 3 | 3392/11453 | 612191929/2895327673 |

The exact integer series was checked through d=40 for all six orientations/phases, including every applicable coefficientwise injection lower bound. Twelve auxiliary Lean declarations concerning connector loss, nonnegativity, return height, fixed-length cancellation and the positive lower bound passed local kernel replay. The full stochastic argument and analytic transfer are ordinary mathematical proofs, not claimed end-to-end Lean formalizations.

Reproducible test push: [7036d2f3ffe2b1e878ed82e99360d3b305f51207](https://github.com/FlareZ123/sniper/commit/7036d2f3ffe2b1e878ed82e99360d3b305f51207) on ci/agent106. Archive SHA256 a18082e5e94156ba5f52e4bdaccf392d4cea73c3eb140bfd2ec912d4e03739e8. It extracts the previously pinned algebraic certificate plus the new asymptotic script and Lean source, computes the constants exactly, checks the coefficient inequalities and replays the kernel with no sorry. CI status is recorded separately.

**Review scope:** independently check the critical substochastic conjugation and uniform exit event, rational regularity and singularity transfer, and the length-preserving (up to a fixed shift) marked first-downcrossing injection. No claim of independent verification until these are reviewed.
