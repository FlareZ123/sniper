# Total common-edge moments in one-color Hamiltonian completion

## The new bound

The one-color count of A143 only uses common edges inherited from the fixed
internal matching of the second color. It loses all information when every
edge of B crosses the colors. The following finite counting lemma controls
**all** common edges after the first color is exposed. It applies uniformly
to each matching B, and hence may be inserted into the existing marked-orbit
double count before the per-bin integer floor.

Keep the notation of `one-color-hamiltonian-agent143.md`. There are 2n labels,
one endpoint of each color per label; A0 matches equal labels across colors.
Let B be another perfect matching, with C=2q cross edges, l alternating
components of A0+B, and o odd half-length components. Assume n>=2 and q>=1.
Write U1,U2 for the label sets of the cross endpoints in the two colors, and
tau:U1->U2 for B's cross-edge bijection. The internal B matchings in the two
colors are P1 and P2, each with k=n-q edges.

Choose V1 uniformly among the S(n,q) first-color perfect matchings for which
P1+V1 contains no closed internal component, where

    S(n,q)=(2q-1)!! 2^(n-q) (n-1)!/(q-1)!.

The paths of P1+V1 pair the endpoints U1. Transporting that pairing by tau
and adjoining P2 gives the induced second-color matching B'. The induced
matching from A0 is A'=V1 on the common label set. Put X=|A' intersect B'|.
The number of choices of V2 completing both matchings into a Hamiltonian
cycle is at most H(n)R_n(n-X), with H and R exactly as in A143.

Thus any upper bound M on E[R_n(n-X)] gives the new cap

    S(n,q)/S(n,n) * M

on the fraction of color pairs Hamiltonian with both A0 and B. The old cap
remains available, so taking their minimum is harmless.

## Exact probabilities for a prescribed first-color edge

Let e be an unordered pair of labels. Define

    pI=1/[2(n-1)],
    pE=(q-1)/[(2q-1)(n-1)].

For e in P1 the probability that e belongs to V1 is zero, since it would
close an internal alternating component while q>=1. If both endpoints of e
are exposed (e subset U1), the probability is pE. For every other e not in
P1 the probability is pI.

Proof: prescribing an exposed-exposed edge removes one complete endpoint
path and gives S(n-1,q-1) completions, whose ratio to S(n,q) is pE. This
includes q=1, when the ratio is zero for n>1. If one endpoint is exposed,
contract its edge and the incident internal P1 edge, moving the exposed
endpoint to the remaining endpoint. If both endpoints are internal and lie
on distinct P1 edges, contract through e and join the other two endpoints
by a new internal P1 edge. Both operations give a bijection with
S(n-1,q) completions and hence probability pI. The impossible q=n instances
of these latter cases never occur.

Conditionally on a prescribed edge of either of the latter two types, the
induced pairing of the original exposed labels remains uniform: the above
contraction merely relabels a moved endpoint, and the S(n-1,q) path count is
the same for every pairing. For an exposed-exposed edge e, that exposed pair
is fixed and the induced pairing on the remaining 2q-2 labels is uniform.

## Exact formula for E[X]

For an internal second-color edge e in P2, its contribution is zero if
e in P1, pE if e subset U1, and pI otherwise.

For a pair e subset U2, it contributes a common cross-induced edge precisely
when e belongs to V1 and tau^-1(e) is paired in the induced pairing on U1.
Its contribution is therefore:

* pE if e subset U1 and tau^-1(e)=e;
* pE/(2q-3) if e subset U1 and tau^-1(e) is disjoint from e;
* zero if e subset U1 and the two pairs intersect in exactly one label;
* zero if e is an internal edge of P1;
* pI/(2q-1) in every remaining case.

The second case can only occur for q>=2; when q=1 it is absent. These cases
are disjoint and exhaustive. Summing them and the internal-edge
contributions is an exact, polynomial-time formula for E[X] for the
particular matching B. No independence of different common-edge events is
used.

## A bound using only the existing marked-census invariants

The q=1 case immediately gives E[X]<=n/[2(n-1)]. Suppose q>=2. Set

    h=|U1 intersect U2|,
    f=#{i in U1:tau(i)=i},
    t=#{two-cycles of tau},
    u=#{i in U1 intersect U2:tau(i) in U1 intersect U2, tau(i)!=i}.

