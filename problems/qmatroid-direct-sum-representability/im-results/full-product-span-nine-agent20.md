# Full product span obstruction at degree nine (Agent20)

**Theorem.** For every prime power q, put F=F_q and K=F_(q^9). Suppose A,B are four-dimensional F-subspaces of K such that projective multiplication P(A) × P(B) → P(K) is injective (equivalently, A*/A* and B*/B* intersect only in F*). Then span_F(AB)=K. In particular no pair having product span eight can represent the equal-height-four direct sum at degree nine.

This is an unrestricted necessary condition, not an unrestricted nonexistence proof. It applies also to the known positive ternary and quaternary degree-nine cases. The proof uses only a trace-dual reduction and finite projective incidence of quadratic forms, and works in characteristic two as well.

## 1. Reduction to a symmetric multiplication kernel

Assume span(AB) is proper. For any independent a,b in A, the ratio condition gives aB ∩ bB=0, so aB+bB has dimension eight. Thus span(AB) has dimension eight. Nondegeneracy of the field trace pairing permits scaling B so that Tr(AB)=0. Put C=B^perp, of dimension five; then A⊂C. For every two-dimensional U=span(a,b)⊂A, we have

    aC+bC = K,

because its trace annihilator is a^(-1)B ∩ b^(-1)B=0. Let Sym²(C) be the degree-two component of the ordinary commutative symmetric algebra, with multiplication map m:Sym²(C)→K. The formal subspace U·C has dimension 2·5−1=9 (choose a basis of C beginning with a,b), and m is therefore injective on U·C. This is the only algebraic property of C needed below.

Write C=A⊕Fc, and L=ker(m|Sym²(A)), d=dim L. Since dim Sym²(A)=10 and dim K=9, d≥1. Regard Sym²(A) as quadratic forms on the dual A*. Every nonzero Q∈L vanishes identically on no two-dimensional subspace W⊂A*: otherwise Q belongs to U·A⊂U·C for U=ann(W), contrary to injectivity. This follows by choosing coordinates with U the first two linear forms. Vanishing as a function also implies formal zero for a homogeneous quadratic even over F_2, by evaluation on individual basis vectors and sums of pairs.

## 2. Two elementary zero counts

A quadratic form in four variables over F with no projective line of zeros has exactly q²+1 projective zeros. A quadratic form in three variables with no projective line of zeros has either 1 or q+1 projective zeros.

For completeness, any homogeneous quadratic on at least three variables has a nonzero zero: summing 1−Q(x)^(q−1) over F^n in F gives zero because every monomial of Q^(q−1) has an exponent below q−1, and the sum of that coordinate power is zero (including exponent zero). Hence the number of zeros is divisible by the characteristic; zero alone is impossible. In four dimensions a singular zero v cannot belong to the radical of the polar bilinear form, because a complementary three-space has a nonzero zero w and then span(v,w) would be a line of zeros. Given a zero v not in the polar radical, select w with polar pairing B(v,w)≠0 and adjust w by a multiple of v to be another zero; scaling gives B(v,w)=1. Their hyperbolic plane has form xy and splits off orthogonally (also in characteristic two). The complementary binary form must be anisotropic, or its zero and v give a line. Thus the number of vector zeros is (2q−1)+(q²−1)(q−1), giving q²+1 projective zeros. In three dimensions, a polar-radical zero implies there is no other projective zero, as otherwise their line is zero. In the other case split the hyperbolic plane as above; the complementary one-dimensional form must be nonzero, giving (2q−1)+(q−1)^2=q² vector zeros, hence q+1 projective zeros.

In particular, for a four-variable line-free Q and a projective zero v, its polar hyperplane v^perp has exactly one projective zero of Q: any other zero in the hyperplane would give a zero line through v. This hyperplane really has dimension three by the nonradical argument.

Write P_j=(q^j−1)/(q−1).

## 3. Bound the relation space

Double count (projective Q in L, projective v in A*, Q(v)=0). Each Q has q²+1 zeros, and each v is annihilated by at least P_(d−1) forms. Thus

    P_d (q²+1) ≥ P_4 P_(d−1) = (q+1)(q²+1)P_(d−1).

For d≥3, P_d−(q+1)P_(d−1)=−(q+...+q^(d−2))<0. Hence d=1 or 2. If d=2 the count is equality and L has no common projective zero in A*: every evaluation must have a one-dimensional kernel rather than dimension two.

