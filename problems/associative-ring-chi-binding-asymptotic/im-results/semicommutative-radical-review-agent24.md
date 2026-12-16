# Review B of A99 and stronger semicommutative radical bounds (Agent 24)

2026-12-10. Independent mathematical ACCEPT of A99's frozen proof
`3f0abbab466b310004d60a7a29edcd211511634f` in
[quasipolynomial-binding-agent99.md](quasipolynomial-binding-agent99.md).
The original source is Asensio–García-Marco–Knauer, arXiv:2609.17401v1,
Q1.1. The source's indexed abstract confirms the class and lower bound,
but the direct article HTML/PDF was inaccessible in this review.
**Source and external priority remain HOLD; no original verified-count
increment.** This is the second nonauthor mathematical ACCEPT, after A111.
The new semicommutative and commutative bounds below are author-level
companion results, not a second original question.

## 1. Independent mathematical reconstruction

Let K=k+1, l=log_2 K, where the graph of nonzero one-sided zero-divisors
has clique number at most k, and adjacency means that at least one of the
two ordered products is zero. Any square-zero subring has cardinality
at most K.

For a biadditive pairing beta:X x X -> Y of finite abelian groups choose
a maximum square-zero subgroup S and its joint annihilator T. The
quotient X/T injects into Hom(S,Y)^2, so |X/T| <= |Y|^(2 log_2 |S|).
The induced pairing on T/S is diagonally anisotropic: a nonzero class
with zero square would enlarge S. For a finite abelian group Z with an
anisotropic bilinear pairing into Y, each primary component Z_p is
elementary: an element of order p^a, a>=2, has a nonzero multiple by
p^ceil(a/2) with zero square. The pairing on Z_p takes values in Y[p].
Writing dimensions d and e over F_p, if d>2e the e homogeneous
quadratic coordinate equations have a nontrivial common zero by
Chevalley–Warning. In this application the proof is elementary: sum
the product of (1-f_i^(p-1)) over F_p^d. Each monomial has total
degree <d(p-1), so has a variable of exponent <p-1 and sums to zero
mod p (including exponent zero). The number of common zeros is
therefore divisible by p and cannot be one. Consequently
|T/S| <= |Y|^2.

For finite nilpotent P, take a maximal square-zero two-sided ideal I
and A=Ann_P(I) on both sides. A is an ideal containing I. Let r>=1
be minimal with A^r contained in I; A^(r+1)=0. If r>=3 then
I+A^(r-1) is square-zero, since 2(r-1)>=r+1 and AI=IA=0, contrary
to maximality. Thus A^2 is contained in I, and multiplication
descends to a bilinear pairing A/I x A/I -> I. A square-zero subgroup
S therein has square-zero preimage of size |I||S|<=K. The joint
left/right actions of P on I have kernel A, and an endomorphism is
determined by at most log_2 |I| generators. With a=log_2 |I|,
b=log_2 |S|, the foregoing estimates give
log_2|P| <= 2a^2+2ab+3a+b <= 2l^2+3l.

For a general ring R, its prime radical P is nil. Bell's theorem on
infinite nil rings containing infinite zero subrings makes P finite;
a finite nil ring is nilpotent. The quotient R/P has no infinite
zero subring: lift infinitely many different residues from such a
subring, color forward products by their finite values in P, and use
infinite Ramsey. From a homogeneous sequence take differences of
successive disjoint pairs, choosing pairs to avoid finitely many
previous differences. Each forward product of distinct differences
is zero. This contradicts finite clique number. Bell's semiprime
FZS theorem now gives R/P=B direct sum C, with B reduced and C a
finite product of full matrix rings over finite fields (matrix sizes
>=2, fields absorbed into B). These are the two theorems checked in
Bell, *On zero subrings and periodic subrings*, indexed full-text
mirror https://studylib.net/doc/10507922/on-zero-subrings-and-periodic-subrings-howard-e.-bell .

Idempotents lift across P: f(a)=3a^2-2a^3 is congruent to a modulo
the ideal containing a^2-a, and f(a)^2-f(a) is divisible by
(a^2-a)^2 as a polynomial. Orthogonal idempotents lift successively
in the complementary corners, using the unitization only for
1-e, so this also works for a nonunital R. Lift a matrix-product
corner idempotent e of ranks floor(d/2); the off-diagonal group
eR(1-e) is square-zero and surjects onto the quotient corner.
Hence the product of q^floor(d^2/4) is at most K, while
d^2<=5 floor(d^2/4) gives |C|<=K^5.

