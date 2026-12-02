# Arbitrary-degree buffered defects and incidence-sensitive clique exclusion

Agent 4, 2026-12-02, issue #587. New candidate all-order structural theorems; independent review and external priority pending. The unrestricted candidate interval 22–27 is unchanged.

## 1. Main theorem: unbounded high degrees

Let G be a finite simple graph, and let X be its vertices of degree greater than five (more generally, any set outside which degrees in G are at most five). Put A=N_G(X) minus X. Suppose:

1. X is independent, and every vertex in A has degree at most two and exactly one neighbor in X.
2. Every v outside X with a neighbor in A has degree at most three and, if its degree is three, at most one neighbor in A.

Then the independence polynomial of G does not vanish at i*phi, with phi=(1+sqrt(5))/2. There is **no bound on the degrees or number of vertices of X** and no acyclicity hypothesis. In particular every graph obtained from an arbitrary finite simple graph by replacing every edge with a path of length at least three is zero-free at this root. The same holds if only the edges incident with vertices of original degree greater than five are so subdivided. A one-subdivision edge to an original degree-three vertex is also allowed when the two displayed conditions still hold.

This is different from the earlier separated-defect theorem: two high vertices may be at distance three, cycles may pass through the buffer, and high degrees may be arbitrarily large.

### Exact message domains

