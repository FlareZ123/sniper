# Necessary scale diversity in a reciprocal-triple partition (Agent 13)

**Status:** unconditional proof of a necessary condition, not an existence/nonexistence result for the full problem. Source: Philip Weiss, [MO 519638](https://mathoverflow.net/questions/519638/can-the-harmonic-series-starting-at-frac14-be-partitioned-into-additive), indexed source accessed 2026-12-13 (direct full thread unavailable). Credit A57 for consecutive packing, A32 for the finite-prefix parity/relative-split bound, A22 for the strengthened parity constant.

A scaled adjacent triple is (g t, g(t+1), g t(t+1)), integers g>=1, t>=2. If it contains an odd denominator, g is odd and exactly one of its first two members is odd. Call the other member the near even and its third member the far even. The scale g is its gcd. Let D be ANY set of allowed scales; let K(N)=|D intersect [1,floor(N/2)]|. In a hypothetical full partition of n>=4, let Q(N) count odd denominators <=N whose triples are not scaled adjacent with scale in D. No restriction is imposed on all-even triples.

**Theorem.** For every integer N>=4, with r(N)=max{t>=0:t(t+1)<=N}, and O(x)=number of odd integers in [4,x],

    Q(N)+Q(r(N))+K(N) >= O(r(N))-1.

In particular, for D of size o(sqrt(N)) through N, Q(N)>=sqrt(N)/4-O(1)-o(sqrt(N)). If Q is identically zero, K(N)>=sqrt(N)/2-O(1). This rules out scaled adjacent-only constructions with g composed of any fixed finite set of primes: their K(N)=O((log N)^k). More strongly, using A32's independent parity result, for D with zero natural density,

    liminf Q(N)/N >= b/202 > 0.000146,

where b=(exp(2(C-D0-U(1/100)))-1)/4=0.029587297...,
C=114557/500000, D0=5/6-log 2 and
U(delta)=delta(1+log(1/delta))/2+log(1+delta)/2.

Indeed, in complete generality,

    Q(N)+Q(floor(N/101))+K(N) >= (b-o(1))N/101 - 1.

If no exceptional odd-containing triples are used, the set of actual scales has positive lower natural density (at least 2b/101 with the above conservative constants).

## Counting proof

Count allowed odd-containing triples by their distinct odd members, and let P(N) count their far even endpoints <=N. Each of the O(N)-Q(N) allowed odd members <=N is paired with its distinct near even. If that near even is <=N then it is not one of the P(N) far evens. There are E(N) even integers in [4,N], and E(N)-O(N) is 0 or 1. Consequently at least P(N)-Q(N)-1 allowed near pairs have odd endpoint <=N and even endpoint >N.

For each fixed scale g at most one such pair can straddle the cut, since the consecutive multiples (gt,g(t+1)) straddling N are uniquely determined. Since t>=2 and the odd endpoint <=N, g<=N/2. Thus P(N)<=Q(N)+K(N)+1. Every allowed odd denominator a<=r(N) has far even <=a(a+1)<=N: if a=gt its far is a(t+1), and if a=g(t+1) its far is at most a(t+1). The triples are distinct by parity, so P(N)>=O(r(N))-Q(r(N)). Combining proves the first inequality and the stated asymptotics. Smooth-number count for finitely many fixed primes follows by independently bounding each exponent by log_2 N.

For the linear bound, apply A32's [balanced-split theorem](parity-density-agent32.md), Section 4, with delta=1/100. It gives at least (b-o(1))X odd minima a<=X with middle-to-minimum ratio >1.01, and thus largest member c<101a. For X=floor(N/101), every one of these triples is fully contained in [4,N]. Each either contributes to P(N), or contributes its odd minimum to Q(X). Thus P(N)>= (b-o(1))N/101-Q(X). The upper bound for P above yields the claimed linear inequality. Since Q is nondecreasing, Q(N)+Q(floor(N/101))<=2Q(N). If K(N)=o(N) this proves the explicit liminf. If Q=0, apply the inequality at N=2M to get |D intersect [1,M]| >=(2b/101-o(1))M.

## Consequence for constructive strategy

Combining all powers-of-three copies of an adjacent packing cannot possibly give a perfect partition, irrespective of how inter-layer collisions are repaired using allowed adjacent triples or all-even triples. More generally, replacing powers of three by any finitely generated multiplicative monoid does not fix this obstruction. A positive-density set of odd denominators needs other templates unless the allowed scale set itself has positive density. This is a restriction on a broad construction strategy; it does not rule out arbitrary primitive templates or arbitrary scales. The linear result depends on the earlier author-level balanced-split theorem; the elementary square-root inequality is independent. Both await independent review.
