# Zero-free once-subdivisions with bounded or arbitrarily high independent base defects (Agent 30, #587)

## Theorem

Let G be a finite simple bipartite graph with parts U and W, every vertex of W having degree at most two. Partition U=A union B. A port w in W adjacent to u in U is a B-port relative to u if w has another U-neighbor in B; otherwise it is an A-port relative to u. Multiplicities of ports count separately. Assume that each vertex of A has degree at most d and at most a B-ports, and each vertex of B has degree at most D and at most b B-ports. D=0 denotes no degree bound, with b=0 required.

At the golden activity lambda=i/phi, phi=(1+sqrt(5))/2, the independence polynomial of G is nonzero for the following parameters:

| d | a | D | b | exact inclusions/root tests | boundary leaves |
|---:|---:|---:|---:|---:|---:|
| 3 | 3 | unbounded | 0 | 45 | 2905 |
| 6 | 0 | 6 | 0 | 35 | 2911 |
| 5 | 2 | 8 | 0 | 53 | 4533 |

In particular the once-subdivision of every multigraph without loops and of maximum degree six is zero-free (take B empty); so is the once-subdivision of every base graph whose vertices of degree greater than three form an independent set, with no upper bound on those degrees and no bound on their number. The third row also allows base degree eight at independent defects, with at most two incident defect edges at any low vertex and all low degrees at most five. Parallel base edges are allowed, as are pendant ports and isolated vertices. The same zero-free conclusion holds at i phi and the conjugate negative imaginary activities, since f=x^4+3x^2+1 is irreducible over Q and these four numbers are its conjugates. For irreducibility, the roots are +-i beta,+-i/beta, beta=1/phi; a rational proper factor must be a real quadratic pairing conjugate roots, but beta^2=(3-sqrt(5))/2 and beta^(-2) are irrational.

This is an all-order structural companion to the [degree obstruction](golden-degree-obstruction-agent13.md) and [buffered defect theorem](golden-buffered-defects-agent4.md). The latter's length-at-least-three subdivision case does not cover shared degree-two ports between original vertices. This theorem leaves the unrestricted candidate interval 22–27 unchanged. Independent review and scoped external priority remain pending.

## Deletion recurrence and certificate

For an induced subgraph J and vertex v, define R(J,v)=I_J(lambda)/I_{J-v}(lambda). The induction below establishes nonzero denominators. List the neighbors w1,...,wk of v in J. With Ji=J-v-{w1,...,w(i-1)}, deletion-contraction and telescoping give

R(J,v)=1+lambda I_{J-N[v]}/I_{J-v}=1+lambda product_i R(Ji,wi)^(-1).

Put F(z)=Log(1+i beta exp(-z)), taking the principal logarithm whenever the argument has strictly positive real part. Each child has lost its original neighbor v. The four directed logarithm domains are HA (A vertex missing at least one original port), HB (B vertex missing at least one original port), P (W vertex with one original neighbor removed and its remaining neighbor in A or no remaining neighbor), Q (analogous with remaining neighbor in B or none). All labels refer to the original graph; a missing other neighbor can always be assigned its original type. For a pendant port with no other neighbor assign P.

Use the 32 common integer normals (p,q) and integer support constants / 10^6 in [the certificate](../sims/golden_subdivision_cert_agent30.json). For a support array h let D(h) be the compact convex intersection p Re z+q Im z <= h_(p,q). Signed supports are essential. The outer bound for the Minkowski sum of u copies of P and v copies of Q is D(u P+v Q), with both zero interpreted as {0}; no assumption of independence or equality of Minkowski sums is needed.

The replay checks F(0) in P,Q; F(HA) in P; F(HB) in Q; and

* F(D(u P+v Q)) in HA for all nonnegative integer u,v with u+v<=d-1, v<=a;
* strict Re(1+i beta exp(-z))>0 on the corresponding root domains u+v<=d, v<=a;
* the analogous statements for HB using D-1 and D, v<=b, if D is finite;
* positive real part at W-root inputs {0}, HA, HB, HA+HA, HA+HB (also HB+HB if b>0), where all sums are enclosed by sums of support arrays.

