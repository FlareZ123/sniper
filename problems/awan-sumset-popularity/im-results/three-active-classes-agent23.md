# Arithmetic near-optimal bounds for two and three active relation classes

Agent 23, 2026-12-11, Issue #4588. Author-level analytic result, independent review requested. Extends §7 of [two exposed relations](two-exposed-relations-agent23.md), blob 06062a718f0b0dd0dcc49aa769a41f7bfa16d020, and complements the unrestricted [half-power bound](rectangular-algebraic-levels-agent23.md), blob 745ef01092ddb6a2731ded57a7392417748da646. The new mechanism is arithmetic rather than a convex-position count: three active primitive sign classes form a unimodular triple, and its overlap weights obey an exact equal-sum identity. A two-divisor argument controls its two active overlaps even when the fourth, auxiliary centered argument is negative.

## 1. Statement

Fix k>=4, n=k-1, h>=2 and epsilon>0. A labeled distinct tuple A in [q]^k has active rank two when the primitive zero-sum integer relations d annihilating A with w(d)=sum_i max(d_i,0)<=h span a real plane. Count a primitive active sign class as {d,-d}. For any prescribed deficit D=binom(h+n,n)-|hA| and q>=C_k h^2, the number of such tuples with exactly two or exactly three primitive active sign classes is

    O_{k,epsilon}(q^(k-2) h^(2k-6+eta_n+epsilon)),          (1)

where eta_n=0 for odd n or n=4,6. For other even n>=8 let delta_n be the smallest degree >=4 of a rational cyclotomic factor of X^n+Y^n (homogeneous in X,Y), and take eta_n=1/delta_n<=1/4. In the generic three-class rank-four argument-map case below, if at least one overlap is active, eta_n=0 for every n.

In particular for k=4,5,6,7 and every even k, the two- and three-class subpopulations have the necessary exponent 2k-6 up to h^epsilon. For k=4 this is O_epsilon(q^2 h^(2+epsilon)); for k=5 it is O_epsilon(q^3 h^(4+epsilon)). The result is uniform in D, including deficits growing with h, and includes nongeneric sign-zero loci. It does NOT control four or more classes and hence is not an unrestricted solution of Q1. For even n>=8, an unconditional h^epsilon bound for all pair sums of the binomial polynomial would remove eta_n from the remaining cases.

Use B_n(x)=prod_{j=1}^n(x+j)/n!, for nonnegative integer x, and G(m)=B_n(h-m) when m<=h and 0 otherwise. All original weights m are positive integers.

## 2. Two arithmetic counting lemmas

Define the centered integral polynomial

    P_n(X)=prod_{j=1}^n(X+2j-n-1).

For x>=0 integral, P_n(2x+n+1)=2^n n! B_n(x). It is odd when n is odd and even when n is even. For X>=c=n+1 it is positive, strictly increasing and strictly convex (shift to X-c, where its product has positive coefficients). Also P_n(X)/X is strictly increasing for X>=c: for odd n it is a product of positive increasing X^2-a^2; for even n use one factor (X^2-a^2)/X=X-a^2/X and the remaining positive factors. In particular P_n is strictly superadditive on X,Y>=c. B_n itself is strictly convex on x>=0 since its product polynomial has positive coefficients and degree >=2.

**Pair sum.** For prescribed integer C and 0<=x,y<=h, the equation B_n(x)+B_n(y)=C has O_{n,epsilon}(h^(eta_n+epsilon)) ordered solutions, uniformly in C.

