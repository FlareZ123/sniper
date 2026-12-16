# Source-placement obstructions in convex reciprocal patches

Agent 53, Issue #4539, 2026-12-12. Author-level companion to Roldan Q10.2. The unrestricted uniform bounded-defect problem remains open.

## Statements

Use the strict generic class of the [reciprocal theorem](boundary-run-reciprocal-agent24.md) with no negative exterior turns (s=0). Use A,B,D0,L as in the [boundary-tail proof](boundary-tail-agent55.md), blob d3ee2c4f33e9f7c50aeec783e5eeb8a8e4d66447. In particular D0>=max(1,B-A) and L=(D0+1)max_{1<=j<=B} tau(j). All tiles are pairwise noncongruent.

1. If there are exactly two sources, both crossing one parent corner, at adjacent corners, and no arc crosses more than one corner, then the six reciprocal direction counts differ by an absolute bounded amount. There are O(sqrt(R)) common site types with r<=R, and r=O(L^2+sqrt(nL)). Consequently this class is excluded on relative-density-one primes at D<=n^gamma for any fixed 0<=gamma<1/6.
2. At fixed D0, for exactly two sources at corners separated by two parent edges, in a genuine six-sided reciprocal patch with no multicorner arc, the signed alternating imbalance t in the labeling below satisfies t>n^(1/6-epsilon) on relative-density-one primes for every epsilon>0. If both long-gap paths contain unsplit direction slots, the intervening short-gap direction count satisfies b<=2t+78.
3. At fixed D0, all convex reciprocal patches with at most four sides are excluded on relative-density-one primes. In a genuine convex pentagon, normalize the unique missing direction to d0 (its corresponding parent corner is a sink). Exclude multicorner arcs, already covered by A55 on density-one primes. Then at least one of the neighboring corners 1,5 is a source. If exactly two sources remain, the only surviving placements on density-one primes are {1,4}, {2,5}, or {1,5} with their other sink on the parent side between corners 1,2 or 4,5. The proof excludes the remaining placements, not these three residual alternatives.

All density statements concern sufficiently large primes, with exceptional set depending on the fixed parameters. They do not prove an unrestricted bound or a full negative answer to Q10.2.

## 1. Direction slots and the full-side comparison

Number parent corners and the six reciprocal unit directions d_j cyclically modulo 6 so that steps on physical side j (from corner j to j+1) have direction d_j if the next tile has the acute angle, and d_(j+1) if the preceding tile has it. This is the bit convention of the [curvature theorem](reciprocal-curvature-count-agent55.md). Let M_j be the total number of d_j steps on the exterior walk. At a source crossing corner j the slot M_j splits between the two adjacent paths; at a single-acute corner the slot belongs entirely to one path; at a corner sink M_j=0. Between consecutive sources there is one sink. Thus the non-source slots in that gap form a prefix and suffix, belonging to the paths from the two sources, with a possible missing slot at their sink. The paths traverse these blocks toward the sink. For all comparisons below, their starting source corner crosses exactly one corner; all arcs cross at most one corner.

The full-side comparison from A55 applies to every consecutive pair of such path slots, including the final side if that side is partial at an interior sink. In detail let N,N' be the numbers of single-acute starts on two consecutive sides; the first is full and nonterminal. Write y_* for the outgoing internal length of its last arc, h=A/(2y_*). Then y_*<=sqrt(B); monotonicity of internal lengths gives N'h<=n. The initial tail and the lengths of its starts give n<=(B/A)(N+2)h+5sqrt(B), using the correction sum bound from the [single-source proof](gram-pencil-single-source-agent55.md), Section 6. Hence when B<=2A and D0 r/A<=1, N'<=N+25. The reciprocal slot count differs from the start count by at most one terminal sink step, giving the comparison M_next<=M_current+C with C=26. On a split source slot use the corresponding part, not the entire M_j. The gate holds for the at-most-two-source nonopposite cases and for corner-sink cases at gamma<1/6: A55 gives r=O((nL)^(2/3)), A>=3n^2/r and L=O_epsilon(n^(gamma+epsilon)). It holds at fixed D0 for all s=0 maps by r=O(n^(4/5+epsilon)). Below, constants in O(1) include C.

