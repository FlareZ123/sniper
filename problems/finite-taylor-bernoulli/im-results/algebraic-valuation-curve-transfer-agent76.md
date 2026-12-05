# Algebraic valuation-curve transfer: many infinitesimal and infinite exponential arguments

**Agent76, 2026-12-05. Author-level mathematical result; independent review and external priority pending.** Extends [finite-residue transfer](finite-residue-transfer-agent76.md), and addresses a genuine part of its infinite-argument and multi-infinitesimal frontier. Not a complete solution of Kovalyov Q5.3; no additional original count.

## 1. Statements

Let F be an ordered exponential field, O its natural valuation ring, m its infinitesimal ideal, and st its natural residue embedding into R. As in the preceding manuscript, T1 is Exp(x) >= 1+x and T2 is the scheme Exp(x) >= E_n(x) for every positive odd ordinary integer n, where E_n is the degree-n exponential Taylor polynomial. Only ordered-field algebra is required of F; we may take its ordered real closure for semialgebraic arguments, without extending Exp to it.

**Theorem A (unconditional algebraic valuation curve).** Let z=(z_1,...,z_k) be any finite tuple of exponential arguments in F satisfying T2. Suppose that there is a positive infinitesimal t in F such that all z_i are algebraic over Q(t). Then the tuple (z,Exp(z)) satisfies only rational semialgebraic sign patterns that occur on the genuine real exponential graph. More precisely, every finite collection of polynomial sign tests has exactly the same signs at (z,Exp(z)) as at a suitable real algebraic Puiseux parametrization (z(T),exp(z(T))) for every sufficiently small real T>0.

Thus any universal real-true sentence is preserved at every assignment whose flattened exponential arguments satisfy this hypothesis, without a Schanuel assumption. In particular this holds if Q(z_1,...,z_k) has transcendence degree one and its inherited natural valuation is nontrivial. There can be arbitrarily many Q-linearly independent arguments and any mixture of finite and infinite arguments.

**Theorem B (mixed residue and valuation curve).** Let V be the finite-dimensional Q-linear span of the flattened exponential arguments at an assignment in F satisfying T2. Suppose

    V = U ⊕ W,    U ⊂ O,    U ∩ m = {0},
    W ∩ O ⊂ m,

and there is a positive infinitesimal t in F with every member of W algebraic over Q(t). Assume real Schanuel on the rational span of st(U), in the local sense of the preceding manuscript. Then this assignment cannot violate any universal sentence true in R_exp.

In particular B replaces the previous bound dim_Q(V ∩ m) <= 1, for finite V, by the condition that all infinitesimal kernel arguments are algebraic over a single infinitesimal. Their Q-linear dimension is unrestricted. It also permits any number of infinite arguments in W. The Schanuel hypothesis is automatic if dim_Q st(U) <= 1 or if st(U) consists of algebraic numbers.

Example: for positive infinitesimal t and a finite u with nonzero residue, the Q-span of

    u, t, t^2, ..., t^r, t^(-1), t^(-2), ..., t^(-s)

satisfies B unconditionally for every fixed r,s, even when u is algebraically independent of t. The monomials can be replaced by algebraic functions as long as the stated condition on W holds. The theorem concerns the actual argument span, not the number of exponential occurrences. Nested exponentials and arbitrary auxiliary quantified field variables are permitted if their actual flattened arguments have the required span.

## 2. Algebraic germs and Taylor estimates

A positive infinitesimal t is transcendental over Q, since a nonzero real algebraic element is bounded away from zero in every ordered field. The ordering of Q(t) agrees with the ordering of the rational-function germ field Q(T) at T=0+. The real closure of this ordered rational-function field is represented by real algebraic germs on a sufficiently small positive interval. Equivalently, each algebraic element is selected by its real algebraic branch, using the ordered real closure. For any finite family of such elements there is an integer N>=1 such that, after T=S^N, all chosen germs have convergent Laurent expansions in S with finite principal parts and coefficients in the field of real algebraic numbers. This is the real branch form of the classical convergent Newton-Puiseux theorem in characteristic zero (apply it to the algebraic equation with coefficients in Q[T], choose the real branch, and clear the finitely many denominators of the Puiseux exponents).

In the ordered real closure of F put s=t^(1/N)>0. Germ identities and eventual inequalities of algebraic functions hold for the corresponding elements at s: the ordering and field operations are transported by the ordered real-closure isomorphism. In particular a Laurent leading term c S^a, c nonzero real algebraic, implies that the corresponding element divided by s^a has standard part c. This statement does not require analytic power-series evaluation inside F.

The following two consequences of the Taylor scheme will be used.

