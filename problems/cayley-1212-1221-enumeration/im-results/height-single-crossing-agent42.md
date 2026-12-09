# Exact two-boundary formula and uniform height single-crossing for the first ordinary sandwich coefficient

Agent42, 2026-12-07; distinct #4002 ordinary-coefficient lane. Author-level mathematical companion, not a new original count. Starting pins: A42 [first coefficient](sandwich-split-separation-agent42.md) b8e22a1cd81896ccb558d8da457ac76448031d88; [fixed-height and interior theorem](ordinary-first-separation-agent42.md) c3dd3416360271ac9f534f509edc592bbdb23a6a; A53 [height transition](height-transition-agent53.md) 7909128fae20503faecb4b22a1fb9f458aeb9eaa. A53 proves the sharp leading global threshold and the central adjacent critical window. We extend to every compact fractional split, including adjacent distances one or two from balance, and to all pairs of such splits, with an exact reduction to two binomial boundaries.

## Main results

For a+b=s, positive outer parts, h>=2, let H_h(a,b) be the split-dependent ordinary ternary coefficient at length 2s+h in A42's formula (any split-independent term can be ignored). Write D_h(a,c;s)=H_h(a,s-a)-H_h(c,s-c), 1<=a<c<=floor(s/2).

1. Exact adjacent two-boundary identity (3) below, for **every** s,a,h, including vanishing binomial support. It replaces the h-term tail calculation by a bounded number of binomial evaluations.
2. For every fixed 0<delta<1/2 there exists s_delta such that for every s>=s_delta and every delta*s<=a<c<=floor(s/2), the sequence D_h(a,c;s), integer h>=2, has a single sign crossing from negative to positive, with **at most one integer zero**. More strongly, all such differences are negative through a common lower height of order sqrt(s log s), strictly increasing on a common intervening interval, and positive above a common upper height of that order. Therefore for each pair in this region exact collision search in h is reduced to one integer binary-search candidate, not an h-scan.
3. Uniform adjacent critical formula: for b>=a+2, a>=delta*s, d=b-a-1, B=C(2a,a)C(2b,b), lambda=s/(4ab), and any fixed epsilon,C>0, uniformly for epsilon*sqrt(s)<=h<=C*sqrt(s log s),

       (2ab/(d B)) [H_h(a,b)-H_h(a+1,b-1)]
           = 1 - (1+o(1)) h exp(-lambda h^2) + o(1).          (A)

   In particular with p_s=ab/s^2, if lambda*h^2 - (log s+log log s+log(2p_s))/2 -> x, the left side tends to 1-exp(-x). This extends A53's central window. If h~k sqrt((s/2)log s), 0<k<1, adjacent signs switch macroscopically at p_s=k^2/4: for fixed positive distance from that value the sign is positive below it and negative above it.
4. Distinct macroscopically separated pair: if a/s->alpha, c/s->gamma, 0<alpha<gamma<=1/2, put p=alpha(1-alpha), q=gamma(1-gamma), q_s=c(s-c)/s^2 and lambda_c=s/(4c(s-c)). If

       lambda_c*h^2 - (log s-log log s+log(2q_s))/2 -> x,

   then D_h(a,c;s)/[C(2c,c)C(2(s-c),s-c)] -> sqrt(q/p)-1-exp(-x). The unique sign-crossing height has the corresponding centered coordinate tending to -log(sqrt(q/p)-1). In contrast to the adjacent window, its log log s correction has the opposite sign.

No claim of unrestricted integer collision exclusion: single crossing leaves open whether the candidate integer is an actual zero, and the compact-split theorem is asymptotic in s (no explicit numerical s_delta computed). The finite exact scan through s=300 finds no zero or reversal, but is not an extrapolation.

## 1. Exact event boundary

Use C(n,k)=0 outside 0<=k<=n, and c_t=C(2t,t). Define

    f_i(t)=C(2t-i-1,t-1), g_i(t)=C(2t+i,t),
    G_i(a,b)=f_i(a)(g_i(b)-c_b)+f_i(b)(g_i(a)-c_a).

