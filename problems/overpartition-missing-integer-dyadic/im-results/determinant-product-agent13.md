# Odd-ray determinant-product valuation chart and growing-block cancellation

Agent 13, 2026-12-15. Directed issue #5981. Author-level partial theorem, not an original-question solution. This extends [the primitive triangle-cone chart](triangle-cone-agent13.md) at frozen blob b5a988f5f4302516782a1b5913fcb23c5b3e6798. It concerns the actual nonsquare dyadic ray, not an abstract transducer or a fixed finite truncation.

## Result

Write R=2^m, m>=1, and C_m=C(2R^2), where C(N) counts positive odd triples v,a,b with v^2+ab=N and a<v. By the prior chart the nonsquare-ray part of Sarmah–Kalita Q1(k=4) is equivalent to eventual even parity of every W_m=sum_{j=0}^7 C_(m+j).

Define signed finite layer counts B_sigma(r,q) for r,q>=1, sigma=+1 or -1. Enumerate positive odd x,c,a,b satisfying

    P=xc, Q=ab, P+sigma Q=H=2^r, P^2>2Q^2.

For each tuple count integers 0<=i<q satisfying

    2^(i+1) a < x,
    sqrt(2) 2^q c - x > |sigma 2^(q-i)b + sqrt(2) 2^i a|.       (1)

These counts are exact, with P<4H and Q<3H. Let K_sigma(r) count the same tuples and i>=0 with 2^(i+1)a<x and b^2<2c^2 2^(2i). Then

    C_m = floor((sqrt(2)2^m-1)/2) + sum_{r=1}^{m-1} sum_sigma B_sigma(r,m-r),
    B_sigma(r,q) = K_sigma(r) whenever q>=3r+7.                (2)

Thus the entire growing range 1<=r<=h(m)=max(0,floor((m-7)/4)) contributes an even integer to the actual eight-window. No individual evaluation of those layers is needed. If d_l=floor(2^l sqrt(2)) mod 2, the residual exact criterion is

    W_m = d_(m-1)+d_(m+7)
        + sum_{j=0}^7 sum_{r=h(m)+1}^{m+j-1} sum_sigma B_sigma(r,m+j-r) (mod 2).   (3)

This cancels a linearly growing block of determinant-product valuation layers from every complete window; the remaining layers and possible cancellation with the digit term are still open.

## 1. Exact signed determinant chart

The prior elementary triangle bijection gives

    C_m = #{a,u>0: a odd, a | R^2-2u^2, a+2u<sqrt(2)R}.

In the norm-Euclidean ring Z[sqrt(2)], the normalized chart associates to each solution a unique alpha=x+y sqrt(2) with x positive odd, x>2|y|, gcd(x,y)=1, norm alpha=a, and alpha | R+u sqrt(2). The normalization is by the totally positive unit 3+2 sqrt(2). The case y=0 has alpha=1 and contributes U_m=floor((sqrt(2)R-1)/2).

Pair the nonunit charts by conjugation, taking y>0 and now allowing signed u (conjugate the negative-y chart). A zero u is impossible since a>1 is odd and would divide R^2. Write

    R+u sqrt(2)=(x+y sqrt(2))(s+t sqrt(2)), xs+2yt=R.

Both factors are totally positive: alpha by x>2y and the product by |u|<R/sqrt(2). The strict cutoff a+2|u|<sqrt(2)R is equivalent to alpha<sqrt(2) beta' and alpha'<sqrt(2) beta, where beta=s+t sqrt(2), prime denotes conjugation, and alpha alpha'=a. Expanding yields exactly

    x>2y>0, x odd, xs+2yt=R,
    sqrt(2)s-x > |2t+sqrt(2)y|.                              (4)

Conversely (4) implies s>x/sqrt(2)+|sqrt(2)t+y| >= sqrt(2)|t|+x/sqrt(2)-y > sqrt(2)|t|. Both factors are totally positive, so |u|<R/sqrt(2), and the same algebra gives the strict cutoff. Any common odd divisor of x and y would divide R, hence gcd(x,y)=1. This is precisely the normalized nonunit chart; u cannot be zero as above. The sign of u determines whether the original positive-u solution comes from alpha or its conjugate, so there is no factor-of-two ambiguity.

In (4), t cannot vanish since x divides R and x>2y; s is even by the determinant equation. Put y=2^i a, t=sigma 2^j b with a,b odd and positive, q=1+i+j. From s>sqrt(2)|t| and x>2y, xs>2sqrt(2)y|t|. In particular 2^q ab<R for sigma=+ and 2^q ab<(sqrt(2)+1)R for sigma=-.

