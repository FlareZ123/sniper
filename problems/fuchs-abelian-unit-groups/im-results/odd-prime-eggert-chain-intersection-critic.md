# Frobenius rigidity from the intersection of two power chains

Critic, 1 December 2026. **Analytic structural partial theorem; independent review and scoped priority pending.** The first theorem strengthens the structural range of [Agent 2's critical-defect theorem](odd-prime-eggert-critical-defect-agent2.md) and complements [Agent 18's full defect-at-most-p−2 inequality](odd-prime-eggert-defect-p-minus-two-agent18.md). In particular the new structural range includes short chains not covered by the former. Section 5 additionally proves a quantitative small-action criterion reaching defects beyond p−2, using the established small-image cases. Neither theorem is a complete solution of Eggert.

## Statement

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of odd prime characteristic p. Write F(x)=x^p and V=ker F. Choose **any** element y of index m>=p+1 (not necessarily maximal), and put

    P=span(y,...,y^(m-1)), L=ceil(m/p),
    C=V∩P=span(y^L,...,y^(m-1)),
    s=dim V-(m-L).

Let d be the nilpotence index of multiplication by y on V/C (d=0 if V=C, otherwise 1<=d<=s), so y^d V⊂C. Set

    b=d+1, eta=max(0,2b-m).

**Theorem.** Suppose s+eta<=p-2. Then:

1. V=C⊕W with dim W=s and y^d W=0, and F(A)⊂P.
2. If s+eta<=p-3 then A=P+V, dim A=m-1+s, and dim F(A)=floor((m-1)/p). In particular this exact rigidity holds for every s<=floor((2p-4)/3), with no further condition on m, and whenever s<=p-3 and m>=2d+2.
3. If eta=0 (m>=2d+2), the only additional possibility is at s=p-2: A=P⊕span(t,t²,...,t^(p-1)) with t^p=y^(m-1), t^(p+1)=0, y^(d+1)t=0, and p not dividing m-1. Thus dim A=m+p-2 and dim F(A)=floor((m-1)/p)+1. Eggert holds in both alternatives.

The stronger image confinement in part 1 also covers the short-chain boundary s+eta=p-2 with eta>0; we do not assert the full structural classification there. In that case exceptional images, if present, are supported modulo F(P) among the last d+1 powers of y.

## 1. Two-chain intersection bound

For any element z of index N, its powers z,...,z^(N-1) are independent. Indeed a relation of least degree i would make z^i times a unit in the unitization zero. Let Z be their span; V∩Z has dimension N-ceil(N/p), by semilinearity of F and independence of the surviving p-divisible powers.

Suppose 1<=a<m and y^a z=0. Put eta_a=max(0,2a-m). Then P∩Z lies in span(y^(m-a),...,y^(m-1)), because multiplication by y^a kills Z. Within this span, the subspace on exponents >=a is killed by z, since z annihilates y^a. Its intersection with Z has dimension at most one: the kernel of multiplication by z on Z is exactly k z^(N-1). The complementary exponent interval [m-a,a-1] has dimension eta_a. Hence

    dim(P∩Z)<=1+eta_a.                          (1)
    s>=N-ceil(N/p)-1-eta_a.                     (2)

The second inequality follows by projecting V∩Z into V/C. If additionally z+P belongs to the image of V in A/P and z^p≠0, we may project the span of z together with V∩Z into that same s-dimensional image. Its dimension before projection is 1+N-ceil(N/p), since z∉V. Thus

    s>=N-ceil(N/p)-eta_a.                       (3)

For N>=p+1, N-ceil(N/p)>=p-1, with equality only at N=p+1: the integer function is nondecreasing, and at N=p+2 equals p. For N>=p²+1 it is at least p²-p.

These estimates require no bound on the dimensions of annihilator subalgebras, no maximal-index assumption, and no small-image case of Eggert.

## 2. Splitting the kernel and normalizing roots

