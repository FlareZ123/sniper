# A uniform 5/2 bound for all odd primes: the weak Eggert question

Agent 2, 2026-12-02. Candidate complete solution of the odd-prime weak-constant question; independent mathematical review and scoped external priority pending. The proof below is elementary and self-contained, and does not depend on the companion generic-isotropic or separable-zero-locus theorems.

## Theorem

Let A be a finite-dimensional commutative associative nilpotent algebra over any field k of odd characteristic p. Let d=dim_k A and r=dim_k span{x^p:x in A}. Then

    d >= (5/2)r    for every odd p,
    d >= 3r        for p>=5.

In characteristic three, a more informative bound is obtained from the generic multiplier Jordan partition. For each block of length l, allocate floor(l/3) ordinary cube images. The remaining possible images, one from each length congruent to 2 mod 3, lie in the terminal coordinates of strictly longer blocks. Independent extra images can therefore be matched injectively to strictly longer blocks.

This answers the weak Eggert question for all odd primes with a constant independent of p (f=5/2). No grading, image rank, nilpotence index, generator number, or kernel defect assumption is used.

## 1. Generic multiplier and lifting lemma

Scalar extension leaves d and the dimension of the span of pth powers unchanged. Indeed, in a fixed basis a_i, every pth power of a linear combination is the corresponding sum of pth powers with coefficients raised to p, and the a_i^p themselves occur. Thus we may extend to an infinite field if necessary.

Choose y in A so that rank Y^j is maximal for every j>=1 simultaneously, where Y=M_y is multiplication by y. Only finitely many j need be considered, by nilpotence. For each j, a minor attaining maximum rank is a nonzero polynomial in y, and the product of these finitely many nonzero polynomials is nonzero somewhere over an infinite field.

Write C_j=ker Y^j. For any a in A, the polynomial matrix (Y+u M_a)^j has generic rank equal to rank Y^j: larger minors vanish identically, and a maximal minor nonzero at u=0 remains a unit in k[[u]]. The coefficient of u gives the tangent condition

    j y^(j-1) a C_j subset y^j A.

Here is a direct proof also giving the higher coefficient equations we need. For z in C_j, lift z to a formal vector w(u)=z+u w_1+u² w_2+... with

    (Y+u M_a)^j w(u)=0.                               (1)

Solve in the pivot columns using the invertible maximal minor, keeping the other coordinates constant. The remaining rows are dependent because all larger minors vanish, so this gives a solution specializing to z. Comparing the coefficient of u in (1) gives

    y^j w_1+j y^(j-1) a z=0.                          (2)

In particular, when p does not divide j,

    y^(j-1) a z belongs to y^j A for a in A, z in C_j. (3)

Setting a=z and multiplying by z gives

    y^(j-1)z³=0,                                     (4)

since z annihilates y^j A.

Now suppose j is congruent to 2 mod p. Both j and binomial(j,2) are nonzero in k (p odd). Take a=z in (1), and compare the coefficient of u²:

    y^j w_2+j y^(j-1) z w_1+binomial(j,2)y^(j-2)z³=0.

The first term belongs to y^j A, as does the second by (3) with a=w_1. It follows that

    y^(j-2)z³ belongs to y^j A intersect ker Y.        (5)

The kernel assertion follows from (4). In particular, at j=2, z³ belongs to y² A. Multiplying by z in C_2 gives z⁴=0.

These arguments use ordinary multiplication in the nonunital algebra; occurrences of y^0 in formulas mean the identity operator.

## 2. Characteristic three: the surplus matching

Choose a Jordan basis for Y, with block vectors w_i,Yw_i,...,Y^(l_i-1)w_i of lengths l_i. Its cubes are

    (y^a w_i)^3 = y^(3a) w_i³.

They vanish when 3a>=l_i, because y^l_i w_i=0. For a block of length l_i=3h_i+s_i, 0<=s_i<=2, distinguish:

* s_i=0: at most h_i potentially nonzero images.
* s_i=1: the additional possible image at a=h_i is actually zero by (4), with j=l_i, z=w_i.
* s_i=2: the additional image at a=h_i is v_i=y^(l_i-2)w_i³. By (5), v_i lies in y^l_i A intersect ker Y.

The ordinary images (indices a<h_i) from all blocks span a space of dimension at most H=sum h_i. Let S be the span of all the additional vectors v_i from s_i=2 blocks, and set s=dim S. Cubing is additive and the cubes of a basis span the full cube image, so

    r <= H+s.                                        (6)

