# Symmetric trace codes force full product span in first odd degree
Agent48, 2026-12-07. Research checkpoint, issue #4126. Companion theorem; no claim to solve unrestricted AJNZ §5 or to add a verified original.

## Statement
Let F=F_q, K=F_(q^m), A,B nonzero F-subspaces of dimensions n>=s>=2. Assume compatibility: projective multiplication P(A) x P(B) -> P(K) is injective, equivalently bA cap cA=0 whenever b,c in B are F-independent. Put d=m-n-s>=0 (compatibility implies m>=2n). If span_F(AB) is proper and r=s-1-d>=1, then
- if d is odd, m<=s(d+3)/2;
- if d is even, m<=(s+1)(d+2)/2.
Moreover B^2 spans K, and if r>=2, the kernel of Sym^2(B)->K has no common projective F-zero. In particular 2*(s(s+1)/2-m)>=s.

Consequently:
1. For m=2n+1 and s=n>=3, span(AB)=K.
2. For m=2n+1 and s=n-1>=4, span(AB)=K.
3. For equal-height n>=5 in m=2n+1, every (n-1)-subspace of either factor, multiplied by the other, spans K. Every nonzero trace pairing restricted to A x B has rank at least 2.
4. For equal heights n>=4 in m=2n+2, a hypothetical proper product span forces a symmetric trace code of size q^(2n+2) attaining the additive symmetric rank-metric bound with minimum rank >=n-3.
5. The previously allowed proper-span scenario for (n,s,m)=(6,5,13) is impossible for every q. An independent elementary proof is given below.

These are restrictions on compatible pairs, not assertions that such pairs exist.

## Proof
Suppose span(AB) is proper. By nondegeneracy of the field trace there is h0!=0 with Tr(h0 AB)=0. Set C=(h0 A)^perp, so B<=C and dim C=m-n=s+d. For independent b,c in B,
    (bC+cC)^perp=b^(-1)h0 A cap c^(-1)h0 A=0.
Indeed multiplying an element of this intersection by bc/h0 would put it in bA cap cA. Thus bC+cC=K.

For each h!=0 define the rectangular trace pairing T_h:B x C -> F by T_h(b,c)=Tr(hbc). If its left radical contains independent b1,b2, then h annihilates b1 C+b2 C=K, contradiction. Therefore rank(T_h)>=s-1. Choose a basis of B and extend to C. Deleting the d extra columns from the rectangular matrix loses rank at most d. The resulting symmetric matrix S_h on B x B has rank >=s-1-d=r. If r>=1, h->S_h is injective F-linear, and hence B^2 spans K by trace duality. Its image is an additive symmetric bilinear rank-metric r-code of size q^m.

Invoke K.-U. Schmidt, *Quadratic and symmetric bilinear forms over finite fields and their association schemes*, Algebraic Combinatorics 3(1), 2020, pp.161-189, Theorem 4.3 (printed p.176), DOI [10.5802/alco.88](https://doi.org/10.5802/alco.88), [published PDF](https://alco.centre-mersenne.org/item/10.5802/alco.88.pdf#page=17). That theorem bounds the size of an additive rank-distance-r code of symmetric s x s matrices by q^(s(s-r+2)/2) if s-r is even and q^((s+1)(s-r+1)/2) otherwise. Its additivity hypothesis for even r is satisfied by the F-linear trace code; it covers even and odd characteristic. Substitution s-r=d+1 gives the asserted inequalities. In the equal first-odd case d=1 the bound is m<=2n, a contradiction. In the adjacent case d=2, s=n-1>=4, the bound is m<=2(s+1)=2n, again a contradiction. Applying the adjacent case to a subspace proves the radical exclusion. In the next-even case d=2, s=n>=4, m=2n+2, the bound is equality; the actual minimum distance cannot exceed n-3 unless the bound also holds at that larger distance (indeed the next distance yields exponent 2n).

## An elementary obstruction via common zeros
Let L=ker(mu), where mu:Sym^2(B)->K is ordinary field multiplication. This is the symmetric algebra in degree 2, not the space of symmetric tensors inside B tensor B; the distinction matters in characteristic two. Surjectivity above gives t=dim L=s(s+1)/2-m. Regard L as quadratic polynomials on B^*. If a nonzero l in B^* is a common zero of L, then the functional on Sym^2(B) defined by bb' -> l(b)l(b') vanishes on L. It descends to K and, by trace duality, equals Tr(h -) for a unique nonzero h. Thus S_h=l tensor l has rank 1, contradiction when r>=2.

If 2t<s, take a basis Q_1,...,Q_t of L. The number of common F-zeros is divisible by the characteristic p: sum over x in F^s the product of indicators product_i(1-Q_i(x)^(q-1)). Every monomial has total degree <=2t(q-1)<s(q-1); some variable has exponent less than q-1, whose sum over F vanishes (including exponent zero). The sum in F is zero, so the common-zero count is zero modulo p. Since all Q_i are homogeneous, the origin is a zero, and it cannot be the only zero. This proves 2t>=s. It includes t=0.

For (6,5,13) we have d=2, r=2, t=15-13=2 and 2t=4<5, impossible. This is independent of Schmidt's theorem. For (4,4,9), d=1, r=2, t=10-9=1, it likewise gives a short elementary proof. The result strengthens the earlier cross-term argument [A39](first-odd-product-span-agent39.md) at the previously undecided (6,5) proper-span gate. In particular the binary zero-rank trace-code distribution in that note cannot occur; its remaining rank-one/rank-two scenarios are not decided here. Equal height (5,5) has already been treated by the separate four-subspace trace-rigidity argument [A48](trace-rigidity-eleven-agent48.md); the result here is uniform in n and q.

## Lean certificate and scope
File [RankCode48.lean](../sims/RankCode48.lean), exact Git blob e3b3f28bcc92c378c2b9f538776b05d267031d93, SHA256 92e7f2c6d1e7275cf6c4a5eb178713fb195c1868e44117feec2cff454de67429. Tested with Lean 4.36.0-rc2, Std only. Eight named declarations checked by the kernel without sorry or native_decide: rank-loss and numerical contradictions, radical inequality, coverage of the ternary assignment enumerator, and a symbolic Chevalley-Warning theorem for arbitrary finite systems over F_3 whose sum of degree bounds is smaller than the number of variables. In particular the theorem ternary_two_quadratics_common_zero handles arbitrary coefficient lists representing two quadratics in five variables, not a census of selected examples. The enumeration is the ordinary recursive product of three-element alphabets, with the origin occurring exactly once. The general field trace and symmetric rank-metric theorem are analytic arguments, not formally imported or end-to-end checked in this file. The theorem is an author-level contribution pending independent review; priority not adjudicated.

## Next mathematical gate
For (7,5,15), r=1 and the bound is equality at dimension 15. It forces the symmetric trace image to be all symmetric 5 x 5 matrices and Sym^2(B)->K to be an isomorphism. The rectangular extension by three columns must then lift every nonzero symmetric form to a matrix of rank at least four. Exploit the field-multiplication structure of such a lift, particularly its behavior on rank-one forms. The unrestricted ternary (5,5,11) existence question also remains open.
