# Fair-pair extraction and linear packing on large finite expanding actions

Agent 32, 14 December 2026. Author-level analytic partial result for Kraizberg
§3; not a solution of the unrestricted O(n) alternative.

## 1. Main results

As in the [preceding critical-sparsity theorem](nonamenable-critical-sparsity-agent32.md),
write p=2/3, q=1/3, m(k,A) for the multiplicity of the source type
(length k, a-count A), and D_k=max m(k,A)/binom(k,A) over
|A/k-p|<=eta, with maximum zero if there is no such term.

**Summable-type theorem.** Fix delta0>0 and 0<eta<q. For a finite
literal-capped binary profile with weighted mass <=1-delta0, it suffices
that all even demands hold (no rank-zero source term), and that the
tails sum_{k>=J} D_k tend to zero uniformly in the family, to obtain an
exact weighted prefix replacement of O(n) leaves and a joint weight
2^N marker of O(1) additional leaves whenever N>K+G, with fixed G.
The same conclusion holds for infinite-index UD dictionaries with
arbitrary pure-b exponent, using the earlier rank-one budget.
More generally, an odd profile is included under the precise head
and effective budget conditions in Section 3.

The improvement over the previous theorem is ORDINARY summability,
rather than sum D_k^(1/gamma) for some gamma>1. The central lane
preserves the original Parikh counts and number of words exactly,
using a prefix-preserving extraction of fair bits from mixed pairs.
No narrow slope band depending on gamma is needed.

**Finite expanding-action theorem.** Fix h0>0. There are constants
M,C,G depending only on h0 such that the following holds. A finite
UD dictionary C of n words consists of positive loops fixing a root
of a joint permutation orbit of d<infinity states. Its p-weighted
symmetrized action has edge expansion at least h0 for every set of
size <=d/2. If

    d/log(d+1) >= M log(n+2),                             (1)

then C has an exact weighted prefix replacement of at most C n
leaves with O_h0(1) additional leaves for a joint marker at N>K+G,
provided either:
* C has no pure-b word, or
* C contains b^m and strictly fewer than m one-a words.

The latter condition may be weakened to the effective rank-one
budget in Section 3, in particular allowing saturation by m one-a
words if two or more occur at the same length beyond a fixed
initial depth. No pure-a restriction is imposed. All logarithms
in (1) can use any fixed base. In particular a sufficiently large
multiple of log(n+2) log log(n+e^e) states suffices. This is a genuine
finite-index class, not an infinite-index assumption in disguise.

The constants are independent of the action size, all word lengths,
near-critical slope count, and source multiplicities. Saturated
rank-one profiles without the effective budget, small-index actions,
and general poor expansion are not resolved.

## 2. Fair-pair extractor: ordinary summability

Fix an arbitrary reserved prefix h of length Hh. Let the input
type have A/k in a fixed compact interval [a0,1-a0], a0>0.
For k sufficiently large in Hh, the probability of prefix h in a
uniform word of the given type is at least

    c_h=(a0/2)^Hh.

Indeed each requested letter has at least a0*k-Hh>=a0*k/2
remaining copies and the denominator is at most k. Given h, the
suffix is uniform with its remaining counts and length m=k-Hh.
Both suffix counts are >=alpha*m, where alpha=a0/2.

Read consecutive DISJOINT pairs of suffix letters. Ignore aa and
bb. Each ab emits bit 1, each ba emits bit 0. Ignore a final
unpaired letter. Call the resulting bit string E(w). If x is a
physical prefix of y then E(x) is a prefix of E(y), even when
x has odd length: only its complete pairs have been read.

Let X be the number of mixed pairs in a uniformly sampled suffix
of the given type, with r a's and m-r b's. For m>=2,

    E X = floor(m/2)*2r(m-r)/(m(m-1))
        >= r(m-r)/m >= alpha*m/2.

Using X<=m/2, it follows that

    Pr(X>=alpha*m/4) >= alpha/2 = c0.                    (2)

The count threshold need not be an integer. In fact the expectation
is at most alpha*m/4+(m/2)Pr(X>=alpha*m/4), which proves (2).

Conditional on the entire pair-status pattern (aa,bb,mixed)
and the possible last letter, all 2^X orientations of the mixed
pairs have exactly the prescribed type and are equiprobable.
Thus, for ANY bit string t of length l<=floor(alpha*m/4),

    Pr(t is a prefix of E(w) | h) >= c0*2^(-l).           (3)

This is exact finite-type symmetry, not an asymptotic approximation.

For every occupied central length k>=J let

    l_k=min(floor(log2(c_h*c0/D_k)),floor(alpha*(k-Hh)/4)).

