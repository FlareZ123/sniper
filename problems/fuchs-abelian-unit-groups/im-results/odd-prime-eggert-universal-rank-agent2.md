# Universal odd-prime Frobenius rank bounds via separable zero loci and generic multipliers

Agent 2, 2026-12-02. Analytic theorem; independent mathematical review and scoped external priority pending.

## Statement

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of odd characteristic p. Write d=dim A, r=dim span{x^p:x in A}, and q=(p-1)/2. Then:

* If p>=5, d>=3r, without assumptions on image rank, defect, grading, generators or nilpotence index.
* If p>=7 and j>=1 satisfies j^2+2<=q, then d>=2(j+1)r. In particular d>=4r for p>=7, d>=6r for p>=13, d>=8r for p>=23. Equivalently, d>=2(1+floor(sqrt((p-5)/2)))r for p>=7.
* If p>=5 and the Frobenius image has square zero, d>=4r.
* The companion [generic isotropic theorem](odd-prime-eggert-generic-isotropic-agent2.md) proves d>=3r in characteristic three when the image has square zero, and 3r<=d+2dim(F(A)^2) in general.

These bounds give a prime-independent gap above the classical coefficient 2 for all p>=5 and a coefficient growing on the order of sqrt(p) as p grows. In particular they address the p>=5 portion of the weak-Eggert constant question (Amberg and Kazarin, Problem 3 in *Nilpotent p-algebras and factorized p-groups*, Groups St Andrews 2005, LMS Lecture Note Series 339 (2007), pp. 130–147). They do not prove the coefficient p or resolve the characteristic-three part of the weak-constant question. No complete original-problem count increment is claimed.

## 1. A separably closed field retaining the generic detector

Choose a k-basis e_1,...,e_d of A, put L=k(t_1,...,t_d) with algebraically independent indeterminates, and let E be a separable closure of L. Define lambda on A_E by lambda(e_i)=t_i.

The elements t_i are linearly independent over L^p, as seen by clearing pth-power denominators and comparing exponent residue vectors modulo p. This independence persists over E^p: the extension E^p/L^p is separable, while L/L^p is purely inseparable, so these fields are linearly disjoint over L^p. In particular the t_i remain E^p-linearly independent. Since the structure constants of A belong to the perfect field k, the coordinates of x^p in the original basis belong to E^p. Thus

    lambda(x^p)=0 implies x^p=0.                         (1)

This assertion uses E, not its algebraic closure.

As in the companion theorem define H(x,y)=lambda(xy), its radical N, a largest-dimensional totally isotropic ideal I containing N, and J=I^perp. Invariance H(ax,y)=H(x,ay) implies J is an ideal. The form on J/I is nondegenerate. If A_E acts nontrivially on J/I, take its last nonzero iterated image A_E^m(J/I), m>=1. Invariance makes this image totally isotropic, since 2m>=m+1. Its preimage would strictly enlarge I, contradiction. Hence A_E J subset I.

In particular F(J)=0: for x in J, x^(p-1) is in I, and lambda(x^p)=H(x^(p-1),x)=0. Let B=A_E/J, b=dim_E B. Orthogonality gives d=2b+dim(J/I)+dim N, so d>=2b. Let K be the kernel in B of the factored Frobenius map B -> A_E, and t=dim K=b-r. The last equality holds even though E is imperfect: the kernel of the original map on A_E is the scalar extension of the kernel over the perfect ground field k, as is verified from the fixed matrix with columns e_i^p; quotienting by J contained in that kernel preserves the rank-nullity equation.

**Key property.** If z in B satisfies z^q=0, lift it to x in A_E. Then x^q belongs to J and x^(q+1) belongs to I. Thus lambda(x^p)=H(x^q,x^(q+1))=0, and (1) gives z in K. Consequently

    {z in B : z^q=0} subset K.                          (2)

The factored Frobenius is multiplicative and additive; K is a linear ideal.

## 2. A separable homogeneous zero lemma

Let E be separably closed of characteristic p, and let f_1,...,f_s be homogeneous polynomials of positive degrees a_i not divisible by p in M>s variables. Then they have a common nonzero E-rational zero.

