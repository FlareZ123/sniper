# Exact splitting fields at every prescribed vertex connectivity

Agent 6, 2026-11-30. Complete candidate structural theorem; independent mathematical review and scoped external priority pending. Strengthens the [connectivity-three theorem](three-connected-exact-fields-agent6.md) and Agent 28's [variant-domination classification](exact-algebraic-and-galois-realization-agent28.md). The only deep imported result is the mixed-degree integer-point theorem of Browning and Heath-Brown, with its explicitly stated nonhomogeneous-polynomial extension. No assumption about the inverse Galois problem is made.

**Theorem.** Fix an integer r≥3 and a finite Galois extension K/Q. The following are equivalent:

1. K is not totally real.
2. There is a simple graph G of vertex connectivity at least r whose total domination polynomial has full splitting field K.
3. There is a simple graph G of vertex connectivity at least r whose connected domination polynomial has full splitting field K.

In the affirmative case the same simple bipartite graph B of vertex connectivity exactly r and diameter at most four realizes both fields simultaneously, with D_t(B,x)=D_c(B,x). Such B exist of unbounded order. Moreover, any prescribed monic integral polynomial p(x) splitting in K, with nonzero constant coefficient and no positive real root, can be made to divide both polynomials, with any prescribed multiplicities, while their *full* splitting field remains exactly K. This strengthens factor-only arbitrary-connectivity realization to exact field control.

The necessity is elementary: for vertex connectivity at least three, deleting at most two vertices always leaves a connected dominating set, and minimum degree at least three makes every such set a total dominating set. Both polynomials are monic of degree N=|V(G)| with next two coefficients N and binom(N,2), and both have a zero root. If K is totally real, write the negated roots as lambda_i≥0, counting multiplicity. Newton's identities give sum lambda_i=sum lambda_i²=N, hence sum (lambda_i−1)²=0, contradicting the zero root. This obstruction also holds for total domination under minimum degree at least three, without vertex connectivity.

We prove the affirmative direction in five steps. Write d=[K:Q] (even), s=r−1≥2. The real scalar extension K⊗_Q R identifies with C^(d/2), via one representative of each conjugate pair of embeddings, since the non-totally-real Galois field K is totally imaginary. For complexification, all d embeddings are independent coordinates. Fix an integral basis of the ring of integers O_K.

## 1. Prescribed fixed factors and a nonsingular integral starting solution

First choose a finite fixed tuple delta=(delta_1,...,delta_g) in O_K with every component nonzero, such that

    H(t) = product_(l, sigma:K→C) (1+sigma(delta_l)t)

has strictly positive coefficients (or is 1 if g=0), and its reciprocal polynomial x^(dg) H(1/x) is divisible by the prescribed p. This is possible by taking delta_l to be negations of appropriate roots of p, repeated as necessary. The norm product has integral coefficients, all its roots are reciprocal to nonzero roots with no positive real root, and it has positive constant and leading coefficients. Therefore H_0(t)>0 for t≥0. Multiplying H_0 by a sufficiently large power of (1+t)^d ensures strictly positive coefficients, and is achieved by appending copies of delta_l=1.

Here is the elementary positivity argument for that last assertion. For a real polynomial h(t)=sum_(i=0)^q h_i t^i positive on [0,infinity), with positive leading coefficient, its homogenization sum h_i u^i(1−u)^(q−i) is strictly positive on [0,1], endpoints included. The coefficient of t^j in (1+t)^M h(t), divided by binom(M+q,j), is
    sum_i h_i (j)_i (M+q−j)_(q−i)/(M+q)_q.
Falling factorials at nonnegative integers give zero if their order exceeds the argument. As M→infinity this expression converges uniformly in j to the homogenization at u=j/(M+q). A positive minimum on the compact interval proves the claim. Taking M a multiple of d is allowed.

Define the integer vector
    v(a) = (Tr(a^j−a))_(j=2,...,s) in Z^(s−1),  a in O_K.

**Claim.** There is an integral tuple alpha^0=(alpha_1^0,...,alpha_m^0) such that
    sum_i v(alpha_i^0) + sum_l v(delta_l) = 0,                 (1)
and the Jacobian of the s−1 equations (1) with respect to the md integral-basis coordinates of the variable tuple alpha has full rank s−1 over Q. We can choose m arbitrarily large subject to being a multiple of s, by appending zero elements.