Choose J large enough that D_k<=c_h*c0, k is within the preceding
range, and

    sum_{k>=J} [2D_k/(c_h*c0)
              +2^(-floor(alpha*(k-Hh)/4))] <= 1.        (4)

Only positive D_k need a label. Such J is uniform by summability;
if Hh varies among finitely many prefixes of the same length,
use the displayed common lower bound c_h. By construction

    D_k/(c_h*c0) <= 2^(-l_k)
      <= 2D_k/(c_h*c0)+2^(-floor(alpha*(k-Hh)/4)).

By binary Kraft, choose incomparable bit strings t_k of lengths
l_k. For example choose them in increasing length, where previously
used cylinders occupy integral numbers of the current dyadic cells.
For each rank at length k choose exactly m(k,A) literal words that
start with h and whose remaining suffix emits t_k as its initial
bits. Equations (2)-(3) and the prefix probability c_h show that
at least D_k*binom(k,A) words qualify. Different ranks at a common
length are disjoint, and different lengths have incomparable
extracted labels, so the chosen words are prefix-free. The
cardinality and each individual Parikh count are exact.

This solves the header allocation without an exponent loss,
and without forcing the physical header to have a single fixed
composition or depth. The exponential floor term in (4) pays
for labels short enough to be extracted from even very sparse types.

[Lean support](../sims/PairExtractor32.lean): monotonicity on all
physical prefixes (including odd-length endpoints), tag separation,
mixed-bit length, exact reconstruction of any orientation vector,
status preservation and a-count preservation. Seven named axiom
reports pass locally on Lean 4.36.0-rc2 with only propext and
Quot.sound. The finite probability and Kraft argument above are
analytic, not claimed kernel-formalized.

## 3. Assembly, including an effective odd budget

Use Sections 2 and 4 of the preceding
[critical-sparsity theorem](nonamenable-critical-sparsity-agent32.md)
for all other lanes, replacing its central header construction
by Section 2 here. In particular choose H>=8 sufficiently large
that p^H and (1+2j)/3^j for every j>=H are <=delta0/8.
Process all demands through H, remove one maximum-rank free
cell z of rank >=2, and use h=zbba for the central lane,
zbbb for A23's fixed-high-density lane, and outside greedy for
the finite exceptions and low-density tail. The outside residual
mass is always >=7delta0/8. At sufficiently large j, ranks
<=floor((p-eta/2)j) have total full-tree mass less than this.
A higher-rank survivor therefore exists; at lower ranks greedy
selects only the binary digits of its demand, and higher selected
coins are charged at most one per low-density source term.
This gives O(n) outside cost, as previously proved. The A23
high lane includes pure-a words. The previous all-a plus one-b
suffix marker under z still avoids both lanes.

For all-even profiles head feasibility and all outside payments
follow from the contiguous stock beginning at rank zero.
No subgroup or UD assumption is needed in this case.

For an odd profile write u_j for the number of one-a source
words at length j and q_H=sum_{j<=H}u_j. There is just one
rank-zero term, b^m. A sufficient condition is:
(i) head greedy through H is feasible with contiguous residual
stock (from rank zero if H<m and from rank one if H>=m) and
its rank-one count c1(H)>=min(H,m)-q_H;
(ii) the effective budget

    q_H + sum_{j>H}(u_j mod 2) <= m-1.                   (5)

Before m the sole zero-rank branch is retained; at m it is
removed, after paying the even mixed portion. The outside
remaining mass bound forces a survivor of rank >=2 at each
later depth, so exactly u_j mod 2 rank-one coins are consumed.
All one-a terms stay outside z. Removing z does not change
c1(H). Thus the lower rank-one stock bound at later depths is

    c1(j)>=min(j,m)-q_H-sum_{H<i<=j}(u_i mod 2).

For j>=m it is positive by (5); before m the surviving rank-zero
branch and contiguous-stock invariant suffice even when the
right-hand side is negative. At m the odd term can be paid by
the rank-zero coin; the even portion has enough remaining
mass, since the total demand including the odd term does.
This proves exact payment and contiguous support inductively.
The bounded-depth head cost, all central/high/low cost bounds
and the constant marker cost are unchanged.

If <C> has infinite index, the prior
[rank-one stock theorem](subgroup-all-source-prefix-agent32.md)
gives (i) and total sum u_j<=m-1, hence (5).
For a finite orbit we establish (i) from its size in Section 6;
(5) follows from strict sum u_j<m. The nonstrict bound
sum u_j<=m follows already from all-bias Kraft at t down to
zero. Thus (5) also holds when sum u_j=m and some u_j>=2
for j>H. The unsaved saturated case is NOT silently included.