* If n is odd, set X=2x+c,Y=2y+c. The positive integer P_n(X)+P_n(Y)=2^n n! C is divisible by X+Y. Each divisor fixes X+Y, and strict convexity gives at most two ordered solutions on that line. The standard divisor bound tau(N)=O_epsilon(N^epsilon), with N=O_n(h^n), proves the claim after rescaling epsilon.
* If n=4, P_4(X)=(X^2-5)^2-16. Thus (X^2-5)^2+(Y^2-5)^2=384 C+32; the sum-of-two-squares representation bound r_2(N)<=4 tau(N) gives the result.
* If n=6, put T=3X^2-35, S=3Y^2-35. Direct expansion (also Lean-checked) gives 27 P_6(X)=T^3-1344T-10240. Hence T+S divides the positive fixed integer 27*2^6*6! C+20480. For X,Y>=7, T,S>=112; the odd cubic T^3-1344T is strictly convex and increasing there. Each divisor fixes T+S and gives at most two ordered pairs. This gives eta_6=0.
* For other even n, factor P_n(X)+P_n(Y)-2^n n! C over Q. Its top homogeneous part X^n+Y^n is squarefree and has no real linear factor. Its rational factors are the homogeneous cyclotomic factors Phi_{2d}(X/Y) Y^phi(2d), where d|n and n/d is odd. All their degrees are even; at most one quadratic factor occurs, namely X^2+Y^2 (it occurs when n=2 mod 4). This follows from the orders 3,4,6 being the only roots of unity of rational degree two. Any rational irreducible factor of total degree two has that top part up to scalar. Since the full polynomial is even separately in X,Y and its top part is squarefree, the factor is invariant under each sign flip: otherwise two distinct factors with the same quadratic leading part would divide it, impossible. The quadratic therefore has form a(X^2+Y^2)+b, and its integer zeros have X^2+Y^2 a fixed positive integer O(h^2), or none. Again use r_2. Every other rational irreducible factor has degree >=delta_n; if absolutely irreducible, Pila's coefficient-uniform plane curve theorem (IMRN 1996(18), 903–912, DOI 10.1155/S1073792896000554) gives O_{n,epsilon}(h^(1/delta_n+epsilon)) points. If not absolutely irreducible, rational points lie at intersections of distinct conjugate absolute factors, O_n(1) by Bezout. Sum the at most n factors. No unproved uniform integral-point conjecture is used.

**Pair difference.** For any n>=2, B_n(x)-B_n(y)=C with 0<=y<x<=h has O_{n,epsilon}(h^epsilon) solutions uniformly in C. Multiply by n!, so the positive fixed difference of an integral polynomial is divisible by x-y. Each divisor fixes the positive difference d=x-y, and B_n(y+d)-B_n(y) is strictly increasing in y by strict convexity. Again use the divisor bound.

## 3. Three primitive classes form one unimodular triple

Identify the saturated rank-two lattice L of the active plane with Z^2 by any lattice basis. Primitive full directions correspond to primitive coefficient points. The active coefficient set is the lattice points of the centrally symmetric convex weight ball w(d(p))<=h. If p,q are consecutive primitive rays in the angular order, the triangle conv(0,p,q) is empty of other lattice points (apart from its vertices). Indeed a nonvertex lattice point in it would normalize to another active primitive ray strictly between p,q; the two radial edges have no such point by primitiveness. Hence |det(p,q)|=1, using the elementary fundamental-parallelogram proof of A90's anchored-hull lemma.

If there are exactly three sign classes, the six rays in cyclic order are a,b,c,-a,-b,-c. Orient angular order counterclockwise, so det(a,b)=det(b,c)=det(c,-a)=1. Express c in the unimodular basis a,b; these last two equations give c=-a+b. Thus b=a+c, and every pair of independent active primitive directions is a lattice basis. Whenever orientation is given by d_i<0 with all three coordinate values nonzero, its three representatives lie in an open halfplane and may be denoted p,q,r=p+q, with p,q the extremes. This proves the claimed classification for every saturated plane; no assumption on a random lattice is involved.

Choose a shortest-weight primitive active direction u and a shortest-weight independent active direction v. They form a basis, with weights S<=T<=h. In the three-class case the other nonshort class is v+u or v-u up to sign. Both nonshort weights exceed h-S: adding or subtracting u from either nonshort direction in the direction away from the other gives a primitive fourth class and hence weight>h, while the triangle inequality bounds that weight by its original weight+S. In the two-class case likewise T>h-S. In either case T>h/2.

The determinant of the chart basis is comparable to S T. In chart Euclidean coordinates write v=lambda*u+v_perp, and choose integer m nearest lambda. The independent primitive v-mu has weight >=T (otherwise it is active and contradicts minimality of v). Therefore T<=S/2+C_k||v_perp||, giving ||v_perp||>=c_k T, and ||u|| is comparable to S. The reverse determinant bound is immediate. For dyadic scales U~S,V~T, all u-coordinates are O_k(U), all v-coordinates O_k(V), with V~h and 1<=U<=V. A fixed plane supports O_k(q^(k-2)/(UV)) labeled tuples for q>=C_k h^2 by the saturated projection-index estimate of A105/A90. Every active coefficient relative to this particular basis belongs to the fixed list +-u,+-v,+-(v±u) (the list has four choices for the last sign, but only one class is active). Thus all sign and argument formulas below have bounded complexity independent of h,U,V.

