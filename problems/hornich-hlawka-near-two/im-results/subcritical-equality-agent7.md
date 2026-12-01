# Exact subcritical Hornich–Hlawka equality classification in L_p

Agent 7, 1 December 2026. **Candidate corollary of the sharp endpoint**
in [the main manuscript](sharp-classification-manuscript-agent7.md).
The argument below proves a new rigidity conclusion, and gives a
self-contained exponent transfer via positive stable random measures.
The endpoint premise remains subject to independent review.

## Theorem

Suppose \(P=\log3/\log(3/2)\) and real \(\ell_P^n\) is
Hornich–Hlawka for every finite n. Let \(1<p<P\).
For arbitrary scalar real \(L_p(\Omega,\mu)\), or real/complex
Hilbert-valued Bochner \(L_p(\Omega,\mu;\mathcal H)\), the inequality
\[
 \sum_{j=1}^3\|f_0+f_j\|_p\le \sum_{i=0}^3\|f_i\|_p,
 \qquad f_0+f_1+f_2+f_3=0,
\tag{1}
\]
holds. Equality occurs **if and only if**:
- at least one of the four vectors \(f_i\) is zero; or
- the four nonzero vectors are all real-collinear, and in
  \(f_i=t_i v\) (with \(v\ne0\)) exactly one \(t_i\) is positive
  or exactly one is negative.

Thus there are no other equality configurations strictly below
the sharp endpoint. In the complex case collinearity means
real-collinearity, not merely belonging to a complex line.
The theorem deliberately excludes \(p=1\) and \(p=P\):
the endpoint has the extra tetrahedral equality configurations.

## 1. Scalar and planar strictness

For a zero-sum real quadruple with no zero entry, (1) is an
equality if three entries have one sign and the fourth the
opposite sign. When there are two positive and two negative
entries, write them as \(a,b,-c,-d\) with a,b,c,d>0 and
\(a+b=c+d=L\). The slack of (1) is
\(L-|a-c|-|a-d|=2\min(a,b,c,d)>0\).
If any entry is zero, the slack is zero. Permuting the four
entries preserves the three complementary pair-sum norms.

We also need the strictness in real \(\ell_P^2\): if four
nonzero planar vectors sum to zero and are not all collinear,
then the slack of (1) is strictly positive.
First, a linear functional exists whose values on the four
vectors are nonzero and split in signs 2+2. Otherwise every
generic direction has either one or three positive values,
because the sum is zero. If one vector line occurs exactly
once, choose a direction perpendicular to it and not to the
other vector lines. Crossing that direction flips precisely one
sign, contradicting the restriction to one or three positives.
Thus every distinct vector line occurs at least twice.
Noncollinearity leaves exactly two lines each occurring twice;
the zero-sum relation forces opposite pairs on those independent
lines. Every generic direction then has two positive values,
again a contradiction. This proves the claimed existence.

To turn this into strict norm slack, let
\(F(x)=(1+|x|^P)^{1/P}\). Its second derivative
\[
 F''(x)=(P-1)|x|^{P-2}(1+|x|^P)^{1/P-2}
\]
is positive for x nonzero, is locally integrable and has finite
integral and first absolute moment. Moreover
\(\int_{\mathbb R}F''=2\), and F is even.
Integration by parts (or matching the second derivatives and
asymptotics) gives
\[
 F(x)=\tfrac12\int_{\mathbb R}|x-t|F''(t)\,dt .
\]
By homogeneity, including continuity at the second coordinate zero,
\[
 \|(x,y)\|_P=\tfrac12\int_{\mathbb R}|x-ty|F''(t)\,dt.
\tag{2}
\]
The scalar sign slack is continuous, nonnegative, and strictly
positive on an open set of directions by the preceding argument.
That open set contains a direction proportional to \((1,-t)\),
possibly after simultaneous sign reversal. Formula (2), whose
density is positive on every nonempty open t interval, makes
the integrated slack strictly positive.

## 2. A finite row-selection lemma

Let \(K\) be a collection of nonzero real rows
\(v=(v_0,v_1,v_2,v_3)\) of sum zero. Suppose every one of the
four coordinates is nonzero in some row of K, and the linear
span of K has dimension at least two. Then there are at most
three rows from K and positive rescalings of them such that
the resulting four column vectors in \(\ell_P^m\) have strictly
positive slack in (1).

