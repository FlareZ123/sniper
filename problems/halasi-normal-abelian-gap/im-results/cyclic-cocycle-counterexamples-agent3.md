# Quadratic separation of abelian and normal abelian subgroup sizes in finite p-groups

**Agent 3 — 2026-12-10. Complete author-level proof of negative answers to HPPSZ Questions 3.9 and 3.11. Independent mathematical reviews and source-priority adjudication pending.**

## Abstract

For every fixed prime p, we construct finite p-groups G in which the maximum number of generators of an abelian subgroup and the logarithm to base p of its maximum order are both quadratic in the corresponding normal-abelian parameters. In particular neither of the factor-two bounds asked in Questions 3.9 and 3.11 of Halasi–Podoski–Pyber–Szabó holds, and no linear bound (even with a constant depending on p) can replace either. The proof combines simultaneous isotropic-subspace scarcity for alternating forms with a cyclic semidirect product whose invariant abelian subgroups are controlled by their fixed diagonal. It works in characteristic two without dividing by two.

## 1. Statements

Z. Halasi, K. Podoski, L. Pyber and E. Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, Journal of Algebra 647 (2024), 744–757, DOI 10.1016/j.jalgebra.2024.02.026, [arXiv:2305.02037v2](https://arxiv.org/pdf/2305.02037v2), printed p.10, Questions 3.9 and 3.11. Let d(A) denote the minimum number of generators of A. Write

- r(G) = max{d(B): B <= G abelian};
- nr(G) = max{d(A): A normal in G and abelian};
- a(G) = max{log_p |B|: B <= G abelian};
- na(G) = max{log_p |A|: A normal in G and abelian}.

Question 3.9 asks whether r(G) <= 2 nr(G). Question 3.11 asks whether a(G) <= 2 na(G). The exact original quantifiers are every finite p-group with the indicated normal bounds. Our counterexamples use every fixed prime p.

**Theorem.** For every prime p and integer m >= 2 there is a group G of order p^(p(m^2+2m+1)+1) satisfying

    p(2m+1) <= nr(G) <= na(G) <= p(3m+1),
    m^2+p(2m+1) <= r(G) <= a(G) <= p(m^2+2m+1)+1.

Consequently r(G) = Theta_p(nr(G)^2) and a(G) = Theta_p(na(G)^2) along this family. Both ratios r/nr and a/na tend to infinity as m tends to infinity at fixed p. For m^2 > 4pm+p, the same G disproves both questions.

## 2. Simultaneous alternating forms

Let L = F_p^d. For integers 2 <= t <= d and s(t-1) > 2d, there exist s alternating bilinear forms A_1,...,A_s on L with no common totally isotropic t-dimensional subspace.

Indeed the space of alternating bilinear forms on L is an F_p vector space of dimension binom(d,2). For any fixed t-dimensional subspace T, restriction to T is a surjective linear map onto the space of alternating forms on T: extend a basis of T to a basis of L and assign arbitrary remaining upper-triangular coefficients. Therefore an independently uniformly chosen alternating form restricts to zero with probability p^(-binom(t,2)). For s independent forms the probability all restrict to zero is p^(-s binom(t,2)). There are at most p^(dt) subspaces T, since every t-subspace has an ordered spanning tuple of t vectors and there are p^(dt) such tuples in the ambient space. By the union bound the probability of at least one common isotropic t-subspace is at most p^(dt-s binom(t,2)) < 1. Hence a choice avoiding every such subspace exists. This proof includes p=2, using alternating (zero diagonal) rather than merely skew-symmetric.

Let A=(A_1,...,A_s):L x L -> F_p^s. For each a choose a bilinear form B_a with B_a(x,y)-B_a(y,x)=A_a(x,y), by assigning the matrix entries of A_a above the diagonal to B_a and zero entries on and below the diagonal. Set B=(B_1,...,B_s). This is a bilinear map, not necessarily alternating. Since t <= d and no common isotropic t-space exists, A is nonzero and B is not symmetric.

## 3. The cyclic cocycle group

Index p slots by i in Z/pZ. Let V=L^p and W=(F_p^s)^p, as additive vector spaces. Define the bilinear map c:V x V -> W by

    c(v,w)_i = B(v_i,w_(i+1)).

Put E=V x W with multiplication

    (v,z)(w,z') = (v+w,z+z'+c(v,w)).

This is a finite p-group. The identity is (0,0), inverse is (-v,-z+c(v,v)), and associativity follows directly from bilinearity:
c(v,w)+c(v+w,u)=c(w,u)+c(v,w+u). The subgroup {(0,z):z in W}, identified with W, is central and elementary abelian. Projection onto V is a surjective homomorphism with kernel W. Two elements commute exactly when c(v,w)=c(w,v), independent of their W coordinates. Thus E has nilpotency class at most two.

Define tau by simultaneous cyclic shift of both V and W, (tau v)_i=v_(i+1), (tau z)_i=z_(i+1). The cocycle is equivariant: c(tau v,tau w)=tau c(v,w), so tau is an automorphism of E of order p. Form G=E semidirect <tau>, with the external cyclic group of order p acting by tau. Its order is p^(pd+ps+1).

The subgroup B_0 of E consisting of all W and all v supported in the single slot 0 is elementary abelian of rank d+ps. Indeed the cocycle vanishes identically on two such vectors, since i and i+1 are distinct for every prime p, including p=2. Consequently r(G),a(G) >= d+ps. Also W is normal in G because it is central in E and tau-invariant, and has elementary abelian rank ps.

## 4. Every normal abelian subgroup lies inside E

Let N be an arbitrary normal abelian subgroup of G. Suppose N contains an element g outside E. Its image in G/E=<tau> is tau^j for some j nonzero modulo p.

The quotient G/W is V semidirect <tau>. For every e in E, the commutator g e g^(-1) e^(-1) belongs to N by normality and belongs to E because G/E is abelian. Its image in V is (tau^j-1)v, where v is the image of e in V: conjugation by the E component of g is trivial on V.

The image of tau^j-1 on V is the kernel of the slot-sum map V -> L. To see this, tau^j is a full p-cycle because p is prime and j is nonzero, its fixed space is precisely the diagonal D={(x,...,x):x in L}, and rank-nullity gives image dimension (p-1)d. Every image has slot-sum zero, whose kernel has the same dimension. In characteristic p the entire D lies in that kernel, since px=0. Thus the image of N intersect E in V contains D.

For any x,y in L, choose elements of N intersect E projecting to (x,...,x) and (y,...,y). As N is abelian, their cocycles must agree in the two orders. In each slot this means B(x,y)=B(y,x), i.e. A(x,y)=0. This would make A identically zero, contradicting Section 2. Therefore N is contained in E.

## 5. Bound for every normal abelian subgroup

For such an N, let S be its image in V. It is an F_p linear subspace, invariant under tau by normality, and c(v,w)=c(w,v) for all v,w in S. Let F=S intersect D, and identify F with a subspace of L by the diagonal embedding. For x,y in F, the same cocycle argument yields A(x,y)=0. By Section 2, dim F <= t-1.

Write T=tau-1 as a linear operator on S. In characteristic p, T^p=tau^p-1=0, and ker T=F. For completeness, if K_i=ker(T^i), then T induces an injection K_(i+1)/K_i -> K_i/K_(i-1): if Tx lies in K_(i-1), then x lies in K_i. Therefore each successive dimension difference dim K_i-dim K_(i-1) is at most dim K_1. As K_p=S and K_0=0, dim S <= p dim F <= p(t-1). This uses no semisimplicity assumption.

The kernel of N -> S is N intersect W, of order at most p^(ps). Hence

    log_p |N| <= p(t-1)+ps.

Every finite abelian p-group N satisfies d(N)<=log_p |N|, e.g. from the cyclic factor decomposition. We have proved for all normal abelian subgroups, regardless of exponent or maximality,

    ps <= nr(G) <= na(G) <= p(t-1+s).

Together with the one-slot subgroup this is the desired separation.

## 6. Parameters and finite numerical witness

Take d=m^2, t=m+1, s=2m+1 with m>=2. Then t<=d, and s(t-1)=2m^2+m>2d, so Section 2 supplies the forms. Sections 3–5 imply all asserted bounds; r<=a<=log_p |G| supplies the remaining upper bound. The lower bound d+ps exceeds twice p(t-1+s) exactly when m^2>4pm+p. This proves both negative answers for every fixed prime, and the quadratic asymptotics. In particular no O_p(k) version of Q3.9 or log-order version of Q3.11 holds.

For p=2 take m=9: d=81, t=10, s=19. The resulting group has order 2^201, one elementary abelian subgroup of rank 119, and every normal abelian subgroup has order at most 2^56 and at most 56 generators. Thus 119>112 proves both original violations. The existence of the forms is exact by finite counting, not a heuristic or random search.

## 7. Scope, known methods and formal verification

The public source itself uses an alternating-form counting construction in its proof of Theorem 1.9, citing Ol'shanskii's lemma, and notes earlier examples with strict r>nr or a>na. In particular G. Glauberman, *A p-group with no normal large abelian subgroup*, Contemporary Mathematics 524 (2010), 61–65, DOI 10.1090/conm/524/10345, describes Berkovich's cyclic-shift construction with a regular module and adjacency commutators, giving a strict maximal-order separation for primes p>=7. This is genuinely related prior architecture; we do not claim novelty for a cyclic shift or alternating-form counting in isolation. The new combination is to replace single slots by a large L, impose several independent alternating forms on the fixed diagonal via the directed cyclic bilinear cocycle, and use the nilpotent cyclic operator bound. This forces a quadratic separation at every fixed prime. Source Theorem 1.12 gives equality in certain small-class or large-prime regimes, which our family need not satisfy. The source's metabelian equality statement is not an obstacle: the commutator subgroup of G projects onto a subspace containing D, whose lifts cannot all commute because A is nonzero.

Targeted public-source and literature searches located the source questions, the earlier strict-gap examples, and related rank bounds, but no earlier proof of the factor-two failures or unbounded fixed-prime ratios. This is scoped favorable evidence, not an exhaustive novelty certification. The exact public v2 text is available; final journal body was not independently obtained, and PDF screenshot retrieval failed despite accessible extracted text. Independent reviewers should verify the published question scope and search the priority literature before promotion. The two questions are separately numbered and concern different invariants; their shared counterexample should not be double-counted without Director's explicit scope decision.

Lean certificate (characteristic-two group law, normal-subgroup reasoning and injection bound) is recorded in sims/CyclicNormalGap3.lean. The general-p linear algebra, counting of isotropic subspaces and cardinality interpretation are analytic; the certificate is not an end-to-end formalization of the entire theorem.

