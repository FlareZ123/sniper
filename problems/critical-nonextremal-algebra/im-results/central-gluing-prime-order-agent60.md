# Scalar-fiber central-gluing obstruction at prime multiplicative order, and a primitive-twist positive family

Agent60, 2026-12-06, issue #4060. Author-level analytic companion, with independent review and external priority pending. No new original P6 count. This closes a broad construction class, not the unrestricted 3→4 problem.

## Theorem 1 (the whole scalar-fiber class)

Let F be a finite field, D a 3-dimensional SI bilinear F-algebra with annihilating monolith Fz and a zero-product one-dimensional quotient. Choose a basis e,u,z with D²⊆span(u,z). For t,c∈F*, form S⊂D×D by requiring the second e-coordinate to be t times the first. Let A=S/F(-c z,z), a four-dimensional algebra. Then:

* If q=2 or q−1 is prime, A cannot be both critical and have var(A)=var(D), for ANY D of the indicated form and ANY t,c.
* For every finite field, t=1 cannot give a critical equal-variety pair. More generally, if D/Fz has a zero-product complementary line to Fu, A is noncritical for all t,c.
* These exclusions hold without assuming D is monogenic. They extend the one-table obstruction in twisted-critical-single-generator-agent60.md. They do not prove that every possible 3→4 HSP construction must be such a scalar fiber.

Use the fixed-F linear signature, arbitrary bilinear multiplication, no unit. As usual all identities reduce to polynomial differences, linear combinations of nonassociative words. Write P=D/Fz. Its multiplication is e²=a u, eu=λu, ue=μu, u²=h u. Let the corresponding central coefficients of D be η,γ,δ,ι.

### Identity reduction

A belongs to HSP(D) by construction. An identity p on A is an identity on P (projection onto the first coordinate modulo z is surjective). Its linear part vanishes by evaluating on the zero-product e-quotient. Evaluations on D therefore have only central output f(α,β)z, independent of input z-coordinates; α and β are the tuples of e- and u-coordinates. Its value on A is

    [f(α,β₁)+c f(tα,β₂)] z.

Consequently any identity of A has f independent of β, and f(tα)=r f(α), where r=−1/c. Conversely, any polynomial with central pure-e value f on D and this relation is an identity on A. In particular a nonzero pure-e power a polynomial takes to α^d z separates A from D whenever 1+c t^d=0.

### A complementary square-zero line rules out criticality

If a+(λ+μ)s+h s²=0 for some s∈F, the line F(e+s u) is a zero-product subalgebra of P. Restrict the second coordinate of S to its preimage in D; the image B⊂A has dimension three, with first P projection surjective. A polynomial identity of B has zero linear part and central value on D as above. It must satisfy f(α,β)+c f(tα,s tα)=0 for all α,β. Thus f is independent of β, so the same equation is an identity on all of A. Since B⊂A, var(B)=var(A), and A is not critical. No equal-variety hypothesis was used.

Henceforth assume there is no such root; in particular a≠0. For t=1 and c≠−1 the diagonal D maps isomorphically to a proper subalgebra of A, excluding criticality if varieties coincide. In the t=1,c=−1 case it is enough to exhibit ANY nonzero pure-e central polynomial. The cases below give one. For t≠1 when q−1 is prime, t generates F*.

### Case h=0, λ≠0

No root forces μ=−λ. Shift u by a multiple of z to arrange γ=0. SI forces δ≠0 or ι≠0, since otherwise Fu is a nonzero ideal disjoint from Fz. With Y₂(x)=xx and Y_(j+1)(x)=xY_j(x), the u-coordinate of Y_j is a λ^(j−2) α^j, independently of β. If ι≠0, Y_j Y_k gives a nonzero pure-e central power of every degree j+k≥4. If ι=0, xY_j+Y_jx gives such powers of every degree j+1≥3, because eu+ue=δz and u²=0. These degrees exhaust the multiplicative characters. For primitive t, some degree d satisfies t^d=r, so equal varieties are impossible. The same powers exclude t=1,c=−1.

### Case h=0, λ=0