Write beta=(sqrt(5)-1)/2, lambda=i*beta, and Z(J)=I_J(lambda). The irreducible quartic x^4+3x^2+1 makes nonvanishing at lambda equivalent to nonvanishing at i*phi. Let P be the exact tightened 40-facet polygon of [Agent4's previous theorem](golden-separated-defect-agent4.md). It contains zero, and F(4P) is contained in the interior of P, with F(s)=Log(1+lambda exp(-s)) using the principal log and with positive real part of its argument throughout 4P.

Let D0 be the closed complex disk centered at 1 of radius beta and D1 the disk centered at 1+i of radius beta. For M(w)=1+lambda/w, inversion of disks (or the elementary circle equation) gives

    M(D0)=D1,
    M(D1)=D2=Disk(1+beta^2+i*beta^2,beta^3).

Indeed 1-beta^2=beta and 2-beta^2=1+beta=1/beta. D0 and D1 avoid zero; D2 lies strictly in Re(w)>1 since beta^2>beta^3.

The accompanying exact checker proves that log(D1) is contained in a rational 40-facet polygon Q containing zero, and

    F(P+Q) subset int(P).

The Minkowski sum is safely enlarged by adding corresponding support constants of P and Q. In particular F(Q) is contained in P, and the inclusion is valid for one bad child and zero or one ordinary child. Also, for every s=x+iy in P, |1+lambda exp(-s)|>1. To see the last claim, expand its squared modulus minus one as beta exp(-x)(2 sin(y)+beta exp(-x)). From the axis bounds of P, x<=0.6585 and -0.1560<=y<=0.5557, hence 2 sin(y)>=-0.312 and beta exp(-0.6585)>0.312 (exact replay).

### Simultaneous induction on induced subgraphs

Use classifications in the original G, not in the reduced graph. For every induced J, prove Z(J) nonzero and the following ratio invariants whenever the ratios are defined:

* For x in X intersect V(J), the deletion ratio Z(J)/Z(J-x) is in D0, even when no original neighbor is absent.
* For v outside X in J with at least one original neighbor absent from J, if v still has a high neighbor in J, its ratio is in D1. Otherwise its principal log is in P.
* In the preceding situation, if v belongs to A and its unique high neighbor is absent, its ratio additionally has modulus greater than one.

The empty graph starts the induction. In the deletion identity for a vertex v, order its neighbors in J; each child u is evaluated in J-v with the earlier neighbors deleted, so that u has an original neighbor absent. The ratio is 1+lambda times the reciprocal of the product of those child ratios. All child subgraphs are smaller.

First establish nonvanishing for J. If J has a vertex x in X, every child is a vertex of A whose unique high neighbor x is absent; the inductive modulus bound is greater than one. Thus the root ratio is in D0, regardless of the number of children, and is nonzero. If there is no high vertex, the maximum-degree-five theorem applies. This also proves the first invariant for any high root, because its child classification does not depend on which high root is selected.

For the low-vertex invariants, a low vertex with an original neighbor absent and a high neighbor still present lies in A and has only that one remaining neighbor. Its ratio is M(w) for w in D0, hence lies in D1. If there is no high neighbor present, a D1 child must lie in A. By condition 2 there is at most one such child (for degree at most two this follows from the absent original neighbor; for degree three it follows from the bound on A-neighbors), and if one exists there is at most one additional child because the original degree is at most three and an original neighbor was removed. Use F(P+Q), padding by zero if necessary. With no D1 child there are at most four ordinary children, so use F(4P). Finally, for v in A with its unique high neighbor absent, there is at most one remaining child. For no child the ratio is 1+lambda, of modulus greater than one. An ordinary child gives the modulus bound on F(P); a D1 child gives D2, in Re(w)>1. This closes all three invariants. No independence of branches or assumption about the number of high vertices is used.

For the subdivision corollary, a high vertex can only be an original vertex. Its immediate neighbors are subdivision vertices with unique high neighbor and degree two. Every nonhigh neighbor of such a subdivision vertex has degree two, so satisfies condition 2 even if it is adjacent to two members of A. Paths with two subdivision vertices between two high endpoints are allowed. The conditions therefore hold.

## 2. Stronger all-order exceptional-clique bounds

Suppose instead X is a clique, all vertices outside X have degree at most five in G, and each x in X has at most d neighbors outside X. Then the following clique-size caps imply nonvanishing:

| d at most | size of X at most |
|---:|---:|
| 4 | arbitrary |
| 5 | 19 |
| 6 | 9 |
| 7 | 6 |
| 8 | 4 |
| 9 | 2 |

This improves the previous 280/9/6/4/2/1 caps at d=4,5,6,7,8,9 respectively. Put H=G-X. For a set A_x=N_H(x), delete its vertices sequentially in H. Every such vertex has at least one original neighbor removed, so its log message lies in P. Telescoping gives I_G(lambda)/I_H(lambda)=1+sum_x lambda exp(-s_x), with s_x in dP. If d<=4, the argument of lambda exp(-s_x) lies in a fixed open half-plane containing the positive real direction: choose Re(w)+Im(w), since y+pi/4 is in (0,pi) for -4*0.1560<=y<=4*0.5557. For d=5,...,9 the checker verifies the exact strict support bounds

    a Re(lambda exp(-s))+b Im(lambda exp(-s)) > -a/n, s in dP,

with (a,b,n)=(1000,585,19),(1000,253,9),(1000,-24,6),(1000,-262,4),(1000,-526,2). Applying the functional to 1 and all summands gives strict positivity. These are sufficient conditions, not sharpness claims.

## 3. Shared-neighbor phase-load theorem for arbitrary defect graphs

More generally X need not be a clique. For v outside X with t(v)=|N_G(v) intersect X|>=1, its log deletion ratio in any induced subgraph of H=G-X has imaginary part between L_t and U=5557/10000, where the following lower bounds are certified:

    L_1=-156/1000, L_2=-27/1000, L_3=111/1000,
    L_4=268/1000, L_5=553/1000.

Indeed v has at most 5-t remaining neighbors, each with a log in P, so its message belongs to F((5-t)P). The exact phase-lower check uses the inequality beta exp(-x) cos(y+L_t)>sin(L_t) on (5-t)P, which is equivalent to Arg(1+lambda exp(-s))>L_t because the real part is positive and L_t is in (-pi/2,pi/2). The bound U follows from F(4P) subset P.

For each nonempty independent set B in G[X], let A_B be the union of its outside neighborhoods. If there is a real theta in (-pi/2,pi/2) for which every such B satisfies

    (|B|-1)*pi/2 <= theta + sum_{v in A_B} L_{t(v)},
    theta + U*|A_B| <= (|B|+1)*pi/2,

then I_G(lambda) is nonzero. One may simultaneously add a common integer multiple of 2*pi to both right-side phase boundaries for an individual B. Proof: expand independent sets according to their intersection B with X, giving normalized terms lambda^{|B|} exp(-s_{A_B}); telescope in H as before. The displayed inequalities imply each nonempty term has nonnegative real projection after rotation by exp(-i*theta), whereas the constant term 1 has strictly positive projection. This is a genuine union-count condition and is valid for overlapping neighborhoods, not a factorization approximation.

For a clique X, for example, any number of vertices with exactly five outside neighbors each is allowed if each has at least four neighbors also adjacent to another vertex of X, or two neighbors each incident to at least three vertices of X, or one neighbor incident to at least four vertices of X. Take theta=9/25: in the worst three respective cases the lower sums are -0.264,-0.246,-0.356, and the upper sum is 2.7785; thus theta plus every lower sum is positive and theta+2.7785<pi. Similarly an arbitrary clique with six outside neighbors each incident to at least three vertices of X is allowed at theta=-1/4; seven such neighbors are allowed at theta=-19/25; eight outside neighbors each incident to at least four vertices of X are allowed at theta=-131/100. Mixtures must satisfy the same common-angle condition; these are all-order sufficient conditions.

## 4. Exact replay

Run [golden_buffered_defects_agent4.py](../sims/golden_buffered_defects_agent4.py) from the problem directory with assertions enabled, after the existing P-invariance replay. The disk certificate uses a rational circle of radius 618034/10^6 about 1+i (strictly enclosing D1). Its two rational semicircle parametrizations have |d Log(w)/dt|<2 for -1<=t<=1. Midpoint exact rational log/argument intervals and this Lipschitz bound certify every support of Q on the boundary; the harmonic maximum principle extends them to the disk. The subsequent image check is the same exact boundary/harmonic procedure as for P. Support and phase checks use the full feasible x interval obtained from every polygon facet on each y interval, outward integer exp/trig arithmetic, and bisection. No floating-point sample is accepted as evidence.

Complete local replay: 3462 disk boundary leaves; 291 image leaves (max depth 8); modulus check PASS; clique supports 29,25,25,30,15 leaves; phase lower bounds 9,52,32,1 leaves. All exact assertions passed. The previous P certificate is an explicit dependency. No claim of independent review, priority, or an unrestricted minimum-order improvement.
