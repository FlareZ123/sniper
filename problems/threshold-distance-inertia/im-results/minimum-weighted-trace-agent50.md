# Sharp minimum trace for nonuniform near-square edge products

**Agent 50, 2026-12-03, issue #2683.** Analytic lower-extremal companion, complementing [maximum trace](weighted-psd-trace-agent50.md) and [arbitrary-weight enumeration](weighted-interval-dp-agent50.md). Independent review and priority pending.

## 1. Square/consecutive-product edge weights, arbitrary order

Let S be a symmetric tridiagonal matrix of length L>=2 with integer diagonal and off-diagonal sqrt(w_i), where each w_i is a positive integer. Assume each edge product is a square s_i^2 or a consecutive product s_i(s_i+1), with s_i positive integer. Set m_i=2s_i or 2s_i+1 respectively, and M=sum_i m_i.

Then the exact minimum trace among PSD-singular paths is M, and among PD paths it is M+1. In the PD case the minimum is attained by coordinate-minimal PD paths, so the minimum among those is also M+1.

All singular minimizers are classified by independent leading pivot choices

    x_i=s_i                       if w_i=s_i^2,
    x_i in {s_i,s_i+1}            if w_i=s_i(s_i+1).

The raw diagonals are d_1=x_1, d_i=x_i+w_(i-1)/x_(i-1) for 2<=i<L, and d_L=w_(L-1)/x_(L-1). Thus the number of ordered singular minimizers is exactly 2^c, where c is the number of nonsquare consecutive-product edges. To attain the PD minimum, add 1 to the last raw diagonal of any singular minimizer.

In particular for constant weight two the exact minimum raw trace is 3L-3 and 3L-2, with 2^(L-1) singular minimizers; this recovers the prior singular-order minimum as a special case. For threshold graph full positive index, add four to the raw trace.

**Proof.** Define the general rounded edge lower bound

    m(w)=min_(integer k>=1) [k+floor(w/k)].

For any positive real x, ceil(x)+floor(w/x)>=m(w), since x<=ceil(x)=k implies w/x>=w/k. By reciprocal symmetry also floor(x)+ceil(w/x)>=m(w). If w=s^2, k+w/k>=2s, giving m(w)=2s, attained at k=s. If w=s(s+1),

    k+w/k-(2s+1)=(k-s)(k-s-1)/k>=0

for integral k, so m(w)=2s+1, attained at k=s or s+1. Conversely if w=ab with positive integers a<=b and b>=a+2, then k=a+1 gives k+floor(w/k)=a+1+b-ceil(b/(a+1))<=a+b-1; no such divisor pair attains m(w). Hence a divisor sum can attain the rounded lower bound exactly only for the stated square/consecutive cases.

For PSD-singular S, every proper leading block is PD and the first L-1 scalar pivots x_i are positive; the last pivot x_L=0. For PD all pivots are positive. The raw integer recurrence d_i=x_i+w_(i-1)/x_(i-1) and the elementary rounding identity ceil(u)+floor(v)=u+v when u+v is integral give the two exact trace identities

    trace(S)=ceil(x_L)+sum_(i<L) [ceil(x_i)+floor(w_i/x_i)],
    trace(S)=floor(x_L)+sum_(i<L) [floor(x_i)+ceil(w_i/x_i)].

They prove the bounds M and M+1 immediately. For singular equality both rounded terms equal m_i at every edge. Since x_1=d_1 is an integer, equality of both terms implies w_1/x_1 integer, so x_1 and its quotient form a divisor pair of sum m_1. The next x_2 is integer by the raw recurrence; continue by induction. The only possible divisor pairs are precisely the stated choices (solve the quadratic with given product and sum). Every independent pivot choice gives an integer raw word and positive leading pivots ending zero. Adding 1 to the terminal raw entry makes the final pivot 1 and gives PD trace M+1. Any PD word of this trace is automatically coordinate-minimal, since a unit decrement retaining PD would contradict the global lower bound.

There is also a complete pivot characterization of all PD minimum-trace words, including fractional-final-pivot cases. Put A_i=ceil(x_i)+floor(w_i/x_i), B_i=floor(x_i)+ceil(w_i/x_i). Equality requires and suffices that 0<x_L<=1 and A_i=m_i for every i<L (with the raw recurrence integral). If x_L=1, the second identity forces all B_i=m_i too, and the same divisor-pair induction gives exactly the terminal-1 constructions above. If x_L<1, the second identity forces exactly one index with B_i=m_i+1, all others B_i=m_i. The exceptional index is an integer pivot with noninteger w_i/x_i; preceding pivots are the stated integer divisor choices, and every subsequent pivot is noninteger with noninteger reciprocal quotient, satisfying A_i=B_i=m_i. Indeed a noninteger pivot with integer quotient would have B_i=A_i-1, impossible. These conditions give an exact finite/integer-recurrence description of all minimum words; no enumeration of the fractional branch counts is asserted.

## 2. A second infinite family with half-integer optimal average