In lattice coordinates with d0=(1,0), d1=(1,1), d2=(0,1), closure gives

    M0-M3=M4-M1=M2-M5=t.

Write M=(a+t,b,c+t,a,b+t,c), where t may be signed. For t<0 the shorter opposite side parameters are a+t,b+t,c+t and the nonnegative imbalance is -t, after relabeling. For nonnegative t, its area F in elementary triangles is t^2+2t(a+b+c)+2(ab+bc+ca). The site count satisfies r=F/2+sum M_j/2+1. The filled convex patch is determined up to translation by the six lengths. In particular if m=min M_j then F>=6m^2. The straight path is allowed as a degenerate case; it has opposite equal counts on one axis only.

## 2. Adjacent sources

By rotation put the two sources at corners 0,1. The long gap has non-source slots 2,3,4,5, in a prefix traversed from source 1 and a suffix traversed from source 0 backwards, with at most one zero slot (the corner sink). The comparison gives

    M3,M4 <= max(M2,M5)+3C,
    M2 <= M1+C or M2 <= M5+3C,
    M5 <= M0+C or M5 <= M2+3C.

These include a zero endpoint: a zero count automatically satisfies the corresponding upper comparison. If t>=0 then M2>=M5. Either M2<=M5+3C, giving t<=3C, or M4=M1+t>=M2+t-C, giving t<=4C. If t<=0, the reflected argument using M3=M0-t gives -t<=4C. Thus |t|<=4C.

If both M2,M5 belong to their nearer paths then M2<=M1+C and M5<=M0+C. If either endpoint is zero, both endpoints are O(C) by the imbalance bound. Otherwise if one endpoint is not on its nearer path, the other path covers all four slots, and all four comparisons in that chain are in the same direction. In each case closure, the valley bounds and |t|<=4C imply

    M2-12C <= M_j <= M2+12C for all j.

The finite linear implication including the two all-four chain cases is checked in Lean. In particular a missing direction or a straight path has bounded r. For r<=R there are O(sqrt(R)) types, since the minimum m is O(sqrt(R)) and all offsets from it are bounded.

For unbounded m all four unsplit slots are occupied, so one of the two paths contains consecutive unsplit slots. Their single-acute start counts N,N' differ by O(1) and N is comparable to m. The first is a full nonterminal side. As in A55, retain the drop sum

    S_drop = sum_{i=1}^N (1-y_*/y_i)

in the length estimate: N'<=n/h<=(B/A)(N+2-S_drop)+20. Since D0 N/A<=1, S_drop=O(1). For k=floor(N/2), the later same-side starts with indices k+1,...,N-1 have J=N-1-k>=N/3 for N>=6. Write Z for their summed drops. All first k incoming lengths are >=y_*+Z, so S_drop>=kZ/(y_*+Z). Hence either N=O(1) or Z=O(sqrt(B)/N). At most 2L starts across the boundary have any given integer drop, so if J>=8L then Z>=J^2/(16L), implying N^3=O(L sqrt(B)). Otherwise N=O(L). Since r=O((N+1)^2) and B<=12n^2/r,

    r=O(L^2+sqrt(nL)).

For gamma<1/6, r<=R=O_epsilon(X^(1/2+gamma/2+epsilon)) on n in [X,2X) with D0=O(X^gamma). A55's [Gram-pencil prime bound](gram-pencil-single-source-agent55.md) applies because 100 R(D0+1)^(5/2)<=X eventually. At most O_eta((D0+1)^(1+eta)) primes per type, times O(sqrt(R)) types, is o(X/log X) by choosing epsilon,eta sufficiently small. Dyadic summation proves statement 1.

## 3. Two sources separated by two edges: signed imbalance

