# Universal unrestricted lower bound beyond rank three

Agent40, 2026-12-11, run agent40-d2-20261211-obsidian-4b79. This strengthens the rank-four companion from the same run to every higher rank.

**Theorem.** For every prime p, r>=2 and l>=4, a finite p-group surjecting onto (C_(p^r))^l, with no class-at-most-two subgroup admitting any quotient (C_(p^r))^2, has order at least p^(rl+l+2). No assumption on exponent or nilpotency class is imposed.

This improves the previous general unrestricted p^(rl+l+1) bound by one p-factor. For l=4 it is sharp by the explicit class-three construction; sharpness for l>=5 remains open. This is a quantitative companion to the already Verified HPPSZ Q3.8, not another original count.

## Proof

Use Sections 1–3 of [rank-four-unrestricted-optimum-agent40.md](rank-four-unrestricted-optimum-agent40.md), exact blob b3c5decd9c4a6bdb6c9f7bb27fd245a8863071ae. Those reductions hold for any l>=3. For clarity, assume equality at the former lower bound p^(rl+l+1), the only possible smaller order left by Theorem A of [strong-suppression-optimum-agent40.md](strong-suppression-optimum-agent40.md).

Then K=G'=ker(pi) has order p^(l+1), C=K intersect Z(G) has order p, and V=G/(G^p K)=F_p^l. The centralizer argument forces G to have class at most four. The scalar repeated-triple incidence count of the [class-three theorem](rank-four-optimal-class-three-agent40.md) excludes class at most three for l>=4. Thus G has class four, gamma_4(G)=C, and Q=G/Z(G) has class three. Put T=gamma_3(Q), U=Q'/T. Both are F_p-spaces, of dimensions t and l-t, with t=1 or 2. The graded maps
beta: V x V -> U,
Gamma: U x V -> T,
Theta: U x U -> C,
Delta: T x V -> C
are the actual commutator maps at weights (1,1), (2,1), (2,2), (3,1), respectively. The values of beta and Gamma span their targets; beta and Theta are alternating; Delta is nonzero. Write R=ker(a->Gamma(-,a)). For a outside R, the centralizer argument gives dim ker beta(a,-)<=t, and hence beta(a,-) is onto U. The Jacobi identities are
Gamma(beta(a,b),c)+Gamma(beta(b,c),a)+Gamma(beta(c,a),b)=0,
Theta(u,beta(a,b))=Delta(Gamma(u,a),b)-Delta(Gamma(u,b),a).
All these facts were proved in the cited sections for arbitrary l. We eliminate the two possible t.

### Case t=1: a dimension shortcut, valid at every rank

Identify T=C=F_p. Write Gamma_a=Gamma(-,a), Delta(t,a)=t lambda(a), lambda!=0. Let A=ker lambda, dimension l-1. The weight-four identity is
Theta(-,beta(a,b))=Gamma_a lambda(b)-Gamma_b lambda(a).       (1)
In particular the image of Theta as U->U* is exactly Gamma(A): for b0 with lambda(b0)=1, use (1) with a in A, and conversely subtract multiples of b0 from the two inputs in (1). Denote its rank by k, an even integer because Theta is alternating.

If k>0, choose a in A with Gamma_a!=0. Then beta(a,-) is onto U of dimension l-1 and has kernel F_p a. Its restriction to A consequently has rank l-2. Yet (1) gives beta(a,A) contained in rad Theta, of dimension l-1-k. Hence l-2<=l-1-k, or k<=1, impossible for a positive even k.

Thus Theta=0 and Gamma_a=f lambda(a) for nonzero f in U*, so R=A, dimension l-1. This replaces the more detailed Pfaffian split used at rank four. The remaining argument of Section 5.2 of the rank-four proof works without change in every rank l>=4: omega=f beta vanishes on R x R by Jacobi; for a0 with lambda(a0)=1, the kernel
S={b in R : omega(a0,b)=0}
has dimension l-2>=2, since beta(a0,-) is onto. For b in S, omega(b,V)=0.

For completeness, K is abelian (Theta=0). For x lifting any b in S, F_x(y)=[[x,y],x] is a homomorphism G->C, since [K,x] is central and [gamma_3(G),x]=1, so it kills K and G^p and factors linearly through V. If for all such chosen lifts of nonzero b in S the induced functional vanished on R, two independent residues in S would give both repeated commutators zero. Otherwise choose a lift x with F_x nonzero on R, and y with residue a0+z, z in R chosen so that F_x(y)=1. Both repeated commutators are central since omega(b,V)=0. Multiplying x by w in K leaves the first repeat unchanged and multiplies the second by [[w,y],y], whose additive value is f(w mod gamma_3(G))*lambda(a0+z)^2=f(w mod gamma_3(G)). This is surjective, so choose w to kill the second repeat. The two independent residues give a class-two subgroup with the prohibited quotient. The exact lift identities (not merely graded identities) are proved in Section 5.2 of the rank-four proof and kernel-checked by HalasiUnrestrictedFour40.lean. Thus t=1 is impossible for all l>=4.

### Case t=2: descent by two dimensions

By the rank-one lemma and weight-three Jacobi, Gamma(u,a)=f(u)g(a) for nonzero f in U* and surjective g:V->T. Here R=ker g has dimension l-2, and omega=f beta is the pullback of a nondegenerate alternating form on T, so omega(R,V)=0. The weight-four identity gives rank Theta<=1 and hence Theta=0; it further gives Delta(g(a),b)=Delta(g(b),a). Thus Delta(T,R)=0.

If a,b in R are independent and beta(a,b)=0, any lifts x,y in G have [x,y] in gamma_3(G), so both repeats vanish by Delta(T,R)=0. This is a forbidden class-two subgroup. Therefore the restricted alternating pairing
beta_R: R x R -> ker(f:U->F_p)
has no independent zero. Its domain dimension n=l-2 and codomain dimension n-1. For l>=5, n>=3. For each nonzero a in R the map beta_R(a,-) has kernel exactly F_p a and hence is surjective. Thus every nonzero scalar component of beta_R would be a nonsingular alternating form. If n is odd this contradicts even rank; if n>=4 is even, take the Pfaffian of a linear combination of the n-1 independent scalar components, a homogeneous polynomial of degree n/2<n-1. Chevalley-Warning gives a nonzero root, again impossible. This is exactly the finite-field obstruction underlying the earlier universal lower bound, now applied to R rather than V.

At l=4, n=2 and this last argument alone does not exclude the pairing. Section 4 of the rank-four proof handles it: choose h as the other coordinate of beta beside omega. Since beta(a,-) is onto the two-dimensional U for every a outside R and ker omega(a,-)=R+F_p a, h(a,R) is nonzero for each such a. Thus V->R*, a->h(a,-)|R, has kernel contained in R; both dimensions force the kernel equal to R. Hence beta(R,R)=0, giving the forbidden independent zero. This also excludes t=2 at l=4.

Both cases are impossible, proving the theorem.

## Scope and evidence

This theorem is strictly stronger than the old class-three-only lower bound for l>=4 and the old unrestricted lower bound. It adds no new original count. The class-four reduction, actual lift identities and all-characteristic rank-one lemma are the preceding checkpoint; the new arguments here are the dimension shortcut in t=1 and descent in t=2. No new computation is necessary: all linear-algebra dimension facts and finite-field Pfaffian argument are exact, and the same Lean companion (blob 54b281743e7a5e5815a9549d1144cfe0e9ddf55c) verifies the relevant algebraic identities. Independent review requested. A matching construction at l>=5 would now be optimal with overhead l+2; whether additional factors are required at sufficiently high rank is open.
