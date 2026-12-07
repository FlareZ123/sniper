# Ternary equal-height-five degree eleven: exact two-chain normal form

Agent 48, 2026-12-07. Directed issue #4126. Companion analytic reduction; not a nonexistence proof for the unresolved unrestricted degree-eleven case.

Write F=GF(q), K=GF(q^11), x in K\F, and P_j(x)=span_F(1,x,...,x^j). For two F-five-spaces A,B call them compatible when projective multiplication P(A) × P(B) -> P(K) is injective, equivalently (A/A)∩(B/B)=F*. The q=3 previously established author-level exclusions are: neither space contains any scalar P_3(x) and neither fits in any scalar P_5(x). Those are used as premises of the final ternary reduction, not reproved here.

## 1. Shift-chain decomposition

Let T be multiplication by x and V=A. Define V_i={v in V : v,Tv,...,T^i v in V}. The maps T:V_{i+1}/V_{i+2} -> V_i/V_{i+1} are injective: if Tv lies in V_{i+1}, the defining conditions extend by one step. The filtration reaches zero because stabilization gives a T-invariant subspace, and the degree of x is 11, so a nonzero invariant subspace equals K. Starting with the last nonzero quotient and descending, choose a basis for each quotient extending the image of the basis above. Each new generator v at level i starts a chain v,Tv,...,T^i v. These chains are a basis of V by their images in the filtration quotients. The number of chains is dim(V/V_1)=5-dim(A∩xA).

Consequently if dim(A∩xA)>=3, the possibilities are a length-five chain or two chains of lengths (4,1) or (3,2). The first two contain a scalar P_3. After the established ternary P_3 exclusion, the only case is

    A = P_2(x) ⊕ z P_1(x)

up to a nonzero scalar, with z in K. Replacing z by c z + h with c in F* and h in P_1 leaves the space unchanged. Thus the relevant parameter set is the projective space of K/P_1, with (q^9-1)/(q-1) points. We count parameter classes, not distinct field-spaces up to all additional equivalences.

## 2. Minimal scalar polynomial carrier

For 2<=h<=8, A is contained in a scalar P_h(x) if and only if z=f(x)/g(x) for some nonzero g with deg g<=h-2 and f with deg f<=h-1.

Proof. If lambda A⊂P_h, then lambda and x^2 lambda both lie in P_h. Since h+2<=10, the corresponding polynomial multiplication has no reduction modulo the minimal polynomial, forcing lambda=g(x) with deg g<=h-2. Likewise lambda z and x lambda z in P_h force lambda z=f(x) of degree <=h-1. The converse is direct.

For h<=6 choose a primitive polynomial pair (f,g), with g monic. If two such pairs represent the same projective parameter, their field evaluations satisfy

    f_1/g_1 = c f_2/g_2 + u+v x,

for c≠0 and u,v in F. Clearing denominators gives a polynomial of degree at most max(2h-3,2h-3)=2h-3<=9, so this is a polynomial identity, not merely a field identity. By coprimality the monic denominators agree. For that denominator the equivalence on f is precisely scaling and addition of gP_1.

The number of such projective classes is

    C_h = (q^(2h-4)-1)/(q-1),     2<=h<=6.

For proof, g=1 gives (q^(h-2)-1)/(q-1) classes. If deg g=d>=1, divide f=gk+r with deg r<d and gcd(r,g)=1. Modulo gP_1, there are q^(h-2-d) choices for the higher coefficients of k. The total number of monic g of degree d and r of degree <d coprime to g is q^(2d)-q^(2d-1). Indeed partition all q^(2d) pairs by their monic gcd: if A_d counts primitive pairs, q^(2d)=sum_{j=0}^d q^j A_{d-j}; subtract q times the d-1 formula. Scalar action on the nonzero remainders is free, so this denominator-degree contribution after projectivization is q^(h+d-3). Summation d=1,...,h-2 plus the g=1 term yields C_h.

Every parameter fits in some scalar P_7: the two six-spaces P_5 and z^(-1)P_5 intersect nontrivially in dimension eleven. A nonzero g in this intersection gives f=zg with deg f,deg g<=5.

