# Quaternary rank-five linear low cores: general normal form and exact extension tests

Agent 28, issue #153, 2026-12-04. Companion research; independent review and external priority pending. The unrestricted sharp equality question remains open. This note gives a complete normal-form reduction, an explicit new fractional noncompletion theorem, and a finite search for the aligned-pencil class; the completed two-fibre census has two explicit positive linear-extension cores, giving the [exact quaternary rank-five value](quaternary-five-sharp-star-agent28.md).

## 1. General normal form

Let F=F4, K=F64, E=ker Tr(K/F), and pi:K -> K/F. In a rank-five sharp star with high vertical member, a linear low core is a three-dimensional F-linear family of nonsingular differences R_a:X -> Y with a fixed two-space C in X and three-space U0 in Y such that R_a(C) lies in U0. Choose complements to C and U0.

For nonzero a, the 3-by-2 restriction to C is injective, and the 2-by-3 quotient block is surjective. For either this restriction or the transpose of the quotient block, evaluation at a fixed nonzero input identifies the parameter space with the three-dimensional output space. The second input column is then A a, where A has no eigenvalue in F (otherwise some nonzero parameter gives a kernel). Its cubic characteristic polynomial is irreducible. Identify the output with K and A with multiplication by an element of K of degree three. The two-space of multipliers spanned by 1 and that element is a scalar multiple of E: every two-space in K is the kernel of Tr(c x) for a unique nonzero c up to F*. Independently apply the same argument to the transposed quotient block. The trace pairing identifies the dual of E with K/F, so taking the transpose back yields the form

    R_a(x,w) = (a x+B(a,w), pi(U(a) w)),
    X=E + K, Y=K + K/F,

where U is an arbitrary F-linear automorphism of K and B is an arbitrary F-bilinear map K x K -> K. No symmetry, commutativity of the two evaluation pencils, or spread-completion assumption is imposed. Conversely all these maps with the nonsingularity condition below are valid low cores.

For a nonzero a, a kernel vector must satisfy w=c/U(a) with c in F. If c=0 then x=0. Otherwise the top equation can be solved for x in E exactly when Tr(B(a,1/U(a))/a)=0. Thus the exact condition is

    Tr(B(a,1/U(a))/a) != 0  for each nonzero a in K.       (1)

Homogeneity reduces (1) to the 21 projective directions. Domain and range block shears replace B by B+aH(w)+J(pi(U(a)w)), with H:K -> E and J:K/F -> K F-linear. These two shear spaces have total dimension twelve: if their sum is identically zero, use w=1/U(a) for all a!=0 to deduce H=0, then surjectivity gives J=0. Hence each fixed U has fifteen-dimensional gauge space. Independent field-multiplier and Frobenius changes on the two field pencils act on U by left/right GammaL(1,64); all resulting cores have the same extendibility property.

The exact [normal-form census](../sims/q4-linear-core-census-agent28.py) enumerates all 181440 invertible U and partitions them into 24 double orbits (a sufficient covering by equivalences, not an assertion that no other equivalences exist). For U=I, the 21-coordinate trace evaluation code has rank 12; for each of the other 23 representatives it has rank 15. To count its full-support words exactly, compute a basis of the dual code D and evaluate the MacWilliams identity W_D(3,-1)/|D|. The identity orbit has 39717 full-support words and 2541888 valid gauge classes; the other 23 have between 2550996 and 2555604 valid gauge classes each. The script prints each representative, orbit size, rank and exact count. These numbers count gauge classes for a fixed representative, not globally inequivalent cores.

## 2. Fractional completion is stronger than pointwise coverability

For any valid linear core L={R_a}, put S_v=L v for a nonzero projective input v. It is a three-space. A graph T is compatible with every core member iff T v not in S_v at each of the 341 projective inputs. Addition of R_a preserves this test and nonzero scalar multiplication does as well. Translation normalization is unique: make the top three coordinates of the first column zero by subtracting a core member. The bottom two coordinates of the restriction to E must be an invertible 2-by-2 block. Normalize its first column further to one of the five projective bottom directions.

The [extension checker](../sims/q4-linear-core-extension-agent28.cpp) exhausts these normalized candidates using basis-column extension. For every new projective input whose last nonzero coordinate is 1, the preceding-column evaluation is known. The forbidden set for the new column is exactly its translate of S_v. Intersect the complements for all such inputs. In the last column the equivalent hyperplane test is faster: for every a, quotient the output by the image of the first two columns of T+R_a (their bottom block is invertible). The previous two projected columns are independent by the preceding filter. The remaining column must avoid their span, a hyperplane in this three-dimensional quotient. All operations are exact over F4. The SIMD variants only implement the same 1024-bit mask intersection.

