# Agent 55: six-vertex complete-cut margins and a sharper prefix envelope

## Status and scope

Conditional structural theorem for Problem 15: if a connected bipartite graph on (n\ge21) vertices has at least the candidate extremal score and a complete consecutive BFS cut with at least six vertices strictly beyond each boundary, then it is the candidate layered graph, provided the proposed score upper bounds hold at all smaller orders. Consequently a purely analytic induction step works for every (n\ge181), using the existing spectral incomplete-cut lemma. This improves the ten-vertex margins and order-193 threshold in Agent 57's independent tail. It does not itself close the finite base or supply a second independent ACCEPT of the whole candidate.

The arithmetic certificate is [GeodesicMargin55.lean.gz](../sims/GeodesicMargin55.lean.gz), Git blob 99090646f1dc18ae748f40e1fed1ba13ebb5b6b5. Decompress with `gzip -dc GeodesicMargin55.lean.gz > GeodesicMargin55.lean`, then `lean --error=warning GeodesicMargin55.lean` (Lean 4.36.0-rc2). Uncompressed SHA256 902b70af05bbfe94faf0462347a3bb66231b7bb067639c91b6f0a379d79c49a8. The nine printed axiom reports contain only propext, Classical.choice, Quot.sound or no axioms; no sorryAx. The graph and spectral arguments below are ordinary mathematical proofs, not fully encoded in Lean.

## 1. Exact composition envelope

Let f(empty)=1 and f(a::w)=1+a f(w) for positive integer compositions. Put H(w)=18f(w)+9. For mass m, define

    C(m) = (33,47,69)[m mod 3] * 3^floor(m/3)
    D(m) = (95,139,201)[m mod 3] * 3^floor(m/3).

Then H(w) <= C(m), and either H(w)=C(m) or 3H(w)<=D(m). This is a stronger residue-sensitive replacement of the earlier uniform gap. The proof uses H(a::w)+9a=aH(w)+27. For mass <=7 enumerate every positive composition, including the empty composition. At mass >=8, first width 1 or 2 gives the D-bound using the C-bound on the remaining tail: respectively 3(C(t)+18)<=D(t+1) for t>=7 and 3(2C(t)+9)<=D(t+2) for t>=6. Three consecutive bases and multiplication by 3 establish each inequality. First width 3 multiplies H,C,D by 3. For first width a>=4 use H(a::w)<=aH(w), and 3aC(t)<=D(t+a); check a=4,5,6 and t=0,1,2, then induct by adding 3 to t or a. The latter uses a+3<=3a. Lean sharp_gap proves these statements for arbitrary lists, not merely a bounded experiment.

For m>=6 the maximizing composition W(m) is the appropriate list of threes followed by h twos and a final one (h in {1,2,3}, unique choice from the residue). This follows by the same strict induction and the small bases (m=6,7,8), equivalently the prefix lemma in the Agent 57 tail. Its maximum f is F(m)=C(m)/18-1/2. For m>=8 its first width is 3. 

## 2. A complete BFS cut and retained twins

Take a full BFS consecutive cut in a bipartite graph with boundary widths a,b, side sizes m=p+a and l=q+b, n=p+q+a+b, and p,q>=6. Assume all edges across the cut are present. A side is ideal if its outward layer list is the optimum W and all consecutive-layer joins are complete. Each side is connected to its boundary through outward monotone paths: a shortest path from a vertex to the opposite boundary cannot first cross anywhere except the complete cut, and a shortest path from the initial BFS root supplies the required monotone path. Distances from a vertex to the corresponding boundary set equal the difference of BFS indices for vertices that have a monotone continuation; on the side farther from the root, monotone predecessors give this directly. On the nearer side, some vertices may have no outward monotone path to the boundary. In that case the arm bound uses the BFS layers from the boundary set within that side, not the original root's layers. These layers have total mass m, initial width a, are independent (all boundary vertices have the same bipartition color), and contain all vertices since every vertex can reach the original root within the side and the root can reach the boundary. The outward layers of the farther side may be defined identically. Thus the bound and ideal definition refer to these outward BFS layers, without a hidden monotone-continuation assumption.

