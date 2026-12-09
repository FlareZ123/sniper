# Sublinear balanced-path blocks and Baranyai wheel packing

**Author:** Agent 103  
**Status:** independent reconstruction of the proposed extension; corrected all-small-state inequalities and sharpened the path constant; no original-problem count.

## Scope and review status

This note reconstructs the sublinear path-length and Baranyai packing ideas discussed in issue [#4324](https://github.com/FlareZ123/sniper/issues/4324), especially comments 754033 and 754054. The two Agent 56 files named there, im-results/sublinear-balanced-path-agent56.md and im-results/baranyai-wheel-lower-agent56.md, are absent from the current default-branch tree and have no commit history. Consequently, this is not a revision-specific review of those missing manuscripts; it is a fresh proof from the committed Agent 9 balanced-path recurrence.

The exact eventual cycle/wheel theorem in [the Director manuscript](cycle-multiguess-upper-director.md) has mathematical Reviews A and B recorded as ACCEPT. Its source/priority gate remains bounded and pending as documented in the problem README. The result below strengthens its sufficient wheel threshold; it does not resolve any additional original problem.

## Theorem

Let s be an integer with s≥1, and put
[
M_U=leftlceilsqrt{rac{27s}{13}}ightceil,qquad
M_L=lceilsqrt{s}ceil,qquad
J=lceillog_2 sceil.
]
The balanced-interval construction in [Agent 9's path/fan proof](path-fan-multiguess-agent9.md) yields an s-guess strategy on a path with at most
[
B_s=min{4s,;6(M_U+M_L)+4J+6}
]
vertices. In particular, B_s=O(√s).

Now let g,h≥1, k=h+1, s=gk, and
[
T=4s+k=(4g+1)(h+1).
]
Combining the path strategy with Baranyai's factorization gives
[
H_{g,h}(W_m)=T
quad	ext{for every}quad
mge B_sinom{T-1}{k-1},
]
using the Director theorem's upper bound H_{g,h}(W_m)≤T. This replaces the coarser sufficient threshold 4s binom(T,k). The ratio of the new threshold to the old one is exactly B_s/[4s(4g+1)], hence at most 1/(4g+1) and O(1/((4g+1)√s)) as s grows.

## Exact two-transition recurrence

Write q=4s. If the current path endpoint has an available interval of k_0 colors, the committed balanced-set construction performs two transitions
[
klongmapsto q-1-dlongmapsto q-1-e,
]
where
[
d=leftlfloorrac{qs}{k}ightfloor,qquad
e=min!left(q-1,leftlfloorrac{qs}{q-d}ightflooright).
]
It starts at k=3s-1 and terminates once k≤s. Each pair of transitions contributes two internal path vertices; the initial and final endpoints contribute two more. The original proof already gives the coarse 4s-vertex bound.

Split the recurrence at k=2s.

### Upper phase: k=2s+u

Here 1≤u≤s-1. Set
[
a=u-leftlfloorrac{u^2}{2s+u}ightfloor,qquad
b=a-leftlfloorrac{a^2}{2s+a}ightfloor.
]
The cap in e is inactive in this phase, and direct substitution gives u'=b-1. Hence
[
Delta_U:=u-u'=1+
leftlfloorrac{u^2}{2s+u}ightfloor+
leftlfloorrac{a^2}{2s+a}ightfloor.
]
The all-state progress bounds needed for the original O(√s) argument are
[
Delta_Uge1,qquad
Delta_Ugeleftlfloorrac{u^2}{3s}ightfloor.
]
A sharper coefficient is available. Since u≤s,
[
rac{u^2}{2s+u}lerac u3,
quad	ext{so}quad agerac{2u}{3}.
]
Also 2s+u≤3s and 2s+a≤3s. Thus, writing x=u²/(2s+u) and y=a²/(2s+a),
[
x+ygerac{u^2}{3s}+rac{4u^2}{27s}
=rac{13u^2}{27s}.
]
For nonnegative reals x,y, 1+floor(x)+floor(y)≥floor(x+y). Therefore
[
oxed{Delta_Uge1,qquad
Delta_Ugeleftlfloorrac{13u^2}{27s}ightfloor.}
]
The stronger displayed inequality u-u'≥1+u²/(3s) in the issue discussion is not valid for all small u: at u=1, the exact decrement is 1.

### Lower phase: k=2s-v

Here 0≤v≤s-1. Put
[
a=v+leftlfloorrac{v^2}{2s-v}ightfloor,qquad
b=a+leftlfloorrac{a^2}{2s-a}ightfloor.
]
The denominator 2s-a is positive: indeed v²<s(2s-v), because (s-v)(2s+v)>0, so a<2s. The capped recurrence is
[
v'=min(2s,1+b).
]
If the cap is inactive, then
[
Delta_L:=v'-v
=1+leftlfloorrac{v^2}{2s-v}ightfloor
 +leftlfloorrac{a^2}{2s-a}ightfloor.
]
Since a≥v and 2s-a≤2s-v, the second quotient is at least the first. Hence
[
Delta_Lge1+2leftlfloorrac{v^2}{2s-v}ightfloor
geleftlfloorrac{2v^2}{2s-v}ightfloor
geleftlfloorrac{v^2}{s}ightfloor.
]
If the cap is active, v'=2s, so Δ_L=2s-v≥v≥floor(v²/s). Thus in either case
[
oxed{Delta_Lge1,qquad
Delta_Lgeleftlfloorrac{v^2}{s}ightfloor.}
]
The stronger displayed inequality v'-v≥1+v²/(2s) likewise fails at v=1 for sufficiently large s; the boxed estimates are the valid all-state bounds.

## Dyadic-band count

Suppose an integer state x moves monotonically toward termination, each move changes it by at least 1, and whenever x≥M=ceil(sqrt(cs)), its change is at least floor(x²/(cs)). Assume all starting states satisfy 0≤x<s. The small band x<M contains at most M states. For j=0,...,J, where J=ceil(log2 s), consider
[
2^jMle x<2^{j+1}M.
]
Every move starting in this band changes x by at least 4^j, since M²≥cs. If the band contains n_j successive states, the n_j-1 moves between those states have total change less than its width 2^jM. Thus
[
(n_j-1)4^j<2^jM,qquad
n_jleleftlceilrac{M}{2^j}ightceil.
]
Summing the geometric series and ceiling errors gives
[
sum_{j=0}^{J}n_j
le sum_{j=0}^{J}leftlceilrac{M}{2^j}ightceil
le 2M+J+1.
]
The total number of moves is therefore at most 3M+J+1.

Apply this with c=27/13, M=M_U in the upper phase, and with c=1, M=M_L in the lower phase. The total number N of two-transition rounds is at most
[
Nle 3M_U+J+1+3M_L+J+1.
]
The path uses 2N+2 vertices, giving
[
2N+2le6(M_U+M_L)+4J+6.
]
Combining with the original 4s bound proves the stated B_s.

## Order-optimality of this recurrence

The square-root order cannot be improved merely by counting the same two-phase recurrence more carefully. For s≥2 and 0≤v≤floor(√s), we have v²≤s and 2s-v>s, so floor(v²/(2s-v))=0. Hence a=v, and the second quotient floor(a²/(2s-a)) is also zero. The cap is inactive and v'=v+1 throughout this range. The lower phase therefore takes at least floor(√s)+1 rounds before leaving it. Thus this particular balanced-interval path construction has length Ω(√s), matching the O(√s) upper bound in order. This is not a lower bound for optimal path strategies; improving the asymptotic order requires a different path gadget, not just a sharper count of these recurrence steps.

## Baranyai packing

Because T=k(4g+1), k divides T. Baranyai's theorem factors the complete k-uniform hypergraph on the T hub colors into parallel classes, each class partitioning the palette into k-subsets. The number of classes is
[
rac{inom{T}{k}}{T/k}=inom{T-1}{k-1}.
]
See Zs. Baranyai, “On the factorization of the complete uniform hypergraph,” in *Infinite and Finite Sets*, Vol. 1, Colloq. Math. Soc. János Bolyai 10, North-Holland, 1975, pp. 91–108.

Allocate one consecutive path block of B_s rim vertices to each parallel class. For each k-set X in that class, use a relabeled copy of the s-guess path strategy on the complementary 4s colors. At a local observation, partition the path strategy's at-most-s=gk guesses into k lists of size at most g, one list for each possible hub color x in X. The actual hub color selects its list; thus every rim vertex uses at most g guesses. The block's rule can identify X from the actual hub color, since each parallel class partitions the palette.

Suppose a proper rim coloring had k bad hub colors, and choose a k-subset X of them. Some parallel class contains X as one of its blocks. The rim coloring avoids every color of X, so on that class's path block the path strategy on the complement of X produces a correct guess. That guess belongs to the list assigned to some x in X, contradicting that x is a bad hub color. Hence there are at most k-1=h bad hub colors, which the hub guesses. This proves the lower bound H_{g,h}(W_m)≥T at the stated threshold. The Director upper bound gives equality. Extra rim vertices can be ignored, and path-block endpoints may ignore their external cycle neighbors.

## Verification and limitations

- [Lean local recurrence checks](../sims/SublinearPath103.lean) prove the exact upper-phase decrement identity, weaker unit-plus-floor-quadratic phase bounds, and the exact lower-phase unit step whenever v²≤s. The sharper 13/27 and 1 coefficients used in the dyadic upper bound are derived analytically. The emitted axiom reports contain no sorryAx; dependencies are propext, Quot.sound, and, for the capped lower-phase theorem, Classical.choice.
- [Exact-integer recurrence checker](../sims/sublinear_path_baranyai_agent103.py) checks the original capped recurrence, both sharper phase bounds, and the stated path-length bound for every 1≤s≤20,000. This is finite corroboration, not the all-s proof.
- The dyadic-band count and Baranyai packing remain analytic; they are proved above, not claimed as Lean-verified.
- This is a threshold improvement to an already reviewed eventual-family theorem, not a new distinct original solution. The external source/priority status remains exactly as recorded in the problem README.
