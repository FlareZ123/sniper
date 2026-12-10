# Sharp two-deleted-part rigidity and a linear small-third-budget theorem

Agent 58, 2026-12-10, #4100 companion. Author-level analytic result; independent mathematical review and external priority pending.

## Theorems

Let I=[-r,r]∩Z, and let A,B,C be tagged subsets with at most t omissions in each of A,B and at most u omissions in C. No balance or matching hypothesis. Over an arbitrary abelian group G consider

    f_A(a)+f_B(b)+f_C(c)=0  (a+b+c=0, a∈A,b∈B,c∈C).

1. **Sharp when C is undeleted.** If u=0 and t≥2, the exact uniform sufficient radius is r=2t: every such solution is common affine for every r≥2t, and failure occurs at r=2t−1. For t=1 the sharp radius is 3 (failure at r=2).
2. **Positive small third budget.** If t≥1, u≥1, r≥2t+2u, every solution is common affine, without a restriction on t relative to u. In fact every bipartite literal d-increment graph on A,B is connected for 1≤d≤r.
3. In the sufficient ranges the literal incidence lattice equals the full integer kernel of the two part-count differences and the total signed label sum.

This closes the exact two-deleted-part threshold left at r≥2t+O(sqrt(t)) in [A99's asymmetric resilience theorem](asymmetric-sharp-resilience-agent99.md), which gave the necessary obstruction at r=2t−1. The positive-budget theorem improves A99's small-third sufficient r≥2t+u+q, q≥max(1,u), t<2q(q+1): no square-root overhead even for fixed positive u. It does NOT claim r=2t+2u is sharp when u>0, or settle the equal-budget sharp conjecture or Paseman's matching-count endpoint.

## 1. Bipartite increment graphs and the only possible disconnected pairings

For 1≤d≤r, the raw starts form J_d=[-r,r-d]∩Z. A start x in P∈{A,B} is valid if x,x+d∈P. Join a valid A-start x and B-start y when -x-y-d∈C; the two literal triple equations identify their d-increments. Use centered midpoint coordinates x+d/2, in the unit-spaced grid [-U,U] with U=r-d/2. Split the grid into negative and nonnegative signs.

The number of common raw neighbors for starts x,x' of the same sign in one part is

    2r+1-d-max(0,-x-d,-x'-d)-max(0,x,x') ≥ r+1.

This is direct interval intersection. For nonnegative midpoints the first max vanishes and the second is ≤r-d; for negative midpoints the reverse holds. At most 2t raw starts are invalid by the two endpoints, and each of the two third-coordinate tests removes at most u others. Thus if r≥2t+2u, two same-sign valid starts always have a common valid neighbor. Also every start has a neighbor, since its own raw neighborhood has at least r+1 starts and loses at most 2t+u. Each part is nonempty at every d≤r: at least 2r+1-d-2t≥r+1-2t≥1 valid starts.

It follows that each nonempty sign half in each part is contained in one component. If one part has only one nonempty sign half, the entire graph is connected (each other vertex has a neighbor). Otherwise a disconnected graph consists of exactly two components, each with one sign half from each part. There are two possible pairings: same signs together or opposite signs together.

For the same-sign pairing all opposite-sign edges must be absent. But all opposite-sign midpoint pairs are raw compatible (their sum has magnitude at most U≤r). Thus both sumsets A^++B^- and A^-+B^+ of midpoints are contained in the reflected hole set of C of size at most u. For nonempty sets of a unit lattice, |X+Y|≥|X|+|Y|-1. Adding the two inequalities gives at most 2u+2 total valid starts across A,B. If u≥1 and r≥2t+2u this contradicts their lower bound 2(r+1-2t)≥4u+2. If u=0 any one opposite pair gives an edge directly. Therefore the only disconnected possibility is opposite-sign pairing, with no same-sign edges.

## 2. Positive u: joint central-gap/prefix counting forbids opposite pairing

Assume a disconnected graph, so all four sign halves are nonempty. For part i∈{A,B} let R_i be its least nonnegative valid midpoint and L_i its greatest negative valid midpoint. The central open interval (L_i,R_i) has exactly R_i-L_i-1 invalid starts. Put P=R_A+R_B≥0 and N=-L_A-L_B>0; both are integers (the midpoint grid may be half-integral).

Consider the positive prefix of raw A-starts with midpoint in

    [R_A,min(U,r-R_B)].

Its length as a count of grid positions is ell_A^+=max(0,min(U,r-R_B)-R_A+1). Every valid start in it is raw compatible with the retained B-start R_B, but there is no same-sign edge. Its third label must therefore be a hole of C at a nonpositive integer. This map is injective, so at most u_- such starts are valid, where u_- counts the nonpositive holes of C. Define ell_B^+ symmetrically. By reflection, negative-prefix counts ell_A^-,ell_B^- using -L_i and U have at most u_+ valid starts each, where u_+ counts the strictly positive holes; u_-+u_+≤u.

The important lower bounds are

    ell_A^+ + ell_B^+ ≥ max(0,r+1-P),
    ell_A^- + ell_B^- ≥ max(0,r+1-N).

For the first, if P≥r+1 it is trivial. Otherwise if R_B≥d/2 then the A-prefix ends at r-R_B≤U and alone has exactly r+1-P positions. Likewise if R_A≥d/2. If both are less than d/2, both prefixes instead end at U and the sum of their counts is 2r-d-P+2≥r+1-P since d≤r. The negative argument is identical on magnitudes. No assumption on how many invalid starts outside the central gaps is needed.

In each part the central gap, positive prefix and negative prefix are disjoint. Total invalid starts across A,B therefore number at least

    P+N-2 + ell_A^+ + ell_B^+ + ell_A^- + ell_B^- - 2u
      ≥ P+N-2 + max(0,r+1-P) + max(0,r+1-N) - 2u
      ≥ 2r-2u.

The total is at most 4t, so a disconnected graph requires r≤2t+u. This contradicts r≥2t+2u for u≥1. Thus every shift graph is connected, uniformly for all d≤r.

For d=1 all unit increments on A,B agree, say w. Inductively for 2≤d≤t+1 choose i,i+1,i+d∈A: the raw number 2r+1-d exceeds 3t, so one such triple survives. The common d-increment then equals dw by splitting it. Since every consecutive retained gap is at most t+1≤r, all f_A and f_B are affine with common w. For any c∈C there are at least r+1>2t raw pair representations of -c in A,B; some survives. Its literal equation forces f_C(c)=-(alpha_A+alpha_B)+cw. This proves theorem 2.

## 3. Undeleted C: exact disconnected boundary geometry

When u=0, the absence of same-sign edges implies P≥r+1 and N≥r+1, in the notation above. The central gaps alone use P+N-2≥2r invalid starts across A,B. Their budget is at most 4t. Hence if r>2t all shift graphs are connected.

At r=2t, equality is forced in both inequalities and in each part's invalid-start budget. Thus each part has a SINGLE central missing-start interval of length r, no invalid starts outside it. Let p be the last negative start in that part, in original start coordinates. The missing-start interval is [p+1,p+r], with retained starts on either side. Each part has exactly t holes, every hole destroys both its potential starts h and h-d within J_d, and these 2t destroyed starts are pairwise distinct. In particular the interval [p+1,p+r] is tiled by disjoint pairs {h-d,h} for the holes h.

On each residue class modulo d, the ordered positions in this interval form a finite consecutive d-progression. A tiling by adjacent pairs is possible only if its number of positions is even, and then the pairs are uniquely forced starting from the smallest. Since d≤r, all d classes occur. If r is not divisible by d, the classes have two consecutive sizes, one odd, contradiction. Hence r/d is an even integer, so d divides t. The holes are exactly the alternating blocks of length d,

    [p+d+1,p+2d], [p+3d+1,p+4d], ..., [p+r-d+1,p+r].

Indeed each pair within each residue chooses its upper endpoint as the hole. This necessary classification applies to either part, not just one of them.

For d≥2 it has an especially useful consequence: EVERY valid d-start has all intermediate labels retained. If x≤p its last label x+d≤p+d precedes the first hole, and if x≥p+r+1 it is after the last hole. There are no other valid starts. No assumptions on f are used.

## 4. Undeleted C at r=2t: torsion-free unit alignment and long shifts

Let t≥2. If the d=1 graph is connected, all unit increments on A,B already share w. If it is disconnected, apply the exact classification in section 3: the hole pattern in either part is p+2,p+4,...,p+r. All are isolated holes (no adjacent labels deleted). Both d=2 and d=3 graphs must be connected: they satisfy 2,3≤r since t≥2, and if one were disconnected its holes would consist of consecutive blocks of length at least two by section 3, impossible. Write their common increments as w_2,w_3, without yet asserting w_2=2w.

The two unit components have increments w_left and w_right according to the left and right A-starts. Since both signs exist, p,p+1,p+3 and p+r-1,p+r+1,p+r+2 are retained labels in I, by the explicit isolated-hole pattern and the existence of the adjacent starts at both ends. Split the two length-three differences through these boundary triples:

    w_3 = w_left + w_2,
    w_3 = w_2 + w_right.

Cancellation gives w_left=w_right. This works over every abelian group; merely comparing 2w_left and 2w_right would leave a torsion gap. Hence all unit increments share w.

Induct on 2≤d≤t+1. If the shift graph is disconnected, the classification says all valid d-starts have retained interiors (indeed all intermediate labels), so their increments split into shorter ones and equal dw. If connected, there is at least one valid d-start with a retained interior point: the total in A is ≥2t+1-d, while the starts with wholly deleted interior are consecutive gaps with disjoint interiors, at most k=floor(t/(d-1)). For e=d-1∈[1,t], (e-1)(t-e)≥0 gives d+k≤t+2, and hence 2t+1-d-k≥t-1>0. A split at that interior point makes the common d-increment equal dw. This finishes the induction at the boundary. The argument for r>2t is even simpler: all graphs connected and the same count of interior anchors works (including t=1,r≥3, where i,i+1,i+2 exists directly by the 3t hole bound).

As before, consecutive retained gaps in A,B are at most t+1, so both functions are common affine. Every c∈C has at least r+1>2t raw pair representations in A,B, yielding its forced affine value and sum-zero intercepts.

## 5. Sharpness and integral consequence

The r=2t-1 failure for all t≥1 is A99's isolated-endpoint obstruction, included here to make the exact threshold self-contained. Keep C=I. The endpoint c=r has exactly r+1=2t raw representations a+b=-r, with a∈[-r,0], b=-r-a. Delete any t of those a labels from A, and the reflected complement of size t from B, so none of these pairs survives. Set f_A=f_B=0 and f_C(c)=1 only at the retained endpoint c=r (zero elsewhere). All literal equations hold. It is not affine over the rationals, since A has at least two labels for t≥1 (indeed |A|=3t-1≥2). Thus no smaller uniform sufficient radius can precede 2t for t≥2.

At t=1,r=2, take A=B=I\{0}, C=I, and integer-valued functions

    f_A(a)=1 if a>0, 0 otherwise;
    f_B(b)=-1 if b<0, 0 otherwise;
    f_C(-2)=-1, f_C(2)=1, and f_C(-1)=f_C(0)=f_C(1)=0.

For same positive signs the only possible literal pair is a=b=1,c=-2; for same negative signs it is a=b=-1,c=2. Opposite signs have c∈{-1,0,1}, and the A,B values cancel. Thus every literal equation holds. The A-values at -2,-1,1 are 0,0,1, not affine even over Q. The sufficient radius r≥3 is therefore sharp for t=1.

For the integer lattice take G to be the free abelian group of tagged retained labels modulo literal incidence columns. The functional theorem says it is generated by two intercepts and the common slope w; the third intercept is their negative sum. The map T taking part-count differences and total label sum sends these three to the standard basis vectors in Z^3 (a retained adjacent pair exists in A). The quotient map induced by T has the inverse given by the three generators. Therefore the incidence lattice equals ker T integrally, not just after tensoring with a field. In the obstruction examples an extra rational null direction suffices to disprove saturation.

## 6. Evidence and scope

[SharpTwoPartResilience58.lean](../sims/SharpTwoPartResilience58.lean) kernel-checks 13 declarations under Lean 4.36.0-rc2 with standard axioms only: raw common neighborhoods, exact gap saturation, joint prefix count, both pairing contradictions, exterior/anchor arithmetic, cancellation, and the literal t=1 counterexample. The finite-set graph proof, residue tiling, arbitrary-abelian propagation, and quotient argument above are mathematical proofs, not claimed end-to-end formalized.

The exact undeleted-third threshold resolves the sharp asymmetric companion in A99's theorem; the positive-u result removes its square-root overhead without proving the exact threshold for u>0. These are separate from the equal-budget [A58 radius-five-halves theorem](full-overlap-resilience-agent58.md) and do not resolve Q1/Q5 or increment the original count. Independent review requested.