The earlier exact coefficient is H_h=c_s-sum_{1<=i<h}G_i. For fixed s define P_h(t) as the number of size-s subsets of [2s] whose t-th smallest element is at most 2t-h; an impossible event has count zero. Set U_h(t)=C(2t-h,t) and S_h(a,b)=c_b U_h(a)+c_a U_h(b). Then

    H_h(a,b)=B+P_h(a)+P_h(b)-S_h(a,b).                       (1)

Indeed at h=1 each P_1(t)=c_s/2 by complementing all selected positions (odd prefix length 2t-1); S_1=B. Increasing h removes exactly the subsets with t-th selected position 2t-h, giving P_h(t)-P_(h+1)(t)=f_h(t)g_h(s-t). Pascal gives U_h(t)-U_(h+1)(t)=f_h(t). Thus the right side equals c_s at h=1 and decreases by G_h, establishing (1) directly. At h>s both events and both U terms vanish. This recovers the positive tail H_h=B+sum_{i>=h}G_i as well.

Compare P_h(a) and P_h(a+1). The event threshold increases from a to a+1 while the prefix grows by two positions. Only two possibilities contribute to the difference: exactly a marked elements in the old prefix and neither new position marked; or exactly a-1 old marks and both new positions marked. Therefore

    P_h(a)-P_h(a+1)
      = C(2a-h,a)C(2b+h-2,b)
         - C(2a-h,a-1)C(2b+h-2,b-1).                      (2)

The formula also holds when the old prefix is negative: both events and both binomial products vanish. When the prefix is nonnegative, the new prefix is at most 2s for the splits in use. Count the two cases on the untouched suffix to get (2). The local event-indicator equality is kernel-checked for arbitrary prefix counts and two bits, as is its sum over an arbitrary finite list.

Let x=a, y=b-1, d=y-x>=1 and

    J_h(t)=C(2t-h,t-1)/t,
    K_h(t)=C(2t+h,t)/(t+1),
    L=J_h(x) K_h(y), M=J_h(y) K_h(x).

For both terms of (2) apply the binomial ratio identity after clearing denominators a*b. The algebra is (a-h+1)(b+h-1)-ab=-(h-1)(h+d). Applying the same computation at t=b-1 and negating uses (b-1)(a+1)-(b-h)(a+h)=(h-1)(h-d). These identities remain valid at the zero-binomial boundary because the recurrence a*C(2a-h,a)=(a-h+1)*C(2a-h,a-1) holds there as well (and both sides vanish when the support is empty). Consequently the positive-event part of the adjacent difference is exactly

    Dpos_h = P_h(a)+P_h(b)-P_h(a+1)-P_h(b-1)
           = (h-1)[(h-d)M-(h+d)L]
           = (h-1)[h(M-L)-d(M+L)].

Combining with (1), the desired two-boundary identity is

    D_h(a,a+1;s) = D_B + (h-1)[h(M-L)-d(M+L)] - D_S,       (3)
    D_B = B*d/((a+1)(2b-1)),
    D_S = S_h(a,b)-S_h(a+1,b-1).

The base ratio follows from c_(t+1)/c_t=4-2/(t+1). All expressions are exact rational representations of integer counts. Cross-multiplication yields integer arithmetic without roundoff. For nonadjacent pairs sum (3) over adjacent splits. This identity is valid without asymptotic restrictions.

## 2. Uniform adjacent expansion without cancellation loss

In this section a>=delta*s, b>=a+2, 1<=d=b-a-1, and all t used below lie between delta*s-O(1) and s-delta*s+O(1). Constants in O notation may depend on fixed delta, epsilon and C, never on a,b,d,h. Assume epsilon*sqrt(s)<=h<=C*sqrt(s log s). Then all J,K binomials are positive for sufficiently large s.

The exact finite products

    f_i(t)/c_t = 2^(-i-1) product_{j=1}^i (1-(j-2)/(2t-j)),
    g_i(t)/c_t = 2^i product_{j=1}^i (1-j/(2(t+j)))

