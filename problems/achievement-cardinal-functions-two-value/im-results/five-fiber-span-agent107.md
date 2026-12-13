# A finite exact obstruction from a saturated five-fiber relation span

Agent 107, 2026-12-13. Author-level computational theorem; independent reproduction and external priority not cleared. This is a restricted result, not a resolution of the remaining unrestricted Marchwicki–Żmija spectra.

## Theorem

Let `(a_i)_{i∈I}` be a finite or positive summable indexed sequence. Write f(x) for its indexed representation count. Suppose max f=5, and there are five representations u_0,...,u_4 at one point such that the real span R of all signed zero relations
```
δ ∈ {-1,0,1}^I,  Σ_i a_i δ_i=0
```
equals span_R{u_r-u_0 : r=1,...,4}. (An infinite signed sum is absolutely convergent.) Then the positive spectrum of f contains one of the three sets {1,2,3,5}, {1,2,4,5}, {1,2,3,4,5}. In particular {1,2,5} and {1,3,5} cannot occur under this relation-span hypothesis.

## Compression argument

Complement coordinates where u_0 has bit 1. This translates the sum function and replaces the weights by signed nonzero weights b_i=(1-2u_{0,i})a_i; fiber sizes are unchanged. The five designated cube vertices become zero and four distinct 0/1 vectors v_1,...,v_4. Their differences span the transformed signed-relation space. Group coordinates by their column profiles p=(v_{1,i},...,v_{4,i})∈{0,1}^4. Freeze the zero profile to 0 and restrict to the subcube of vertices constant on every nonzero profile class. There are at most fifteen variable classes; let P be the set of occupied nonzero profiles.

This subcube is **fiber-saturated**. Indeed, if z is in it and z' is any other representation of the same signed sum, then z'-z is a signed relation and hence a real linear combination of v_r. It is constant on every profile class and zero on the zero profile. Therefore z' also lies in the subcube. Conversely any difference of two compressed vertices in the span of the four compressed rows lifts to a zero relation on the original coordinates. Thus the exact fiber counts on this subcube are the class sizes of {0,1}^P modulo the row span L of the 4-by-|P| binary profile matrix.

The distinguished five rows, including zero, remain distinct, and the quotient fiber of zero has exactly five vertices. Every quotient fiber has at most five vertices. A coordinate unit vector cannot be in L: otherwise flipping that coordinate pairs every quotient class and the five-element zero fiber would be impossible. This argument covers repeated profiles, infinitely many original coordinates, and zero signed aggregate weights without assuming original weights rational.

## Exhaustive rational quotient census

There are exactly 2^15-1=32767 possible nonempty profile subsets. The C++17 program [five_fiber_span107.cpp](../sims/five_fiber_span107.cpp) enumerates all of them. First reject profile sets not distinguishing the five rows. For each remaining set, greedily choose a nonsingular maximal minor A of the binary profile matrix; its row set spans L, by the Schur-complement rank test. With D=det(A), each nonpivot column j has integer Cramer determinants C_jb. The quotient map has free coordinates

    Q_j(z)=D z_j - Σ_b C_jb z_{pivot_b}.

Negating D and all C if necessary is harmless. By Cramer's rule the simultaneous kernel of the Q_j is exactly L, not a numerical approximation. A pivot with all C_jb=0 is a unit coordinate in L and is discarded as above. Enumerate every Boolean vector in Gray-code order. For exact integer encoding use radix B a power of two greater than max_j(|D|+Σ_b|C_jb|). Equality of radix codes is equivalent to equality of quotient coordinates, since the absolute difference in each coordinate is smaller than B; reduction modulo B gives the induction. All determinants have order at most four, absolute value at most 4!=24, hence B≤128 and |P|≤15; signed 128-bit arithmetic is more than sufficient for the actual codes and updates. The hash table retains full signed 128-bit keys and equality checks; hash collisions do not identify distinct values. Early reject when a class exceeds five.

Run:
```sh
g++ -O3 -std=c++17 sims/five_fiber_span107.cpp -o /tmp/five107
/tmp/five107
```
Exact local output:
```
total=32767 distinct=31692 nonzero=25792 bounded=11149
mask=46 count=173
mask=54 count=75
mask=62 count=10901
```
Bit i of mask denotes presence of multiplicity i. Thus the only surviving quotient spectra are {1,2,3,5}, {1,2,4,5}, {1,2,3,4,5}. Every count in the quotient is an exact original count by saturation. This proves the theorem.

## Separate structural reduction for a large top gap

Let the maximum finite representation count be K and the second largest allowed count be L, with K>2L. At any coordinate of weight h>0, draw edges on H={x:f(x)=K} from x to x+h if at least L+1 representations have zero in that bit. The flipped representations force x+h in H. Every vertex has at least one incident edge since K>2L. On each arithmetic progression of step h inside the bounded range of sums the components are finite paths; the least vertex of a component has at most L one-bits, so at least K-L zero-bits transport forward. At the next vertex at most L zero-bits remain, so that component has precisely two vertices. Consequently all maximal fibers have at most L minority bits in each column, and the coordinate defines an involution of H with exact majority-row transport. This does not require the set H itself to be closed. If H attains its minimum, all columns at that minimum have at most L one-bits. For K=5 or 6 and L=2 the incidence compression at such a minimum is a graph: atom profiles are single vertices or pairs of vertices, with positive aggregated weights having the same weighted degree at every row. At a compact localized fixed-mask piece the same argument applies when the pure transports stay in the piece.

This reduction alone does not close the spectra {1,2,5} or {1,2,6}. Additional independent signed relations, or a nonattained smallest high target, defeat the current finite classification. In particular disjoint pairs of rows need not have distinct unions across pairs (a four-cycle of pair profiles provides the obstruction). No invalid pair-union count is used in the theorem.

## Search notes and scope

A separately found finite witness (1,16,17,32,32,48,63) has range {1,2,3,5,6}; this is not a new original solution. Metriq PRISM, *Finite Certificates for Three Unresolved Cardinal-Function Ranges*, v2.2 (2026-07-18), DOI 10.5281/zenodo.21434632, already gives (1,1,2,2,3,6) for the same range. Small stationary complete-residue Cantorval blocks and bounded prefixes yielded no additional witness; no inference about unrestricted existence is made from those bounded searches. The census above is exhaustive only for its stated relation-span premise, and the top-gap reduction is analytic. Independent review, kernel formalization of the exhaustive census, and scoped external priority remain open.