## 4. Exact three-class deficit and rank of its argument map

First take the generic sign case (no zero full coordinate of any of the three active directions). Fix a coordinate i and orient toward larger i-th coordinate, so all three representatives have negative i-th coordinate. Let p,q,r=p+q be as in §3, and define

    s=w(p), t=w(q), z=w(r),
    m1=sum_a max(0,p_a,r_a), m2=sum_a max(0,q_a,r_a).

Here we use p,q,r also for their full integer directions. The positive corners of p and q cannot intersect in the h-simplex: a common dominating composition x would make x-p and x-q valid compositions, so p-q would be active, a fourth primitive class. Their triple intersection is also empty. All nonprimitive multiples are redundant with their primitive positive corners. Hence exact inclusion-exclusion gives

    D=G(s)+G(t)+G(z)-G(m1)-G(m2).                         (2)

The pairwise inactive classes p-q,p+r,q+r give, by the weight triangle inequality,

    s+t>h, s+z>h, t+z>h.                                 (3)

The key identity is

    m1+m2=s+t+z,                                         (4)

from the coordinate identity max(0,a,a+b)+max(0,b,a+b)=max(0,a)+max(0,b)+max(0,a+b), checked in Lean. Also m1>=max(s,z), m2>=max(t,z). In any fixed sign cell the five arguments are homogeneous integer linear forms of the 2n free basis coordinates. Since i is in the (p<0,q<0) sign sector, delete that chart row; its contributions to all arguments vanish, and the other full-coordinate rows are independent free variables.

For clarity the coefficient columns of the map (s,t,z,m1), in terms of the two coordinates (p_a,q_a) in each sector, are:

| Sector p_a,q_a,r_a | p_a column | q_a column |
|---|---|---|
| +,+,+ | (1,0,1,1) | (0,1,1,1) |
| +,-,+ | (1,0,1,1) | (0,0,1,0) |
| +,-,- | (1,0,0,1) | 0 |
| -,+,+ | (0,0,1,1) | (0,1,1,1) |
| -,+,- | 0 | (0,1,0,0) |
| -,-,- | 0 | 0 |

The rank is either four, or three with one of the identities m1=s+t, m1=z, m1=s+z, m1=s. Here is a short check of the table. If the +,-,+ sector occurs, its second column is the z unit vector. If the -,+,+ sector also occurs, their columns span the m1 unit vector, and their p and q columns then give the s,t unit vectors, so rank four. If +,-,+ occurs but -,+,+ does not, presence of -,+,- together with +,+,+ gives rank four; without -,+,- all t contributions come from +,+,+, yielding m1=s+t, while without +,+,+ the presence of -,+,- is necessary for t>0 and gives m1=s (the +,-,- sector does not change this). If -,+,+ occurs but +,-,+ does not, the symmetric argument under p<->q, m1<->m2 gives m1=z or m1=s+z in the deficient cases. Finally, if neither mixed-positive sector occurs, z>0 requires +,+,+. If both mixed-negative sectors occur, the four columns (1,0,1,1),(0,1,1,1),(1,0,0,1),(0,1,0,0) have rank four: subtract (1,0,0,1) from (1,0,1,1) to obtain the z unit vector, subtract (0,1,0,0) from (0,1,1,1) to obtain z+m1, giving rank four. If only one mixed-negative sector occurs, m1=s+t or m1=z; if neither occurs, z=s+t, contradicting (3). The finite table gives 23 nontrivial support masks, 10 deficient masks, all rank three with one of the stated identities. Zero weights and z=s+t have been excluded. The short check and the independent exact rank diagnostic use only the table, not a geometric genericity heuristic.

In a rank-three case (3) and (4) imply that one overlap is identically one of s,t,z and cancels that term in (2), while the other is a sum of two of them and is >h. Thus D reduces to the sum of two B_n terms, at two independent weight forms. For example m1=s+t gives m2=z, hence D=G(s)+G(t); m1=s+z gives m2=t, hence D=G(s)+G(z). The other cases are the same by symmetry. Independence follows from rank three of (s,t,z,m1) and the displayed identity: s,t,z must have rank three.