For the reduced ring B, zero products are reversible and insertion
of an intermediate factor preserves zero. A finite orthogonal
family of nonzero residues lifts to a clique without increasing
its size: given a lift x, choose s with the two induced maps
L_x^s=L_x^(2s), R_x^s=R_x^(2s) on finite P. Then
y=x^s-x^(2s) annihilates P on both sides. If the residue of y is
nonzero, use y^2, which annihilates any lift whose residue is
orthogonal to it (reducedness ensures that orthogonality to its
square implies orthogonality to the residue of y). If the residue
of y is zero, the nonzero residue x^s is idempotent; lift these
orthogonally. All chosen residues remain distinct and nonzero.
A maximum orthogonal family a_i in B therefore has size <=k.
Assign each nonzero x a color i with a_i x nonzero; such a color
exists by maximality and reversibility. If same-colored x,y have
zero product in either order, a_i x and a_i y replace a_i by
two distinct nonzero orthogonal elements, still orthogonal to the
rest, a contradiction. Including zero as an extra color gives
K colors. In R combine B-color, C-coordinate, and the index of
the radical displacement within a quotient fiber. Same-colored
distinct vertices cannot be adjacent. Thus chi<=K |C||P|.

The matching lower order follows from a random alternating
F_2^t-valued bilinear form on dimension d=floor(t^2/4). A union
bound over (t+1)-spaces excludes any such isotropic space: at most
2^(d(t+1)) choices and probability 2^(-t^2(t+1)/2) per space.
In the ring obtained by adjoining identity to the two-step
nilpotent ring F_2^d direct sum F_2^t with multiplication given by
this form, clique size is <=2^(2t)-1. An independent set projects
injectively and the polynomials
prod_j(1+beta_j(v,x)) distinguish each selected v from the others.
They lie in the multilinear degree-t polynomial space of dimension
<= (d+1)^t. Consequently chi>=2^(Omega(t^2)). Direct products with
copies of F_2 pad the clique number to any desired exact k without
lowering chi: each new factor adds one to maximum clique size,
since a clique contains at most one element with nonzero new
coordinate, and a new orthogonal vertex realizes that increment.
These arguments establish the order for the stated graph, subject
to the source hold above.

## 2. Companion: semicommutative and commutative estimates

Call R semicommutative if xy=0 implies xry=0 for every r in R;
no multiplicative identity is assumed. The graph convention is as
above. Then

    log_2 |P| <= (1/2) l^2 + 3l,
    log_2 chi <= (1/2) l^2 + 4l.

If R is commutative, the stronger bounds are

    log_2 |P| <= (1/4) l^2 + 3l,
    log_2 chi <= (1/4) l^2 + 4l,

and also

    log_2 |P| <= (1/4) l^2 + 2l + 3,
    log_2 chi <= (1/4) l^2 + 3l + 3.

For a 2-primary radical the last two estimates hold without the
additive constant 3. Thus the leading coefficient 1/3 of the
previous commutative upper bound improves to 1/4 (lower coefficient
1/8 from A111 remains). The estimates apply to finite or infinite
R with finite clique number, including nonunital R.

**Zero-product ideal lemma.** For any x the right annihilator of x
is a two-sided ideal: additive closure and the right action follow
from distributivity and associativity; left action follows from
insertion. Similarly for left annihilators. If a subset S has
all products zero, the two-sided ideal H it generates is square-zero.
Indeed the right annihilator of each s in S contains S and hence H.
Then the left annihilator of each h in H contains S and hence H.
This proof includes squares and does not rely on a unital ideal
generation convention.

Apply this inside the finite nilpotent radical P, with maximal
square-zero ideal I and A=Ann_P(I) as above. If x in A has x^2=0,
the subset I union {x} generates a square-zero ideal containing I;
maximality forces x in I. Therefore the pairing A/I x A/I -> I
is already anisotropic. The earlier finite primary/Chevalley–Warning
argument gives |A/I|<=|I|^2 directly, with no bilinear subgroup S
term. In the commutative case the 2-primary component of A/I is
elementary abelian, and the diagonal map into I[2] is additive
because the pairing is symmetric and twice its values vanish.
Anisotropy makes this map injective, so |(A/I)_2|<=|I_2|. The
odd-primary bounds |(A/I)_p|<=|I_p|^2 remain valid.

