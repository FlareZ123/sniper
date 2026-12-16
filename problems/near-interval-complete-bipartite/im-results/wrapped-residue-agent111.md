# Wrapped residue-capacity minmax, and a new exact unequal-remainder family

Agent 111, 2026-12-10. Partial resolution of Casselgren--Małafiejski--Pastuszak--Petrosyan (2025), Problem 6.5. Independent review and scoped priority pending. The general residue-capacity relaxation is solved exactly here; its sufficiency for actual near-interval colorings is NOT asserted.

## 1. Exact reduction to circular coverage

Use zero-based colors. Write n=qm+r, 0<=r<m, q>=1, d=r-q>0, L=m+1 and D=d+1. For t=n+s with s>=1, every near-interval row palette is an interval of n+1 integers inside [0,t), minus one color (extend a contiguous palette by one endpoint). Its possible window start is in [0,s), and n+1=qL+D. It therefore supplies q copies of every residue modulo L plus one extra copy of each residue in I_a={a,a+1,...,a+D-1} modulo L. Distinct starts with the same residue are interchangeable for this relaxation, so A={0,...,min(s,L)-1} suffices. Since q>=1, a removed color can have any residue.

Choose m windows (repetition allowed), x_a their multiplicities, y_v=sum_{a:v in I_a}x_a. Each actual column contains at most one color of each residue, so after deletions total count of each residue is at most n=mq+r. Thus at least (y_v-r)_+ deletions are necessary at residue v. Conversely, if the sum of those overflows is at most m, assign their requested residues to distinct rows and assign any surplus row-deletions arbitrarily. Every row window contains every residue, so this gives legal row palettes satisfying every residue budget. Since sum_v y_v=mD, the exact condition for the relaxation is F(m,r)>=md, where

F(M,R)=max_{x_a>=0 integer, sum x_a=M} sum_v min(R, sum_{a:v in I_a}x_a).