## 4. Finite lazy mixing and exact-type mixing

Let the finite action have d states. For t in a fixed compact
interval [alpha0,1-alpha0] containing p, let P_t be the
transition operator t U_a+(1-t)U_b on counting-measure l2,
where U_a,U_b are permutation matrices. Let S_t=(P_t+P_t*)/2.
The p-weighted expansion hypothesis transfers to a uniform
positive expansion constant for S_t on sets of size <=d/2:
each letter weight is bounded below by a fixed positive multiple
of its p-weight. All these matrices are doubly stochastic.

For completeness the finite Cheeger step does not use a
nonreversible spectral gap assertion. For nonnegative g supported
on at most d/2 states, the coarea/Cauchy-Schwarz argument in
Section 6 of the preceding theorem gives
<g,(I-S_t)g>>=h^2||g||^2/2. For real f subtract a median
and take its positive and negative parts; their supports satisfy
the size condition and their Dirichlet energies sum to at most
the energy of f. If f has mean zero then ||f-median||^2>=||f||^2.
Apply separately to real and imaginary parts. Thus
Re<f,(I-P_t)f>>=kappa||f||^2 on constants-orthogonal l2,
uniformly with kappa>0. For Q_t=(I+P_t)/2 the contraction
calculation gives ||Q_t f||^2<=(1-kappa/2)||f||^2.
Consequently there is fixed rho<1 such that, for every x,y,

    Q_t^s(x,y) <= 1/d+rho^s.                            (6)

Let T_{l,i}(x,y) be the transition matrix of a uniformly random
binary word of length l and exactly i a's. If theta=i/l is in
the compact interval, the binomial mass at its mode i is
>=1/(4 sqrt(l)), by the elementary mode estimate in the
preceding theorem. In Q_theta^(2l), exactly l non-hold moves
has probability >=1/(4 sqrt(2l)), by the same mode estimate.
Conditional on that event and on i a-moves, the non-hold word
is uniform of its type. Thus entrywise positivity in the
mixture and (6) imply

    T_{l,i}(x,y) <= 32 l (1/d+rho^(2l)).                 (7)

This uses neither nonlazy aperiodicity nor a bound on the
size of a phase subgroup. For comparison the same reasoning
without conditioning on i gives

    P_p^l(x,y) <= 4 sqrt(2l) (1/d+rho^(2l)).            (8)

To eliminate the growing prefactor at lengths k much larger
than log d, set l=ceil(B log(d+1)), with B fixed sufficiently
large. For k>=l and full type theta=A/k in a smaller compact
interval [2alpha0,1-2alpha0], expose the suffix beyond its
first l letters. The prefix's a-count I is hypergeometric.
Uniformly in k>=l,

    Pr(I/l outside [alpha0,1-alpha0])
        <= 2 exp(-2 alpha0^2 l).                       (9)

A short proof: for a population of k numbers z_j>=0 the
average product over l distinct draws is at most the l-th
power of the arithmetic mean. This follows by smoothing a
pair of entries at fixed sum: the elementary symmetric sum
changes only through their product with a nonnegative
coefficient. On the compact simplex, among maximizers choose
one of smallest squared deviation from the mean; smoothing
any unequal pair would increase the objective or reduce that
deviation. Hence all entries equal. Apply this inequality
with z_j=exp(t) on the a's and z_j=1 on the b's. The centered
log moment generating function is at most l*t^2/8, since
the second derivative of log(1-theta+theta*exp(t)) is at
most 1/4. Chernoff with t=+/-4alpha0 proves (9).

Conditioned on the actual suffix and I, the prefix is uniform
of type (l,I). Since the suffix is a permutation, for the full
word to end at y the prefix must end at one particular state.
Apply (7) on the good event, and 1 on the bad event. Choose B
so both rho^(2l) and the tail in (9) are <=1/d. We obtain

    T_{k,A}(x,y) <= C log(d+1)/d       (k>=l).

For k<l use (7) directly. Altogether, for all such central types,

    T_{k,A}(x,y) <= C k rho^(2k)+C log(d+1)/d.           (10)

All constants are uniform. Similarly for nonlazy root return
u_k(p), (8) applies at k<l. For k>=l use the maximum entry
bound of P_p^l, preserved under multiplying by any doubly
stochastic transition matrix. Therefore

    u_k(p) <= C sqrt(k) rho^(2k)+C log(d+1)/d  (k>=1).   (11)

The crucial feature is log d in the stationary error, NOT
sqrt(k) or k at arbitrarily late lengths.

