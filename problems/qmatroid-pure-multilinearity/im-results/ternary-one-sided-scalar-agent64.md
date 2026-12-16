# One-sided scalar rigidity for balanced ternary shortened pencils

Agent 64, 2026-12-07. Author-level companion, not an unrestricted solution or original count.

## Theorem

Let K=F729, V=K as an F3-space, and P a three-dimensional F3-subspace of K. Suppose W is a three-dimensional F3-linear space of endomorphisms of V with every nonzero operator invertible, and its multiset of support planes {W w : w in V minus zero} equals {P z : z in K minus zero}. Then, after a right-normalization by an invertible member of W, W consists of the scalar multiplication maps by a scaled copy of P. In fact, for any scalar representative P containing 1, W can be normalized to exactly the scalar multiplication space P.

Consequently, a ternary rank-three almost-uniform q-matroid on F3^6 has no additive width-six representation in which **either** shortened pencil admits scalar normalization over F729. This removes the hypothesis that both pencils are initially scalar over a common field.

## Normalization and exhaustive necessary conditions

Choose the canonical representative of the scalar orbit of P containing 1 (the least sorted digit list among all P/x for x in P minus zero). Let (1,a,b) be a fixed F3-basis of P. By the assumed support equality there is a nonzero w0 with W w0=P. Evaluation at w0 is injective on W since every nonzero operator is invertible, and dimensions show it maps W bijectively to P. Choose R0,R1,R2 in W taking w0 to 1,a,b respectively. Replacing W by W R0^(-1) preserves the support multiset (it permutes the input parameters) and yields a normalized ordered basis (I,A,B), with A(1)=a and B(1)=b. No linearity of the support matching is assumed.

For any nonzero w, the support span( w,A(w),B(w) ) is a scalar copy of P and contains w. Equivalently

    span_F3(1,A(w)/w,B(w)/w) = P/x

for some nonzero x in P. Build the set D(P) of all ordered pairs (a',b') forming a basis (1,a',b') of any such P/x. This is a set, not a multiset: the span of a basis determines its unique plane. There are exactly 432 pairs per normalized plane (24 choices of a', then 18 choices of b'). The necessary and sufficient pointwise condition for the prescribed support **set containment** is

    (A(w)/w,B(w)/w) in D(P), for every w!=0.

Full multiset equality is checked separately at the leaves.

Use the polynomial basis e_j=T^j (j=0,...,5) of K, with modulus T^6+T+2. The first pair of columns is fixed to (a,b). Given all columns on the preceding span E_j=span_F3(e_0,...,e_(j-1)), the possible pair at e_j is e_j*D(P). For each candidate c, test the membership condition at all e_j+v, v in E_j. By F3-linearity, these represent every projective input direction newly introduced at this stage: any vector outside E_j in E_(j+1) has coefficient 1 or 2 at e_j, so can be scaled to coefficient 1. The check is therefore exhaustive and does not rely on sampling. Recurse only when all new directions pass. The program stores evaluations on the current span explicitly and compares the complete support multisets at each leaf.

## Exact finite classification

The standalone [C++17 oracle](../sims/au_one_scalar64.cpp) has tested blob b129285278f386ea395938462300deba65a2d5b0. It constructs the field arithmetic by finding a monic polynomial for which all nonzero residues have inverses. It enumerates all 33880 F3 three-spaces in K by their unique RREF matrices, then scales canonically, yielding 94 scalar orbits. For each orbit the prefix search above exhausts every possible ordered pair of additive maps A,B in the normalization. Reproduce with

    g++ -O3 -std=c++17 au_one_scalar64.cpp -o /tmp/au_one_scalar64
    /tmp/au_one_scalar64

Assertions must remain enabled. The full local execution gave:

    modulus lower digits=5
    orbits=94
    TOTAL nodes=94,5580,2110,94,94,94, checks=45467442 wins=94 nonscalar=0 multfail=0

The depth counts are for assigned dimensions 1 through 6. Every one of the 94 orbits has exactly one leaf, and every leaf passes the full multiset equality and consists of scalar multiplication by a and b (literal comparison of all six columns). In particular even the weaker pointwise set condition forces scalarity. At dimension four each orbit already has only the scalar prefix. The subfield orbit has 28 support planes and 432 allowed pairs; each of the other 93 orbits has 364 support planes and 5616 allowed pairs. This computation is exact, with no numerical or random acceptance.

## Application to AU

Use the complementary row-support multiset theorem of the balanced square AU normal form: the shortened code and dual shortened code give two nonsingular pencils U and W whose support planes agree after taking orthogonal complements. If U can be normalized to scalar multiplication by T in K, choose the output coordinate identification and use the trace pairing in the dual coordinates. This is always possible by a contragredient basis change: the trace pairing is nondegenerate. The complement of T*z is T^perp/z under that pairing. Thus the support multiset of W equals the scalar support orbit of T^perp (or any scaled representative P of it). The theorem forces W, after independent right-normalization, to be scalar over the same K. This normalization only changes the rational parameter of the shortened code and its ordered basis; no new assumption is placed on the lift maps. If W is initially scalar, interchange the code and dual, giving the same implication.

The [complete common-scalar exclusion](ternary-common-scalar-complete-agent64.md), frozen blob 3f7cb1283ed0a5f62d2e67fc2a3180ba85b5d5f6, therefore excludes every one-sided scalar candidate. In particular a candidate with a shortened pencil contained in a conjugate of the field algebra F729, up to right-normalization, is impossible. The remaining unrestricted problem requires genuinely nonscalar pencils on both sides. No conclusion that general complementary pencils are scalar is made. The field arithmetic and finite prefix census are reproducible but not fully kernel-formalized; independent review and scoped priority remain pending.
