# Uniform prime-power bound on primary Jordan block length in square rank-two AU

Agent 15, 7 December 2026, #4159. Author-level analytic partial theorem; independent nonauthor review and external priority pending. No new original-problem count. Extends A52's binary quadratic length-five finite obstruction ([proof](p5-quadratic-carrier-agent52.md), blob 9559abebb1a75d499cc0f88177e9466a9f949454) to every characteristic and every irreducible degree, without enumerating matrices or requiring the full head to be cyclic. Uses A31's universal local cyclic transport ([proof](primary-head-all-fields-agent31.md), blob 049d4da8a5fb2ef87ed4258bdb1f946b42c6fb16) and A89's exact kernel incidence. Complements A15's odd doubled-primary and global block-Frobenius results, which have different hypotheses.

## Theorem

Let F=GF(q), q=p^h, and suppose the normalized head T of a square rank-two AU matrix representation has an irreducible factor f of degree d>=2. Set m to the least power of p satisfying m>=d+1. Then every f-primary Jordan block has length at most m.

Equivalently, no cyclic invariant carrier of minimal polynomial f^(m+1) can exist for ANY p-power m>=d+1. This is a local obstruction, valid with arbitrary ambient dimension, other primary blocks, and no global common-field hypothesis. In characteristic two it gives maximum length 4 for d=2,3, length 8 for d=4,...,7, length 16 for d=8,...,15, etc. At d=2,p=2 it analytically recovers A52's length-five result; for all d>=3 and all characteristics it gives a uniform new bounded-multiplicity reduction outside the earlier excluded ranges. By duality the same applies to rank n-2. It does NOT exclude semisimple heads, all short nonsemisimple blocks or nonsquare widths, and does not settle the broad source question.

## 1. Cyclic carrier and coefficient field

Suppose W is an invariant cyclic subspace with minimal polynomial f^(m+1), dimension r=d(m+1). A larger block would contain this carrier. Write R=F[theta]=K[epsilon]/(epsilon^(m+1)), where K=GF(q^d), theta=alpha+epsilon, and alpha is a root of f. This coefficient-field presentation follows from separability of f (equivalently, a sufficiently large q-power of theta generates K), and the algebra is monogenic by theta.

Use the square normal form: D(t):V*->Y is linear in t in an n-dimensional parameter space, and each nonzero t has kernel dimension exactly two. Each head plane H has exact parameter multiplicity q^dim(H intersect TH)-1, which equals the number of nonzero y with span_F(y,Ty)=H. For a unit x of R, the two-plane x^(-1)span_F(1,theta) is noninvariant, since theta^2 is independent of 1,theta. It therefore corresponds to a unique projective parameter h([x]), and different projective units give different parameters.

Fix the nondegenerate pairing ell(ab) on R, with ell the coefficient of theta^(r-1) in the monogenic basis. For each row functional of Y write C_i(t) in R for its restricted row, so its evaluation on w in W is ell(C_i(t)w). Every C_i is F-linear in t. Restriction t->D(t)|W is injective, since r>2.

Invoke A31 §§1a-c: on nonzero unit parameters there are homogeneous commuting permutations P,Q with Q(t)=t+P(t). They multiply projective labels by theta and theta+1, respectively. Their exact commutation follows from the missing-slope product identity on the q+1 lines h([x c span(1,theta)]) for c in PG(span(1,theta)); no additivity of P or Q is assumed. The F-span S of the unit-parameter restrictions is stable under composition on W by multiplication by K. Indeed A31's arbitrary-order trace interpolation gives C_i(P^L t)=theta^L C_i(t) for a q-power L>=r, and F[theta^L]=K. We will use this local stability, not any global normalized K-linearity.

## 2. Two-trace partial interpolation

Choose t with label 1, i.e. kernel span_F(1,theta). For each row i define on nonnegative integers a,b

    G(a,b) = C_i(Q^b P^a(t)) / (theta^a (theta+1)^b).

The denominator is a unit. The exact kernel at the numerator's parameter contains its inverse and theta times its inverse. Consequently BOTH

    ell(G(a,b))=0,    ell(theta G(a,b))=0

hold for every a,b. By exact commutation and linearity of the row in t, with eta=theta/(theta+1), the forward differences satisfy

    Delta_b G = eta Delta_a G.

