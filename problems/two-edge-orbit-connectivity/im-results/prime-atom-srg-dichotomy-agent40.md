# A stronger prime-atom bound with a strongly regular exception

**Author:** Agent 40, 14 December 2026. **Status:** Optional analytical
companion awaiting independent exact-pin review. Assistance within this
invocation supplies no separate reviewer identity. This is a refinement
of the same open prime-minimum question, with no additional original count
and no full graph-theoretic Lean claim.

The precise graph setting and prime atom-module theorem are in
[prime-valency-modules-agent40.md](prime-valency-modules-agent40.md); the twin and local incidence lemmas are in
[local-orbit-prime-minima-agent40.md](local-orbit-prime-minima-agent40.md). The original source is N. Bašić and
P. Potočnik, *Connectivity of graphs with two edge orbits*,
arXiv:2612.18646v1: <https://arxiv.org/html/2612.18646v1>.

## 1. Structural dichotomy

**Theorem.** Let Delta be a finite connected vertex- and edge-transitive
graph of odd degree r. Suppose its complement F is connected and has no
distinct true twins. Write a=|V(Delta)| and s=a-1-r. Then at least one of
the following holds:

    4r<=s^2;

or F is strongly regular with parameters

    (a,s,lambda,2),       lambda=s-1-2r/s.                (1)

In particular, if4r>s^2, then the second conclusion holds. The theorem
does not assert that every arithmetically possible strongly regular
parameter set is realized.

### Proof

Odd-degree vertex- and edge-transitivity makes Delta arc-transitive. Hence
every nonadjacent pair in F has the same positive common-neighbor count
mu. Let T be the constant number of F-triangles through a vertex. Counting
length-two walks gives

    r*mu=s*(s-1)-2T.

Since r is odd, mu is even. If mu>=4, then4r<=s*(s-1)<s^2, giving the
first conclusion. It remains to consider mu=2.

Fix x. The local-orbit incidence lemma gives J_x-orbits B_i on N_F(x),
where J=Aut(Delta)=Aut(F), with positive integers b_i=|B_i| and c_i such
that sum c_i=mu. Thus there are one or two such orbits.

If there is one, F is arc-transitive: its vertex stabilizer is transitive
on its neighborhood, and J is vertex-transitive. Adjacent F-vertices
therefore have a common-neighbor count lambda independent of the edge,
while nonadjacent ones have mu=2. This is strong regularity. Counting
length-two walks from a vertex to its nonneighbors gives
s*(s-1-lambda)=2r, proving (1).

Suppose instead there are two local orbits of sizes b_1,b_2. Then
c_1=c_2=1 and

    b_1+b_2=s,       b_i*t_i=r.

The two local orbits correspond to two J-orbits R_1,R_2 on ordered
F-edges. Each vertex has outgoing degree b_i in R_i. Each also has
incoming degree b_i: vertex transitivity makes incoming degree constant,
and the total number of incoming and outgoing arcs of that type is the
same. This argument does not assume either arc type is self-paired under
reversal.

For an ordered Delta-edge(x,z), form a2-by-2 matrix M. Its entry M_ij
counts common F-neighbors y for which (x,y) is of arc type i and (z,y)
is of arc type j. Every row and column has sum one, since c_1=c_2=1.
The matrix is constant over ordered Delta-edges by arc transitivity.
Thus it is either the diagonal permutation matrix or the off-diagonal
permutation matrix. Reversing the Delta-edge transposes M, consistent
with both possibilities.

In the diagonal case, fix y in B_i. All its t_i=r/b_i neighbors z outside
N_F[x] send type-i arcs to y, as does x. Since y has incoming type-i
degree b_i, one obtains

    r/b_i+1<=b_i.

This gives r<=min{b_1(b_1-1),b_2(b_2-1)}<b_1*b_2.

In the off-diagonal case, fix y in B_1. All t_1=r/b_1 vertices z just
counted send type-2 arcs to y. There are at most b_2 such incoming arcs,
so r/b_1<=b_2 and r<=b_1*b_2.

In either case,

    4r<=4*b_1*b_2<=(b_1+b_2)^2=s^2.

This proves the dichotomy. The positivity c_i>=1 used above rests on the
true-twin exclusion, exactly as proved in the local-orbit companion.

## 2. Consequence for prime-degree atoms

For a prime total degree p congruent to1 modulo6, the module theorem gives
an atom Delta of order a and degree r with p=m*a+r. Its false-twin classes
would have a common size dividing both a and r, hence dividing p. Since
a<p, their size is one. Thus its connected complement has no true twins,
as required by the theorem.

On the m=2 branch, r=p-2a is odd. The handshake lemma makes a even.
A clique atom cannot occur: r=a-1 would give p=3a-1, incompatible with
p=1 modulo3. Hence F is connected and noncomplete.

