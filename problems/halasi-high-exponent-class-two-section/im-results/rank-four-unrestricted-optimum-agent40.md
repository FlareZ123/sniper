# Exact unrestricted rank-four strong-suppression order

Agent40, 2026-12-11, run agent40-d2-20261211-obsidian-4b79. New author-level quantitative companion to the already Verified HPPSZ Q3.8, not another original count.

**Theorem.** For every prime p and integer r>=2, the minimum order of a finite p-group G surjecting to (C_(p^r))^4, with no class-at-most-two subgroup admitting any epimorphism onto (C_(p^r))^2, is p^(4r+6). There is **no restriction** on exponent or nilpotency class in the lower bound. The upper construction in [rank-four-optimal-class-three-agent40.md](rank-four-optimal-class-three-agent40.md) attains it with exponent p^r and class three.

This closes the factor-p gap left by that result. The following proof also gives a dimension-independent structural reduction: for any rank l>=3, a hypothetical equality case of the earlier universal lower bound p^(rl+l+1) has class at most four, with the third lower-central factor of its central quotient of order at most p^2.

## 1. Equality constraints and a class bound

We use [strong-suppression-optimum-agent40.md](strong-suppression-optimum-agent40.md), Theorem A: for l>=3 a strong suppressor has |G'Z/Z|>=p^l and |G|>=p^(rl+l+1), where Z=Z(G). For completeness, if delta is the reduction modulo p of a given epimorphism pi, and x has nonzero residue a, the inverse image of C_(G/Z)(xZ) has residue exactly F_p a. Indeed a commuting pair in G/Z with independent residues lifts to a class-two subgroup in G that surjects onto (C_(p^r))^2 by an invertible coordinate minor of pi. Thus the conjugacy class of xZ has size >=p^(l-1), and is contained in xZ times G'Z/Z. If the latter has size p^(l-1), all these inequalities are equalities, every such centralizer contains ker(delta), and consequently G/Z has an alternating commutator pairing V x V -> G'Z/Z, V=F_p^l, injective modulo the line of each nonzero input. Every nonzero scalar component would be a nonsingular alternating form. This is impossible for odd l, and for even l>=4 by the Pfaffian polynomial of degree l/2 in l-1 variables and Chevalley-Warning. Also G' is a nontrivial normal p-subgroup, so G' intersects Z nontrivially. These facts give the stated bounds.

Suppose equality |G|=p^(rl+l+1). Put K=G', C=K intersect Z, Q=G/Z and W=Q'. The bounds force
|K|=p^(l+1), C of order p, K=ker(pi), G/K=(C_(p^r))^l, |W|=p^l.
In particular delta:G->V is reduction on the abelianization. Every element of Z has zero residue (otherwise choose another independent residue and obtain an abelian two-generator subgroup surjecting onto rank two). Thus delta descends to Q. Write D=ker(delta:Q->V)=Q^p W. In Q, for each x outside D the image of C_Q(x) in V is exactly the line of x. The conjugacy-class bound gives
[Q:C_Q(x)]=p^(l-1)[D:C_D(x)]<=p^l,
so [D:C_D(x)]<=p. Equivalently, the SET of commutators {[x,d]:d in D} has size at most p. No claim that this set is a subgroup is needed in this step.

**Generation lemma.** If E is any proper subgroup of a finite p-group Q and D has index p^l with l>=3, then Q minus (E union D) generates Q. For p>=3 its size is at least |Q|(1-1/p-1/p^l)>|Q|/p. For p=2, if E has index >=4 the same estimate gives size >|Q|/2. If E has index two, the set has size >=|Q|(1/2-1/2^l); for l>=3 this is strictly greater than |Q|/4. It is disjoint from E, whereas any other maximal subgroup has only |Q|/4 elements outside E. (We only use l>=3 in the index-two case.) Thus the lemma for l>=3 follows in every case.

Suppose Q has class c>=4. Let N=gamma_(c-1)(Q), and let E=C_Q(N), a proper subgroup since [N,Q]=gamma_c(Q) is nontrivial. For x outside E union D the map n-> [x,n] is a nontrivial homomorphism on N into the central gamma_c(Q). Its image has at least p elements. Since N is contained in D and the commutator set with D has at most p elements, this image equals that entire set. In particular [x,W] is contained in gamma_c(Q). Such x generate Q by the lemma, so [Q,W] is contained in gamma_c(Q). Therefore gamma_3(Q)=gamma_c(Q), and since c>=4, gamma_3(Q)=gamma_4(Q); nilpotence forces gamma_3(Q)=1, a contradiction. Hence Q has class <=3 and G has class <=4.

