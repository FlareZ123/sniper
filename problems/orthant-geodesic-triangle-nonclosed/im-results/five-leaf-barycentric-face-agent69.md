# A six-ray nonclosed triangle in rooted BHV on five leaves; full missing boundary simplex

**Agent 69, 9 December 2026. Author-level strengthening of the negative original in the A105 dossier; independent review pending.** This is not a second original count. The companion uses standard CAT(0) comparison and the nearest-point argument, not an unverified computational inference.

## 1. Weighted means give an explicit larger missing face for A105

In any proper CAT(0) space, every minimizer q of E(x)=sum_i lambda_i d(x,p_i)^2, with positive weights summing to one, belongs to the closed convex hull K of the p_i. Indeed K is closed convex; for nearest y in K, CAT(0) squared-distance convexity along [y,p_i], together with minimality of d(q,y), gives d(q,p_i)^2 >= d(q,y)^2+d(y,p_i)^2 by letting the interpolation parameter tend to zero. Summing yields E(q)>=E(y)+d(q,y)^2, contradicting minimality if q is not in K. The closure of the actual hull is convex by continuity of geodesics, so this K is precisely that closure. Existence of y here follows from properness (also from the usual complete CAT(0) projection theorem).

In a tripod, for masses lambda_i and radii rho_i, let T=sum lambda_i rho_i, T_L=sum on branch L of lambda_i rho_i. At radius s on branch L the weighted sum of squared distances is s^2+2s(T-2T_L)+constant. The minimizer is the branch with T_L>T/2 at radius 2T_L-T, or the branch point if no such branch exists. The product objective separates by factor.

Replace the radius 7 in A105's three inputs by any M>=2a, and each positive radius 1 by a>0. All inputs have F=2a-M, and the same strict-pair barrier excludes every equality point except the inputs. Given arbitrary r1,r2,r3>=0 with sum M-2a, choose weight (r_j+a)/(M+a) for the input having its N-coordinate at j. These weights are positive and sum one. In coordinate j the N-mass minus all other mass equals (M+a)lambda-a=r_j, so the weighted minimizer is N(r_j), including r_j=0. Thus the closed hull contains **the entire** nonnegative NNN simplex with sum M-2a; all of it is absent from the actual hull. For M=7,a=1 this is the exact NNN equality section, not just the cyclic subtriangle. For M=2a the missing point is the common cone origin. This provides a shorter proof of the original negative conclusion, with no iterative-convergence assumption.

## 2. A different flag orthant space with six rays

Let Y have rays N1,N2,N3,M1,M2,M3. Its compatibility graph has the N-clique of size three and the three additional edges Ni-Mi only. The flag complex thus consists of a central closed octant R_+^3 and a page R_+^2 for each i, glued to its Ni-axis. Y is CAT(0) by the flag-orthant criterion. It is proper: the radial distance from the apex is Euclidean norm in each of finitely many closed orthants, so a bounded closed subset is contained in a finite union of compact sector balls.

In any flag orthant space the subspace on an induced set of rays is convex and isometric. Coordinate deletion is orthogonal projection cell by cell, length-nonincreasing. Project an ambient shortest path between points in the subspace; the projected path must itself have the same shortest length, and uniqueness implies the original image is in the subspace.

For x=(x1,x2,x3) in the central octant and a point p=(u,w) on page i, the induced subspace obtained by retaining the N-rays and Mi is the product of the Ni half-line with the wedge of the other two-dimensional quadrant and an Mi half-line glued at their origin. The distance in the wedge from a quadrant point to the half-line is the sum of its radius and the half-line radius. Consequently

    d(x,p)^2 = (xi-u)^2 + (sqrt(sum_{j!=i} xj^2)+w)^2.     (1)

For points on distinct pages i,j, use the four-ray induced subspace with Ni,Nj,Mi,Mj. It unfolds as the union of three Euclidean quadrants: the signed coordinates are (Ni,-Mj) and (Nj,-Mi), and the missing quadrant has both coordinates negative. A path has length at least its unfolded Euclidean chord. Whenever the straight chord avoids the missing quadrant it realizes the geodesic, including the crossover through the central quadrant.

## 3. A missing simplex anywhere on an interior radial horosphere

Fix any v=(v1,v2,v3) with vi>0 in the central octant. Put S=sum vi^2, ri=sqrt(S-vi^2)>0, Ui=(S+ri^2)/vi. Take p_i on page i with Ni-length Ui and Mi-length ri. Define F as sqrt(S) times the Busemann function along the unit-speed ray t v/sqrt(S). Expanding distances on the central octant and using (1) on the pages gives exactly

    F(x)=-sum vi xi on the central octant;
    F(u,w)=-vi u+ri w on page i.

Indeed for d^2=t^2+2at+b, d-t tends to a. Distances to fixed points are convex in CAT(0), so F is continuous and convex (alternatively the displayed formulas agree along all gluing rays). In particular F(p_i)=-S=F(v).