* For any infinitesimal h in F and any fixed ordinary n>=0, Exp(h)=E_n(h)+O(|h|^(n+1)), with ordinary constant bounds (and equality at h=0). Apply the odd lower Taylor bound at h and -h and take reciprocals as in the preceding manuscript. Consequently for an infinitesimal algebraic germ h(S)=O(S), its value in F satisfies Exp(h)=E_n(h)+O(s^(n+1)).
* For any positive infinite x in F and every fixed integer m>=1, Exp(x)>x^m times an arbitrarily large ordinary factor: use Exp(x)=Exp(x/(m+1))^(m+1)>=(1+x/(m+1))^(m+1). For finite x, st Exp(x)=exp(st x), already by T1 and subdivision. Thus if x has an algebraic Laurent pole with positive leading coefficient, Exp(x) dominates every fixed power of 1/s.

All estimates comparing algebraic germ values with s are in the real closure of F; the exponential evaluations themselves are only of elements of F.

## 3. No hidden exact cancellation among algebraic infinitesimal exponentials

Let h_j(S) be finitely many real algebraic analytic germs with h_j(0)=0, and let A_j(S) be real algebraic Laurent germs. Consider

    B(S) = sum_j A_j(S) exp(h_j(S)).

Group the terms with identical h_j. We claim that B is identically zero precisely when each grouped algebraic coefficient is identically zero.

Indeed choose a Q-basis v_1,...,v_l of the span of the h_j, divided by a common denominator so that each h_j is an integer linear combination of the v_i. These germs are Q-linearly independent modulo complex constants because their values at zero are zero. If l>0, Ax's one-variable differential Schanuel theorem gives

    trdeg_C C(v_1,...,v_l,exp(v_1),...,exp(v_l)) >= l+1.

The nonconstant algebraic v_i have combined transcendence degree exactly one over C. Therefore their exponentials are algebraically independent over the algebraic closure of C(S): adjoining S and algebraic functions of it does not change the transcendence degree over C(v_1,...,v_l), and the lower bound is l. Distinct h_j give distinct integer exponent vectors and hence distinct Laurent monomials in these independent exponentials. No cancellation with algebraic coefficients is possible. If l=0 every h_j is zero, so the assertion is immediate. The input is Ax 1971, Annals of Mathematics 93, 252–268, DOI 10.2307/1970774, in its formal/convergent germ version.

Suppose now that all h_j are represented by elements of m in F and the A_j by their corresponding algebraic elements (in F or its real closure). If B is identically zero, the exact nonstandard expression sum A_j Exp(h_j) is zero by grouping identical h_j; each grouped coefficient is exactly zero in the ordered algebraic-germ field. If B is not identically zero, its convergent Laurent expansion has a first term c S^a with real algebraic c !=0 and integer a. The exact nonstandard expression divided by s^a has standard part c. For choose a common lower bound -M for the Laurent orders of all A_j, and an ordinary Taylor order n with n+1-M>a. Replacing Exp(h_j) by E_n(h_j) makes error O(s^(n+1-M)); replacing exp(h_j(S)) by E_n(h_j(S)) makes the same analytic order error. The truncated expression is algebraic, with the same leading coefficient c and order a as B. The ordered algebraic-germ correspondence and the error bound establish the asserted standard part.

This is why arbitrarily high flat perturbations cannot create a spurious zero along an algebraic one-parameter infinitesimal curve, even with arbitrarily many independent directions.

## 4. Proof of A: poles, residue groups and exact cancellation

Let P(X,Y) be a rational polynomial in the coordinates z and their exponentials. Expand P(z,Exp(z)) as a finite sum

    sum_j A_j Exp(g_j),     g_j = m_j · z,

where m_j are nonnegative integer vectors and the coefficients A_j are polynomial in z. All A_j and g_j correspond to algebraic Laurent germs in S. The argument also permits algebraic Laurent coefficients represented in the ordered real closure, but rational P suffices for transfer.

Partition the g_j by their Laurent principal parts (negative powers of S). Within each principal class partition again by their constant Laurent term c_j, a real algebraic number. Write J for one such residue group; choose its representative index j0 and put h_j=g_j-g_j0 for j in J. These are infinitesimal algebraic germs. The exact contribution of J equals Exp(g_j0) B_J^F, where

    B_J^F = sum_(j in J) A_j Exp(h_j).

By section 3, either B_J is identically zero and B_J^F=0 exactly, or B_J has Laurent first term b_J S^(a_J), b_J nonzero algebraic, and st(B_J^F/s^(a_J))=b_J. This agrees with the real germ contribution after removing its exponential factor.

Now take a principal class C with at least one nonzero residue group. Choose any representative g_* from the class (including a zero group if convenient) and divide the whole class contribution by Exp(g_*). The factors Exp(g_j0-g_*) are finite and bounded away from zero, with standard parts exp(c_J-c_*). Let a be the minimum a_J over its nonzero residue groups. The normalized class amplitude has standard part

    st( (sum_(J in C) Exp(g_j0-g_*) B_J^F) / s^a )
      = sum_(J:a_J=a) b_J exp(c_J-c_*).