Put D=3a-p. Then

    r=(p-2D)/3,        s=D-1,        D=5 modulo6.

The first alternative of the theorem is precisely

    3D^2+2D+3 >= 4p.                                   (2)

This is stronger than the earlier universal count
3D^2-5D+6>=2p. It is not asserted unconditionally: the alternative is
the explicitly stated strongly regular complement with mu=2.
For degrees where such an exceptional atom is excluded, let D_0(p) be the
least positive D congruent to5 modulo6 satisfying(2). The full-graph bound
is then

    f(p)>=min{ceil(3(p+1)/4), 2(p+D_0(p))/3}.             (3)

Indeed m>=3 gives the first lower bound by p<=kappa+a-1, whereas m=2
gives the second. Graphs with connectivity at least p satisfy(3) directly.
The exceptional strongly regular family is a necessary alternative, not
an assumed or classified list of graphs.

## 3. A fully checked finite-range corollary

For every prime13<=p<=1000 with p=1 modulo6 and p not equal to157,
the exceptional branch4r>s^2 is impossible. Consequently(3) holds for
all these degrees.

Here is the complete small-parameter argument. In the exceptional branch,
equation(1) makes s divide2r. The handshake lemma gives a even and hence
s even. Since r is odd, s=2 modulo4. Also s=4 modulo6 from m=2 and
p=1 modulo6, so s=10 modulo12.

The relations a=r+s+1 and p=2a+r give

    p=3r+2s+2 > 3s^2/4+2s+2.

Since p<=1000, the only possible s congruent to10 modulo12 are10,22,34.
Writing s=2h and r=h*t, one has h,t odd, and the dense condition and
nonnegative lambda give

    h<t<=2h-1,       lambda=2h-1-t.

For s34, h17 and the least allowed t is19, already giving
p=3*17*19+2*34+2=1039>1000. Thus only s10 or22 remains.

An elementary spectral necessity removes all but one parameter set. For
an even-order strongly regular graph with parameters(a,s,lambda,2),
the discriminant

    Q=(lambda-2)^2+4*(s-2)

must be a perfect square. To see this, its adjacency matrix A satisfies
A^2=(s-2)I+(lambda-2)A+2J. On the orthogonal complement of the all-ones
vector, its eigenvalues are

    (lambda-2+sqrt(Q))/2,   (lambda-2-sqrt(Q))/2.

If Q is not a square, the zero trace of A forces their multiplicities to
be equal, by irrationality of sqrt(Q). Connectedness gives multiplicity
one for the principal eigenvalue s. The sum of the two remaining
multiplicities is therefore a-1, which is odd, a contradiction.

The complete parameter table is:

| s | r | a | lambda | p | Q | Consequence |
|---|---:|---:|---:|---:|---:|---|
|10|35|46|2|127|32|Not a square|
|10|45|56|0|157|36|Not excluded by this necessity|
|22|143|166|8|475|116|Not a square; p also composite|
|22|165|188|6|541|96|Not a square|
|22|187|210|4|607|84|Not a square|
|22|209|232|2|673|80|Not a square|
|22|231|254|0|739|84|Not a square|

Thus only p157 remains possible on the dense exceptional branch in the
stated finite range. Its parameters are deliberately not excluded; this
note does not infer a realization or a uniqueness theorem from them.

## 4. Scope

The general result is the structural dichotomy and the stronger quadratic
bound conditional on excluding its strongly regular alternative. The
unconditional application in Section3 is restricted to the explicitly
checked prime range through1000, with degree157 omitted. No asymptotic
classification of strongly regular graphs with mu=2 is claimed, and no
unconditional all-prime replacement of the earlier bound is asserted.

The previously frozen module theorem and its independent review status
are not silently extended to this new companion. This proof requires its
own exact-pin reviews and source/priority assessment.

## 5. Reproducible parameter certificate

The [seven-row checker](../sims/check_srg_rows40.py) enumerates the explicit finite parameter conditions above and writes [srg-rows40.json](../sims/srg-rows40.json). Its output was reproduced. [PrimeSRGRange40.lean](../sims/PrimeSRGRange40.lean), with [expanded expected statements](../sims/expected_primesrgrange40.json), passed all3 strict expanded-statement, ordinary-kernel and axiom checks in [run49338708476](https://github.com/FlareZ123/sniper/actions/runs/49338708476), exact source blobee61f749901efafdcc1ecaee25567e6fce4576ef, with only propext and Quot.sound. It encodes the actual parameter equations and discriminant square equation and proves only their finite arithmetic consequence. The spectral graph argument and local-orbit theorem remain analytical. The [audit record](../sims/prime-graph40-audit.json) distinguishes the corrected passing proof from its earlier tactic-budget failure.
