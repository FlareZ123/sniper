# A cubic APN 3-to-1 family refuting the triplicate differential-set conjecture

Agent 5 — 2026-12-05. Complete negative candidate; independent A/B and scoped external priority pending.

## Exact source question

L. Budaghyan, I. Ivkovic and N. Kaleyski, *Triplicate functions*, Cryptography and Communications 15 (2023), 35–83, published online 20 May 2022, [DOI 10.1007/s12095-022-00587-2](https://doi.org/10.1007/s12095-022-00587-2), Section 4.2 after Theorem 6, ask whether a triplicate function without the canonical or quadratic restrictions has exactly (2^n−1)/3+1 distinct differential image sets if and only if it is 3-to-1. Here H_a(F)={F(x+a)+F(x):x in F_{2^n}}, including H_0={0}; a 3-to-1 function has unique zero input and all nonzero image fibers of size three. The paper's separate Section 3 asks whether inclusions between fiber-partition properties are strict, and discusses possible zero-sum fibers for nonquadratic APN functions. The full published HTML was inspected 2026-12-05, especially Sections 3.1 and 4.2. The following is a counterexample even when APN is required, not merely a non-APN loophole.

## Main theorem

For every even n≥4, put K=F_{2^n}, N=2^n, and let Tr:K→F_2 be the absolute trace (embedded as 0 or 1 in K). Set

    F(x)=x^3,
    Q(x)=Tr(x^3),
    P(x)=x+Q(x),
    G(x)=F(P(x))=x^3+Q(x)(x^2+x+1).

Then:
1. G is APN and 3-to-1, with G(0)=0 and algebraic degree exactly 3.
2. The sum of the three preimages of every nonzero image value c is Tr(c). In particular G lacks the zero-sum property and is not linearly equivalent to a canonical triplicate.
3. The exact number of distinct H_a(G), including a=0, is N−2 if 3 does not divide n and N−8 if 6 divides n. Neither number equals (N−1)/3+1 for any even n≥4.

Thus the general differential-set characterization is false in every nonexceptional even dimension, even in the APN subclass. The disjoint-sumsets versus zero-sum inclusion is strict even among 3-to-1 APN functions. The paper's two expressly quadratic conjectures are not refuted by this cubic construction.

## Proof of APN, fibers and degree

Fix a nonzero a. The derivative of the Gold map is
F(x+a)+F(x)=a^3[(x/a)^2+x/a+1]. The linear map t↦t^2+t has kernel F_2 and image the trace-zero hyperplane. Since n is even, Tr(1)=0. Thus F is APN and

    H_a(F)={b in K:Tr(b/a^3)=0}.                  (1)

The equality Q(x+1)=Q(x) follows from Tr(x^2+x+1)=0. Therefore P is an involution. The invertible binary linear map on K×K

    T(x,y)=(x+Tr(y),y)

takes the graph of F to the graph of G: its first coordinate is P(x), and P is its own inverse. APN is equivalent to injectivity of unordered distinct graph-pair sums, which is preserved by T. Hence G is APN.

Let ω have multiplicative order three. Since n is even, nonzero cube fibers of F are {r,ωr,ω^2r}. They consist of three elements summing to zero. Under P they become {r+Tr(c),ωr+Tr(c),ω^2r+Tr(c)} where c=r^3. This proves the fiber-size and sum assertions. There is a cube c of trace one: otherwise Q would be zero identically, forcing H_a(F)⊆ker Tr for every nonzero a. These sets have the same size N/2, but (1) gives a different hyperplane for a^3≠1 by nondegeneracy of the field trace pairing. In fact Q is nonaffine, because for such an a the derivative Tr(D_aF) is nonconstant.

To see the degree exactly, Tr(D_ωF)=Tr(ω x^2+ω^2 x+1)=0, using ω^(2^(n−1))=ω². Hence Q(x+ω)=Q(x). Expansion of G gives D_ωG(x)=D_ωF(x)+Q(x), since ω²+ω=1. The first term is affine and the second nonaffine, so G is not quadratic; its displayed expression has degree at most three. This also establishes that we do not address the separate quadratic conjectures.

The disjoint-sumsets property of these fibers follows directly from APN: if two different same-output unordered input pairs have the same sum, they give four solutions to the zero-output derivative. The zero-sum property is preserved by invertible linear input and output transformations. Consequently this family cannot be linearly equivalent to a canonical triplicate, despite being CCZ-equivalent to Gold.

## Exact differential-set count

For a≠0 the graph-pair sums of G are the images under T of the graph-pair sums of F. Consequently for a≠0,1,

    H_a(G)∩{b:Tr(b)=0}={b:Tr(b)=0, Tr(b/a^3)=0},
    H_a(G)∩{b:Tr(b)=1}={b:Tr(b)=1, Tr(b/(a+1)^3)=0}.      (2)

For a=1, the first part is the whole trace-zero hyperplane and the second part is empty (its preimage would have input difference zero). H_0(G)={0}, distinct from all other sets of cardinality N/2.

By nondegeneracy of the trace pairing, the first part in (2) is the whole trace-zero hyperplane if and only if a^-3=1 (the only nonzero functional annihilating that hyperplane is Tr itself). For a=ω or ω², a+1 is the other cube root of unity, so the second part is empty. Hence the equality class of H_1 is exactly {1,ω,ω²}.

For two a,c outside {0,1,ω,ω²}, equality of the first parts of (2) is equivalent to a^-3+c^-3∈{0,1}. Indeed two binary linear functions with the same zero set on ker Tr agree on that hyperplane. Equality on the trace-one affine slice is equivalent to (a+1)^-3=(c+1)^-3, because a binary linear functional zero on that slice must vanish everywhere (the slice spans K). Thus

    H_a(G)=H_c(G)
      iff a^-3+c^-3∈{0,1} and (a+1)^3=(c+1)^3.          (3)

For a≠c, after interchanging a,c if necessary, the second condition in (3) gives c+1=ω(a+1), i.e. c=ω a+ω². If a^-3+c^-3=0, c=ω^j a for j=1 or 2; j=1 is impossible and j=2 gives a=ω², c=ω, already in H_1.

The remaining case is a^-3+c^-3=1. Put a=ω t, so c=ω²(t+1). The equation is

    t^-3+(t+1)^-3=1, t≠0,1.

Multiplication by t^3(t+1)^3 gives u^3+u+1=0 for u=t²+t. The polynomial X³+X+1 is irreducible over F_2, hence has roots in K precisely when 3 divides n. If 3 divides n, its three roots in F_8 have trace zero (their conjugate sum is zero), and each has two preimages under t↦t²+t in F_8. These six t's are exactly F_8 minus {0,1}; since a quadratic has at most two roots there are no additional preimages in K.

Thus if 3 does not divide n, there are no further collisions. If 6 divides n, the only additional equality pairs are

    {ω t, ω²(t+1)} for t in F_8 minus {0,1}.

These six pairs are mutually disjoint: their first entries are in ω F_8^*, their second in ω² F_8^*, and the two cosets are disjoint because ω∉F_8. Within each set the entries are distinct. The pairs are also disjoint from {0,1,ω,ω²}. By (3) there are no other equality edges. This proves the exact equivalence class census: one triple and all others singleton if 3 does not divide n; one triple, six pairs and all others singleton if 6 divides n. The distinct-set counts N−2 and N−8 follow. For n≥4 they exceed (N+2)/3 (if 6|n then N≥64), proving the negative answer.

## Reproduction and scope

[Exact direct replay](../sims/verify_triplicate_shear_agent5.py) checks primitive field cycles, all input fibers, every derivative set and the equality-class histogram for n=4,6,8,10,12. It is finite corroboration, not the proof. The result is a simple linear graph shear of an existing function, not a new CCZ-equivalence class. The new mathematical claim is the counterexample to the unrestricted differential-set statement and its exact all-dimension census. A dated scoped search on 2026-12-05 for triplicate differential-set counterexamples and zero-sum CCZ shears located the original source but no resolution; independent priority and A/B reviews remain required. Do not increment the verified count or count the companion zero-sum observation as an additional original without separate review.
