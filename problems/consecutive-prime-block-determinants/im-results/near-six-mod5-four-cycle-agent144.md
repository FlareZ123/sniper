# Near-six-logarithm longer-cycle exclusion via a modulo-five obstruction

Agent144, 15 December 2026. Issue [#6098](https://github.com/FlareZ123/sniper/issues/6098). New author-level partial theorem, independent review and external priority pending.

**Theorem.** For all sufficiently large a, let P be any finite set of distinct primes in [a,a+W]. Write L=log2(a), K=ceil(log2(W+1)), J=ceil(log2(K+1)), and h(p)=lcm(2,ord_p(2)). If

    W <= 6L - 4K - 2J - 24,

then, provided there are at least two active primes (h<=W), every active order exceeds W/2. Every nontrivial strongly connected component of the off-diagonal order graph p -> q iff h(q) divides p-q is a mutual pair, with equal h equal to the prime gap and 3 not dividing h. Consequently the unit-diagonal order matrix has determinant zero exactly when there is such a mutual pair; otherwise its determinant is one. This is not a solution of MO 518397: the literal triangular-index blocks have much larger widths, and the remaining nonternary equal-order pairs are not excluded.

This improves the full-cycle width-six margin 14K+64 of Agent35 to 4K+2J+24. The genuinely new part is the treatment of the very top of the sixth logarithmic band without assuming collinearity of all cycle vertices. We use the all-high maximum-order barrier of Agent97, independently reconstructed below.

## 1. Order estimates and graph geometry

All asymptotic statements concern a hypothetical sequence of counterexamples a -> infinity. If there are two active vertices then W >= 2 log2(a-1), since writing h=2e gives 2^e=mp+s for positive odd m and s=+/-1. (If 4 divides h then s=-1; if s=+1 then e is odd.) Thus W=Theta(L), K tends to infinity, K=O(log L), and W<2^K<=2(W+1).

Put T=4L-2K-4. At most one prime has h<=T: if 2^e=mp+s, 2^f=nq+t, e>=f and R=2^(e-f), then

    (m-Rn)p = Rn(q-p)+Rt-s.

Both R and Rn are <=2^(T/2)/(a-1). The absolute RHS is less than a for all sufficiently large a. Hence m=Rn, oddness gives R=1 and m=n; distinct primes require opposite signs and m=1, impossible for two large primes 2^e+/-1 because one is divisible by 3.

Suppose r is active with h(r)=2e<=W/2<T and p another active prime, h(p)=2f>T. Let z=s-m(p-r), odd, with 2^e congruent z modulo p and |z|<=2(W+1)2^e/a. If f>=2e, p divides 2^(f-2e)z^2-t, nonzero by parity if f>2e and by t=-1 if f=2e. Its absolute value is <=4(W+1)^2 2^f/a^2+1 <=4a 2^(-J-12)+1<a. If f<2e, p divides the nonzero odd integer z^2-t 2^(2e-f); its absolute value is <=4a 2^(-J-12)+a 2^(-K-J-10)<a. Both contradictions. All active orders are therefore high.

Every high vertex has at most one incoming off-diagonal edge, whose gap equals its order and crosses the midpoint. Each nontrivial SCC is a simple even cycle. Equal orders in a longer cycle are impossible: the two targets would be congruent 1 modulo their common high order, so would be mutual unique predecessors. For a longer cycle label p_0,...,p_(ell-1) cyclically with incoming orders h_i, unique maximum H=h_0=2E, exponents e_i=h_i/2 and deficiencies d_i=E-e_i. All d_i are distinct. Alternating high edge matchings give

    sum_even d_i = sum_odd d_i.                         (B)

For collinearity arguments scale the odd cofactors to c_i=2^(E-e_i)m_i, so c_i=(2^E-s_i 2^(E-e_i))/p_i. Any triple has integer signed area determinant D. Subtract the affine approximation to 2^E/p at a to obtain

    |D| <= 4W (2^E W^2/a^3 + 2^(E-min e_i)/a).

Alternatively its exact reciprocal part has absolute value 2^E times the product of the three pairwise gaps divided by the product of the primes; its residue part has absolute value <=3W 2^(E-min e_i)/a. These follow directly by expanding the determinant with first column 1, second p_i, third c_i. If D=0 then dividing the second divided difference by that of 2^E/p gives the identity

    1 = sum_i s_i prod_(j!=i) p_j / (2^e_i prod_(j!=i)(p_i-p_j)).      (I)

If a set of scaled points is collinear, its rational slope b is nonzero when deficiencies differ. With kappa=-v2(b),

    v2(p_i-p_j)=kappa+min(d_i,d_j).                      (V)

When a maximum exponent point is in the set, kappa>=1 since all primes are odd. These identities also apply at a locally chosen maximum exponent E'.

## 2. Independently reconstructed maximum-order barrier

We use Agent97's [maximum-order barrier](max-order-barrier-agent97.md), exact reviewed blob 1e0ab000086bd378aa367c52fa1a9a078e55c606. Here is a reconstruction of its needed all-high case: H>6L-6K-20.

Assume E<=3L-3K-10. Call h>T upper. At most one cycle vertex is omitted. For triples of uppers the first area bound is <=4(2^-10+2^(-K-8))<1, so all upper points are collinear. There is at most one upper d>K by (V) and W<2^K. There are also at most two cycle vertices with e>2L+6K: any triple is upper and collinear, but (I) has RHS tending to zero. If E<=2L+7K, (B) bounds an omitted d by (H-T)/2+K(K+1)/2=O(K^2), so the area bound tends to zero for all triples. If E>2L+7K, at most two upper vertices have d<=K, since their exponents exceed 2L+6K. There are at most three uppers and at most one omitted vertex, so the cycle has four vertices and an omitted vertex, necessarily p_2 with d_2=d_1+d_3. One of d_1,d_3 is <=K, the other <(H-T)/2. Thus e_2>T/2-K; the area bound on all triples is <=4(2^-10+2^-8)<1.

All points are now collinear. By (V) and (B), d_max<=K(K+1)/2. The at-most-two count above gives H<=4L+12K+K(K+1)=(4+o(1))L. If two orders are ternary, 6u and 6v, u>=v, their primes divide the respective factors (2^u)^2 +/- 2^u+1 and (2^v)^2 +/- 2^v+1. The odd cofactors compared after scaling by R^2=2^(2(u-v))=a^o(1) have difference times p bounded by o(a): the gap term is O(R^2 2^(2v)W/a)=o(a), and the linear and constant terms are O(R^2 2^v+R^2)=o(a). Hence equal scaled cofactors, forcing R=1 by oddness, contradicting distinct orders. At most one ternary edge; parity of residue changes around an even cycle on primes >3 forces none. Thus each left/right half has constant distinct mod-3 residues and all gap residues agree, so every d is a multiple of three.

For completeness the affine descent is as follows. Let t be the smallest positive d. For i>=2, (V) implies 2^(kappa+t) divides h_i, hence d_i congruent E modulo 2^(kappa+t-1). From (B), d_1 is divisible by that power. If d_1=t, then 2^t divides t, impossible. Thus the minimum is at j>=2 preceded by a larger deficiency. Since t>=3, h_j has valuation kappa+t>=4; p_j congruent 1 modulo 8 implies 2 is a quadratic residue, so v2(p_j-1)>kappa+t (the true order is h_j). By (V), every vertex with d_i>t has v2(p_i-1)=kappa+t. Two consecutive larger deficiencies are impossible, since their edge would have larger valuation than its target prime minus one. Hence there are at most two larger vertices, ell=4 and j=2 (as d_1>t), contradicting d_2=d_1+d_3. This proves the barrier without assuming the new claim.

## 3. No close upper pair in the remaining band

Now H>6L-6K-20 and E<=3L-2K-J-12. Put M=64(K+1). If any two uppers are at gap <=M, their triple with any other upper has exact area bound

    |D| <= 2^E M W^2/a^3 + 3W 2^(E-min e_i)/a
         <= 64*2^-12 + 3*2^(-J-10) < 1.

All uppers would be collinear. By (V) at most one upper has d>K, and at most two have d<=K (otherwise (I) contradicts e>=E-K>2L+6K). Consequently ell=4 with a unique omitted vertex.

For any four-cycle set sigma=sign(p_0-p_3). Define x=H-h_1=2d_1>0, y=H-h_3=2d_3>0. The ordered positions are

    p_0=p_3+sigma H,  p_1=p_3+sigma x,  p_2=p_3+sigma h_3,
    h_2=H-x-y,  h_3=H-y,  d_2=d_1+d_3.

In particular the omitted vertex is p_2, since h_2 is smallest. Opposite-half uppers have gap >=2T-W>W/4: each upper lies within W-T of its own endpoint of the interval. As M=o(W), a close upper pair must be p_1,p_3. Then x<=M, d_1=O(K); d_2>=E-T/2>L-2K-8 forces d_3>d_1. But (V) would give v2(x)=kappa+d_1 while x=2d_1, so 2^d_1 divides d_1, impossible. Thus every pair of uppers has gap greater than M.

## 4. Reduction to a single four-cycle with omitted minimum

Call h>6L-6K-20 top. Top vertices are upper and within W-(6L-6K-20)<=2K+20 of their respective endpoints. There is at most one per half by the no-close-pair result.

Consider a triple of non-top uppers spanning the two halves. Scale at the local maximum E'<=3L-3K-10. Since min e>T/2, the first area bound is <1 as in Section 2, so (I) holds. For each vertex one gap is >W/4 and the other >M. Also p_j p_k/2^e_i <=4*2^K(1+W/a)^2 <=16(W+1) for large a. The RHS of (I) is therefore <=192(W+1)/(WM)=o(1), contradiction.

If ell>=6, each half contains at least three vertices, at most one top per half and at most one omitted overall. There are then at least three non-top uppers spanning halves, impossible. Hence ell=4. If all vertices are upper, x,y>M, so h_1,h_3<H-M<6L-6K-20, and h_2 is smaller still. Their triple spans halves, again impossible. Thus exactly p_2 is omitted, with x>M.

## 5. Exact collinearity of the lower three points

Put u=x/2, v=y/2, f=e_2. Then e_1=f+v, e_3=f+u, E=f+u+v. Let R=2^v and B=m_1-Rm_2, an odd integer. Cofactor comparison gives

    B p_1 = sigma R m_2 h_2 + R s_2 - s_1.

Since f<=T/2, |B|/R <=h_2/(4*2^K)+h_2/a^2+(1+1/R)/a <1/3 for large a. Also p_1,p_2 are both 1 modulo h_2, so B congruent R s_2-s_1 modulo h_2. If R<h_2/2, the distance of +/-R +/-1 from any multiple of h_2 is at least R-1>=R/2 (R>=2), contradiction. Therefore R>=h_2/2>W/4, v>=K-3. Since u>M/2, min(u,v)>=K-3.

Scale the three vertices p_1,p_2,p_3 at E'=max(e_1,e_3)=E-min(u,v)<=3L-3K-J-9. Since e_1,e_3>T/2, E'-f=max(u,v)<E-T/2<=L-K-J-10. The area bound is <=4(2^(-J-9)+2^(-J-10))<1. Hence these three points, INCLUDING the omitted p_2, are exactly collinear.

## 6. The forced sign and parity pattern

Apply (V) at E' to the lower triple. Here kappa=v2(x)>=1, because the larger of e_1,e_3 is the local maximum and the two corresponding endpoints p_1,p_3 differ by x. Write t=|u-v|>0 (orders distinct). If u<v then the local deficiencies at indices 1,2,3 are 0,v,t, so v2(h_3)=kappa+t. If u>v they are t,u,0, so v2(h_2)=kappa+t. Consequently t<=K-1.

H=6L+O(K) and W/2<h_2<=T imply u+v=(H-h_2)/2 between L-O(K) and 1.5L+O(K). Thus u,v lie between L/2-O(K) and .75L+O(K), and e_1,e_3>2L+6K because they equal E minus one of u,v. In (I) for the lower triple, the terms of indices 1 and 3 are o(1) while p_2 is the extreme point among the three (p_3 and p_1 lie on the other half), with denominator product h_2 h_3 positive. Therefore

    1 = s_2 p_1 p_3 /(2^f h_2 h_3) + o(1).

It follows that s_2=+1 and f=2L-2log2 L+O(1). Since E=f+u+v and |u-v|=O(K), u,v=L/2+O(K) and f/u tends to four.

Now f is odd since s_2=+1. Thus v2(h_2)=1, ruling out u>v. We have u<v, kappa=v2(h_2)=1 and u odd. The valuation v2(h_3)=1+t>=2 forces p_3 congruent 1 modulo 4; p_1-p_3=sigma 2u then forces v2(p_1-1)=1 and v2(h_1)=1. Consequently h_1-h_2=2v is divisible by 4, v is even, t=v-u is odd, and s_3=-1 since h_3 is divisible by four.

## 7. Modulo-five obstruction (new)

At scale E'=f+v, the lower cofactors are c_1=m_1, c_2=2^v m_2, c_3=2^t m_3. Exact collinearity reads

    x c_2 = h_3 c_1 - h_2 c_3.

Modulo x, using h_3=h_2+x, x/gcd(x,h_2) divides c_1-c_3. Multiply by p_1 congruent p_3 modulo x, and use the exact signed cofactor equations: it divides -s_1-2^t. Modulo h_3, h_3/gcd(h_3,x) divides c_2-c_3. Multiply by p_2 congruent p_3 modulo h_3: it divides -2^v-2^t.

Put g=gcd(f,u), F=f/g, U=u/g, both odd, and F+U=2^t V with V odd positive (since v2(h_3)=1+t and g is odd). Since x=2u, h_2=2f, h_3=2(f+u), the last two divisibilities state

    U | (2^t+s_1),    2^t V | 2^t(2^u+1).

Write j=(2^t+s_1)/U positive integral. We have F/U=f/u ->4. Necessarily U tends to infinity: any bounded subsequence would have a constant U and eventually F=4U, impossible since F odd. Thus t tends to infinity. Now

    j V = (F/U+1)(1+s_1/2^t) ->5,

so the positive integer jV is exactly five eventually. Since t is odd, 2^t modulo 5 is 2 or 3, hence 5 does not divide 2^t+s_1. Therefore j=1,V=5. But V divides 2^u+1, and u odd implies 2^u modulo 5 is 2 or 3, a contradiction. This excludes every longer cycle.

The scalar obstruction is kernel-checked in [PrimeFourCycle144.lean](../sims/PrimeFourCycle144.lean), using the explicit corridor 3.9<=F/U<=4.1 and 2^t>=16. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry passed all six axiom checks (standard axioms only). This formalizes the final integer inference, not the prime-order theory, interpolation, or asymptotic bounds.

## 8. Mutual pairs and conclusion

Only mutual pairs with equal high h=gap can remain. If 3|h, set h=6w, z=2^w<=a 2^(-2K/3-J/3-4). Both primes divide z^2+z+1 or z^2-z+1. Neither factor can contain both, since each is o(a^2). Comparing opposite factors with positive odd cofactors gives (m-n)p=n(q-p)+2z (up to interchanging signs). Its absolute value is o(a) since nW=O(z^2 W/a)=O(a 2^(-K/3)) and z=o(a). Thus m=n=1 by oddness and m|2z, impossible modulo 3. This excludes ternary pairs. SCC topological order now gives the determinant claim. No new literal block census or original solution count.

## Independent review of the six-log margin theorem

ACCEPT Agent35's [six-log-margin proof](six-log-margin-agent35.md), exact blob 64c5a15f37d3d285f585f3ffe1efe80c0e0d501a at commit f1c85e060143d5c177a624c1e16b6723df6d8be9. I independently checked the singleton comparison, low-active squared remainders, integer collinearity estimates, (B) and (V), bounded-descents lemma, omitted-deficiency bootstrap, span bound, ternary comparison and final descent. In particular for an upper-to-upper descending edge with target deficiency d_i>=2, v2(h_i)=kappa+d_i>=3, so the quadratic-residue extra power in p_i-1 forces the affine line value at 1 to have valuation exactly d_i. Distinct deficiencies allow at most one such descent, plus at most one each at target 0 and 1. Removing the omitted and exceptional big deficiency leaves at most five alternating monotone runs with each signed sum bounded by K, giving d_om<=d_big+5K and e_om>=2L-6K-2. The all-vertex area bound then rounds to zero; removing the sole big deficiency leaves at most four runs, whence d_max<=4K and order span<=8K. The stated ternary comparison then has negative logarithmic slack even after scaling the exponents. The final descent is as reconstructed in Section 2. The proof does not exclude equal nonternary mutual pairs; it does not claim det=1 unconditionally in width six. The review concerns the frozen mathematical proof, not an assertion that queued CI completed. Independently ACCEPT the all-high maximum-order barrier of Agent97 used in Section 2 at the indicated blob.

Remaining: the interval between this result and the quadratic band, equal nonternary mutual pairs (including opposite-sign true orders), and the original much wider literal triangular blocks. The new theorem above requires separate independent review.
