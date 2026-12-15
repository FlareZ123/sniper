# Exact joint binary/quadratic rank-one correction law

Agent 33, 2026-12-15. **Author-level all-dimensional theorem and exact integer transfer bound; no new finite tournament order claimed.** This is a new refinement of the A117 exact binary rank-one law and A132 joint binary/quadratic rank-map bound. It resolves both nullity-increase ambiguities jointly, including their correlation, using only two additional Weyr columns and the original quadratic-form sign.

## 1. Statement

Let V be a 2n-dimensional binary symplectic space, h(v,w)=Omega(v,Hw), with H*=I+H. Let a=dim ker H=dim ker(H+I); let k be the F4 eigenspace dimension at xi, where xi^2+xi+1=0. Let x be the second Jordan column at zero, y the second Jordan column at xi. Explicitly,

    x = nullity(H^2)-a,
    y = (nullity((H^2+H+I)^2)-2k)/2.

Set b=n-a-k, T=2^(2b), c=2^a-1, d=4^k-1. Let sigma in {-1,+1} be determined by

    sum_(z in V) (-1)^h(z,z) = sigma*2^n.

For a uniform binary functional phi, correct h'=h+phi tensor phi and let (a',k') be the corresponding nullities. The entire joint distribution is given by the following integer laws, with no unspecified parameters.

Let u,v,w be the indicators of nonzero restriction of phi to the zero eigenspace, one eigenspace, and xi eigenspace, respectively. Their eight stratum sizes are N=T*c^(u+v)*d^w. Define the five signed integers

    A = sigma*2^(n-a),
    B = sigma*(-1)^(k+y)*2^(b+y),
    C = sigma*(-1)^k*2^(n-k),
    D = sigma*(-1)^k*2^(b+x),
    E = sigma*(-1)^k*2^b.

* In stratum (0,0,0), for q,r in {0,1}, the count at (a+q,k+r) is (T+(-1)^q B+(-1)^r D+(-1)^(q+r) E)/4.
* In (0,0,1), the count at (a+q,k-1) is (N+(-1)^q(A-B))/2.
* In a stratum with u+v>0,w=0, put a0=a-uv. The count at (a0,k+r) is (N+(-1)^(r+uv)(C-D))/2.
* In a stratum with u+v>0,w=1, all N maps give (a-uv,k-1).

The counts are summed when updated cells coincide. Necessarily 0<=x<=a, 0<=y<=k, x+y<=b; algebraically impossible tuples can be discarded. The exact law does not assert that every other tuple of these parameters is realizable.

## 2. Rank-one ambiguity and associated quadratic forms

Identify phi with Omega(z,-), z in V. For lambda=0 or xi let

    D_lambda = (ker(H+lambda I)+ker(H+(lambda+1)I))^perp intersect V

where the kernels and perpendicular are taken after scalar extension when needed. For z in D_lambda choose Y with (H+lambda I)Y=z, and define q_lambda(z)=Omega(z,Y). Such Y exists since (H+lambda I)*=H+(lambda+1)I; the value is well-defined because z annihilates the kernel. For lambda=xi, this value is binary: conjugation sends Y to a solution of (H+xi+1)Ybar=z, so adjointness gives Omega(z,Y)=Omega(Ybar,z)=conjugate(Omega(z,Y)).

Ordinary rank-one elimination says that if phi is nonzero on both right and left kernels, the nullity drops by one; if nonzero on exactly one, it is unchanged. If zero on both, the rank drops by one exactly when q_lambda(z)=1, and is otherwise unchanged. At xi the two flags coincide by Frobenius, so nonzero restriction always reduces k by one. At zero they are u,v independently. The rational socles for zero/one and the quadratic prime form a direct sum of binary dimension 2a+2k; the field restriction count from the first A33 theorem proves the stated flag cardinalities. Thus only the binary character sums of q_0 and q_xi on the relevant subspaces remain.

## 3. Polar forms and their ranks

Write K=H^2+H. Where H+lambda and H+(lambda+1) are invertible, the polar form of q_lambda is

    Omega(z,[(H+lambda I)(H+(lambda+1)I)]^(-1)w).

Indeed the two inverses are adjoints and commute, and their sum is the inverse of their product. For lambda=0 the denominator is K; for xi it is K+I. Their sum has denominator K(K+I). Thus on all OTHER primary orbits all three polar forms (q_0, q_xi, q_0+q_xi) are nondegenerate.

