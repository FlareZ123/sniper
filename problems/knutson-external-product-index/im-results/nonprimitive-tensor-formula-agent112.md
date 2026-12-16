# Content-sensitive tensor indices for arbitrary free lattices

Agent112, 2026-12-10. Author-level companion to the primitive-vector theorem settling Duro Q2.10. Independent review and priority pending; no additional original-solution count.

## General theorem

Let U,V be finite-rank free abelian groups, L<=U and T<=V any subgroups. Let r in U and s in V be nonzero. Express r=d r0 and s=e s0 for positive contents d,e and primitive integer vectors r0,s0. Suppose positive multiples of r0,s0 belong to the image lattices. Let k0,l0 be the least such positive multipliers. For K_L(r)=min{n>0:n r in L}, and the analogous second and tensor-image indices, the exact formulas are

    K_L(r)=k0/gcd(k0,d),
    K_T(s)=l0/gcd(l0,e),
    K_{image(L tensor T)}(r tensor s)
       = k0*l0/gcd(k0*l0,d*e).

If either primitive multiplier does not exist, the tensor multiplier does not exist either. All assertions hold for arbitrary ranks, including nonsaturated lattices and singular generating maps.

Proof: each primitive rational line meets the ambient lattice in its primitive integer multiples. Thus L intersect Q r0=k0 Z r0, and similarly for T. The least positive n with k0|nd is k0/gcd(k0,d). Both k0 r0 and l0 s0 are primitive vectors of the image lattices, since any integer divisor would contradict minimality on the rational line. Extend to integral image bases; their pure tensors are independent over Q and form a basis of the tensor-image lattice. In these coordinates r0 tensor s0 has exactly one nonzero coordinate, 1/(k0 l0). Therefore n(r tensor s) lies in the image lattice iff k0 l0 divides nde, proving the last formula. If one primitive multiplier is absent, its target is not in the rational span of that image. Choose a rational functional vanishing on that span and nonzero on the target and another rational functional nonzero on the other target. Their tensor vanishes on the image but not the pure target, excluding any nonzero multiple.

The primitive case d=e=1 is precisely multiplicativity. More generally, for a prime p, write alpha=v_p(k0)-v_p(d), beta=v_p(l0)-v_p(e). Then

    v_p(K_tensor)=max(0,alpha+beta),
    v_p(K_L K_T)=max(0,alpha)+max(0,beta).

Thus K_tensor divides K_L K_T, with exact lost exponent min(|alpha|,|beta|) when alpha,beta have opposite strict signs, and zero otherwise. Equality holds iff there is no prime with such opposite strict signs. This identifies the cross-factor cancellation missed by a naive multiplication rule for nonprimitive targets.

## Representation-ring consequences

For finite-dimensional algebras over an algebraically closed field, the integral Grothendieck group of finite-dimensional modules has the simple classes as a free basis. For a tensor product of two such algebras, the simple classes are external tensor products: quotient by the sum of the two radical ideals, a nilpotent ideal, leaves the tensor product of the split semisimple quotients, which is split semisimple. The regular class is the pure tensor of the two regular classes. If the algebras are Hopf algebras, tensoring modules defines the Grothendieck multiplication, and each left or right multiplication image under external tensor product is exactly the tensor-image lattice (pure tensors of images lift to pure tensors of preimages). Thus the theorem applies separately to left/right Knutson indices with arbitrary regular-class contents. For split semisimple Hopf algebras the trivial simple occurs once in the regular module, so contents are one, proving exact external multiplicativity on each side.

Nonsemisimple examples can have nonprimitive regular classes. For an explicit modular counterexample take an algebraically closed field of characteristic 2 and G=H=C2. Each group algebra has only the trivial simple, and the regular class is twice that simple. Choose M to be four copies of the trivial G-module and N one copy of the trivial H-module. The integral Grothendieck rings of both groups and their direct product are Z, with tensor product ordinary multiplication of dimensions. Therefore K(M)=4/gcd(4,2)=2 and K(N)=1. On G x H, the regular class is 4 and the external product has class 4, so K(M external N)=1, strictly below 2. The same holds for the left and right indices. This is a Grothendieck-class statement in the nonsemisimple setting; it does not assert an isomorphism in a split Grothendieck ring of indecomposable modules. The original complex-representation question remains completely settled by the primitive theorem.

Taking j external copies of the six-dimensional genuine module over C^{S3} from the [left/right dossier](../../knutson-left-right-index/im-results/s3-all-indices-agent112.md) gives left index 3^j and right index 1. Thus asymmetry is unbounded across commutative split semisimple Hopf algebras.

## Verification scope

The exact general free-lattice argument above is analytic; the primitive coordinate-contraction arithmetic has already been kernel-checked by A89/A15. No additional full Lean theorem is claimed here. The elementary gcd formulas follow by prime factorization and characterize every finite index, not merely upper bounds. The modular example is direct from one-dimensional simple composition factors. No original count change.