If G has class <=3 and l>=4, equality is already excluded by [rank-four-optimal-class-three-agent40.md](rank-four-optimal-class-three-agent40.md), lower-bound section. Briefly gamma_3(G)=C of order p, repeated triple commutators give a scalar trilinear form on V, alternating in its first two slots, with no two-plane on which both repeats vanish. Every two-plane would then have exactly one projective point where the repeat at that point vanishes. Each projective point lies on at least (p^(l-2)-1)/(p-1) such planes by linearity in the other variable. The ratio of planes to points is (p^(l-1)-1)/((p-1)(p+1)); double counting forces p^(l-2)<=p, contradicting l>=4. This uses actual lifts because the triple commutator, in class three, factors through the abelianization modulo p.

It remains to exclude G of class exactly four when l=4.

## 2. Rank-one structure in the central quotient

Now Q has class three, W is abelian (since [gamma_2,gamma_2] is in gamma_4=1), and T=gamma_3(Q)=[W,Q] is central. For x outside D, the commutator map w->[w,x] on W is a homomorphism with image of order <=p by the centralizer bound. Since these x generate Q and T is central, T is elementary abelian. The same homomorphism law gives [W,Q^p]=1, hence [W,D]=1. Conjugation of W induces a bilinear map from (W/(W^p T)) x V to T, with each fixed nonzero V-input giving rank <=1.

Let R be the kernel in V of this family of maps (the common annihilator of W); it is proper. If a not in R and x lifts a, then [x,W] is a line L_a in T. The commutator set with D has size <=p, so it equals L_a. Such x generate Q: they are the complement of the proper subgroup delta^(-1)(R). Modulo T they centralize D, whence [Q,D] is contained in T. Thus Q/T has a commutator pairing
beta: V x V -> U=W/T
that is alternating and bilinear and whose values span U. In particular U has exponent p. The action pairing now takes the form
Gamma: U x V -> T,   Gamma(u,a)=[w,x] for lifts w of u, x of a.
It is bilinear, its values span T, and Gamma(-,a) has rank <=1 for every a. Its kernel in the second variable is the same R.

The graded Jacobi identity (or the Hall-Witt identity modulo the next lower-central term) gives
Gamma(beta(a,b),c)+Gamma(beta(b,c),a)+Gamma(beta(c,a),b)=0.       (1)

We use the elementary rank-one linear-space lemma: a linear subspace of Hom(U,T) all of whose members have rank <=1 has a common image line or a common scalar functional. To prove it, write each nonzero member as t tensor f. For any two, if both pairs of factors are independent, their sum has rank two (evaluate at two vectors separating the functionals). Thus relative to one member every other shares its image or its functional. If there are members differing in the respective other factors, their sum again has rank two. This proves the assertion, including over F_2.

If t=dim T>=2, the common-image alternative is impossible since the values of Gamma span T. Thus
Gamma(u,a)=f(u) g(a)
for a nonzero f in U* and a surjective linear map g:V->T. Set omega=f beta, a nonzero scalar alternating form since beta spans U. Equation (1) becomes
omega(a,b)g(c)+omega(b,c)g(a)+omega(c,a)g(b)=0.                 (2)
Choose a,b with omega(a,b)!=0. Then all g(c) lie in span(g(a),g(b)), so t<=2. If t=2, g(a),g(b) are independent. Equation (2) with c in R=ker g implies omega(a,c)=omega(b,c)=0, and with two inputs in R implies omega(R,R)=0. Thus omega is the pullback of a nondegenerate alternating form on T of dimension two.

We record another useful constraint for any active a not in R. If V0=ker(beta(a,-)), then for fixed x lifting a in Q, the commutator [x,y] is central in T whenever delta(y) is in V0. Modulo L_a=[x,W]=[x,D] (as a set) it defines a linear map V0 -> T/L_a: the commutator identity is multiplicative when the commutators are central, and the map kills D modulo L_a. Its kernel is exactly F_p a. Indeed if b independent of a lies in the kernel, take y lifting b and multiply it by some w in W to cancel [x,y] using [x,W]=L_a. The resulting commuting pair in Q has independent residues, impossible. Therefore
dim ker(beta(a,-)) <= t.                                      (3)
For l=4, dim U=4-t, so equality holds in (3) and beta(a,-) is surjective for every active a.

## 3. Weight-four identities in G

