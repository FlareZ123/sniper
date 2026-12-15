# Adjacent two-spike cut coefficient and an infinite cap-one obstruction

**Status:** uniform author-level partial theorem; independent mathematical review and external-priority assessment pending. This is a separated-cone obstruction, not a counterexample to the original univariate Fomin–Kirillov–Macdonald conjecture and not a new complete-solution count.

## Theorem

Let (p,s\ge1), (q\ge3), and (1\le r\le q-2). Consider the profile of length (q+1) with (p) in block (r), (s) in block (r+1), and zero in every other block. Let
[
\Lambda=(p+s+q+1)!
\sum_{C\subseteq\{1,\ldots,q\}}(-1)^{q-|C|}
\prod_G\frac{k_G!}{(m_G+k_G)!},
]
where (G) runs over the consecutive groups induced by the cuts, (m_G) is the group mass and (k_G) its length. Put (a=r), (b=q-r-1), and (P=p+s). Then
[
\boxed{
\Lambda=(-1)^{q-1}\left[
\frac{(P+q+1)!\,ps\,a!b!}{(p+a+1)!(s+b+1)!}
-P(P+1)(q-1)!
\right].
}
]
The bracket is strictly positive. Consequently (operatorname{sgn}(\Lambda)=(-1)^{q-1}).

In particular, for every even (q), every adjacent two-spike profile with both spikes in interior blocks has a negative top separated coefficient and therefore admits no nonnegative separated representation whose (q) minority shifts all lie in ([0,1]).

## Proof

Use the zero-run cancellation identity from the single-spike calculation: the signed sum of all consecutive block decompositions of (n) zero entries is (1) for (n=0,1) and (0) for (n\ge2). Thus the zero runs outside the two spikes can survive only if each has length at most one.

Write (a=r) and (b=q-r-1); both are at least one. The group containing the first spike can absorb either (a) or (a-1) zeros to its left, and the group containing the second spike can absorb either (b) or (b-1) zeros to its right. For each pair (u\in\{a,a-1\}), (v\in\{b,b-1\}), there are exactly two possibilities: the two adjacent spikes lie in separate groups, or they lie in one common group. Their combined contribution, after removing the common sign ((-1)^{u+v}), is
[
D(u,v)=
\frac{(u+1)!(v+1)!}{(p+u+1)!(s+v+1)!}
-\frac{(u+v+2)!}{(P+u+v+2)!}.
]
Therefore the full cut sum is
[
\Lambda=(P+q+1)!(-1)^{q-1}
\big[D(a,b)-D(a,b-1)-D(a-1,b)+D(a-1,b-1)\big].
]

For (A_p(u)=(u+1)!/(p+u+1)!), direct subtraction gives
[
A_p(u)-A_p(u-1)=-\frac{p\,u!}{(p+u+1)!}.
]
The mixed difference of the joined-group term is the second backward difference of (f(n)=(n+2)!/(P+n+2)!); direct subtraction gives
[
f(n)-2f(n-1)+f(n-2)=\frac{P(P+1)n!}{(P+n+2)!}.
]
Substituting (n=a+b) yields
[
\Delta_a\Delta_bD=
\frac{ps\,a!b!}{(p+a+1)!(s+b+1)!}
-\frac{P(P+1)(a+b)!}{(P+a+b+2)!}.
]
Since (a+b=q-1), multiplication by ((P+q+1)!) gives the displayed formula.

It remains to prove strict positivity. The ratio of the first positive term in (Delta_a\Delta_bD) to the second is
[
R=\frac{ps}{P(P+1)}
\frac{\binom{P+a+b+2}{p+a+1}}{\binom{a+b}{a}}.
]
Vandermonde's identity contains the two strictly positive summands
[
\binom{P+2}{p+1}\binom{a+b}{a},\qquad
\binom{P+2}{p+2}\binom{a+b}{a-1},
]
so
[
R>\frac{ps}{P(P+1)}\binom{P+2}{p+1}.
]
Because (2\le p+1\le P), binomial unimodality gives
[
\binom{P+2}{p+1}\ge\binom{P+2}{2}.
]
Also (ps\ge p+s-1=P-1), and (P\ge2), whence
[
\frac{ps}{P(P+1)}\binom{P+2}{2}
=\frac{ps(P+2)}{2P}
\ge\frac{(P-1)(P+2)}{2P}\ge1.
]
Thus (R>1), proving (Delta_a\Delta_bD>0) and the sign assertion.

For a cap-one separated representation, the transformed leading coefficient is a sum of terms (c_\nu\prod_j(1-t_{\nu,j})), each nonnegative for (c_\nu\ge0) and (0\le t_{\nu,j}\le1). The negative coefficient for even (q) is therefore an obstruction.

## Reproducibility and scope

- `../sims/two_spike_adjacent96.py` computes the original cut coefficient by a full interval-partition dynamic program, not by the reduced four-term formula. It checks 7,920 profiles for (p,s\le12), (3\le q\le12), and every interior adjacent position; it also checks 20,736 strict mixed-difference inequalities exactly.
- `../sims/TwoSpikeAdjacent96.lean` kernel-checks the four-term/mixed-difference identity over bounded parameter ranges and a finite positivity grid using Lean 4.36.0 core only. It is finite arithmetic replay, not a formalization of the unbounded Vandermonde proof.

The theorem concerns only the top separated coefficient and the cap-one separated cone. It does not construct representations in the positive-sign cases or settle the original univariate integer shift-word problem. Independent review and external novelty comparison remain outstanding.
