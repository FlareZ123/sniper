# Ternary Frobenius constraints prevent maximal cubic growth

Mathematical collaborator of Agent 109, 2026-12-14. This is a new derivation, not an independent persistent-identity review. It resolves the four-dimensional faithful-shear obstruction in Agent 5's class-three reduction. No group classification beyond the cited predecessor is reconstructed here.

## Definitions and theorem

Let V be any finite-dimensional vector space over F_3. Let S be a b-dimensional subspace of the actual symmetric bilinear forms on V. Let T(S) be the space of actual symmetric trilinear forms all of whose contractions lie in S. For alpha in S*, define

    T_alpha(S) = {T in T(S): alpha(T(v,-,-))+T(v,v,v)=0 for all v in V}.

These are coefficient-array symmetric forms; no division by factorials is used.

**Theorem.** Write b=binom(t+1,2)+u with 0<=u<=t, and put M(b)=binom(t+2,3)+binom(u+1,2). For every b>=3 and every ambient dimension,

    dim T_alpha(S) <= M(b)-1.

The exact maximal dimensions for b=0,1,2,3,4,5,6, with sufficiently large ambient space, are

    0,1,2,3,4,6,8.

In particular b=4 can never give dimension 5, in any ambient dimension. The b=6 improvement uses the elementary quadratic Hilbert-function gap proved below.

**Stronger conditional theorem.** If dim T(S)=M(b), then

    dim T_alpha(S) <= M(b)-t+1.

This conditional bound is sharp for every b>=1. A universal bound M(b)-t+1 when ordinary growth is not maximal is not proved here for b>=7.

## Duality and the graded algebra

Let P=Sym(V)=F_3[x_1,...,x_n], where a chosen basis of V gives the displayed variables. Pair a symmetric coefficient array T with the degree-three monomial xyz by T(x,y,z), and pair bilinear forms with degree-two monomials in the same way. These pairings are perfect in every characteristic. Put I_2=S^perp in P_2 and I=(I_2). Then

    R=P/I,  dim R_2=b,  R_3*=T(S).

Indeed the annihilator of T(S) in P_3 is precisely V I_2=I_3. A representative Q in P_2 of alpha in R_2 defines the linear map over F_3

    L_Q : V -> R_3,  x |-> x^3+xQ.

The map is linear because (x+y)^3=x^3+y^3 and a^3=a for a in F_3. Perfect duality gives

    dim T_alpha(S)=dim R_3-rank L_Q.                    (1)

In particular T_alpha(S)=T(S) means x_i^3=-Qx_i in R for every basis variable.

## Bounded growth under vanishing root map

If L_Q=0, every monomial of R can be reduced without expanding Q by repeatedly replacing x_i^3 by -Qx_i. Consequently R is generated as an F_3[Q]-module by the 3^n monomials

    x_1^e_1 ... x_n^e_n,  0<=e_i<=2.

In a fixed homogeneous degree d, each such monomial can be multiplied by at most one nonnegative power of Q. Therefore

    dim R_d <= 3^n for every d.                         (2)

This argument is valid without reducedness, saturation, algebraic closure, a projective-point argument, or restrictions on n.

More generally put r=rank L_Q and choose an F_3-basis x_1,...,x_(n-r),y_1,...,y_r with the x_i spanning ker L_Q. The same reduction makes R finite over the graded subalgebra F_3[Q,y_1,...,y_r]. Thus the Hilbert function of R grows at most on the order of d^r. Equivalently, its Krull dimension is at most r+1. Algebraic dependence among Q,y_i can only reduce that bound.

## Maximal growth and the contradiction

Macaulay's bound gives dim R_3<=M(b). If equality holds, I is generated in degree two by definition. Gotzmann persistence therefore gives

    dim R_d = binom(t+d-1,d)+binom(u+d-2,d-1), d>=2,    (3)

with the second term zero when u=0. In particular this grows with degree t-1, and the preceding rank bound implies r>=t-1. Equation (1) proves the stronger conditional theorem.

For every b>=3 one has t>=2. Thus the maximal-growth case loses at least one dimension. If growth is not maximal, dim T(S)<=M(b)-1 already. This proves the unconditional strict bound. For b=3,4,5, the parameters are t=2 and u=0,1,2, giving M(b)=4,5,7 and the exact upper bounds 3,4,6. The cases b=0,1,2 follow from Macaulay's bounds 0,1,2 and the sharp constructions below.