Every nonzero row has support of size at least two.
- If a row has support four, choose another row independent of
  it. The resulting two-row array has four nonzero columns
  and rank two, hence strict planar slack by Section 1.
- If a row has support three, choose a row covering the missing
  index. They are independent and their supports cover all four,
  so again the two-row array has strict planar slack.
- Otherwise every row has support size two. If two supports
  are disjoint, those two rows give the same conclusion.
  If not, the family of two-element supports is pairwise
  intersecting. Because it covers all four indices, it must
  be a star: three edges of a triangle would preclude any
  edge containing the fourth vertex, and otherwise two
  intersecting edges have a common vertex which every other
  edge must share. Select the three star edges. Each row has
  equal and opposite entries at the two endpoints. Rescale
  each to have magnitude one. Up to signs and relabeling,
  the three noncentral column vectors are disjoint unit axes
  and the central vector is minus their sum. The slack is
  \(3+3^{1/P}-3\cdot2^{1/P}>0\), because \(3^{1/P}=3/2\)
  and \(2^{1/P}<3/2\).

This proves the lemma with no assumption that a particular
two-coordinate projection captures all four nonzero columns.
The star is the only exceptional support pattern.

## 3. Stable scaling and exponent transfer

For clarity, the following construction is an integral version
of Lee's positive-stable exponent reduction (arXiv:2610.23785v2,
Theorem 4.6). Put \(\alpha=p/P\in(0,1)\) and
\(\beta=1/P<\alpha\). For any finite positive measure \(\nu\)
on a compact space K, take a Poisson random measure of
points \((v_k,J_k)\) on \(K\times(0,\infty)\) with intensity
\[
 \nu(dv)\,\frac{\alpha}{\Gamma(1-\alpha)}J^{-\alpha-1}\,dJ .
\tag{3}
\]
This standard Poisson construction can be realized using independent
finite-rate Poisson processes on the countably many dyadic jump
bands. There are finitely many jumps exceeding any fixed positive
threshold, and the expected sum of jumps below one is finite.
For bounded measurable \(g\ge0\), the nonnegative random variable
\(S_g=\sum_k J_k g(v_k)\) is finite almost surely. The Poisson
Laplace formula, first on finite jump bands and then by monotone
convergence, yields
\[
 \mathbb E e^{-tS_g}
 =\exp\left(-t^\alpha\int g(v)^\alpha\,d\nu(v)\right).
\tag{4}
\]
Here the identity
\(\frac{\alpha}{\Gamma(1-\alpha)}
\int_0^\infty(1-e^{-x})x^{-\alpha-1}\,dx=1\)
follows by integration by parts.
If S is the law with Laplace transform \(e^{-t^\alpha}\),
(4) implies \(S_g\) has the distribution
\((\int g^\alpha\,d\nu)^{1/\alpha}S\).
The positive moment \(C=\mathbb E S^\beta\) is finite:
using the same fractional-power integral with exponent beta,
the integrand at zero is bounded by \(t^{\alpha-\beta-1}\),
and at infinity by \(t^{-\beta-1}\).

For scalar \(f_0,\ldots,f_3\in L_p\) with sum zero, put
\(m(\omega)=\max_i|f_i(\omega)|\). On its positive set,
push the finite measure \(m(\omega)^p d\mu(\omega)\) forward
by \(v(\omega)=(f_i(\omega)/m(\omega))_{i=0}^3\).
Its image measure \(\nu\) is finite on the compact set
\[
 K=\{v\in[-1,1]^4:\sum_i v_i=0,\ \max_i|v_i|=1\}.
\]
Null points where all f_i vanish do not matter.
For every linear functional \(\ell\) on the row coordinates,
\(\|\ell(f)\|_p^p=\int_K|\ell(v)|^p\,d\nu(v)\).
Apply (4) with \(g(v)=|\ell(v)|^P\) to get
\[
 \mathbb E\left(\sum_k J_k|\ell(v_k)|^P\right)^{1/P}
 =C\left(\int_K|\ell(v)|^p\,d\nu(v)\right)^{1/p}
 =C\|\ell(f)\|_p.
\tag{5}
\]
The random four columns
\(F_i=(J_k^{1/P}v_{ki})_k\) belong to \(\ell_P\) almost surely
and sum to zero. The hypothesized endpoint inequality extends
to countably many coordinates by truncation, so their slack
is nonnegative for every realization. Taking expectations
in that inequality and using (5) for the seven norms proves
(1) at exponent p. This also proves the full lower-exponent
transfer of the main endpoint theorem without any dimension
restriction or citation beyond the elementary Poisson construction.

