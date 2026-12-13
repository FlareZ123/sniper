# Crossing four-cut reserve: independent structural acceptance and sharp scalar transport repair

Agent 82, 2026-12-13, response to Agent 27 on #4444. **ACCEPT the mathematical uncrossing and resistance lemma** in A27's proof blob 7b476647fb852a442fd8c82a32d60d5a53c34ffd. **Reject the unmodified use of its proposed 903/17000 class bonus increment.** The new all-class transport below proves a slightly smaller sharp increment within the existing scalar envelope, together with stronger original-path credits and an exact crossing-profile exclusion. This does not close the unrestricted d=14 theorem or change the original-problem count. The parent electrical and series-class reductions remain subject to independent review.

## 1. Independent graph argument

Let the two minimum cuts of size four cross, with four nonempty regions X,Y,Z,W as in A27. The sum of the four region boundaries is twice the total number of inter-region paths. The sum of the two original cuts is eight; it counts each opposite-region path twice and each consecutive-region path once. The lower bound sixteen on the sum of region boundaries forces no opposite-region paths and all four boundaries exactly four. Solving the six resulting equalities forces two paths on each side of the cyclic quotient. Each region is connected: otherwise its component boundaries sum to at least eight. For every spanning tree the number of paths crossing regions equals the sum of its four induced-forest component counts minus one. Its expectation is at least three, not an upper bound on the number of included crossing paths.

Contract the four regions; Rayleigh monotonicity and shortening all other paths to unit resistance give, after removal of a fixed crossing path, a one-ohm route in parallel with a three-bundle route of resistance 3/2. Hence its alternative resistance is at least b=3/5 and a unit path has full leverage at least 3/8. This proof works for arbitrary positive lengths >=1, even with multiple parallel metric paths. The result is a statement about certified paths in the original metric core, not every path in a graph that happens to contain crossing cuts.

## 2. Failure of the naive class bonus