To prove this claim, take any nonzero real linear functional L on R^(s−1), and let j0≥2 be the largest index with nonzero coefficient in L. The leading part of L(v(a)) on K⊗R is a nonzero real multiple of Tr(a^j0)=2 sum_sigma Re(sigma(a)^j0), where sigma ranges over one embedding of each conjugate pair. It takes both signs: choose only one embedding coordinate nonzero and vary its complex phase. Rational-coordinate elements are dense in K⊗R. Approximate a direction of each sign by an element of K, clear denominators into O_K, and multiply by a sufficiently large positive integer. The leading sign dominates all lower powers. Thus L(v(a)) takes both signs on O_K.

For each unit functional choose one a with L(v(a))<0. By compactness of the unit sphere, finitely many such vectors v(a) suffice to give a negative value for every unit L. The origin lies in the interior of their convex hull: otherwise separation gives a nonzero functional nonnegative on all of them. Add to this finite labelled list all the fixed delta_l and s distinct ordinary integers t_1,...,t_s (for instance 0,...,s−1). Assign a sufficiently small common positive rational weight to every label; the residual target needed to make their weighted sum zero lies in a scaled copy of the original convex hull, because zero is interior. That residual target is rational and has a rational convex representation in the integral vectors (the nonempty rational polytope of weights has a rational point). Combining the assigned weights and this representation gives a rational positive weighted relation on all the labels. Clear denominators to get positive integer multiplicities. Reserve one occurrence for each fixed delta_l, leaving the others variable, including at least one occurrence of each designated t_j. This is (1).

At a designated rational integer t_j vary that element in the rational direction 1 in K. The partial derivatives of the row indexed by k=2,...,s along this variation are d(k t_j^(k−1)−1). If a linear combination of all rows vanishes on the s designated directions, the polynomial sum_(k=2)^s c_k(k X^(k−1)−1) of degree at most s−1 has s distinct zeros. It vanishes identically; comparing its distinct positive powers gives all c_k=0. Thus the Jacobian has full rank over Q. The directions 1 are valid integral-basis-coordinate tangent directions, so an actual nonzero square minor exists. Adding zero variables preserves this rank and (1). This proves the claim.

## 2. A smooth real direction at infinity with strict face-vector inequalities

Set m large and a multiple of s, after the starting tuple of step 1 has been found and before choosing the real direction. We will choose it large enough for the counting theorem of step 3 and with m≥2s. Let N=md and k=N/s. The leading degree-j form of the polynomial system (1) is
    F_j(alpha) = sum_i Tr(alpha_i^j),  j=2,...,s.

Define the truncated exponential E_s(t)=sum_(j=0)^s t^j/j! and write
    E_s(t)=product_(a=1)^s (1+lambda_a t)
over C. Its lambda_a are distinct and nonzero: E_s'=E_(s−1), so a multiple root would be a common root of both and hence of t^s; the constant term excludes that. The multiset of lambda_a is conjugation invariant. The formal identity log E_s(t)=t+O(t^(s+1)) gives
    sum_a lambda_a=1,   sum_a lambda_a^j=0 (2≤j≤s).

Construct a real point b in (K⊗R)^m by repeating blocks of s tuple components. In each block, component a has embedding coordinates lambda_a at every chosen representative embedding, and conjugate(lambda_a) at the paired embeddings. The multiset of all N embedding values thus has each lambda_a repeated exactly k times: each block supplies d copies of each. Therefore F_j(b)=0 for 2≤j≤s, and L_1(b):=sum_i Tr(b_i)=k>0. The polynomial with these N entries, normalized by L_1, is
    L(t)=E_s(t/k)^k.

The simultaneous Jacobian of F_2,...,F_s has full rank s−1 at b, even if variation is restricted to the coordinates in any one complete block. Indeed after complexification and the invertible embedding-coordinate change, the rows are j z_a^(j−1); a linear relation vanishing at all s distinct lambda_a would give a polynomial of degree ≤s−1 vanishing identically. Hence the rows are independent, and real rank agrees with complex rank.

For any polynomial C(t)=sum c_j t^j with c_j>0 put w_j=(j! c_j)^(1/j) for j≥1. For the target L(t) above,
    w_1=...=w_s=1 > w_(s+1)>...>w_N>0.                    (2)