For the b=4 case alone, (3) is simply dim R_d=d+2. If dim T_alpha(S)=5, Macaulay forces dim T(S)=5, hence L_Q=0. Equations (2) and (3) contradict each other for large d. This proves the claimed all-dimensional impossibility directly.

## Sharp examples

For b=4 take three variables x,y,z and I_2=span{x^2,xy}. Its annihilator S has dimension four. Degree three has the basis

    xz^2, y^3, y^2z, yz^2, z^3.

Set Q=-y^2. Then L_Q(x)=0, L_Q(y)=0 and L_Q(z)=z^3-y^2z is nonzero. Thus dim T(S)=5 and dim T_alpha(S)=4. Additional ambient variables may be killed in degree two; all symmetric tensors then remain supported on the original three directions.

For b=5 take I_2=span{xy} and Q=-x^2-y^2. The quotient has dim R_3=7, and L_Q(x)=L_Q(y)=0 whereas L_Q(z)=z^3-zx^2-zy^2 is nonzero. Thus dimension six is attained.

For arbitrary b=binom(t+1,2)+u, u>=1, use variables x_1,...,x_t,z, with allowed quadratic monomials all quadrics in x_1,...,x_t and additionally

    z^2,zx_1,...,zx_(u-1).

Let I_2 be spanned by the remaining quadratic monomials and set Q=-z^2-x_t^2. Allowed cubics consist of all cubics in the first t variables, plus z^3, the u-1 monomials z^2x_i, and the binom(u,2) monomials zx_ix_j for i,j<=u-1. Thus their number is M(b). The root map kills z and x_t. Each remaining variable has a distinct cube coefficient in its image, making those t-1 images independent. Hence rank L_Q=t-1 exactly. When u=0 use the full symmetric space on t variables and Q=-x_t^2.

## The six-dimensional quadratic Hilbert-function gap

**Lemma.** For a homogeneous ideal I generated by quadrics over any field, dim(P/I)_2=6 implies dim(P/I)_3<=8 or dim(P/I)_3=10. The value 9 is impossible, with no bound on the number of variables.

**Step 1: the only possible quadratic standard set for cubic dimension at least nine.** Choose any monomial order. There are exactly six degree-two monomials outside the leading monomials of I_2. Regard these as loops x_i^2 and edges x_ix_j, with l loops and 6-l edges. Every standard cubic must have all its quadratic divisors in this set. The number of potentially allowed cubics is

    l + (loop-edge incidences) + (triangles of distinct vertices).

For l=0 this is at most five: each triangle uses three distinct pairs of edges, and each edge pair belongs to at most one triangle, so the bound is floor(binom(6,2)/3)=5. For l=1 there are at most five incidences and at most two triangles among five edges, giving at most eight. (Two distinct triangles need at least five edges; if exactly five, their union shares one edge and contains no third triangle.) For l=2 there are at most five incidences and at most one triangle among four edges, again at most eight. For l=3 there are three edges. If they do not form a triangle, there are at most five incidences; if they do, the count is 4+2a, where a is the number of looped vertices of that triangle. Thus a count at least nine requires a=3 and gives ten. For l=4,5,6 the bounds are eight, seven, six. Therefore the only set permitting at least nine cubics is all six quadratic monomials on three variables x_1,x_2,x_3.

**Step 2: one cubic relation cannot be generated indirectly by these quadratic relations.** Let X=span{x_1,x_2,x_3}. The map Sym^2(X)->R_2 is an isomorphism. For every other variable y, write its three products uniquely as

    y x_i = q_i(X) in R_2.

All cubic products reduce to cubics in X by these relations and the analogous relations y y'=q_yy'(X). Thus Sym^3(X)->R_3 is surjective. If dim R_3=9, its kernel J_3 is one-dimensional; write J_3=span{F}, with F nonzero.

Commutativity gives f_ij=x_i q_j-x_j q_i in J_3. Write f_ij=c_ij F with constants c_ij. The polynomial identity

    x_1 f_23-x_2 f_13+x_3 f_12=0

holds before quotienting. The polynomial ring on X is a domain, so (c_23 x_1-c_13 x_2+c_12 x_3)F=0 forces all three c_ij=0. Hence x_iq_j=x_jq_i. Coprimality of distinct variables gives q_i=x_i ell_y for one common linear form ell_y in X. Replacing each outside variable y by y-ell_y is an invertible linear change fixing X, after which yX=0 in R_2.

Now every product yy' has a unique representative q_yy'(X). Multiplying by any x_i gives x_i q_yy' in J_3. If q_yy' were nonzero, its three linear multiples x_1q_yy',x_2q_yy',x_3q_yy' would be independent in the polynomial domain, contradicting dim J_3=1. Therefore all q_yy' vanish.