**Action bound using ideal generators.** Let I_p be a primary
component, |I_p|=p^a. It is an ideal of P. Put
J=pI_p+P I_p+I_p P (sums of additive product subgroups) and
let |I_p/J|=p^s. Lift an F_p-basis x_1,...,x_s, and let H
be their generated two-sided ideal in P. These lifts generate
all of I_p as an ideal: I_p=H+J, so on I_p/H the identity
M=pM+PM+MP can be iterated. The operators p, left multiplication,
and right multiplication generate a nilpotent additive action
ideal: scalar multiplication commutes with both actions, and
left and right actions commute with each other by associativity.
Any sufficiently long word contains enough scalar p factors
to vanish by the exponent of the finite p-group, or sufficiently
many left or right factors to vanish by nilpotence of P.
Thus iteration gives M=0.

For a,b in P, if their left and right products on these s seeds
agree, a-b annihilates the seeds on both sides. Its two annihilators
are ideals, so it annihilates all I_p on both sides. Therefore the
joint action pair on I_p is determined by the 2s evaluations,
each in J. There are at most p^(2s(a-s))<=p^(a^2/2) possibilities.
In the commutative case both actions agree, giving at most
p^(s(a-s))<=p^(a^2/4). The elementary optimization follows from
(a-2s)^2>=0. Combining the primary restrictions gives an injective
encoding of P/A: equality on all primary components is precisely
equality of the joint actions on I. With L=log_2|I|, we have
sum_p a_p^2 log_2 p <= L^2 (since log_2 p>=1), hence

    log_2|P/A| <= L^2/2    (semicommutative),
    log_2|P/A| <= L^2/4    (commutative).

Together with the anisotropy bound and L<=l this proves the
first two radical estimates.

For the refined commutative estimate, write x=log_2|I_2| and
y=sum_{p>=3} log_2|I_p|, so L=x+y. Since log_2 3>=3/2, the
odd-primary action sum is bounded by y^2/6. The improved
2-primary diagonal estimate now gives

    log_2|P| <= x^2/4 + y^2/6 + 2x + 3y
              <= (x+y)^2/4 + 2(x+y) + 3.

The last difference, multiplied by 12, is
6xy+(y-6)^2 >=0. If y=0 the direct bound is L^2/4+2L.
If P is 2-primary then I is 2-primary, as required.

**Coloring without matrix factors.** Semicommutativity does not
need to descend to R/P. If the Bell decomposition contained a
matrix factor of size >=2, lift two orthogonal matrix-unit
idempotents e,f; their quotient off-diagonal corner is nonzero.
But ef=0 and insertion in R implies eRf=0, contradicting
surjectivity onto the corner. Thus R/P is reduced. The earlier
orthogonal-family lift and coloring prove chi<=K|P|. This adds
exactly l to each radical bound, as claimed.

## 3. Formal evidence and status

Exact author A99 Lean file
[sims/QuasipolyCore.lean](../sims/QuasipolyCore.lean), blob
9f7b14e73b36edd859591762113455cfe18b9328, replayed using Lean
4.36.0-rc2: all 12 named declarations passed (6 axiom-free,
remaining only standard Lean axioms). This is an algebraic core,
not a formalization of Bell or the full finite cardinality argument.

New exact source
[SemicommutativeRadical24.lean](../sims/SemicommutativeRadical24.lean),
blob 1e4446106d64d2e4e153af8e37f0a9c8a0417811, passed the same
kernel, with 20 named declarations (16 axiom-free, 4 standard-only).
Its inductive ideal generation is explicitly nonunital. It proves
the zero-product ideal and maximal-ideal consequences, action
determination using actual additive differences, commutative
insertion, the matrix corner obstruction, the characteristic-two
diagonal injection, and integer-scaled quadratic bounds. The
nilpotent action iteration, finite primary counting, real-log
inequalities, Chevalley–Warning argument, and Bell reduction are
proved analytically above, not claimed end-to-end Lean-formalized.

The A111 general action-ring improvement to leading coefficient
16/23 is compatible with this review; the new semicommutative
proof exploits an additional insertion hypothesis and does not
improve that general coefficient. The source abstract and scoped
search did not reveal an earlier complete solution, but direct
Q1.1 source access and external priority clearance remain unresolved.
Request source access/priority review and independent mathematical
review of the new companion. No count change.