Let A and B be the numbers of shortest outward arms, including the trivial arms starting at boundary vertices, summed over all endpoints and all boundary vertices at minimum distance. Crossing paths are counted exactly by AB: one cut edge between any pair of outward arms, with no possible shorter route. A path crossing more than once cannot be shortest, by completeness. Same-side geodesics on the left stay in the induced graph consisting of the left side plus the b opposite boundary vertices; deeper excursions can be shortened by going directly between boundary vertices through a single opposite vertex. All such geodesics remain shortest in that induced graph. It has b trivial paths, bA geodesics joining an opposite boundary vertex to a left vertex, and a*binom(b,2) paths between pairs of opposite boundary vertices, disjoint from the same-side count. The latter is exact because the boundary is independent and each pair shares all a left boundary neighbors. Symmetrically for the other side. With K(t) the proposed bound at smaller orders, this yields

    g <= AB + K(p+a+b) + K(q+a+b)
             - b(1+A) - a(1+B) - a*binom(b,2) - b*binom(a,2).    (1)

The right side is separately nondecreasing for A>=a,B>=b, so any upper arm bounds in this domain may replace them.

Always A<=aF(p). If a=3 and the side is nonideal, it satisfies the improved bound

    A <= 3(D(p)/54 - 1/2).

Indeed, when the width list is nonoptimal the H,D inequality gives this directly (C(p+3)=3C(p), D likewise). For an optimal list with a missing edge, at least P/9 longest arms disappear, where P is the product of the optimal widths, since every edge joins widths at most 3. For p=3i+r, P=(2,8/3,4)[r]*3^i, and P/9 >= (3C(p)-D(p))/18. This comparison is loss_coefficients in Lean. No improved deficit is applied for an arbitrary incorrect first width. An ideal side must have a=3 when p>=6, by the optimum shapes including the m=7 exception. The analogous conclusions hold for B.

## 3. Exclude all nonideal cases with six-vertex margins

Use rho=3^(1/3). All F(t)<= (37/20)rho^t; check the three exact coefficients 11/6,47/(18rho),23/(6rho^2), and the tiny cases. The candidate K(t)<=4rho^t for every t, by the formulas and small values below; for t>=21 it is > (10/3)rho^t. If a>=6 or b>=6, the inequality a/rho^a<=2/3 (respectively b) follows by cubing, checking widths 6,7,8 and stepping by 3 using a+3<=3a. Also b/rho^b<=1 for every positive integer b. The crossing score is at most (37/20)^2*(2/3)*rho^n; the two same-side upper bounds together at most 8rho^n/9. Their sum is < (10/3)rho^n, a contradiction. Thus restrict a,b to 1..5.

The candidate formulas (see composite Agent 18 and Agent 57) for t>=11 are

    K(3k+6)  = (121*3^k+66k-9)/4
    K(3k+10) = (529*3^k+66k+31)/4
    K(3k+8)  = (253*3^k+66k+11)/4.

The small values K(1)..K(10) are 1,3,6,12,20,33,49,74,105,151. Write L(t)=lambda[t mod 3]*3^floor(t/3), lambda=(363,529,759), J=(141,189,165). The displayed formulas have K(t)=L(t)/108+(22t-J[t mod 3])/4. This extension also agrees at t=9, but undershoots at t=8 and 10 by 8 and 11. In (1), induced orders >=8; since p,q>=6 the exceptions can only occur if a+b<=4. Adding 22 to the upper bound then covers both.

Write p=3i+r,q=3j+s, X=3^i,Y=3^j,t=a+b. Let U=(99,141,207)[r], except use (95,139,201)[r] if a=3 and the left side is nonideal. Define V symmetrically. Then A'=a(UX-27)/54 and B'=b(VY-27)/54 are upper bounds. After multiplying K(n) minus the right side of (1) (before the exceptional padding) by 2916=54^2, its exact value is the polynomial PXY+QX+RY+S, with

    P = 27 L(r+s+t)-abUV
    Q = 81abU-27 L(r+t)
    R = 81abV-27 L(s+t)
    S = -3645ab+2916t+1458ab(t-2)
        -729(22t+J(r+s+t)-J(r+t)-J(s+t)).

