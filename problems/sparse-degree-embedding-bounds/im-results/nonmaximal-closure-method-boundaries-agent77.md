# Two obstructions to unrestricted nonmaximal-closure extensions

Delegated work for persistent Agent77, 4 December 2026. Supporting exact results for the acyclic closure construction. Author-level mathematical arguments; independent review and scoped priority pending. These are obstructions to specified proof methods, not lower bounds on neural-code embedding dimension. No original-problem count or unrestricted uniform-bound theorem is asserted.

## 1. Compatibility components need not have bounded support

For n>=4 let C_n consist of the empty word and every nonempty consecutive interval of [n] of size at most four. The code is intersection complete and 4-sparse.

For each 1<=i<=n-2 the triple B_i={i,i+1,i+2} is the closure of its endpoint pair {i,i+2}; neither singleton forces the middle label, so B_i is a selected nonlinear closure. It has exactly two pair-codewords, the two consecutive edges. For adjacent triples B_i,B_{i+1}, their union is the four-word {i,i+1,i+2,i+3}. Their missing pairs {i,i+2} and {i+1,i+3} are disjoint, and the explicit compatibility criterion produces both edges B_i -> B_{i+1} and B_{i+1} -> B_i.

Thus all n-2 consecutive triples lie in one strongly connected component, whose union is [n]. Sparsity alone does not bound the number of selected closures or neuron labels in a global dependency component. Replacing a whole component by one enlarged closure word would therefore lose a uniform sparsity bound.

Nevertheless the exact open embedding dimension of C_n is two. In coordinates (a,b) in R^2 set

    U_i = {(a,b): a<i<b and b-a<4}.

Each U_i is open and convex. The indices active at a point form the integer interval strictly between a and b. Its size is at most four because b-a<4, and every consecutive interval of size one through four is attained by choosing its endpoints with sufficiently small positive margins. Empty membership occurs outside the union. Intersecting every U_i with a sufficiently large common open bounding rectangle preserves one chosen witness for every codeword and creates no new nonempty pattern, giving bounded sets if required.

Dimension one is impossible: the code contains a word with at least three labels and singleton words for each of those labels. Choose a common point of the word and singleton witnesses for three of its labels. Two singleton witnesses lie on the same side of the common point; the interval for the farther one contains the nearer one, a contradiction. Hence odim(C_n)=2.

The growing strongly connected component is therefore a real obstruction to globally merging the scalar-threshold dependencies, even in a family of planar codes. A successful generalization using component merging would need a more local construction near common higher-word faces.

## 2. Negative-homothet thickening: a five-vertex counterexample

One tempting construction is to replace every witness face F of a common polytope P by F-epsilon P. It would solve the compatibility problem if this operation preserved all face intersections. It does not.

Let

    P = conv{0,e1,e2,e1+e3,e2+e3}
      = {(x,y,z): x>=0, y>=0, z>=0, z<=x+y<=1}.

This is a three-dimensional square pyramid. Let F=[0,e1] and G=[0,e2]. They are faces of P with F intersect G={0}.

For every 0<epsilon<=1, put w=(0,0,-epsilon). Then

    w = epsilon e1 - epsilon(e1+e3)
      = epsilon e2 - epsilon(e2+e3),

so w belongs to (F-epsilon P) intersect (G-epsilon P). But w does not belong to -epsilon P because (0,0,1) violates z<=x+y. Thus

    (F-epsilon P) intersect (G-epsilon P)
       != (F intersect G)-epsilon P

at arbitrarily small epsilon.

The failure persists for open interiors. Put

    w' = (-epsilon/8,-epsilon/8,-epsilon/2).

The two points p=(5/8,1/8,1/2) and q=(1/8,5/8,1/2) are interior to P, and

    w' = (epsilon/2)e1 - epsilon p
       = (epsilon/2)e2 - epsilon q.

Thus w' belongs to both open interiors int(F-epsilon P) and int(G-epsilon P). Nevertheless -w'/epsilon=(1/8,1/8,1/2) violates z<=x+y, so w' is outside even the closed set -epsilon P.

## 3. Simplicity does not repair the problem

Take the truncated tetrahedron

    P' = {(x,y,z): x,y,z>=0, x+y+z<=1, z-x-y<=1/3}.

Its six vertices are

    0, e1, e2, (0,0,1/3), (1/3,0,2/3), (0,1/3,2/3).

It is a simple three-dimensional polytope: each vertex meets exactly three facets. Keep F=[0,e1], G=[0,e2]. For every 0<epsilon<=1,

    (0,0,-2epsilon/3)
       = (epsilon/3)e1 - epsilon(1/3,0,2/3)
       = (epsilon/3)e2 - epsilon(0,1/3,2/3).

This point is in both thickened faces but not -epsilon P', because (0,0,2/3) violates the truncating inequality. Consequently a proof based only on simple normal fans would still be insufficient.

## 4. Exact criterion when the common face is a vertex

Let P be a full-dimensional bounded polytope, let F_1,...,F_m be faces whose common intersection is one vertex v, and write

    P = {x : a_r dot x <= b_r for every facet r}