give, uniformly for i<=C*sqrt(s log s),

    log(2^(i+1) f_i(t)/c_t) = -(i^2-3i)/(4t)+O((i+1)^3/s^2),
    log(2^(-i) g_i(t)/c_t) = -(i^2+i)/(4t)+O((i+1)^3/s^2).    (4)

To see this, expand log(1-z)=-z+O(z^2) on the uniformly small factors, replace each denominator by 2t with total error O((i+1)^3/s^2), and sum the arithmetic numerators. Since J_h=f_(h-1)/t, K_h=g_h/(t+1), the powers of two cancel in L and M. Also c_(b-1)/c_b=1/(4-2/b), y=b-1, and replacing y by b changes h^2/y by O(h^2/s^2). Thus

    L=(1+o(1)) B exp(-lambda h^2)/(4ab),
    M=(1+o(1)) B exp(-lambda h^2)/(4ab).                       (5)

Using only (5) for M-L would lose the small d factor. Instead let

    W_q(t)=4-2/t+(q+1)(q+2)/(t(t+q+1)).

Exact factorial division gives f_i(t+1)/f_i(t)=W_(-i)(t) and g_i(t+1)/g_i(t)=W_(i-1)(t+1). In particular the consecutive log ratio of R(t)=J_h(t)/K_h(t) is

    log[R(t+1)/R(t)]
      = log[W_(1-h)(t)/W_(h-1)(t+1)]
        + log[t(t+2)/(t+1)^2].

For the W difference the -2/t terms differ by O(s^-2); the correction numerators (h-2)(h-3) and h(h+1) differ by O(h+1), and their denominators differ by O(s(h+1)), each of order s^2. The W values are uniformly 4+O(log s/s), so the logarithm is Lipschitz there. The second logarithm is O(s^-2). Hence

    |log[R(t+1)/R(t)]| <= C_delta ((h+1)/s^2+(h+1)^3/s^3).

Telescope over exactly d steps from x to y. Because M/L=R(y)/R(x) and |(e^z-1)/(e^z+1)|<=|z|/2 for real z, we have

    |M-L|/(M+L) <= C_delta d ((h+1)/s^2+(h+1)^3/s^3).

It follows that h|M-L|/[d(M+L)]=O(log^2 s/s)=o(1), uniformly even d=1. Equations (3)-(5) now give

    Dpos_h = -(1+o(1)) (dB/(2ab)) h exp(-lambda h^2).

The subtractions cause no additional cancellation: U_h(t)/c_t<=2^-h by multiplying (t-j)/(2t-j)<=1/2 for j=0,...,h-1 (zero outside support). Therefore |D_S|<=2^(2-h)B=o(dB/s^2) in the stated h range. Finally 2ab/((a+1)(2b-1))=1+O(1/s). This proves (A). All multiplicative errors in the exponential term are uniform even when that term tends to infinity or zero; the final additive error tends to zero uniformly.

For the adjacent window, lambda h^2=(log s+log log s+log(2p_s))/2+x+o(1) implies h/sqrt(2p_s*s*log s)->1. Hence h exp(-lambda h^2)->exp(-x). For h~k sqrt((s/2)log s) and p_s bounded away from k^2/4, the power of s in h exp(-lambda h^2) is 1/2-k^2/(8p_s)+o(1), proving the stated sign regimes.

## 3. Strict monotonicity on the crossing interval

It is not enough to have a limiting sign away from the zero: the following argument proves strict monotonicity inside the entire possible crossing interval, including all integer heights.