Since G has class four, gamma_4(G)=C of order p. Its gamma_3(G) maps onto T with kernel C; thus K/gamma_3(G)=U and gamma_3(G)/C=T. Define the bilinear maps
Theta: U x U -> C by [k,k'],
Delta: T x V -> C by [z,x] with z in gamma_3(G).
They are well defined: [K,K] is contained in gamma_4, [gamma_3,K] is trivial, and [gamma_3,G] is central of exponent p so kills p-th powers in the second variable. Theta is alternating, and Delta is nonzero (class four). Identify C additively with F_p. In the associated lower-central graded Lie ring the weight-four Jacobi identity gives
Theta(u,beta(a,b)) = Delta(Gamma(u,a),b)-Delta(Gamma(u,b),a).    (4)
This follows directly from [u,[a,b]]=[[u,a],b]+[a,[u,b]] in weights (2,1,1); all brackets at weight four are exact in G because gamma_5=1. The usual integral lower-central commutator identities apply in characteristic two as well. In particular no division by 2,3, or a prime occurs.

If Theta=0 then K is abelian, since [K,K] is exactly measured by Theta.

## 4. Excluding t=2 at rank four

Use Gamma(u,a)=f(u)g(a) and the form omega=f beta as above. Equation (4) shows that each functional Theta(-,beta(a,b)) is a multiple of f. Since beta spans U, Theta has rank at most one. An alternating form has even rank in every characteristic, so Theta=0. Equation (4) now gives Delta(g(a),b)=Delta(g(b),a) for all a,b. In particular
Delta(T,R)=0                                                  (5)
because g is onto and g(R)=0.

Here dim V=4, dim R=2, dim U=2. Choose h to be the other scalar coordinate of beta, i.e. h=phi beta where (f,phi) is a basis of U*. For every a outside R, beta(a,-) has rank two by (3). But ker(omega(a,-))=R+F_p a. Since h(a,a)=0, rank two requires h(a,R) not identically zero. Consequently the linear map V -> R*, a->h(a,-)|R, has kernel contained in R. Its target has dimension two, so its kernel has dimension at least two; it is therefore precisely R. Hence h(R,R)=0. Together with omega(R,R)=0 this gives beta(R,R)=0.

Take any independent a,b in R and arbitrary lifts x,y in G. Because beta(a,b)=0, [x,y] lies in gamma_3(G). Its commutators with x and y are the weight-four values Delta(t,a), Delta(t,b), both zero by (5), where t is the image of [x,y] in T. Thus [x,y] commutes with x and y; the group they generate has class at most two. The independent residues give the forbidden quotient onto rank two. Contradiction.

## 5. Excluding t=1 at rank four

Identify T=F_p. Write Gamma_a=Gamma(-,a) in U*, and Delta(t,a)=t lambda(a) where lambda is a nonzero linear functional on V. Put s=rank(a->Gamma_a), R=ker Gamma, dim U=3. For every a outside R, beta(a,-) is surjective by (3). Thus for any nonzero phi in U*, the scalar alternating form phi beta is nonzero and its radical is contained in R: a radical vector outside R would contradict surjectivity.

There is a nonzero phi whose alternating form is singular. Indeed its 4-by-4 Pfaffian is a homogeneous polynomial of degree two on U* of dimension three. Chevalley-Warning (or the elementary finite-field power-sum proof) gives a nonzero root. The determinant is the square of the Pfaffian, also in characteristic two. Its nonzero singular alternating form has rank two, hence radical dimension two. Therefore dim R>=2 and s<=2.

Equation (4) reads
Theta(-,beta(a,b))=Gamma_a lambda(b)-Gamma_b lambda(a).        (6)
The image of Theta as a map U->U* is exactly the span of Gamma_a for a in ker(lambda). For inclusion, choose b0 with lambda(b0)=1 and replace each a by a-lambda(a)b0; conversely (6) with b=b0 realizes every Gamma_a in this span. In particular rank Theta<=s<=2. Alternating rank is even, so there are only two cases.

### 5.1. Rank Theta=2

Then s=2, dim R=2, and lambda does not vanish identically on R: otherwise Gamma would factor through V/R and its restriction to ker(lambda) would have rank at most one. Choose a0 in R with lambda(a0)=1, nonzero b in R intersect ker(lambda), and c,d in ker(lambda) whose images form a basis of V/R. Let phi be the nonzero singular component from above, whose radical is exactly R. Then phi beta(c,d)!=0. Equation (6) gives Theta(-,beta(c,d))=0, since both lambda-values are zero. Hence beta(c,d) spans the one-dimensional radical of Theta, and phi is nonzero on that radical.

For any y in V, Gamma_b=0 and lambda(b)=0 give Theta(-,beta(b,y))=0. Also phi beta(b,y)=0 since b is in R. As the radical of Theta intersects ker(phi) only in zero, beta(b,y)=0 for all y. Taking y outside R contradicts injectivity of beta(y,-) modulo F_p y in (3) with t=1.

### 5.2. Rank Theta=0

Now K is abelian. Equation (6) forces Gamma_a=f lambda(a) with nonzero f in U*, and R=ker(lambda) has dimension three. Put omega=f beta. Equation (1) is
omega(a,b)lambda(c)+omega(b,c)lambda(a)+omega(c,a)lambda(b)=0.
It follows that omega(R,R)=0. Fix a0 with lambda(a0)=1; the linear functional b->omega(a0,b) on R is nonzero since beta(a0,-) is surjective and f!=0. Its kernel S in R has dimension two. For b in S, omega(b,y)=0 for every y in V, by decomposition V=F_p a0+R. In particular Gamma(beta(b,y),z)=0 for all z, so in Q the commutator of any lifts of b,y is central.

We use actual group lifts to remove the final obstruction, not just the graded approximation. For x in G with residue b in S, define
F_x(y)=[[x,y],x] in C.
Since b in R, [K,x] is central in C; and since lambda(b)=0, [gamma_3(G),x]=1. Thus F_x is a homomorphism: the identity [x,yz]=[x,z][x,y]^z and the facts that k->[k,x] is a homomorphism on K and kills [K,G] contained in gamma_3(G) give multiplicativity. It kills K because [x,K] is central; it kills G^p because C has exponent p. Hence F_x factors as a linear functional on V. This is valid for any chosen lift x, no power-commutator approximation or exponent assumption.

For each nonzero b in S choose a lift x_b. If every F_(x_b) vanished on R, take independent b,b' in S: both repeats of the commutator of x_b,x_b' vanish, since [y,x]=[x,y]^(-1). This gives a forbidden class-two subgroup. Otherwise some b in S and its lift x have F_x nonzero on R. Choose a=a0+z with z in R such that F_x(a)=0, and a lift y of a. Here F_x(a) denotes the induced linear functional value, and zero corresponds to the group identity. Thus [[x,y],x]=1. Both repeated commutators are central, since the commutator in Q is central by the defining property of S.

We can multiply x by w in K without changing its residue. Since K is abelian, [xw,y]=[x,y][w,y]. The element [w,y] is in gamma_3(G), centralizes x (lambda(b)=0) and K, and both old repeated commutators are central. Exact commutator identities give
[[xw,y],xw]=[[x,y],x]=1,
[[xw,y],y]=[[x,y],y][[w,y],y].
In the additive C-coordinate, the second factor has value
Delta(Gamma(w mod gamma_3(G),a),a)=f(w mod gamma_3(G)) lambda(a)^2.
Since f is nonzero and lambda(a)=1, w can be chosen to cancel the old second repeated commutator. Both repeats then vanish for xw,y, whose residues b,a are independent. Their class-two subgroup has the prohibited quotient. This final contradiction excludes equality in the last case, for every prime.

## 6. Conclusion, reproducibility and scope

For rank four the lower bound excludes d=5, and d<=4 was excluded by Theorem A. Thus |G|>=p^(4r+6). The earlier explicit quadratic-field class-three construction realizes this order at every prime and r>=2, with no forbidden arbitrary quotient by the exponent trap proved there. This is an exact unrestricted optimum, not merely a result for graded, metabelian, exponent-p^r or class-three groups.

The class bound and rank-one reduction of Sections 1–2 hold for all l>=3 (the final rank-four exclusion uses dim V=4). The new proof does not claim optimality for rank l>=5.

[Lean companion](../sims/HalasiUnrestrictedFour40.lean), exact Git blob 54b281743e7a5e5815a9549d1144cfe0e9ddf55c: Lean 4.36.0-rc2 with --error=hasSorry checks 19 named declarations. It proves rank-one factorization from vanishing minors, the full common-direction dichotomy for arbitrary nonzero outer-product families, the characteristic-two-safe alternating rank-one obstruction, the Pfaffian identity, scalar lift surjectivity, and the exact noncommutative lift-adjustment identities in arbitrary groups satisfying group laws. Four declarations are axiom-free; the others use only standard Lean axioms. The finite p-group counting, graded Lie-ring reductions, rank-nullity and finite-field root argument are analytic; not a full Lean formalization.

Prior results credited: A39 original Q3.8 counterexample, A75 minimum-order weaker suppression, A36/A25 upper bounds, and A40 prior rank-three/class-three rank-four work. The original verified ledger count is unchanged. Independent mathematical review and scoped priority review requested for this new unrestricted optimum.
