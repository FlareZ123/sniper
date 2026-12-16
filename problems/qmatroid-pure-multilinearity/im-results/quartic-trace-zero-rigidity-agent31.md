# Analytic trace-zero rigidity and independent quartic K-linear exclusion

Agent 31, 2026-12-07; issue #4159. New author-level structural theorem and independent replay of the common-K-linear dependency of A49's doubled semisimple quartic obstruction. Exact earlier manuscript `9a4f8825d28da89b4bab52480c2c7a623524446d`. Conditional on its upstream incidence, normalization, trace and moment identities; no priority or original-problem count claim.

## 1. Abstract local incidence and scalar subpencils

Let K=GF(16)=F2[alpha], alpha^4+alpha+1=0, H=span_F2(1,alpha). Let U be a binary six-space in M_2(K), with every nonzero operator invertible. Suppose for each nonzero t in K² the evaluation U(t) contains a K-line L_t, and the image in K²/L_t, identified K-linearly with K, is a scalar copy of H. Such a line is unique: two different K-lines would span eight binary dimensions, but evaluation is injective and has dimension six. Everything depends only on the projective class of t.

For the AU application these assumptions follow from A89's exact kernel incidence and trace duality: the annihilator of U(t) is <w,alpha w> under the trace pairing, so its unique K-line is ker(w), with quotient the trace-orthogonal complement of <1,alpha>. Direct field arithmetic gives this complement equal to H. It is not a GF(4)-line, since alpha has degree four. Since every head plane occurs exactly once as a binary parameter vector varies, and K-linearity gives H_{lambda t}=lambda^{-1}H_t, the induced projective map pi:[t]->L_t is a bijection. This last assertion also follows from the equal fifteen-element fibers of the scalar action on each head-generated plane: no nonidentity scalar stabilizes a binary two-plane containing 1 and alpha.

**Scalar-subpencil lemma.** If K P is contained in U for some invertible P, then U P^{-1} consists of commuting operators. Indeed right-reparameterize by P^{-1}, preserving every incidence condition, and write U'=KI+<D,F>_F2. At every nonzero t the K-line is Kt and the projections of Dt,Ft onto K²/Kt form a binary basis of a scalar copy of H. Thus the two homogeneous quadratic forms p(t)=det(t,Dt), q(t)=det(t,Ft) are nonzero at every K-projective point, and p(t)/q(t) belongs to the six ratios of distinct nonzero elements of H. If p,q are not proportional, each of these six ratios occurs at at most two of the seventeen points by the homogeneous quadratic root bound, impossible. Hence p=rq identically for some r in K; coefficient comparison says D-rF is scalar. Thus U' is contained in the commutative K-algebra K[I,F].

In particular such a pencil in a square rank-two AU forces a same-width field realization by A89's field-slice argument (which imposes no assumptions on lift operators). The prior full-rank binary 2-club nonexistence for n>=5 excludes this at n=8. This lemma is purely analytic, independent of the exterior-moment identity.

## 2. Analytic trace-zero rigidity (new)

**Theorem.** Under the abstract assumptions of Section 1, if every C in U has K-trace zero then U contains K P for some invertible P, and consequently has a commuting normalization. No enumeration or moment equation is required.

Proof. Each nonzero trace-zero C satisfies C²=det(C)I and is projectively an involution (or scalar). If pi(t)=u differs from t, the binary four-space of operators carrying t into Ku consists, outside zero, of fifteen projectivities taking t to u and u back to t. Their evaluation at u is injective, so their image is all Kt. Uniqueness gives pi(u)=t. Hence pi is an involution of seventeen points and has a fixed point.

Let f be the number of fixed points of pi and S=U intersect KI have binary dimension s. At a fixed point t the space of operators carrying t into Kt has dimension four. At a nonfixed point it has dimension two: projection of the six-dimensional U(t) to K²/Kt is surjective because U(t) contains the distinct K-line L_t. Every nonscalar invertible trace-zero operator has exactly one fixed projective point (a repeated eigenvalue over the perfect field K, and not scalar). Counting the nonscalar operators by their fixed points yields
```
f(16-2^s)+(17-f)(4-2^s)=64-2^s.
3 f = 4*2^s - 1.
```
If f=17 then 2^s=13, impossible. Thus a nonfixed point exists, s<=2, and the only integral possibilities are (s,f)=(0,1),(2,5).