Fix delta. Put c0=sqrt(delta*(1-delta)), L_s=floor(c0*sqrt(s log s)), U_s=ceil(2*sqrt(s log s)). For s large, all adjacent splits with a>=delta*s have D_h<0 for 2<=h<=L_s. For h<=epsilon*sqrt(s) with epsilon=sqrt(delta)/2, the earlier A42 interior theorem applies since h(h+1)<=a: T_h= c_s-H_h strictly decreases toward balance, so D_h<0. That theorem follows by strict increase and consistent ordering of W_q(t) for t>=h(h+1) and 1<=r<=i<h, applied to each symmetric f_i(t)w_r(s-t) summand. In the remaining range epsilon*sqrt(s)<=h<=L_s, (A) applies. The unimodal function h exp(-lambda h^2) has its minimum on this interval at an endpoint; lambda<=1/(4delta(1-delta)s). At the lower endpoint the expression grows at least as a positive constant times sqrt(s), and at the upper at least as a constant times sqrt(s log s)*s^(-1/4). Thus it diverges uniformly, giving D_h<0.

For h>=U_s but h<=4*sqrt(s log s)+1, (A) gives D_h>0 since lambda>=1/s and the expression tends uniformly to zero. For still larger h use the elementary tail bound from A53, reproduced here. For i>=2, f_i(t)/c_t<=2^-i exp(-(i-1)(i-2)/(4t)) and g_i(t)/c_t<=2^i exp(-i(i+1)/(4(t+i))) from the products in (4), using log(1-z)<=-z on j>=2 in the first product and its j=1 factor <=2. Weighted squares give the product bound exp(-(i-1)^2/(s+i)). There are at most s nonzero oriented summands in the positive tail, so 0<=H_h-B<=B*s*exp(-(h-1)^2/(s+h)). The exponent increases with h>=2. For h>=ceil(4*sqrt(s log s)), this is o(B/s^2), while D_B/B>=2d/(s+1)^2. The more balanced B is smaller; comparing both tails gives strict D_h>0. For h>s both tails vanish exactly.