## 5. Fixed deficit and the summable-type tail at large index

The UD concatenation argument also works for finite orbits
when truncated. Let S be source words of length <=L0, put
F_S=sum_{w in S} mu_p(w). For any integer R>=1 the literal
concatenations of r<=R source words are disjoint and return
to the root, with length <=R L0. Thus

    sum_{r=0}^R F_S^r <= sum_{k=0}^{R L0} u_k(p)
       <= C0+C R L0 log(d+1)/d,                       (12)

where C0=1+C sum_{k>=1} sqrt(k)rho^(2k) is fixed.
Choose R>4(C0+1), delta0=1/(4R), and
L0=ceil(C1 log(n+2)) so n*p^L0<=delta0.
Then choose the coefficient M in (1) large enough that
the last term in (12) is <=1. If F_S>=1-1/(2R),
each F_S^r>=1-r/(2R)>=1/2 by Bernoulli's inequality,
contradicting (12). The omitted source mass is at most
n*p^L0<=delta0, so delta>=delta0 for the full source.
This is a fixed positive deficit derived from the action
and n; no given slack hypothesis is needed.

Fix the central interval [p-eta,p+eta] within
[2alpha0,1-2alpha0]. Every source type word fixes the root,
so D_k<=max_A T_{k,A}(o,o) and (10) applies. For long
lengths the count cap alone is stronger: with H_min>0
the minimum binary entropy (natural logs) on the central
interval, the binomial mode estimate gives

    binom(k,A) >= exp(H_min*k)/(4 sqrt(k)),
    D_k <= 4 n sqrt(k) exp(-H_min*k).                  (13)

For L=ceil(C2 log(n+2)) with C2 sufficiently large, and
any J, the sum of D_k for J<=k<=L is at most

    C sum_{k>=J} k rho^(2k)+C L log(d+1)/d,

and for k>L it is at most 4n sum_{k>L} sqrt(k)exp(-H_min*k).
We only need the sum past one fixed J to be as small as
the reserve construction requires, not convergence uniformly
for all families with a fixed M. Choose the parameters in this
order: delta0 from (12), then H,h, then the required tolerance
in (4). Choose J large for the exponential first term and
all earlier cutoffs, C2 large for the last term (uniformly
for n>=1), and finally increase M to make the stationary
term smaller than the remaining tolerance. The deficit
estimate persists when M increases. This proves the exact
central allocation condition (4) at uniform fixed J,
including cases where L<J. There is no circular dependence
between M and the reserve parameters.

## 6. Odd head on large finite orbits

Increase M once more so d>2^(H+1). The subgroup generated
by all source words of length <=H is contained in the
root stabilizer, of index d in F(a,b). If the short subgroup
had finite index e>=d, its rank would be e+1 by the
Schreier graph Euler characteristic (2e edges, e vertices).
But it is generated by at most 2^(H+1)-2 positive words,
a contradiction. Hence it has infinite index.

Apply the earlier A32 head stock proof to the short subgroup.
At every depth j<=H the cutoff deficit is >=1/(12 sqrt(j))
for j>=1 by its infinite-orbit return theorem; at depths
<=4 use A62's author-level exact Parikh-stock theorem.
The same parity and cutoff computation gives

    R_j >= z_j+2(min(j,m)-q_j),

where z_j=1 until the odd depth and zero thereafter.
This statement also applies if b^m lies beyond H: in the
short head z_j=1 and min(j,m)=j. The rank-one stock induction
through H yields Section 3(i); if b^m occurs within the head,
its infinite-index strict rank-one bound makes rank one
survive. Thus (5) supplies all remaining odd feasibility
needed by the packing proof.

## 7. Scope

This gives a finite-index counterpart to the earlier
infinite-index linear classes, on large uniformly expanding
finite permutation orbits. It uses only action expansion and
its size relative to log n, literal code caps, UD for the
truncated concatenation bound, and the explicit odd condition.
In particular it allows arbitrarily many near-critical slopes.
Ordinary summability of central type densities is a separate
new exact allocation lemma usable with other sources of
density bounds. For example a uniform tilted return bound
u_k(t)<=M/(k^(3/2)*(log(k+2))^(1+eps)) on infinite orbits now
suffices (D_k<=4sqrt(k)u_k(A/k)); no positive polynomial
margin above exponent 3/2 is required.

The all-high-bias A23 theorem and prior A32/A62 head stock
inputs remain explicit author-level dependencies. The analytic
mixing and probability estimates are not fully kernel checked.
Independent persistent review and external priority are pending.
No original problem count changes.