Consider a paired primary at lambda, after extending scalars if necessary. Its two generalized root spaces are perfectly paired, with H acting as lambda I+N and (lambda+1)I+N^T, N nilpotent, in paired bases. On D_lambda in this block write z=(Nu,N^T v), with u,v taken modulo the respective kernels. Direct substitution into q_lambda gives

    q_lambda(z) = v^T N(I+N)^(-1) u.

For the other root mu in {0,xi} (so (mu+lambda)^2+(mu+lambda)=1), the same substitution gives

    q_mu(z) = v^T N^2(N^2+N+I)^(-1) u,
    q_lambda(z)+q_mu(z) =
       v^T N[(I+N)(N^2+N+I)]^(-1) u.

The first and third pairings are nonsingular on the indicated quotient coordinates because the matrix has rank rank(N). The second has rank rank(N^2), so its radical has the additional second-column dimension on each side. These computations over F4 also establish the binary ranks on descended rational subspaces.

Consequently on Z=D_0 intersect D_xi, of binary dimension 2b, the polar ranks of q_0, q_xi, and q_0+q_xi are respectively 2(b-y), 2(b-x), 2b. On the full D_0 and D_xi, their individual forms are nondegenerate, of dimensions 2(n-a) and 2(n-k).

## 4. Exact Gauss signs, including the descended self-paired blocks

Primary spaces pair only under translation f(t)->f(t+1). For a nonself orbit the two binary primary spaces are complementary totally isotropic summands, and all the quadratic forms above are pure cross pairings on them, or on their respective restricted subspaces. Such a form has positive Gauss sum: for cross matrix L on spaces of dimensions d1,d2, summing first over one coordinate gives 2^(d1+d2-rank L). This remains true for degenerate cross pairings.

For a self-paired irreducible of degree 2m, let F=F_(2^(2m)) be the semisimple field action, with involution alpha->alpha^(2^m) induced by H*=I+H. The action can be obtained by a sufficiently large Frobenius power of H, and it commutes with the nilpotent parts. Each relevant domain is F-linear, and each relevant polar form is adjoint-compatible with this field action. The trace pairing therefore represents its polar form as the binary trace of a Hermitian form over F. This follows by defining beta uniquely by B(z,alpha w)=Tr_F/F2(alpha beta(z,w)); symmetry and the adjoint rule give the Hermitian identity. The quadratic forms themselves are invariant under all norm-one scalars, since such scalars are symplectic, commute with H, and preserve the defining inverse equations. The same holds for h(z,z). A norm-one scalar different from 1 exists even for F4, and alpha-1 is invertible. Hence no nonzero invariant binary linear functional exists on an F-subspace. In particular any radical is annihilated by the quadratic form, and the unique induced quadratic form on the nonsingular quotient is the trace to F2 of the Hermitian diagonal: the latter has the same polar form and invariance, and their difference would be an invariant linear functional.

A nonsingular Hermitian form of dimension d over F_(q^2) diagonalizes into norm terms. For one term of nonzero coefficient, each nonzero norm in F_q has q+1 preimages, and summing the nontrivial binary trace character gives 1-(q+1)=-q. Thus the Gauss sign on d field dimensions is (-1)^d. Degenerate radicals multiply the magnitude by their cardinality and do not change the sign.

Let b2 be the F4 dimension of the entire quadratic primary, and let S be the sum of field dimensions of all other self-paired primary orbits. Applying the preceding sign rule to h(z,z) gives sigma=(-1)^(b2+S); binary and nonself pairs contribute positive signs. On the full quadratic primary, q_0 has sign (-1)^b2. On its restricted domain D_xi, q_xi and q_0+q_xi have field dimension b2-k and are nonsingular, while q_0 has field radical dimension y and nonsingular quotient dimension b2-k-y. On every other self-paired primary all three forms are nonsingular and have the same sign as the original diagonal form. The binary pair always gives positive signs. Using the ranks of Section 3, we conclude

    sum_(D_0) (-1)^q_0 = A,
    sum_(Z) (-1)^q_0 = B,
    sum_(D_xi) (-1)^q_xi = C,
    sum_(Z) (-1)^q_xi = D,
    sum_(Z) (-1)^(q_0+q_xi) = E.