For any nonzero a∈A with ac in the image of Sym²(A), choose Q_a∈Sym²(A) with m(Q_a)=−ac. Consider the (d+1)-dimensional relation space L⊕F(Q_a+ac) inside Sym²(C). Restrict its forms to the three-dimensional space H_a={v∈A*:a(v)=0}, i.e. restrict Q+λQ_a there. This restriction is injective and every nonzero restricted form has no projective line of zeros: a zero line W⊂H_a has annihilator U=ann_A(W), dim U=2 and a∈U. The original form Q+λ(Q_a+ac) then vanishes on ann_C(U)=W⊕Fc* and belongs to U·C, which is impossible. A zero restriction would also have a zero line. This proves both assertions.

## 4. Case d=2

The image of Sym²(A) has dimension eight, so there exists a≠0 with ac in this image (the linear map A→K/im has kernel at least three-dimensional). The preceding restriction produces a three-dimensional space of line-free ternary quadratics. It cannot contain a form with only one projective zero: double counting projective points and projective forms, there are P_3 forms and P_3 points; each point is annihilated by at least P_2=q+1 forms, whereas every form has at most q+1 zeros. Equality is forced, so all forms have q+1 zeros.

But the restricted two-dimensional subspace L has no common projective zero, even on H_a, by Section 3. Its q+1 projective forms have exactly P_3 total zeros counted with multiplicity (each point occurs exactly once). If s are one-point forms, that total is (q+1)^2−qs; hence s=1. Contradiction.

## 5. Case d=1

Now m(Sym²(A))=K. Choose Q_a linearly in a with m(Q_a)=−ac, by a linear right inverse of multiplication, and fix a nonzero generator Q of L. For every projective a∈A the restrictions of Q,Q_a to H_a span a two-dimensional space of line-free ternary quadratics. If s_a of the q+1 forms have one zero and n_a is the number of common projective zeros, incidence counting gives

    (q+1)^2−q s_a = P_3+q n_a,
    n_a = 1−s_a.

In particular n_a≤1, and n_a=0 whenever Q|H_a has one zero.

Count pairs of projective v∈A*, a∈A with Q(v)=0, a(v)=0, Q_a(v)=0. For every one of the q²+1 zeros v of Q, the last two equations are linear in a, since a↦Q_a is linear. Their common kernel in A has dimension at least two, giving at least q+1 projective choices. Thus there are at least (q²+1)(q+1)=P_4 pairs. On the other hand each projective a contributes n_a≤1. At least one contributes zero: pick a zero v of Q and let a be its nonzero polar functional, so H_a=v^perp and Q|H_a has exactly one projective zero by Section 2. Therefore fewer than P_4 pairs exist. Contradiction. Both cases are impossible, proving the theorem.

## 6. Consequence: exact two possible trace-rank distributions

For a compatible pair define M_h=(Tr(h a_i b_j)) on fixed bases, for h∈K. The theorem implies h↦M_h is injective (a nine-dimensional F-linear matrix code). For a nonzero h modulo F*, let N_r count projective h with rank M_h=r. If two independent a in A annihilate hB, their products with B span dimension eight, so the common annihilator is exactly one-dimensional. Consequently every two-space U⊂A is in exactly one left kernel of M_h. At most one projective h can have rank one, because distinct three-dimensional left kernels in A meet in a two-space. Set ε=N_1∈{0,1}. Counting two-spaces and lines in the left kernels yields the exact necessary distribution

    N_1=ε,
    N_2=(q²+1−ε)(q²+q+1),
    N_3=P_4 P_5−ε P_3−N_2 P_2,
    N_4=P_9−ε−N_2−N_3.

The line count uses that the annihilator of aB has dimension five for each projective a. For q=5 the only possible tuples (N_1,N_2,N_3,N_4) are (0,806,117000,370475) and (1,775,117155,370350). This does not assert that either distribution is attained at q=5. It supplies a global obstruction and independent exact tests for any future witness. The same formulas hold for right kernels.

## Scope and next directions

The dimension-eight product-span obstruction is independent of the earlier cubic-subfield-line, progression, and graph-normal-form exclusions. All remaining q=5 degree-nine candidates must have full product span. It also suggests attacking the rank-one trace case by treating A∩B^perp (dimension three if rank one) as a common subspace of A and C and analyzing its ternary quartic determinant of symmetric relations.

This is an author-level proof, pending independent review and external priority confirmation. Related language: Napolitano–Polverino–Santonastaso–Zullo, *Linear sets on the projective line with complementary weights*, Discrete Math. 345 (2022), arXiv:2107.10641 (ratio-intersection criterion); Castello et al., *Constructions and equivalence of Sidon spaces*, DOI 10.1007/s10801-023-01275-x. No claim of priority for the standard geometric equivalence. The unrestricted degree-nine existence question is still open; no new counted original.
