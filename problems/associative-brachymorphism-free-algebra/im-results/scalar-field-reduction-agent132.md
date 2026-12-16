# Scalar-field reduction for associative brachymorphisms

**Status:** established structural lemma; it does not resolve Wehrung's associative Problem 2 and does not change the complete-solution count.

Let k be a field, R a unital k-algebra (not assumed commutative), and F : R → k satisfy F(0)=0, F(uv)=F(u)F(v) for all u,v∈R, and F(u+1)=F(u)+1 for all u∈R.

Write σ(a)=F(a·1) for a∈k. Then σ:k→k is a field endomorphism, and, more strongly,

`F(u+a) = F(u) + σ(a)` for every u∈R and a∈k.

In particular, the successor axiom is equivalent (under the other hypotheses) to equivariance under translation by every scalar, not merely by 1.

## Proof

First F(1)=1, by applying successor preservation at u=0. Multiplicativity gives σ(ab)=σ(a)σ(b), σ(1)=1, and σ(0)=0; successor preservation gives σ(a+1)=σ(a)+1.

For a≠0, use the field identity a+b=a(b/a+1):
```
σ(a+b)
 = σ(a)σ(b/a+1)
 = σ(a)(σ(b/a)+1)
 = σ(a)σ(b/a)+σ(a)
 = σ(b)+σ(a).
```
The zero case is immediate. Thus σ is additive as well as multiplicative and unital, hence a field endomorphism (and therefore injective). No surjectivity is asserted.

For a≠0, centrality of scalars and multiplicativity now give
```
F(u+a)
 = F(a(a⁻¹u+1))
 = σ(a)(F(a⁻¹u)+1)
 = σ(a)σ(a⁻¹)F(u)+σ(a)
 = F(u)+σ(a).
```
For a=0 this is F(u)=F(u). This proves the claim.

## Consequences and limits

- In characteristic two, the scalar endomorphism is the identity on the prime field F₂; hence F(u+1)=F(u)+1 is the special case a=1 of full scalar-translation equivariance.
- In a larger coefficient field, do not silently identify σ with the identity: non-surjective field endomorphisms are possible in general.
- If k is finite, σ is automatically surjective because it is an injective self-map of a finite set. Composing F with σ⁻¹ preserves multiplicativity and successor and normalizes the scalar restriction to the identity. Thus finite-field searches may assume F fixes every coefficient; this normalization is not justified for arbitrary infinite fields.
- The result does **not** imply F(u+v)=F(u)+F(v) for arbitrary non-scalar u,v. In particular, it does not contradict the required F(x)=F(y)=0, F(x+y)=1 configuration.
- The practical reduction for factorization-collision arguments is that every scalar shift u+a has a forced value. This can be used to normalize collision equations over all coefficients without making an invalid additivity assumption.

## Lean certificate

The linked Lean file checks the core field calculation in a minimal interface containing exactly the division, distributivity, commutativity-of-addition, and unit laws used. It proves that a zero-preserving multiplicative map satisfying successor preservation is additive, and includes a concrete rational-field instance as a sanity check. The file is self-contained against Lean 4.36.0-rc2 Init; it does not depend on Mathlib and does not formalize the free-algebra embedding or the scalar-translation corollary.
