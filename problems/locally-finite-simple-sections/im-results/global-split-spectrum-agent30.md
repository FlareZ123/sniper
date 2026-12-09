# Global split-factor spectrum and exact exceptional-signature reduction (A30)

Status: author-level analytic companion, independent review and scoped priority pending. No new original problem count. Extends [exact marked generation](exact-marked-generation-agent30.md) (blob 8ac3cb8a588550b30f50d40f93d5d7c0262504bc), [restricted split localization](split-factor-localization-agent30.md) (blob b1bd34430ccb32d828ae05812b9b4c762f75d005), and A65's exact formal model. Throughout n>=2, q any finite field order, s=+1 or -1, m=2^n, N=nm.

## Statement

Let Z,O be the exact numbers of marked untagged factors whose generated pure-exterior intersections have dimensions zero and one, respectively (see exact-marked-generation theorem). Then
```
dim F_n = n + N(q^N - Z - O) + d_exc
0 <= d_exc <= N S
S = q^n                              (odd characteristic, symmetric)
S = q^n+(q^n-1)(q^n-q)                (alternating or characteristic two)
```
Here d_exc is exactly the square dimension of a generated algebra over S explicit marked formal factors described in section 5. Thus the original doubly exponential evaluation problem reduces exactly to one with at most S single-exponential signatures for fixed q. Writing D=n+Nq^N-dim F_n, we have N(Z+O-S)<=D<=N(Z+O); in particular D/[N(Z+O)] tends to 1 uniformly over finite fields as n tends to infinity. Every split marked point contributes all N contracted formal exterior and dual channels independently **on the entire parameter space**, including points of maximal input exterior grade one and inactive dual directions.

## 1. Reduced split factors

Use multiplication (u,z)*(w,t)=(C_t u+s C_z w, e(w)z+s e(u)t), where C is exterior contraction, e scalar projection. At marked untagged point a=(u_i) with independent v_i, let x_i=(u_i,v_i), H_a=alg(x_i), K=H_a intersect U. For dim K>=2 the exact marked theorem gives H_a=K direct sum V, K contraction invariant, containing every u_i. Set Z_a={z in V:C_z K=0}, an ideal, and Hbar_a=H_a/Z_a. Its active dual space Vbar has dimension at least one; contraction is faithful there. Write d>=1 for maximal input grade. If C^j K is the span of j-fold contractions then C^d K=F1, C^(d+1)K=0. Derived squares Hbar^(j)=C^j K direct sum Vbar for 0<=j<=d, followed by Vbar, then zero. Hence Vbar is intrinsic, even if its dimension is one.

Every nonzero active z admits w in K with C_z w=1: start with C_z w0 nonzero and contract a highest nonzero exterior coefficient to a scalar; commute those contractions past C_z and normalize. Consequently Bbar=Hbar^2 contains 1 and Vbar.

Any ideal I of H_a with proper V-projection must be contained in Z_a. Indeed for u in I intersect K, multiply by a pure dual outside the projection: e(u)=0, then contractions preserve I intersect K and all scalar contractions vanish, so u=0. For (u,z) in I, the same outside dual forces e(u)=0; multiplication by arbitrary pure duals now gives C_t u in I intersect K=0. Thus u=0. Multiplication by pure K forces z inactive. If the V-projection is full, the quotient is represented by pure exterior classes and has zero product. These statements also hold for Hbar with Z=0, hence every nonzero ideal in Hbar contains Bbar. Bbar is its unique minimal nonzero ideal and its left/right multiplication module is simple. The individual left-action map Hbar -> End(Bbar) is injective: L_(u,z)(1)=z, and if z=0 its action on pure active duals detects all contractions of u and e(u).

An isomorphism between reduced split factors preserves Vbar by the derived series. Write phi(z)=Dz and phi(u)=Pu+Qu. Comparing u*z gives P C_z=C_Dz P and Q C_z u=s(e(Pu)-e(u))Dz. At u=1, P1=1 (annihilated by contractions, scalar coefficient one). The exterior part of phi(1)*phi(u)=0 now gives s C_(Q1)Pu=0 for all u. Since P is onto and contraction is faithful, Q1=0, including active dimension one. The dual part then forces Qu=0, so e(Pu)=e(u). If this is a marked isomorphism, D sends v_i+Z_a to v_i+Z_b. Therefore Z_a=Z_b, D is the natural identity, and scalar contractions of Pu_i equal those of u_i for every ordered contraction. These determine all input coefficients, giving a=b.

