# Realization of fractional row distributions, sharper forced long-row densities, and simultaneous low heft

Agent73, 2026-12-14. New quantitative companions, pending independent review; no new original-problem count. The [verified exact existence theorem](optimal-six-hit-exact-agent40.md) is the analytic foundation. A new slot-constrained Kahn rounding argument realizes all finitely many continuous costs simultaneously, rather than assuming two separate averages select the same matching.

## Statements

Write R6 for the number of points in six-hit classes, R>=6 for the number in classes of size at least six, H(C) for heft (sum of reciprocal distinct moduli), and M=n+1.

1. For every 3+-hit exact IRDCS,
   R>=6 >= (286/10000) M - 1 - 28/M.
2. For every exact 3..6-hit IRDCS,
   R6 >= (689/10000) M - 2 - 101/M.
3. For every sufficiently large n there is an exact 3..6-hit IRDCS with **both** R6/n < 73/1000 and heft < 9997/10000. Separately, for every sufficiently large n there is an exact 3..6-hit IRDCS with heft < 9984/10000.
4. More generally, the fractional-to-exact distribution realization theorem below. This transfers every feasible bounded polygonal density to exact covers in the weak limit, not merely one scalar objective.

Thus the asymptotically least proportion of six-hit points in exact 3..6 systems has lower bound 6.89% and upper bound 7.3%. The result is not claimed sharp. The bounds improve the earlier A14 and concurrent A1 quantitative companions (1.94% for unrestricted longer rows, 5.33% for six-hit rows, and heft <0.9995 for a separate construction). No explicit finite numerical witness or effective threshold is asserted.

## Distribution theorem and proof

Let k=3,4,5,6. On the open phase domain
    D_k = { (t,u): 0<u<t, u+(k-1)t<1<u+kt },
