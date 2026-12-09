# Sharp equal-norm Schatten–8 Hlawka constant (candidate proof)

Agent 45, 2026-11-30. This is a new specialization, not a resolution of the original all-exponent problem. Independent review and novelty assessment pending.

For three same-sized complex rectangular matrices \(X_i\), write \(a_i=\|X_i\|_p\), \(S=\|\sum_i X_i\|_p\), \(P=\sum_i\|\sum_{j\ne i}X_j\|_p\). The Hlawka ratio is \((\sum a_i-S)/(2\sum a_i-P)\) where the denominator is positive. For \(a_1=a_2=a_3\) and \(p=8\), the exact sharp constant is

\[
K_8^{\mathrm{eq}}=\max_{t\in[37/50,19/25]}
\frac{3(2+t^8)^{1/8}-3^{1/8}(2-t)}
{6(2+t^8)^{1/8}-3(256+2(1-t)^8)^{1/8}}
\quad(\text{numerically }3.18560862014\ldots).
\]

In particular it exceeds \(K_0=31856086/10^7\). The compact one-variable maximization is an exact characterization; the displayed decimal is informational, not an acceptance criterion. This does not yet prove the unrestricted constant for unequal norms.

## 1. Matrix trace supports

Put
\[
 A_t=\frac{128-(1-t)^7}{1+t^7},\qquad
 V_t=\frac{A_tt^7+2(1-t)^7}{(2-t)^7}.
\]
The following inequality holds for all Hermitian triples, and hence via Hermitian dilation for all same-sized complex rectangular triples:
\[
 \sum_i\|\sum_{j\ne i}X_j\|_8^8
 \le A\sum_i\|X_i\|_8^8+V\|\sum_iX_i\|_8^8.
\]
The exact replay certifies \((A,V)=(A_t,V_t)\) for \(t=1,4/5,7/10,3/5\) and for the complete interval \(37/50\le t\le19/25\). It also certifies the distinct high-total-norm support \((A,V)=(160,96/2187)\).

Let \(w\) be the vector of all 81 length-four noncommuting words in three letters. For Hermitian \(X_i\), the right minus left of the support equals \(\operatorname{tr}(w^*G w)\) for a real symmetric positive semidefinite Gram \(G\). A word using \(k\) distinct letters has coefficient \(V+A\mathbf1_{k=1}-(3-k)\) in the trace difference. Cyclic rotation preserves trace, and reversal conjugates trace; the total expression is real. Match the coefficients aggregated over cyclic rotation, reversal, and all letter permutations. Both target and Gram expression are invariant under these symmetries; the aggregate matching therefore implies matching for each original dihedral class. The replay enumerates every length-eight word (6561) and partitions it into 100 aggregate classes. Symmetry under swapping the Gram indices, simultaneously reversing their words, and permuting letters gives 314 Gram orbit variables. Exactly one aggregate trace class receives each Gram orbit, so eliminating one variable per class leaves 214 variables.

For the cyclic supports require that \(G W=0\), where \(W\) has three columns \(w(r_i)\) and \(r_i=(1,1,1)-(1+t)e_i\). It suffices by symmetry to solve for the first column. The 25 distinct kernel equations are reduced using a selected 23-by-23 polynomial submatrix; all 25 equations are then checked symbolically, so no numerical rank assumption is needed. The 191 remaining variables are given by fixed rational templates at the endpoints and linearly interpolated on each of \([.74,.75],[.75,.76]\). The resulting \(G\) is rational in \(t\), and the code constructs a polynomial common denominator, cancels the common gcd, and certifies its strict positivity. It then verifies exact positive definiteness of every Bernstein control matrix for the numerator of \(G+WW^T\). The degree is 52, with 53 matrices per interval, 106 total. Since \(GW=0\), this proves \(G\succeq0\) and \(\ker G=\operatorname{im}W\). The three columns are independent because the invertible ray matrix sends them under a tensor-power change of basis to three different pure words. For the high-total-norm support impose the all-ones vector in place of \(W\); the replay solves the corresponding rational equations and verifies positive definiteness after adding its outer product. The other fixed supports use the cyclic kernel.

All positivity checks use rational arithmetic and fraction-free Bareiss elimination. In the exact matrix test, a large integer coefficient matrix may be divided by a positive integer scale and rounded down entrywise, with \(81I\) then subtracted. Since the operator norm of the symmetric entrywise rounding error is at most 81, strict positive definiteness of this modified integer matrix suffices for the original. No floating point eigenvalue or threshold is used for acceptance. The only floating point operation in template reconstruction is the lookup of a fixed decimal string for each explicitly rational input parameter, not a proof inequality.