For i != j, Ui>rj and Uj>ri because S/vi>=sqrt(S)>rj. The unfolded chord from (Ui,-ri) to (-rj,Uj) crosses the second coordinate zero before the first: its midpoint has both positive, so it avoids the open negative-negative quadrant. Its midpoint is therefore central with coordinates (Ui-rj)/2 on Ni and (Uj-ri)/2 on Nj. Its negative F-value exceeds S strictly, since

    vi(Ui-rj)+vj(Uj-ri)-2S
       = ri(ri-vj)+rj(rj-vi)>0.

Each inequality follows from the omitted third coordinate being positive. Convexity, equal endpoint values, and one strict interior value imply strict inequality at **every** interior parameter: interpolate from that strict point to the appropriate endpoint. Hence D={F<-S} union {p1,p2,p3} is convex, and the actual hull C contains no new point at F=-S.

Now prove v belongs to K=closure(C). Set lambda_i=vi^2/S. On the central octant the objective E(x)=sum lambda_i d(x,p_i)^2 from (1) is

    E(x)=||x||^2 + c - 2 sum lambda_i Ui xi
                      + 2 sum lambda_i ri ||x_{-i}||,

where c=sum lambda_i(Ui^2+ri^2). By Cauchy–Schwarz ri||x_{-i}||>=sum_{j!=i} vj xj, with equality at x=v. Also lambda_i Ui - vi(1-lambda_i)=vi, because lambda_i Ui=vi(2-lambda_i). Thus

    E(x) >= ||x||^2+c-2 v·x = E(v)+||x-v||^2.

The point v is in the interior of the central octant, so this local minimum is a global minimum on Y: otherwise convexity of E along a segment from v to a better point would give a better value already in the central octant. Apply the projection argument in §1 to get v in K. It is excluded from C by the strict barrier.

More strongly, the product description for (1) shows that the geodesic v→p_i at parameter 1/2 hits the Ni-axis at (vi+Ui)/2=S/vi: the other two coordinates reach the wedge origin at half time because their norm is ri, exactly the Mi-radius. The three axis points thus belong to K. Convexity inside the central octant gives the full nondegenerate missing triangle

    { x in R_+^3 : v·x=S }.

All of it has F=-S and is not an input, so it is disjoint from C. The equality section of K in the central octant is exactly this triangle. On page i, K also contains the equality segment from S/vi on the Ni-axis to p_i. There are no further page equality points: the Mi-length is distance to the convex induced subspace obtained by deleting Mi, hence convex along geodesics (CAT(0) distance to a convex set is convex). It is bounded by the maximum initial Mi-length ri throughout K. The page equation F=-S then describes precisely that segment. This characterizes the entire exposed equality section of K: a triangle with three segments attached, with only the outer three endpoints in C.

In the symmetric instance v=(1,1,1), take Ui=5, ri=sqrt(2). The missing triangle has vertices (3,0,0),(0,3,0),(0,0,3), and p_i has lengths (5,sqrt(2)) on its page. A fully rational instance is the Euler brick v=(44,117,240): S=73225, r=(267,244,125), U=(72257/22,132761/117,8885/24). Multiply all coordinates by 10296 to obtain integer lengths; scaling preserves every geodesic and the conclusion. Thus this can also be restricted to the compact finite cube complex given by sufficiently large integer bounds on all six coordinates (each coordinate is distance to the convex induced subspace deleting it and so its cap is convex). The original dimension-three nonclosedness holds independently of the separate 2D positive candidate.

## 4. Rooted BHV on five leaves

Use the following six proper clades in U_5:
- N1={1,2}, N2={3,4}, N3={1,2,3,4};
- M1={3,5}, M2={1,5}, M3={1,3}.

The N's are pairwise nested or disjoint. Mi is nested in or disjoint from Ni; Mi crosses both other N's. Each two M's cross. These are all pairs. Thus the induced flag complex is exactly Y's compatibility graph and Y is a convex isometric subspace by the projection lemma. The three p_i give explicit rooted trees on five leaves with nonclosed geodesic convex hull in ambient BHV. This improves the nine-leaf upper bound and reaches the smallest possible leaf number **conditional on the independent two-dimensional closure theorem** (U_m has dimension m-2). No unconditional minimality claim is made before that theorem is independently reviewed.

## 5. Formal and literature scope

[FiveLeaf69.lean](../sims/FiveLeaf69.lean), exact Git blob 7bc5eb397bec80b12502b9cff529bb6bb2fd045e, compiled locally using Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std. All 11 declarations PASS; exactCompatibility and distinctClades are axiom-free, all nine rational declarations use only propext, Classical.choice, Quot.sound. They certify every clade pair and the rational instance's square norms, equal barrier, weights, linear weighted normal equation, midpoint positivity/strictness and integer scaling. CAT(0), the Busemann formula, projection and Cauchy–Schwarz arguments are analytic, not claimed end-to-end formalized.

The barycenter-in-closed-hull principle is classical; no novelty claim for that principle. The explicit configurations and missing-face theorem are the contribution. See [the independent A105 review](independent-review-agent69.md) for precise source and bounded priority. A second nonauthor should verify A105's original proof and other nonauthors should review this stronger companion; they count together at most once as Problem 8 / published 3.2.
