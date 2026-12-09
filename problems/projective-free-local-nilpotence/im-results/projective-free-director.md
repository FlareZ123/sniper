# Projective algebras and local nilpotence: an arbitrary-field finite-dimensional theorem

**Director, 2026-12-05.** Complete analytic proof, author-level; independent review and extension-priority assessment pending. The finite-field question is prior-implied, not a new original count.

## Statement and source

Bahturin–Olshanskii, [arXiv:2603.09655v1](https://arxiv.org/html/2603.09655v1#S4.SS4), Problem 7 (§4.4), asks whether the finite projective members of a locally finite variety of linear algebras are relatively free exactly when the variety is locally nilpotent. Their finite setting is finite-dimensional algebras over a fixed finite field (§1.1); nilpotence means vanishing of every sufficiently long bracketed product (§2.1). Projective means the usual lifting property for surjective homomorphisms, equivalently a retract of a free object.

We prove the following stronger statement. Let K be **any field**, and V a variety of K-vector spaces with one arbitrary bilinear multiplication (no unit required), in which all finitely generated members are finite-dimensional. Write F_r for the relatively free object on r generators. Then the following are equivalent:

1. V is locally nilpotent.
2. Every finite-dimensional projective member of V is relatively free.
3. No F_(r+1) has a proper retract strictly containing its standard F_r.

More quantitatively, if V has an m-generated nonnilpotent member, then for **every** r >= m there is an explicit idempotent endomorphism of F_(r+1) whose image P satisfies
dim F_r < dim P < dim F_(r+1).
In particular P is a finite-dimensional nonfree projective. There is no assumption of homogeneous identities, associativity, commutativity, uniform nilpotence, or a finite field.

## 1. Generation modulo squares in a nilpotent algebra

Let A^k be the linear span of all k-leaf bracketed products of elements of A. Collapsing a sibling pair shows A^(k+1) <= A^k; joining trees gives A^i A^j <= A^(i+j). Let H be a subalgebra and suppose A=H+A^2. Expand each leaf of a k-leaf product in H+A^2. Terms using only H lie in H; each other term lies in A^(k+1) by substitution and the descending powers. Thus A^k <= H+A^(k+1) for every k. Iteration and nilpotence yield A=H.

For a nontrivial locally nilpotent V, a nonzero finitely generated member has A/A^2 nonzero by this lemma (take H=0). This quotient has zero multiplication, and V therefore contains the one-dimensional zero-multiplication algebra. Consequently F_r/F_r^2 has dimension exactly r: generators span, and evaluation into the one-dimensional zero algebra separates every nonzero linear combination of them.

Now let B be a finite-dimensional projective in V. Set r=dim B/B^2; lifts of a basis generate B by the lemma. The resulting surjection p:F_r -> B splits by projectivity, with section s. The induced map on quotients by squares is a surjection between r-dimensional spaces, hence an isomorphism. The image s(B) therefore generates F_r modulo its square. Since F_r is nilpotent, the lemma makes s surjective, so B is isomorphic to F_r. The zero object and the trivial variety cause no exceptions. This proves (1) -> (2).

## 2. Rank-gap criterion

In a nontrivial V, the standard inclusion F_r -> F_(r+1) is split by sending the extra generator z to zero. It is strict: the homomorphism F_(r+1) -> F_1 sending every old generator to zero and z to the free generator vanishes on F_r but not on z. All free dimensions therefore strictly increase. Free objects of infinite rank are infinite-dimensional, since their free generators are linearly independent: evaluate all but a single generator to zero and the remaining generator to any nonzero member of V.

A retract of F_(r+1) is projective, as follows directly by lifting a morphism from the free object and composing with the inclusion. A proper intermediate retract has dimension strictly between consecutive free dimensions and cannot be free of any rank. Thus (2) -> (3).

## 3. Finite-field construction (explicit term)

Suppose some m-generated A in V is nonnilpotent. If K is finite, A has N=|A| elements. There is a nonzero bracketed product with more than 2^N leaves. A longest root-to-leaf path has more than N edges, and each intermediate value on it is nonzero (a zero factor forces the root product to be zero). Two intermediate values are equal, say v != 0. Between those two occurrences, the successive multiplications by the sibling values form a nonempty composition S of left/right multiplication operators with S(v)=v.

For r >= m, choose generators a_1,...,a_m of A, padding with zero if necessary. Represent every sibling multiplier as a term in these generators. In F=F_(r+1), use corresponding terms in the old variables x_1,...,x_r to form a linear-in-z term t(x,z), a composition of nonempty left/right multiplication words. Let f fix the x_i and send z to t(x,z). Its iterate sends z to the corresponding iterated composition. Since F is a finite set, f has a positive idempotent power: for M=|F|, f^(M!) is idempotent (each orbit enters a cycle by M steps and its cycle length divides M!). Put e=f^(M!).

The image P of e contains F_r. The element e(z) cannot belong to F_r: evaluating the parameters at the a_i and z at v or at zero gives v and zero respectively. On the other hand, sending all x_i to zero and z to the free generator of F_1 kills F_r and e(z), because the multiplication word is nonempty and every parameter term vanishes at zero. Thus P, generated by F_r and e(z), is proper in F. This constructs the required strict sandwich.

## 4. Arbitrary-field construction (Fitting polynomial)

We remove the finite-cardinality hypothesis. For the finite-dimensional nonnilpotent A, let M be the associative, not necessarily unital, subalgebra of End_K(A) spanned by all nonempty words in left and right multiplication operators. M cannot be nilpotent: a nonzero bracketed product with more than 2^d leaves has a root-to-leaf path of length at least d+1, producing a nonzero word of at least d+1 operators.

We use the elementary fact that a finite-dimensional nil associative algebra M is nilpotent. Indeed if it is not nilpotent, its descending powers stabilize at a nonzero U=M^s=M^(s+1). Over the unital algebra R=K id+M, U is finitely generated as a left module (a K-basis suffices), and MU=U. Choose a minimal generating list u_1,...,u_k. Express u_k as sum a_i u_i with a_i in M, using MU=U and the two-sided ideal M of R. If each member of M is nilpotent, 1-a_k is invertible by a finite geometric sum. Solving for u_k removes it from the generating list, contradiction. Therefore our M contains a nonnilpotent S.

Choose a finite expression of S as a K-linear combination of nonempty multiplication words. Represent its multiplier elements by terms in a_1,...,a_m. The corresponding terms in x_1,...,x_r define a K-linear operator T on F=F_(r+1). Evaluation at the fixed parameters intertwines T with S, for every evaluation of z. In particular T is not nilpotent, since T^j(z)=0 for some j would imply S^j(a)=0 for all a in A.

Write the minimal polynomial of T as u^a g(u), where g(0) != 0 and g is nonconstant (otherwise T is nilpotent). By the Chinese remainder theorem in K[u], choose p(u) congruent to zero modulo u^max(a,1) and to 1 modulo g. Then p(T)^2=p(T), p(0)=0, and T^a(1-p(T))=0, including a=0. Evaluating at A gives S^a(1-p(S))=0; if p(S)=0 this would make S nilpotent (or force the identity on the nonzero A to vanish when a=0). Hence p(S) is nonzero.

Define e on the free generators by e(x_i)=x_i and e(z)=p(T)z. As e fixes all parameter terms, it commutes with T, and therefore e^2(z)=p(T)^2 z=e(z), while e^2(x_i)=e(x_i). Thus e is idempotent. Its image P contains F_r properly: choose v with p(S)v != 0, and evaluate z at v and at zero with the same parameters. Sending all parameters to zero and z to the free generator of F_1 kills P (T evaluates to zero, and p has no constant term) but not z. So P is proper, proving (3) -> (1), including the quantitative assertion.

## 5. Priority and proof scope

The original finite-field statement is **prior-implied**, not claimed as a new solved original. Bahturin–Olshanskii themselves cite the nilpotent direction (Malcev, see their discussion before Problem 7). The genuinely relevant earlier general result is Keith Kearnes, Andrew Moorhead and Agnes Szendrei, [Locally finite varieties whose finitely generated projectives are free](https://math.colorado.edu/algebralogic/keith-kearnes4.pdf), PALS, 10 September 2024, slides 5–6 and 11–13. Their general theorem requires E-minimality, and their Main Claim proof uses exactly the strict intermediate-retract size obstruction. Their theorem already gives the converse here: use A x A, parameters (a_i,0), and the finite idempotent power of the resulting operator word. On the first coordinate its action fixes v; on the second it is zero. It is a nonconstant nonidentity unary idempotent polynomial, contradicting E-minimality. This is a direct application of the earlier theorem. The 2026 paper [Locally finite Schreier Varieties](https://arxiv.org/abs/2609.19651) is related; we do not rely on an inference from its abstract about projectives.

The arbitrary-field extension is not covered by the set-finite hypothesis of the 2024 result: a finite-dimensional free algebra over an infinite field is generally an infinite set. Section 4 supplies a replacement for finite set powers by a Fitting polynomial and establishes the stronger rank-by-rank statement. Its independent proof and priority are open review obligations, not a new-count claim.

The accompanying Lean file verifies the finite-map pigeonhole, explicit factorial idempotent power, and consecutive-rank obstruction on Lean 4.36.0-rc2 with only standard axioms (propext, Classical.choice, Quot.sound). The linear-algebra and variety-theory bridges are proved analytically above, not claimed formalized.