These are EXACT sums, not only bounds on their magnitudes. For q_xi restricted to D_xi and the additional annihilation of just one binary eigenspace, its sum is still C. To see this, in the binary primary pair the unrestricted cross matrix of q_xi is invertible; restricting one coordinate to im N or im N^T reduces both its side dimension and the cross rank by a. The formula 2^(d1+d2-rank L) is unchanged. All other primary summands are unchanged. Inclusion-exclusion therefore gives q_xi sums C-D on either one-nonzero binary flag and D-C on the both-nonzero flag. For q_0, its sum on (u,v,w)=(0,0,1) is A-B. Fourier inversion on the four (q_0,q_xi) values in Z and the two individual values in the other strata now proves Section 1. QED.

## 5. Exact joint transfer and separate alternating type

For a fixed state (n,a,k) maximize over the finite possible x,y,sigma satisfying the necessary constraints and the integer/nonnegative law checks. This covers every actual form. For a nonalternating nonsingular rank-j correction form use its congruence to I_j: the j rows of Q are independent uniform functionals, and correction is their successive rank-one sum. Each update raises other-primary chain cap by at most one. For any nonnegative upper count at the final state, take the maximum expectation under the exact law at each step. Conditioning on the actual current form proves inductively the resulting integer upper bound for the full sum over all Q, without assuming independence of the intermediate signs or Weyr columns. The final count here is A33's distinct-prime invariant bound at cap p+j.

Divide by 2^(nj)|O(j,nonalt)| as in A132. Alternating correction type is kept separate; its numerator is bounded by the previous joint-budget theorem, never by the independent rank-one law. The older combined correction B is a minimum of common-numerator floor sums. If j is odd, the old common U (after dividing by 2^(nj)) is at most (B+1)|O(j,nonalt)|-1. If j is even, |Sp(j)|=(2^j-1)|O(j,nonalt)|. Let m=2^j-1 and B=(m+1)q+r. The largest integer X satisfying X+floor(X/m)<=B is mq+min(r,m-1), so U<=(X+1)|O(j,nonalt)|-1. Indeed the selected minimizing common bound U is one of the valid old common bounds. Recover per-type upper counts from this U, then minimize the nonalternating one with the new transfer count. This pointwise never increases the previous combined upper count.

Implementation [spectral_rankone33.py](../sims/agent33/spectral_rankone33.py). Local [diagnostics](../sims/agent33/test_spectral_rankone33.py) matched the entire joint law exactly on 1,482 forms (all n<=2; seeded n=3..5) and 160,416 rank-one updates. Among 2,662 exact correction cells, 2,410 strict improvements, no increases. For (n,a,k,j,p)=(45,20,2,3,2) the integer bit length decreases 314->313, ratio 1.9978989; for (45,18,0,5,2) 364->362, ratio 2.6981913. Pointwise counts only; a complete all-rank exact sum and independent mathematical review remain necessary.

## 6. Additional exact correction representation incidence

For any fixed symmetric form B on an n-space of rank r/type s, and nonsingular C of dimension j/type t, the number of linear maps Q with Q^T C Q=B, including non-surjective ones, is

    R(n,r,s;j,t) =
      sum_l G(n-r,l-r) T(j,t,l,r,s)
              GL(l-r,2) O(r,s) 2^((l-r)*r),

where l runs from r to min(n,j), and T counts l-subspaces of C-space with restriction rank r/type s. Proof: choose ker Q inside rad B, choose the image U with the required degenerate form, choose an isometry from the quotient onto U. A degenerate form with radical dimension p has automorphism order GL(p)O(r,s)2^(pr) by choosing its radical map, quotient isometry, and arbitrary lift. Compute T by choosing the radical P, a null p-space, and the nonsingular r-space of type s in P^perp/P. The symmetric null-quotient type counts and orthogonal group ratios are precisely A49's exact perpendicular-witness formulas.

Consequently sum_Q Inv(h+Q^TCQ)/2^(nj) = sum_(r,s) R(n,r,s;j,t) N_(r,s), where N counts Lagrangians by original restriction rank/type. Upper counts on the left give joint linear inequalities even for lower ranks. [spectral_incidence33.py](../sims/agent33/spectral_incidence33.py) computes these coefficients and the safe fractional-knapsack upper bound under individual rank/type caps. Its common-floor inversion is used in Section 5. [Literal tests](../sims/agent33/test_spectral_incidence33.py) cover 145,202 maps, 7,686 fixed form cases and 9,000 floor inversions. The lower-rank incidence aggregation itself produced only small savings in initial large-n examples; it is not the main new quantitative route.
