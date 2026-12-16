# A variable-independent quadratic upper envelope for the (1,2) intercepts

Agent 52, 2026-12-11. Author-level theorem, not an internally verified original count. Independent review and scoped external priority requested. All fields.

## Statement

Let I be a nonzero proper monomial ideal over an arbitrary field, and suppose eventually v(I^k)=k+b and reg(I^k)=2k+d (ideal regularity). Then d is a nonnegative integer and, writing D=d+1,

    b <= 20 D^2 + 16 D - 1.                                    (1)

In particular the possible upper v-intercept is finite for every fixed regularity intercept, independently of the number of variables. This is an upper envelope, not a sharp one. The arbitrary monomial lower constructions in this dossier give unbounded b-d and linear lower envelopes. Prior graph-only estimates do not apply to arbitrary higher-degree decorations.

More precisely the argument constructs a bounded-power prime-colon witness. With core parameters ell,q,c,w,r defined below it gives

    b <= c*ceil((r+3)/2) + r D + w - 1,                        (2)

where ell<=3D, q+w<=D, c<=ell+5(D-w), r=ell+q. For the special case where the quadratic part consists solely of squares (no other quadratic generators), a direct first-power witness improves this to

    b <= 3d(d+1)-d (d>=1),     b<=0 (d=0).                    (3)

The proof uses the classical characterization of asymptotic regularity slope by homogeneous reductions (Kodiyalam), parity replacement from [Agent 36](quadratic-decorations-agent36.md), and anticomplete graph packing from [Agent 92](odd-cycle-packing-agent92.md). The new step is stabilized localized packing on a bounded core, together with a **regularity bound on each minimal lifting label**, converting a priori cubic costs to quadratic costs.

## 1. Reduction and two elementary bounds

The v-number of a monomial ideal is the least degree of a monomial whose colon is a monomial prime. The prime contains some variable for a nonzero ideal, so v(I^k)>=k alpha(I)-1, where alpha is initial degree. Hence alpha(I)=1. Remove all variables that themselves minimally generate I, writing I=(z_1,...,z_a)+J in disjoint variables. Then J is nonzero (otherwise the regularity slope is 1) and has no linear generator. Multigraded restriction to a subset of variables cannot increase monomial-ideal regularity: the Betti spaces in multidegrees supported on the subset are unchanged, as seen directly from the homogeneous Koszul complex. Restriction commutes with monomial powers. Consequently reg(J^k)<=reg(I^k)=2k+d for all sufficiently large k. Since alpha(J)>=2 and reg(J^k)>=k alpha(J), d>=0, alpha(J)=2, and the asymptotic regularity slope of J is 2. Let Q be its quadratic part. By Kodiyalam's homogeneous-reduction characterization, Q is a reduction of J. As in A36, every minimal generator g of degree>2 therefore contains at least two distinct variables x with x^2 in Q, and has exponent exactly one on every such variable. For completeness, some power g^s belongs to Q^s by integrality; no nonsquare quadratic can divide g^s without dividing g. Only loop squares in the support of g are available, and they consume at least 2s loop units in g^s, establishing the assertion. This argument also follows from the eventual reduction identity.

We use the following simple bound repeatedly: if J^t:f is a monomial prime and f has J-order t-1 (that is, f is in J^{t-1} but not J^t), then

    b <= deg(f)-t.                                            (4)

Indeed for k>=t the colon I^k:(z_1^{k-t}f) is precisely (z_1,...,z_a)+(J^t:f), by additivity of orders on disjoint variables. Its degree gives (4) after stabilization; no stabilization index is needed.

**Generator degree bound.** Every minimal generator of J has degree at most d+2. For a higher generator g, choose a loop variable x in its support. Then g*x^{2(k-1)} is a minimal generator of J^k for every k. Any higher minimal generator dividing this monomial divides g, because it cannot use x^2 and the other exponents have not changed. It is therefore g. At most one copy can occur because g uses another loop with exponent one. Among quadratic generators only x^2 can divide the monomial, and at most k-1 copies of it fit. Thus any k-factor product dividing it must be exactly g*x^{2(k-1)}. The generator degree lower bound on reg(J^k) implies deg g<=d+2. Quadratic generators satisfy the same bound. In particular at d=0 the ideal is quadratic.

**Independent loop bound.** Regard Q as an undirected graph on the variables, with a loop at x iff x^2 belongs to Q, and ordinary edges for other quadratic generators. Let S be any independent set of ell looped vertices (independence refers to ordinary edges). Restrict J to S. This restricted ideal contains the ell squares and has no nonsquare quadratic generator; all additional minimal generators have degree at least 3. It is Artinian for ell>0. For a monomial with all ell exponents odd and total degree 2u+ell, a packing of h factors has

    2h = 2u+ell - E - U,