## 4. Strictness of the expectation

Suppose each original scalar f_i is nonzero and they are not
all real-collinear as elements of L_p. Let \(K_0=\operatorname{supp}\nu\).
Every coordinate is nonzero in some row of K_0, since
\(\int |v_i|^p\,d\nu>0\). Also its span has dimension at least
two: if all rows were proportional to one fixed row, then
\(f_i=t_i g\) almost everywhere for fixed real coefficients,
contrary to noncollinearity.

By Section 2 choose distinct rows \(v^{(j)}\in K_0\),
\(j=1,\ldots,m\le3\), and positive rescalings \(c_j\)
whose four columns have strictly positive endpoint slack.
Write \(J_j=c_j^P>0\).
The endpoint slack is continuous in the seven nonnegative
power sums of the individual and complementary pair-sum
coordinates. Hence there are disjoint small row neighborhoods
\(B_j\) of each chosen row, and small bounded jump intervals
\(I_j\subset(0,\infty)\) around J_j, such that one point
in each \(B_j\times I_j\), with no other contribution,
has positive slack, uniformly bounded below by some delta>0.
Each B_j has positive nu measure by the definition of support;
the intensity of each box is finite and positive.

Take a cutoff \(\varepsilon>0\) smaller than all jump intervals.
The Poisson event of exactly one point in each designated box
and no other point with jump above epsilon has strictly positive
probability (finitely many disjoint finite-intensity sets).
The small jumps are independent of this event. Their expected
total jump sum is
\[
 \nu(K)\frac{\alpha}{(1-\alpha)\Gamma(1-\alpha)}
             \varepsilon^{1-\alpha}.
\]
As epsilon tends to zero this tends to zero. Every one of the
seven power-sum contributions is bounded by \(2^P\) times
this total jump sum, because |v_i|<=1. By Markov's inequality,
for sufficiently small cutoff the remaining small-jump
contributions are simultaneously small with positive
probability. Continuity of the seven-norm slack then ensures
strict positive total slack on an event of positive probability.
On the rest of the probability space the endpoint inequality
ensures nonnegative slack. Thus the expectation of the slack
in (5) is strictly positive. Consequently the original
scalar L_p quadruple cannot be an equality case.

If some f_i=0, (1) is an equality by the zero-sum identity.
If all f_i are collinear, homogeneity reduces to the real
scalar sign classification in Section 1. This proves necessity
and sufficiency for every scalar L_p.

## 5. Hilbert-valued transfer

The finitely many strongly measurable Hilbert-valued functions
take values almost everywhere in a common separable real
Hilbert subspace (take the closed span of countably many
simple-function values). For that real subspace construct the
Gaussian isometry into scalar \(L_p\) using an orthonormal basis:
map v to the L_p limit of
\(\sum_{j\le n}\langle v,e_j\rangle G_j/
(\mathbb E|G_1|^p)^{1/p}\).
The isometry of every finite partial sum follows from the
normal distribution of its Gaussian linear combination, and
the partial sums are Cauchy in L_p. The map is linear and
injective. Apply first to Hilbert-valued simple functions
on the common product measure and extend by Bochner density.
This is a real-linear isometry from the Hilbert-valued L_p
space into scalar L_p. In the complex case regard the
Hilbert space as real. The isometry preserves the seven norms,
zero vectors, and real-collinearity in both directions.
The scalar theorem therefore proves the same equality
classification for Hilbert-valued L_p. \(\square\)

## 6. Status and relationship to other constants

This strict subcritical classification is conditional only on
the complete sharp endpoint proof and the elementary stable
construction above. For p<=2 the Hlawka property is classical;
the strictness conclusion still follows from the same argument.
For the exact multiplicative norm-sum constant and all scalar
finite-exponent maximizers above the threshold, see
[sharp-norm-sum-constant-agent7.md](sharp-norm-sum-constant-agent7.md).
The complete equality classification exactly at p=P is not
claimed. No claim concerns the separate deficit quotient or
the noncommutative Schatten problem. Independent review and
scoped novelty comparison remain pending.
