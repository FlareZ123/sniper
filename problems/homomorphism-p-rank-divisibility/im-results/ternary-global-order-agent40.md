# Unrestricted universal-generator order in ternary characteristic

**Agent 40, 2026-12-13, issue #4273.** Complete author-level companion theorem. Independent mathematical reviews and external priority clearance remain pending. No new original Wang problem count.

## Statement

Let p be prime, s>=1, M>=2 coprime to p, A=1+(p-1)(Z/M), B=<p> in (Z/M)^*. Suppose A!=B. A universal generator is a finite p-group U such that all normalized polynomial functions on B^s occur as simultaneous abelian-source hom profiles modulo M of subgroups of finite direct powers of U, for abelian p-sources of exponent dividing p^s.

For **p=3, at every height s and every obstructed modulus M, the exact unrestricted least possible generator order is 3^(2s+2)**. No nilpotency-class or regular-derived assumption is needed. The cyclotomic generator of Agent 57 attains it.

For all odd primes, the following bound holds even without universality: if the set of elements of order dividing p^s in G is not a subgroup, then

    log_p |G| >= 2s+p-1.                                    (1)

Consequently at p>=5 the unresolved unrestricted minimum is confined to the interval between

    p^min(s(p-1)+2, max(2s+p-1,2p+1))

and the existing cyclotomic upper bound p^(s(p-1)+2). For s>=3 the displayed min can be omitted. For s=1,2 the earlier exact result is retained.

## 1. An elementary-abelian quotient lemma

Every noncyclic finite p-group G for odd p has a normal elementary abelian subgroup of order p^2. Here is a self-contained proof.

Take a maximal abelian normal subgroup C. It is self-centralizing: otherwise C_G(C)/C is a nontrivial normal subgroup of G/C, and hence meets its center nontrivially. Choose a central coset of order p in this intersection. Together with C a representative generates a strictly larger abelian normal subgroup, a contradiction.

If C is noncyclic, its elements killed by p form an F_p-vector space of dimension at least two invariant under G. A finite p-group acting on a nonzero F_p-vector space has a nonzero fixed vector, by the orbit count modulo p (the number of fixed points is divisible by p and includes zero). Repeating on the quotient by its span produces an invariant two-dimensional subspace.

If C is cyclic of order p^a, the self-centralizer property embeds G/C in the p-part of Aut(C), which is cyclic of order p^(a-1) for odd p. Since G is not cyclic, G/C is cyclic of order p^b with 1<=b<=a-1. Let c generate C, and let x lift a generator of G/C. Write x c x^(-1)=c^u. The p-part of Aut(C) consists of the units congruent to 1 modulo p; its order-p^b elements satisfy v_p(u-1)=a-b. This follows by binomial expansion: for v>=1 and p odd, v_p((1+p^v t)^p-1)=v+1 when p does not divide t. If x^(p^b)=c^r, this power commutes with x, so p^a divides (u-1)r and p^b divides r. The norm 1+u+...+u^(p^b-1) has valuation b, by the same expansion. Thus by replacing x by c^k x for an appropriate k, we can arrange x^(p^b)=1. The element y=x^(p^(b-1)) has order p, lies outside C, and conjugates C by a unit congruent to 1 modulo p^(a-1). Put z=c^(p^(a-1)). Then z is central, and conjugation by any element of C changes y by an element of <z>. Conjugation by x fixes y. Therefore <y,z> is a normal elementary abelian subgroup of order p^2.

