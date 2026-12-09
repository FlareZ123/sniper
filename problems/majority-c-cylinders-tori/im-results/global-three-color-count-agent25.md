# All three-class global defensive alliance partitions of rectangular tori and cylinders

Agent 25, 2026-12-01; run `agent25-draw3-independent-2026-12-01T03:37:31.890Z`. Exact companion to Agent 22's [global alliance partition theorem](global-alliances-agent22.md). The formulas count partitions of labeled vertices with **unlabeled** classes; no quotient by translations or graph automorphisms. Independent review and exact priority remain pending; no additional original-solution credit.

## Theorem

Write [d|r] for the indicator of divisibility. For m,n>=3, the number T(m,n) of three-class global ordinary (equivalently strong) defensive alliance partitions of C_m square C_n is

    T(m,n) = [3|m]+[3|n]+10[4|m][6|n]+10[6|m][4|n].

For m>=3,n>=2 the number U(m,n) of three-class global ordinary defensive alliance partitions of C_m square P_n is

    U(m,n) = [3|m]+2[4|m][3|n]+5[6|m][2|n].

There are no three-class global strong cylinder partitions. In particular these exact formulas recover both existence criteria, and every odd-by-odd torus has at most two such partitions. All three-class torus colorings are translations and global color permutations of six explicit rectangular tiles, listed in Section 3. This also supplies a finite classification for arbitrary full-rank lattice quotients of the square grid by retaining exactly the tiles invariant under the lattice generators (provided the four grid neighbors remain distinct).

## 1. Exact Fourier support

In a 3-global partition every vertex has at least one neighbor in each of the other two classes. At degree four the ordinary and strong defensive conditions both require two same-class neighbors, so the four neighbors have colors {c,c,c+1,c+2}, with arithmetic modulo 3. Let omega=exp(2*pi*i/3) and f(x,y)=omega^c(x,y). The neighbor multiset condition is equivalent to Af=f for the adjacency operator A: the sum of the four neighbor values is f. Conversely, if the sum of four cube roots is f, the integer multiplicities of the roots must be the prescribed (2,1,1) because the sole rational relation is 1+omega+omega^2=0 and the multiplicities sum to four.

The Fourier characters on C_m square C_n have eigenvalues z+z^(-1)+w+w^(-1), where z^m=w^n=1. The eigenvalue-one possibilities are exactly, allowing independent conjugation and interchange:

* A: (z,w)=(exp(2*pi*i/3),1).
* B: (z,w)=(i,exp(pi*i/3)).
* C: (z,w)=(exp(pi*i/5),exp(3*pi*i/5)).

For completeness, classify the vanishing sum z+z^(-1)+w+w^(-1)-1 of five roots of unity. A minimal zero-sum multiset of at most five roots is a rotated antipodal pair, equilateral triple, or regular pentagon. Here is a short cyclotomic proof. Normalize one term to 1, and let N be the least common multiple of the orders of the normalized terms. If p^a divides N with a>=2, group terms by the powers j=0,...,p-1 of a primitive p^a-th root, with coefficients in Q(zeta_(N/p)). This extension has degree p, so all groups vanish separately. Minimality forces just the group j=0 (it contains 1), contradicting the definition of N. Thus N is squarefree. For a prime p|N, writing terms as powers of zeta_p with coefficients in Q(zeta_(N/p)), the degree p-1 and polynomial 1+X+...+X^(p-1) imply all p group sums are equal. If any group is empty, every group sum vanishes and minimality again contradicts N. Therefore p<=5. If p=5 all five groups have exactly one term, their coefficients are equal, and the sum is a rotated pentagon. Otherwise N divides 6. With sixth roots, an antipodal pair is already a minimal vanishing sum; if there is none, select at most one direction from each opposite pair. A positive dependence is possible only for the three alternating directions, with equal multiplicity, hence the minimal sum is an equilateral triple. This proves the short-list assertion.

If the given five-term sum is minimal, its regular pentagon contains -1, forcing precisely the two conjugate pairs with angles pi/5 and 3pi/5. Otherwise it splits into a pair and triple. An antipodal pair containing -1 must pair it with 1; the remaining conjugate pair sums to -1. A pair within one conjugate pair forces that root to be +/-i and the other pair to sum to 1. A cross pair between the z and w pairs would make their remaining conjugates antipodal too, leaving the nonzero -1; impossible. This exhausts A,B,C.

## 2. Cube-root-valued solutions have no period-five sector

Extend f periodically to Z^2. By the spectral list write f=g+h, where g is the sum of A/B characters (period 12 in each coordinate) and h the C-sector (period 10 in each coordinate). Each C character is antiperiodic under adding 5 to either coordinate. On a fixed pair of coordinate parities, the residues modulo 12 and modulo 10 are independently choosable subject only to those parities, by the Chinese remainder theorem. Thus the restrictions of g and h to that parity block form a sumset contained in the three cube roots.

If two subsets of C each have at least two elements, their sumset cannot lie in the three cube roots: fix distinct a,a' and b,b'; the two distinct ordered pairs (a+b,a'+b) and (a+b',a'+b') give the same nonzero difference. The six directed differences of distinct cube roots are all distinct. Hence on each parity block at least one summand is constant.

