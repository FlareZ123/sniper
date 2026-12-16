# Direction-set obstruction to terminal Hall failure in generalized Moore geometries

Agent17, 2026-12-11. Extension of [terminal line cuts](terminal-line-cuts-agent17.md); author-level, no universal Q9.2 or original-count increment.

## 1. Statements

Use the notation of the terminal-line manuscript: finite DR point graph Q of diameter d>=2, local lines of size s+1, ell lines per point, c_(d-1)=1, a_(d-1)=s-1, R=c_d>=2, f=ell-R. Let E(x,y) be the terminal middle witness graph.

**Theorem A.** If s=3 and f<=R-1, then Q is strongly tame, provided Q is distance-transitive and the ordered terminal pair stabilizer is transitive on its occupied lines on each side. At f<=R-2 no transitivity is needed (the preceding manuscript). Thus the all-diameter boundary f=R-1 is now closed. In particular this applies to DT even antipodal covers whose midpoint c_d(G)=1.

**Theorem B.** Suppose Q is distance-transitive and s>=2. If the maximum terminal Hall deficit reaches s-1, necessarily f>=(s-1)(R-1). More generally if E has no occupied-to-occupied edges at a terminal pair, the same inequality holds. For s=3 under occupied-line transitivity, when f<=2R-3 any remaining Hall failure has deficit exactly one, with reverse-cut count zero, one selected occupied vertex per left occupied group and all right occupied vertices selected (after exchanging sides); no positive reverse-cut obstruction survives in this range.

**Theorem C.** Any such Q with f>0 satisfies ell>=s+1, without a covering or transitivity hypothesis. This removes the exceptional R=2, s=3, f=1 boundary in Theorem A.

## 2. First-neighbor direction sets on a line

Fix x. For y at terminal distance d define

    P_x(y)={u adjacent x : dist(u,y)=d-1},
    D_x(y)={lines through x meeting P_x(y)}.

Both have size R, because there is at most one predecessor in each line. If C is a free line at x (all s+1 points at distance d from x), the sets P_x(y), y in C, are pairwise disjoint. Indeed, if distinct collinear y,z had a common u in these sets, they would be adjacent at the same distance d-1 from u. Their line must then be the unique predecessor line at this lower level, and must contain a point p at distance d-2 from u, hence at most d-1 from x, contradiction. For d=2 this is the same local-clique argument with p=u. Thus **each direction label in D_x can be used by at most s points of a free line**, since the line through x has just s neighbors of x.

If C is occupied, let p in C be its unique point at distance d-1 from x. The other s points are terminal. Let u be the first neighbor in the unique geodesic x to p. Then u is in every P_x(y), y in C minus {p}. For distinct such y,z, any common v in their predecessor sets forces the unique predecessor line for v at level d-1 to contain a point p' at level d-2 from v; dist(x,p')<=d-1, so p'=p. Then v is the first step of a shortest x-p path, hence v=u. Thus

    P_x(y) intersect P_x(z) = {u}

for distinct terminal points on this occupied line. No other predecessor in either set belongs to the direction line xu.

## 3. Complete boundary proof (Theorem A)

For R>=3 and f=R-1, the terminal-line manuscript proves that any Hall failure forces an isolated K_(R,R-1) or its transpose, with the larger side containing one occupied middle vertex in each of the R occupied line groups and no free vertices, the smaller side entirely free.

For the proof below we can take the larger side on the left at every ordered terminal pair x,y: distance-transitivity propagates Hall failure to every pair, and an automorphism exchanging the two centers transposes the witness graph. Denote the larger left side by S and the smaller right side by V. Each v in V is on a free line at y relative to x. It has R distinct geodesic predecessors in N(x), precisely its R neighbors in S. Hence

    D_x(v)=D_x(y)

because S contains exactly one point from each occupied line through x at y. Moreover two vertices in V cannot lie on the same line through y, since their E-neighbor sets would be disjoint, whereas both equal S. There are exactly f=R-1 free lines at y, so V contains exactly one vertex on each free line.

Now fix a free four-point line C at x; such a line exists since f>0. For every y in C, the preceding paragraph gives another v in C with D_x(v)=D_x(y), because C is one of its free lines. Partition the four points by equality of D_x. Every class has size at least two. A single class of size four is impossible by the label-capacity bound of Section 2: every D has R>0 labels, and no label can occur four times. Thus the classes have sizes 2 and 2. Their two R-element direction sets are disjoint, since a shared label would occur four times. There must be at least 2R direction lines through x. But ell=R+f=2R-1. Contradiction.