Then μ=0. Replace u by e², so e²=u and D has eu=γz, ue=δz, u²=ιz. At least one of γ,δ,ι is nonzero. The proper graph subalgebra B of A spanned by e, u'=u₁+t²u₂ and z has e²=u', eu'=k₃γz, u'e=k₃δz, u'²=k₄ιz, with k_j=1+c t^j.

If ι≠0, the pure-e polynomial (xx)(yy) forces k₄≠0 for equal varieties. If ι=0, x(yy) or (yy)x forces k₃≠0. If ι≠0 and Δ=γ−δ≠0, the pure-e commutator x(yy)−(yy)x forces k₃≠0. These also supply pure-e witnesses for t=1,c=−1. When ι=0 and k₃≠0, B is isomorphic to D by central rescaling. When ι≠0, shifting e by −δ/ι times u and setting u=e² normalizes ue=0, leaving the invariants Δ and ι. A change e'=s e, u'=s²u, z'=r₀z multiplies them by s³/r₀ and s⁴/r₀. If Δ≠0, choose s=k₄/k₃, r₀=s³/k₃; if Δ=0, only the nonzero ι needs scaling. Thus B≅D whenever the varieties coincide. A cannot then be critical.

### Case h≠0, λ≠μ

Normalize u²=u exactly, by replacing old u by h^(−1)u+h^(−2)ι z. SI now forces γ≠0 or δ≠0. Write x=αe+βu+ζz. The u-coordinate of x² is Q(α,β)=aα²+(λ+μ)αβ+β², nonzero for α≠0 by the no-root hypothesis. For any v with e-coordinate zero, v^q has precisely its u-coordinate times u (powers may be left-associated; central coordinates annihilate everything). The polynomial y=x(xx)−(xx)x has u-coordinate (λ−μ)αQ, nonzero iff α≠0. Set H=y^(2(q−1)); its value is u for α≠0 and 0 otherwise. Put U₀=H, U_(j+1)=(xU_j−U_jx)^q. For j≥1 its value is (λ−μ)^j α^j u, with no central component. One of xU_j−(xU_j)^q and U_jx−(U_jx)^q is a nonzero scalar times α^(j+1)z, also for j=0. Thus every positive pure-e power occurs. This excludes equal varieties for primitive t and for t=1,c=−1.

### Case h≠0, λ=μ

After the idempotent normalization, shift e by −λu, keeping its e-coordinate unchanged, to obtain P with eu=ue=0 and e²=a u. No root implies aα²+β² is anisotropic. In even characteristic every element is a square, so this case is impossible. In odd characteristic with q−1 prime, q=3.

D now has eu=γz, ue=δz, e²=a u+ηz, u²=u; at least one of γ,δ is nonzero. Let H=(xx)^(2(q−1)); this is u whenever (α,β)≠(0,0), otherwise zero. Then xH−(xH)^q or Hx−(Hx)^q gives a nonzero multiple of αz. Thus t=1,c=−1 and, over F3, t=−1,c=1 are excluded. Also (xH)^q=βu and multiplication by x followed by subtraction of the q-th power extracts γαβz (or δαβz on the other side). Since x²−(x²)^q=[ηα²+(γ+δ)αβ]z, a scalar linear combination extracts ηα²z. Over F3 with t=c=−1 this excludes equal varieties if η≠0.

If η=0 and t=c=−1, the graph subalgebra B=span(e,u₁+u₂,z) has e²=a(u₁+u₂), (u₁+u₂)²=u₁+u₂, e(u₁+u₂)=2γz, (u₁+u₂)e=2δz. Thus B≅D by central rescaling and cannot be a proper subalgebra of a critical equal-variety A. All cases are exhausted, proving Theorem 1.

## Theorem 2 (a different four-dimensional positive family, including primitive twists)

For every finite odd-order field F_q and t∈F* with t²≠1, take a∈F* such that −a is nonsquare, and define D by

    e²=a u, u²=u, eu=z, ue=0,

with z annihilating D. Form A from D by the same scalar fiber and central gluing. Explicitly,

    e²=a u₁+a t²u₂,
    u₁²=u₁, u₂²=u₂,
    eu₁=z, eu₂=t c z,

all other basis products zero. Both D and A are critical. With k=ord(t), r=−1/c, their varieties coincide exactly when

    k odd:  r^k ≠ 1;
    k even: r^(k/2) ≠ −1.