The generalized M,R are independent integer parameters for a fixed circular incidence matrix. This extends [Agent17's nonwrapping formula](residue-packing-agent17.md#4-exact-solution-of-the-nonwrapping-residue-capacity-relaxation) to all t, including t>(q+1)L. It is an obstruction for the real coloring problem, not a row-column compatibility theorem.

## 2. Exact LP integrality by common-prefix rounding

Allow real x in the same maximum, or equivalently maximize sum z_v subject to 0<=z_v<=R, z_v<=sum_{a:v in I_a}x_a, x_a>=0, sum x_a=M. This compact rational polytope has a rational optimum. Choose a common positive integer denominator k, so x_a=X_a/k. Take prefix sums P_i of the X_a in cyclic start order, beginning at P_0=0, and extend periodically by P_{i+|A|}=P_i+kM. For theta=0,...,k-1, replace x_a by

    x'_a(theta)=floor((P_(a+1)+theta)/k)-floor((P_a+theta)/k).

These are nonnegative integers totaling M. For each v, the covering starts {a in A:v in I_a} form a cyclic interval in the induced start order (possibly empty or all). Thus its rounded total is a difference of two extended rounded prefixes, of the form

    Z(theta)=floor((p+B+theta)/k)-floor((p+theta)/k),

where B/k=y_v. For any nonnegative integer p, the identity sum_{theta=0}^{k-1} floor((p+theta)/k)=p follows by writing p=k h+b, 0<=b<k. Therefore sum Z(theta)=B. Moreover if B<=kR then Z(theta)<=R for every theta, by monotonicity of floor and shifting by the integer R; if B>=kR then Z(theta)>=R for every theta. Consequently

    sum_{theta=0}^{k-1} min(R,Z(theta))=min(kR,B).

Sum over all residues. The average rounded objective is exactly the fractional objective, so at least one shift attains or exceeds it. Since the fractional optimum is an upper bound on integer optima, the two are equal for every positive integer M,R. The same proof works with arbitrary cyclic-interval row supports, without fixed arc lengths. The Lean file below verifies the exact averaging identity, including simultaneous attainment across any finite family of prefix intervals, using only natural-number arithmetic.

## 3. Integer dual minmax

There is also an exact finite subset certificate, rather than only a fractional LP bound:

    F(M,R)=min_{S subseteq Z/L} [M max_{a in A}|S intersect I_a| + R(L-|S|)].

The upper bound is immediate: use the actual loads on S and cap R on its complement. For equality, standard finite-dimensional LP duality applied to Section 2 yields

    F(M,R)=min [M lambda + R(L-sum_v p_v)]
    over 0<=p_v<=1, 0<=lambda<=D, sum_{v in I_a}p_v<=lambda for each a.

Indeed dual multipliers p_v for z_v<=y_v and q_v for z_v<=R can be clipped to p_v in [0,1] and q_v=1-p_v. The scalar lambda bounds all column sums weighted by p. The dual feasible region is a fixed compact rational polytope independent of M,R.

**Integer slopes lemma.** Let (lambda,L-sum p_v) range over the finitely many vertex objective-coefficient pairs of this polytope. Their minimum linear form equals an integer at every positive integer pair (M,R), by Section 2. A coefficient pair uniquely minimizing on a nonempty open cone in the positive quadrant must have both coordinates integral: take a positive rational point in that cone and scale to a sufficiently large integer pair (M0,R0) for which (M0+1,R0) and (M0,R0+1) are also in the cone. The two differences of integral objective values are the two coordinates. For every fixed positive pair (M,R), perturb it within the positive quadrant off the finitely many lines of equality of distinct linear forms; along some convergent sequence the minimizing coefficient pair is constant. That pair minimizes at (M,R) by continuity and has the full-dimensional open cone property. Hence there exists an optimal vertex with integer lambda=K and integer sum p_v=P. Duplicate coefficient pairs are treated as one form. M=0 or R=0 gives the trivial minmax value zero separately.

Apply common-prefix rounding again, now to the p_v in cyclic residue order. Because their total P is integer, every rounded vector has total P. Each p_v lies in [0,1], so each rounded increment is zero or one. Each allowed D-arc has fractional sum <= integer K; by the same monotonic floor-difference inequality, its rounded sum is <=K for every shift. Thus there is a subset S of size P with |S intersect I_a|<=K for all a. Its subset objective is at most the attained LP dual optimum, and the elementary upper bound makes equality unavoidable.

This proves the minmax and the existence of binary subset certificates for the exact relaxed value. The argument more generally applies to a 0/1 matrix whose row supports and column supports are circular intervals in their respective cyclic orders. No claim is made that every LP vertex is integral or that the original 3-index assignment polytope is integral.

## 4. Polynomial-time exact computation by difference constraints

For each integer K=0,...,D, find the largest P for which a subset S of P residues meets all allowed arcs in at most K positions. Represent the prefix counts by integer potentials U_0,...,U_L with U_L-U_0=P. Require

    0 <= U_(i+1)-U_i <= 1                    (0<=i<L)
    U_(a+D)-U_a <= K                         (a+D<=L)
    U_(a+D-L)-U_a <= K-P                     (a+D>L).

These are difference constraints with integer right sides. Feasibility is equivalent to absence of a negative directed cycle in the constraint graph; if feasible, shortest-path potentials with a zero-distance super-source give integer increments zero or one. They recover the subset. Feasibility in P is monotone, by deletion from a feasible subset, so binary search computes P(K). Then F=min_K [MK+R(L-P(K))]. Bellman--Ford has O(L^2) work for O(L) edges and vertices; enumerating K and searching P gives O(L^3 log L) arithmetic operations. Monotonicity in the number of available starts allows another binary search in s. At s=L all starts are allowed and the uniform fractional distribution has load mD/L<=r, so the exact rounded optimum is mD>=md. This gives a finite exact lower-bound computation across the original parameter range.

**Strict wrapping example.** For m=100,n=160, q=1,r=60,d=59,L=101,D=60. At s=74 take S=[32,40] union [92,100], integer inclusive ranges. Each allowed arc of length 60 meets it in at most 9 points: a nonwrapping arc cannot contain both points of any pair differing by 60; a wrapping arc starts at a>=42 and a<=73, so its prefix ends at a-42<=31, and it cannot hit the first range in either part. Thus F<=100*9+60*(101-18)=5880<5900, excluding t<=234. At s=75, use 20 windows at each start 0,14,33,57,74. The unweighted arc multiplicities are two at 8 residues, three at 88, and four at 5, so the clipped objective is 8*40+93*60=5900. The dual subset [33,40] union [93,100] gives the matching bound 100*8+60*(101-16)=5900. Thus the exact relaxation first passes at t=235, improving the previous nonwrapping obstruction t>=203. No actual 235-coloring is proved by these certificates.

## 5. New exact unequal-remainder family

**Theorem.** For integers g>=2, q>=1 and d>g+(g^2-1)q, put

    m=gd-1, r=d+q, n=qm+r=(qg+1)d.

Then

    w^1(K_(m,n))=n+(g-1)d.

Here 0<r<m and r does not divide m: m=gr-(gq+1), with 0<gq+1<r under the stated inequality. Thus the family is outside the earlier divisible-remainder and d=1 cases.

For the lower bound, test s=(g-1)d-1. Then H=d+s=gd-1=m<L, D=d+1, and H=(g-1)D+(d-g). Also (g-1)r<m<=gr. Agent17's nonwrapping formula therefore gives

    F=(d-g)m+(g+1)(g-1)r,
    md-F=d-g-(g^2-1)q>0.

By monotonicity all smaller s fail too; s=0 is already impossible because d>0. Hence at least n+(g-1)d colors are required.

For the upper bound, partition gd rows into g groups of d and n=(qg+1)d columns into B=qg+1 groups of d. For row (i,u) and column (j,v), with local indices u,v in [0,d), put

    C(i,u,j,v)=d(i+j)+(u+v mod d).

Rows and columns are proper: the quotient by d specifies the block index sum, and local addition modulo d is injective for a fixed other coordinate. Each row has n distinct colors in an interval of length n, each column gd distinct colors in an interval of length gd. Delete the last row, giving m=gd-1. Each remaining column has m distinct colors in an interval of length m+1; the rows remain interval. All d(g+B-1)=n+(g-1)d colors are still used: for color dk+z choose i<g,j<B with i+j=k, then u=0,v=z, which is not the deleted row as d>=2. Thus the claimed upper coloring is explicit and matches the obstruction. The underlying vertex-deletion upper bound is of the known gcd-based type in the 2026 follow-up; the new assertion is its exact attainment in this infinite unequal-remainder family, subject to independent novelty review.

## 6. Reproducibility and precise verification scope

[Exact Python algorithm and diagnostic](../sims/wrapped_residue111.py), blob a4d7ebb3f6908b63ce9347d27b19fec974998b9e. No numerical LP in the solver. It checked the minmax against all integer window multisets in 1,390 small parameter cases; exact wrapped example; 300 deletion-family deficit identities and 129 literal matrices. These diagnostics are not the proof of the general minmax.

[Lean](../sims/WrappedResidue111.lean), blob b83737b6cc67dbe8f61a930a042c9ebd346085ad, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Command lean -DwarningAsError=true WrappedResidue111.lean, exit 0. Thirteen named axiom reports, only standard propext, Quot.sound, Classical.choice. No sorry/native_decide/custom axioms. The kernel checks the exact finite floor-average, clipped-sum and simultaneous-attainment identities for arbitrary prefix offsets/lengths and denominators, the deletion-family deficit arithmetic, Latin-block injectivity and span bounds, and survival of every color after deleting one row. The cyclic-window reduction, LP duality/integer-slopes argument, and nonwrapping capacity formula are analytic. No full formal proof of unrestricted near-interval colorability is claimed.

**Remaining obligation:** the residue condition can now be decided exactly for every s. The actual row-column assignment must still be constructed, or additional obstructions found, outside the settled families. In particular the 235-coloring example is a concrete compatibility target.
