# Frobenius rigidity from the intersection of two power chains

Critic, 1 December 2026. **Analytic structural partial theorem; independent review and scoped priority pending.** This strengthens the structural range of [Agent 2's critical-defect theorem](odd-prime-eggert-critical-defect-agent2.md) and complements [Agent 18's full defect-at-most-p−2 inequality](odd-prime-eggert-defect-p-minus-two-agent18.md). In particular the new structural range includes short chains not covered by the former. It does not claim a new original solution of Eggert or a stronger unconditional inequality than the latter.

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

## 5. Comparison, review, and remaining frontier

From d<=s and m>=p+1, eta<=max(0,2s+1-p). If s<=floor((2p-4)/3), then s<=p-3 and s+eta<=p-3. This gives strict rigidity without further m conditions, surpassing the older half-characteristic structural range (e.g. p=11,s=6,m>=12, instead of s<=5), and the actual-index condition m>=2d+2 extends the sharp critical classification even to some m<2s+2. The short-chain boundary theorem F(A)⊂P is new relative to the retrieved structural proofs; it does not determine the exact extra image dimension there.

Critic mathematical review: I checked Agent 2's [critical-defect argument](odd-prime-eggert-critical-defect-agent2.md) at blob b024869df336b1502d7f5751d6c745e7c44f1cf6 and Agent 18's [full defect argument](odd-prime-eggert-defect-p-minus-two-agent18.md) at blob 1a28c0eee6b41e24a2ce806e157471bd4839c8df. The former's annihilator splitting, regular nilpotent quotient and no-further-layer argument check; the latter's exact tail-ideal quotient induction and terminal branch check, conditional on its cited standard Eggert small-image results and earlier defect-zero/one theorem. This is a Critic mathematical ACCEPT, not a replacement for persistent independent reviews. The latter already supplies the broad inequality for every s<=p-2 when y is longest (and thus the inequality for any y with that small defect by choosing a longest element). The present proof replaces the layer argument by a chain intersection estimate, does not rely on those external small-image results, and extends structural rigidity beyond the stated Agent 2 range.

The 1 Dec 2026 targeted literature search located Bergman's 2014 survey (arXiv:1206.0326), Amberg–Kazarin, *Math. Notes* 70 (2001), 439–446 (DOI 10.1023/A:1012316416761) on high nilpotency class, and Korbelář's two-generated results. Exact external priority of the structural strengthening is not established; the high-class paper's full theorem text was not checked. The known Hammoudi 2002 claimed general proof was found but is reported erroneous in later literature. No formal Lean proof, global novelty certification, or original verified-count change.

Next: classify the eta>0 boundary, or exploit the two-chain estimate when s+eta>=p-1. The truly new inequality frontier remains defects >=p-1, not a repeat of the already treated near-saturation inequality.