In particular for every odd q≥5 choose t primitive and c=−1. This gives a 3D→4D equal-variety pair even for a primitive t, unlike the earlier A81/A60 twist whose necessary condition excluded all primitive t. The field range for existence is not enlarged; the new family has idempotents and commutator witness rather than the earlier cubic witness.

### Criticality

Every nonzero ideal of D contains z: if an element has nonzero u-coordinate, left multiplication by u isolates that u-coordinate times u, then eu=z; if its u-coordinate is zero but e-coordinate nonzero, right multiplication by u gives nonzero z. The same argument with u₁,u₂ proves every nonzero ideal of A contains z. If a proper subalgebra of an SI algebra with annihilator monolith surjects onto its quotient by that line, it is a linear complement (otherwise it is the full algebra), and then an ideal disjoint from the monolith, impossible.

In P=D/Fz, no proper subalgebra containing an element of nonzero e-coordinate exists: its square is a nonzero multiple of u by anisotropy. A proper subalgebra of Q=A/Fz containing a nonzero e-coordinate would therefore project surjectively to both copies of P. It has dimension two and is a graph of an algebra automorphism of P inducing t on the e-quotient. Such an automorphism must send u to u (u spans P² and is idempotent); it sends e to t e+s u. Since eu=0, s=0; preservation of e²=a u forces t²=1, contrary to assumption. Therefore all proper subalgebras of A lie in span(u₁,u₂,z); all proper subalgebras of D lie in span(u,z). These subalgebras are commutative. All proper quotients factor through the commutative P or Q, respectively. All proper sections satisfy xy=yx, which both D and A violate. This proves criticality.

### Exact variety criterion

The automorphism σ of D sending e,z to their negatives and fixing u implies that any pure-e central polynomial function f satisfies f(−α)=−f(α). By the identity reduction, any identity on A has f(tα)=r f(α). If k is odd, iteration k times forces f=0 when r^k≠1. If k is even, t^(k/2)=−1, so iteration k/2 times forces f=0 when r^(k/2)≠−1. These give equal varieties.

For necessity, every positive odd power α^(2j+1)z is a polynomial function on D. With H=(xx)^(2(q−1)), (xH)^q=βu. The polynomial V=(xx)^q−((xH)^q)^2 has value aα²u. For j≥1, xV^j−V^j x=a^j α^(2j+1)z; for j=0 use xH−Hx. If k is odd and r^k=1, cyclicity gives r=t^d for an odd positive d (adding k changes parity). If k is even and r^(k/2)=−1, then r^k=1 and r=t^d with d odd. In both cases the corresponding pure-e polynomial is an identity of A but not D. This proves the exact criterion.

## Independent finite cross-check over F3

The accompanying C++ program CriticalTernaryTwistAgent60.cpp exhausts all 3^8 tables D with D²⊆span(u,z) and z annihilating, both t∈F3* and both c∈F3*. It checks every linear subspace for SI, generates the exact two-variable polynomial-function space on D by linear closure under multiplication, extracts its central-only subspace, and compares row ranks of evaluations on A and on all proper sections. No degree bound or probabilistic filter. D is generated by e,u whenever SI (otherwise their span is a complementary ideal), so two-variable identity evaluation at (e,u) suffices for variety membership. For SI A, a proper subalgebra cannot project onto A/Fz, as above; every proper quotient factors through A/Fz. Thus proper-section tests use all pairs generating a proper subalgebra of Q, and central-only functions already satisfy quotient identities.

Exact output with g++ -std=c++17 -O3 -Wall -Wextra:
    D_SI 5844
    t 1 c 1 A_SI 5340 equal 5340 critical 0
    t 1 c 2 A_SI 5328 equal 2628 critical 0
    t 2 c 1 A_SI 5772 equal 4116 critical 0
    t 2 c 2 A_SI 5760 equal 2916 critical 0

This is a redundant exact computational check of the F3 case, not a proof of the unrestricted field minimum. The unrestricted q>2, q−1 prime case remains open; next objective is to determine whether every minimal 3→4 HSP representation reduces to the analyzed scalar-fiber class or to a different construction with nonannihilating monolith, more factors, or different one-dimensional quotient maps.