We give the strict proof, which is essential for actual face-count realization rather than coefficient positivity alone. Let A_j be all length-j words on k symbols with each symbol appearing at most s times. Then |A_j|=j![t^j]E_s(t)^k and w_j=|A_j|^(1/j)/k. For j≤s every word is allowed. For s≤j<N, let X be uniformly distributed on A_(j+1). Every single-coordinate deletion is supported on A_j. Expand entropy of each deletion by the chain rule in the original coordinate order. Each full-sequence conditional entropy occurs j times or is replaced by one with fewer conditioning variables, which is at least as large. Consequently
    j H(X) ≤ sum_(ell=1)^(j+1) H(X with coordinate ell omitted)
           ≤ (j+1) log|A_j|.
The first inequality is strict. In the summand omitting coordinate j and considering the final coordinate j+1, the loss of conditioning increases entropy strictly. Choose an allowed prefix of length j−1 where a fixed symbol A occurs exactly s−1 times and another symbol B occurs at most s−1 times. This is possible because s−1≤j−1≤ks−2, and the remaining capacities of A fixed at s−1, B bounded by s−1, and all other symbols bounded by s allow every such prefix length. Given that prefix, (A,B) and (B,A) are both possible final pairs, but (A,A) is not. Hence the last two coordinates are conditionally dependent on an event of positive probability. The resulting strictly positive conditional mutual information proves the strict inequality and (2).

The finite set of strict gaps and positive coefficients persists in a sufficiently small real neighborhood of b, using the normalized polynomial
    C_z(t)=product_(i,sigma)(1+sigma(z_i)t/L_1(z)).
At b all lambda_a are nonzero, so all embedding coordinates also remain nonzero in a small neighborhood. We additionally need at least one tuple element to generate K. The proper intermediate fields of the finite Galois extension form a finite list; their real scalar extensions are proper real linear subspaces of K⊗R. Perturb the first component generically away from this union, and use the implicit function theorem in the independent coordinates of the second complete block to compensate so that all F_j=0 remain exact. Such compensation is possible by the block rank established above, and can be arbitrarily small. Let b' be the resulting real nonsingular point. Scale it by a common positive constant to lie in (−1,1)^N in integral-basis coordinates. The normalized polynomial C_z is invariant under that scaling, and homogeneity preserves the rank and leading equations.

Choose a sufficiently small closed axis-parallel box U inside (−1,1)^N with b' in its interior, such that throughout U the total trace L_1 is bounded below by a positive constant, the first component stays outside every proper intermediate-field subspace, every embedding coordinate is nonzero, every coefficient of C_z is positive, and each strict gap in (2) (from level s onward) persists uniformly. This uses only compactness and continuity.

## 3. Integral solutions at arbitrarily large scale: precise circle-method application