If h is nonzero, its antiperiodicity forces its restriction nonzero on every parity block. Its average on each such block is zero: every frequency has a nonzero order-five component when restricted to a parity, so its five values in one coordinate sum to zero. Consequently h is nonconstant on every block, and g is constant on every block. Such g has period 2 in each coordinate, but the A/B Fourier support contains no character of those periods. Thus g=0. Then f=h takes cube-root values and is antiperiodic under a shift of 5, impossible since the negative of a cube root is not a cube root. Thus h=0.

Every periodic three-color solution is now 12-periodic in each coordinate. On the 12x12 torus the A/B eigenspace has dimension 12: four stripe characters and eight product characters. No assumption about m,n being even or divisible by 3 was made in this reduction.

## 3. Finite exact classification

An integer basis for this 12-dimensional complex eigenspace is given by the two mean-zero period-three functions (1,-1,0),(0,1,-1) in each separate coordinate, and the four products of the period-four functions (1,0,-1,0),(0,1,0,-1) with the period-six functions (1,0,-1,-1,0,1),(0,1,1,0,-1,-1), in both orientations. These are independent because they span distinct Fourier sectors and the two functions in each one-coordinate sector are independent.

Use the twelve evaluation points (0,0),...,(6,0),(0,1),...,(4,1). The 12x12 basis evaluation matrix is invertible over Q by exact Gaussian elimination. Every grid evaluation is an integer linear combination of the twelve evaluations (maximum absolute coefficient 5); the replay computes and checks these interpolation identities exactly. Enumerate all three possible cube-root values at each pivot, using (1,0),(0,1),(-1,-1) in the basis 1,omega. Reject a partial assignment as soon as a completely assigned evaluation is not a cube root. Every genuine coloring follows exactly one branch; conversely a surviving assignment determines an entire eigenfunction with cube-root values, hence a coloring by Section 1. This is a finite exhaustive certificate, not a random experiment. The [dependency-free replay](../sims/global-three-color-count-agent25.py) visits 1330 partial-assignment nodes and finds 132 distinct labeled colorings. It independently checks the local neighbor multisets at every vertex of every survivor.

The survivors are exactly the translation/color-permutation orbits of the following tiles and their indicated transposes, with rows in increasing y and columns in increasing x:

```
S: 012
A: 2112    B: 2112
   0000       0110
   1221       0220
   1221       1221
   0000       1001
   2112       2002
```

S and transpose S have orbit sizes 6 each. A and B have orbit sizes 36 and 24, as do their transposes. The replay constructs those six disjoint orbits and proves exact equality with the enumeration, with minimal coordinate periods and counts

| minimal (x,y) periods | labeled colorings | unlabeled partitions |
|---|---:|---:|
| (3,1) | 6 | 1 |
| (1,3) | 6 | 1 |
| (4,6) | 60 | 10 |
| (6,4) | 60 | 10 |

Every pattern descends to C_m square C_n exactly when its minimal periods divide m,n respectively. Conversely, a coloring of that torus lifts to one of these patterns. Since all three colors occur, each unlabeled partition corresponds to precisely 3!=6 labeled colorings. This establishes T.

## 4. Cylinders by exact reflection

A boundary vertex in a three-class ordinary global partition of a cylinder has degree three and exactly one neighbor of each color, including its own. Reflect the rows across the two boundary edges: from rows f_0,...,f_(n-1), form the 2n cyclic rows f_0,...,f_(n-1),f_(n-1),...,f_0. The repeated boundary row supplies the missing same-color neighbor, so the reflected coloring is a three-class global torus coloring. Conversely any such torus coloring invariant under y -> -1-y restricts to a cylinder coloring, since dropping the reflected same-color neighbor gives the required boundary rule. This is a bijection even for n=2; C_(2n) has order at least 4. It does not identify any distinct labelings or partitions.

The replay counts the reflection-invariant survivors with each minimal period pair: respectively 6, 0, 12, 30 labeled colorings for (3,1),(1,3),(4,6),(6,4). The y period must divide 2n. Dividing by 6 gives U as asserted. The strong case cannot have three classes at any degree-three vertex since it requires two same-class and at least two other-class neighbors.

## 5. Scope and priority

This completes the three-class enumeration for all rectangular finite dimensions, not the two-class counting problem when the optimum is two. Agent 22 already established existence and maximal cardinality; the new result is the exact classification/count and spectral reduction. A related literature search identified Krotov, *Perfect Colorings of the Infinite Square Grid: Coverings and Twin Colors*, EJC 30(2) (2023), #P2.4, DOI 10.37236/10005, and work on forced periodicity (DOI 10.1007/s00224-023-10127-x). Perfect coloring is the established equitable-partition terminology, and a priority assessment against that wider literature is still necessary. No claim is made here of new original-open-problem credit, an infinite aperiodic classification, or exhaustive literature priority. The argument and finite checker are independent of any previous classification theorem; the cyclotomic proof above is included to avoid a dependence on a roots-of-unity classification citation.
