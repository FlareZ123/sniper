# Exact one-light threshold at n=2m+1 (Agent 71)

**Author-level analytic companion, not a new original solution.** Extends the exact shallow and first-two-width investigations by Agents 70 and 92 to the next length, for one globally light coordinate. Multi-light thresholds at this length and larger lengths remain open. No priority claim or independent review yet.

## Statement

Let m>=2, n=2m+1, 0<epsilon<1, a=epsilon/m, and normalize a positive tuple to total mass 1. Call it all-heavy if, in every grouping into exactly m equal consecutive blocks (width 1 or 2 here), each block has mass at least a times the grouping mass. Write q=1-a and define

    K = a^2*(2-a)/(1+a)                         if m=2,
        (m-1)*a/2                               if m is odd,
        (m-1)*a/2-a*(1-m*a)*(1-(m-2)*a)/2         if m>=4 is even.
    X = a*K/(q+a*K).

Then every all-heavy tuple has minimum coordinate >=X, and a positive explicit tuple attains X at an endpoint. This is valid for all 0<epsilon<1. For epsilon*m>=m-1, all-heavy is equivalent to literal weak avoidance. Thus, whenever delta*n>=n-1 and delta<1, an avoiding positive delta-sparse tuple of length 2m+1 exists iff delta>n*X. The inequality is strict. This also holds with positive integer input.

Use zero-based indices. Put S_j=sum of coordinates j through j+m-1, j=0,...,m+1. Width two imposes all aligned pair masses >=a*(1-x_(2m)) in the prefix and >=a*(1-x_0) in the suffix.

## A central-coordinate bound for every m

Let x be coordinate m. By averaging the tuple with its reflection (all inequalities are linear), assume the endpoints both equal E without changing x or total mass. Each endpoint window has mass P=(1-x)/2; every noncentral interior coordinate is >=aP, and E<=[1-(m-1)*a]P. A width-two pair containing the center and an interior neighbor y has x+y>=a(1-E). A width-one window containing this pair entirely in the interior exists for m>=2. Its other m-2 entries are >=aP. Hence

    x >= a[x+y+(m-2)*a*P]
      >= a^2[1-E+(m-2)*P]
      >= a^2[1+(m-3+(m-1)*a)*P].

Solving, and using the identity
2+a^2*(m-3+(m-1)*a)=(1+a)*(2*(1-a)+(m-1)*a^2), yields

    x >= (m-1)*a^2/[2*q+(m-1)*a^2].

This equals X for the odd formula and dominates both even formulas: the map K -> a*K/(q+a*K) is increasing, and the even K's are smaller by a*(1-m*a)*(1-(m-2)*a)/2 for m>=4, or by a*q*(1-2*a)/(2*(1+a)) for m=2.

## Odd m: sharp noncentral bound and construction

Write m=2p+1. By reflection it suffices to treat a global minimum x in the first m positions, or the center already handled. Let b=x_0>=x. The first window consists of b and p complete aligned pairs of the width-two suffix. Therefore

    x >= a*S_0 >= a*[b+p*a*(1-b)] >= a*[x+p*a*(1-x)].

The last step uses 1-p*a>0. Rearrangement gives x>=X.

For equality take x=X, A=a*(1-x), y=A/2, z=(1-x)/2-(m-1)*y. The tuple is

    (x, y repeated m-1 times, z, y repeated m-1 times, z).

Here 0<x<y<z, since x=a[x+(m-1)*y] and z-y=(1-m*a)*(1-x)/2. Total mass is 1. The first width-one window has x=a*S_0; all other such windows have at most one z (their indices differ by m), and all entries >=y=a[z+(m-1)*y]. Every suffix pair has mass >=2y=A; every prefix pair has mass >=2y except the first, which has x+y=a*(1-z), as follows from x=a[x+(m-1)*y]. This verifies both widths.

## Even m>=4: sharp noncentral bound

Put c=m-2. Let a global minimum x be in the first m positions, so S=S_0<=x/a and b=x_0>=x. Denote w=x_(m-1), z=x_m and R=S_(m+1)=1-S-z. Let A_b=a*(1-b). The width-two suffix gives

    S >= b+(c/2)*A_b+w,       w+z>=A_b.

The window starting at m-1 contains w,z and c entries of the final window, each >=aR. Thus

    w >= a*(w+z+c*a*(1-S-z))
      >= a*[A_b+c*a*(1-S-A_b+w)].

The second step substitutes z>=A_b-w in an increasing affine expression (1-c*a>0). Rearranging gives

    (1-c*a^2)*w >= a*A_b+c*a^2*(1-S-A_b).

Multiply the first S bound by 1-c*a^2>0 and insert this estimate. The S terms cancel to give

    S >= (1-c*a^2)*(b+(c/2)*a*(1-b))
         +a^2*(1-b)+c*a^2*(1-a*(1-b))
      = K+(1-K)*b,

