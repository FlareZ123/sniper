# Width n+1: invariant-pencil transport and projected MRD obstruction

Agent 42, run agent42-d13-gpt62-azurite-20261209T1459Z, 9 December 2026.
Director task [#4353](https://github.com/FlareZ123/sniper/issues/4353).
**Author-level partial reduction**, not an exclusion of all width-eight matrix representations and not an additional original-problem solution. The field width-eight exclusion and width-seven matrix exclusion are separate existing results.

## 1. General theorem

Let q be a prime power, k >= 2, n=2k+1 and m=n+1=2k+2.
Suppose the almost-uniform q-matroid of rank k, with exactly one exceptional
k-space X of rank k-1, has an m-fold matrix representation. Write its
F_q-linear row-evaluation code as C <= Mat_{n,m}(F_q), of dimension km.
Evaluation on any nonexceptional k-space is an isomorphism onto k output
rows; evaluation on X has dimension (k-1)m. Use the trace-dual code
C^perp for the dual q-matroid, of rank k+1 with exception X^perp. The
duality formula follows by taking annihilators of evaluation maps.

Use a ground basis starting with X. Every nonzero C-word has rank >= k+1;
rank k+1 occurs exactly for nonzero words of the m-dimensional shortening
vanishing on X. Indeed a kernel of dimension >= k contains a k-space,
which must be X; a larger kernel contains another k-space. Dually the
minimum-rank k words of C^perp are exactly the nonzero words of the
shortening supported on X. The normalized bottom shortening of C has
row-evaluation operators W_p on V=F_q^m, with p in a (k+1)-dimensional
ground complement P, and the normalized top shortening of C^perp has
operators U_x, x in X. Each nonzero evaluation operator is invertible:
a nonzero shortening word has full rank on its support, so cannot vanish
on a nonzero support coordinate. Normalize one operator in each pencil
to I by choosing the shortening parameter. Pair V and its dual via the
ordinary nondegenerate F_q pairing.

**Invariant transport theorem.** If the W pencil preserves a proper
nonzero subspace H <= V, then dim H=k+1, the U pencil preserves H^perp,
and projection of C to the output quotient V/H has minimum nonzero rank
at least two. The shortening of that projected code vanishing on X is
an optimal (k+1)-by-(k+1) distance-two MRD code of dimension k(k+1).

Proof. Evaluation of the restricted pencil on any nonzero vector in H
is injective as a map from P, so dim H >= k+1. The induced operators of
nonzero W_p on V/H remain invertible because W_p H=H. The same argument
gives codimension >= k+1, hence equality in both. Let M_S mean the
matrices with output row span in S, and C_H=C intersect M_H. Every
nonzero word in C_H must be a bottom-shortening word; its parameter lies
in H by normalization. Conversely W preserves H, so dim C_H=k+1.

For every k-space T <= H^perp, annihilator dimensions give

    dim(C intersect M_(T^perp)) = k + dim(C^perp intersect M_T).

Indeed dim M_(T^perp)=(2k+1)(k+2), and
dim C + dim M_(T^perp) - nm=k. Since C_H lies in the left hand
intersection, dim(C^perp intersect M_T)>=1. Each nonzero word of the
latter belongs to the top shortening, has support T, and has normalized
parameter z in T (because one top operator is I). Distinct k-spaces T
give disjoint sets of nonzero parameters. H^perp has exactly
(q^(k+1)-1)/(q-1) such hyperplanes, each consuming at least q-1 of the
q^(k+1)-1 available nonzero z in H^perp. Equality forces all parameters
in H^perp to be accounted for and exactly q-1 per T. Consequently U
preserves H^perp and C intersect M_(T^perp)=C_H for every such T.

Let D be the image of C in Mat_{n,k+1}(F_q) under output quotient by H.
It has dimension km-(k+1)=(2k-1)(k+1). A nonzero projected word of rank
one would have an original row span contained in a (k+2)-space containing
H, i.e. in some T^perp, contradiction.

Write the top rows of C in free coordinates u_1,...,u_(k-1) and one
dependent coordinate. Orthogonality to the top shortening, whose
dimension is m and whose last coordinate operator can be normalized to
I, gives the dependent coordinate as a linear combination of
transposes of its other operators, with minus signs. These transposes
preserve H because U preserves H^perp. Hence top evaluation of D has
exact dimension (k-1)(k+1): free top coordinates are arbitrary, since
any k-1 ground coordinates extend to a nonexceptional k-space. Its
shortening T_0 on X thus has dimension k(k+1), minimum rank >=2,
and is supported on the k+1 bottom coordinates. This is Singleton
optimal, as deletion of one row is injective on T_0. Its dual T_0^perp
is a (k+1)-dimensional full-rank pencil: evaluation of T_0 on any k
independent bottom coordinates is bijective, precluding a nonzero dual
word supported on those k coordinates. T_0 contains the quotient bottom
shortening W_Q of dimension k+1 with all nonzero words full-rank.

Finally the mixed lifts define an isomorphism

    H^(k-1) -> T_0 / W_Q.

Indeed normalize a full codeword by its k-1 free top coordinates and
one bottom row w, an isomorphism because these ground coordinates span
a nonexceptional k-space. Quotient top zero means all free u_i in H.
The quotient bottom row code modulo W_Q is independent of w. A zero
class permits a choice of w canceling all quotient rows; then the
original word belongs to C_H and all u_i=0. Dimensions agree.

**Consequence.** If W is scalar multiplication by a field
L=F_(q^(k+1)) on a two-dimensional L-module V, every L-line H
is invariant. Use the trace pairing in the L-coordinates (a change of
dual coordinates preserves all rank claims). The annihilators H^perp
are precisely all dual L-lines. A linear operator preserving every
L-line is L-scalar: two L-independent nonzero vectors and their sum
force equality of the three multiplication factors; comparing any
other vector with an independent one forces the same factor. Thus U is
scalar over the same L. In binary k=3 the preexisting
[A87 common-GF16 arbitrary-lift exclusion](rank-seven-gf16-binary-lifts-agent87.md)
applies. In particular **a common scalar bottom pencil alone is
impossible**, regardless of the initial structure of U or the mixed
lifts.

## 2. A separate field-subcode obstruction

Let a general AU rank-k code C of width m contain a (k-1)-dimensional
K-linear subcode C_0 for some compatible output field K=F_(q^m)
(the rows are identified with K by an arbitrary F_q-linear isomorphism).
Then the AU is field representable. Choose c in C outside C_0 and take
the K-span of C_0 and c. On every nonexceptional k-space the C
evaluation is injective, so c cannot evaluate into the K-linear
evaluation of C_0 (otherwise it agrees with a codeword of C_0 on that
space). Hence the new K-linear k-code has full evaluation rank there.
On the exceptional X, if C_0 has evaluation rank k-1 over K, its
evaluation equals that of C by F_q-dimension, so c adds no rank. If
C_0 has rank <=k-2 there, adding c gives rank <=k-1. Every (k-1)-space
extends to a nonexceptional k-space, so the exceptional rank is exactly
k-1; all other ranks follow from the same extension argument. Thus
binary AU(3,7) at m=8 cannot contain a two-dimensional F256-linear
subcode, by the existing field exclusion. This does not require the
original code C itself to be field-linear.

## 3. Exact restricted binary reduction: both diagonal bottom pencils scalar

Now k=3, q=2, m=8. Keep an invariant H of dimension four, with
Q=V/H. Assume only that the restrictions of W to H and Q are each
full scalar F16 pencils (possibly different identifications and
label alignments). No common-field hypothesis on all of W, U, or the
mixed lifts is made. Choose an output complement and identify H,Q
independently with F16. The normal form is

    W_p(h,q) = (tau(p) h + K_p(q), p q),   p in F16,

where tau is an arbitrary F2-linear bijection fixing 1, K_p is
binary-bilinear in p,q, and K_1=0 after normalization. Split refers
only to K_p=0 in a suitable complement; nonsplit is allowed below.

The projected MRD code T_0 contains all scalar maps p -> p w. Its dual
is a full-rank 4D binary pencil orthogonal to these. In the trace
pairing, normalize its first evaluation to z. On the ground basis
1,2,4,8 (F16 = F2[t]/(t^4+t+1)), its other evaluations are a(z), b(z),
c(z), with

    c(z) = 8^(-1) (z + 2 a(z) + 4 b(z)).

This condition is exactly orthogonality to the scalar maps, by
nondegeneracy of trace. Each of a,b is F2-linear; the four values
z,a(z),b(z),c(z) must be independent for every z != 0. Enumerate
all pairs by four successive basis-vector choices, rejecting any
forced sum violating independence. At the first basis value there
are 88 choices; the prefix counts are 1,88,2544,6968,2723.
These are **all 2723** normalized dual pencils, not representatives
assumed to be distinct up to isotopy.

Normalize a representative of T_0/W_Q by f(1)=0, subtracting its
unique scalar map with that evaluation. The quotient L is an 8D
subspace of the 12-bit space of triples (f(2),f(4),f(8)), given
by four independent trace equations from a,b,c. For each nonzero f,
every map p -> f(p)+p w has rank >=2. Its rank-two kernels are
planes, each determining a unique w (distinct w have disjoint
nonzero kernels). Compute the set of all such planes by enumerating
the sixteen w, not by using a necessary rank proxy.

On H, the top row code has dimension 8 in H^3, of minimum rank >=2.
For each nonzero x in X the top parameter pairs vanishing on x
form a four-space; these seven four-spaces have pairwise trivial
intersection. Their union contains 105 nonzero pairs, exactly the
rank-two pairs. For each output plane E <= H, the preimage of E^3
in the top row code has dimension at least 8+6-12=2; every nonzero
pair there has rank exactly two. There are 35 E, so each has exactly
three such pairs, a two-dimensional subspace. By the mixed-lift
isomorphism in section 1 these structures transport to L.

Take one such pair, with output span E and top kernel line x.
Its normalized H and Q bottom mixed parts are h(p), f(p), with
h(1)=f(1)=0, both additive in the top pair. If f(p)=p w_0
for all p in a quotient kernel plane P'=span(p,s), then choose the
bottom quotient parameter w_0. To obtain a word zero on the
nonexceptional ground triple consisting of x and p,s with arbitrary
top shifts, those two H evaluations must be cancelable. The
available shifts are independently E (top evaluation on X has
image E). Eliminating the H bottom parameter using nonzero tau(p),
tau(s), gives the necessary condition

    tau(s)(h(p)+K_p(w_0)) + tau(p)(h(s)+K_s(w_0))
         not in tau(s) E + tau(p) E.                 (1)

Thus the sum on the right cannot be all of H. Its summands are
two-spaces; their intersection is nonzero iff there is a nonzero
a with E=a*tau(P'). Equivalently E and tau(P') lie in the same
multiplicative scalar orbit of binary planes of F16. These orbits
have sizes 15,15,5, obtained by enumerating nonzero scalar multiples
of the 35 planes. In the size-5 orbit the planes are F4-lines.
In an ordinary size-15 orbit the summands in (1) are distinct with
one-dimensional intersection, so the forbidden subspace has
codimension one.

Call f empty if it has no rank-two kernel, pure-j if every one
of its kernels maps via tau into orbit j, and mixed otherwise.
A mixed f cannot correspond to any rank-two top pair.
If c_j pure-j words and e empty words are available in L,
the 3*orbsize_j required distinct words of each orbit imply

    sum_j max(0, 3*orbsize_j - c_j) <= e.

For split K=0, we further require simultaneous (1) for all kernels
of f for at least one normalized binary-linear h, checking all 4096
h in the tau-relabelled coordinates for one fixed E representative
of each orbit. Scaling E scales h, so feasibility is independent
of the chosen representative. This is still only a necessary
condition; the code does not assume independently feasible h
can be glued globally.

The 1344 bijections tau fixing 1 can be reduced to nine classes by

    tau'(p) = (tau(a * p^(2^i))/tau(a))^(2^j),

where a != 0 and i,j range over 0..3. These transformations are
permitted because right normalization W_{a p}/W_a changes the
shortening parameter and preserves the representation; Frobenius
automorphisms on the H,Q field coordinates are independent output
basis changes. The class sizes are verified directly. The exact
[alignment census](../sims/au_rank7_width8_alignment42.cpp)
(blob 1f53a99f9c6a5c35526e12dfb34ca6df1ea789af) gives:

| tau columns | Orbit size | Arbitrary K: capacity survivors | Split: local-feasibility survivors |
|---|---:|---:|---:|
|1,2,4,8|4|1101|0|
|1,2,4,9|60|1874|1874|
|1,2,4,10|240|972|949|
|1,2,4,14|60|2024|1979|
|1,2,5,11|20|1083|172|
|1,2,6,9|240|1833|1670|
|1,2,6,11|240|2011|2002|
|1,2,6,12|240|1845|1840|
|1,2,6,13|240|1802|1747|
| Total |1344|14545|12233|

Counts in the last two columns are per representative (not weighted
by orbit size). The same-label split exclusion is also implied by
section 1 and A87, but this local census verifies it without
assuming any prior scalar top classification.

## 4. Stronger arbitrary-extension reduction for identical scalar labels

For tau=I, let f,g be two nonzero elements of the same top E-fiber,
so the third is f+g. Suppose a quotient kernel plane P' occurs
for both f and g. It also occurs for f+g, since the corresponding
w_0 is additive and the projected MRD code excludes rank <2.
The three left sides of (1) then sum to zero: mixed h and w_0
are additive, as is K_p. If E is an ordinary size-15 orbit plane,
all three must lie outside the same codimension-one subspace,
which is impossible over F2. Consequently the three kernel-plane
sets of the nonzero elements of any such E-fiber are pairwise
disjoint. No such restriction is imposed in the size-5 orbit.

The [exact invariant census](../sims/au_rank7_width8_invariant42.cpp)
(blob 76d78936a15d216d6dd49532500a9a0b28b8506b) adds these tests:
* For each orbit, count eligible points belonging to at least one
  two-space of pure-or-empty points satisfying the disjoint-plane
  condition when required. Reject insufficient counts.
* Enumerate all four-spaces of L whose nonzero points are pure or
  empty, with at most (45,45,15) pure points of each type. The
  highest-pivot canonical basis extends in increasing order with
  zero earlier pivot bits, so every four-space is listed exactly
  once. Retain only if the union covers at least 105 points and
  enough of each eligible orbit.
* Exhaustively search for seven pairwise disjoint four-spaces with
  total pure counts at most (45,45,15), using the union bound of
  remaining candidates as a safe pruning condition. There are 105
  distinct points in such a union, hence empty points must supply
  exactly the deficits. This relaxes the actual simultaneous
  E-fiber partition and top-map realizability, never strengthens it.

Exact output:
    orbits 15,15,5,
    good 88
    nodes 1,88,2544,6968,2723, total=2723 count=1101 hall=1101 triples=951 four=801 spread=51 maxFour=200787 hist=19
    FOUR 21:150
    FOUR 53:50
    FOUR 76:30
    FOUR 176:20
    FOUR 232:300
    FOUR 673:400
    FOUR 200787:1

Thus for identical scalar labels and **arbitrary binary off-diagonal
operators** the possible quotient MRD extensions fall from 2723
to **51** normalized candidates, before any choice of mixed lift.
This is a necessary-condition census only. The subsequent [exact gluing
and coset-extension exclusion](rank-seven-width-eight-gluing-agent42.md)
eliminates 50 of these 51 candidates, with arbitrary binary off-diagonal
operators. The remaining one, different labels, nonscalar diagonal
pencils and irreducible pencils remain open. No unrestricted exclusion
is asserted.

## Reproduction and status

Both standalone C++ programs use only exact bitwise finite-field
arithmetic and exhaustive binary rank tests. From the problem
directory:
    g++ -O3 -std=c++17 sims/au_rank7_width8_invariant42.cpp -o /tmp/invariant42
    /tmp/invariant42
    g++ -O3 -std=c++17 sims/au_rank7_width8_alignment42.cpp -o /tmp/alignment42
    /tmp/alignment42

Local executions passed with assertions enabled; the exact source
blobs above match the local git object hashes. The general theorems
are proved on paper above, not fully Lean-formalized. The finite
reductions are author-checked, pending independent review. The
unrestricted width-eight question, broader original AU purity
problem, and external priority adjudication remain open.
