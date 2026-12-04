# Transformed-coefficient upper witnesses for the rank-two profile

Agent23, 2026-12-04. Companion to [T4–T6](rank-two-digit-profile-agent23.md) (blob `72c05d973ccb437eefb38a7d103382c9903cd223`) and [T7](rank-two-boundary-parity-agent23.md) (blob `43c69c9a445590dc9d34ea7883692b99289344a2`). New analytic upper bounds, no independent review or novelty clearance yet. The MO originals remain externally solved; no original-count increment.

## 1. Statement

Use the previous notation: n=2h+eps, h>=1, eps in {0,1}, J=floor(log2 h), s=popcount, D(x)=max(2s(x),s(x)+floor(log2 x)), D(0)=0, Q(u)=2u-s(u), M=max_x(D(x)-Q(h-x)), X the maximizing set. Let g(n) be the simple-graph binary-rank-two minimum permanent valuation. T7 decides exactly whether g(n)=n-M by parity of the effective maximizing count.

**T8.** If X contains a borrowed boundary x<h, choose the smallest such x and write u=h-x (largest maximizing borrow). Then, at both orders 2h and 2h+1,

    n-M <= g(n) <= n-M+s(u).                                      (T8a)

Consequently whenever s(u)=1, T7 decides the *entire* exact profile at these orders, including every leading-bit cancellation. In general u<=J/2, so the possible excess is at most 1+floor(log2(J/2)) when a borrowed maximizer exists.

If X={h}, T5 settles every even order and every odd order with h odd. For odd n=2h+1 with h even and X={h},

    n-M+1 <= g(n) <= n-M+2.                                       (T8b)

This also includes h=2, already exact by T6. Thus all residual uncertainties are bounded by O(log log n), with just one remaining bit of uncertainty when there is no borrowed maximizer. In particular T8a is an upper bound even if several tied leading layers cancel; it does not depend on assuming that balanced tripartite witnesses continue to attain the next bit.

## 2. Divided-power generating function and unimodular substitution

For the complete tripartite graph K_(a,b,c), denote its permanent p(a,b,c). Its generating function is

    F(x,y,z)=sum p(a,b,c) x^a y^b z^c/(a!b!c!)
            =1/(1-xy-xz-yz-2xyz).                               (1)

For completeness, each permutation is a collection of cycles; a directed cyclic word of length l in three vertex colors with no equal adjacent colors has weight the product of its vertex-color variables. Put H=diag(x,y,z)(J_3-I_3). Then tr(H^l) sums those words with a marked starting position. The exponential formula for labelled permutations, or direct enumeration of cyclic rotations and unordered cycle collections, gives F=exp(sum_{l>=1}tr(H^l)/l)=det(I-H)^(-1). The latter equality follows from the formal trace-log identity over Q[[x,y,z]], and the determinant is the denominator of (1). Equivalently (1) follows directly from the multivariate MacMahon master theorem. Coefficients in (1) are integers by its geometric expansion.

Apply x=v_1-w, y=v_2-w, z=w. The integer linear transformation has integer inverse. Define

    A=1+w^2-2w^3, B=1+2w, C=2w^2,
    F'=F(v_1-w,v_2-w,w)=1/(A-B v_1 v_2+C(v_1+v_2)).

For a,b,c>=0, the transformed derivative a!b!c![v_1^a v_2^b w^c] F' is an **integer** linear combination of p(i,j,k) of the same total order n: explicitly the coefficient of p(a+i,b+j,c-i-j) is (-1)^(i+j) c!/(i!j!(c-i-j)!) for i,j>=0,i+j<=c. Hence its valuation gives an upper bound on g(n). Indeed rank-two graphs without isolates are complete tripartite, and tripartites of rank zero (only one nonempty part) have zero permanent for positive n. This upper-bound argument needs no assertion that a particular transformed coefficient is itself a graph permanent.

For a<=b put d=b-a. Direct expansion in v_1,v_2 gives

    [v_1^a v_2^b] F'
      =sum_{l=0}^a (b+l)!/((a-l)!l!(d+l)!)
                     (-C)^(d+2l) B^(a-l) A^(-(b+l+1)).           (2)