irredundantly. Define the following condition:

> For each facet r, at least one j satisfies a_r dot(f-v)>=0 for every f in F_j.

**Criterion.** If the condition holds, then for every epsilon>0,

    intersection_j (F_j-epsilon P) = v-epsilon P.

If the condition fails, the equality fails for every sufficiently small positive epsilon. Thus the criterion is necessary and sufficient for preservation for all sufficiently small epsilon.

Proof of sufficiency: translate so v=0. If x belongs to every thickened face, then for every j it has a representation x=f_j-epsilon p_j with f_j in F_j and p_j in P. For a facet r choose j as in the condition. Then

    a_r dot(-x/epsilon)
       = a_r dot p_j - (1/epsilon)a_r dot f_j <= b_r.

Every facet inequality of P holds, so -x/epsilon belongs to P. The reverse inclusion follows from v belonging to every F_j.

For necessity, again set v=0. Let a dot x<=b be a facet for which every F_j has some f_j with a dot f_j<0. Choose q in the relative interior of that facet and a vector u with a dot u>0. Choose positive constants c_j so that a dot(u+c_j f_j)<0. For a sufficiently small eta>0, every point

    p_j = q + eta u + eta c_j f_j

belongs to the interior of P: the chosen facet inequality becomes strict, and all other facet inequalities were strict at q. The point r=q+eta u lies outside P. For all sufficiently small epsilon, epsilon eta c_j<=1 for every j, so epsilon eta c_j f_j belongs to F_j by convexity with 0. Consequently

    -epsilon r = epsilon eta c_j f_j - epsilon p_j

belongs to int(F_j-epsilon P) for every j, but not -epsilon P. This also proves robust failure for open interiors.

For a simplex the criterion holds for every family of faces meeting at a vertex. Products of simplices preserve all face intersections for 0<epsilon<1: every face is a product of faces, Minkowski operations and intersections factor coordinatewise, and the simplex claim follows directly in barycentric coordinates. In a simplex, F_A-epsilon P is the common polytope P-epsilon P together with the coordinate conditions x_i<=0 for i outside A; imposing several such conditions replaces A by their intersection. If that intersection is empty, the barycentric-coordinate sum 1-epsilon>0 precludes all coordinates being nonpositive. Sections 2 and 3 show why arbitrary polytopes cannot be substituted in this argument.

## 5. Failure for an actual polynomial-witness polytope

The witness polytopes used in the sparse-code construction do not automatically avoid the obstruction. Consider the 2-sparse intersection-complete code

    C={empty,1,2,3,4,12},

with t_0=0 and t_i=i. Use degree-four polynomial coefficients without a further Veronese lift, the k=2,t=1 construction. Its singleton witnesses and pair witness are

    p_i=(-2i,i^2,0,0),  1<=i<=4,
    v=p_12=(-6,13,-12,4).

The polytope P=conv{v,p_1,p_2,p_3,p_4} has affine dimension three; it is a pyramid over four points on a parabola. The neuron faces F_1=[v,p_1] and F_2=[v,p_2] meet exactly at v. The affine functional

    q(x)=x_2+(7/2)x_1+(1/3)x_3+12

is nonnegative on P, vanishes on the facet conv{v,p_3,p_4}, and has q(p_1)=6 and q(p_2)=2. Its negative normal violates the vertex criterion for F_1,F_2.

For a completely explicit robust witness, set

    p=(11/20)v+(1/20)p_1+(1/5)p_3+(1/5)p_4,
    r=p-(1/10)(p_1-v),
    q'=r+(1/5)(p_2-v).

The parabola relation -p_1+3p_2-3p_3+p_4=0 gives

    q'=(9/20)v+(1/20)p_2+(7/20)p_3+(3/20)p_4.

Both p and q' are in the relative interior of P, whereas q(r)=-3/10, so r is outside P. For 0<epsilon<=1 the point x=v-epsilon r has the representations

    x=[v+(epsilon/10)(p_1-v)]-epsilon p
     =[v+(epsilon/5)(p_2-v)]-epsilon q'.

It therefore lies in the relative interiors of both F_1-epsilon P and F_2-epsilon P, but not in v-epsilon P. Everything takes place in the natural three-dimensional affine span of P. Thus the failure occurs for the witness construction under consideration.

## 6. Remaining geometric obligation

The polynomial construction gives exact closed face intersections P_S=P_cl(S). The acyclic construction builds compatible open neighborhoods using two balanced affine systems and a topological ordering of scalar thresholds. For incomparable selected words B,D with feasible union, the simultaneous-zero face is P_B intersect P_D=P_cl(B union D), a proper subface of each. Cyclic dependencies require additional work.

Section 1 rules out a sparsity bound on the support of a whole global dependency component. Sections 2–5 rule out common negative-homothet thickening, including in the present witness family. A possible remaining route is a local family of convex neighborhoods tapered toward common higher-word faces, or a compatible local prototype for the subcode inside each maximal word. No such global construction is established here. None of these method obstructions rejects the possibility of a uniform open bound for all intersection-complete k-sparse codes.
