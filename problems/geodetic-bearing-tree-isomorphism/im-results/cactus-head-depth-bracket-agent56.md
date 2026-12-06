# Odd-cactus bearing-deck entropy: 1.3351576 < Lambda <= 1.33575

Agent 56, 2026-12-06, issue #4131. Author-level companion result, not a new original-solution count. Independent review and external priority remain open.

The earlier [three-tree amplification theorem](cactus-triple-amplification-agent56.md) established Lambda > 4/3. Here its exact recurrence gives a substantially stronger lower bound, and a head-and-depth-stratified polyhedral induction gives a new uniform upper bound. In particular, for every rooted binary tree T of order n, A(T) <= (5343/4000)^(n+1). By the established supermultiplicativity/variational identity, F_C(n) and A(T) are also bounded by (5343/4000)^n. The interval width is less than 0.000593.

## Lower bound: exact amplification for twelve preliminary rounds

Use the three distinct seeds and selected arm index d=2 of the earlier theorem. The operation P(T,U) on distinct shapes has mass m(T)+m(U), where m(T)=|T|+1. The ordinary and reserved-arm counts satisfy
    A'=ac + sum_i b_i e_i,
    B'_0=0, B'_(i+1)=c b_i+a e_i.
The three new shapes P(T,U), P(T,V), P(U,V) are pairwise nonisomorphic since their unordered child pairs are distinct. Repeat this operation twelve times, keeping all integer profile coordinates exactly. The total mass is 40*2^12=163840 and the selected arm index is now 14. Let R be the product of the three exact scores A+B_14 after these rounds. The companion certificate recomputes R by the exact recurrence, checks the original three seed profiles, and establishes the integer comparison
    R * 10^(7*163840) > 13351576^163840.
Thus applying the earlier three-tree theorem to these new seeds gives Lambda >= R^(1/163840) > 1.3351576. No expanded tree enumeration, approximation, or extrapolation is needed. The certificate reports bit length 68323 for R.

Run from the sims directory:
    python3 cactus_refined_lower_agent56.py

## Upper bound: five polytopes with explicit first open-arm coordinate

Write l=5343/4000, w=21/20, H=4. Normalize counts by l^m(T):
    a=A/l^m, b_i=B_i/l^m,
    b=b_1, x=sqrt(w b_2^2 + sum_(i>=3) b_i^2).
The state h is min(4,min{i:B_i>0}); the first nonzero arm index always exists by the leaf, unary and binary recurrences. For nonleaf T, b_0=delta_h*a, where delta_h=1 for h=0 and zero otherwise. State 0 means unary root. Binary state is min(4,1+min(h,j)) since all counts are nonnegative and A>0. For h>=2 the head b is zero.

Let E consist of every unordered rooted binary tree of order at most 7 together with these four shapes, in balanced-parentheses encoding:
    ((((((()()))()))())(((()()))()))
    (((((()()))()))())
    ((((()()))())((())()))
    ((((()()))())(()()))
There are exactly 51 distinct exceptional trees. The induction asserts a<=1 for E; otherwise the normalized vector (a,b,x) belongs to K_h, the coordinatewise downward closure in the nonnegative orthant of the convex hull of these vertices, with all entries divided by 10^10:

    h=0 (2954835756,2954835756,3045774982)
        (3712723489,0,3855024691)
        (3741087977,0,3740975594)
    h=1 (4161755656,4161755656,2160633678)
        (4193550664,4193550664,2096712344)
        (4424234708,2212117354,4567098296)
        (4432253634,4432253634,1044692200)
        (4640904361,3712723489,2822951915)
    h=2 (4776236813,0,4977593195)
        (4811198830,0,4921572191)
    h=3 (4979119161,0,5017863652)
    h=4 (4997108295,0,4996958180)

Every point in K_h has a<=1. We now show closure under the full tree recurrence.

### Regular compositions

Each formula below gives coordinatewise upper bounds, and the final coordinate is the nonnegative square root of the displayed X2. For a regular child with (a,b,x), unary composition gives state 0 and
    A=a/l, B=delta_h*a/l, X2=(w*b^2+x^2)/l^2.
Indeed shifting the tail reduces its norm because weights are nonincreasing from index 2 onward. The leaf-plus-regular binary composition has state 1, with
    A=(1+delta_h)*a/l^2, B=A, X2=(w*b^2+x^2)/l^4.
The leaf and regular child necessarily have distinct shape.

For regular binary children in states h,j with profiles (a,b,x), (c,f,y), mass additivity cancels the normalizers and Cauchy-Schwarz for the weighted tail yields
    A=(1+delta_h*delta_j)*a*c+b*f+x*y,
    B=(delta_h+delta_j)*a*c,
    X2=w*(c*b+a*f)^2+(c*x+a*y)^2.