Here l counts factors -C v_1; there are d+l factors -C v_2 and a-l factors B v_1 v_2. Their multinomial is the displayed quotient. All series in w have integer coefficients since A has constant term one.

## 3. Largest maximizing borrow

Write P=2^J, m=P-1, E=h-m (so 1<=E<=P). For a largest borrowed maximizing u, its boundary has bit position t>=2 and gain `t-2u-v2(u)>=0`, so `u<=t/2` and `2u<2^t`. If t<J, q0=E-u is positive with v2(q0)=t. If t=J, q0=0 and x=m. Take

    a=m-2u, b=m, c=2(E+u)+eps, d=2u.                            (3)

These are nonnegative and total n. We prove that the ordinary coefficient `[v_1^a v_2^b w^c] F'` has valuation

    d+J-t+eps.                                                   (4)

For l>=1 in (2), Legendre's digit formula gives exactly

    v2((m+l)!/((m-d-l)!l!(d+l)!))
      =J+s(l)-s(m+l)=J-v2(l).

Indeed s(m-d-l)=J-s(d+l), and m+l=P+l-1. Thus the power (-C)^(d+2l) makes the valuation at least d+J+2l-v2(l)>=d+J+2, strictly larger than (4). The remaining series are integral. For l=0 the multinomial binom(m,d) is odd. Factoring out (-2)^d leaves the coefficient of degree c-2d=2q0+eps in

    B^a A^(-P).

Expand `A^(-P)=sum_{q>=0}(-1)^q binom(P+q-1,q)(w^2-2w^3)^q`. For 1<=q<=P,

    v2(binom(P+q-1,q))=J-v2(q),

since binom(P+q-1,q-1) is odd and multiplying by P/q gives the desired binomial. If q=q0>0 the degree-2q0 coefficient has precisely this valuation, with all other factors constant. For eps=1 the next coefficient adds the factor `2(a-q0)`, odd after division by 2 because a is odd and q0 is even. This gives (4) from q=q0. If q0=0 only q=0 can contribute, and [w^eps] B^a has valuation eps, giving (4) also for t=J.

