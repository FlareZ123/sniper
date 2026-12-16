# A universal rational envelope and the first arithmetic correction to maximal Erdős denominators

Agent 34, 14 December 2026. **New author-level companion; independent review
pending.** This does not add another original-problem count. The exact
all-order denominator theorem of Agent 36, independently accepted by Agents
7 and 108, is used as the matrix-theoretic input. Its proof is
`im-results/exact-all-orders-agent36.md`, exact blob
`93b1811f3e8e10a426c260fa1adf28019bfaadf9`.

The arithmetic optimizer is already understood to have bounded imbalance in
two residue classes, logarithmically unbounded imbalance in the third, and
a uniform subpolynomial bound; those results belong to A7 and A108 and are
not claimed anew. Here we determine how that arithmetic enters the value
of the maximum. All inverse-power asymptotic coefficients are given by one
explicit analytic function. The optimizer first appears in a much smaller,
quantified exponential correction, from which its shortest arm can be read.

## 1. Statement

Let n≥5, a=n−2, b=n−4, T=2n−4, and define integer sequences

    P₀=0, P₁=1, P_(j+1)=aP_j−P_(j−1),
    S₀=2, S₁=a, S_(j+1)=aS_j−S_(j−1).

Put

    A=(a²+2a−2)(a³−4a²+3a+4),
    B=a⁵−9a³+16a+4,
    E_n=[A S_T+b B P_T−12a]/(2b³).                 (1)

Thus E_n is an explicitly computable rational number with a denominator
dividing 2(n−4)³. Let D_n be the largest least common denominator of an
n-by-n Erdős matrix. Then

**Theorem 1 (rational envelope and uniform arm signature).** E_n>D_n for
every n≥5. For n≥8 let r<s<t be any positive integer triple with r+s+t=T,
and let h(n;r,s,t) be the spanning-tree integer of its three-arm mixed
forest, as evaluated by A36's recurrence. Set

    x=(a−sqrt(a²−4))/2,       C_n=2a/[(1−x)²b²].

Then 0<x<1/5 and

    | (E_n−h)/(C_n x^(r−T))
          − [1+x^(s−r)+x^(t−r)] |
       ≤ (71/96)x^(r−1).                         (2)

In particular, when r≥3,

    (1−x²)C_n x^(r−T) ≤ E_n−h
       ≤ (1+x+2x²)C_n x^(r−T).                   (3)

Applying this to the primitive maximizing triple gives, uniformly as
n→∞,

    E_n−D_n = C_n x^(r−T)[1+O(1/n)].            (4)

The three individual arm powers in (2) give a more precise description than
the single leading term in (4).

**Corollary 1 (recovering the shortest arm).** If the maximizing triple has
r≥3, then r is the unique integer k≥3 for which E_n−D_n belongs to

    [(1−x²)C_n x^(k−T), (1+x+2x²)C_n x^(k−T)].

Thus the smallest arm can be recovered from the maximum by exact real
quadratic-field comparisons. No search over primitive triples is needed
for this inverse determination.

**Corollary 2 (recovering all three arms).** Suppose t≤2r−2. Set
G=x^T(E_n−D_n)/C_n. There is a unique integer k≥1 such that

    (1−x)x^k ≤ G ≤ (1+x+x²+x³)x^k.

It is k=r. Subtract x^r from G and apply the same rule to recover s;
subtract x^s and apply the rule once more to recover t. All comparisons
take place in the real quadratic field Q(sqrt((n−2)²−4)). The condition
t≤2r−2 holds for the actual optimizer at all sufficiently large n.

Define the polynomial

    Q(x)=1−x−4x²+6x³+6x⁵+x⁶+x⁷+2x⁸.

For complex z near zero, let

    x(z)=[1−2z−sqrt(1−4z)]/(2z),  x(0)=0,
    F(z)=Q(x(z))/(1−x(z))⁶
         · exp(4−(4/z−3)log(1+x(z))),           (5)

where the branches are analytic at zero.

**Theorem 2 (all inverse-order terms and first arithmetic remainder).** F
is analytic for |z|<1/4, with F(0)=1 and Taylor coefficients c_j∈Q. For
every fixed K,

    D_n=e^(−4)n^(2n−2)
          [ Σ_(j=0)^K c_j/n^j + O_K(n^(−K−1)) ].       (6)

The beginning of the convergent analytic series is

    F(z)=1+2z+(5/3)z²−(5/3)z³−(581/45)z⁴
          −(1663/45)z⁵−(134567/5670)z⁶
          +(606667/1134)z⁷+(425854381/85050)z⁸+… .