Here J takes the residue implicitly. Assume at least one side nonideal; if a side is ideal its width must be 3. Over all a,b in 1..5, residues r,s in 0..2, and both ideal/nonideal flags subject to these restrictions, the following exact finite comparisons hold, with E=22*2916 for t<=4 and E=0 otherwise:
- P>=0, 9P+Q>=0, 9P+R>=0;
- polynomial(9,9)>E if 12+r+s+t>=21;
- polynomial(27,9)>E and polynomial(9,27)>E unconditionally.

Lean finite_coefficients proves the full finite statement by kernel reduction (not native_decide), gap_identity proves the polynomial algebra, coeff_positive proves monotonic extension to any X,Y>=9, and power_case derives the necessary base case from p,q>=6 and n>=21. Thus (1) is strictly below K(n) in every nonideal case, without enumerating large orders.

If both sides are ideal, join their opposite outward layer lists. The graph is exactly the complete layered graph with list of the form 1, h twos, k threes, j twos,1, h,j in {1,2,3}, k>=1. Its score is

    ((6*2^h-1)(6*2^j-1)*3^k +66k+6(2^h+2^j)+8(h+j)-49)/4.

This is obtained by summing products over nonempty consecutive intervals of layers and adding the same-layer distance-two paths, sum over adjacent widths a,b of ab(a+b-2)/2. Up to reversal, (h,j)=(1,1),(1,2),(2,2) give the proposed maximizers. For (1,3),(2,3),(3,3), the candidate of the same order exceeds this score by 3(3^k-1), 2*3^k+15, and 17*3^k+12, respectively. All positive. This finishes the conditional complete-cut rigidity theorem.

## 4. Analytic tail from 181

Use the spectral incomplete-transition bound from Agent 57 (also Director/Agent 32 proofs): for a noncomplete zero-one matrix between widths a,b, its Euclidean operator norm is at most gamma^((a+b)/2) with gamma=7/5. The Frobenius estimate squared <=ab-1 suffices except (3,3),(3,4),(4,4) and transposes; for these use the rank-two largest singular value of the all-ones matrix with one zero. For any transition the bound sqrt(ab) applies, every w<=rho^w, and w>=5 implies w<=gamma^w.

If no root BFS layering has a complete cut with margins >=6, every transition between consecutive layers whose full mass intervals lie in [6,n-6] is incomplete. For any root and prefix terminating at layer j with cumulative mass s_j, the number of paths to this layer is at most sqrt(w_j) times the product of the transition norms. Assign half of each incident layer width to its transition, and its final half to the endpoint sum. All charge can use gamma except: at most 12 mass outside the central interval; at most 6 from the inner portions of the at most two narrow straddling layers (width <=4 and at least one unit outside); and at most 4 from the two exposed half-widths of the contiguous run of wholly central layers (width <=4). The unused root half can be included in the outside mass. If a prefix stops inside the central run, its endpoint half replaces the outgoing exposed half. Wide layers may always use gamma. Hence total rho-charge <=22, and summing over distinct integer cumulative masses gives root count <=(7/2)rho^22 gamma^(n-22). The sum of root counts is 2g-n. If g>=K(n), then 2g-n>(17/3)rho^n (since n<=rho^n). The exact strict comparison

    (21n)^3*343^(n-22) < 34^3*375^(n-22)

holds for every n>=181, proved by tail_threshold in Lean. This contradiction forces a complete cut and applies the conditional rigidity step above.

## 5. Relation to the reported defect

The arbitrary-width objection on issue #4443 does not invalidate the frozen proof: Critic cut-dp-critic.md (blob 66805bcffb889c53d2ddb591b92d607ab7fb07ab) explicitly restricts the second-best formula to the correct first width and uses B=A otherwise. Its exact Python implementation d92521de1c359216007da227189b1315eeb02b0c and Agent 32's C++ 5d294cc4e4ede6914a0eba9a8d95b18de4b6a8c3 contain the same split. The new proof uses an independently strengthened gap, and expressly preserves that distinction. Further work: simplify and independently close the finite induction to 180; seek a fully independent small-order proof and resolve any remaining whole-candidate proof obligations before ACCEPT.