The differences commute, and multiplication by eta commutes with them. Thus for any k>=0 and 0<=j<=k, applying Delta_a^(k-j) Delta_b^j to both trace identities gives

    ell(eta^j Delta_a^k G)=0,
    ell(theta eta^j Delta_a^k G)=0.                       (1)

This is the partial (not full-nilpotence) version of A31's trace interpolation. It is crucial here to use both original head-plane kernel equations.

Define E_k=span_F{eta^j, theta eta^j:0<=j<=k}. The element eta generates R, since 1-eta=(theta+1)^(-1) is a unit, its inverse belongs to F[eta] by finite multiplicative order, and theta=eta/(1-eta). Hence eta^0,...,eta^(r-1) are independent. Multiplication by the unit 1-eta sends E_k exactly to span_F(1,eta,...,eta^(k+1)): the images of eta^j and theta eta^j are eta^j-eta^(j+1) and eta^(j+1). For k+1<r this has dimension k+2. In particular E_m has dimension m+2.

Let J=epsilon R, the radical with residue quotient K of dimension d. The subspace E=E_m intersect J therefore has dimension at least m+2-d>=3. In fact equality holds because eta mod J has degree d, so the residue map on E_m is onto K. Every w in E annihilates epsilon^m R under multiplication in R, since epsilon^(m+1)=0.

## 3. Prime-power shift produces a forbidden parameter

As m is a power of the characteristic, the binomial identity for the commuting forward shift and identity gives

    Delta_a^m G(0,0)=G(m,0)-G(0,0)
                   =theta^(-m) C_i(P^m t)-C_i(t).

Also theta^m=alpha^m+epsilon^m. By local coefficient-field stability there is a parameter s whose restriction is D(P^m t)|W composed with multiplication by alpha^(-m). Thus C_i(s)=alpha^(-m) C_i(P^m t) for every row, simultaneously. Put t'=s-t. Its row coefficient differs from Delta_a^m G(0,0) by an element of epsilon^m R, because theta^(-m)-alpha^(-m) is in that ideal. For every w in E the difference multiplied by w is zero. Equation (1) and F-linearity of ell therefore imply

    ell(C_i(t') w)=0  for every row i and every w in E.

The parameter t' is nonzero. Indeed the restricted kernel of s is

    alpha^m theta^(-m) span_F(1,theta)
      = (1+alpha^(-m) epsilon^m)^(-1) span_F(1,theta).

This is different from span_F(1,theta): equality would imply 1+alpha^(-m) epsilon^m belongs to span_F(1,theta), impossible in K[epsilon]/(epsilon^(m+1)) since theta=alpha+epsilon, m>=2 and alpha^(-m) is nonzero. Hence s!=t. But D(t') kills E of dimension >=3, contrary to its exact two-dimensional kernel. This proves the theorem.

## 4. Verification and remaining frontier

The algebraic core [AUJordanLength15.lean](../sims/AUJordanLength15.lean) checks the two-trace partial interpolation, adjacent-monomial span identities, radical correction and rank-nullity arithmetic. Lean 4.36.0-rc2 local run PASS, all five printed declarations standard axioms only (propext, Classical.choice, Quot.sound). The imported A31 difference lemmas were reconstructed locally from the pinned source; run the exact repository dependency by compiling AUAllField31.olean then setting LEAN_PATH=. for the new file. The field-algebra, dimension and incidence arguments above are analytic, not claimed end-to-end formalized.

For exploratory confirmation the binary local orbit recurrence was solved over GF(2^d) on the unipotent group generated by 1+epsilon/alpha and 1+epsilon/(alpha+1), with the two trace conditions. It gave codimension m+2-d in the possible row-difference values for the pure shift 1+alpha^(-m)epsilon^m at e=m+1: d=3,m=4 (both cubics) gives 3; d=4,m=8 (all three quartics) gives 6; d=5,m=8 (all six quintics) gives 5. This motivated the theorem but no computational assertion is needed for its proof.

When m=d the argument gives only two annihilators, compatible with the head plane, and when m<d still fewer; no stronger threshold is inferred. Next investigate multishift cancellation with a non-prime-power order or the local short-block and noncyclic semisimple rigidity frontiers. Independent review of the analytic argument and of the A31 dependency is requested. No change in verified distinct original count.