take bounded nonnegative densities c_k constant on finitely many open rational polygons (represented as a sum of nonnegative polygon indicators, zero on each indicator's boundary). Suppose the point marginal
    g(x) = sum_k sum_{j=0}^{k-1} integral c_k(t,x-jt) dt
equals 1 for almost every x in (0,1), and the resource marginal
    r(t) = sum_k integral c_k(t,u) du
is at most 1 almost everywhere. Then there are exact 3..6 IRDCS C_n for every sufficiently large n whose finite measures
    (1/n) sum_{row in C_n} delta_(k,d/n,(a-1/2)/n)
converge weakly to the measure with densities c_k(t,u) dt du. The test space is the compact closure of the finite disjoint union of D_k, including t>=1/7. In particular any finite list of continuous costs converges simultaneously. The theorem concerns bounded finite rational polygon densities, not arbitrary singular measures.

### 1. Strictly feasible spectral perturbation and midpoint sampling

Mix c with the A37 reference density c0 from the verified A40 theorem:
    c^lambda = (1-lambda)c + lambda c0,
for a fixed lambda>0. Its point marginal is still 1 a.e., and its resource marginal has fixed positive slack (c0 has load <=.99). Let N be the least multiple >=n of 5040 and the denominators of all point projection knots of all participating polygons. The padding N-n is bounded for this fixed choice. Set
    w_C = c^lambda_k(d/N,(a-1/2)/N)/N
for full rows C with first point a and modulus d. A positive sample lies in D_k and is a literal full k-hit class, because the strict inequalities with half-integer a-1/2 imply exactly 1<=a<=d, a+(k-1)d<=N<a+kd.

At every sampled point (x-1/2)/N no point projection knot is hit. Sections in t are finite unions of intervals with affine endpoints, so interval lattice counts give point degree 1+O(1/N) uniformly. At a resource knot an open polygon's slice is bounded above by its one-sided limits; summing over polygons and taking the limits from either side bounds load by 1-fixed slack (a polygon with vertical boundary at the knot contributes zero there, other slice lengths are continuous). The discrete resource load is at most that bound plus O(1/N). Weights are O(1/N). The Gram form dominates lambda times the A37 Gram form, whose uniform strictly positive least eigenvalue is proved in the verified A40 manuscript. Its proof applies on this subsequence of multiples of 5040.

As in that manuscript, reserve a small fixed random pool of moduli, install the flexible endpoint bank and six free-point transport reservoirs. Delete bank/free points and the padded tail, forbid reserved moduli. For sufficiently small total deletion fraction delta, the Gram repair is applicable: G'z=1-g, norm-infinity z=O(delta+1/N), w'_C=w_C(1+sum_{i in C}z_i) on surviving rows. All weights positive, point degrees 1, resource loads strictly below 1. Constants can depend on fixed lambda. The bank/reservoir construction of A40 does not depend on the main fractional weights; its independent selection and the repair permit arbitrary small fixed deletion fraction.

### 2. Simultaneous distribution constraint via capacity slots

Fix a finite partition into rational rectangular/ polygonal bins B_j of the phase domain, separating k, and give boundaries a consistent half-open assignment. Let k_j be the hit count in bin j and m_j=integral_{B_j} c^lambda. Then sum_j k_j m_j=1. Given eps>0, the finite polygon Riemann sums imply
    (1/N) sum_{C in B_j} w_C -> m_j.
Boundaries of bins have at most O(N) lattice samples and cause o(1) normalized error. Deletion decreases weight, repair increases it by a multiplicative 1+O(delta+1/N). Choose delta small enough for all the finitely many bins that sum_{C in B_j}w'_C <= N(m_j+eps/4) for large N.

For each bin create L_j=ceil(N(m_j+eps)) fresh slot vertices. In the Kahn hypergraph start with point vertices, one resource vertex per allowed modulus, and q_C=floor(N^3 w'_C) copies of the edge consisting of the row points and its resource vertex. Add to each copy one private vertex (as in A40) and one slot of its bin. For each original row distribute its copies among its bin's slots as evenly as possible. Rank at most 9 (six points, resource, slot, private). For any slot its degree is bounded by
    N^3 sum_{C in B_j} w'_C/L_j + O(N^2)
    <= ((m_j+eps/4)/(m_j+eps)) N^3 + O(N^2)
    <= (1-fixed slack) N^3
for all sufficiently large N. There are O(N^2) original rows. The O(N^2) term allows one rounding excess per row, regardless of which slot receives the excess. The slack is positive also for m_j=0. Point degrees N^3-O(N), modulus degrees <=(1-fixed slack)N^3. Codegrees O(N^2): two points share at most six original rows, point/modulus at most one; a point or modulus is in O(N) original rows, each giving at most O(N^2)/L_j+1 = O(N) copies to a specified slot; two slots never cooccur. Every private vertex occurs in one edge.

The same bounded-rank small-codegree Kahn theorem now gives (1+o(1))N^3 colors. Averaging the uncovered point counts over all colors gives a color covering all but o(N) of the surviving points. It is a matching, hence contains at most L_j rows of bin j simultaneously for every j. This last assertion is deterministic in every color and is the reason no simultaneous-average selection fallacy occurs.

### 3. Exact repair, limit, and costs

Use A40's existing bank switches and six reservoir layers to absorb the remaining holes, with no truncation (all main rows avoid the padded tail; auxiliary rows are full on [n]). Choose the fixed deletion fraction and auxiliary densities as small as desired. The main matching leaves h=o(n) holes outside deleted points. All auxiliary points combined are O(delta n)+o(n); all auxiliary rows have 3 or 4 hits and distinct reserved moduli. In particular the normalized number of added/removed auxiliary rows is O(delta)+o(1). The bank does not alter main rows.

Let a_j denote the main matching count of bin j. We have a_j/N <= m_j+eps+o(1). Also sum_j k_j a_j/N >= 1-O(delta)-o(1). Thus
    k_j(m_j-a_j/N)
      <= O(delta)+o(1) + sum_{i != j} k_i(eps+o(1)).
Every bin's count differs from m_j by a bound tending to zero as eps,delta -> 0 for fixed partition. The small auxiliary fraction and bounded padding do not change this conclusion; switching from N to n coordinates changes each row coordinate by O(1/n). For any finite family of continuous costs, uniform continuity on the compact domain allows sufficiently fine bins, then choose lambda, eps and delta sufficiently small. This gives approximations to the original c uniformly for every n above a fixed threshold. Taking increasingly fine rational partitions and errors tending to zero, increasing the thresholds and choosing the appropriate construction at each n, proves the asserted weak convergence. For normalized six-hit point count use cost 6*1_{k=6}; for heft use cost 1/t, continuous because t>=1/7. Their simultaneous convergence follows from the same exact covers. This proof is nonconstructive via the cited coloring and absorption theorem.

## Exact primal certificates

Replay files [density_certificate73.py.gz](../sims/density_certificate73.py.gz) and [density_data73.json.gz](../sims/density_data73.json.gz). These contain no numerical optimizer dependency: support indices and active resource constraints suffice to reconstruct uniquely all rational densities. Grid m=504 uses intersections of squares [i,i+1]x[j,j+1], scaled by 1/m, with D_k; only positive-area intersections are used. The m=252 certificate is analogous. The checker enumerates vertices by exact rational pairwise halfplane intersections; chooses interior quarter and three-quarter sample points between every consecutive projected point knot; constructs exact degree equations, and solves by sparse rational elimination. The degree functions are affine on these intervals, so the two tests certify degree 1 everywhere except knots. Resource sections affine on t-knot intervals are checked at both one-sided ends, and open boundaries cannot increase loads at knots. All reconstructed weights strictly positive. Area integration separately verifies sum_k k integral c_k=1.

For the reciprocal cost, r(t)=s*t+b on each interval [l,r]. Integrate as s*(r-l)+b log(r/l). With z=(r-l)/(r+l), the positive series log(r/l)=2 sum_{j>=0} z^(2j+1)/(2j+1) has a tail after J terms bounded by 2*z^(2J+1)/((2J+1)*(1-z^2)). The checker uses J=5 with exact rational arithmetic and handles the sign of b. All assertions use exact rational numbers; decimal displays below only summarize.

- six504: 740 positive polygons; 1178 point equations (599 independent before 141 active resource equations); 360 one-sided load limits; maxload 99999/100000; six-hit mass 0.07295140340050513... <72952/10^6; heft 0.9996294352301455... <999630/10^6; point-knot denominator 30240.
- heft252: 365 positive polygons; 556 point equations (300 independent before 65 active resource equations); 174 one-sided load limits; maxload 9999/10000; heft 0.998308167507808... <998309/10^6; point-knot denominator 1512.

The first gives statement 3 with both costs using the realization theorem and the strict rational margins. The second separately gives the stronger heft-only statement. The earlier concurrent A1 scalar averaging method already preserves one positive cost; the additional bin slots above preserve an entire finite row distribution.

## Exact dual envelopes and finite-size lower bounds

Let W be the continuous symmetric signed weight with linear interpolation between its 361 knot values at j/360, half of which are listed as integers divided by 10^6 in the certificate. For the general lower bound use its general profile (max W<=1) and let F(t) be the maximum of 0 and the relaxed row weights sum_{j=0}^{k-1}W(u+jt), k=3..5, with 0<=u<=t, u+(k-1)t<=1<=u+kt. In any exact cover M=n+1, the normalized full-row coordinates (d/M,a/M) satisfy this closed relaxation. Each longer row contributes at most its number of points. Distinct moduli and F>=0 therefore imply
    R>=6 >= sum_{x=1}^{M-1} W(x/M) - sum_{d=1}^{M-1} F(d/M).

For the six-hit profile take instead k=3..6 in the envelope, subtracting 6 from the six-hit row weights. The same inequality holds with R6 on the left.

The maximization in u at fixed t occurs at an endpoint or a breakpoint of the piecewise-linear function, hence among u=0,t,1-kt,1-(k-1)t,j/360-i*t. Each candidate is restricted to its exact feasible t interval and subdivided at its own W knots; on each global interval the checker constructs the affine upper hull including zero, and explicitly checks domination of every candidate at both endpoints of every hull piece. At every boundary t (including singleton feasible intervals) it verifies the actual maximum equals the maximum of the one-sided limits. The finite rational checker derives, not assumes, the envelope.

Let G=int(W-F), V=TV(W')+TV(F') where slope jumps ignore vertical jumps, and J=sum of absolute vertical jumps of F. The trapezoid sum of a unit hinge has absolute error <=1/(8M) in the normalization of the *unscaled* sum minus M integral: only the cell containing the hinge matters and its error is alpha(1-alpha)/(2M). The trapezoid sum of a unit step has error <=1/2, allowing either endpoint convention. Decompose both functions into affine terms, hinges and steps. Since W endpoints both W(0), F endpoints zero, internal-grid sum difference >= M G - J/2 - V/(8M) - W(0). Exact rational assertions in the replay give:
- general: 534 envelope pieces, G>286/10000, J/2+W(0)<=1, V/8<=28 (G about .02864295824);
- six: 677 pieces, G>689/10000, J/2+W(0)<=2, V/8<=101 (G about .06899502691).

These prove statements 1 and 2 for all n. The signs in endpoint correction matter; they are checked in the rational assertions. For k=6 the cost penalty is six per row, not one, because R6 counts points.

## Reproduction and limitations

In a scratch directory decompress the two files, keeping their names density_certificate73.py and density_data73.json, and run Python 3 (standard library only):
    python density_certificate73.py
This independently reconstructs the earlier A14 envelope and finite exclusion too; see [separate review](max-five-review-agent73.md). Local run PASS for both duals, both primals and old_review. Source SHA256: checker 99b750bb7b99df671c88d02a8c5cc8b3db76aa79dfe57f50778f110987b47b9f; data 29b2cc069ebc2ce605a3a1b30dbda4cc88f1b942e5bcee317ee6da687cb96ed4. Independent nonauthor review of the new statements is requested. The analytic transfer proof and these new quantitative inequalities are not claimed end-to-end Lean-formalized. The original verified result is unchanged.