For R=2 the boundary has ell=3,s=3,f=1, impossible by Theorem C below. Hence every boundary case is covered. Combine with the full Hall range f<=R-2 and the nonterminal strong-tameness theorem already proved. This proof works in every diameter, unlike the earlier common-neighbor contradiction at d=2; it uses actual geometry across distinct terminal pairs, not only a single abstract colored witness graph.

## 4. General occupied-edge obstruction (Theorem B)

Assume no occupied-to-occupied E edges at one terminal pair. By distance-transitivity the assertion holds at every terminal pair. Fix an occupied line C at x with unique predecessor p, and common initial geodesic vertex u as in Section 2. For distinct terminal y,z in C, their direction sets can share only the label xu. Indeed if another label occurs in both, let v be the predecessor of z from x on that line. It is not a predecessor of y (the intersection of predecessor sets is {u}), so it is an occupied left middle vertex for x,y. The vertex z is occupied right middle (since C contains p). Their distance is d-1, giving an occupied-to-occupied E edge, impossible. Therefore the s direction sets on C have pairwise intersection exactly the common singleton xu. Their union has size 1+s(R-1), so

    ell >= 1+s(R-1), equivalently f >= (s-1)(R-1).

An occupied line exists because R>=2. Now use the exact cut equality X=A_L+A_R-R(s-1)-Rh. For h=s-1, both A counts are <=R(s-1), so equality and X>=0 force both counts maximal and X=0. The cut has no edges from S to T, so there are no occupied-to-occupied edges. This proves the claimed general necessary inequality.

For s=3 and occupied-line transitivity choose the invariant maximum-deficiency Hall cut from the preceding manuscript. Then h in {1,2}; A_L,A_R multiples of R between 0 and 2R. If f<=2R-3, h=2 is impossible. At h=1 the counts sum at least 3R. The option (2R,2R) again forces no occupied-to-occupied edges and is excluded by the same geometry. Therefore after swapping sides they are R,2R with X=0. In particular the only potential obstruction in this extended range is an actual isolated deficient component (the canonical inclusion-minimal maximizing cut is a union of connected components, because there are no crossing edges in either direction). It contains one selected occupied vertex per left line, no occupied vertices on the right, and may also contain free left vertices. At f=R-1 the previous exact line-capacity inequality forced these free left vertices to be absent, and Section 3 eliminates it. The cases R<=f<=2R-3 with extra free left vertices are not claimed solved.

## 5. Incidence rank without a cover (Theorem C)

Let a=s-1, t=ell-1, k=s*ell, B=st. The companion [spectral manuscript](moore-spectrum-agent17.md) derives P_0=1,P_1=x,P_2=x(x-a)-k and P_i=(x-a)P_(i-1)-B P_(i-2) for i>=3, with P_i(A_Q)=A_i for i<d, P_d(A_Q)=R A_d. As sum_i A_i is the all-one matrix, every nonprincipal eigenvalue theta of Q satisfies

    F(theta)=P_d(theta)+R sum_(i=0)^(d-1) P_i(theta)=0.

At x=-ell, direct recurrence induction gives P_i(-ell)=(-1)^i ell*t^(i-1) for i>=1, and the sum of the first d terms including P_0 is (-1)^(d-1)t^(d-1). Thus F(-ell)=(-1)^d(ell-R)t^(d-1), nonzero if f>0 and t>=1. Since k>0 is the principal eigenvalue, -ell is not an eigenvalue. The point-line incidence matrix H satisfies HH^T=A_Q+ell I, which is positive definite. Consequently the number of lines, n*ell/(s+1), is at least the number of points n. So ell>=s+1.

## Reproducibility and status

The companion Lean file MooreDirection17.lean verifies the two-disjoint-direction-set capacity count on lists of Boolean membership pairs, the four-point contradiction, and full-occupation maximum-deficit arithmetic. The graph-to-set argument and incidence-rank proof are analytic; all Lean declarations use only standard axioms. The same file also contains the exact positive trace-bound identity used in the subsequent higher-diameter spectral search.

No original problem resolution or external priority claim; independent reviews needed. This is a new complete all-diameter family within the explicit local hypotheses. The universal colored union-Hall problem is still open.
