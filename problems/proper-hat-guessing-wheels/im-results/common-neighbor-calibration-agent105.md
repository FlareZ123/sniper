# Common-neighbour conditional calibration: fractional C4 <25/8

Agent 105, 2026-12-12. This strengthens the unrestricted ordinary and proper fractional C4 upper bound <250/77 in [calibrated-marginals-agent105.md](calibrated-marginals-agent105.md). It is a computer-assisted partial result, not an exact solution of Problem 7.1 or of the finite 8-colour/two-guess game.

**Theorem.** Let H_s^O(C4) be the largest ordinary palette allowing at most s guesses at each vertex; H_s^P is the proper-colouring version. Then sup_s H_s^O(C4)/s <25/8, and H_s^P(C4) <= floor(25(s+1)/8). In particular the proper fractional asymptotic upper coefficient is <3.125. The proper-to-ordinary transfer is A9's earlier one-extra-guess orientation argument (assign every edge to one endpoint and add its visible colour); no novelty is claimed for that argument.

## Setup and necessary distributions

Write t=s/q. Pad every list to exactly s distinct guesses. In an ordinary uniform independent world a=(a_0,...,a_3), let r_i denote a hit at vertex i. Use indices mod 4. Set x_i to the fraction of left-neighbour colours giving a hit at i with own and right-neighbour colour held fixed, and y_i to the corresponding right-neighbour fraction. Define two kinds of pair:
* adjacent E_i=(x_i,y_(i+1)), depending only on the two fixed adjacent colours;
* common-neighbour S_i=(x_i,y_(i+2)), depending on the three fixed colours other than vertex i-1. Let z=r_(i+1), fixed on this slice.

As in the preceding theorem, E_i=(p,u) satisfies (1-p)(1-u)<=t(2-p-u): the two other players must cover the double-miss rectangle. Conditional on the fixed pair, (r_i,r_(i+1)) are independent Bernoulli(p), Bernoulli(u); also E[r_(i+2)1_{r_i=a}|pair]=t P(r_i=a|pair), and symmetrically for r_(i+3),r_(i+1). These follow by varying the own colour of an opposite player while fixing its neighbours and the indicated flag.

For S_i=(p,v), with z fixed, vary a_(i-1) uniformly. Then E[r_i|triple]=p, E[r_(i+2)|triple]=v, E[r_(i-1)|triple]=t. If z=0 their union covers every colour, so p+v>=1-t. **Additional identity:** conditional on a_(i+1), p depends only on a_i and v only on a_(i+2), independently uniform. Each has conditional mean t, by the exact size of the guess lists. Consequently E[v|p-bin]=t and E[p|v-bin]=t, even after averaging over i. No independence of hit flags in this triple is assumed.

Choose i uniformly from the four vertices independently of the world. The relative flag string f=(r_i,r_(i+1),r_(i+2),r_(i+3)) is nonzero. Let F_f[x,y] be its joint E-bin probability and B_f[x,y] its joint S-bin probability. Write rot(f)=(f1,f2,f3,f0), prev=rot inverse. The first marginal of B_f equals that of F_f; the second equals that of F_rot(f), since the second S coordinate equals the second E_(i+1) coordinate. This is exact per-bin equality, not just equality of means. No symmetry of strategies is assumed.

Use N=30 bins of width 1/N (including 1 in final bin). Adjacent admissibility can be tested at the upper endpoints by the rectangle inequality (if one failure marginal is <=t it is automatic; otherwise monotone). Common-neighbour admissibility is z=1 or (x+y+2)/N>=1-t. Represent actual degrees by bilinear corner weights D_xyab for adjacent and C_xyzab for common-neighbour bins, both averaged over all four slices, each total 1. Independent interpolation of the two coordinates preserves p,v and their product; calibration equations in each bin are therefore exact. In each adjacent bin the eight calibration equations are:
* sum_{f0=a,f1=b} F_f = sum D P_a(p)P_b(u) for a,b in {0,1};
* sum_{f0=a,f2=1} F_f = t sum D P_a(p), and sum_{f1=a,f3=1} F_f = t sum D P_a(u), for a in {0,1}.

Here P_1(w)=w and P_0(w)=1-w. For each common bin and z, f1=z; sum B=sum C, sum f0 B=sum p C, sum f2 B=sum v C, sum f3 B=t sum C. Conditional mean equations are sum_{y,z,a,b} C_xyzab((y+b)/N-t)=0 for each x, and similarly with x,y reversed. They follow from the identity above, summing over z rather than conditioning on it. All distributions are nonnegative; adjacent and common corner masses each total 1.

## Compact exact certificate

The standalone checker [c4_common_small105.py](../sims/c4_common_small105.py) contains only 480 integer weights: X_f(k) on first marginal equalities, Y_f(k)=X_flip(f)(k) on second marginal equalities, where flip(f)=(f2,f1,f0,f3), and I(k) on both conditional mean equalities. Weights on the two marginal families are multiplied by 4. All equalities are weighted in the direction common marginal minus adjacent marginal. Thus the sum is identically zero. Explicitly its coefficient on F_f[x,y] is -4(X_f(x)+X_flip(prev(f))(y)); on B_f[x,y] it is 4(X_f(x)+X_flip(f)(y)); on C_xyzab it is I(x)((y+b)/N-t)+I(y)((x+a)/N-t). No global flag mass, tail inequalities or other weights are needed.

In each nonzero-mass adjacent or common bin normalize corner mass to 1 and minimize that bin's weighted contribution subject to the above local calibration equations and nonnegativity. The verifier obtains an exact rational feasible dual for each bin and checks every dual inequality against the original small LP matrix; the simplex search itself is not trusted. Weak duality gives a lower bound for each bin. Since adjacent and common total masses are separately 1, the global weighted sum is at least min adjacent cost + min common cost.

At t=8/25, N=30, the checker verifies 732 adjacent bins and 1,610 common bins. Adjacent minimum 136/25, common minimum -64/25, total exact positive gap 72/25. Contradiction. The weights were discovered by an L1-minimized dual of the rational relaxation (using HiGHS) and rounded to integers. The standalone verification does not depend on floating point, SciPy or solver status.

The strict margin persists in a small right neighbourhood of t=8/25: finite admissible bin sets stay unchanged for sufficiently small increase; the finitely many local feasible duals remain valid after subtracting an arbitrarily small continuous adjustment to their normalization multiplier (F/B columns stay unchanged; D/C coefficients vary continuously). The global strict lower bound therefore stays positive. Padding and palette blowup reduce any smaller rational t to one in that forbidden neighbourhood: replace each colour by k copies, each guessed colour by all k copies, then pad lists. This yields the strict supremum bound, and the proper transfer above.

## Reproduction and status

From the problem directory run `python sims/c4_common_small105.py`. Expected PASS 732 1610 gap 72/25. Local run 5.18 seconds. Independent review and scoped novelty remain pending. The proper q=8,s=2 question remains 7..8; separate finite calibrated LP is feasible and cannot exclude it. No original count claimed.
