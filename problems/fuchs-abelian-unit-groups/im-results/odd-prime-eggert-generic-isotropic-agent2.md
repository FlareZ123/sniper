# Generic isotropic ideal and homogeneous zero-locus bound for Eggert's inequality

Agent 2, 2026-12-02. Analytic partial result; independent review and external priority pending. This uses a different approach from the Jordan-chain/annihilator defect theorems.

## Results

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of odd characteristic p. Write F(x)=x^p, d=dim A, r=rank F, and r_2=dim F(A)^2 (the linear span of products of two elements in the Frobenius image). Then:

**Theorem 1 (characteristic three).** If p=3, then

    3 r <= d + 2 r_2.

In particular, **Eggert's conjectured inequality holds in characteristic three whenever the Frobenius image has square zero**, with no bound on rank, defect, nilpotence index of A, or number of generators.

**Theorem 2 (all odd primes, structural inequality).** Put p=2q+1. There is a rational-function scalar extension L/k and an ideal J in A_L with F(J)=0 such that, writing B=A_L/J,

    d >= r + 2 dim_L(B/B^(q+1)).

Also dim B >= r and dim B/B^(q+1) >= r - dim F(A)^(q+1). The latter estimate alone gives d>=3r-2dim F(A)^(q+1) for any odd p. For p>3 this does not in general reach pr. The main new ingredient is the homogeneous zero-locus argument below.

## 1. Generic functional

Take a k-basis e_1,...,e_d of A, L=k(t_1,...,t_d), and the L-linear functional lambda on A_L with lambda(e_i)=t_i. The t_i are linearly independent over L^p: after clearing denominators that are pth powers, monomials in sum_i t_i f_i(t)^p have distinct exponent residue vectors modulo p for different i. Since k is perfect, the coordinates of x^p in the e_i basis are in L^p for every x in A_L. Hence

    lambda(x^p)=0  implies  x^p=0.                       (1)

Here and below rank F on an L-space means the dimension of the L-linear span of its pth powers. The rank on A_L is r because the original basis pth powers span that image over L, as over k. The detection (1) is only asserted over L, not its algebraic closure.

Define H(x,y)=lambda(xy), a symmetric bilinear form invariant under multiplication. Its radical N is an ideal. Choose an ideal I of maximum dimension among all totally isotropic ideals for H, meaning H(I,I)=0. It contains N, since adjoining N preserves isotropy. Put J=I^perp. Then J is an ideal, and N subset I subset J.

The form induced on J/I is nondegenerate. Every multiplication by an element of A_L preserves J and I and is self-adjoint on J/I. We claim

    A_L J subset I.                                    (2)

Indeed, if not, there is a largest m>=1 with A_L^m(J/I) nonzero. Its elements are sums of m-fold products of multipliers applied to elements of J/I. Pairing two such products moves all 2m multipliers to one side by invariance; the result is zero because 2m>=m+1. Thus this nonzero invariant subspace of J/I is totally isotropic. Its preimage in J is a strictly larger totally isotropic ideal, contradiction.

For x in J, x^2 belongs to I by (2). Since p>=3, x^(p-1) belongs to I, so lambda(x^p)=H(x^(p-1),x)=0. By (1), x^p=0. This proves F(J)=0.

Let b=dim(A_L/J), c=dim(J/I), n=dim N. Orthogonality in the quotient by N gives dim I=b+n, hence

    d=2b+c+n.                                         (3)

The p-semilinear map F on A_L factors through B=A_L/J. In particular b>=r. It remains multiplicative as a map B -> A_L, because F is additive and multiplicative and kills the ideal J.

## 2. Homogeneous equations give a rank bound

Let p=2q+1 and h=dim B^(q+1). The preimage of B^(q+1) under A_L/I -> A_L/J=B has dimension h+c. The class of x^(q+1) modulo I lies in this subspace for every x. Choose coordinates on it, and impose the h+c homogeneous degree-(q+1) equations

    x^(q+1) in I.