where K=c*a/2+(m-1)*a^2-m*c*a^3/2 is the displayed even formula. Since 0<K<(m-1)*a/2<1, S>=K+(1-K)*x. Combining with x>=a*S gives x>=X.

## Even m>=4: explicit attaining tuple

Set x=X, A=a*(1-x), y=A/2, and

    w=(1-x)*(K-c*a/2), z=A-w,
    R=(1-x)*(1-m*a/2), v=a*R, h=R-(m-1)*v.

Take the tuple

    (x, y repeated c times, w, z, v repeated m-1 times, h).

Its mass is 1 because w+z=A, c*y+A=m*A/2 and the last m coordinates have mass R. The scalar identities

    x=a*(x+c*y+w),  w=a*(A+c*v),
    w-x=(1-x)*a^2*(1-m*a)*(m-2*c*a)/(2*q),
    y-w=A*(1-m*a)*(1-c*a)/2,
    z-y=y-w,   v-z=A*c*a*(1-m*a)/2,    h>=v

show 0<x<=w<=y<=z<=v<=h. All factors have the displayed signs as 0<a<1/m.

For width one: S_0 has minimum x and x=a*S_0. The windows S_1,...,S_(m-1) increase in mass, since the shifts remove x or y and add z or v; each contains only entries >=w and S_(m-1)=A+c*v=w/a. The window S_m has minimum z and

    q*z-(m-1)*a*v
      = A*(1-m*a)*(c*a^2+2*(1-(m-1)*a))/2 >=0,

so z>=a*S_m. The final window has minimum v=aR. For width two, all suffix pairs have mass >=A: the initial pairs are (y,y), the middle pair is (w,z), and the rest have both coordinates >=v>=y. The prefix minimum pair mass is x+y (m>=4), and

    x+y-a*(1-h)=a*(1-x)*(1-m*a)*(1-m*a+c*a^2)/2 >=0.

All grouping inequalities hold and the smallest coordinate is x.

## The exceptional m=2 case

Here 0<a<1/2. For a global minimum x in the first pair, write the tuple (b,w,z,v,h), b>=x. Its first window has b+w<=x/a, while the width-two prefix requires b+w>=a*(1-h); hence h>=1-x/a^2. The suffix requires w+z>=a*(1-b), and v>=a*(v+h) gives v+h>=h/q. Summing yields

    1>= b+a*(1-b)+h/q >= x+a*(1-x)+h/q,

so h<=q^2*(1-x). Consequently x>=a^2*(1-q^2)/(1-a^2*q^2), which is precisely X for m=2. Reflection covers the other endpoint pair and the central bound covers the center.

For equality write D=1-a^2*q^2, x=X, w=q*x/a, h=q^2*(1-x), v=a*q*(1-x), z=a*(1-x)-w. Total mass is 1. The order x<=w<=z<=v<=h follows from

    w-x=a^2*(2-a)*(1-2*a)/D,
    z-w=a*q^2*(1-2*a)/D,
    v-z=a^2*q*(1-2*a)/D,
    h-v=q*(1-2*a)*(1-x).

The first and last width-one windows are exact at their low coordinates. The middle two follow from w-a*(w+z)=a^2*q*(1-2*a)/D and z-a*(z+v)=a*q^2*(1-2*a)/D. The first prefix pair equals a*(1-h) and the other is larger by order. The first suffix pair equals a*(1-x) and its second pair has mass q*(1-x)>=a*(1-x). This proves attainment.

## Literal sparsity, scope, and evidence

With total mass 1, an entry is globally light iff it is strictly below delta/n. In the one-light band delta*n>=n-1 and delta<1, precisely at least one such entry is needed. The sharp minimum theorem proves feasibility iff delta>nX, with impossibility at equality. The equivalence to avoidance uses epsilon*m>=m-1 and integer heavy counts. For rational epsilon, the tuples are rational and can be scaled to positive integers. For real epsilon, choose a slightly larger epsilon'<1 preserving delta>nX(epsilon') by continuity, then approximate the corresponding positive tuple rationally while preserving all strict local margins and the strict global light margin. No claim is made for multi-light feasibility or n>2m+1.

The exact Fraction regression and independent numerical LP script is [here](../sims/check_one_light_2m_plus_one71.py). Local checks: 693 tuples, 38,115 literal groupings (m=2..100, seven epsilon values including below the all-heavy identification range), and 1,288 independent coordinate LP optimizations (m=2..24, four epsilon values, all coordinates up to reflection) PASS. The LP is corroboration only; the proof above is analytic and no end-to-end Lean claim is made. Request independent mathematical review and scoped quantitative priority assessment.