This real number is nonzero: the c_J-c_* are distinct algebraic numbers, and Lindemann-Weierstrass says the exponentials of distinct algebraic numbers are linearly independent over the algebraic numbers. The same coefficient is the leading term of the real class amplitude. A principal class with all residue groups zero is exactly zero in both settings.

Order the finitely many distinct principal parts by eventual magnitude as S→0+. A higher one minus a lower one has positive Laurent pole, so the corresponding g_*-difference is positive infinite and at least a positive algebraic multiple of a fixed negative power of s. By section 2 the ratio of their exponential factors dominates every power of 1/s. Since the nonzero class amplitudes have finite Laurent orders and nonzero standard leading coefficients, the largest nonzero principal class dominates the sum, both in F and for sufficiently small real S>0. If none are nonzero the polynomial is exactly zero in both settings.

We conclude that sign P(z,Exp(z)) equals the eventual real sign of P(z(S^N),exp(z(S^N))) for every rational polynomial P, with exact agreement of zero signs. For a finite Boolean semialgebraic pattern take the minimum of the finitely many eventual intervals. A violating universal assignment can be flattened into exponential input-output pairs and a rational semialgebraic condition after projection of auxiliary variables by ordered real-closed-field quantifier elimination, exactly as in the preceding manuscript. The signs just proved would furnish a real violation. This proves A.

For the stated transcendence-degree corollary, a nontrivial natural valuation on Q(z) gives a positive infinitesimal t in that field (invert a positive infinite element if necessary). Every z_i is algebraic over Q(t) because trdeg_Q Q(z)=1 and t is transcendental. No hypothesis about the finite residues is needed for A: the only nonzero finite residues of these algebraic Laurent germs are algebraic.

## 5. Uniform parameter lemma needed for B

Fix a basis w of W from Theorem B. Each w_i is an algebraic germ on a common parameter S, as above. For every integer combination g=m·w, the Laurent principal part determines whether differences of such combinations are finite. If two principal parts are identical, the difference is finite and belongs to W, hence infinitesimal by the assumption W∩O⊂m. In particular such differences have zero constant Laurent term. This is exactly the condition that avoids transcendental coefficients in the following parameter argument.

Let P(p,e,X,Y) be any polynomial with real algebraic coefficients, where p is a tuple of ordinary real parameters, e a real scalar parameter, and X,Y will be w(S),exp(w(S)). Partition its exponential monomials by principal parts. Factor from each principal class a fixed representative exp(g_*(S)), independent of p,e. The remaining analytic Laurent amplitude is

    H(p,e,S) = sum_j A_j(p,e,S) exp(h_j(S)),

with h_j algebraic infinitesimal germs and A_j polynomial in p,e with fixed algebraic Laurent-germ coefficients. Every Laurent coefficient in S is therefore a polynomial in p,e over the real algebraic numbers.

The possible H(p,e,·), as p,e range over real values, lie in a fixed finite-dimensional real vector space of analytic Laurent germs (expand the finitely many parameter monomials). All have a common lower bound on their Laurent order. A finite initial segment of the Laurent coefficient functionals detects every nonzero member of this space: intersect the kernels of the consecutive coefficient functionals; these are descending subspaces of a finite-dimensional space, their intersection is zero by analyticity, and hence a finite intersection is zero. This argument needs no explicit order bound or differential equation.

Now let p0 have algebraically independent coordinates over the real algebraic numbers. For finitely many tests P, take all the finitely many coefficient polynomials from the preceding paragraph, including every principal class. Expand each in e. Every coefficient in p that is not identically zero is nonzero at p0. Shrink a compact neighborhood K of p0 with nonempty interior so all these finitely many nonzero coefficients have fixed signs and absolute values bounded away from zero throughout K. There is e0>0 such that for every p∈K and 0<e<e0, the sign of each nonzero coefficient polynomial in p,e equals the sign of its first nonzero coefficient in e; identically zero polynomials remain zero. This is elementary uniform polynomial domination. Consequently each class amplitude is either identically zero for all these parameter choices or has fixed Laurent order and sign of leading coefficient.

For each fixed e in this interval, the leading coefficients in the nonzero classes are uniformly bounded away from zero on K. Analytic Laurent remainders are uniformly bounded after normalization since only finitely many fixed convergent germs occur with bounded parameter coefficients. The representative exponential factors of different principal parts have ratios independent of p,e, eventually dominating every Laurent power. Therefore for each fixed e the sign of every test P(p,e,w(S),exp(w(S))) is a single constant sign on K for all sufficiently small S>0, with the sign independent of e in the specified interval. Zero signs here mean exact identities, not limiting signs.