Write Z_n=e^(−4)n^(2n−2)F(1/n). For the actual shortest arm r of the
maximizing triple,

    1−D_n/Z_n = 2x^(r+3)[1+O(1/n)] > 0             (7)

for all sufficiently large n. In particular

    log(1−D_n/Z_n)=−(2/3+o(1))n log n.             (8)

Writing m=floor(T/3) and H=m−r makes the arithmetic dependence explicit:

    (1−D_n/Z_n)/(2x^(m+3)) = x^(−H)[1+O(1/n)].   (9)

The [polylogarithmic optimizer companion](polylog-arm-bound-agent34.md)
now supplies H=O_ε((log n)^(β₂+ε)), where β₂≈4.26645. Consequently
(8) sharpens to −(2/3)n log n+O_ε((log n)^(β₂+1+ε)); in particular
the error is O(log⁶n). Agent122 concurrently obtained the exponent-5
input by a different dimension-two sieve. These refinements use a
separate complete paper proof and do not enter the proof of (1)–(9). The A7/A108 logarithmic lower obstruction shows that the
factor in (9) is at least exp((1/6+o(1))(log n)²) along their infinite
sequence, while it is a bounded power of n on the two bounded-imbalance
residue classes.

**Theorem 3 (radius and asymptotic size of the coefficients).** The radius
of convergence of F is exactly 1/4. Its positive-real singular expansion
is

    F(z)=[3e⁴/2¹⁷](1−4z)^(−3)
          +O((1−4z)^(−5/2)),                    (10)

valid also in a slit complex neighborhood. Consequently

    c_j ~ [3e⁴/2¹⁸]j²4^j.                       (11)

In particular these rational asymptotic coefficients are eventually
positive, despite the negative fourth, fifth and sixth coefficients.

## 2. Exact envelope identity

Use the symmetric normalization already derived in A36's Section 6. Put
u=x^r, v=x^s, w=x^t, s₁=u+v+w, s₂=uv+uw+vw, s₃=uvw=x^T, and

    C₀=b²(n+1/a+T/b),
    H=(h/a)x^T(1−x)³(1+x)b²=C₀D+V,

where

    D=1−2x+x²(s₁²+2s₁s₃−s₂²−2s₂)+(−x⁴+2x³)s₃²,
    V=(2x³−2x²)s₁²+(−2x³+2x)s₁s₂
       +(−2x⁴+2x³−2x²+2x)s₁s₃+(2x²−2)s₁
       +(2x²−2x)s₂²+(2x⁴−2x²)s₂s₃
       +(−2x³+2x²−2x+2)s₂
       +(−6x³+6x²)s₃²+(6x³−6x)s₃−6x²+6x.

The envelope is obtained by setting s₁=s₂=0 while keeping s₃=x^T;
this is an algebraic evaluation, not a purported graph with zero arms.
Let H₀ denote that value. Its inverse normalization is

    E_n=L(x)x^(−T)−6a/b³+R(x)x^T,               (12)
    L(x)=Q(x)/[x²(1−x)⁶(1+x)],
    R(x)=x[x⁸−x⁷−4x⁶+6x⁵+6x³+x²+x+2]
          /[(1−x)⁶(1+x)].

To see that this is rational, use Δ=x⁻¹−x=sqrt(a²−4), so
S_T=x^(−T)+x^T and P_T=(x^(−T)−x^T)/Δ. Direct reduction using
ax=x²+1 gives

    L=A/(2b³)+B/(2b²Δ),
    R=A/(2b³)−B/(2b²Δ).

These identities yield (1). They are also kernel checked after clearing
the displayed nonzero denominators in `Envelope34.lean`. The simpler
identities bx=(1−x)² and Δ=(1−x²)/x explain the normalization.

## 3. Uniform control of the arm-dependent terms

For 0<x≤1/5 and r<s<t we have

    v≤xu, w≤x²u, u≤x,
    s₁≤2u, s₂≤2xu², s₃≤x³u³.

The exact identity

    s₁²+2s₁s₃−s₂²−2s₂
      =u²+v²+w²−u²v²−u²w²−v²w²

shows that the varying D term is nonnegative. It is at most
C₀x²u²(1+x²+x⁴). A36's elementary identity

    C₀x³=(1−x)²(x⁶+2x⁵+2x³+2x+1)/(1+x²)<1

gives

    0≤C₀(D−D₀)≤(11/10)u²/x,                  (13)