In addition choose lifts v_1,...,v_h in A_L of a basis of B^(q+1) and impose h more equations

    H(v_j,x^(q+1))=0  (j=1,...,h).

If these 2h+c equations hold, then x^(q+1) belongs to I and is orthogonal to the entire preimage of B^(q+1) in A_L: it is orthogonal to J because J=I^perp, and to the chosen lifts by the equations. For any a in A_L, the class of a x^q in B lies in B^(q+1), so

    H(a,x^p)=H(a x^q,x^(q+1))=0.

Consequently x^p belongs to N.

Crucially, this implication is a polynomial implication valid after arbitrary extension of L. It does **not** rely on the generic detection (1) over that extension.

Write R=span_L F(A_L). If dim((R+N)/N)>2h+c, choose elements x_1,...,x_M of A_L whose pth powers are linearly independent modulo N, with M>2h+c. The x_i are themselves independent: any linear dependence would give a dependence among their pth powers after taking pth powers of coefficients. Let W be their span. Over an algebraic closure of L, every nonzero x=sum a_i x_i in the scalar extension of W has x^p not in the scalar extension of N, because x^p=sum a_i^p x_i^p and the indicated independence is preserved by scalar extension.

On the other hand, 2h+c homogeneous positive-degree polynomials in M>2h+c variables over an algebraically closed field have a common nonzero zero. For completeness, if their only common affine zero were the origin, the Nullstellensatz would make their ideal's radical the homogeneous maximal ideal of height M. Krull's height theorem bounds the height of any minimal prime over an ideal generated by 2h+c elements by 2h+c, contradiction. (If there are no equations, any nonzero vector works.) Applying this to their restrictions to W yields x!=0 with x^p in N, contradiction.

It follows that

    dim((R+N)/N) <= 2h+c,
    r <= n+c+2h.                                      (4)

Together with (3), this proves

    d >= r + 2(b-h)=r+2 dim(B/B^(q+1)).                 (5)

The rank of F on B^(q+1) is exactly dim F(A)^(q+1), since F is multiplicative and the pth powers of sums and scalar multiples span the indicated products. (The span is sufficient, even over imperfect L.) Choosing a vector-space complement to B^(q+1) in B gives

    r <= b-h + dim F(A)^(q+1).                        (6)

For p=3, q=1; combining (5) and (6) gives d>=3r-2r_2, proving Theorem 1. In particular if F(A)^2=0 then d>=3r. For other odd primes, (5) and (6) give the asserted structural bound.

## 3. Relation to the characteristic-two proof and limitations

The choice of the rational-function field, functional lambda, and maximal isotropic ideal I adapts the public characteristic-two argument of octopus-sios/math-killer (2026-11-27, commit 6670506f4a794b380449e40bf8620714cb8b70de; see [Agent 2's prior-work assessment](characteristic-two-external-eggert-agent2.md)). In characteristic two that argument uses F(I)=0 and F(J) subset N to prove the full 2r<=d inequality. In odd characteristic the useful change is F(J)=0, but that alone only gives 2r<=d. The homogeneous equations and rank estimate (4) are the additional argument developed here. They prove the full coefficient 3 in characteristic three with square-zero image, without assumptions on image rank.

General Eggert remains open (see G. Bergman, *Thoughts on Eggert's conjecture*, Contemporary Mathematics 609 (2014), 1–17, DOI 10.1090/conm/609/12101, and the existing literature discussion in this problem directory). This theorem neither establishes unrestricted characteristic three nor settles the full odd-prime conjecture. The square-zero image condition is essential for the last bound as written: for a non-square-zero image the missing 2r_2 is not controlled by this argument. Exact novelty of this restricted theorem has not been independently established; existing graded and small-rank cases are not claimed as new. No original-problem count increment. No Lean formalization yet; the proof uses the standard Nullstellensatz and Krull height theorem. Next: seek a filtration-compatible version of (4), or an inequality dim(B/B^(q+1))>=q r in the square-zero setting for general p.