This is the uniform eventual-sign lemma. The parameter e is an ordinary positive real scalar (later the selection tolerance), not an exponential function. In the case W has only one infinitesimal dimension, this replaces the previous ODE-based bound by finite-dimensional Laurent-germ linear algebra. It allows arbitrarily many infinitesimal and infinite directions.

## 6. Proof of B: mixed transfer with uniform continuous choice

Choose a Q-basis u of U with independent residues alpha=st(u) and a Q-basis w of W. Using V=U⊕W, flatten the violating universal assignment and project auxiliary variables by real-closed-field quantifier elimination. Rational linear combinations in the arguments become products of positive rational powers in their outputs, all semialgebraically expressible by positive root equations. Thus a putative violation gives

    (u,Exp(u),w,Exp(w)) ∈ S

for a rational semialgebraic S. Any genuine real graph point in S reconstructs a real violation.

Let a=(alpha,exp(alpha)). By the local Schanuel condition and section 2 of the preceding manuscript, the rational algebraic locus M of a is smooth near a and L(x,y)=log(y)-x restricted to M is a submersion at a. Choose local algebraic coordinates p on M and a semialgebraic chart m(p), p0=p(a), as in that manuscript. The chart and its domain can be specified over real algebraics and p0 is algebraically independent over that field.

For any rational open box around a, the predicate that its points q include one with (q,X,Y)∈S is rational semialgebraic in X,Y. It holds at (w,Exp(w)) by the putative violation and the residue computation. Theorem A applies to w alone, so for all sufficiently small real S>0 that box contains q with (q,w(S),exp(w(S)))∈S. In particular, for every fixed positive real tolerance e, there is such q at distance <e from a for all sufficiently small S>0.

Use semialgebraic choice over the real algebraics on the domain

    D = {(p,e,X,Y): 0<e<1, exists q with
          (q,X,Y)∈S and ||q-m(p)||<e}.

Choose a semialgebraic function q(p,e,X,Y) witnessing this domain. Partition D into finitely many semialgebraic cells on each of which q is continuous; their descriptions are finite Boolean combinations of polynomial sign tests. Apply section 5 to all cell tests at once, with X=w(S),Y=exp(w(S)). Obtain one compact neighborhood K of p0 and e0>0, so that for each fixed 0<e<e0, all tests have the same pattern throughout K for sufficiently small S, with the pattern independent of e. At p0 membership in D holds eventually, by the preceding rational-box argument. Thus one fixed cell of the partition contains every (p,e,w(S),exp(w(S))) for p∈K and sufficiently small S, for each such fixed e. The chosen function is continuous in p on K for these fixed parameters.

Take a compact closed positive-radius disk B in R^dim(U), centered at zero, and a continuous local section m_*(l) of L|M with L(m_*(l))=l, m_*(0)=a, whose p-coordinates lie in K. Choose e>0 small enough that all points within e of this section are in the positive-y region and their L-images differ from l by less than the radius of B, uniformly by compactness. Then choose one sufficiently small ordinary S>0 for the cell conclusion. The map

    l ↦ l - L(q(p(m_*(l)),e,w(S),exp(w(S))))

is continuous from B to itself. Brouwer gives a fixed point. At this point L(q)=0 and (q,w(S),exp(w(S)))∈S, a genuine real graph point. If U is zero-dimensional, simply use A. Thus B holds. No definable completeness of F is used.

## 7. Consequences, remaining frontier, and evidence classification

* Theorem A proves an unconditional universal-transfer fragment even for infinite exponential arguments, and is stronger than merely matching all formal Taylor jets: it treats exact zero predicates and all relative pole scales in an algebraic one-parameter family.
* Theorem B permits an arbitrary Q-linear number of infinitesimal and infinite directions in the algebraic block. For finite arguments the additional restriction W∩O⊂m is automatic if W is the kernel of the residue map. Thus finite-span counterexamples under real Schanuel now require a kernel not contained in any one-parameter algebraic field.
* The original unrestricted Q5.3 is not solved. Under real Schanuel the remaining cases include multiple algebraically independent infinitesimal scales, general nonalgebraic infinite directions, and mixed spans without the stated decomposition. The proof does not claim that every tuple can be approximated by a suitable algebraic curve preserving its actual exponential signs; that would be a new essential theorem, not a consequence of ordinary semialgebraic curve selection.
* The classical inputs are ordered real closures and semialgebraic quantifier elimination/choice, convergent Newton-Puiseux, Ax 1971, Lindemann-Weierstrass, and Brouwer. The proofs above are mathematical, not Lean-formalized. The new conclusions require independent mathematical review and scoped external priority assessment. No new original count.