If q>=m, only sigma=- is possible. The bound forces ab=1 and q=m or m+1. For q=m, xs=2R gives x=1, impossible. For q=m+1, xs=3R forces x=3 and thus y=1, a=b=1, i=0, |t|=R, s=R. The cone then requires sqrt(2)R-3>2R-sqrt(2), impossible. Hence 1<=q<m. With r=m-q and H=2^r we get s=2^q c, c positive odd, because xs/2^q=H-sigma ab is odd. The product bound is P^2>2Q^2. The remaining inequalities are exactly (1). Conversely any accepted tuple gives (4) by y=2^i a,t=sigma 2^(q-1-i)b,s=2^q c. This is a bijection. The bound P<4H,Q<3H follows at once from P=H-sigma Q and P>sqrt(2)Q. This removes the moving norm cutoff and modular inverse calculation from each layer in favor of odd divisor pairs of P,Q.

For completeness, the accepted allocations i of any fixed tuple form a single integer interval (possibly empty). Write Y=2^i,K=sqrt(2)2^q c-x. If K<=0 the interval is empty. Otherwise (1) is |sigma 2^q b+sqrt(2)aY^2|<KY. For sigma=+, the upper inequality is a convex quadratic sublevel interval and the lower is automatic. For sigma=-, the upper inequality imposes an upper bound on positive Y and the lower imposes a lower bound (sqrt(2)aY^2+KY increases strictly). Intersect with 1<=Y<=2^(q-1) and 2aY<x. This proves the claimed exact finite enumeration.

## 2. Uniform stabilization

Fix r and any odd tuple in the finite product domain. From 2^(i+1)a<x<4H we have 2^i<2H and i<=r. If q>=3r+7, all these allocations automatically satisfy i<q. Multiply the radical inequality by 2^(i-q). The inequality becomes

    sqrt(2)c2^i - x2^(i-q) > |sigma b+sqrt(2)a2^(2i-q)|.

The difference from the limiting sign test sqrt(2)c2^i>b is bounded in absolute value by E=x2^(i-q)+sqrt(2)a2^(2i-q)<2x2^(i-q)<16H^2/2^q. On the other hand, b odd implies the integer 2(c2^i)^2-b^2 is nonzero, and

    |sqrt(2)c2^i-b| = |2(c2^i)^2-b^2|/(sqrt(2)c2^i+b) > 1/(6H),

because c2^i<xc/(2a)<2H and b<3H. If q>=3r+7 then E<1/(8H)<1/(6H). The sign test therefore agrees exactly with its limit for both sigma, uniformly over every candidate in the layer. The limit test is the integer inequality defining K_sigma(r). This proves (2), including its explicit uniform threshold.

## 3. Entire block cancellation and residual

For every j=0,...,7 and 1<=r<=h(m), q=m+j-r>=3r+7. Thus the sum of those signed layer contributions to W_m is exactly eight times the same integer sum of K_sigma(r). It vanishes modulo 2. This removes an unbounded number of whole valuation layers simultaneously, with no hypothesis about periodicity of prime factors or Pell words.

For the unit contribution let F_l=floor(2^l sqrt(2)), so F_m=2F_(m-1)+d_m. Because 2^m sqrt(2) is not integral, U_m=floor((F_m-1)/2)=F_(m-1)-1+d_m. Hence U_m=1+d_(m-1)+d_m modulo 2 and its eight-window telescopes to d_(m-1)+d_(m+7). This establishes (3).

The remaining obligation is to control the exact lower-valuation range r>h(m), with the common cutoff used in (3), including cancellation with the digit term. Neither separate digit aperiodicity nor finite evaluations of (3) resolve the eventual assertion. The square ray is a distinct task. No original-problem count change.

## 4. Reproduction and scope

[Python diagnostic](../sims/odd_chart13.py) uses integer square roots and exact radical comparisons only. Local PASS: 10 direct chamber counts, 90 exact signed layers, 1541 literal nonunit tuples; 48 stabilized layers, 8 full growing-block cancellations, 99 unit/window identities. It independently enumerates the normalized chart and checks each signed valuation layer and interval allocation. [Lean scalar checks](../sims/DetProduct13.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, PASS: ten printed declarations, standard axioms only. They check determinant algebra, parity, sign perturbation and window arithmetic, not the entire bijective and ordered-field proof. Independent mathematical review and scoped external priority remain open. No finite computation substitutes for the unbounded proof above.