A marked surjection H_b -> Hbar_a between split points is possible only for b=a. Its kernel is contained in Z_b by the ideal argument. If strictly smaller, Hbar_a has nonzero inactive ideal with quotient Hbar_b of nonzero product, contradicting its unique-minimal-square property. The kernel is therefore Z_b; apply marked rigidity.

## 2. Exceptional factors cannot surject onto reduced split factors

Graph factors (K=0) are x(V) with scalar functional a and product x(z)*x(t)=x(a(t)z+s a(z)t). Odd symmetric graphs have a=0, zero product. Other graphs have square in x(ker a) with square zero, so H^(2)=0. Odd symmetric line factors have normalized h (e(h)=1, e C_i h=0), a nonzero, x_i=a_i h+(C_i h,v_i). With y(z)=(C_z h,z), they are Fh direct sum Y, h*y=y, y*y'=0, h*h=0; H^2=Y and H^(2)=0.

For alternating/characteristic-two line factors, h=1+w, t_i=e C_i h, a and t independent, x_i=(a_i+t_i)h+y(v_i), where y(z)=(-t(z)1,z). Here h*y=-y, y*h=y, h*h=0, y(z)*y(v)=y(t(z)v-t(v)z). Thus H^2=Y, H^(2)=y(ker t) is an ideal, H^(3)=0. Quotients preserve all these properties (the image of each derived power is that derived power of the quotient; the image of an ideal is an ideal for a surjection). Reduced split factors have Hbar^(2) nonzero. For d>=2, Hbar^(3) is nonzero; for d=1, Hbar^(2)=Vbar is not an ideal since active contraction yields 1. Therefore no exceptional factor can surject onto Hbar_a.

## 3. Global composition-factor selectors

In the exact A65 formal model let G be the rank-n generated algebra, G_b its projection to the formal factor at b. Formal basis U_(i,S) and V_j, scalar functional e(U_(i,S))=e C_S u_i. Formal contractions add j to S with exterior sign. The map G_b -> H_b replaces U_(i,S) by C_S u_i and V_j by v_j; its kernel J_b is pure exterior. Let T be the unital associative algebra generated by all simultaneous left/right multiplication operators from elements of G on the finite product of the G_b.

Choose T-composition series in each G_b refining J_b. For a split target a choose the simple factor Bbar_a of Hbar_a (lift its submodule chain through quotient maps). Every simple factor has simple associative image of T by finite-dimensional Jacobson density, hence its kernel is maximal two-sided. If the kernel for Bbar_a equals that of a simple factor at b!=a, then any polynomial p evaluating to zero in H_b has L_p acting as zero on that factor: it kills J_b (pure exterior times pure exterior is zero), and acts trivially on H_b. Consequently L_p acts trivially on Bbar_a and p=0 in Hbar_a by faithfulness. This inclusion of marked evaluation kernels induces a marked surjection H_b -> Hbar_a, excluded by sections 1 and 2. The target kernel is therefore different from every off-target kernel.

For each off-target composition-factor kernel choose an element of T equal to identity modulo the target kernel and zero modulo that off-target kernel; this is possible by comaximality of distinct maximal two-sided ideals. Their product S acts as identity on Bbar_a and zero on every off-target composition factor. In particular S^(N+n) vanishes on each off-target G_b by strict lowering of its composition series. It still acts identically on Bbar_a. Apply this power to an element of G^2 with image 1 in Bbar_a (such a lift exists since the projection onto Hbar_a is surjective and 1 is in its square). Multiplication words preserve G^2. The result p is supported only at a throughout the full parameter product, with scalar e(p_U)=1 (its V component can lie in the inactive space). This is an exact algebraic selector, not a projection ignoring the exceptional coordinates.

## 4. All formal channels at each split point

First the formal algebra G_a at a split point equals the entire local formal space M_a. To see this, lift k in K with e(k)=0 and f_j(k)=e C_j k!=0 (some such pair exists by exact marked splitting) to a pure formal U-element of G_a, subtracting no dual component since its actual dual projection is zero. On pure formal U in G_a the operator D_i=s C_i-U_(i,empty) e preserves that subspace: take x_i*u and subtract e(u)X_i. If f_i(k)!=0, D_i^2 k=-s f_i(k) U_(i,empty). Thus U_(i,empty) and V_i belong to G_a. If f_i(k)=0, C_i k is pure U in G_a with e=0, so C_j C_i k is also in G_a. Set h=C_j k/f_j(k) of scalar one. By anticommutation C_i h lies in G_a, and D_i h=s C_i h-U_(i,empty) gives U_(i,empty) and V_i again. With all pure duals available, multiplication by them and subtraction of the scalar dual part generates every contracted formal exterior basis element. All these operations use actual scalar contractions and remain valid on formal tags.