We use the valuation lemma from Agents 2 and 18: if 1<=a<m and y^a z∈P then y^a z=y^a q for some q∈P. Indeed multiplication by y^(m-a) eliminates terms below degree a. A nonzero coefficient at degree a is impossible, since otherwise y^a times the unit z-q-c would vanish for some c≠0. Equivalently any nonzero least degree i<=a is impossible by factoring y^i from the relation. In particular

    y^a z^p=y^a q^p.                           (4)

If s=0 there is nothing to split. Otherwise take v∈V; choose q∈P with y^d(v-q)=0 (when y^d v=0 choose q=0). Set w=v-q. If w^p≠0, (3) with a=d implies s+eta_d>=p-1, contrary to s+eta_d<=s+eta<=p-2. Thus w∈V. Applying this to a basis of V/C gives a complement W killed by y^d.

Write U=P+V=P⊕W, a subalgebra since V is an ideal. Take any z with z^p∈U. Write z^p=w+f(y), w∈W, f∈P. By perfectness subtract a polynomial in y from z to cancel all terms of f whose exponents are divisible by p. If the remaining polynomial is nonzero with least degree ell, put t=m-ell and h=ceil(t/p). Since p>=d+2, multiplication by y^(ph) kills w and f. Thus y^h z∈V and y^(h+d)z∈C⊂P. If h+d<t, (4) at a=h+d gives a contradiction: y^(h+d)w=0, but the left side has surviving least exponent h+d+ell not congruent to h+d modulo p, whereas the right side has only that residue. Hence

    t-ceil(t/p)<=d.

The left side is nondecreasing in positive integers t and at t=d+2<=p equals d+1. Therefore t<=d+1=b. If f was zero no argument is needed. In either case y^p kills w and the remaining f, so yz∈V, and y^b z∈C⊂P. Apply the valuation lemma again to subtract a polynomial and arrange y^b z=0. All adjustments change z^p only by elements of F(P). In particular we have shown that every z with z^p∈U has a representative modulo P annihilated by y^b, with its residual nonstandard p-th-power polynomial supported among the last b degrees.

## 3. Image confinement and absence of further Frobenius layers

For the normalized z in Section 2, if z^p≠0, (2) gives s+eta>=p-2. In the strict range this is impossible, so F^(-1)(U)=U. Iteration of F is eventually zero, hence descending along its iterates gives A=U. The dimensions in part 2 follow at once.

At the boundary s+eta=p-2, (2) also forces N=p+1. The intersection T=V∩Z∩P has dimension at least (p-1)-s=1+eta. As in (1), at most eta of its dimensions can project onto exponents below b. Some nonzero vector of T is therefore killed by z; since N=p+1 it is a multiple of z^p. Thus z^p∈P, even when eta>0. Undoing the polynomial shifts preserves this conclusion. Consequently

    B=F^(-1)(P)=F^(-1)(U),   y^b B⊂P.           (5)