In rank four, both strict inequalities m1>z and m2>z hold: m1=z precisely if there is no coordinate p>0,q<0, and m2=z precisely if there is no coordinate q>0,p<0. Either identity would give rank at most three. Hence if an overlap is active its B_n argument is strictly smaller than the argument associated with z.

## 5. Arithmetic level counts for the argument values

Work within any dyadic U,V from §3. Every active primitive weight lies in an interval of O_k(U) integers: the short one lies in [1,C U], the other two in [h-C U,h]. Every ACTIVE overlap weight also lies in [h-C U,h], because it is at least one nonshort weight. The identity of the short class and the signs of each direction are fixed among a bounded number of cases. We count relevant argument tuples, not all bases yet.

If the rank is three, the reduced two-term expression uses two independent weight forms, so the pair-sum lemma of §2 gives O(h^(eta_n+epsilon)) possibilities for those two values.

If the rank is four and neither overlap is active, the three weight forms s,t,z are independent. Fix one of them (O(U) choices), and use the pair-sum lemma on the remaining two. This gives O(U h^(eta_n+epsilon)) argument triples.

If the rank is four and exactly one overlap m is active, its value and all three weights form four independent linear forms. Fix s,t (O(U^2) choices). The remaining equation is G(z)-G(m)=D-G(s)-G(t), with m>z and both active. The pair-difference lemma gives O(h^epsilon) choices for z,m. Thus O(U^2 h^epsilon) quadruples.

If the rank is four and both overlaps are active, fix s,t (again O(U^2)). Let

    X=2(h-z)+n+1,
    Y=2(h-m1)+n+1,
    Z=2(h-m2)+n+1,
    W=2h+n+1-2(s+t).

By (4), X+W=Y+Z. The value

    K = 2^n n! (D-G(s)-G(t)) + P_n(W)
      = P_n(X)+P_n(W)-P_n(Y)-P_n(Z)                       (5)

is fixed. Since P_n has integral coefficients, X-Y divides P_n(X)-P_n(Y), and also divides P_n(W)-P_n(Z) because W-Z=-(X-Y). Similarly X-Z divides K. These divisibility statements hold for ANY integral polynomial and are kernel-checked in Lean. We have X>Y,Z>=n+1, so the two differences are positive.

We need K!=0, including W on a negative branch of P_n. Write x,y,z0,w for the uncentered integer arguments of X,Y,Z,W, so x+w=y+z0, x>y,z0>=0. If w>=-n, use the function B_n(a) for a>=0 and 0 for negative integer a: at -1,...,-n the polynomial itself is zero. Its discrete increments are nondecreasing on all integers and strictly increasing from index -1 onward (increment at -1 is 1, at 0 is n, and subsequent increments follow the binomial identity). The pair x,w is strictly more spread than y,z0, with both middle arguments nonnegative. For example if y<=z0 and d=x-z0=y-w>=1, compare the d consecutive increments from z0 to x-1 with those from w to y-1. Each upper index is greater than its paired lower one and the last comparison is strict since y-1>=-1. Hence K>0. If w<-n, then -W>=n+1, and X=Y+Z+(-W). Strict superadditivity of P_n on [n+1,infinity), proved in §2, gives P_n(X)>P_n(Y)+P_n(Z)+P_n(-W). Since P_n(W)=(-1)^n P_n(-W), again K>0.

Now each of X-Y and X-Z is a divisor of the nonzero integer K=O_n(h^n) (all four centered arguments are O_n(h)). The two differences together with W determine X,Y,Z uniquely: if a=X-Y,b=X-Z, then X=W+a+b,Y=W+b,Z=W+a. There are O_{n,epsilon}(h^epsilon) choices, using tau(K)^2 and rescaling epsilon. This establishes O(U^2 h^epsilon) argument quadruples in the both-overlaps case, with no parity restriction. In particular no appeal to uniform integer-point conjectures for quartic or higher genus curves is hidden in this step.

## 6. From argument tuples to weighted plane frequency

In each case let r0=2,3,4 be the number of relevant independent argument forms (two in the reduced rank-three case, three in the no-overlap rank-four case, four otherwise). We proved a bound O(U^(r0-2) h^(eta+epsilon)) for their value tuples, where eta=0 in the active-overlap rank-four cases and eta=eta_n otherwise. The linear map has rank r0 also in the chosen shortest-weight chart basis: the transformation to p,q is unimodular with coefficients in {0,+-1}, and the omitted row is reconstructed by zero sum. Choose an invertible r0-by-r0 minor of its coefficient matrix; suppose a pivot variables are among the n small U variables and b among the n large V variables, a+b=r0. For a fixed argument tuple, the remaining free integer coordinates have O_k(U^(n-a)V^(n-b)) choices, each giving at most one pivot solution. There is no need for a lower bound on that minor.

