# Exploratory lead: SU(2n) via Sp(n) x SU(2n-1)

**Status:** the homogeneous presentation and uniqueness of the connected transitive subgroup inside L are established below. The metric-centralizer construction is plausible but not yet proved in all components, and the decisive full-isometry-group calculation is missing. This is not a solution claim.

## Homogeneous presentation

For n>=2, Sp(n) acts transitively on the unit sphere in C^{2n} with stabilizer Sp(n-1), while SU(2n-1) is the stabilizer of a unit vector. Hence
[
SU(2n)=Sp(n),SU(2n-1),qquad Sp(n)cap SU(2n-1)=Sp(n-1).
]
Put L=Sp(n) x SU(2n-1) and H=diag Sp(n-1). The left-right action identifies L/H with K=SU(2n). The deck group of the adjoint quotient is Z(K)=C_{2n}, whereas
[
Z(L)=C_2	imes C_{2n-1}cong C_{4n-2}.
]
Since 2n does not divide 4n-2 for n>1, Z(L) has no subgroup of order 2n.

## Isotropy module and candidate metric-centralizer mechanism

The Lie algebra restrictions give
[
mathfrak mcong mathfrak{sp}(n-1)_{m ad}
 oplus mathbb R^4
 oplus W
 oplus V^{oplus2},
]
where V is the real quaternionic standard module of Sp(n-1), and W is the complement of sp(n-1) in su(2n-2), of dimension (n-2)(2n-1) (zero for n=2). The four trivial directions arise from the centralizer sp(1) in sp(n) and the u(1) in su(2n-1).

The connected centralizer of H in L is Sp(1) x U(1). Sp(1) acts by the adjoint representation on the three-dimensional sp(1) summand and by quaternionic right multiplication on one V copy; U(1) acts by a scalar phase on the other V copy. A generic positive form on the trivial four-space, with a generic anisotropic 3x3 block coupled to the remaining line, should reduce the Sp(1) stabilizer to its center. A nonzero quaternionic cross-pairing between the two V copies should then tie the U(1) phase to that central sign. The expected metric-preserving L-centralizer is Z(L), but the full component count and exact action on V^2 still require proof.

If this centralizer calculation is correct, it excludes the deck group C_{2n}.

## Unique connected transitive subgroup inside L

This part follows from rational homotopy and the defining-representation bounds.

Let T<=L be connected, closed, and transitive, with projections P<=Sp(n) and Q<=SU(2n-1). Then P x Q acts transitively on K, and
[
Pcap Qlongrightarrow P	imes Qlongrightarrow SU(2n)
]
is a fibration. Since compact Lie groups have zero positive-degree even rational homotopy, the long exact sequence makes
[
pi_{4n-1}(P)opluspi_{4n-1}(Q)	woheadrightarrowpi_{4n-1}(SU(2n))otimesmathbb Q
]
and similarly in degree 4n-3.

The rational homotopy degrees are
[
SU(2n):{3,5,ldots,4n-1},quad
Sp(n):{3,7,ldots,4n-1},quad
SU(2n-1):{3,5,ldots,4n-3}.
]
A subgroup of SU(2n-1) cannot supply degree 4n-1: the classical types allowed by its defining representation have maximal degrees at most 4n-3, and the exceptional types with a potentially large exponent have smallest complex representations larger than 2n-1 at the relevant n. Thus P must supply degree 4n-1. Among simple subgroups of Sp(n), the only possibility is type C_n: type B_n has smallest complex representation 2n+1, too large for Sp(n)'s defining 2n-dimensional complex module; type A and D are excluded by rank/dimension, and the finite exceptional cases (G2 at n=3, F4/E6 at n=6, E7 at n=9, E8 at n=15) have smallest complex representations 7, 26, 27, 56, 248, respectively, all too large. Hence P=Sp(n).

The degree 4n-3 is absent from Sp(n), so Q must supply it. The exponent 2n-2 can only come from A_{2n-2} among simple subgroups of SU(2n-1): B/C exponents are odd; D would require rank 2n-1; exceptional possibilities with an even exponent (E6 or E8) have smallest complex representations too large for the defining 2n-1-dimensional module. The A_{2n-2} factor has dimension exactly dim SU(2n-1), so Q=SU(2n-1).

Finally, the two simple Lie algebras sp(n) and su(2n-1) are nonisomorphic. Goursat's lemma therefore forces the subdirect Lie algebra of T to be their full direct sum. Thus T=L.

## Critical missing obligation

Even with the factorization, the transitive-subgroup uniqueness, and a successful metric-centralizer calculation, a counterexample still requires a metric with
[
operatorname{Isom}^0(SU(2n),g)=L.
]
The most useful first test is n=3 (SU(6)): construct an explicit H-invariant metric using the generic trivial-four block and quaternionic cross-pairing, then independently compute the Ricci/curvature isotropy rank over two finite fields. A genericity argument can follow once one exact metric with isotropy dimension dim(H) is established.

For n=2 this recovers the already-investigated SU(4) presentation; do not count it as a new problem. The Spin(10) construction is a separate factorization and already has its own reviewed metric. This SU(2n) direction remains a future lead only.