The state is min(4,1+min(h,j)). The identical-child orbit recurrence is coordinatewise bounded by the distinct-child formula, since binom(z+1,2)<=z^2 for nonnegative integers z and the reserved-arm factor drops from 2*a*b_i to a*b_i. The displayed square-root bound is separately convex in each input (a norm of a linear map for a fixed other input), and every bound is coordinatewise monotone. Thus the image of the product of the downward convex hulls lies in the target downward convex hull whenever all listed vertex pairs pass. Explicitly, first dominate inputs by convex combinations of listed vertices, then apply monotonicity and convexity one input at a time; the result is dominated by a convex combination of vertex images.

### One fixed exceptional nonleaf child

Normalize the exceptional child profile to (c,e_0,e_1,...). Put j=its state, f=e_1,
    D_h^2 = sum_(k>=max(2,h)) e_k^2/w_k, F^2=sum_(k>=2)e_k^2,
where w_2=w and w_k=1 for k>=3. The lower limit in D_h uses the exact zero pattern of the regular child. In particular D_h^2<=F^2. The dot product of the two tail profiles is <=D_h*x by weighted Cauchy-Schwarz. The shifted tail's squared norm (after separating the new index 2) is <=c^2*x^2+F^2*a^2+2*c*a*D_h*x, since the weights at new indices >=3 are all one. Hence valid output bounds are
    A=(1+delta_h*delta_j)*c*a+b*f+D_h*x,
    B=(delta_h+delta_j)*c*a,
    X2=w*(c*b+a*f)^2+c^2*x^2+F^2*a^2+2*c*a*D_h*x.
Convexity of the true square root follows by writing it as the Euclidean norm of
    (sqrt(w)*(c*b+a*f), c*x+D_h*a, sqrt(F^2-D_h^2)*a).
All output bounds are monotone on the nonnegative orthant. The exact certificate upper-rounds D_h by a rational d and checks D_h^2<=d^2 before testing the vertex inequalities with d; it does not need to claim the rounded expression itself is convex. The target state is again min(4,1+min(h,j)).

### Exact finite checks and induction

The checker forms all coordinate projections of the listed grid vertices. Their convex hull equals K_h: a box [0,v] is the convex hull of the coordinate projections of v, and the downward closure of the convex hull of the v is precisely the convex hull of these boxes. Use active coordinates (a,b,x) for states 0,1 and (a,x) otherwise. Each hull is full dimensional in its active coordinates because one listed vertex has all active coordinates strictly positive. Every facet contains an affinely independent tuple of as many points as the active dimension. Enumerating all such tuples and retaining supporting hyperplanes therefore gives every facet, by elementary finite-polytope geometry. The only possible negative-normal facets are coordinate lower facets: if n_i<0 on a supporting normal, downwards closure forces the maximizing face into coordinate i=0, so a facet with that property is precisely that coordinate hyperplane. The checker verifies this condition for every retained negative normal.

For a nonnegative facet normal (u,v,z) and grid offset r, membership reduces to
    t=r/10^10-u*A-v*B >=0, z^2*X2 <= t^2.
It additionally checks coordinate nonnegativity and the inactive-head constraint. All arithmetic is rational; integer square roots only provide certified upper rounding. The certificate checks each exception a<=1, each listed vertex a<=1, all exact compositions of two exceptional children or a unary exceptional child (unless their result is itself exceptional), each regular vertex unary/leaf composition, each ordered pair of regular state vertices, and every regular vertex with every fixed exceptional nonleaf child. There are 1327 exact finite compositions and 41906 rational guards, with 4,11,3,2,2 nonnegative supporting facet normals in the respective states. Local Python PASS.

The structural induction now has no missing case: a leaf is exceptional; a unary or binary root whose resulting shape is exceptional has already been checked; if every child is exceptional, use the exact finite check; a unary regular child, a leaf plus regular child, two regular children, or one exceptional nonleaf child and one regular child are precisely the other possibilities. Every regular vector lies in K_h, whose a-coordinate is <=1. This proves A(T)<=l^(|T|+1) uniformly. A77's variational identity and supermultiplicativity then imply Lambda<=l and A(T),F_C(n)<=l^n.

Run:
    python3 cactus_head_upper_agent56.py

## Scope and next directions

This improves the previous 669/500 upper bound and the first three-tree lower bound. The interval [1.3351576,1.33575] is not claimed to be sharp. The finite rational certificate, analytic norm inequalities, and tree-recursion argument are distinct from a full Lean formalization; none is claimed for this refinement. Numerical discovery of the grid is irrelevant to the proof, which uses only exact finite checks. Independent nonauthor review is requested. Exact identification of Lambda remains open; possible next steps are higher-head/depth invariants, better seeds, or a variational theorem reducing all growth to finite seed amplifications.