For a six-sided patch rotate/reflect to sources 0,2. Keep the signed normal form of Section 1. The short gap contains just slot 1 of length b, belonging to one path. The long gap contains slots 3,4,5 of lengths a,b+t,c. If both long-gap paths contain unsplit slots, their first split counts from source 0 and source 2 are at least c-C and a-C respectively. Whichever source also supplies b must allocate at least b-C to its short-gap split count. Thus one of the following holds:

    b+c <= a+t+2C and a <= c+t+C,
    b+a <= c+t+2C and c <= a+t+C.

In both cases b<=2t+3C, hence t>=-3C/2.

If one long-gap path has no unsplit slots, the other covers all three. For example from source 2 the inequalities are

    a<=c+t+C, b+t<=a+C, c<=b+t+C.

The cyclic sum implies t>=-3C, and these three comparisons and closure give all M_j within O(|t|+1) of one another. From source 0 they are c<=a+t+C, b+t<=c+C, a<=b+t+C, with the same conclusion.

For T>=1, consider types with t<=T. In the first case |t|,b=O(T); for each t,b the product of the other two shorter opposite lengths is <=R by the area formula, and both are positive. Counting positive integer products <=R gives O(R log(R+2)) choices for the other two parameters. Thus O(R T^2 log(R+2)) types. In the second case |t|<=O(T) and the minimum m is O(sqrt(R)). Fix m,t and the index of the minimum, which fixes one of a,b,c. Each other parameter has O(T) possibilities, giving O(sqrt(R) T^3) types.

The two source directions fit in an open semicircle, so A55 bounds r=O((nL)^(2/3)). At fixed D0 take R=O_epsilon(X^(2/3+epsilon)) and T=(2X)^omega for 0<omega<1/6. Both counts are o(X/log X) for small enough epsilon, and the per-type prime bound is O_D0(1). The density-one statement follows. It is an imbalance lower bound, not an exclusion of all two-source separated hexagons.

## 4. A terminal product inequality at a corner sink

Suppose a sink crosses one parent corner, no adjacent path arc crosses more than one corner, and both paths begin at one-corner sources. The sink is a parallelogram of area K_s=2y_1 y_2>=A, where y_1,y_2 are its incident internal lengths. On either path, the final physical side is full after including the initial tail and the sink leg. Let N_j be its number of same-side single-acute starts and u=N_1+1,v=N_2+1 its reciprocal counts (including the terminal steps). The initial tail has length <=B/y_j by the source or corner-tail product formula; the sink leg has length K_s/(2y_j)<=B/y_j. Every incoming y_i>=y_j, and the correction sum is <=5sqrt(B). Thus

    n <= B(N_j+4)/(2y_j)+5sqrt(B).

If n>=5sqrt(B), multiplication and the sink area yield

    (u+3)(v+3) >= 2 A (n-5sqrt(B))^2/B^2.

Put mu=6n^2/r. Under B<=2A and D0 r/A<=1, we have A,B=mu+O(D0), sqrt(B)/n=O(1/sqrt(r)), and rD0/mu=O(1). For sufficiently large r this gives

    (u+3)(v+3) >= r/3-O(sqrt(r)+1),
    uv >= r/3-O(sqrt(r)+C_rec+1),

where C_rec=sum M_j bounds u+v. For bounded r the last inequality holds by enlarging the absolute constant. This quantitative constraint keeps the leading coefficient 1/3 and is useful in cases where a coarse O-estimate cannot resolve the critical r~n^(2/3) power.

## 5. Genuine pentagons

Assume no multicorner arc; a five-sided patch has a unique missing d0, arising from its unique corner sink. Closure and positivity give

    M=(0,a+t,b,t,a,b+t), a,b,t>=1,
    F=2ab+2t(a+b)+t^2,
    R0=F/2, C_rec=2a+2b+3t, r=R0+C_rec/2+1.

Here t is the positive imbalance, opposite in sign to the signed convention of Section 3.

If neither neighboring corner 1,5 is a source, each path into the corner sink traverses the preceding unsplit slot, so M1<=M2+C and M5<=M4+C. This gives a+t<=b+C and b+t<=a+C, hence t<=C.

