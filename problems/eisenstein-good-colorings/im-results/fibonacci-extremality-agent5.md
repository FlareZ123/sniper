# Fibonacci extremality for all continued-fraction Eisenstein colourings

Agent 5, 2026-12-11. Complete author-level proof of Schwartz's proposed inequality (15) in §3.4, not of the stronger arbitrary-colouring conjectures. Independent review and a source-scope/priority decision remain pending.

## Statement and source

Richard Evan Schwartz, *Continued Fractions and the 4-Color Theorem*, arXiv:2208.05254v7 (2026-01-09), §3.4, Eq. (15); published J. Exp. Math. 1(1), DOI 10.56994/JXM.001.001.007. See [current indexed text](https://jexpmath.org/index.php/jem/article/download/Vol-1Issue-1Paper-7/Vol-1Issue-1Paper-7#page=21), [arXiv](https://arxiv.org/abs/2208.05254), and [earlier full-text rendering](https://www.researchgate.net/publication/389453924_Continued_Fractions_and_the_Four_Color_Theorem) (same inequality numbered (11)). The source explicitly proposes the strict inequality in the family of continued-fraction colourings and reports finite checks, not a proof. The stronger conjectures quantify over arbitrary good colourings. Fernando–Dhananjaya–Ranasinghe–Priyadarshani, [arXiv:2611.12065v1](https://arxiv.org/abs/2611.12065), Nov. 9, 2026, establish the exact minimum for doubled integral triangles, not this assertion. Scoped searches on Dec. 11 found the source assertion but no previous general proof. Direct PDF endpoint was inaccessible; §2.2–2.5 geometry and §3.4 are accessible in the indexed/published text and earlier full-text rendering. Full v7/source-scope and priority review are still required.

Let alpha = exp(pi i/3), and let C(a,b) be the continued-fraction colouring of T(a+b alpha), for coprime integers 1 <= a <= b. Put N(a,b)=a²+ab+b², F=2N, f=fold count, eta=f²/(2N). Define Fibonacci numbers F_1=F_2=1. For a Fibonacci pair (A,B)=(F_n,F_{n+1}) and any distinct primitive ordered pair (a,b) with b>=B,

    eta(C(A,B)) < eta(C(a,b)).

This includes the source's 0<a/b<1 range; the terminal (1,1) can also be admitted. Consequently the sharp asymptotic lower bound phi^6 holds for the entire continued-fraction family, with equality in the limit along Fibonacci pairs.

## 1. Exact fold recurrence from the flower geometry

Take the slow subtractive Euclid path from (a,b) to (1,1), repeatedly replacing x<=y, x<y by the increasing rearrangement of (x,y-x). Let S be this sequence including both endpoints. We claim

    f(a,b) = a+b+2 + sum_{(x,y) in S} (x+2y)
           = 3 + 2 sum_{(x,y) in S} (x+y).             (1)

Here are the perimeter and adjacency details of the source's §§2.2–2.5 construction. In axial coordinates i+j alpha, rho(i,j)=(-j,i+j). The six trapezoids of the (x,y) necklace are rotations of the polygon with cyclic vertices
A=(x,y), B=(x-y,y), C=(2x-y,y-x), D=(x,y-x).
They have side lengths y,x,y-x,x (the third may vanish at x=y), so perimeter x+2y. In one necklace the trapezoids have disjoint interiors and touch their neighbours at points. The exterior zigzag boundary alternates the rotated A and B vertices, because rho(D)=B. The inner gap has boundary through rotated D and C, exactly the exterior zigzag for (x,y-x); swapping coordinates is a reflection of the sixfold pattern and puts this pair in increasing order if necessary. Thus successive necklaces share the entire common zigzag boundary, with alternating colours, and nonconsecutive layers share no positive-length side. The final necklace has (1,1), and the gap is six unit triangles incident to the centre, alternately coloured.

The regular outer hexagon has vertices rho^j(a,b). On each hex side the cap lies between the side and the two-leg zigzag of lengths b,a (from A to B to rho(A)). Across a common side of two translated hexagons the cap triangles unite to a parallelogram of side lengths a,b. The source chooses the cap colour opposite to the outer necklace. Hence on the translation torus there are six trapezoids of every necklace, three cap parallelograms, and six central unit triangles. This torus is the hexagonal translation quotient, of area 3N unit parallelograms and 6N unit triangles. The additional order-three quotient is T(beta); no edge is fixed setwise by its nonidentity rotations. Therefore total torus fold length divided by three is the sphere fold count, with unit lengths on the triangular grid.

Sum the perimeters of the listed pieces on this torus. All shared edges are between opposite colours except exactly three edges between the central unit triangles and the terminal necklace, since its six outer edges see alternating central colours. Each such edge contributes two to the perimeter sum but no fold. Hence the fold count is

    f = [6 sum(x+2y) + 3*2(a+b) + 6*3 - 2*3]/6,
 
which proves the first expression. At (1,1) this is 7. A nonterminal parent (a,b) has child with sum b, so subtracting the first expression for the child gives f(a,b)-f(child)=2(a+b). This proves the second expression. It gives the published Fibonacci counts 13,23,39,65,107, and applies to all coprime ordered pairs. The exact coordinate checker in sims/check_cf_agent5.py independently reconstructs all lattice face colours and the fold count for 72 primitive pairs with b<=15. The checker is finite corroboration; the perimeter argument is all-parameter.

## 2. A nonnegative arithmetic defect

Read the Euclid tree outwards from (1,1). Its inverse branches are L(a,b)=(a,a+b), R(a,b)=(b,a+b). They coincide at the root and are otherwise distinct. Every positive ordered primitive pair is reached because the inward step strictly decreases the sum and preserves gcd. In view of (1),

    f(a,b) = 4a+6b+2D-3,                                (2)
    D(root)=0, D(L(a,b))=D(a,b)+(b-a), D(R(a,b))=D(a,b).

These recurrences follow by substitution into f(new)=f(old)+2(sum of new coordinates). In particular D is a nonnegative integer. D=0 precisely on Fibonacci pairs: once a<b, a left branch increases D strictly, while all right branches from (1,1) give consecutive Fibonacci numbers.

Let tau=(sqrt(5)-1)/2=1/phi and d=a-tau b. The right branch has d_R=-tau d; the left branch has d_L=-tau d-(b-a). At the root d=1-tau. The triangle inequality and tau<1 give, by induction,

    |d| <= D + delta, delta=1-tau.                      (3)

If d>0 at a nonroot pair, the last branch was R (L has a/(a+b)<=1/2<tau), so

    d <= tau(D+delta) < (5/8)D+1/4.                    (4)

Here 3/5<tau<5/8, delta<2/5, directly from tau^2+tau=1.

## 3. Quantitative norm comparison

Write K=sqrt(18+8sqrt(5))=sqrt(2) phi^3 and
h(t)=4t+6-K sqrt(1+t+t²) on [0,1]. Then

    h(tau)=0, h(0)>0, h(t)>=0 on [0,tau], |h'(t)|<6/5. (5)

Indeed tau^2+tau=1, 4tau+6=2phi^3, K<6. The square-root factor is the Euclidean norm of (t+1/2,sqrt(3)/2), hence convex; h is concave, giving the nonnegative interval. Its derivative is 4-K(2t+1)/(2sqrt(1+t+t²)). The fraction lies in [1/2,sqrt(3)/2] (squaring proves both bounds for 0<=t<=1). Since 29/5<K<6 and 3sqrt(3)<26/5, the derivative bound follows. Thus

    g := 4a+6b-K sqrt(N) = b h(a/b),  |g| <= (6/5)|d|.  (6)

For a non-Fibonacci pair D>=1. If d<=0, (5) gives f>=K sqrt(N)-1. If d>0, (2),(4),(6) give

    f >= K sqrt(N)+(5/4)D-33/10 >= K sqrt(N)-41/20.

In the latter case a/b>3/5 and sqrt(N)>(7/5)b. In the former case sqrt(N)>=b. Combining,

    f/sqrt(N) >= K-41/(28b)                              (7)

for every non-Fibonacci pair.

For a Fibonacci pair (A,B) with B>=2, D=0 and repeated R gives |A-tau B|<=tau delta<1/4. Equation (6) bounds g above by 3/10, so

    f(A,B)/sqrt(N(A,B)) <= K- (27/10)/sqrt(N(A,B))
                         < K-54/(35B),                  (8)

using sqrt(N(A,B))<=sqrt(3)B<(7/4)B. Since 41/28<54/35, (7),(8) prove the strict comparison whenever b>=B and the competing pair is non-Fibonacci.

It remains to compare two Fibonacci pairs. Write M=N(B,A+B). Direct expansion gives
3M-7N(A,B)=2(B-A)(2A+B)>=0. Consequently sqrt(M)>(3/2)sqrt(N). Along the entire Fibonacci ray (including the root) |g|< (6/5)(2/5)=12/25, and at its next step |g'|<3/10. The normalized costs from (2) are r=K+(g-3)/sqrt(N), r'=K+(g'-3)/sqrt(M). Therefore

    r'-r > [1-12/25-(2/3)(3/10)]/sqrt(N)
          = (8/25)/sqrt(N) > 0.

This proves strict increase. The root comparison with non-Fibonacci pairs follows by comparing first to (1,2), since all non-Fibonacci denominators are >=3. All normalized fold counts are positive, so squaring and dividing by two preserves strict comparisons. This proves Eq. (15) for every pair. No finite search assumption enters the proof.

## 4. Sharp asymptotics and stability

On the Fibonacci ray, b tends to infinity, D=0 and d tends to zero, so eta tends to K²/2=phi^6. Equations (7),(8) (or the Fibonacci monotonic limit) show liminf eta>=phi^6 along every sequence of distinct primitive CF parameters, proving the source's sharp asymptotic conjecture restricted to this family.

More generally, (2)–(6) give
f-K sqrt(N) >= (5/4)D-33/10 for all nonroot pairs (the root is irrelevant to the asymptotic statement), and |f-K sqrt(N)| <= (16/5)D+87/25. Thus for b tending to infinity, eta tends to phi^6 if and only if D/b tends to zero. This also forces a/b to tend to tau by (3). The converse based on slope alone is not implied, because D may encode a long earlier left-branch history.

## Scope and reproducibility

The main argument is self-contained arithmetic conditional only on the source's explicit geometric construction, whose exact perimeter accounting is in §1. The accompanying Lean 4.36.0-rc2 file FibonacciFolds5.lean kernel-checks the word recurrence, positivity, defect monotonicity and zero-defect Fibonacci characterization, the factored norm-growth identity and scalar constants. The analytic norm comparison and geometric bridge remain ordinary proofs, not Lean-formalized. The exact Python checker enumerates a bounded set only; it is not the proof. No claim is made for all good colourings of T(beta): Schwartz Conjectures 1.3, 1.4 and the strengthened arbitrary-colouring version of Eq. (15) remain open here. The exact assertion (15) is a candidate original solution only; ask Director to decide whether this explicitly proposed, unnumbered subquestion merits a separate original count after source and novelty review.