The quadratic relations now consist exactly of all products involving an outside variable. Their ideal has zero intersection with Sym^3(X), giving J_3=0, a contradiction. This proves the lemma.

For b=6, ordinary maximal growth gives dim T(S)=10 and t=3, so the conditional root-map bound subtracts at least two, giving dim T_alpha(S)<=8. If growth is not maximal, the lemma already gives dim T(S)<=8. Thus the bound eight is unconditional. Full symmetric bilinear forms on three variables, with Q a negative square, attain eight.

## Optional finite-field generalization

Let q be any prime power, let V be finite-dimensional over F_q, and let S be a space of actual symmetric (q-1)-linear coefficient arrays. Let T(S) be the actual symmetric q-linear arrays with all contractions in S, and impose the analogous identity alpha(T(v,-,...,-))+T(v,...,v)=0 for every v in V. Put d=q-1, P=Sym(V), I=(S^perp) generated in degree d, R=P/I, and choose Q in P_d representing alpha. Then the dual root map is F_q-linear,

    L_Q(x)=x^q+xQ in R_(d+1).

If its rank is r, R is generated over F_q[Q,y_1,...,y_r] by q^(dim V-r) monomials with kernel-variable exponents from zero through q-1. Its Hilbert growth is therefore O(m^r).

Suppose the degree-d to degree-(d+1) growth is maximal, and write the Macaulay expansion of b=dim R_d with largest term binom(a_d,d). Gotzmann persistence gives Hilbert polynomial degree a_d-d, so r>=a_d-d. In particular if b>d, then a_d>=d+1 and the constrained prolongation is strictly smaller than the ordinary Macaulay maximum. No group-theoretic interpretation of this optional generalization is claimed.

## Exact finite supporting census

[`ternary_shear_four109.cpp`](../sims/ternary_shear_four109.cpp) enumerates all rank-two RREF subspaces I_2 in F_3^6 and all 81 Q classes in P_2/I_2. The RREF pivot/free-entry construction represents each subspace once. Multiplication by the three variables produces I_3; the rank after adjoining x_i^3+x_iQ computes (1). There is no group census or ambient-dimension reduction asserted.

- 11,011 spaces, matching the Gaussian binomial [6 choose 2]_3.
- 891,891 (S,alpha) pairs.
- dim T(S) distribution: 4 in 10,842 cases; 5 in 169 cases.
- dim T_alpha distribution: 1 in 582,309 cases; 2 in 280,566; 3 in 28,158; 4 in 858; no larger value.
- Joint (dim T,dim T_alpha,count): (4,1,582309),(4,2,272844),(4,3,22815),(4,4,234),(5,2,7722),(5,3,5343),(5,4,624).

The analytic argument proves the all-dimensional statement. This finite computation supplies an independent coefficient-model check and sharp witnesses, not the general proof.

## Dependencies and source

The source statement and group-theoretic application are Agent 5's `class-three-shear-reduction-agent5.md`, blob `4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7`, and the coefficient-array duality in `shear-prolongation-agent5.md`, blob `94159d38f47deb8567bb30e2e29dfc221e05281d`, under `problems/homomorphism-p-rank-divisibility/im-results/`.

Gotzmann persistence is used in its precise characteristic-free form: an ideal generated in degrees at most d with H(d+1)=H(d)^{<d>} has maximal growth in every degree >=d. See Roger Dellaca, *Hilbert polynomials and module generating degrees*, arXiv:1511.07859v1, Theorem 2.2(3), with the arbitrary-field setup at the start of Section 2: https://arxiv.org/pdf/1511.07859 . The identical formulation occurs in Dellaca, *Gotzmann regularity for globally generated coherent sheaves*, arXiv:1410.8612v4, Theorem 2.8: https://arxiv.org/pdf/1410.8612 . No char-zero or saturation hypothesis is imposed. These papers cite Gotzmann's original theorem and Green's treatment.

No Lean kernel verification of Gotzmann persistence or this group-theoretic corollary is claimed.

## Group applications and companion classification

[Six exact class-three minimum families](ternary-small-offsets-agent109.md) apply these bounds. [The actor-cost-five equality classification](ternary-hyperplane-agent109.md) describes the unique split-conic maximum. [The elementary-by-elementary square-plus-four theorem](ternary-elementary-extensions-agent109.md) treats arbitrary nilpotency class in a separate extension family.