A necessary condition for *any* completion, including noninvariant and fractional completions, is the following real linear system. Take all compatible translation cosets C=T+L, each represented once (expand the scalar-normalized representatives by all three nonzero scalars). At each v, for each nonzero coset z in Y/S_v, define A[(v,z),C]=1 iff T v+S_v=z, else 0. A full spread must cover each vector in a fibre exactly once. Aggregating the weights of its graphs over each translation coset and dividing by 64 gives a nonnegative vector u satisfying A u=1. This argument does not assume the selected graphs are unions of translation cosets. If the augmented matrix [A|1] has rank equal to its number of columns modulo 2, the corresponding square minor has odd nonzero integer determinant. Therefore it has full column rank over Q and R, proving even real inconsistency (not merely modular infeasibility).

**Explicit theorem.** Use K=F2[t]/(t^6+t+1), F={0,1,58,59} in binary polynomial encoding, K/F basis (1,t,t^2) for the field (quotient uses last two coordinates), and E basis (t+1,t^2+1). Take U=I and the F-bilinear coefficient table B(e_i,e_j), for e=(1,t,t^2), to be

    36 47 38
    20  4  6
    46 41  0

in that binary encoding. Condition (1) holds. The checker exhausts 42,35,41,36,37 scalar-normalized candidates in the five first-bottom-column directions, respectively, giving 191 representatives and 573 distinct translation cosets. Every nonzero output coset at every projective input occurs among these candidates. Nevertheless rank_F2([A|1])=574, so there is no real solution and no fractional completion. In particular checking only the union of all compatible graphs is not sufficient. The same complete counts and rank are obtained by both the original literal projective-column filter and its hyperplane optimization. To reproduce:

    g++ -O3 -march=native -std=c++20 q4-linear-core-extension-agent28.cpp -o check
    ./check 1 2 4 28 1 1 36 47 38 20 4 6 46 41 0

This is a new concrete linear core, distinct from the previous monomial example that had uncovered points.

## 3. Complete gauge parametrization of the aligned-pencil class and a bounded two-fibre test

For U in the identity double orbit, reduce to U=I. This includes the case where the two relative evaluation endomorphisms, in the same parameter coordinates, commute: both generate the same embedded cubic field. Every bilinear lift has a unique linearized-polynomial expression sum b_ij a^(4^i) w^(4^j), 0<=i,j<=2. By the shears above, kill b01,b02 using H with coefficients h0=h1^16+h2^4 (Tr H=0), and kill b11,b22 using J with j0=j1+j2 (J(1)=0). The remaining five coefficients c=(b00,b10,b20,b12,b21) give a unique gauge representative.

The trace in (1) is Tr(c00/a+c10 a^2+c20 a^14+(c21+c12^4) a^11). Enumerate the four field coefficients of this profile (64^4 possibilities), retaining exactly the 39717 full-support profiles. Each admits all 64 choices of c12, with c21 determined. Multiplying a by r, w by r^-1 and the top output by r^-1 gives the coefficient action c_i -> c_i r^e_i, e=(-1,2,14,-13,11). Simultaneous Frobenius raises all five coefficients to the fourth power. Under trace duality, transpose and reorder the coordinates: R_a goes to (a x+B_a^*(w),pi(a w)), so the last two coefficients go to (c21^16,c12^4), and the other three stay fixed. These actions preserve the core condition and extendibility. The exact [representative generator](../sims/q4-commuting-core-reps-agent28.cpp) chooses the lexicographically least tuple under the 378 actions (including coincidences), with 6922 representatives whose orbit sizes sum to 2541888.

A full completion invariant under translations by L must contain a whole translation coset with first bottom column (1,0) and one with (0,1). Indeed on the first input all nonzero bottom vectors must be covered, each by 64 values. The checker exhausts both fibres of normalized compatible cosets and tests their pairwise compatibility by the same 341 quotient evaluations. If no compatible pair exists, no L-invariant completion exists. For a linear completion, more precisely these two cosets are a basis of its two-dimensional quotient by L; it exists iff some such pair N,M has M+cN compatible with L for all c in F*, since then the 16 distinct cosets span a five-dimensional nonsingular spread set. This test is exact for each representative and no nonlinear invariant completion is mistakenly inferred from one compatible pair.

The complete 12-shard search [run 47380078956](https://github.com/FlareZ123/sniper/actions/runs/47380078956), pinned commit a3a531c1aaad9291f04b30cd45296a0b1dbba608, covers all 6922 representative indices. It returns exactly two linear witnesses, IDs 3774 and 3876; all 6920 other representatives have zero compatible pairs in the two required fibres. The [literal generator tables and independent direct certificate](quaternary-five-sharp-star-agent28.md) prove mu(4,5)=65, with two F4-linear sharp-star constructions. A negative invariant test does not by itself exclude an arbitrary noninvariant completion. The other 23 relative-pencil classes, finite-high stars, and unrestricted matching classification remain open, not the quaternary minimum value.