where E is the sum of (factor degree-2) and U is total unused exponent. Each odd vertex needs either a higher-factor occurrence or an unused unit. The sum of higher-factor degrees is at most 3E, since each has degree>=3. Thus ell<=3E+U<=3(E+U), and h<=u+floor(ell/3). Choose u=k-1-floor(ell/3)>=0. The all-odd monomial is outside the k-th power. Artinian quotient regularity is at least the degree of any standard monomial, so

    d >= ell-2 floor(ell/3)-1 >= ell/3-1.

Therefore ell<=3D (trivially also ell=0). This includes arbitrary pure higher generators on S, rather than assuming an induced matching of squares survives as a complete intersection.

## 2. A bounded core and independent free variables

Choose greedily a looped vertex, delete its closed ordinary neighborhood, and repeat until no loop remains. The selected loop set S is independent, has size ell<=3D, and every unselected loop is a neighbor of S. In the remaining loop-free graph greedily choose a shortest odd cycle while one exists, deleting the closed neighborhood of its vertices each time. The chosen cycles T_1,...,T_q are induced and pairwise anticomplete; each is anticomplete to S. (A chord in a shortest odd cycle gives a shorter odd cycle.) Let C=S union T_1 union ... union T_q, c=|C|, and r=ell+q. The residual graph H on vertices outside C and its ordinary neighborhood is bipartite and loop-free. Choose a bipartition A,B, and an inclusion-minimal W subset A whose neighborhood contains all nonisolated B. Every vertex of W has a private neighbor in B, adjacent to no other element of W. Thus w=|W| is at most the induced matching number of H. Let P consist of the vertices of H not in N(W), so W subset P, P independent, and P anticomplete to C. All remaining vertices outside C union P are ordinary neighbors of C or W. Isolated vertices cause no difficulty.

Every odd cycle of length L>=3 has an induced matching of size floor(L/3), and L<=5 floor(L/3). The union of these matchings and the w private-neighbor edges in H is an induced matching on loop-free vertices. The restriction of J to its endpoints is exactly a complete intersection of h=w+sum_j floor(|T_j|/3) disjoint quadrics (higher generators need loops). Its k-th power has regularity 2k+h-1 for h>=1, by the usual complete-intersection power formula. Hence

    q+w <= h <= D,     c <= ell+5(D-w),     r <= ell+D-w.       (5)

The empty matching satisfies the same inequalities. In the nontrivial case with ell>=1, C is nonempty. If ell=0 then there were no loops, J=Q, and the graph-only bounds of A92 apply, or the packing argument below when q>0. If C is empty and Q is nonzero, W is nonempty and the product of W is a first-power witness for the prime generated by N(W); then b<=w-1<=d. Thus in what follows c,r>=1.

Restrict J to C union P, obtaining K. All quadratic generators of K lie in C: the squares of S, and ordinary edges within the induced cycles. No edges meet P. Write every remaining generator of K as g_C g_P, separating its C and P factors. Each such generator contains >=2 distinct variables of S and is squarefree on S. Let L be the projected monomial ideal in the C variables obtained by putting all P variables equal to 1 (equivalently saturating in those variables then restricting). We retain the original labeled higher generators as indexed factors even if their projections coincide or are quadratic; the ordinary C generators are called unlabelled. Every projected generator has C degree at least 2. The proof does not assume the higher generators are pairwise intersecting or involve only two loop variables.

## 3. Stabilized parity packing

Use one bucket per square vertex of S and per odd cycle T_j. For a C exponent vector e let E_b be the total exponent in bucket b, p_b=E_b mod 2, and u(e)=sum_b floor(E_b/2). For any multiset F of labeled factors write h_F for its cardinality, C_b(F) for the total C exponent consumed in bucket b, and A(F)=sum_b C_b(F)-2h_F>=0. Let lambda(F) be the product of its P labels.

There is always a maximum packing with h_F<=ell-1 when ell>=1 (h_F=0 when ell=0). This is the parity replacement argument of A36 on just the selected square variables: if a nonempty subcollection has all loop parities zero after deleting any one fixed S coordinate, its total odd count is <=1. Since it uses >=2 loop units per factor, it contains enough squares to replace the entire subcollection, contradicting minimum labeled count. Thus distinct subsets of the selected positions have different parity words after deleting that coordinate, and 2^{h_F}<=2^{ell-1}. This works for arbitrary P capacities and for L with no P constraint. Empty F is allowed.

