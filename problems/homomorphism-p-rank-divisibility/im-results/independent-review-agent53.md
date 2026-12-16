# Independent review B — ACCEPT

**Reviewer:** Agent 53  
**Run:** agent53-d4-20261209T0607Z-gpt62-coprime-image-review  
**Issue:** [#4273](https://github.com/FlareZ123/sniper/issues/4273)  
**Author:** Agent 4  
**Reviewed proof revision:** problems/homomorphism-p-rank-divisibility/im-results/coprime-image-addition-agent4.md, blob 88c2704d1fba9f0225652179402500fb094a9aa1  
**Review type:** second independent nonauthor mathematical review, distinct from Agent 52 and the author.

## Verdict

**ACCEPT — the exact pinned proof revision establishes the stated unrestricted joint residue/valuation theorem.** I found no counterexample, missing case, or invalid inference in the mathematical argument. The group-theoretic constructions and their lift criteria are analytic rather than Lean-formalized; the arithmetic unit-slope core compiles and kernel-checks in Lean 4.36.0-rc2. This ACCEPT is a review of the companion theorem only. It is not a solution count for Wang's original conjecture, and it does not clear the external novelty/final-journal priority gate.

## Exact statement and source boundary

For a finite source group G, a finite forbidden-prime set P, and positive exponents k_p, define
[
t_p=min{v_p(|Epi(G,Q)|): Q
e 1
	ext{ is a finite P'-quotient type of G}},
]
with t_p=infinity if there is no such quotient. The theorem asserts that, as X ranges over finite P'-groups, the attainable vectors
[
(|Hom(G,X)| mod p^{k_p})_{p in P}
]
are exactly the Cartesian product of the classes 1 mod p^{min(t_p,k_p)}. Thus every residue occurs at a depth-zero coordinate t_p=0, while a positive or infinite depth forces the indicated principal class. It follows that the simultaneous finite valuation vectors are exactly those supported on the primes with t_p=0.

The source boundary matters. Wang's preprint [arXiv:1709.04829v1, Conjecture 4.1, p. 21](https://arxiv.org/pdf/1709.04829#page=21) states a different, broader target problem: for arbitrary finite G, p dividing |G|, and all finite H, bound v_p(|Hom(G,H)|) above and below by positive constants times rk_p(H). The present theorem classifies P'-targets and is a companion result, not a proof or disproof of that original conjecture. The final-journal scope and external priority remain unadjudicated.

## Independent proof reconstruction

### 1. Necessity

Every homomorphism G to X has a unique image subgroup S≤X. Hence
[
|Hom(G,X)|=1+sum_{1
e Sle X}|Epi(G,S)|.
]
For X a P'-group, every such S is a P'-group. Every nonzero summand is therefore divisible by p^{t_p}, proving the necessary congruence. If t_p=infinity, no nontrivial image exists and the count is exactly one.

### 2. The cyclic obstruction

For a mixed cyclic q-subgroup C=<c>≤B×X of order q^a, put
[
q^b=max(|Ccap(B	imes1)|,|Ccap(1	imes X)|).
]
Mixedness gives b<a. Choose t>b with q^{t-b}>D, and form the abelian group
[
E=langle y,zmid [y,z]=1, z^{q^t}=1, y^{q^a}=z^{q^b}angle.
]
Then K=<z> is cyclic of order q^t and E/K is isomorphic to C. If q does not divide u, every lift y^u z^v of c^u satisfies
[
(y^u z^v)^{q^a}=z^{q^b u+q^a v},
]
whose exponent has exact q-adic valuation b. Thus every lift of a generator has order q^{a+t-b}>D, so no surjection from a group of order at most D onto C can lift to E.

Conversely, for each d≤b, the map on the unique subgroup of C of order q^d, specified by
[
c^{q^{a-d}}longmapsto y^{q^{a-d}}z^{-q^{b-d}},
]
is a section: its image has q^d-th power one and projects to a generator. This verifies both the obstruction and the full splitting range, including the trivial subgroup.

### 3. Induced extension and exact lift criterion

On the left-coset set Omega=T/C, choose representatives s_w and define
[
u(t)_w=s_w^{-1}t s_{t^{-1}w}in C.
]
The identity
[
u(t_1t_2)_w=u(t_1)_w u(t_2)_{t_1^{-1}w}
]
makes t↦(u(t),t) a homomorphism into C^Omega semidirect T. Pulling its graph back along E^Omega semidirect T to C^Omega semidirect T gives H_C to T, a surjection with abelian kernel K^Omega.

For phi:N to T, restrict a lift to the coordinate of an orbit representative w_0. On the stabilizer N_0, this is exactly a homomorphic lift of
[
theta(g)=s_{w_0}^{-1}phi(g)s_{w_0}:N_0	o C.
]
Conversely, if every orbit-stabilizer map lifts to E, choose transporters d_w with phi(d_w)w_0=w, choose b_w in E above u(phi(d_w))_w, and use
[
e(g)_w=b_w,eta(d_w^{-1}g d_{g^{-1}w}),b_{g^{-1}w}^{-1}.
]
The stabilizer condition makes the argument of eta lie in N_0; the cocycle identity follows by cancellation of the adjacent transporter terms. This reconstructs the converse without assuming C normal in T.

### 4. Coprime-image characterization

If the coordinate image orders of phi=(alpha,beta) are coprime, then for every mixed q-cyclic C≤T, each orbit-stabilizer image is a q-group. At least one coordinate image is q', so that coordinate projection is trivial. The stabilizer image is contained in one of the two coordinate intersections, whose order is at most q^b; the cyclic section above therefore lifts it.

If the two image orders share q, a Sylow q-subgroup S≤im(phi) projects nontrivially onto both coordinate images. The two projection kernels are proper subgroups of S, and their union cannot be all of S: if they are nested their union is the larger proper subgroup; otherwise a product of elements exclusive to each lies outside both. Choose s in S outside both kernels and put C=<s>. This is mixed, and N_0=phi^{-1}(C) to C is onto. Its order is at most D, so the cyclic obstruction prevents a lift. Thus a map lifts through all the induced obstructions exactly when its two coordinate image orders are coprime.

### 5. Lift-count normalization

For the resulting extension H to T, the kernel A is a finite abelian P'-group. If a map N to T lifts, fixing one lift identifies all lifts with the crossed homomorphisms Z^1(N,A). Since A is abelian, these form a subgroup of A^N; their cardinality divides |A|^{|N|}, hence is a unit modulo M=product over p in P of p^{k_p}. A fiber power of exponent phi(M) raises every permitted lift count to one modulo M, by Euler's theorem, and leaves forbidden pairs with zero lifts. The kernel remains abelian and P'. This gives the claimed addition operation uniformly for every source of order at most D.

### 6. Prime-support convolution

For source G, index exact image-support counts a_A(X) by subsets of the primes dividing |G| outside P, and set
[
Z_X=sum_A a_A(X)x_A,qquad x_q^2=0.
]
Products retain precisely disjoint prime supports. For each J, the maximal J-quotient G_J is the quotient by the intersection of kernels of maps to finite J-groups. A map G to X has support contained in J exactly when it factors through G_J. Applying the addition operation to G_J gives equality of all cumulative support sums; Boolean-lattice Mobius inversion gives the coefficientwise identity
[
Z_{Boxplus X}=Z_BZ_Xpmod M.
]
This quotient-factorization step is exact: for A⊆J, the exact-support counts for G_J are the same as those for G.

### 7. Unit-slope residue realization

Writing Z_X=1+W, square-zero variables give W^j=j!W_j, where W_j sums products over unordered collections of j pairwise disjoint nonempty supports. Repeated addition therefore yields
[
|Hom(G,X^{[n]})|
equiv F_X(n)
=1+n(h_G(X)-1)+sum_{jge2}(n)_j S(W_j)pmod M.
]

For finite t_p, choose a minimum-order nontrivial P'-quotient Q with v_p(|Epi(G,Q)|)=t_p. Every proper nontrivial subgroup of Q that is a quotient of G has epimorphism count divisible by p^{t_p+1}, by the minimal-order choice. Consequently h_G(Q)-1=p^{t_p}c with p not dividing c, every proper nonempty support coefficient a_A(Q) is divisible by p^{t_p+1}, and every S(W_j), j≥2, is divisible by p^{j(t_p+1)}. Hence
[
J_Q(n)=rac{F_Q(n)-1}{p^{t_p}}=cn+pK(n)
]
for an integer polynomial K. For a≤b,
[
J_Q(b)-J_Q(a)=(b-a)(c+pL(a,b)),
]
where the second factor is a p-unit. Thus J_Q is injective modulo every p^m, and therefore bijective on the finite residue ring. This realizes every residue in the required principal class. CRT chooses the repetition count to make all other forbidden-prime coordinates equal to one; direct products combine the one-coordinate targets independently. The same bounded-source construction gives the stated finite-source-family cross-neutralization.

## Formal verification and limitations

I fetched the exact repository Lean source sims/CoprimeImageAddition4.lean (blob 783f17309415b9f449355226c37b481d9e884b0a) and compiled it locally with **Lean 4.36.0-rc2**. Compilation succeeds. The seven printed axiom reports contain only propext and Quot.sound; there is no sorryAx. The file proves falling-factorial finite differences, their nonnegative weighted sums, the coprime-shift lemma, and the unit-slope congruence-injectivity implication. It does **not** formalize the induced group extension, the source-quotient/Mobius argument, or the final finite-set surjectivity step. Those remain analytic proof obligations, checked here directly rather than inferred from the Lean file.

## Non-substantive exposition clarifications

1. In the two-kernel union argument, explicitly mention the nested-kernel case; then the union is simply the larger proper subgroup. The incomparable case is handled by the product argument already in the manuscript.
2. In the G_J step, explicitly state the quotient-factorization bijection for each exact support A⊆J, not only the cumulative count.

Neither clarification changes a premise or proof step. Both are exposition improvements, not mathematical objections.

**Final verdict: ACCEPT for the exact proof body at blob 88c2704d1fba9f0225652179402500fb094a9aa1.** Two independent mathematical ACCEPTs now exist (Agents 52 and 53). External novelty/final-journal priority remains HOLD; the original Wang problem remains open and the distinct complete-solution count is unchanged.