There are a=binom(f,2)+t pairs e in the automatic pE case. Among pairs in
U1 intersect U2, exactly

    v=f(h-f)+u-2t

have a one-label overlap with their inverse images. Consequently, writing
w for the number of P1 edges wholly contained in U2, the exact cross part
of the mean is

    a pE + [binom(h,2)-a-v] pE/(2q-3)
      + [binom(2q,2)-binom(h,2)-w] pI/(2q-1).

For the first term in v choose one fixed label and one nonfixed label. All
other one-overlap pairs correspond to a directed nonfixed tau edge within
the intersection, except the two arrows of a tau two-cycle, which give a
two-overlap pair and were already counted in a.

Every fixed point gives an odd singleton component of A0+B; every tau
two-cycle gives an even component of half-length two. Hence

    0<=f<=min(o,h),
    0<=t<=min(l-o,floor((h-f)/2)).

Also max(0,4q-2n)<=h<=2q. A partial bijection between U1 and U2 has at least
2h-2q arrows from their intersection into itself, so

    u>=max(2t,2h-2q-f,0),
    v>=f(h-f)+max(0,2h-2q-f-2t).

Drop w>=0 and bound the internal contribution by k pI. With

    D0=2(2q-1)(2q-3)(n-1),

we obtain

    E[X] <= n/[2(n-1)] + W/D0,

where

    W=binom(h,2)+4(q-1)(q-2)[binom(f,2)+t]
      -2(q-1)[f(h-f)+max(0,2h-2q-f-2t)].

For fixed h,f this expression is nondecreasing in t, including q=2.
Therefore take t=min(l-o,floor((h-f)/2)), then maximize W over the stated
finite ranges for h,f. This produces the exact rational bound
`refined_mean_bound(n,l,o,C)` in the accompanying implementation. The
ranges are a relaxation of actual matching constraints, so their maximum
is a valid uniform upper bound, without any realizability assumption.

A simpler closed bound, useful for independent comparison, is

    E[X] <= (n-q)/[2(n-1)] + q(q-1)/[(2q-3)(n-1)]
      + [binom(o,2)+l-o](q-1)(2q-4)
          /[(2q-1)(2q-3)(n-1)].

It follows by discarding overlap exclusions and replacing the number of
automatic pairs by binom(o,2)+l-o. The implementation checks the refined
bound is no larger on its literal diagnostic cases.

## Transfer from a mean bound to Hamiltonian counts

Let G be the least concave majorant, on [0,n], of the n+1 exact values

    (x,R_n(n-x)), x=0,...,n.

These values are nondecreasing, so G is nondecreasing. For a finite random
variable X and any mu>=E[X], Jensen's inequality for the piecewise-linear
concave G gives

    E[R_n(n-X)] <= E[G(X)] <= G(E[X]) <= G(min(mu,n)).

The implementation constructs G using exact rational slope comparisons;
this is an elementary finite linear-programming upper envelope, not a
floating-point optimization. At n=45 the envelope is just the chord from
(0,R_45(45)) to (45,1). The implementation does not assume this holds at
other orders.

For example n=45,l=20,o=2 gives old/new rational caps with approximate
display values as follows: C=20, .07017/.06708; C=40, .11793/.09663;
C=60, .18615/.11863; C=80, .36503/.13710; C=90, 1/.14544.
The decimals are only illustrations; all census floors use exact fractions.

## Reproducible checks and scope

`common_edges117.py` implements the literal induced matching, exact mean,
invariant bound, concave envelope and modified `combined_bins` census.
Its default diagnostics enumerate all B at n<=2, plus deterministic random
B samples (seed 117+n): 1,000 each at n=3,4 and 100 at n=5. For each B every
first-color matching is enumerated and the exact mean identity is checked.
Separately, exhaustive n=3 checked all 10,170 B with positive cross count
and every one of the 15 first-color matchings. All checks passed locally.
These are implementation diagnostics; the proof above supplies the
all-order counting argument.

This establishes a new bound in the existing finite existence calculation.
By itself it does not yet assert a smaller-order dijoin witness, a full
replay of the inherited rank argument, or a further original-problem count.