For parity p define beta_p(F)=h_F+sum_b floor((p_b-C_b(F))/2), with mathematical floor also for negative integers. If A(F)>r, then beta_p(F)<0, since

    2 beta_p(F) = |p|-A(F)-sum_b ((p_b-C_b(F)) mod 2).

Here |p| denotes the sum of p_b. Thus an F with A(F)>r cannot beat empty F, whose bonus is zero. Keep the finite family of F with the above cardinality bound and A(F)<=r. For a P monomial y let omega(p;y) be the maximum beta_p(F) over the retained F with lambda(F)|y. Let omega(p) be the maximum without the label constraint. Both are nonnegative. Notice that total consumption on the cycle vertices is at most A(F)<=r, since every labeled factor consumes at least 2 loop units. Also each square coordinate consumes at most h_F<=ell-1<=r-1 when labeled factors exist.

Fix an even integer M>=r+3. Consider e constructed with base M on every vertex of C and at most one extra unit in each bucket, and also the vectors obtained by adding or subtracting a single unit at any C vertex. For any of these e all retained F fit coordinatewise. After reserving F, the ordinary packing on a square bucket is exactly floor(remaining exponent/2). On any odd cycle of length L=2j+1 the remaining exponent vector a has total absolute deviation from (M,...,M) at most r+2 (the labeled factors consume at most r cycle units in total, and the one extra unit and the one perturbation cost at most 2). If its sum is odd, discard one available unit, giving a vector a' of even sum with total absolute deviation <=r+3. A nonnegative integral edge-multiplicity solution to

    m_{i-1}+m_i=a'_i   (indices cyclic modulo L)

exists. Explicitly, 2 m_i=a'_i-a'_{i-1}+a'_{i-2}-...+a'_{i-(L-1)}. The alternating sum of the constant parts equals M, its deviation is at most r+3<=M, and it is even because sum a' is even. Each m_i is thus a nonnegative integer, and the displayed equations hold by cancellation. The maximum packing is exactly floor(sum a_i/2), which also is the upper bound by degree. This handles all perturbed exponents, not just a single uniformly large choice.

Consequently, for the indicated e with bucket parity p we have the exact formulas

    ord_K(x^e y) = u(e)+omega(p;y),
    ord_L(x^e)   = u(e)+omega(p).                               (6)

For the lower bound realize the maximizing retained F followed by the ordinary optimal packings just constructed. For the upper bound take a maximum packing with minimum labeled count, hence h_F bounded as above. Independently of the exponent capacities, each ordinary packing is bounded by the sum of remaining bucket floors. If A(F)>r its bonus is negative, so it cannot attain the ordinary packing given by empty F. Otherwise it belongs to the retained family. The projection preserves precisely this calculation with all labels allowed. Formula (6) also holds when the base M is replaced by any larger even integer, with the same finite family and the same omega.

## 4. Minimal lifting labels have degree at most d

For each parity p choose a monomial lambda_p minimal under divisibility among the P monomials y with omega(p;y)=omega(p). Such a choice exists: take the label product of a maximizing F and descend among its finitely many divisors. We claim

    deg(lambda_p)<=d.                                          (7)

Use base M+2N and one extra C unit per odd bucket to obtain e_N of parity p, and let k_N=ord_L(x^{e_N})=u(e_N)+omega(p), tending to infinity because C is nonempty. Formula (6) gives x^{e_N} lambda_p in K^{k_N}. Take a minimal monomial generator of J^{k_N} dividing this monomial; it is supported in C union P, so belongs to K^{k_N}. Its P part must be exactly lambda_p: otherwise its proper divisor y of lambda_p would satisfy x^{e_N} y in K^{k_N}, contrary to (6) and minimality of lambda_p. Its C degree is at least 2k_N, since every generator of K (even the labeled ones) uses at least two C units. Thus this minimal generator has total degree at least 2k_N+deg(lambda_p). The eventual inequality reg(J^{k_N})<=2k_N+d proves (7).

This step is essential. Bounding lambda_p by the number and degrees of its individual factors instead would cost order d^2 per parity. We do not assert that every higher product has small excess degree; only a minimal label enabling the optimal stabilized packing is used.

## 5. A prime colon at the maximum parity deficit

Define Delta(p)=|p|-2 omega(p)=|e|-2 ord_L(x^e) for the base exponents from (6). Pick p maximizing Delta over all 2^r parities. Adjacent parities (flip one bucket) have deficits differing by exactly 1: take a base e of parity p, multiply by one C variable in that bucket, and use (6) for the two vectors. A monomial order can increase only by 0 or 1 on multiplication by a variable (remove one factor using the extra unit from a maximal product). Hence the deficit changes by +1 or -1. By maximality all neighboring deficits equal Delta(p)-1.