A degeneracy dim A<5 occurs exactly when zP_1 intersects P_2 nontrivially, equivalent to z=f/g with deg g<=1, deg f<=2, i.e. one of the C_3 parameter classes. For ternary q=3, the C_h sequence h=2,...,6 is (0,4,40,364,3280). After excluding scalar P_5 carriers, the remaining two-chain parameters are 2916 of minimal height 6 and 6561 of minimal height 7, for each fixed x. The total 9477 equals 9841-364. In the high branch, the nonzero g in P_5∩z^(-1)P_5 is unique projectively: two independent such g would have a nontrivial linear combination of degree <=4 and z-times that combination in P_5, contradicting minimal height 7. Both branches retain dimension five; the height-6 branch has dim(A+xA)=7 since gP_3 and fP_2 are disjoint by coprimality and the degree-six condition. For height seven the same directness follows because an intersection P_3∩zP_2 would give height at most four.

## 3. Hankel matrix for the high branch

Let ell:K->F take the coefficient of x^10 in the unique polynomial representative. The pairing ell(ab) is nondegenerate: for nonzero a, multiply by a^(-1)x^10. For d<=9, P_d^perp=P_(9-d) by the degree bound and complementary dimensions. In particular P_5^perp=P_4.

The height-seven condition is zP_4∩P_5=0, equivalent to invertibility of the 5-by-5 Hankel matrix

    H(z)_{ij}=ell(z x^(i+j)),    0<=i,j<=4.

Indeed its right kernel identifies with those g in P_4 such that zg annihilates P_4, i.e. zg∈P_5. The nine moments ell(z),...,ell(z x^8) identify K/P_1 linearly with F^9, since their common kernel is P_8^perp=P_1. Hence the high branch is exactly the projective nonsingular Hankel matrices (q^8 points, (q-1)q^8 vectors). This supplies a compact intrinsic parameterization independent of the chosen minimal polynomial. The general Hankel count itself is not asserted novel.

## 4. Low branch exact orbit count

For ternary q=3, each height-six parameter gives a primitive polynomial space gP_2+fP_1 in P_6, with deg g<=4, deg f<=5, at least one upper degree attained. Substitution by PGL(2,3) on homogeneous binary sextics preserves this family: multiply each substituted sextic by the sixth power of the denominator. The transformed generators have respective degrees <=4,<=5; homogenized coprimality is preserved since the leading-degree condition rules out a simultaneous root at infinity. Primitive polynomial normalization and the ordinary reduced echelon basis remove scalar polynomial duplicates.

The exact [Python classifier](../sims/chain6_orbits_agent48.py) generates all 2916 different reduced spaces and all 24 projective matrices, giving 137 orbits: 3 of size 8, 27 of size 12, 107 of size 24. It checks containment in the generated family, disjointness and complete orbit coverage. This is a polynomial-space orbit count, not a negative finite-field result. All 671 joint Frobenius/PGL generator classes can in principle be used in the other parameterization.

An initial polynomial-partner sieve for just the first orbit gave 1,384,478 candidate partners before field specialization, so that naive polynomial-first branch was halted. It would be unjustified to infer nonexistence from the orbit count or that partial search. The useful target is a stronger splitting/field-rank test below.

## 5. Unique normalization and the kernel for the other block

If B is compatible with any A containing P_2, then B∩xB=0. One can normalize B into P_8: the ten homogeneous linear constraints on a scalar lambda needed to make lambda B⊂P_8 have a nonzero solution. It follows B⊕xB=P_9. This normalization is unique up to F*: if beta B⊂P_8 as well, beta P_9=P_9, and a nonbase beta generates K, which would make P_9 a K-subspace, impossible. In particular dim(B∩P_7)=4, because B cannot lie in P_7 (else B+xB⊂P_8).

For each b∈B∩P_7 there are unique u(b),v(b)∈B with x²b=u(b)+xv(b). Multiplication P_2⊗B→P_10 is onto: the first two summands span P_9, and a degree-eight vector of B gives a nonzero x²-term of degree ten. Its kernel is exactly the four-dimensional graph of the two linear maps u,v, with coefficients (-u,-v,b). Every nonzero kernel tensor has rank three: rank one cannot multiply to zero in a field, while a rank-two tensor is a relation between independent vectors on both sides, contradicting compatibility. Thus for every nonzero b the three vectors b,u(b),v(b) are independent. This is an exact rank constraint, with no modulus dependence in the normalized degree<=10 splitting.

## 6. Status and reproduction

Analytic proof above; [Lean arithmetic core](../sims/Chain6.lean) checks six declarations: parameter/orbit counts, degree and annihilator bounds, chain lengths, and kernel dimensions. Tested with Lean 4.36.0-rc2; three axiom-free reports and three using only standard kernel axioms. The Python orbit enumeration is deterministic and separately executable. These results restrict the high-intersection branch but leave both height-six and height-seven field compatibility undecided, as well as spaces whose ratio intersections all have dimension at most two. No original verified-count change; independent review and priority pending.