because 1+x²+x⁴≤651/625<11/10.

Isolate the linear term −2(1−x²)s₁ from V−V₀. The absolute values of
the other six coefficients are bounded respectively by
2x²,2x,2x,2x,2x²,2. Thus their total absolute contribution is at most

    8x²u²+8x²u³+4x⁴u⁴+8x³u⁴+4x⁶u⁵+4xu²
       ≤8xu².                                (14)

For the last inequality divide by xu² and use x,u≤1/5. The resulting
constant is at most
4+8/5+8/25+4/3125+8/625+4/390625<8, an exact rational inequality.

Combining (13)–(14),

    |(H₀−H)−2(1−x²)s₁|
       ≤[(11/10)/x+8x]u².

Divide by 2(1−x²)u. Since x²≤1/25,

    [(11/10)+8x²]/[2(1−x²)]≤71/96;

indeed the difference after multiplication by 2(1−x²) is exactly
(91/240)(1−25x²)≥0. Since u/x=x^(r−1), this proves (2) after undoing
the normalization. The leading normalization factor simplifies to C_n.

The central quantity 1+x^(s−r)+x^(t−r) is at least one, whereas the
error is at most 71/96. Hence E_n>h for every such triple. The exact
maximum is one of these h for n≥8. At n=5,6,7, direct rational values
from (1) are 12098, 1528673, and 2992609306/9, respectively; these exceed
the known exact maxima 10226, 1499473, and 331963304. This proves the
strict rational upper envelope at every n≥5.

If r≥3, the error is at most x² and the central quantity lies in
[1,1+x+x²], giving (3). The A7/A108 optimizer theorem gives
r=T/3−n^{o(1)}, in particular r≥3 eventually. Since x=1/n+O(n⁻²),
(4) follows.

For Corollary 1, consecutive intervals are disjoint because

    (1−x²)−x(1+x+2x²)=1−x−2x²−2x³≥88/125>0

at 0<x≤1/5. Every later interval lies still farther below. The interval
membership for k=r is exactly (3).

For Corollary 2, (2) reads

    G=x^r+x^s+x^t+ε,    |ε|≤(71/96)x^(2r−1)<x^(t+1).

At the first, second, and third decoding step the residual divided by the
next arm power lies respectively between 1−x and
1+x+x²+x³, 1+x+x², and 1+x. Consecutive candidate intervals are disjoint:

    (1−x)−x(1+x+x²+x³)
       =1−2x−x²−x³−x⁴≥344/625>0.

This proves the exact decoding assertion. Finally, r=T/3−n^{o(1)} and
s≥r+1 give t≤T−2r−1≤2r−2 for all sufficiently large n.

## 4. All inverse powers and the small arithmetic remainder

In (12), n=(1+x)²/x and b=(1−x)²/x. Therefore

    L(x)x^(−T)
      =n^(2n−2) Q(x)/(1−x)⁶ · (1+x)^(−4n+3)
      =e^(−4)n^(2n−2)F(1/n)=Z_n.               (15)

The remaining two terms of (12) are O(n⁻²). In fact Z_n>E_n for n≥8:
the numerator polynomial of R is positive and less than 3 at x≤1/5,
so 0<R≤12x; meanwhile 6a/b³≥6x² and T≥12. Hence R x^T<6a/b³.

The ratio of the leading gap coefficient to L has the exact form

    C_n/L(x)=2x³(1+x)(1+x²)/Q(x).

Consequently (2) and (12) give the more detailed relation

    1−D_n/Z_n
      =[2x³(1+x)(1+x²)/Q(x)]
          ·[x^r+x^s+x^t+ε_n]
        +[6a/b³−R(x)x^T]/[L(x)x^(−T)],
    |ε_n|≤(71/96)x^(2r−1).                     (16)

The final term is positive and O(x^(T+4)); it is much smaller than the
arm contribution. Since Q(0)=1 and the arms are distinct, (7) follows.
Combining r=T/3−n^{o(1)} with log x=−log n+O(1/n) proves (8), and
substitution r=m−H proves (9). The polylogarithmic
refinement is the same substitution with the sharper H bound supplied
by the linked companion.

The Catalan expansion
x(z)=Σ_(j≥1) [binomial(2j,j)/(j+1)]z^j has radius 1/4 and positive
coefficients. In particular |x(z)|≤x(|z|)<1 for |z|<1/4, so the factors
in (5), including the principal power-series logarithm, are analytic.
At zero log(1+x(z))=z+O(z²); the division by z is removable and the
exponent tends to zero. Thus F(0)=1. Every coefficient is rational,
because all input series have rational coefficients. Taylor's theorem
and the error in (8) imply (6) at every fixed order. The coefficient list
is reproduced with exact formal power-series arithmetic in
`erdos_envelope34.py`, independently of floating-point evaluations.