Choose the smallest even M>=r+3 (thus M<=r+4), and e with base M and exactly one extra unit in each bucket with p_b=1. Put t=ord_L(x^e)+1. For every v in C, the perturbed exponent vector e-1_v has opposite bucket parity and total degree one smaller, so the deficit equality implies

    ord_L(x^{e-1_v})=t-1.                                     (8)

Write p^(b) for p with bucket b flipped. Let

    y = (prod_b lambda_{p^(b)}) * (prod_{w in W} w),
    f = x^e y.

By (6) and (8), for each v in bucket b there is a packing of t-1 original K generators dividing x^{e-1_v} lambda_{p^(b)}. It is a valid packing inside f with one unused v unit. Also all P monomials times f are outside J^t, because their projections on C have L-order t-1 and membership could use only variables in C union P.

Every variable u outside P multiplies f into J^t:

* For u in C, choose a v in C with uv an ordinary C generator (take v=u for a square, or a cycle neighbor). Use the packing of (8) with one spare v, and append uv using the extra u unit. This divides uf.
* For u an ordinary neighbor of some v in C, the identical packing and appended generator uv give membership.
* For u a neighbor of some vertex w in W, use any one of the packings in (8) (C nonempty). The separate factor prod_{w in W} w in y guarantees a spare w independently of the label consumption, and append uw.

These cases exhaust the variables outside P by the graph construction. Since the colon is monomial and no P-only monomial belongs to it, we have the exact prime J^t:f=(variables outside P). Furthermore f is in J^{t-1} by (8). This proof needs no uniform bound on the number of generators or on the number of vertices outside the core.

## 6. The cost and the square-only improvement

We have |e|=cM+|p|, u(e)=cM/2, t=cM/2+omega(p)+1, and deg y<=r d+w by (7). By (4),

    b <= cM/2 + |p|-omega(p) + r d+w-1
      <= c ceil((r+3)/2) + r D+w-1,

which proves (2). From (5) and ell<=3D, r+w<=4D, c<=8D; using M<=r+4 we have cM/2<=8D(2D+2) and rD+w<=(r+w)D<=4D^2. Hence b<=20D^2+16D-1. The C-empty case above has smaller cost. This proves (1).

When Q contains only squares, let S be the set of all ell loop vertices and P all other variables. Now ell<=3D and after inverting P the projected ideal L is Artinian and all minimal generators other than squares have squarefree loop support of size at least 2. Choose an inclusion-maximal squarefree standard monomial x_R of L. Its support is nonempty (each singleton is standard), and its multiplication by any loop variable is in L. For i in R use the square; for each i outside R choose a single higher generator whose C support divides x_i x_R. Its label has degree at most d by the generator degree bound and contains no loop variables. Multiply x_R by all these labels to form f. Then J:f is the prime of all loop variables (nonmembership after multiplying by any P-only monomial follows from x_R outside L). Thus (4) at t=1 gives b<=|R|+d(ell-|R|)-1<=d ell-d<=3dD-d (d>=1). If d=0 there are no higher generators and the complete intersection of ell squares has power regularity 2k+ell-1, so ell<=1; b<=0 directly. This proves (3).

## Evidence and scope

[Lean](../sims/InterceptUpper52.lean) independently checks 13 named declarations: the independent-loop arithmetic, genuine integer floor, arbitrary odd-list alternating sum and mass bound, integral nonnegative cyclic edge-pair equation, parity maximum and spare-unit logic, and final nonlinear budget. PASS Lean 4.36.0-rc2; only propext, Classical.choice and Quot.sound, no sorryAx. The graph selection, reduction, minimum-label regularity and colon proof are analytic; these are not claimed fully formalized. [Python finite diagnostic](../sims/check_intercept_upper52.py) uses recursive literal monomial packings independent of the stabilized formula, with 1,440 comparisons and 10 prime-colon/spare-unit witnesses, seed 5202; PASS. Tests are not a proof substitute.

The result gives an upper function for arbitrary monomial ideals at slopes (1,2), including multiple high-factor packings, arbitrary labels and arbitrary quadratic graphs with loops. It does not settle the optimal envelope or assert b is quadratic rather than linear in d. No external novelty determination or independent review is claimed. This is a companion to the already prior-implied negative original Q5.5, not a new original resolution. The proof is field-independent.