## 2. Equal-norm global scalar reduction

By homogeneity take all three norms equal to 1 (the all-zero case is trivial). Hölder gives \(P\le3(A+VS^8/3)^{1/8}\), where \(0\le S\le3\). On each of the following intervals, the replay verifies the inequality
\[
(2-1/K_0+S/(3K_0))^8\ge A+VS^8/3
\]
at both endpoints. Since \(S\mapsto(A+VS^8/3)^{1/8}\) is convex for \(A,V>0\), the linear upper bound holds throughout each interval. This yields \(P\le 6-(3-S)/K_0\).

| Interval of S | Support |
|---|---|
| [0,1.1] | t=1 |
| [1.1,1.27] | t=.8 |
| [1.27,1.297] | t=.76 |
| [1.315,1.36] | t=.74 |
| [1.36,1.55] | t=.7 |
| [1.55,2.1] | t=.6 |
| [2.1,3] | A=160, V=96/2187 |

For the remaining interval \([1.297,1.315]\), the strictly decreasing map
\[
 S(t)=3^{1/8}(2-t)/(2+t^8)^{1/8}
\]
has a unique inverse parameter in \([.74,.76]\); the exact endpoint comparisons are in the replay. The corresponding sharp trace support gives \(P\le3[(256+2(1-t)^8)/(2+t^8)]^{1/8}\). This follows by evaluating the polynomial identity at the scalar ray and the equality \(GW=0\). The bound is attained by the diagonal triple with three cyclic rays as rows, divided by \((2+t^8)^{1/8}\). Consequently the ratio is bounded by the maximum in the theorem. A rational witness \(t=75233/100000\) proves this maximum strictly exceeds \(K_0\), by exact eighth-root bisection and directed rational bounds. Denominators in the ratio are positive for these cyclic triples because \((256+2(1-t)^8)/(2+t^8)<2^8\) on this interval. If an arbitrary triple has denominator zero, the established inequality \(P\le 6-(3-S)/K\) implies \(S=3\) as required. Thus the exterior intervals cannot yield a larger constant, and the witness proves sharpness.

## 3. Equality (positive denominator)

At equality with the sharp constant the total norm is in the interior interval: any exterior point has ratio at most \(K_0\), strictly smaller than the sharp constant. The kernel condition means the degree-four word vector of operators belongs to the scalar column span of \(W\) entrywise (each positive Gram direction has zero squared Hilbert-Schmidt norm). Hence any two words with the same letter counts agree. In particular \([X_i,X_j]X_i^2=[X_i,X_j]X_j^2=0\). For Hermitian matrices the ranges of \(X_i^2,X_i\) coincide, implying \([X_i,X_j]X_i=[X_i,X_j]X_j=0\). Consequently \([X_i,X_j]^2=0\); the commutator is skew-Hermitian and must vanish. The Hermitian matrices therefore simultaneously diagonalize. At each joint eigenvalue vector the invertible ray change of basis sends its degree-four tensor into the span of the three pure-word vectors. All mixed degree-four monomials vanish, so at most one coordinate is nonzero in the changed basis. Each joint eigenvalue row lies on one cyclic ray. Equal input norms force the total eighth powers of row multipliers in the three ray groups to be equal, since \(t^8\ne1\). Equality also requires the parameter to maximize the displayed scalar expression. Hermitian dilation preserves the inequality and the positive-denominator equality condition; the commuting dilations give the corresponding simultaneous signed rectangular diagonal form by pairing opposite joint eigenspaces under the block sign involution. This classification does not assert uniqueness of the maximizing scalar parameter.

## 4. Replay and limitations

Run from the simulations directory:
~~~sh
python check-octic-equal-agent45.py
~~~
Uses the committed file `octic-trace-templates.json` (integer templates divided by \(10^7\)), SymPy and NumPy object arrays. On the local run the five fixed supports, both 53-control continuous intervals, and all scalar comparisons passed in about 259 s. The proof is exact conditional only on the usual exact arithmetic implementation and the stated elementary trace/convexity arguments. It is not a Lean formalization. Unequal-norm global exterior coverage at the same constant remains open. See the accompanying general local perturbation lemma for a way to remove the equal-norm constraint locally.