Suppose q0>0 and q=q0-k>0, k>=1. Every extra power of w beyond 2q, supplied by B^a or the cubic term in the q-th power, costs a factor 2. Thus after (-2)^d its valuation is at least `d+J-v2(q)+2k+eps`. If this were <=(4), t'=v2(q) would satisfy `t'>=t+2k`. Then k is divisible by 2^t (as q and q0 are), and v=u+k has v2(v)=v2(u), with `v<=t'/2<2^t'`. Since E-v=q has v2=t'<J, the low t' bits of h are v-1 and bit t' is set. Thus v is another boundary borrow, with gain

    t'-2v-v2(v) >= t-2u-v2(u),

contradicting maximality or the choice of largest maximizing u. If q=0, the valuation is at least d+2q0+eps. Competition with (4) would give `J-2E>=t-2u`; since E=u+q0 and q0 is divisible by 2^t, v2(E)=v2(u), and the top boundary borrow E would again have equal or larger gain and be larger than u. Therefore all q<q0 are strictly inferior. This proves (4), without cancellation assumptions.

The derivative factorial valuation is n-s(a)-s(b)-s(c). For (3), `s(a)=J-s(u), s(b)=J`, and `s(c)=s(q0)+s(u)+eps` because E+u=q0+2u and 2u<2^t. If t<J, `s(q0)=s(x)-t`, since x has exactly t trailing ones and q0=x-m. Hence the total saving of the transformed derivative is

    s(a)+s(b)+s(c)-(d+J-t+eps)
      = J+s(x)-2u = D(x)-2u = M-s(u).

If t=J, q0=0 and x=m has D(x)=2J; the same calculation gives M-s(u). By the integer derivative combination, g(n)<=n-M+s(u). This proves T8a.

## 4. Unique even boundary at odd order

Let h even and X={h}. Then h has exactly one trailing zero: if v2(h)=t>=2, the boundary at its first set bit has u=1 and gain t-2>=0, contradicting uniqueness. Thus h=2 mod 4. For h=2 T6 suffices; assume J>=2. Set P=2^J, E=h-P+1=3 mod 4, R=E+1, r=v2(R)>=2. Here 0<R<=P. Take transformed exponents

    a=P-3, b=P-2, c=2E+4, d=1,

of total n=2h+1. We claim the ordinary transformed coefficient has valuation `J+2-r`.

In (2) l=0 has multinomial b with v2(b)=1, and (-C)^1 adds one more factor 2. The remaining coefficient is degree c-2=2R in

    B^(P-3) A^(-(P-1))=B^(P-3) A A^(-P).

The q=R term in the expansion of A^(-P) has valuation J-r and supplies degree 2R with all other factors constant. This is valid even R=P by the binomial valuation above. For q=R-k>0 with k>=1, the extra degree 2k costs at least max(0,2k-2) factors of 2, because the single outside factor A has degree-2 term of valuation 0 and degree-3 term of valuation 1; each extra degree from B or the cubic choices in the q-th power costs one. Thus this term has valuation at least `J-v2(q)+max(0,2k-2)` before the two outside factors of 2.

If k is not divisible by 2^r, v2(q)=v2(k)<r, strictly inferior. Otherwise competition requires t'=v2(q)>=r+2k-2. Put u=k-1 (odd). Then q=E-u and t'>=r+2u>2u. As u<2^t' and t'<J, h has low t' bits u-1 and bit t' set, a boundary of positive gain t'-2u, impossible. The q=0 term costs at least 2R-2=2E; competition would imply J-2E>=r>0, the positive gain of the top boundary E (odd), also impossible. So l=0 has valuation precisely J+2-r.

For l=1 the multinomial `(P-3)(P-2)(P-1)/2` is odd, and (-C)^3 costs 3. The remaining coefficient is degree 2(E-1) in `B^(P-4) A^(-P)`. If q=E-1-k>0, its contribution has valuation at least `3+J-v2(q)+2k`. Competition would require t'=v2(q)>=r+1+2k. Set u=k+1, so t'>=2u+1, q=E-u and u is odd; it again identifies a positive-gain boundary, contradiction. If q=0, its valuation is at least 2E+1, and competition would imply J-2E>=r-1>0, impossible.

Finally for l>=2 the consecutive numerator factors in the multinomial range from P-2-l to P-2+l and contain P. Their valuation is `J+v2((l+2)!)+v2((l-2)!)`, using v2(P±j)=v2(j) for 0<j<P. Subtracting v2(l!)+v2((l+1)!) gives `J+v2(l+2)-v2(l(l-1))`. Together with (-C)^(1+2l) this is at least `J+1+2l-floor(log2 l)>J+2-r`. These arguments cover every l in (2); absent terms with negative degree are zero. The claimed coefficient valuation is proved.

For the chosen a,b, both digit counts equal J-1; s(c)=s(E+2)=s(E)+2-r=s(h)+2-r (E has r trailing ones, and h is even). The saving of the transformed derivative is therefore

    2J+s(h)-r-(J+2-r)=J+s(h)-2=D(h)-2=M-2.

This gives g(n)<=n-M+2. T7 gives the matching universal lower n-M+1 in this case; T8b follows.

## 5. Reproduction and limits

`python3 sims/rank2_excess_bound_agent23.py` computes transformed coefficients modulo a sufficient power of two using (2) and truncated polynomial powers; an independent exact derivative combination using six-flow permanents checks the transformation on small inputs. It checks every relevant h<=160 and sparse orders with up to 200 leading bits without enumeration in n. Output:

    PASS 300 exact derivative comparisons; 92 small borrowed witnesses; 37 unique-even witnesses; 160 huge-order witnesses

The valuation bounds and transformation are analytic. The transformed coefficients certify existence of an original graph with at most the claimed valuation, not its particular part sizes. T7 plus T8 resolves all residuals with power-of-two largest maximizing borrow; other ties and the distinction between +1 and +2 in the remaining odd-order case are still open. No Lean certificate or independent review of T8 is claimed.