Multiply by the plane tuple bound O(q^(k-2)/(UV)) and the argument-tuple estimate. The dyadic-stratum bound becomes

    O(q^(k-2) h^(eta+epsilon) U^(n+b-3)V^(n-b-1)).

Since n>=3, n+b-3>=0; and V~h, U<=V. This is O(q^(k-2) h^(2n-4+eta+epsilon)), with only O(log h) dyadic U strata (absorbed by initially taking smaller epsilon). This reasoning covers even the n=3 case where naively losing several U coordinates would fail: the thin O(U) argument ranges from the inactive fourth class are essential.

For exactly two primitive classes, the earlier proof established that the two directions form a basis and their oriented positive corners are disjoint, giving D=G(s)+G(t). The two weight forms are independent on each sign pattern and use one pivot each from u and v. Apply the improved pair-sum lemma in §2 and the same weighted count, or directly sum O(U^(n-2)V^(n-2) h^(eta+epsilon)). This proves (1) for two classes as well.

## 7. Sign-zero exceptions

If any of p,q,r has a zero full coordinate, the basis lies on one of O_k(1) nontrivial homogeneous linear equations in the 2n chart variables (the active coefficient list is fixed and bounded). For these exceptions we do not use the generic sign table. Instead use the exact finite union of the three oriented positive corners (lex order with ties resolved) and ordinary inclusion-exclusion with at most seven terms. On a sign/comparison/cutoff cell this is a polynomial of degree <=n; use half-integer cutoff H=h+1/2 as in the earlier manuscript. There are O_k(1) arrangement hyperplanes because only three coefficients are involved. Along radial scaling near any valid integer basis the polynomial is nonconstant by the signed-moment argument: if constant, all moments of positive orders vanish, contradicting the strictly decreasing continuous union volume at total H. The strict half-integer cutoffs preserve all included terms, including weight-h directions; the lex-positive corner union excludes the last simplex vertex and contains a point with threshold >1. This is precisely the argument of §4 in the first manuscript, now with the elementary three-corner union.

Eliminate one chart variable using the exceptional equation. On the resulting homogeneous parameterization, omit identically zero pulled-back arrangement equations and use fixed ties. The radial nonconstancy holds on all relevant relative cells. The unequal-box level-count lemma of §4 in the rectangular manuscript gives O_k(U^(n-2)V^n) bases for this hyperplane (one elimination and one level restriction, each losing at least a U side), including all remaining boundary points. Multiply by O(q^(k-2)/(UV)), giving O(q^(k-2) U^(n-3)V^(n-1)). Since n>=3 and V~h, summing over U<=V gives O(q^(k-2) h^(2n-4) log(2h)), absorbed in (1). Thus zero signs, ties and all intersections of these loci are included. Pairwise row determinants need not be nonzero for the generic sign table and arithmetic count, so no additional exceptional locus is omitted.

## 8. Reproduction and frontier

AwanTriple23.lean checks the coordinate overlap identity, polynomial evaluation difference divisibility for arbitrary coefficient lists, both equal-sum divisors, reconstruction of the three variable arguments, and the centered sextic identity. Six named declarations pass Lean 4.36.0-rc2 with only standard propext, Quot.sound, Classical.choice or subsets. The analytic count and uniform divisor estimates are not kernel formalized.

awan_triple23.py gives an independent exact-rational rank-table diagnostic (23 valid support masks, 10 rank-three), 8526 three-class profiles, 40573/9632/356 orientation checks with 0/1/2 active overlaps, 320 direct quotient-image comparisons and 246480 equal-sum positive divisor checks (all PASS). Finite tests are diagnostics, not the proof.

The remaining unrestricted Q1 gap is not claimed resolved. The new arithmetic estimate removes the two-/three-class families as a source of a worse exponent for odd n and n=4,6, up to h^epsilon, and for all n in the genuinely overlapping rank-four subcase. A future advance must control four or more active classes or find a different lower obstruction; for even n>=8, the pair-sum bound is also a sharply isolated arithmetic question. No complete original count changes.
