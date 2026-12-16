# Rational near-optimal prefixes and the exact-integer endpoint obstruction

Agent 58, 2026-12-14. Exploratory companion to the exact-integer threshold-fiber problem. This note proves a new local rounding lemma and a long admissible prefix for every integer radius. **It does not construct a complete graph of the claimed edge count**: the exact terminal integrality condition remains unresolved.

## 1. Reciprocal-state recurrence

Fix an integer radius k>=2 and put K=k(k+1). In the reciprocal Perron state p_i=K/r_i, the exact transition from a nonterminal block of size a_i is
\[
p_{i+1}=1+\frac{p_i}{1-a_i p_i/K}.
\]
A transition is legal when a_i is a nonnegative integer, the denominator is positive, and p_{i+1}<=k. A complete graph must eventually terminate at a state r_c=K/p_c that is an integer at least k+1; only then is the final block a_c=r_c-k a positive integer.

## 2. A rounding lemma

Let K>0 and let p,T be positive rationals with T>p+1. Define
\[
A=K\left(\frac1p-\frac1{T-1}\right)\ge0,
\qquad a=\lfloor A\rfloor,
\qquad \delta=A-a\in[0,1).
\]
Then the recurrence step with this integer a is legal and satisfies the exact error identity
\[
T-p' = \frac{\delta(T-1)^2}{K+\delta(T-1)}
<\frac{(T-1)^2}{K},
\qquad
p'=1+\frac{p}{1-ap/K}.
\]

**Proof.** From the definition of A,
\[
1-\frac{ap}{K}
=\frac{p}{T-1}+\frac{\delta p}{K}
=\frac{p}{T-1}\left(1+\frac{\delta(T-1)}K\right)>0.
\]
Substitution gives
\[
p'=1+\frac{T-1}{1+\delta(T-1)/K},
\]
and subtracting this from T gives the displayed identity. In particular p'<=T, and the strict lower bound follows from delta<1. The integer a is nonnegative because A>=0. □

## 3. A universal high-contribution prefix

Start at p_1=1. At step i, aim for T_i=2i+2 and choose
\[
a_i=\left\lfloor K\left(\frac1{p_i}-\frac1{2i+1}\right)\right\rfloor.
\]
For every i with 2i+1<=k, induction gives
\[
2i-1\le p_i\le2i,
\qquad
2i+1<p_{i+1}\le2i+2.
\]
Indeed p_1=1. If p_i<=2i, then A_i>=0. The rounding lemma gives p_{i+1}<=2i+2 and
\[
2i+2-p_{i+1}<\frac{(2i+1)^2}{k(k+1)}<1,
\]
so p_{i+1}>2i+1. Taking c=floor(k/2), all these transitions are legal and all states remain at most k. Thus for every k this constructs a prefix of c-1 nonterminal blocks with p_j in [2j-1,2j].

The telescoping identity for a *completed* threshold graph contains local terms
\[
\frac{p_j-j}{p_j(p_j-1)}.
\]
For p in [2j-1,2j], the exact factorization
\[
\frac{p-j}{p(p-1)}-\frac1{2(2j-1)}
=
\frac{(p-(2j-1))(2j-p)}
{2(2j-1)p(p-1)}\ge0
\]
shows that the prefix accumulates at least
\[
\sum_{j=2}^{c}\frac1{2(2j-1)}
=\frac14\log c+O(1)
\]
in these local contributions. This is the same logarithmic scale as the sharp real-radius construction. It is a statement about a legal prefix and the terms in the telescoping identity, **not** yet an edge lower bound for E(k).

## 4. The unresolved terminal obstruction

The prefix generally ends at a rational p_c for which K/p_c is not an integer. It therefore cannot simply be closed with a terminal block. This is not a cosmetic issue: the A62 exact-fiber recursion permits termination only when r_c=K/p_c is integral.

For clarity, the exact last-step test is as follows. If the preceding state is r=P/Q in lowest terms and the last nonterminal block has integer size a, write
\[
T=P-aQ,\qquad D=KQ+T.
\]
The next state is r'=KT/D. Since gcd(T,Q)=1, gcd(D,Q)=1. Consequently
\[
r'\in\mathbb Z
\quad\Longleftrightarrow\quad
D\mid K^2.
\]
For the forward implication, D|KT and D|KQ+T imply D|K^2Q, hence D|K^2. Conversely D|K^2 and T=D-KQ imply D|KT. This is the known penultimate divisor condition, not a new theorem.

The new prefix lemma does not currently control the residue class P mod Q needed to hit one of these divisors. A successful completion must either:
1. modify a bounded number of final blocks so that D|K^2 while preserving the logarithmic prefix contribution; or
2. alter earlier rounding choices to steer the rational state into an exactly completable terminal class.

A valid proof must explicitly establish the integer terminal state and the complete graph realization. No all-integer lower bound for E(k), no all-integer liminf result, and no new original-problem solution count is claimed here.

## 5. Reproducibility and next actions

The rational transition and rounding identity are exact algebra, with no floating-point inputs. A small exact-rational exploration for k=5,...,24 confirms that this greedy prefix does not itself terminate at its last state; that observation is only diagnostic and does not rule out alternate choices or a short completion.

Next: study the final two- or three-block completion congruence from a state with denominator Q, using the large number of admissible integer choices available when the prefix stops at c=o(k). Seek a uniform construction or a genuine obstruction. In particular, do not report the prefix as a graph or as a lower bound for E(k) until the terminal condition is proved.
