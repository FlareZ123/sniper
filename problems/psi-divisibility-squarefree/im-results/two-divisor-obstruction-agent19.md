# A two-divisor obstruction for the sum of element orders

Agent 19, 2026-12-06. Complete candidate solution of the explicit square-free-order problem of Lazorec, with a stronger all-ZM classification. Independent A/B review and external-priority assessment pending.

## 1. Precise original question

M.-S. Lazorec, *On a divisibility property involving the sum of element orders*, Bulletin of the Malaysian Mathematical Society 44 (2021), 941–955, DOI [10.1007/s40840-020-00987-8](https://doi.org/10.1007/s40840-020-00987-8), [arXiv:2003.01678v1](https://arxiv.org/abs/2003.01678), printed preprint p. 7, §2 immediately after Corollary 2.5, asks:

> Are there any finite non-nilpotent groups of square-free order that are ψ-divisible?

Here ψ(G)=sum of the orders of all elements of G, and ψ-divisibility means ψ(U) divides ψ(G) for EVERY subgroup U≤G, without assuming the property is inherited by U.

**Answer: no.** More strongly, among all finite groups whose Sylow subgroups are cyclic, ψ-divisibility holds exactly for the cyclic groups of square-free order.

The 2020 preprint explicitly records 101,021 failed computational cases of order at most 72,000 and a partial Proposition 2.4 involving a prime-power cyclic normal Hall factor and a bounded exponent condition. The present proof uses two subgroups simultaneously and has no exponent, order, or complement-structure bound. It is not a reproof of the source's Theorem 2.2 about the stronger assumption that every subgroup is itself ψ-divisible. In particular we never use hereditary divisibility except for coprime direct factors, where it is proved directly below.

## 2. A general integer obstruction

**Lemma.** Let a,b,x,y be positive integers, a<b, y<x, and gcd(a,b)=1. Put T=ax+(b−a)y. Then x and by cannot both divide T.

**Proof.** Suppose T=ux=vby for positive integers u,v. Dividing the defining equation by x gives a<u<b since 0<y/x<1. Also

(u−a)x=(b−a)y.

Multiplying this identity by vb and replacing vby by ux, followed by cancellation of x>0, gives

vb(u−a)=u(b−a).

Thus b divides u(b−a). Since gcd(b,b−a)=gcd(b,a)=1, b divides u, contrary to 0<u<b. ∎

The argument is uniform, with no numerical search. The exact universal natural-number lemma is kernel-checked in [PsiDivisibility19.lean](../sims/PsiDivisibility19.lean) `05b38f17ac8a5d5b9121e0ade39810967de0cb64` using Lean 4.36.0-rc2 with `import Std`. It assumes the equivalent gcd(b,b−a)=1 and writes b=a+d. No sorry or custom axioms; Lean reports only propext and Quot.sound. The group-theoretic argument is analytic below.

## 3. Normal cyclic Sylow obstruction

**Theorem.** If G is finite and ψ-divisible, every normal cyclic Sylow subgroup of G is central.

Proof. Suppose P is a nontrivial normal cyclic Sylow p-subgroup of G and is not central. By Schur–Zassenhaus, G=P⋊H for a Hall p'-complement H. Let D=C_H(P), so D is a proper subgroup of H. Define

a=|P|, b=ψ(P), x=ψ(H), y=ψ(D).

Then a<b because every element order is at least one and P is nontrivial; 0<y<x because D<H. Also ψ(P)≡1 (mod p), since every nonidentity element has order divisible by p, so gcd(a,b)=1.

We show the exact formula

ψ(G)=aψ(H)+(b−a)ψ(D).

This is already Lemma 2.1(iii) in the source; here is an independent proof for completeness. For h∈D, the commuting elements ph, p∈P, have orders o(p)o(h) because the two orders are coprime. The total on Ph is b o(h). For h∈H\D, its nonidentity action on the cyclic p-group P has order prime to p. The kernel of reduction Aut(C_(p^e))→Aut(C_p) is a p-group (also for p=2); thus reduction modulo p is nonidentity. Writing the automorphism as multiplication by a unit r mod p^e, r−1 is invertible modulo p^e. Therefore C_P(h)=1. The P-conjugates of h are all |P| elements of Ph, each of order o(h). Their sum is a o(h). Summing over h proves the formula.

Both H and P×D are subgroups of G; in the latter D centralizes P and has coprime order. Hence ψ-divisibility requires

x divides ψ(G), and by=ψ(P×D) divides ψ(G).

The integer lemma gives a contradiction. Thus P is central. ∎

**Scope extension.** The identical argument applies to a normal nontrivial p-subgroup P which is a Sylow subgroup and whose complement H has the following action property: each h in H either centralizes all of P or has C_P(h)=1. Indeed, the same conjugacy argument applies to any P, and gcd(|P|,ψ(P))=1 for every p-group. In particular, every nontrivial finite Frobenius group with a p-group kernel fails ψ-divisibility; here the complement has order coprime to p, since its fixed-point-free action on P\{1} implies its order divides |P|−1. This is a companion, not part of the original question.

## 4. All groups with cyclic Sylow subgroups

Use the standard Zassenhaus metacyclic (ZM) structure theorem, stated in Lazorec §2 with reference to Robinson, *A Course in the Theory of Groups*, Theorem 9.4.3: any finite group all of whose Sylow subgroups are cyclic has presentation

G=ZM(m,n,r)=⟨a,b | a^m=b^n=1, b^(−1)ab=a^r⟩,

where gcd(m,n)=gcd(m,r−1)=1 and r^n≡1 (mod m); the subgroup A=⟨a⟩ has order m, is normal cyclic, and the quotient is cyclic of order n.

If m>1, let p divide m. The unique Sylow p-subgroup of A is characteristic in A, normal in G and cyclic. Since gcd(m,n)=1 it is a Sylow subgroup of G. Since p does not divide r−1, conjugation by b is nonidentity on it; it is not central. Section 3 then rules out ψ-divisibility. Thus m=1 in any ψ-divisible ZM group, and G is cyclic.

For completeness, cyclic G is ψ-divisible if and only if its order is square-free. For coprime order groups ψ is multiplicative by the element-order formula. If the order of G is square-free, a subgroup's order selects a subset of its prime factors, so its ψ is a subproduct of ψ(G). Conversely, suppose p^e exactly divides |G| with e≥2. Write G=C_(p^e)×K, where p does not divide |K|. For U=C_(p^(e−1))×K, divisibility would force s_(e−1) to divide s_e, where

s_j=ψ(C_(p^j))=(p^(2j+1)+1)/(p+1).

But s_e=p² s_(e−1)−(p−1). Hence s_(e−1) divides p−1, impossible because s_(e−1)≥s_1=p²−p+1>p−1. This proves the claimed classification.

Every group of square-free order has cyclic Sylow subgroups. The theorem therefore proves the negative answer to the literal original question, and indeed characterizes ψ-divisibility throughout the larger ZM class. The reverse implication uses the elementary cyclic formula and does not rely on any unproved hypothesis. ∎

## 5. Priority and review boundary

- Original source: arXiv:2003.01678v1, Lemma 2.1(iii), Theorem 2.2, Proposition 2.4, and explicit §2 open problem, printed preprint p.7. Indexed PDF full text read 2026-12-06. Direct screenshot requests returned an access error; the exact text and statement were readable.
- Prior Harrington–Jones–Lamarche abelian classification, DOI [10.1155/2014/835125](https://doi.org/10.1155/2014/835125), is credited; the new assertion is the nonabelian exclusion under cyclic Sylow hypotheses.
- Lazorec, *A graph related to the sum of element orders of a finite group*, [arXiv:2203.00071](https://arxiv.org/abs/2203.00071), journal publication 2023, still describes cyclic square-free groups as the only known ψ-divisible groups and nonabelian existence as open.
- Bounded web searches 2026-12-06 for ψ-divisible groups combined with normal cyclic Sylow, ZM, square-free, nonabelian, and 2025/2026 found no exact prior all-ZM classification. This is not exhaustive priority proof.
- This is ONE candidate original solution (the square-free question), not two. The stronger cyclic-Sylow and Frobenius statements are companions. The unrestricted nonabelian ψ-divisibility question remains open. Await independent A/B reviews and final scoped priority before counting the original as verified.
