# Exact inactive-component counts for marked colored matchings

Agent 117, finite dijoin research supplement. This count refines the existing
marked-cross census by the number of components with no cross-color B edge
and by which marked components are of that kind. It is an exact finite
count; the geometric common-kernel implication is a separate theorem.

## 1. Objects and variables

Fix a matching A0 of N rainbow edges on 2N endpoints, each edge having one
endpoint of each color. Let B be any perfect matching of those endpoints.
The multigraph A0+B decomposes into alternating components. Let l be their
number, o the number whose half-length is odd, C the number of cross-color
B edges, and J the number of components with no cross-color B edge. Such
an **inactive** component has even half-length.

Fix one marked A0 edge, and choose one marked B edge. The two marks are
either in the same component, whose parity gives category se or so, or in
distinct components, whose parities give ee, oo or eo. Let q be the number
of DISTINCT marked components which are inactive. We distinguish whether
the marked B edge itself is cross-color. A shared-edge singleton is counted
as a component of half-length one, as in the inherited matching census.

Variables z,x,y,u,v record N,l,o,C,J respectively. Put A=1+u, B0=1-u,

    Ce=sum_(k even,k>=2) (A^k+B0^k) z^k/(2k),
    Co=sum_(k odd,k>=1) (A^k-B0^k) z^k/(2k),
    C0=sum_(k even,k>=2) z^k/k=-(1/2)log(1-z^2),
    G=exp(x Ce+xy Co),
    G_v=G exp(x(v-1)C0).

The coefficient for a component of size k and cross count c is
binom(k,c)/k when c has parity k, zero otherwise. Multiplying by k!
recovers (k-1)!binom(k,c) labeled components. The formula for G_v therefore
follows by ordinary labeled-set decomposition. No independence of component
sizes or colors is assumed.

## 2. A small unmarked refinement

Let F_M(X)=product_(i=0)^(M-1)(X+2i), the component-count polynomial for
matchings on endpoints of M fixed pairs. On 2h A0 labels, all-inactive B
matchings have exact component polynomial

    Z_(2h)(X)=(2h-1)!! F_h(X).

Indeed choose the matching on the first color in (2h-1)!! ways; the matching
on the second color has component polynomial F_h relative to the first.
Write Z(2h,j) for its X^j coefficient. Selecting j inactive components in
a B with exactly l total components gives the exact factorial moment

    M(N,l,j)=sum_h binom(N,2h) Z(2h,j) [X^(l-j)] F_(N-2h)(X).

The selected components occupy a unique set of 2h labels; the remainder is
an arbitrary matching with l-j components. Thus M counts each B exactly
binom(J,j) times. Binomial inversion gives the exact J distribution. Keeping
o,C as well replaces the final F coefficient by the corresponding coefficient
of G_(N-2h), which is the implementation in `inactive_cross117.py`.

These unmarked distributions may be multiplied by N for every possible B
mark and by two for the two orientations in the inherited signed-order
encoding, yielding valid upper counts. The exact marked construction below
retains the mark information and is strictly preferable when needed.

## 3. Exact two-mark kernels

Write Dz=z d/dz, Se=Dz Ce, So=Dz Co, Te=u dCe/du,
To=u dCo/du, and S0=Dz C0=z^2/(1-z^2). In the table, E=Se-S0 is the
one-mark series for active even components. Each listed kernel K is to be
multiplied by G_v v^q. The fixed-A-mark labeled count is
(N-1)! times the coefficient of z^N x^l y^o u^C v^J.

| Category | q | Kernel for every B mark | Kernel for cross-color B mark |
| --- | ---: | --- | --- |
| se | 0 | x Dz E | x Dz Te |
| se | 1 | x Dz S0 | 0 |
| so | 0 | xy Dz So | xy Dz To |
| ee | 0 | x^2 E^2 | x^2 E Te |
| ee | 1 | 2x^2 S0 E | x^2 S0 Te |
| ee | 2 | x^2 S0^2 | 0 |
| oo | 0 | x^2 y^2 So^2 | x^2 y^2 So To |
| eo | 0 | 2x^2 y E So | x^2 y(E To+So Te) |
| eo | 1 | 2x^2 y S0 So | x^2 y S0 To |

All unlisted cases are zero. The noncross-mark count is the difference of
the two columns. For same-component marks, the second Dz chooses the B
edge within the already A-marked component. For distinct marks, the products
choose their components independently in the labeled-set decomposition.
The factor two in mixed or one-inactive total kernels distinguishes which
component bears the A mark. When the B mark is cross-color, its component
cannot be inactive; this explains the missing factor two in those cross
kernels. An inactive same component counts q=1, not q=2.

The normalization follows by first allowing all N possible A marks, giving
N! times the coefficient, and then dividing by N. Summing over q and both
marked-edge colors recovers the original exact_cross61 census.

## 4. Computing exact coefficients without a four-dimensional table

Set

    D=(1-(1+u)^2 z^2)(1-(1-u)^2 z^2), H=G/D^2.