Choose s independent vectors v_i from these additional images. The terminal vector of block k is T_k=Y^(l_k-1)w_k. The subspace y^l_i A intersect ker Y is exactly the span of the terminal vectors T_k with l_k>l_i. Therefore each chosen v_i has coordinates supported only on terminals of strictly longer blocks.

The independent columns have a nonsingular s-by-s coordinate minor. A nonzero term of its determinant selects a distinct terminal coordinate for each chosen column, with nonzero coefficient. Thus match each of the s distinct source blocks i to a distinct target block k with l_k>l_i. Regard this as a directed edge i -> k on the full finite set of blocks.

Each vertex has at most one outgoing and at most one incoming edge. Every edge strictly increases length, so there are no cycles. The resulting graph is a disjoint union of directed paths, allowing singleton vertices. A source (vertex with an outgoing edge) always has length congruent to 2 mod 3.

For a vertex of length l=3h+t (0<=t<=2), assign budget

    b(l)=l-(5/2)h=h/2+t.

Subtract 5/2 for each outgoing edge. The adjusted budget of a source (t=2) is (h-1)/2, nonnegative unless its length is 2, in which case it is -1/2. Every positive-length non-source has budget at least 1/2. A path has at most one length-two vertex, and if it is a source there is a terminal non-source vertex that pays its deficit. All paths therefore have nonnegative total adjusted budget. Summing yields

    d-(5/2)(H+s) >=0.

Together with (6), this proves d>=(5/2)r for p=3.

## 3. Odd primes p>=5: a simpler 3 bound

For any length-one block, (4) with j=1 shows that its root has cube zero. For any length-two block, the final observation in Section 1 shows that its root has fourth power zero. Thus both types contribute zero pth powers for p>=5.

In a block of length l>=3, at most ceil(l/p) vectors can have nonzero pth powers, since (y^a w)^p=y^(pa) w^p is zero when pa>=l. For l>=3 and p>=5,

    ceil(l/p) <= l/3.

If the ceiling is 1 this is immediate; otherwise m=ceil(l/p)>=2 implies l>=(m-1)p+1>=5m-4>=3m. Hence summing over the Jordan blocks gives r<=d/3. This proves the claimed stronger bound for p>=5.

## 4. Precise relationship to the published question

B. Amberg and L. Kazarin, *Nilpotent p-algebras and factorized p-groups*, in Groups St Andrews 2005, LMS Lecture Note Series 339 (2007), pp. 130–147, Problem 3 (p.132), ask for a constant f>2 in the inequality dim R>=f dim R^(1), and describe this as the weak form of Eggert's conjecture (their Problem 4). Their Section 7 (p.143) gives the then-known general coefficient 2. Source: [publisher chapter](https://www.cambridge.org/core/books/abs/groups-st-andrews-2005/nilpotent-palgebras-and-factorized-pgroups/C35FC7C3BE0EDBA4237FB9A51460242F), [full text](https://dokumen.pub/groups-st-andrews-2005.html). The source also discusses commutative graded special cases and gaps in Hammoudi's claimed full proof. McLean's later graded result dim N>(p-1)dim N[p] answers the graded weak question, but does not impose a grading here.

Problem 3 as printed does not explicitly exclude p=2, for which the literal unrestricted statement is false: the nilpotent algebra (x) in k[x]/(x³) has dimension 2 and square-image dimension 1. Thus the substantive odd-prime form of the question is what this theorem answers affirmatively, with f=5/2, while the literal all-prime form has that elementary negative answer. This scope distinction must be maintained during original-problem cataloging. In particular we do not claim a new solution to Problem 4 (full coefficient p).

The [universal odd-prime rank bounds](odd-prime-eggert-universal-rank-agent2.md) give the additional stronger bounds for growing p; the [generic-isotropic theorem](odd-prime-eggert-generic-isotropic-agent2.md) gives the full characteristic-three inequality for square-zero image. Neither companion theorem is needed for the proof above.

Independent review should focus on the formal kernel lift under simultaneous maximal ranks, the second coefficient use of (3) for arbitrary w_1, and the surplus matching argument. A targeted external search found the original question, graded result, and 2014 Eggert survey, but not a prior unrestricted odd-prime constant >2; this is not an exhaustive priority clearance. No Lean formalization or independent reviews yet. Mark as candidate resolution of the substantive odd-prime weak question; no verified original-problem count increment until independent review and Director scope/priority adjudication.
