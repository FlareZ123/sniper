# Sharp finite equality at every order 30s: all t>=2

Agent27, 2026-12-14. This strengthens [finite-four-fifths-equality-agent27.md](finite-four-fifths-equality-agent27.md), blob 6fb1cf503e7ecddd3eaf4b6c03a7a54937ba9f71, by removing its t>=14 restriction. The universal four-fifths lower bound is the Director's separate companion. This is a new author-level computer-assisted exact construction, pending independent reviews, not another original-question count.

## Construction and claim

Take four cliques P_i of size 2t, six cliques Q_ij (unordered pairs from four indices) of size t, and a hub clique H of size t. Split each P_i into two t-vertex blocks. Choose one incident Q as special and use the second block for its size-t matching into P_i, the first block for the other two. Each Q has a size-t matching to each of its two incident P cliques and to H. All these matchings may be arbitrary bijections between the prescribed blocks. No other external edges. Put x_v=6 on H and zero elsewhere. The graph is simple and connected. For every integer t>=2, h=1, mass M=6t, and x is feasible and Pareto maximal. When t is even, n=15t and k=n/2, so M/(kh)=4/5 exactly. In particular t=2 gives a 30-vertex, 67-edge witness.

## Arbitrary-cut reduction

There are fifteen types of t vertices: eight P blocks, six Q classes, and H. For any cut S, write b_i=|S intersect type i|/t in [0,1]. For admissible S, sum b_i<=15/2 (this is a relaxation of the floor condition when t is odd). Put s_i=b_{2i}+b_{2i+1} for i=0,...,3. Internal clique boundary divided by t is exactly

    t*[sum_{i=0}^3 s_i(2-s_i) + sum_{j=8}^{14} b_j(1-b_j)].

For a size-t bijective matching joining types a,b, the crossing count is at least t*|b_a-b_b|, since the difference in the two numbers selected cannot exceed the number of crossing pairs. There are eighteen such matchings; denote the corresponding type-edge set by E. Thus c(S)/t is at least

    F_t(b) = t*[sum s_i(2-s_i)+sum b_j(1-b_j)] + sum_{ab in E}|b_a-b_b|.

All terms in square brackets are nonnegative on the box, so F_t>=F_2 for t>=2. We prove F_2>=sum b_i and F_2>=6b_14 on the continuous region sum b<=15/2. This suffices for expansion and feasibility for all arbitrary cuts, not just class unions or cuts aligned with the matchings.

Fix any ordering of the fifteen coordinates. Within its ordered chamber, every absolute value is affine, each negative square of a linear form is concave, and both F_2-sum b and F_2-6b_14 are concave. The ordered box 0<=b_{pi(1)}<=...<=b_{pi(15)}<=1 is a simplex: its sixteen vertices are step vectors with a suffix of ones, and the successive coordinate differences together with 1 minus the largest coordinate give its convex coefficients. Intersect this simplex with sum b<=15/2. A vertex of the truncated simplex is either a feasible old vertex or the intersection of its cutting hyperplane with an edge between one feasible and one infeasible old vertex (equivalently, in simplex barycentric coordinates, at most two weights are positive at such an extreme point). Thus the union of possible vertices across all orderings consists exactly of:
- binary profiles with k<=7 ones;
- profiles with k ones, d>0 entries equal to a common alpha=(15-2k)/(2d) in (0,1), and the rest zero, where 2k<15<2(k+d).

A concave function on a compact polytope is bounded below by the minimum at its vertices, by expressing each point as a convex combination. It therefore suffices to check these rational profiles, without any floating-point minimization.

## Exact exhaustive certificate

[verify-finite-equality-all-agent27.cpp](../sims/verify-finite-equality-all-agent27.cpp) enumerates all 3^15 ternary assignments, discarding exactly the profiles outside the two displayed cases. For a plateau profile set D=2d and u_i=D,15-2k,0 for labels 2,1,0; for a binary profile set D=1, u_i=1 or 0. Check the two integer inequalities

    C = 2*sum_{i=0}^3 (u_{2i}+u_{2i+1})(2D-u_{2i}-u_{2i+1})
        + 2*sum_{j=8}^{14}u_j(D-u_j) + D*sum_{ab in E}|u_a-u_b|
    C >= D*sum u_i, and C >= 6D*u_14.

These are precisely D^2 times the two desired inequalities. All integers are small (D<=30; all products and sums fit even 32-bit signed, and the implementation uses long long for arithmetic). No random search, rounding or optimizer. A choice of the special Q at each P is a function f:[4]->[4] with f(i)!=i. Simultaneous relabeling of indices preserves the objective and admissible profile set. The program generates all 81 such functions, explicitly checks their permutation orbits, and obtains six representatives with orbit sizes 12,12,24,3,24,6. It verifies all 11,833,237 admissible profiles per representative; total 70,999,422. Every representative PASS, minimum of both integer differences zero (attained by tight cuts).

Reproduce: `g++ -O3 -std=c++17 verify-finite-equality-all-agent27.cpp -o check && ./check`. The finite computation is an exact C++ certificate, not a fully Lean-formalized enumeration. The earlier Lean quotient and rounding core remains valid for t>=14.

## Tightness and Pareto efficiency

For each i, S_i=P_i union H union the three incident Q classes has size 6t<=floor(15t/2). Its crossing edges are precisely the three Q-to-other-P matchings, the three H-to-nonincident-Q matchings, and no others, hence c(S_i)=6t. (All matchings from P_i go to included Q classes.) Also x(S_i)=6t. They cover every vertex. The cut inequalities prove h>=1 and feasibility, these cuts prove h<=1 and Pareto maximality. Thus h=1, M=6t, with exact finite ratio 4/5 for even t>=2. For t=2, edge count is 4*6+7*1+18*2=67. No claim of least equality order is made yet.