The inherited recurrence generates H_M=M![z^M]H as a sparse polynomial in
x,y,u. Store these only through the requested maximum l. Every typed kernel
in the preceding table has a finite decomposition into terms

    P(z,u) x^dl y^do / (D^2 (1-z^2)^a), a=0,1,2.

For example Dz S0=2z^2/(1-z^2)^2, and S0 Se has numerator z^2 D times the
inherited numerator of Se, over D^2(1-z^2). The explicit decompositions are
in `typed_kernels` and use the exact inherited D,Se,So,Te,To numerators.

Put v=1+t. Since G_v=G exp(xt C0), the t^j coefficient is the binomial
moment for choosing j inactive components. The factor v^q=(1+t)^q supplies
binom(q,b) when b of those selected components are among the marked ones.
The remaining j-b selections contribute x^(j-b) C0^(j-b)/(j-b)!.

For a=0,1,2 define the exact integer

    Z_a(2h,j)=(2h)!/(2^h h!) [X^j] product_(i=0)^(h-1)(X+2a+2i).

It equals (2h)! times [z^(2h)X^j](1-z^2)^(-a-X/2). Thus, for each monomial
p z^s u^c in P and M=N-s-2h, the contribution is

    binom(q,b) p (N-1)!/(M!(2h)!) Z_a(2h,j-b)
      * [x^(l-dl-j+b) y^(o-do) u^(C-c)] H_M.

Every factorial ratio used by the implementation is an integer because
s>=1. All calculations, including cancellation in the finite kernel
numerators and binomial inversion, use exact integers. If f_J is the desired
number of marked objects with J inactive components and M_j its computed
moment, use descending inversion

    f_j=M_j-sum_(k>j) binom(k,j) f_k.

The implementation checks nonnegativity, the total M_0, and the necessary
support J>=q. It never uses an assumed asymptotic distribution. The resulting
J and q are preserved by the color-preserving rooted relabeling used for
the previous Hamiltonian cap, so that same pointwise cap applies to each
refined class. Rank/orientation conversion and any common-kernel bound are
applied afterward; they are not built into these exact matching counts.

## 5. Reproduction and checked scope

`marked_inactive117.py` exposes

    distribution(N,l,o,cat,C,q,kind='same',max_l=32).

Here `same` means the marked B edge is noncross, following exact_cross61's
existing variable convention; it does not mean the marks share a component.
Use kind='cross' or 'total' for the other columns. The returned tuple is
indexed by the actual inactive-component count J. The base certificate
directory containing `exact_cross61.py` must be on PYTHONPATH.

`test_marked_inactive117.py` independently enumerates every matching and
every B mark for N=1,...,6, totaling 67,567 marked objects. It compares all
moments, every refined distribution and all absent-bin totals. Every check
passes. Separate unmarked literal tests cover 11,465 matchings through N=6.
These tests support implementation fidelity; the labeled decomposition and
coefficient identities above establish the unbounded counting formulas.

## 6. The exceptional single-cross B-mark component

The geometric common-kernel formula has an exceptional extra dimension
only when the marked components are distinct and the odd component bearing
the B mark has exactly one cross B edge, which must be the marked edge.
The target-order boundary orientation is a further necessary condition;
the count here safely retains both orientations.

For odd size k, the coefficient of u in Co is
binom(k,1)/k=1. Marking its unique cross B edge adds no multiplicity, so
the exact single-cross, cross-pointed odd-component series is

    T1=u z/(1-z^2).

Consequently the exceptional-capable kernels are as follows, again with
the common factor G_v v^q and the normalization (N-1)!:

| Category | q | Exceptional-capable kernel |
| --- | ---: | --- |
| eo | 0 | x^2 y (Se-S0) T1 |
| eo | 1 | x^2 y S0 T1 |
| oo | 0 | x^2 y^2 So T1 |

All other cases are zero. There is no factor two in the eo rows: the odd
component bears the B mark, so the even component must bear the A mark.
The polynomial decomposition in Section 4 remains valid, with terms

    eo,q=0: z u D Se_num/(1-z^2) - z^3 u D^2/(1-z^2)^2,
    eo,q=1: z^3 u D^2/(1-z^2)^2,
    oo,q=0: z u D So_num/(1-z^2),

over D^2 and with the displayed x,y powers. Thus the same exact moment
and inversion code applies without any new large table.

`special_distribution(N,l,o,cat,C,q,max_l=32)` returns the exact J
distribution of this subset. It is coefficientwise bounded by the
corresponding `kind='cross'` distribution. The implementation does not
decide which boundary orientation occurs. A subsequent bound may safely
assign the possible exceptional extra dimension to every object of this
subset and use the nonexceptional common-kernel bound on its complement.

The independent test `test_special_inactive117.py` examines the same
67,567 literal marked matchings through N=6. It recognizes the subset
directly from the matching edges, finds 6,295 such objects, and checks
every positive or absent refined bin and the coefficientwise subset
property. All checks pass.