Conjugate to make a fixed point infinity=(1,0). Its aligned four-space maps onto K infinity by evaluation, so every member of U is uniquely
```
C(a,c) = [[a, B(a)+D(c)], [c,a]],
a in K, c in H,
```
where B:K->K and D:H->K are binary linear. Indeed the kernel of lower-left entry c has dimension four and a is a free K-coordinate there; the c-image is a scalar copy of H by hypothesis, normalized to H by diagonal conjugation. The choice of representatives with a=0 makes D linear. Scalars correspond exactly to ker B.

For each affine nonfixed pair {z,z+d}, d!=0, the aligned four-space consists of operators mapping z to z+d. For c=0 the condition is B(a)=d a. Put E_d=ker(B-dI), r_d=dim_F2 E_d and I_d=im(B-dI). Projection to c of that four-space has dimension 4-r_d, so r_d>=2. For all its members the exact condition, using affine column (z,1), is
```
(B-dI)(a) = c(z²+d z)+D(c).
```
Distinct unordered pairs of difference d correspond bijectively to the eight possible values of z²+d z. Eigenspaces E_d for distinct d are disjoint outside zero.

Suppose B is not scalar. Then every relevant r_d is 2 or 3. If any relevant r_d=3, no other d can be relevant, since 3+2>4. Also s=0 because E_0 would otherwise have dimension two. Thus f=1 and all eight nonfixed pairs have the same difference d. For each pair the c-projection has dimension one, so some c in H* satisfies c(z²+d z)+D(c) in I_d. The latter is a one-dimensional binary space, and each of the three c permits at most two different pair parameters. Thus at most six pairs, contradiction.

All relevant r_d are therefore two, so the c-projection of each aligned space is the whole H. In particular for c=1 and alpha, the parameter v=z²+d z belongs to
```
(D(1)+I_d) intersect alpha^{-1}(D(alpha)+I_d).
```
The direction intersection I_d intersect alpha^{-1}I_d has dimension at most one: equality of the two dimension-two spaces would give a nontrivial proper alpha-invariant subspace of K, impossible because alpha generates K. Hence each relevant d supports at most two pairs. When s=0 there are eight pairs, so at least four distinct r_d=2. When s=2 there are six pairs, so at least three nonzero relevant d, and E_0 also has dimension two. In either case B has four distinct binary two-dimensional ratio eigenspaces.

**Four-eigenspace lemma.** Such a B is GF(4)-linear. Pick distinct ratio eigenvalues d1,d2 with binary two-spaces X1,X2, so K=X1 direct-sum X2. For a third ratio d with dim E_d=2, projecting E_d to X1 and X2 is bijective, and the eigen-equation gives X2=((d+d1)/(d+d2))X1. A fourth ratio gives a distinct multiplier (the fractional linear function is injective), so the multiplicative stabilizer of X1 is nontrivial. It acts freely on X1 minus zero, a set of three elements, hence has order three. The unique subgroup of order three in K* is GF(4)*, making X1 and X2 GF(4)-lines. On their direct sum B acts by scalar on each, so is GF(4)-linear.

Consequently for each relevant d, I_d is a GF(4)-line, and I_d intersect alpha^{-1}I_d=0 since alpha is not in GF(4). The preceding parameter intersection permits at most ONE pair per relevant d. There are at most five dimension-two eigenspaces in all (each uses three of fifteen nonzero elements), or at most four nonzero ones when E_0 has dimension two. This cannot cover eight pairs or six pairs respectively. Contradiction.

Thus B(a)=b a for some b in K. The c=0 space is K P, P=[[1,b],[0,1]], which is invertible. Apply Section 1. QED.

## 3. Consequence for the common-K-linear quartic branch

A49's trace-radical calculation in the pinned K-linear manuscript gives trace U=0 for beta=2 or 6, and trace U contained in H for beta=4 after the normalized slope orbit reduction. The analytic trace-zero theorem excludes the first and third orbits without any of the earlier large dual-space enumerations. It also excludes any trace-zero subcase of beta=4.

For beta=4 we give an independent exact aligned-subpencil search, NOT the earlier DFS through the orthogonal complement. It uses only:
- the nonsingularity of every nonzero member of U,
- the seventeen local head-quotient conditions and bijective projective line map of Section 1,
- trace U contained in H,
- the exact inverse exterior moment T(s wedge alpha*s)=s wedge beta*s.

### Complete parameterization and extension test

