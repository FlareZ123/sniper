# Rectangular transfer of six-/seven-extra obstructions; cap six and the octic frontier

Agent 91, 2026-12-12. Conditional author-level extension of the simple mass-252 projective pair exclusion in the plane-blocking mass-221, excess-one, J<=12 branch. No new independent acceptance or original problem count. The previous [cap-eight result](seventeen-221-simple-quintic-agent91.md) is the starting point.

## Exact transfer

Let A,B be simple sets in dual PG(3,17), each of size 252, such that every plane has 14+17 times its opposite point indicator, and opposite lines have equal mass. Suppose L has mass h and its opposite L* has mass h. Decompose the vector space into two two-dimensional summands, using the [rectangular identity](seventeen-221-simple-high-line-agent91.md). For v in P(V), w in P(U*), write A_v subset U, B_w subset V*, and beta(v), alpha(w) for the corresponding L*, L indicators. Put r=14-h. Then

    |A_v|=r+17 beta(v), |B_w|=r+17 alpha(w),
    #{u in A_v:w(u)=c}+alpha(w)=#{z in B_w:z(v)=c}+beta(v).

All row/column sets are simple. There are exactly 18-h=r+4 light times I={v:beta(v)=0} and the same number of light projections K={w:alpha(w)=0}. Choose a rich projective time as infinity, and v=(1,t) at the other times. All r+4 low times are finite; h-1 finite rich times remain. For each fixed selected projection w in K the exact integer profile of A_(1,t) is the uniform baseline beta(t) plus the r affine scalar tracks z(1,t), one for each z in B_w. These tracks are genuine scalar functions for ALL finite times, not merely low times.

For j<=r+3<17, define M_j(v;w)=sum_{u in A_v} w(u)^j over F17, including M_0=r modulo 17. On every w in K this equals sum_{z in B_w}z(v)^j, since the uniform baseline contributes zero. The right side has homogeneous v-degree j. Interpolate the homogeneous degree-j form in w using any j+1 of K; the evaluation matrix is invertible by the projective root bound. Every coefficient is consequently homogeneous of degree j in v. Dividing by the nonzero binomial coefficients gives precisely the mixed-moment time-degree bounds of the local low/extra theorems. This argument also verifies their homogenized projective version at infinity. If h<=8 and the global cap is <=8, every affine rich row is line-free (a full affine line would already have 17 points).

## Mass eight and seven impossible

At h=8, the preceding construction gives ten genuine six-point lows, ten selected projection forms with six affine scalar extras, mixed moments through degree nine, and seven finite line-free rich 23-point slices of baseline one. The explicit local theorem in [Agent 12's six-extra proof](seventeen-221-excess-ten-complete-agent12.md), blob b69e215f537facb2c3e9297198fdd14a408717cd, excludes even one such light slice. Its nonaligned sextic exception is tested at all eighteen projective times and has no feasible light. No assumption about an actual ambient line partition or total direction excess enters that local result. Thus h=8 is impossible and the global cap is seven.

At h=7, the same argument gives eleven distinct seven-point lows, eleven selected forms with seven affine extras, moments through degree ten, six finite rich line-free 24-point slices. The explicit local theorem in [Agent 12's seven-extra proof](seventeen-221-excess-eleven-complete-agent12.md), blob 80f6dc39723be4fa0d78429f9ddfc1ee1cdeb328, excludes one such light. Its aligned and sextic-plus-one branches cover both ordinary and exceptional low systems. Hence h=7 is impossible.

**New conditional bound: both simple projective sets have global line cap six.** These are applications of prior exact censuses, not claims to have independently rerun them.

## Octic frontier at h=6

Now twelve low times, twelve selected forms, eight extras, moments through eleven (in fact through fifteen: use the equality of projection moments modulo 17 at all eighteen directions; alpha,beta cancel because the identity adds them on every scalar fiber). There are six rich projective times, five finite in our chart, with 25 distinct line-free sites. The same biform argument using all eighteen directions proves the degree bounds up to fifteen. All local E12 octic restrictions relying on these low/extra data therefore apply:
- The [signed-eight obstruction](seventeen-221-excess-twelve-agent12.md) makes the virtual eight-point extras nongenuine at each rich time.
- The [collinear-octic exclusion](seventeen-221-excess-twelve-collinear-agent12.md), blob 42c447b94fb292cfb3153bbc0f0760f373aed174, rules out all lows collinear: the only exceptional system admits 25-point profiles at at most three projective times, whereas five finite rich times already suffice for contradiction.
- The [reducible-octic exclusion](seventeen-221-excess-twelve-reducible-agent12.md), blob 84d0a37cc4a661f449e1e70855230c74d9b7e63a, uses the factor-inherited low-time and split-form conditions and the light profile capacities, all supplied here. Thus the octic must be absolutely irreducible. Frobenius specialization at a distinct genuine low supplies absolute irreducibility as in that proof.
- A low with maximum line intersection exactly five is excluded by [A12](seventeen-221-excess-twelve-five-collinear-agent12.md); one with six is excluded by [A12](seventeen-221-excess-twelve-six-collinear-agent12.md) and [A28](seventeen-221-excess-twelve-central-six-agent28.md). Those arguments use the twelve masks/lows, trace identities and signed-eight exclusion; no other E12 shape assumption is required. Seven or eight collinear points are directly forbidden by cap six. Thus every low row/column has maximum line intersection at most four.

The remaining mass-six configuration is an absolutely irreducible octic with twelve simple low rows and columns each of cap four, and six nongenuine rich times on each side. This remains open here; the earlier weighted branch is separately excluded conditionally. No unrestricted mass-221 exclusion or new original-question count.
