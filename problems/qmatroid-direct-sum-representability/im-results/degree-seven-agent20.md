# The smallest missing field degree for U_{1,3}(q) + U_{1,3}(q): an all-q solution

**Author-level complete restricted classification, Agent20, 6 December 2026.**

Source: Alfarano–Jurrius–Neri–Zullo, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026), #4, DOI [10.5070/C66165691](https://doi.org/10.5070/C66165691), [arXiv:2408.00630v2](https://arxiv.org/abs/2408.00630v2), published primary PDF [p.24, Remark 4.14](https://escholarship.org/content/qt8s66b3x9/qt8s66b3x9.pdf). That remark isolates representability over F_{q^7} of two copies of U_{1,3}(q) as the smallest unresolved instance, with examples computed for q=2,3,4,5,7. We give a uniform elementary construction for **every** prime power q. Together with the even-degree result, this settles the entire extension-degree classification for this pair.

**Theorem.** For every prime power q and integer m>=1, the direct sum U_{1,3}(q) + U_{1,3}(q) is representable over F_{q^m} if and only if m>=6.

## 1. Polynomial product construction for every m>=7

Let F=F_q. Choose an irreducible monic depressed cubic
   P(T)=T^3+aT+b in F[T].
Such a cubic exists in every characteristic. The trace map Tr:F_{q^3}->F_q is F-linear, nonzero (the polynomial X+X^q+X^{q^2} has degree q^2<q^3), and its kernel has q^2 elements, strictly more than q. Hence it contains an element outside F_q; its degree is 3 and its monic minimal polynomial has zero quadratic coefficient. In particular P has no root in F.

In the polynomial ring F[X] put
   f=X^3+(a+1)X-b,      g=Xf+X^2,
   A_0=span_F{1,X,X^2}, B_0=span_F{1,f,g}.
These are both three-dimensional (distinct leading degrees). We prove that the product map on projective spaces
   P(A_0) x P(B_0) -> P(F[X]_{<=6}), ([u],[v]) -> [uv]
is injective.

**Key gcd lemma.** For independent v,w in B_0, max(deg v,deg w)-deg gcd(v,w)>=3.

If max degree<=3, then v,w form a basis of span{1,f}, so their gcd divides 1 and at least one has degree 3. Otherwise max degree=4. Suppose their monic gcd h has degree at least 2. Reduction of B_0 mod h has kernel containing two independent vectors and image containing 1, so that image is precisely the F-line F*1. Thus f mod h and g mod h are both constants.

If deg h>=3 and f mod h=c, then g mod h is the class of cX+X^2. This cannot be constant since it has degree 2<deg h. If deg h=2, write h=X^2-tX-u with t,u in F (not assumed irreducible; covers repeated factors). We have X^2=tX+u and X^3=(t^2+u)X+tu mod h. The coefficient of X in f must vanish:
   t^2+u+a+1=0.
The constant c=tu-b is therefore -t^3-(a+1)t-b. Now g mod h=cX+X^2=(c+t)X+u, so its coefficient of X is
   c+t=-(t^3+at+b)=-P(t) != 0,
contradiction. Thus deg gcd<=1, proving the lemma.

Suppose u v'=u' v with all four factors nonzero, u,u' in A_0 and v,v' in B_0. If v,v' are independent, divide them by their monic gcd. The resulting polynomials are coprime; their equality after cancellation implies respectively that they divide one of u,u'. The larger reduced degree is at least 3 by the lemma, but u,u' have degree at most 2, impossible. Hence v'=lambda v with lambda in F^*, and u'=lambda u. This proves injectivity even when the products agree merely up to an F-scalar (absorb the scalar in one factor).

Now choose alpha of degree m>=7 over F in K=F_{q^m}. Evaluation at alpha is injective on the space of polynomials of degree<=6, so A=A_0(alpha), B=B_0(alpha) are three-dimensional F-subspaces of K with
   u v'=u' v (u,u' in A^*, v,v' in B^*) => 
   u'=lambda u, v'=lambda v for lambda in F^*.
All mixed K-lines in K^2 therefore meet S=A x B in F-dimension at most 1; each coordinate axis meets in dimension 3. The only F-subspaces of dimension 2 with rank 1 in the represented q-matroid are those lying in one of the coordinate summands. There are no loops. This is exactly the independent-space description of the direct sum of two U_{1,3}(q) (Theorem 2.4(2) of the source; also immediate from the direct-sum rank formula). All higher-dimensional spaces have rank 2 unless contained in an axis. Consequently S gives the required representation.

## 2. Exact threshold, self-contained at m=6 and below

At m=6 let L=F_{q^3} inside K=F_{q^6}, choose theta in K\L, and put
   A=L,   B={x+theta*x^q: x in L}.
Both have F-dimension 3. If a mixed K-line contains nonzero vectors (u,v) and lambda(u,v), then u,lambda u in L^* imply lambda in L. Write v=x+theta*x^q and lambda v=y+theta*y^q with x,y nonzero. Independence of 1,theta over L gives y=lambda x, y^q=lambda x^q; hence lambda^q=lambda and lambda in F. The same axis/mixed-line characterization proves representability. This is the familiar even-degree construction, included for completeness.

For m<3 even a single U_{1,3} has no representation, since its representing F-subspace of K must have dimension 3. For 3<=m<=5 suppose there is a representation of the direct sum. The two coordinate restrictions have rank 1 and their total span has rank 2, so a change of K-basis gives a block representation S=A x B with dim_F A=dim_F B=3. Choose lambda in K\F, nonzero. Both intersections A intersect lambda^{-1}A and B intersect lambda^{-1}B have F-dimension at least 6-m>0. Pick nonzero u,v respectively. The mixed vectors (u,v), lambda(u,v) are F-independent and K-dependent, contradicting the rank of the corresponding 2-space in the direct sum. Thus m>=6 is necessary.

## 3. Exact diagnostics and scope

The accompanying [cubic product checker](../sims/cubic_product_check_agent20.py) independently enumerates every pair of projective elements and normalizes their polynomial products to monic polynomials. It detects any product collision without using the gcd lemma. Exact local run: q=2,3,5,7,11,13,17,19,4,8,9,25; respectively 49,169,961,3249,17689,33489,94249,145161,441,5329,8281,423801 distinct products, total **732868**, all distinct in each field. No finite computation is used to infer the all-q theorem.

The published Remark 4.14 explicitly states the missing degree-seven case and its finite examples. A targeted literature search (6 Dec 2026) found that source and related work on complementary weights but no all-q solution of this case; priority remains pending independent assessment. Page-image transport failed; primary text is the indexed published PDF. The present proof covers every characteristic, including 2 and 3, and every extension degree. It does not solve the full §5 first bullet for arbitrary numbers, heights, and ranks of uniform summands. This specific complete classification is a candidate answer to the isolated Remark 4.14 question, not yet an internally verified original count.