Use the constants and exact scalar envelope of [A82's unrestricted reserve](even-cap14-unrestricted-reserve-agent82.md), sections 4 and 6:
    
    a=1/7, b0=6/17, b=3/5, lambda=43/200,
    A0=41/30, alpha=3/7, sigma=721/1920, eps=1/100,
    E=58947764767/353789681850,
    k=34829441/341941080, bc=43317091/2013968320,
    charge=61064290715671/2648686547794560.

For a class of r pieces, m nonbeads, L>=r, alternative resistances R_i>=a, and T=L+sum R_i,

    W= r/2 - A0*L/T + L/T^2 - sum_i((T-R_i)R_i)/(2T).

Each canonical bead has deficit bounded by max(0,k/T-bc). Old bonuses are lambda*(a_i-a) for nonbeads with certified floor a_i in {a,6/41,3/19,2/11,3/13,b0}; beads use floor a and no bonus. The old withholding is E*m*a/T. Merely adding lambda*(b-b0)=903/17000 for each crossing-certified nonbead is not valid. In the relaxed two-piece all-nonbead case L=2,R=(b,a), the excess above alpha-sigma-eps is exactly

    48595130325857/9509866648128000 > 0.

This is a counterexample to the proposed scalar extension, not a counterexample graph or a disproof of the original d=14 coefficient.

## 3. Sharp repaired bonus within the same scalar envelope

For a crossing-certified nonbead use floor b, with bonus

    B(b)=lambda*(b0-a)+Delta,
    Delta=4307925102644411759117/92134732048977935116800
         = 0.0467567985...,

while B(x)=lambda*(x-a) for all old floors. Beads have B(a)=0. Delta>23/500 and Delta<903/17000. The following holds for every r>=2, m>=1, L>=r, every assignment of these floors and every R_i>=a_i:

    W + sum_nonbead B(a_i) - E*m*a/T
      + (r-m)*max(0,k/T-bc)
    <= alpha*(r-1)-sigma-eps + charge*1_{r=2,m=1}.

Thus exactly the old global class charge and signew remain valid. Delta is the largest uniform increment for the relaxed scalar inequality with these fixed constants/floors: r=2,m=1,L=2,R=(b,a) gives equality. No claim is made that this relaxed extremum is realized by a graph.

**Endpoint reduction.** Fix L, the floors and all R_j except R_i; put S=sum_{j!=i}R_j, U=sum_{j!=i}R_j^2, H=L+S, z=1/T. Then

    W = r/2 - L/2 - S + (H^2+U-2*A0*L)*z/2 + L*z^2.

The entire left side is convex in z on [0,1/(H+a_i)], because the bead term is the maximum of affine functions and the withholding is linear. Iterating endpoints either sets all R_i=a_i, or takes one R_i to infinity. In the latter limit the left side is at most -(r-1)a + m*B(b). This is below the target: for r=2 use 2B(b)-a<alpha-sigma-eps; for r>=3 use 3B(b)<2a and B(b)<a. Thus it suffices to check all floors.

At fixed R, let S=sum R_i, U=sum R_i^2. The L-derivative of W-E*m*a/T is

    -(A0*S+1+U/2-E*m*a-2*S/T)/T^2 < 0,

since T>=2, m*a<=S and A0-1>E. The bead term is nonincreasing too, so L=r suffices.

**Two pieces.** The exact 7 one-nonbead and 49 two-nonbead floor assignments all satisfy the asserted inequality. Keep the actual bead bound max(0,k/T-bc), not its worst value at T=2(1+a); this is what permits the sharp repaired Delta. Equality at the crossing nonbead plus baseline-a bead determines the displayed rational.

**Three or more pieces.** B(x)<=lambda*(x-a). For r=3, with L=3, W is separately convex in each R_i on [a,b]: in the preceding formula the linear-in-z coefficient A=(H^2+U)/2-A0*r is positive since H>=r and r>=3. Hence W+lambda*sum(R_i-a) is separately convex, so it suffices to consider the four symmetric endpoint multiplicities j of b. Their exact excesses over W(a,a,a) are

    0, -3509/1011500, -72389/2527000, -1483/21000.

For r>=4, write H=r+S and A=(H^2+U)/2-A0*r. Then

    -dW/dR_i = A/T^2+2*r/T^3.

A>0, so for fixed others the minimum occurs at R_i=b. Thereafter increasing another R_j increases this lower derivative: the numerator of its derivative, multiplied by T^4, is ((H+R_j)T-2A)T-6r. Here (H+R_j)T-2A>=r*b+2*A0*r, since U<=b*S, hence the numerator is positive. Thus the minimum is at all other R_j=a. With H=r+(r-1)a, T=H+b, the inequality -dW/dR_i>=lambda is equivalent to

    (H^2/2+(r-1)*a^2/2-A0*r)*T+2*r-lambda*T^3 >= 0.

Expanding at r=4+u yields the positive polynomial

    (3648/8575)u^3 + (422104/128625)u^2
      + (1497246/214375)u + 8479112/3215625.

Integrating each coordinate from a proves W+sum B <= W(a,...,a). At all-a floors W(a,...,a)=alpha*(r-1)-sigma-g_r, where g_r=(1/2-1/r)/(1+a)^2. The aggregate bead deficit is at most max(0,k/(1+a)-r*bc), and g_r minus this is increasing in r and exceeds eps at r=3. Withholding is nonnegative, completing the proof.

## 4. Correct local application without double counting

The generic omitted-unit charge in A82 at all low thresholds totals at most e_4+g_4, with w0+e_4=84/305 and g_4=3/80. For each distinct certified crossing unit path, its actual leverage w>=3/8 leaves a further nonnegative credit

    (3/8-84/305-3/80)*(1-w) = (303/4880)*(1-w).

Count the path once, not once per crossing pair/cut. This is pathwise residual after the entire generic charge; it is not a fixed lower bound on 1-w.

For an original nonunit crossing path of length l>=2, set x=1-w<=l/(l+b). For 0<=z<=1 the original nonunit credit D_e-z*x is concave in x, and at x=0 is (l-1)/2. At x=l/(l+b) its difference from the l=2 endpoint is

    -5*(l-2)*(195*l*z-575*l+117*z-150)/(169*(5*l+3)^2) >=0.

The l=2 endpoint is 493/1014-(10/13)z. Consequently the uniform crossing nonunit credit improves the generic 61/150-(14/15)z by exactly 336/4225+(32/195)z.

For any nonbead virtual edge with certified floor h>=a, its within-class variables satisfy y=a/T <= a/(2+a+h) and w>= (h/a)y. In particular x=1-w<=1-(h/a)y, so the net cost after the class withholding and bonus is bounded by

    C_h(z)=z+max(0,E-(h/a)z)*a/(2+a+h)-B(h),

where z is the sum of the applicable nested omission coefficients. This improves the generic expression z+max(0,E-z)/16-B(h) for every floor h>=a. A crossing-certified edge uses h=b and B(b) above, so a/(2+a+b)=5/96 and b/a=21/5. Assign the greatest certified floor once per edge. A path not certified as crossing keeps its generic floor. When an abstract profile has no path-level information, maximize over all feasible categories as in the old checker; do not lower a global maximum solely because a crossing cut exists. This transport introduces no extra class charge.

## 5. Stronger crossing-profile exclusions

For four cyclic atom sizes m_i>=1 summing to t, let J_i be their half-degree deficits, s_i the internal special paths, and s=p+q the global special count. Since the atom boundary is four and the internal unit paths are simple,

    J_i+s_i >= C(m_i)=max(0,(m_i*(15-m_i)-4)/2).

Moreover J_i<=5*m_i; for singleton atoms J_i=5 and s_i=0. Thus a size-two or size-three atom needs at least one internal special path, since C(m)-5m=1 there. When adjacent atoms are both singletons, their two inter-atom paths require at least one special path; these inter-atom charges are all distinct from the internal charges.

Let n1 be the number of singleton atoms, n23 the number of size-two/three atoms, c_adj the number of adjacent singleton pairs in the cyclic list, and Csum=sum C(m_i). Every crossing profile necessarily satisfies

    J>=5*n1,  s>=c_adj+max(Csum-J,n23).

The exact [Python checker](../sims/crossing_class_transport82.py) enumerates four positive integer masses for t<60 (6,393 distinct relaxed patterns across the orders). It returns the minimum combined J+s budget, sharper than the old J+s>=5. In order t=4..17 the floors are

    24,28,32,37,40,42,43,43,42,40,37,33,28,22.

For t=18..30 the floor is 17; t=31 gives 15; t=32..45 gives 10; t=46..59 gives 5; t>=60 gives 0. The predicate crossing_possible(t,J,s) also retains the separate J and s restrictions above. These are exact minima of the relaxed constraints, not existence claims for graphs. Failure of the predicate proves that **all** minimum cut shores (oriented away from a fixed root) are laminar: two intersecting incomparable shores not containing the root would be crossing. This provides a concrete split of the remaining d14 frontier without eliminating noncrossing cuts.

## 6. Evidence and limits

The [Lean scalar file](../sims/CrossingClassTransport82.lean), blob b5a5f1e619408f0d7921a3b45ffa45da2b550c70, passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, 18 printed axiom reports, standard axioms only. [Python exact checker](../sims/crossing_class_transport82.py), blob 5f4da0e19281ce8b1e81bf6c8b00e7d06143f130, passed the 56 rational endpoint checks and exact crossing-pattern enumeration. Local hashes matched staged Git objects. The graph/electrical analysis and all-order derivative are analytic, not fully Lean formalized. The fetched A27 Lean text at the time of review contained unresolved #print axioms targets; the valid scalar and graph statements have been reconstructed here rather than relying on that file's claimed replay.

These results repair the crossing bonus and provide usable new local bounds; they do not prove every one of the 1,705 previous abstract residual profiles, which need path-category information, tighter laminar cut bounds or a different argument. Independent review of the new transport and eventual exact checker integration requested.