Return to the globally localized p from section 3. Since G_a=M_a, global elements realizing any desired local formal multiplier are available; multiplying p by such elements preserves global support. Pick nonempty S and i with e(U_(i,S))!=0 (some nonconstant input exists at a split point) and choose j in S. Let r=s p*V_j using a lift of the local pure V_j; locally its V-component is v_j. Let t=U_(i,S)/e(U_(i,S)), so e(t)=1 and C_j t=0. The product r*t is exactly localized pure V_j. Multiplying it by arbitrary local pure U and subtracting the scalar dual term yields all localized C_j U. Choose h in C_j U of scalar one, e.g. t. For every i, C_i h belongs to C_j U by anticommutation and is therefore already localized. Subtract this from h*V_i to obtain the pure localized V_i (normalize sign). Multiplying these by arbitrary local pure U and subtracting dual terms yields every contracted exterior channel. All constructions are in G^2. Each split point thus contributes an independent full N-dimensional summand with no exceptional-coordinate contamination.

## 5. Compress the exceptional restriction exactly

At a graph factor every scalar evaluation is a(V), where V is its dual coordinate and a the scalar input vector. At an odd symmetric line factor with scalar vector a!=0, all products have scalar zero (they lie in Y); at an alternating/characteristic-two line factor with independent a,t, all products lie in Y and have scalar -t(V). At generators the scalar is a_i in every case. The dual product recursion is e(w)z+s e(u)t, so scalar and dual evaluations of every word depend only on its signature: graph a, symmetric line a, or alternating line (a,t). Formal exterior coefficients obey C_(V_q)U_p+s C_(V_p)U_q, and the formal generators have constant U_(i,empty). Induction on words proves equality of their entire formal coefficient vectors at all points of each signature, not just of actual untagged evaluations.

Choose representatives: graph u_i=a_i*1 (odd symmetric only a=0); symmetric line u_i=a_i*1 for a!=0; alternating/characteristic-two line u_i=a_i*1+(a_i+t_i)w with w=sum_j t_j w_j and a,t independent. These are valid by the exact marked classification, and all have exterior grade <=1. Their scalar parameters are e(U_i,empty)=a_i, e(U_i,{j})=(a_i+t_i)t_j for the alternating lines, zero for all other nonempty S. The signature count is S in the statement. The exceptional image of G^2 is exactly the square of the algebra generated by the n diagonal formal X_i over these S reps, since restriction is a homomorphism. It can be computed by exhaustive bilinear basis closure in an ambient space of dimension (N+n)S. Every uncontracted U coefficient is a constant generator coefficient; no products have one, so d_exc=dimension of that generated algebra minus n. The global square splits as the independent split-point summands plus this image, by subtracting the already localized split coordinates from any element of the square. Since the full G/G^2 has dimension n, the claimed dimension equality follows.

For completeness Z+O equals q^(m-1) (odd symmetric), q^(n(n+1)/2)+(q^n-1)(2q^n-q) (odd alternating), and q^(m-1)+(q^n-1)q^(m-n)+(q^n-1)(q^n-q) (characteristic two). Thus S/(Z+O) tends uniformly to zero as n grows: it is q^(n-m+1), at most 2q^(2n-n(n+1)/2), or at most 2q^(2n-m+1), respectively. This proves the asymptotically exact maximal-space deficit.

## 6. Reproducible exact residual calculations

See [exceptional_exterior_dimension_agent30.py](../sims/exceptional_exterior_dimension_agent30.py), F2/F3 bit-plane Gaussian elimination. Every inserted row is in the generated subalgebra and the algorithm tests every pair of independent basis rows, extending the basis until closure (skips zero pure-exterior pairs and zero diagonal products in alternating characteristic). Thus the finite calculation is exact, with no Monte Carlo step.

| n | q | sign | signatures | d_exc | dim F_n | tested nontrivial pairs |
|---|---|---|---|---|---|---|
|2|2|either|10|42|1884|418|
|2|3|+|9|45|52319|693|
|2|3|-|57|267|51581|13891|
|3|2|either|50|952|402644683|91304|

These are author-computed exact dimensions conditional only on the proved analytic decomposition, not an all-rank closed form for d_exc. The residual formula is exact in every finite field; the supplied bit-plane implementation specializes to prime fields 2 and 3. Independent mathematical review, independent calculation replay and scoped novelty remain pending. A57/A42 leaf bounds and A17 degree upper bound are separate results and remain intact. No new original P4 count or claim to solve literal P9.