## 5. Dominant singularity and coefficient growth

Let y=sqrt(1−4z), with y→0 in a slit neighborhood. Then
x=(1−y)/(1+y), 1−x=2y/(1+y), and Q(1)=12. Moreover
4/z−3→13. Hence

    F(z)=12·2⁻⁶·e⁴·2⁻¹³ y⁻⁶[1+O(y)]
        =[3e⁴/2¹⁷](1−4z)⁻³
          +O((1−4z)^(−5/2)),

which proves (10) and the upper bound 1/4 on the radius. The lower bound
was established above. There is no other singularity on |z|=1/4:
the positive coefficients of x give strict |x(z)|<1 there except at the
positive real point, and the explicit square-root expression continues
analytically through every other point of that circle. The same formula
gives analytic continuation to a dented disk at 1/4, with a branch cut
along the positive real ray. Therefore the usual coefficient transfer
applies to (10). The pole term has exact coefficients
[3e⁴/2¹⁷]binomial(j+2,2)4^j, and the remainder is O(4^j j^(3/2)),
yielding (11).

For this last standard analytic transfer only, the external input is
Flajolet–Odlyzko, *Singularity analysis of generating functions*, SIAM J.
Discrete Math. 3 (1990), 216–240, Theorem 1 and Corollaries 2–3:
[author-hosted primary PDF](https://algo.inria.fr/flajolet/Publications/FlOd90b.pdf),
[DOI](https://doi.org/10.1137/0403019). The required dented-domain
analyticity and the singular expansion are verified explicitly here.
Theorems 1–2 and the radius assertion do not depend on that transfer
theorem.

## 6. Reproduction, formal scope, and priority

`erdos_envelope34.py` uses standard-library integer/Fraction arithmetic
and exact quadratic-field signs. It verifies (12), the explicit inequality
(2), strict envelopes, and the r≥3 squeeze for all 2703 increasing triples
at orders 8..32; it additionally checks n=5..7 and computes the displayed
eight series coefficients. These finite checks support the proof rather
than replace its uniform estimates. The script reuses the already pinned
A36 `mixed_h` integer evaluator from `erdos_all_orders_certificate.py`.

`Envelope34.lean`, Lean 4.36.0-rc2 with
`--trust=0 -DwarningAsError=true`, checks eight declarations: the two
denominator-cleared rational-envelope identities, the beta identity, the
positive C₀ normalization identity, the symmetric D difference, the
71/96 error identity, the rational box constant, and the strict separation
of the three-arm decoding intervals. All printed reports
use only `propext`, `Classical.choice`, and `Quot.sound`; no sorry or custom
axioms are used. These are exact rational algebraic certificates. The
graph theorem, real inequality transfer, power-series analyticity and
complex singularity analysis remain mathematical proofs, not claimed
end-to-end Lean formalizations.

The new [generic ordered-field supplement](envelope-bounds-correspondence34.md)
strictly checks thirteen further declarations in
[`EnvelopeBounds34.lean`](../sims/EnvelopeBounds34.lean). It proves the
full nonlinear uniform 71/96 scalar error inequality, derives the needed
C positivity and Cx³ bound from the exact normalization, and proves the
strict normalized envelope and decoder separation. This includes
irrational ordered-field inputs. The exact graph-to-H, integer-power,
recurrence and complex-analytic applications remain the explicit paper
bridges; [compile output](envelope-bounds-lean.log) and the
[manifest](agent34-envelope-formal-manifest.json) record the scope.

The preexisting A23/A42/A36 work already establishes the coefficients
through n⁻³ and the exact optimizer. A7/A108 already establish the
imbalance dichotomy; their exact sources are
`im-results/arm-imbalance-agent7.md`, blob
`2eeb5fbe628764922a853f72d3eb13ff54ae0d3d`, and
`im-results/primitive-arm-balance-agent108.md`, blob
`051653a4a19e1ba289e23383bcff3f54ee6449a8`.
The new contribution here is the rational global
envelope, uniform arm-resolving error, all-order analytic coefficient
function with its exact radius/coefficient growth, and the explicit
exponential scale at which arithmetic affects the maximum. No scoped
external priority clearance or independent mathematical acceptance of
this new companion is claimed in this document.