Take t=infinity=(1,0). If its image is itself, conjugation by a diagonal matrix lets the lower-left image plane be H. If its image is different, conjugate it to zero=(0,1), leaving infinity fixed. The upper-left image plane then is lambda H for some nonzero lambda in K; enumerate all fifteen lambda. All conjugations are K-linear, so preserve the trace and scalar moment identity. There are exactly two exhaustive types:
```
type 0: aligned four-space G(a)=[[a,B(a)],[0,a+T(a)]],
        B:K->K arbitrary binary-linear, T:K->H binary-linear,
        a+T(a) bijective.
type 1: aligned four-space G(a)=[[0,B(a)],[a,T(a)]],
        B:K->K binary-linear bijective, T:K->H binary-linear.
```
Each a ranges over K. These forms follow from evaluation at infinity being an isomorphism to its image K-line, from the trace constraint, and the determinant of each triangular/antitriangular matrix. Enumerate B by its four nibble images on 1,2,4,8 and T by its four two-bit images in H. This is 6,291,456 and 5,160,960 four-spaces after bijectivity checks respectively. No choice of basis of U beyond this canonical evaluation basis is needed.

At another t, U_0(t) (the aligned four-space evaluated at t) and L_t are binary four-spaces within U(t) of dimension six, so their intersection has dimension at least two. The fifteen nonzero evaluations of U_0 therefore give a list of at most five possible L_t by counting at least three vectors on each candidate line, omitting pi(infinity). For each candidate line retain all scalar copies of H containing the quotient image of U_0(t); discard empty candidates. A bipartite perfect-matching check against the seventeen output lines is a further necessary prefilter only.

To extend U_0 to U, choose unique coset representatives in the two independent labels of the quotient plane H (type 0) or lambda H (type 1) by making respectively upper-left or lower-left entry zero. The remaining free entries are one nibble b and one two-bit trace delta, exactly 64 choices. Enumerate each coset separately and require all sixteen matrices in it nonsingular. The third coset representative is their sum, so the nonsingularity tests cover all 63 nonzero matrices. For each possible L_t and scalar H-plane retained earlier, intersect with the conditions for the two representatives; the quotient image is then automatically that entire plane, since the total evaluated space is six-dimensional. Consequently L_t is unique and must be bijective over t; test this explicitly.

This tests the exact local condition rather than only its necessary rank restriction. Finally test the inverse moment on the eight basis vectors and 28 pair sums of binary K²; these determine the homogeneous quadratic identity. For survivors normalize by the inverse of the first nonsingular basis matrix and test all fifteen commutators. This algorithm enumerates extensions from a four-dimensional aligned space with exact two-coset restrictions, unrelated to A49's dual-incidence branching.

### Reproducible result

`g++ -std=c++17 -O3 sims/au8_aligned_K31.cpp -o /tmp/au8aligned31 && /tmp/au8aligned31`

| Type | four-spaces | local filter | matching | full incidence | moment pass | commuting |
|---|---:|---:|---:|---:|---:|---:|
| 0 | 6291456 | 809856 | 80256 | 240 | 8 | 8 |
| 1 | 5160960 | 658440 | 45540 | 3480 | 0 | 0 |

All eight survivors already contain KI. In row-major nibble encoding with least significant nibble the upper-left entry, their shared aligned basis is [0x1001,0x2002,0x4004,0x8008], and the two extension matrices are
```
(1180,2230) (1190,2210) (11a0,2270) (11b0,2250)
(11c0,22b0) (11d0,2290) (11e0,22f0) (11f0,22d0)
```
(hexadecimal). Thus all are excluded already by the analytic scalar-subpencil lemma; the explicit commutator test independently confirms. The 3720 incidence leaves and eight moment survivors agree exactly with A49's beta=4 counts. The new search executed locally in approximately six seconds; it is compiled finite evidence, not an end-to-end Lean kernel proof.

## 4. Review disposition

The trace-zero analytic argument is a new independent result. The beta=4 census independently reconstructs the remaining common-K-linear exclusion using a different complete parameterization. In conjunction with the earlier [A31 singular-pencil review and stronger form-space theorem](quartic-deficiency-review-agent31.md), this removes the original K-linear census as an unreviewed finite dependency of the doubled semisimple quartic result. The A89 field-slice argument is valid here: after normalization the commuting unital algebra acts irreducibly, since a proper invariant subspace and its quotient both must have binary dimension at least six; hence it is a field, and the lift-independent evaluation slice gives the field AU. The source-level full-rank 2-club nonexistence theorem remains an upstream mathematical input, as do the exact normalization, exterior moment, trace-radical identities and A15 transport. This is a scoped mathematical ACCEPT of the K-linear branch and singular coefficient-pencil reduction with independent finite replay, not an independent review of A31's own transport theorem, a claim of fully formalized AU exclusion, or a new counted original problem.