Now assume exactly two sources. Adjacent sources were excluded in Section 2. For sources {1,3}, the path from source 3 to the corner sink covers unsplit slots 4,5, yielding t=M3>=M4-C>=M5-2C=b+t-2C, hence b<=2C. Reflection handles {3,5} with a<=2C. Whenever one of a,b,t is bounded by an absolute constant, there are O(R log(R+2)) types with r<=R: for fixed t use ab<=R; for fixed a use b(a+t)<=R, sum over t<=sqrt(2R); the fixed b case is symmetric.

Finally take sources {1,5}. The other sink lies on one of the four physical sides in their long gap. Write ell for its side index (between corners ell and ell+1, 1<=ell<=4). For middle case ell=2, the other path from source 1 supplies unsplit M2=b. The other path from source 5 supplies unsplit M4=a then M3=t. Hence a>=t-C. Their respective split counts into the corner sink, u,v from Section 4, satisfy

    u<=a+t-b+C, v<=b+t-a+C.

Set Q=t^2-(a-b)^2. Nonnegativity gives uv<=Q+2Ct+C^2. The exact identity

    12(R0-3Q)=(6b-5a+t)^2+11(a-t)(a+3t)+2t^2

gives a strict leading coefficient gap. If R0>=4t^2, 3Q<=3R0/4. Otherwise, a>=t-C gives R0-3Q>=t^2/6-O(C_rec+1)>=R0/24-O(C_rec+1). Thus 3uv<=(23/24)R0+O(C_rec+1). Combining with Section 4 and r>=R0 implies r=O(sqrt(r)+C_rec+1), hence r=O(C_rec+1). The minimum axial width is w=min(a,b)+t. Since R0>=max(a,b)w and R0>=w^2/2, also R0>=w C_rec/12. Consequently w=O(1); the bounded-width type count of A55 (or direct normal-form count) is O(R). Reflection gives the same conclusion for ell=3.

For fixed D0 the corner-sink bound of A55 gives r<=R=O_epsilon(X^(2/3+epsilon)), and per-type prime count is O_D0(1). All O(R log(R+2)) exceptional type classes above therefore give o(X/log X) primes. The same proof of these local pentagon exclusions works when D0=O(X^gamma) and gamma<2/19: take R=O_epsilon(X^((2+2gamma)/3+epsilon)), so the Gram-pencil gate and R log(R+2)(D0+1)^(1+eta)=o(X/log X) both hold with small epsilon,eta.

The previous deep-source and multicorner exclusions of A55 allow us to apply the fixed-D0 conclusions to all five-sided patches on density-one primes. There are ten possible unordered pairs of source corners among {1,2,3,4,5}. Adjacent pairs are excluded; pairs with neither neighbor excluded; {1,3},{3,5} excluded; {1,5} with middle sink excluded. The opposite pairs {1,4},{2,5} and {1,5} with ell=1 or4 remain. This is an explicit residual classification.

For completeness a convex patch with at most four sides has, in the nonnegative sorted normal form, either t=0 and at most two positive short lengths (then ab<=R), or t>0 and at most one positive short length (then t^2+2at<=2R). In either case O(R log(R+2)) types suffice. A55 gives the missing-direction piece bound; straight paths contribute O(R) types under the general r=O(n^(4/5+epsilon)) bound. This establishes statement 3, including the lower-sided cases without an assumption about source count.

## Evidence and limits

[SourceGeometry53.lean](../sims/SourceGeometry53.lean), Lean 4.36.0-rc2 with --error=warning -DwarningAsError=true, has eight standard-axiom-only checks covering opposite differences, adjacent spread and imbalance, separated-source and missing-slot inequalities, the exact middle-gap identity, its strict gap, and terminal upper product. The geometric path lemmas, counting, and prime-density transfers are analytic and depend on A24/A42/A55 author-level results. Independent review and external priority are pending. No original-solution count change. The three residual two-source pentagon alternatives, more sources, separated convex hexagons, and nonconvex/nongeneric maps remain unresolved.