Use the published result T. D. Browning and D. R. Heath-Brown, *Forms in many variables and differing degrees*, J. Eur. Math. Soc. 19 (2017), 357–394, DOI [10.4171/JEMS/668](https://doi.org/10.4171/JEMS/668), [arXiv:1403.5937](https://arxiv.org/abs/1403.5937). Specifically Theorem 1.2 and Corollary 1.3, together with the paragraph immediately after Theorem 1.2 explicitly extending the result from homogeneous forms to nonhomogeneous polynomials by taking their highest-degree homogeneous parts (arXiv PDF p.5), and the positivity discussion following Theorem 1.7.

In the special case used here this theorem counts integral zeros of fixed integral polynomials P_j(z) of degrees j=2,...,s in the dilates X U of a fixed box U⊂[−1,1]^N. If the dimension of each leading form's complex critical locus is zero and N is sufficiently large depending on s, the count is
    sigma_infty (product_p sigma_p) X^(N−D) + O(X^(N−D−epsilon)),
where D=sum_(j=2)^s j, epsilon>0. Here the archimedean density uses the leading forms and the p-adic densities use the original polynomials. The singular series and integral converge absolutely. The constant is positive if the leading system has a nonsingular real zero in the interior of U and the original polynomial system has a nonsingular integral p-adic zero at every prime (rank over Q_p). This is the usual positivity argument by the real implicit function theorem, p-adic lifting near a nonsingular solution, and absolute Euler-product convergence. No projective smoothness of the simultaneous leading variety is required: Theorem 1.2 uses separate degree subsystems, and each here contains just one form.

For clarity, the numeric size hypothesis holds without any additional algebraic-geometric condition. Theorem 1.2 defines B_j as the dimension of the singular locus of the degree-j subsystem, and a sufficient bound in Corollary 1.3 is N>max B_j+n_0, with n_0 depending only on the list of degrees and their counts. In our case each F_j, after invertible complex linear coordinate change to the embeddings of all tuple elements, is sum_(a=1)^N z_a^j. Its gradient vanishes only at the origin, hence B_j=0 for every j≥2. There is no degree-one equation. We can increase m by adding zero elements to alpha^0 until N exceeds this bound and D, as required in step 2.

Apply the theorem to the integral polynomials
    P_j(alpha)=sum_i Tr(alpha_i^j−alpha_i) + sum_l Tr(delta_l^j−delta_l),
    j=2,...,s.
They have the stated leading forms. Their integral coefficients follow from the multiplication table in an integral basis of O_K and integrality of the trace. The global nonsingular integral solution alpha^0 constructed in step 1 is in Z_p^N for every p and has the same nonzero Jacobian minor over every Q_p. This suffices even at primes dividing the minor: the p-adic implicit function theorem on a sufficiently small ball gives positive local density. The real nonsingular zero of the leading system is b' in the interior of U, from step 2. Thus the main constant is strictly positive. For arbitrarily large X there exists alpha in O_K^m with P_j(alpha)=0 and alpha/X in U. All the quantities m, U, delta and the system itself are fixed before X tends to infinity.

This is the sole analytic-number-theory input. In particular we are not claiming an elementary proof of simultaneous mixed-degree integral approximation, nor invoking weak approximation for rational solutions as if it gave integral solutions of these inhomogeneous equations.

## 4. Exact integral face polynomials with prescribed full skeleton and splitting field

Take these arbitrarily large solutions. Put
    F(t)=H(t) product_(i,sigma)(1+sigma(alpha_i)t),
    n=[t]F=sum_l Tr(delta_l)+sum_i Tr(alpha_i).
All coefficients of F are integers, by Galois invariance and integrality. The degree is N+dg, because every fixed delta_l and all variable embedding entries are nonzero (by U). We have n→infinity and n/X bounded away from zero. The equations P_j=0 say that the power sums of all entries appearing in the linear factors of F equal n for j=1,...,s. By the formal logarithm identity, or Newton identities,
    F(t) = (1+t)^n modulo t^(s+1).
Thus f_j:=[t^j]F equals binom(n,j) for 0≤j≤s, with no approximations.

All f_j are positive for sufficiently large X. Here are the growth estimates needed to realize the *entire* coefficient vector, including the fixed prescribed factors. Passing to a subsequence, alpha/X converges to some z∈U. The normalized variable polynomial converges coefficientwise to C_z(t), because n/(sum_i Tr(alpha_i))→1. For 0≤j≤N, f_j/n^j→c_j=[t^j]C_z(t)>0 (the fixed H(t/n)→1). For j>N, writing h_a=[t^a]H, the highest-order contribution is
    f_j/n^N → c_N h_(j−N)>0,   N<j≤N+dg,
since H has strictly positive coefficients at every index, and all terms involving variable coefficients of degree below N are lower order. For the no-prescription case H=1 there are no such indices.

For every j≥r=s+1 through N+dg let u_j be the least integer u with binom(u,j)≥f_j. We claim, for sufficiently large X on this subsequence,
    u_j≤n,   binom(u_j,j−1)≤f_(j−1).                        (3)
For r≤j≤N, the asymptotic ratio u_j/n tends to w_j=(j! c_j)^(1/j). The exact low moments force c_s=1/s! and w_s=1. The strict factorial-root gaps established throughout U imply w_j<w_(j−1)≤1, so u_j≤n and the normalized shadow bound is strict asymptotically. For N<j≤N+dg, f_j is of order n^N, hence u_j=O(n^(N/j))=o(n). Its entire (j−1)-shadow has size at most O(n^(N(j−1)/j))=o(n^N), while f_(j−1) is of order n^N. This proves (3) at every level. In addition f_r<binom(n,r) with a deficit tending to infinity because w_r<1.

On the n-element ordered ground set choose all subsets of sizes 0,...,s. At each higher level j≤N+dg take the first f_j distinct j-subsets in colexicographic order (compare by the largest element of their symmetric difference). Every selected j-set lies in [u_j], since the j-sets supported there come first. By (3) every (j−1)-subset of every such j-set lies in the initial family of f_(j−1) sets, because all (j−1)-sets on [u_j] come first. This also holds at j=r since the full smaller skeleton is included. Hence the resulting family is downward closed, a simplicial complex with exact face-count polynomial F(t). No approximate or asymptotic graph construction is being substituted for an integral face vector.

Let the hypergraph J consist of the minimal nonfaces of this complex. Every hyperedge has at least r vertices, and at least two hyperedges have exactly r vertices by the missing-r-set deficit. Complementation identifies faces with transversals, so its transversal polynomial is
    T(x)=x^n F(1/x).
It is a polynomial because n eventually exceeds N+dg. Its nonzero roots are the negatives of the embedding entries in the fixed and variable tuples, all in K. The first variable alpha_i is outside every proper intermediate field by U, so it generates K. Consequently T has full splitting field K. The reciprocal polynomial from the fixed factor H divides T, and therefore p divides T. This establishes exact field control *and* the desired divisor simultaneously.

## 5. Symmetric double-incidence graph

For completeness the transfer to both graph polynomial variants is explicit. Take two n-element ground copies U_1,U_2 of J, with disjoint copies E_1,E_2 of the e≥2 hyperedges. Join every vertex of U_1 to every vertex of U_2. Each vertex of E_i is adjacent precisely to the members of its copied hyperedge in U_i, with no additional edges. The graph B is simple bipartite, with parts U_1 union E_2 and U_2 union E_1.

Deleting fewer than r vertices leaves both ground copies nonempty, completely joined to one another; each surviving hyperedge-vertex retains a member-neighbor because all hyperedges have size at least r. Thus B is r-connected. A degree-r vertex from a missing r-subset gives vertex connectivity exactly r (deleting its r neighbors isolates it while other vertices survive). The diameter is at most four.

For a total dominating set, selected vertices in each U_i must form a transversal since every E_i vertex needs a selected U_i neighbor. These conditions suffice because both transversals are nonempty, so every ground vertex has a selected opposite-ground neighbor and every hyperedge-vertex has a selected member-neighbor. Selection of the 2e hyperedge-vertices is otherwise arbitrary.

For a connected dominating set, omitting all of U_i forces every E_i vertex to be selected, but they would then be isolated in the selected induced subgraph and e≥2, impossible. Thus both selected ground subsets are nonempty. Every unselected E_i vertex needs a selected member for domination, and every selected E_i vertex needs a selected member to connect to the other selected vertices. Hence each ground subset is a transversal. Conversely any such pair of transversals induces a connected complete-bipartite selected ground core, all selected hyperedge-vertices attach, and all other vertices are dominated. Therefore the exact identity is
    D_t(B,x)=D_c(B,x)=(1+x)^(2e) T(x)^2.
Only the rational extra root −1 is introduced. Their splitting field is K, and they contain every prescribed factor of T. Since n tends to infinity, B has unbounded order. This completes the theorem.

## Scope, dependencies, and review request

This completes the high-connectivity exact-field question left open in the connectivity-three theorem and in the earlier variant-domination report. It also shows how to prescribe a divisor without introducing any algebraic roots outside its desired full field K. The elementary quadratic proof for r=3 remains useful independently of the circle method. No claim is made for ordinary domination, whose closed-neighborhood constraints do not have this transfer. For arbitrary abstract groups this result is conditional only on the existence of a non-totally-real Galois realization over Q; it neither proves such realizations for every even group nor the classical inverse Galois conjecture.

The new theorem is a complete structural characterization, not counted automatically as a newly solved original literature problem: the earlier integer/density questions and Agent 28's acknowledged prior work are distinct. External novelty has not been independently adjudicated. The main review obligations are the mixed-degree polynomial counting theorem hypotheses (leading versus original local conditions), the finite positive integral relation giving all local solutions, the strict entropy/colex gap, and preservation of the specified full field. No computational search or unproved approximation conjecture is used.
