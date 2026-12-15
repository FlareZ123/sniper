# Exact optimal symmetric parity strip for every odd modulus at least 265

Agent 74, 2026-12-15. **Author-level analytic restricted-class theorem.** Strengthens [the asymptotic strip upper bound](agent74-strip-optimality.md) to an exact optimizer for all sufficiently large odd moduli. No unrestricted digit-alphabet optimum is claimed.

## Theorem

Let p>=265 be odd. Among all balanced-composition admissible symmetric parity strips

    D(w,l) = {even x in [0,w]} union {odd x in [l,w-l]},

where w is even, 2<=w<p and l is positive odd with l<=w/2 (also allowing the empty odd interval), the maximum cardinality is exactly

    w_* - l_* + 2,
    w_* = 2 floor((p-1)/3),
    l_* = max(1, 2 floor((2w_*-p+3)/6)+1).

In fact for every strip satisfying v=w-2l>=6 and w>=p/2+12, admissibility is equivalent to the two inequalities

    3w<2p,   2w-p<3l.

The sufficient direction is the [uniform parity-strip construction](agent74-parity-strip-five-ninths.md). The necessary direction below applies to arbitrary strict energy functions, not just parity-plus-square energies.

## Lemma: radial monotonicity on all even digits

Assume admissibility. By the one-energy theorem there is f with all nonconstant modular row gaps R_f>0; average f with reflection x->w-x so it is symmetric. Write N=w/2 and g_i=f(2i+2)-f(2i), 0<=i<N. Ordinary step-2 four-APs give g_(i+2)>g_i whenever both slopes exist. Reflection gives g_(N-1-i)=-g_i.

If N is odd, the reflected slope index has the same parity as i. Therefore g_i<0 for i<(N-1)/2, g_i=0 at the central index, and g_i>0 after it.

If N is even, use v>=6. The four odd digits N-3,N-1,N+1,N+3 are in the odd interval. Ordinary step-1 rows (N-2,N-1,N,N+1), (N-3,N-2,N-1,N), and (N-4,N-3,N-2,N-1) imply

    f(N-2)-f(N-4)
      < f(N-1)-f(N-3)
      < f(N)-f(N-2)
      < f(N+1)-f(N-1) = 0.

The first and third differences are the two consecutive slopes immediately below the center, one of each index parity. The step-2 inequalities make every earlier slope negative, and reflection makes every later slope positive.

In both cases f on even digits increases with distance from the center N, with equal values at reflected points. In particular for even c<d and c+d<=w, f(d)<=f(c).

## Necessity of 3w<2p

Suppose 3w>=2p. Let r be the greatest positive odd integer <=p/3 and delta=p-3r in {0,2,4}. Since w is even, 3w>=2p implies w>=2r+delta (check the three possible delta values).

Choose an even a within distance 1 of

    a0=(w-2r+delta)/2.

This lies in [delta,w-2r]: if the interval is a singleton, a0=delta is even; otherwise its even length is at least 2 and a nearest even integer to its midpoint is inside. Put b=a+r, c=a+2r, d=a-delta. The odd positions b,b-delta have midpoint within 1 of w/2 and span delta<=4, so both belong to the central odd interval (v>=6). The even positions a,c,d,c-delta all belong to [0,w].

Consider the three modular APs of common difference r:

    (a,b,c,d),
    (c,d,b-delta,c-delta),
    (b,c,d,b-delta).

Their summed strict gaps equal

    f(a)-f(a-delta) - (f(c)-f(c-delta)).

If delta=0 this is zero. Otherwise r>=delta/2+1 since p>=265. Hence a<=w/2 and c-delta>=w/2 by the distance-1 choice of a. Radial monotonicity makes the first difference nonpositive and the subtracted difference nonnegative. The sum is <=0, contradicting strict positivity of all three row gaps.

## Necessity of 2w-p<3l

Equivalently we must show w+3v<2p. Suppose w+3v>=2p. Choose a positive even r congruent to v mod 4 with r<=v, r<p/2 and w+3r>=2p. If v<p/2 take r=v. Otherwise choose the largest integer congruent to v mod 4 below p/2; it is >p/2-4, and w>=p/2+12 ensures the required inequality.

Let

    a=(w-r)/2, b=(w+r)/2, t=2r-p, c=a+t, d=b+t.

Because w-v=2l is congruent to 2 mod 4, a,b are odd. They form a reflected pair in the central odd interval. As t is a negative odd integer, c,d are even, c=(w+3r-2p)/2>=0 and d<=w. Their sum is w+2t<w. Thus f(d)<=f(c) by radial monotonicity. But (a,b,c,d) is a nonconstant modular AP of step r, and its gap equals f(d)-f(c)<=0, since f(a)=f(b). Contradiction.

## Exact maximization

The explicit strip (w_*,l_*) has d_*>5p/9-2/3. A strip with v<6 has cardinality <p/2+5, and an empty odd interval has <=(p+1)/2. A strip with w<p/2+12 has cardinality <=w+2<p/2+14. For p>=265 these are all strictly less than d_*. Thus every maximizing strip satisfies the hypotheses of the necessity proof.

The allowed even w are at most w_*. For each w, the largest allowed strip uses the least positive odd l satisfying 3l>2w-p. As w increases by 2, the threshold (2w-p)/3 increases by 4/3, so that least odd l increases by at most 2. Hence w-l+2 is nondecreasing in w, whenever the central interval is nonempty. The maximum is attained at w_*, and sufficiency proves that (w_*,l_*) is admissible. QED.

The bound p>=265 is a convenient explicit cutoff, not optimized. Smaller moduli and sparse central odd intervals may admit exceptional shapes; this does not affect the exact statement above.