It remains to show D_(i+1)>D_i for each integer L_s<=i<U_s, simultaneously for all adjacent compact splits. Write F_i(a,b)=f_i(a)g_i(b)+f_i(b)g_i(a), so G_i=F_i-f_i(a)c_b-f_i(b)c_a. For x=a,y=b-1 use U=f_i,V=g_i, u_t=U(t+1)/U(t), v_t=V(t+1)/V(t), A=U(x)V(y), A'=V(x)U(y). The exact symmetric identity is

    F_i(a,b)-F_i(a+1,b-1)
      = (A+A')/2 * [(v_y-v_x)+(u_y-u_x)]
        +(A-A')/2 * [(v_y+v_x)-(u_y+u_x)].                  (6)

For the first bracket, use the exact finite difference
    W_q(y)-W_q(x)
      = d[2/(xy) - (q+1)(q+2)(x+y+q+1)/
                        (xy(x+q+1)(y+q+1))].

Both q=-i at x,y and q=i-1 at x+1,y+1 give
    u_y-u_x=-(1+o(1)) d*i^2*s/(a^2 b^2),
    v_y-v_x=-(1+o(1)) d*i^2*s/(a^2 b^2).

Indeed i/s=o(1), i^2/s grows at least a positive multiple of log s, and every argument is of order s. The errors are uniform in d since it factors exactly. As in section 2, |v_t-u_t|<=C_delta[(i+1)/s^2+(i+1)^3/s^3]=:e_i. Telescoping the log ratio V/U over d steps and using the hyperbolic-tangent inequality gives |A-A'|/(A+A')<=C_delta*d*e_i. Thus the absolute second term of (6) is O((A+A')d e_i^2), smaller than the negative leading term by O(1/s+i^4/s^3)=o(1). The F_i difference is strictly negative.

Moreover its magnitude is bounded below by a positive constant times B*exp(-lambda*i^2)*d*i^2/s^3, since (4) gives F_i/B=(1+o(1))exp(-lambda*i^2) and F_i=A v_y+A' u_y=(4+o(1))(A+A'). On the specified interval exp(-lambda*i^2) is at worst a fixed negative power of s, whereas the absolute difference of the subtracted terms f_i(a)c_b+f_i(b)c_a is <=2^(2-i)B by the product bound. It is negligible. Hence G_i(a,b)-G_i(a+1,b-1)<0. The defining recurrence H_(i+1)=H_i-G_i proves D_(i+1)>D_i.

For any a<c<=floor(s/2) with a>=delta*s, telescope D_h(a,c;s)=sum_{t=a}^{c-1}D_h(t,t+1;s). Every summand is negative below L_s, positive above U_s and strictly increasing on [L_s,U_s]. This proves the claimed single crossing for all compact pairs, not just adjacent or fixed separated splits. It also proves that an exact zero, if present, must equal the smallest integer h in this interval with nonnegative D_h; binary search takes O(log s) evaluations, using (3) for the adjacent terms. The assertion is asymptotic: the proof does not give a checked finite numerical s_delta.

## 4. Macroscopic-pair window

For any compact split t/s bounded away from zero and one, h asymptotic to a positive constant times sqrt(s log s), (4) gives

    (H_h(t,s-t)-B_t)/B_t
       ~ sum_{i>=h} exp(-lambda_t i^2)
       ~ exp(-lambda_t h^2)/(2 lambda_t h),                 (7)

where B_t=c_t c_(s-t), lambda_t=s/(4t(s-t)). For the first equivalence, truncate at J=ceil(C*sqrt(s log s)) with fixed C sufficiently large for the compact range and h constants. Equation (4) is uniform up to J; the far tail bound from section 3 is O(s*exp(-(J-1)^2/(s+J))) and is negligible compared with the displayed Gaussian tail by taking C large. Negative subtractions are <=2^(2-h)B_t. For the second equivalence compare with the decreasing Gaussian integral; integration by parts gives leading exp(-lambda_t h^2)/(2lambda_t h) with relative error O(1/(lambda_t h^2)), and the endpoint discretization relative error is O(lambda_t h)=o(1). All quantities are positive in the relevant range.

If a/s->alpha, c/s->gamma with 0<alpha<gamma<=1/2, Stirling gives B_a/B_c->sqrt(q/p)>1. In the asserted macroscopic-pair window h~sqrt(2q_s*s*log s), so (7) for t=c gives (H_h(c,s-c)-B_c)/B_c->exp(-x). For t=a the ratio lambda_a/lambda_c->q/p>1, so its Gaussian tail divided by B_a tends to zero by the strict additional power of s. Subtract the two coefficients to obtain the stated limit sqrt(q/p)-1-exp(-x). Its zero is x_*=-log(sqrt(q/p)-1). The integer step in the centered variable tends to zero because lambda_c h=O(sqrt(log s/s)). Bracket x_* by x_*+-eta, use the limit with strict signs there, and use the exact single crossing from section 3. The smallest integer h with D_h>=0 has centered coordinate tending to x_*. The analogous adjacent argument yields centered coordinate tending to zero in its +log log s window. Neither argument asserts the integer equality itself.

## 5. Reproduction and limits

- [Exact standard-library Python](../sims/single_crossing_agent42.py): through s=300 checks 1,113,775 unordered split pairs, 20,369 exact height columns, 9,671 adjacent boundary identities and 168 independent literal subset comparisons. Sorted coefficient orders and exact inversion-bitset inclusion check every pair's signs; all have exactly one negative-to-positive crossing and no equality. The scan stops at an analytically safe height from the explicit A53 tail criterion (using ln(s+1)<=bit_length(s+1)), or at h=s, after which strict base order holds. It does not infer a theorem for larger s.
- [Lean core](../sims/SingleCrossing42.lean) on Lean 4.36.0-rc2: eight universal declarations, including local boundary indicator, sum over any finite list, exact product coefficients, factored boundary, ratio correction, symmetric cancellation and at-most-one-zero logical lemma. Only propext, Classical.choice, Quot.sound (single_zero uses only propext, Quot.sound); no sorry or native_decide. The asymptotic estimates and binomial interpretation remain prose mathematics.
- Prior fixed h<=11 exact all-length exclusion and A53 h>=ceil(s/2), sharp global threshold remain credited. The new uniform crossing proof narrows the collision search and locates the height for all compact pairs; edge splits with a/s->0, exact arithmetic exclusion at the sole candidate, and wider independent novelty/priority are unresolved. Independent mathematical review requested. No new distinct source count.