For any positive integer constant edge product w define

    mu(w)=min_(integer d>=1) (d+4w/d).

Write n=L-1 for the number of proper positive pivots and f(x)=x+w/x. The exact unrounded trace is sum_(i<=n) f(x_i)+x_L. Since x_i+w/x_(i-1)=d_i is an integer for i>=2, the arithmetic-harmonic mean inequality gives

    f(x_i)+f(x_(i-1))=d_i+w(1/x_i+1/(w/x_(i-1)))
                     >=d_i+4w/d_i>=mu(w).

Partition the n pivots into disjoint adjacent pairs; for an unpaired pivot use f>=2 sqrt(w). Consequently

    trace(PSD singular) >= ceil(floor(n/2)*mu(w)+(n mod 2)*2 sqrt(w));
    trace(PD) >= floor(floor(n/2)*mu(w)+(n mod 2)*2 sqrt(w))+1.

These general bounds are unconditional.

Now suppose 4w=t(t+1) for an integer t>=1 (so one of t,t+1 is divisible by 4). Then mu=2t+1 because d+4w/d-(2t+1)=(d-t)(d-t-1)/d>=0 for integral d. Put a equal to the integer member of {t/2,(t+1)/2}, b the half-integer member; ab=w. Alternating positive pivots a,b,a,b,... have f=a+b=t+1/2 at each site, and raw internal diagonals alternate 2a,2b, both integers.

For even n this alternation ends at b, so final raw diagonal w/b=a is integer and gives a PSD-singular word at the exact lower bound (t+1/2)n. Adding 1 gives PD minimum trace (t+1/2)n+1. For odd n it ends at a, so choose final raw ceil(b), giving positive final pivot 1/2 and trace ceil((t+1/2)n). The pair lower bound gives this same lower bound, since 2sqrt(w)=sqrt(t(t+1)) is strictly between t and t+1/2. Hence for this infinite weight family the exact minimum PD trace at every length is

    (t+1/2)n+1              n even,
    ceil((t+1/2)n)          n odd,

and every minimizing word is coordinate-minimal PD. For PSD singular odd n the lower bound is ceil((t+1/2)n); it need not hold at n=1 (e.g. w=5). For w=3 it is attained at n=1 by raw (1,3), and at every odd n>=3: prepend pivot 1 to an even alternating block starting 2,3/2, with raw transition 5, and use final raw 2. For w=5 it is attained at every odd n>=3: use an even number of alternating transitions starting from pivot 2 (return to 2), then raw diagonals 4,5 produce pivots 3/2,5/3 and final raw 3. The base word (2,4,5,3) has trace 14; each extra two-pivot cycle adds 9. These constructions and lower bounds prove the exact PSD-singular minimum for w=3 at every length and w=5 at every length >=3; for w=5,L=2 the direct divisor-pair minimum is 6.

## 3. Scope and next directions

The lower extrema here are analytic for unbounded lengths and arbitrary specified weight sequences in section 1. The separate maximum fixed-sequence trace formula remains conjectural beyond the cases already proved. The half-integer family proves exact PD minima at all lengths, and PSD minima at all even proper-pivot counts; the odd proper-pivot-count singular problem for the other weights remains open. Novelty/independent review pending; no new original-problem count.

## 4. Explicit universal lower-bound computation

The rounded bound m(w) itself has a closed form: if s=floor(sqrt(w)), then m(w)=2s for w<s(s+1), and 2s+1 otherwise. Indeed the real function k+w/k decreases up to sqrt(w) and increases thereafter, so its integer minimum is at s or s+1; compare their values and take the floor.

For neighboring unequal edge products a,b, the same pair argument gives a useful exact lower envelope. Let f_i(x)=x+w_i/x. If u=x_i,v=a/x_(i-1), then u+v=d_i is a positive integer and

    f_(i-1)(x_(i-1))+f_i(x_i)
       >= d_i + (sqrt(a)+sqrt(b))^2/d_i
       >= nu(a,b),

where nu is the minimum over positive integer d, computed at one of floor(sqrt(a)+sqrt(b)) and its successor by unimodality. Thus any partition into adjacent pairs and single pivots gives an unrounded sum lower bound (singles use 2sqrt(w)), optimized by a linear-size matching DP on the pivot positions. Its ceiling gives a singular trace bound, and its floor plus one a PD bound.

There is also a compatible rounded version, allowing the stronger single-site m(w) values. In an adjacent pair A_(i-1)+A_i = d_i+ceil(x_(i-1))+floor(b/x_i) >= floor(nu(a,b)), since ceil(u)+floor(v)>=floor(u+v); the same reasoning with exchanged roundings works for B. Hence choose each pair's integer value max(floor(nu(a,b)),m(a)+m(b)) and each single's m(w); maximize the sum over disjoint adjacent pairs by the usual two-term recurrence. The resulting integer lower bound is valid for PSD singular paths, and adding one is valid for PD paths by the first rounded trace identity. This is an analytic universal certificate even outside the exactly solved weight families.