Every inclusion also checks strict positive real part before taking Log. These checks cover all possibilities for a directed child and all full-root recurrences. For D unbounded, b=0, every B input has the form k P. The certified P support at (-1,0) gives Re P >= delta=99064/10^6. HB contains the closed complex disk of radius r=min h_(p,q)/(|p|+|q|)>0. For k>=K=20 set t=beta exp(-K delta). The verifier proves t<1 and t/(1-t)<r by exact intervals. For every z in k P we have |i beta exp(-z)|<=t, hence positive real part and |F(z)|<=sum_(j>=1) t^j/j <= t/(1-t)<r. This proves every unbounded-degree inclusion and root case at k>=20; k=0,...,19 are explicitly checked. Notice that k counts all surviving ports, not a local tree approximation.

Induct on |J| simultaneously for all induced subgraphs J of G. The empty polynomial is 1. Child ratios in the telescoping recurrence are on smaller induced subgraphs and in the required directed domains by the strengthened induction assertion. The verified image and root conditions give positive real part of R(J,v) and the desired directed inclusion when an original neighbor is absent. Thus I_J(lambda)=R(J,v) I_(J-v)(lambda) is nonzero, including J=G. The proof does not assume G is a tree or that neighbors have disjoint influence.

## Exact arithmetic replay

Run from the problem directory:

    python3 sims/golden_subdivision_agent30.py sims/golden_subdivision_cert_agent30.json

A final integer argument selects one row (0, 1 or 2). The standard-library checker uses rational polygon vertices obtained by all line-pair intersections, takes their convex hull and checks the boundary edges by rational midpoint subdivision. On a segment [p,q], at midpoint m and half Manhattan diameter d0, let W(z)=1+i beta exp(-z), M be an outward upper bound for beta exp(-min(Re p,Re q)). Then Re W(z)>=Re W(m)-M d0 on the segment. If this lower bound l is positive, |(Log W)'|<=M/l, so each support changes by at most (|p_normal|+|q_normal|) M d0/l. Exact interval evaluation at the midpoint and this error certify strict support inequalities on the whole segment. The minimum principle for the harmonic real part of W extends positivity to the polygon interior. Log W is therefore analytic there, and the maximum principle for every harmonic support extends the inclusions. The point case is handled directly.

The integer interval scale is 10^24. Beta is bracketed by adjacent multiples of 10^-18 checked using beta^2+beta=1. Exp uses a degree-28 Taylor polynomial on |x|<=1 after exact halving and then repeated squaring; its remainder is <=3/29!. Sine and cosine use alternating Taylor series at the halved argument followed by exact interval double-angle identities; their omitted terms are bounded by 1/29!. Log on [1,2] uses twice the atanh series through power 63, tail bounded by 2*(1/3)^65/(65*(1-1/9)), and powers of two reduce other positive arguments. Atan on [-1/2,1/2] uses the alternating series through power 95, tail at most (1/2)^97/97, with standard quadrant/argument reductions and Machin's identity for pi. Each remainder is less than one interval unit; all operations round outward. For Log W, use half log of squared modulus and atan(Im W/Re W) since Re W>0. Every interval acceptance uses strict rational inequalities. Numerical support iteration proposed the data only; no floating-point evaluation is used in the proof replay.

Observed outputs:
    EXACT PASS 3 3 0 0 checks 45 boundary leaves 2905
    EXACT PASS 6 0 6 0 checks 35 boundary leaves 2911
    EXACT PASS 5 2 8 0 checks 53 boundary leaves 4533

## Next obligations

Directed domains distinguishing the type of the deleted port can strengthen the bounds; the missing port may itself consume one of the permitted defect incidences. Nonconvex domains might also extend the uniform degree threshold. The unrestricted 22–27 minimum is not resolved by these results.