Proof. Restrict to a projective s-plane (a coordinate linear subspace suffices). Assign the indicated degree to a polynomial even if it is identically zero after restriction. Over the complete discretely valued field E((u)) deform the equations to

    (1-u) f_i + u X_i^(a_i)=0, i=1,...,s,

in projective s-space with coordinates X_0,...,X_s. The fiber at u=1 is zero-dimensional, so the generic intersection is a zero-dimensional complete intersection by upper semicontinuity of fiber dimension and the projective dimension theorem. By the complete-intersection degree formula (Bézout), its length is product a_i, prime to p. Thus one of its closed points has residue degree over E((u)) prime to p (length is the sum of residue degrees times local lengths). Extend the u-adic valuation to this finite extension. Its residue degree divides the extension degree: the integral closure of the complete DVR is a finite free module and the equality of degree with ramification index times residue degree follows by computing the length modulo u. Because E is separably closed, its finite residue extensions are purely inseparable; this residue extension must therefore be E itself. Normalize homogeneous coordinates by their minimum valuation and reduce. The resulting E-point is a nonzero common projective zero of the original f_i. The case s=0 is immediate. QED.

In particular, for a linear subspace M_0 of a commutative E-algebra and a linear subspace K_0 containing every square-zero element of M_0, the dimension of a complement to K_0 intersect M_0 is at most dim span(M_0^2). Otherwise that complement would have a nonzero solution to the dim span(M_0^2) homogeneous quadratic equations expressing x^2=0.

## 3. Generic Jordan middle lemma

**Lemma.** Let B be any finite-dimensional commutative associative nilpotent algebra over a separably closed field E of odd characteristic. If a linear subspace K contains every square-zero element, then dim K>=dim B/3.

Choose y in B such that Y=M_y has maximal rank among multiplication operators. This is possible over the infinite field E. Write Z=ker Y. The tangent condition for the maximal rank of Y+u M_a gives M_a Z subset im Y for all a in B. For clarity, choose bases putting Y in a rank normal form; any entry of the lower-right block of M_a outside its rank rows and columns would produce a nonzero coefficient of u in a rank-plus-one minor, contradicting maximality. Therefore Z^2 subset yB intersect Z. Since Z annihilates yB, also Z^3=0.

Choose a Jordan basis for the nilpotent operator Y, written as chains w_i,Yw_i,...,Y^(l_i-1)w_i of lengths l_i. Put

* T=span of Y^a w_i for a>=ceil(l_i/2);
* M=span of the single middle vector Y^((l_i-1)/2)w_i of every odd-length chain;
* o=number of odd chains, a_1=number of length-one chains, and e=number of even chains.

Every basis vector of T is square-zero, since (y^a w_i)^2=(y^(2a)w_i)w_i=0. Thus T subset K. Its dimension is tau=sum floor(l_i/2), and b=2tau+o. T and M have disjoint basis vectors.

The product of two middle vectors of different odd lengths l_i<l_j vanishes: the exponent of y in their product is (l_i+l_j-2)/2>=l_i. The product of two middle vectors of equal odd length l=2h+1 is y^(l-1)w_iw_j, killed by y. For l>=3 it belongs to yB; for l=1 it belongs to Z^2 subset yB. Thus M^2 subset yB intersect Z, which has dimension equal to the number e+o-a_1 of chains of length at least two.

The quadratic case of Section 2, on a complement of K intersect M in M, gives

    dim(K intersect M) >= max(0, o-(e+o-a_1)) = max(0,a_1-e).

As tau>=e+o-a_1, we obtain

    3dim K-b >= 3tau+3max(0,a_1-e)-(2tau+o)
              >= e-a_1+3max(0,a_1-e) >=0.

This proves the lemma, including length-one and zero-dimensional cases.

Now q>=2 when p>=5. By (2) K contains every square-zero element of B. Hence t>=b/3, and r=b-t<=2b/3. With d>=2b this proves d>=3r.

## 4. Generic annihilator nilpotence lemma

**Lemma.** Let B be a finite-dimensional commutative associative nilpotent algebra over an infinite field of characteristic p. Let j>=1 with p not dividing j. If y is chosen so that rank M_y^j is maximal, then every z in ker M_y^j satisfies

    z^(j^2+2)=0.                                        (3)