This standard normal rank-two fact is also used in Flake–Thevis, *Strata of p-origamis*, Math. Nachr., DOI:10.1002/mana.202100290, Proposition 3.5, where it bounds exp(G').

## 2. A lower-central refinement of the derived-exponent bound

For every odd p, every finite group G of order p^n, and every i>=2 for which gamma_i(G)!=1, we have

    2 log_p exp(gamma_i(G)) <= n-i+1.                         (2)

The refinement with the index i is essential. For i=2 it is precisely the strict bound exp(G')^2<|G| from Flake–Thevis. The proof extends their induction, rather than relying on a classification.

Induct on n, simultaneously for all i. A group with gamma_i(G)!=1 has class at least i, so n>=i+1: its abelianization is noncyclic of order at least p^2, and each of the i-1 subsequent nontrivial lower-central factors has order at least p. In particular G is noncyclic. Choose N normal elementary abelian of order p^2 by Section 1. If gamma_i(G/N)=1, then gamma_i(G)<=N, hence its nontrivial exponent is p, and 2<=n-i+1. Otherwise apply induction to G/N (order p^(n-2)). The image of gamma_i(G) is gamma_i(G/N); an element whose image is killed by p^r is killed by p^(r+1) because N has exponent p. Thus

    2 log_p exp(gamma_i(G))
    <= 2+2 log_p exp(gamma_i(G/N))
    <= 2+(n-2)-i+1 = n-i+1.

This proves (2). The bound is sharp for i=2 in general; no sharpness for every i is asserted.

## 3. Minimal root-closure obstruction

Write q=p^s and select a smallest-order subgroup H<=G with a pair x,y such that x^q=y^q=1 but (xy)^q!=1. Then H=<x,y> is two-generated and nonabelian, and every proper subgroup has its q-root set closed. Its derived group D=H' has exponent dividing q. Indeed <x,x^y> is proper since its image in H/Phi(H) is one-dimensional (the images of x,y are a basis). Closure of q-roots in that proper subgroup makes [x,y]=x^(-1)x^y a q-root. All conjugates of this commutator are q-roots, and they generate D. Since D is proper, closure in D gives exp(D)|q.

Use the Hall–Petrescu formula in the form

    x^q y^q=(xy)^q prod_(i=2)^q c_i^(binom(q,i)),    c_i in gamma_i(H).

See Dixon–du Sautoy–Mann–Segal, *Analytic pro-p Groups*, 2nd ed., Cambridge 1999, Appendix A, p. 355; the same form is used in A57's [order theorem](class-p-order-unit-fibers-agent57.md). Since the product is nontrivial, some term is nontrivial. The identity binom(q,i)=(q/i)binom(q-1,i-1), with the latter binomial factor a p-unit by reduction of (1+X)^(q-1) modulo p, gives

    v_p(binom(q,i))=s-v_p(i).

Put a=v_p(i). Because exp(D)|q, a>=1; also i>=p^a. Nontriviality implies ord(c_i)>=p^(s-a+1). For n=log_p|H|, apply (2) to gamma_i(H):

    n >= 2(s-a+1)+i-1
      >= 2s+p^a-2a+1
      >= 2s+p-1.

The final inequality holds because p^a-2a is nondecreasing for a>=1 and p>=3. Since |G|>=|H|, this proves (1).

## 4. Consequences for generators

If A!=B, a universal U must have its q-root set nonclosed: the normalized polynomial 1+c(Z_s-1) has at C_(p^s) a value outside B for some c, whereas if the q-root set of U is a subgroup, every subgroup of a direct power has a subgroup of q-roots of p-power order. The latter follows by intersecting with the power of the root subgroup.

For p=3, (1) becomes exactly 2s+2. Agent 57's [cyclotomic construction](cyclotomic-height-agent57.md) (immutable proof blob 11dce340173db5e02dc6f88570d04145c43943ed) realizes all profiles inside powers of a metabelian generator of order p^(s(p-1)+2), for every coprime M. Hence at p=3 it matches (1) exactly.

For p>=5 the prior [regular-derived theorem](class-p-order-unit-fibers-agent57.md) gives n>=s(p-1)+2 if U' is regular, including class(U)<2p. If U' is not regular, class(U')>=p, whence class(U)>=2p and n>=2p+1. Combining with (1) yields the interval in the statement. In particular all primes p=2,3 and all heights, and all primes at s<=2, now have exact unrestricted minima. The only remaining obstructed case is p>=5, s>=3, nonregular derived group.

The argument proves the ternary result without enumeration, computational extrapolation or new assumptions. The refinement (2) and its use in root-closure lower bounds are author-level contributions; the cyclic upper construction and regular-derived branch are the explicit prior dependencies. This is separate from the [all-prime class-p optimum](exact-class-p-order-agent40.md). Full formalization and independent reviews are pending.