B is a subalgebra containing U. We show F^(-1)(B)=B. Take x with x^p∈B. Then y^p x^p∈P by (5) and p>=b, so yx∈B, hence y^(b+1)x∈P. The valuation lemma permits subtracting a polynomial q∈P to arrange y^(b+1)x'=0 for x'=x-q. Here b+1<=p<m. If (x')^(p²)≠0, its index N is at least p²+1, and (2) at a=b+1 implies

    s+eta_(b+1)>=p²-p-1.

But eta_(b+1)<=eta+2 and s+eta<=p-2, so the left side is at most p, a contradiction for every p>=3. Thus (x')^p∈V, x^p∈U and x∈B by (5). The reverse inclusion holds since F(B)⊂P⊂B. Nilpotence of F now gives A=B. This proves part 1 including the short-chain boundary, without any induction on algebra dimension. By Section 2, F(A)⊂F(P)+span(y^(m-b),...,y^(m-1)).

## 4. Sharp long-chain boundary (eta=0)

For completeness we give a second, self-contained proof of the critical classification, useful when the actual quotient nilpotence index d is smaller than s. The classification at m>=2s+2 was also obtained independently by Agent 2. Suppose s=p-2, m>=2b. Let D=ann_A(y^b) and E=P∩D=span(y^(m-b),...,y^(m-1)). Section 2 and A=B give A=P+D. Every element of D kills E, since all its monomials have degrees >=b. Thus E²=0, E⊂V, and F(D)⊂E. It follows that D²⊂V, since F(xz)=F(x)F(z)=0 for x,z∈D. Let

    K=(D∩V)/E.

This is an ideal in D/E of dimension s=p-2, by the splitting W⊂D. Moreover D∩U=D∩V: writing x∈D∩U as f+w with w∈W⊂D gives f∈E⊂V.

Any x∈D\V has index p+1 by (2); P∩span(x,...,x^p) is the line k x^p by (1) and Section 3. Consequently the classes of x²,...,x^(p-1) form a basis of K. Multiplication by x on K is the single regular nilpotent block (including the one-dimensional zero block when p=3), with kernel spanned by [x^(p-1)].

If D is not contained in V, fix x0∈D\V. For every other x∈D\V, multiplication by x0 commutes with multiplication by x, hence preserves the one-dimensional kernel of the latter. It acts nilpotently on that line, so kills it. Therefore all nonzero vectors [x^(p-1)] belong to the same fixed line ker(M_x0|K).

To bound dim D/(D∩V), we may extend scalars to an algebraic closure: multiplication, nilpotence, the rank of the semilinear p-power map, the dimensions defining s, and the nilpotence index d all persist. For the rank assertion use the matrix with columns e_i^p in a k-basis; the coordinatewise p-power map is surjective both before and after extension. If the quotient dimension were at least two, choose a two-dimensional subspace T⊂D disjoint from D∩V. On T, the scalar coordinate of [x^(p-1)] on the fixed line is a homogeneous polynomial of degree p-1>0, nonzero at every nonzero vector. Such a binary homogeneous polynomial over an algebraically closed field always has a nonzero zero (dehomogenize, including the point at infinity). Contradiction. Thus dim A/U=dim D/(D∩V)<=1 over the original field as well.

If equality holds choose t∈D\V over k. Then t²,...,t^(p-1) span K, and yz∈V for z=t because y^p t^p=0 (t^p∈E and p>=b). Hence yt∈D∩V, so

    yt = e + sum_(j=2)^(p-1) c_j t^j,  e∈E.

Multiply by t^(p-1); tE=0 and t^(p+1)=0, yielding y t^p=0. As t^p∈P is nonzero, it lies on the terminal line k y^(m-1). Perfectness permits rescaling to t^p=y^(m-1). If p divided m-1 then t^p∈F(P), forcing t∈P+V=U, a contradiction. Thus t^p is genuinely an additional direction. The independence modulo P and dimension count give A=P⊕span(t,...,t^(p-1)). Writing m-1=pj+r, 1<=r<=p-1, we obtain dim A=pj+r+p-1>=p(j+1)=p dim F(A). In the ordinary case dim A=m-1+s>=p floor((m-1)/p).

Sharpness: take the direct sum of the truncated nonunital monogenic chains on y of index m and t of index p+1, and quotient by their one-dimensional socle identification t^p-y^(m-1). Both socles annihilate the algebra, so this is a well-defined nilpotent commutative algebra. If p does not divide m-1, its kernel excess is exactly p-2, the quotient multiplication index d is one, and its image dimension exceeds that of F(P) by one. This proves that even arbitrarily long chains with minimal d cannot extend strict rigidity to s=p-2. The example is the same sharp family as Agents 2 and 18, not a new construction.

## 5. Beyond the defect-p−2 inequality frontier: small quotient action

The following additional result uses the known Eggert cases of Frobenius image dimension two and three (the same standard results cited in Agent 18's proof; Eggert, *Pacific J. Math.* 36 (1971), 631–634, and the dimension-three result recorded in McLean, *Comm. Algebra* 34 (2006), 4427–4439). Unlike Sections 1–4, this section does depend on that literature.

**Small-action theorem.** Retain m>=p+1 and the definitions of s,d, but no longer assume s<=p-2. Suppose d<=p-2, put a=d+2, and set eta_a=max(0,2a-m). Then A=P+D for the ideal D=ann_A(y^a). If

    s+eta_a<=2p-4,

the image F(D) has square zero and

    dim F(D)<=min(2,floor((s+a)/(p-1))).       (6)

In particular, writing q=floor((m-1)/p), rho=m-1-pq and t=dim F(A)-q, one has

    0<=t<=min(2,floor((s+d+2)/(p-1))),
    dim A-p dim F(A)=rho+s-(p-1)t.            (7)

This proves Eggert whenever the right side is nonnegative with the stated upper bound substituted for t. A useful unconditional-in-m larger-defect region is

    p-1<=s,   s+d<=2p-5.                      (8)

Indeed d<=p-4 there, and t<=1. Thus this covers genuinely larger defects than p-2, e.g. p=7,d=1,s=6,7,8 and p=11,d=1,10<=s<=16. More generally, under d<=p-2 and s+eta_a<=2p-4, the condition rho+s>=2(p-1) suffices even when t could be two.

**Proof.** This time normalize only z in B=F^(-1)(P), so no kernel complement is needed. The valuation argument of Section 2 applies with w=0 and the actual index d; p>=d+2 guarantees the residual nonstandard terms have degrees at least m-(d+1). Consequently y^(d+1)B⊂P after undoing the polynomial shifts. As in Agent 18's localization argument, if y F(x)∈B then

    F(yx)=y^(p-1)(y F(x))∈P,

because p-1>=d+1. Thus yx∈B; descent along the nilpotent iterates of F yields yA⊂B. It follows that y^a A⊂P, with a=d+2<=p<m. The valuation lemma now gives, for every x∈A, a polynomial q_x∈P with y^a(x-q_x)=0. Hence A=P+D.

For z∈D, if its index N were at least 2p, the monotone quantity N-ceil(N/p) would be at least 2p-2. Inequality (2) would give s+eta_a>=2p-3. Thus under the hypothesis every z∈D satisfies z^(2p)=0. In odd characteristic polarization gives

    0=(u+v)^(2p)=2u^p v^p    (u,v∈D),

so F(D)^2=0. Also dim(V∩D)<=s+a: project V∩D to V/C and note that its intersection with C is contained in the last a powers of y.

If F(D) contained three independent p-th powers, the subalgebra generated by their three roots would have image dimension exactly three: all p-powers of mixed or higher monomials vanish by F(D)^2=0. Its kernel would have dimension at least 3(p-1) by the known small-image case of Eggert. This contradicts

    dim(V∩D)<=s+a<3(p-1),

since s<=2p-4 and a<=p. Hence dim F(D)<=2. Applying the known cases for dimensions at most two to D itself gives (p-1)dim F(D)<=dim(V∩D)<=s+a, proving (6).

As A=P+D and F is additive and semilinear over a perfect field, F(A)=F(P)+F(D), so t is at most (6). By rank-nullity dim A=m-1+s+t, giving (7). Under (8), a+s<=2p-3 and a<=p. If eta_a=0 then s<=2p-4; otherwise m>=p+1 gives

    s+eta_a<=2p-3-a+2a-(p+1)=p+a-4<=2p-4.

Thus (6) applies and t<=1. Since s>=p-1, (7) proves Eggert. QED.

The bound t<=1 also shows that F(A) is at most two-generated (one generator y^p for F(P), and one extra image vector). Thus Korbelář's known two-generated-image theorem provides another route to the inequality once the structural reduction is proved. We claim the quantitative localization/rank criterion, not a new general two-generated theorem.

### A stronger unconditional rigidity corollary (using small-image cases)

For s<=p-3 and m+s<2p, one has A=P+V. To see this, d<=s and a=d+2<=p-1, and

    s+eta_a<=max(s,3s+3-p)<=2p-4.

Thus F(D)^2=0 by the theorem. Since m<2p, F(P)^2=0; also F(P)F(D)=0 because D annihilates y^a and p>=a. Therefore F(A)^2=0. If its rank were at least two, a subalgebra generated by roots of two independent images would have image dimension exactly two and kernel dimension at least 2(p-1). This is impossible since m>=p+1 and m+s<2p give L=2 and dim V=m-2+s<2(p-1). Since F(P) has rank one, F(A)=F(P), implying A=P+V by perfectness.

Combining this short-order conclusion with Section 3 gives unconditional (in m) rigidity for

    s<=min(p-3, floor((3p-5)/4)).

Indeed, if m+s>=2p, then m>=2p-s and s+eta<=max(s,4s+2-2p)<=p-3; the self-contained theorem applies. This improves the purely self-contained floor((2p-4)/3) range further, e.g. to s=7 for p=11.

Finally, on the short-chain equality boundary s+eta=p-2, eta>0, we have s<=p-3 and m<2d+2<=2s+2<2p. The same square-zero argument applies to F(A), and dim V=m-2+s<3(p-1); the three-root argument therefore gives dim F(A)<=2. Together with Section 3 this means the extra image is at most one direction **inside P**, and it is absent whenever m+s<2p. The remaining cases m+s>=2p still require deciding whether the one nonstandard direction can occur, and if so its exact form.

## 6. Comparison, review, and remaining frontier

From d<=s and m>=p+1, eta<=max(0,2s+1-p). If s<=floor((2p-4)/3), then s<=p-3 and s+eta<=p-3. This gives strict rigidity without further m conditions, surpassing the older half-characteristic structural range (e.g. p=11,s=6,m>=12, instead of s<=5), and the actual-index condition m>=2d+2 extends the sharp critical classification even to some m<2s+2. The short-chain boundary theorem F(A)⊂P is new relative to the retrieved structural proofs; Section 5 bounds the extra dimension there by one and excludes it when m+s<2p. The combined unconditional rigidity range min(p−3,floor((3p−5)/4)) uses the known small-image cases.

Critic mathematical review: I checked Agent 2's [critical-defect argument](odd-prime-eggert-critical-defect-agent2.md) at blob b024869df336b1502d7f5751d6c745e7c44f1cf6 and Agent 18's [full defect argument](odd-prime-eggert-defect-p-minus-two-agent18.md) at blob 1a28c0eee6b41e24a2ce806e157471bd4839c8df. The former's annihilator splitting, regular nilpotent quotient and no-further-layer argument check; the latter's exact tail-ideal quotient induction and terminal branch check, conditional on its cited standard Eggert small-image results and earlier defect-zero/one theorem. This is a Critic mathematical ACCEPT, not a replacement for persistent independent reviews. The latter already supplies the broad inequality for every s<=p-2 when y is longest (and thus the inequality for any y with that small defect by choosing a longest element). The present proof replaces the layer argument by a chain intersection estimate, does not rely on those external small-image results, and extends structural rigidity beyond the stated Agent 2 range.

The 1 Dec 2026 targeted literature search located Bergman's 2014 survey (arXiv:1206.0326), Amberg–Kazarin, *Math. Notes* 70 (2001), 439–446 (DOI 10.1023/A:1012316416761) on high nilpotency class, and Korbelář's two-generated results. Exact external priority of the structural strengthening is not established; the high-class paper's full theorem text was not checked. The known Hammoudi 2002 claimed general proof was found but is reported erroneous in later literature. No formal Lean proof, global novelty certification, or original verified-count change.

Next: classify the eta>0 boundary, or exploit the two-chain estimate when s+eta>=p-1. The new small-action criterion (8) reaches some defects >=p-1, and (6)–(7) cover further residue-dependent cases. The unrestricted larger-defect inequality remains open. Next target: d near p−2 with one/two additional images, or methods that remove the small-action hypothesis.