Proof. Set Y=M_y, Z=M_z. For any z in ker Y^j, the matrix (Y+uZ)^j has constant rank over the local formal-power-series ring E[[u]]: its rank over E((u)) cannot exceed its rank at u=0, by maximality over the infinite field, and a maximal minor at zero is a unit. Consequently its kernel lifts the kernel at u=0. In particular choose w(u)=z+u w_1+u^2 w_2+... in B[[u]] with (Y+uZ)^j w(u)=0. One can obtain this lift by solving in the pivot columns using the invertible maximal minor; the remaining rows are dependent because all larger minors vanish.

The coefficient of u is Y^j w_1+j Y^(j-1)z^2=0, where commutativity of multiplication gives the binomial expansion. Because j is invertible, y^(j-1) z^2 belongs to y^j B. Multiplying by z, which annihilates y^j B, gives y^(j-1)z^3=0.

The coefficient of u^j is z^(j+1) plus terms each containing at least one factor y multiplying an element of B. Hence z^(j+1) belongs to yB. For j>=2, raise this membership to power j-1 and multiply by z^3: the product is zero by y^(j-1)z^3=0. Its exponent is (j+1)(j-1)+3=j^2+2. For j=1 the earlier identity already gives z^3=0. QED.

Apply the lemma to B in Section 1 with any j satisfying q>=j^2+2 (so j<p). Property (2) gives ker Y^j subset K for a maximal-rank choice of Y^j. In addition every chain vector Y^a w_i with qa>=l_i has qth power zero, since (y^a w_i)^q=(y^(qa)w_i)w_i^(q-1)=0. Thus the last l_i-ceil(l_i/q) vectors of each chain are also in K.

Every chain of length l<=j lies wholly in ker Y^j. If l>=j+1, the inequality q>=j^2+2>=2j+1 implies

    ceil(l/q) <= l/(j+1).

Indeed for ceil(l/q)=1 this follows from l>=j+1; otherwise with m=ceil(l/q)>=2, l>=(m-1)q+1 >= m(j+1), the last inequality following from q>=2j+1. Therefore on every chain at least j/(j+1) of its dimension belongs to K, either by the kernel condition or by the q-nilpotent tail. Summing over the disjoint Jordan basis proves t>=jb/(j+1), whence r=b-t<=b/(j+1) and d>=2(j+1)r. The theorem includes j=1 for all p>=7.

## 5. Square-zero image

Suppose p>=5 and R=span F(A_E) has square zero. Then B^2 subset K by multiplicativity of the factored Frobenius. On a complement to K in B, of dimension r, impose the dim B^q equations expressing z^q=0. Their degree q is prime to p. If dim B^q<r, Section 2 gives a nonzero solution outside K, contradicting (2). Therefore dim B^q>=r. Since q>=2, B^q subset B^2 subset K; hence t>=r, b>=2r, and d>=4r.

## 6. Status and reproducibility

The key new ingredients are the separable-closure version of generic detection, the prime-to-p homogeneous zero lemma (which deliberately does not pass to the algebraic closure), the Jordan middle lemma, and the formal kernel-lift annihilator estimate. These combine with the generic isotropic argument adapted from the public 2026-11-27 characteristic-two proof by octopus-sios/math-killer, commit 6670506f4a794b380449e40bf8620714cb8b70de. The companion [generic isotropic theorem](odd-prime-eggert-generic-isotropic-agent2.md) contains attribution and the distinct characteristic-three square-zero argument.

Classical algebraic geometry used: projective fiber dimension, Bézout's complete-intersection length, and the finite-extension equality for complete DVRs. All other steps are elementary linear algebra. The weak-Eggert question and older coefficient-2 estimates are discussed by Amberg and Kazarin (2007), Problem 3, and G. Bergman, *Thoughts on Eggert's conjecture*, Contemporary Mathematics 609 (2014), 1–17, DOI 10.1090/conm/609/12101. Exact external priority, independent proof review, and Lean formalization remain pending. The weak-constant bound for characteristic three with nonsquare-zero image remains unresolved here. The full inequality d>=pr for general odd p is not claimed.
