# Cubic graph count transfer and high-girth 2-connected witnesses (Agent70)

2026-12-06. Author-level theorem and exact diagnostics; independent review pending. This extends [the earlier high-girth leaf-free transfer](girth-transfer-agent70.md) in a different direction. The cubic witnesses here are not claimed planar or bipartite.

## 1. Statements

Let H,K be nonisomorphic finite abelian groups of common order h. Let Z_H(G) count nowhere-zero H-edge-labelings whose incident sums differ at the ends of every edge, with parallel edges regarded as separate variables. Then:

1. There is a connected loopless cubic multigraph distinguishing H,K, of order O(log P), where P is the first discrepant prime power in their torsion counts. More explicitly, if |H[2]|=|K[2]|, every connected simple subcubic graph on n>=2 vertices has its count expressed as a rational combination of connected loopless cubic multigraph counts, with coefficients common to all groups of the given h and |H[2]|, and branch order at most 428n. Apply the compact subcubic detector of Agent27. If |H[2]| differs, a branch of order <=30 suffices.
2. For every integer g>=3 there exists a simple 2-connected cubic graph of girth >=g distinguishing H,K. A finite cyclic-prime-cover construction proves this, and for fixed g gives a polynomial bound in log h on its order (not a uniform logarithmic bound in P).

The trivial h<=3 cases have no distinct abelian groups. Put Q=h-1>=3 and R=Q-1>=2.

## 2. Operators and cubic dipole

Use half-edge states (a,b), with a nonzero, b=U-a, where U is total incident sum. Write S=H minus {0}. The ordinary edge tensor E has entry [a=c][b!=d] between (a,b),(c,d). The degree-two relay tensor is A f(a,b)=[b!=0]f(b,a); the same-total tensor is J f(a,b)=sum_{c in S}f(c,a+b-c). Write B=J-A.

A two-port cubic gadget is interpreted as the operator M E, where M is its conditional tensor. Product of operators physically concatenates gadgets by an edge. A one-port tensor W is a vector; applying M E attaches the gadget to the cap. The operations used below are rational sums of connected loopless cubic gadgets, allowing parallel edges; open ports count toward cubic degree. All contractions are finite and exact.

Take a dipole with two parallel internal edges and one port at each endpoint. Its tensor is M_p[(a,b),(c,d)]=[a!=c][b=d](R+[b=0]), because there are R+[b=0] ordered nonzero pairs summing to b. Thus T=M_p E is a tensor product of K_Q=all-ones minus identity on S, and C_b=diag(R+[b=0])K_h on H.

Split the a-coordinate into constants (+) and zero-sum (-); split b into radial functions r (constant on nonzero elements, arbitrary at zero) and z (zero at zero, zero-sum on the other elements). K_Q has eigenvalues R,-1. On radial coordinates (x0,x1), C_b has matrix

    C = [[0,Q^2],[R,R^2]],

and on z has eigenvalue -R. Consequently the four sector annihilators of T are

    p_+(t)=t^2-R^3 t-R^3 Q^2,
    p_-(t)=t^2+R^2 t-R Q^2,
    t+R^2, t-R.

They are pairwise coprime. Indeed the discriminant of the characteristic polynomial of C is R^4+4RQ^2, strictly between (R^2+2R+1)^2 and (R^2+2R+2)^2 for R>=2: the differences are 2R^2-1 and 4R+4. Thus the two quadratic factors are distinct irreducibles. Their product with the two linear factors has degree six and nonzero constant term. Chinese remaindering gives the four exact sector projectors P_{+r},P_{-r},P_{+z},P_{-z} as rational polynomials in T of degree <=5. The same annihilator expresses identity as a rational combination of T^1,...,T^6, so each polynomial in T reduced modulo this annihilator is a combination of chains of at most six dipoles (12 vertices). No zero-length physical branch is needed.

## 3. Cap interpolation and separation at 2-torsion

Use a one-port triangle with its edge opposite the root doubled. For given port state (a,b), the two root-to-neighbor labels x,y must be distinct and nonzero and satisfy x+y=b. The doubled-edge labels c,d have sum t avoiding the two distinct values a+x,a+y. Their allowed number is Q^2-2R-[a+x=0]-[a+y=0]. Write C0=R^2+1, D(b)=#{x in S:2x=b}, U=a+b. Summing gives the literal cap

    W0(a,b)=C0(R+[b=0]-D(b))-2[U!=0 and U!=-a].

The last term counts the ordered distinct pairs with x=-a or y=-a; each contributes one. Let t2=|H[2]| and c0=C0-2/Q>0. The projected cap w=P_{+r}W0 is independent of a and has radial coordinates

    u=(h-t2)c0, v=(s-u)/Q, s=QRc0.

For b=0 there are h-t2 allowable pairs, each counted before mark subtraction, and averaging the marks over a gives 2(h-t2)/Q. For the sum over b, there are QR ordered distinct nonzero pairs and exactly 2R marked pairs per fixed a. This proves both formulas.

Joining two such projected caps by an edge gives a virtual cubic count

    w^T E w=Q(s^2-u^2-Qv^2).

For two distinct u values this expression can agree only if u+u'=2s/h, equivalently t2+t2'=6-4/h. For h>4 the right hand side is not integral, and h=4 has only the two possible distinct torsion counts 2,4, whose sum is 6, not 5. Thus differing t2 already yields a distinguishing branch on at most 2(3+12)=30 vertices.

Otherwise w is a common nonzero rational radial vector. On the +r sector T acts as R C. Irreducibility of the characteristic polynomial of C implies w and Cw are linearly independent over the rationals. Applying polynomials in T to W0 therefore realizes any a-independent radial cap. In particular we realize both the literal leaf L(a,b)=[b=0] and the constant cap 1/Q, each with branch order <=15. Attaching the latter to the third port of a single cubic vertex realizes B E as a two-port operator: for the other two labels a,c and sum U the remaining port label is e=U-a-c, necessarily nonzero, and the sum over opposite states across its edge is Q*(1/Q)=1. This is precisely B=J-A. Branch order <=16. All coefficients depend only on h,t2.

## 4. Recovering a degree-two relay in the cubic algebra

On a-sector vectors u(a) times radial b-coordinates (x0,x1), first applying E yields y0=Qx1,y1=x0+Rx1. If S_u=sum_a u(a), J of the result at b=0 equals y1 S_u+(y0-y1)u(a); its average over b!=0 equals y1 S_u+(y0-y1)(S_u-u(a))/Q. A at b=0 is zero and its nonzero-b average equals y1 S_u/Q. Subtracting gives the following 2x2 matrices for P_{+r}BE P_{+r}, P_{-r}BE P_{-r} in their respective a-sectors (identity on the a factor):

    M_+ = [[R,Q+R^2],[R^2/Q,R^2+R/Q]],
    M_- = [[-1,1],[1/Q,-1/Q]].

Both are nonzero rank-one matrices. The algebra F=Q_rational[C] is a quadratic field. For either M, the four matrices I,C,M,CM are linearly independent: a relation X+YM=0 with X,Y in F and Y!=0 forces M into F, impossible for a nonzero singular matrix; Y=0 then forces X=0. Thus the compressed algebra spans all 2x2 rational matrices, acting identically on the a factor. We obtain arbitrary b-radial operators by summing the two radial sector expressions, with zero elsewhere. The complementary projectors cover the z-sectors. In particular E (radial matrix [[0,Q],[1,R]], z eigenvalue -1), its inverse, and D0 (projection onto b=0, radial matrix diag(1,0) and zero on z) are realized by the cubic algebra. Their maximum branch order is <=52: a compressed BE uses at most 12+16+12=40 vertices, multiplication by a polynomial in T adds <=12.

Hence B=(BE)E^{-1} is realizable with branch order <=68. In each fixed U=a+b block B equals J-A. At U!=0 the unique b=0 state has all ones in its row and column of B; at U=0 there is no such state. Thus Jstar=B D0 B equals J restricted to U!=0. Set X=Jstar-B. It equals A on U!=0 and A-J on U=0. On U!=0, A^2=I-D0 (a partial involution with the b=0 state missing). On U=0, A is an involution, AJ=JA=J and J^2=QJ. Therefore

    X^2 = I-D0+(Q-2)Jzero,
    Jzero=(X^2-I+D0)/(Q-2),
    A=Jstar+Jzero-B,

where Jzero is J restricted to U=0. All denominators are nonzero. This is an exact algebraic realization of A E by cubic gadgets: Jstar costs <=188 vertices, X^2 <=376, A E <=428. To replace a degree-two vertex in a graph, insert the gadget tensor A E between the adjacent edge contractions (equivalently replace its A by M with M E=A E, since E is invertible). Replace a degree-one vertex by the interpolated literal leaf, leave cubic vertices unchanged. Every branch is connected, loopless and cubic, since every physical gadget is connected and every attachment joins distinct vertices. The count transfer and order bound 428n follow by multilinearity. The input logarithmic subcubic witnesses are the compact detector of Agent27 [pinned proof](../../group-sum-colouring-classification/im-results/compact-signed-wire-detector-agent27.md), whose quantitative bound is inherited multiplied by 428, subject to the same author-level status.

## 5. Prime cyclic covers preserve a discrepancy and remove bridges and short cycles

Fix a connected loopless cubic multigraph G with integer discrepancy Delta=Z_H(G)-Z_K(G)!=0. Orient each individual edge. A voltage assignment in F_p defines the p-sheet cyclic cover, with edge e:u->v lifted from (u,i) to (v,i+sigma_e). Its deck group of order p acts on nowhere-zero valid labelings. Since p is prime the nonfixed orbits have size p, and fixed labelings are exactly the lifts of the base labelings (the sum at each lifted vertex equals its base sum, by the covering bijection on incidences). Consequently

    Z_H(lift G) = Z_H(G) mod p

for every H. Choose the same prime p not dividing Delta for all subsequent covers.

If the current girth is b<g (parallel pairs count as length 2), every closed nonbacktracking walk of length <2b has nonzero signed edge-count vector. Indeed its support contains a cycle (a tree admits no closed nonbacktracking walk), so contains >=b distinct edges; if the signed count vector vanished, every used edge would occur at least twice, implying length >=2b. All nonzero coefficients have magnitude <2g. Require nonzero voltage for every such walk. Also, to remove bridges, contract the components left after deleting all bridges to their bridge tree. Each leaf component contains a cycle: if it has k vertices and one outgoing bridge, it has (3k-1)/2 internal edges, at least k. Choose one simple cycle in every leaf component; they are edge-disjoint. If no bridges, choose any one cycle instead. Require nonzero voltage on these cycles as well, even when b>=g.

These simultaneous constraints are solvable for prime p>max(2g,C(g)+1), where

    C(g)=sum_{ell=1}^{2g} 2 ell 3^{ell-1}.

Indeed order the edges and assign voltages greedily; each linear constraint becomes final when the last edge of its nonzero support is assigned and forbids just one residue. The number of short walks containing any fixed edge is bounded by C(g), by choosing position and orientation and extending a walk of length ell with at most three choices per step. The extra chosen cycles add at most one constraint per edge. Every short walk has nonzero vector modulo p, and each cycle constraint has coefficients +/-1. Thus a permissible residue remains. This argument also works with no short-walk constraints.

In a prime cyclic cover the lift of any connected subgraph containing a nonzero-voltage cycle is connected: closed-walk voltages generate F_p, so one can reach every sheet at a base vertex and then every vertex in the subgraph. Every side of every base bridge contains a leaf of the bridge tree, hence has such a cycle. The p lifted bridge edges therefore join two connected lifted sides, and none is a bridge. Edges above a nonbridge are on lifts of cycles, so likewise are not bridges. The entire lift is connected (it contains a chosen nonzero-voltage cycle), cubic and bridgeless. A connected bridgeless cubic graph has no cut vertex: if deleting a vertex disconnects it, one component must be joined to it by a single incident edge, which is a bridge. Thus after obtaining simplicity it is 2-connected.

Any cycle in the lift projects to a closed nonbacktracking walk of equal length and voltage zero; hence the girth has at least doubled if b<g. Repeating as needed, with the same p, after at most max(1,ceil(log2(g/2))) stages one has girth >=g and a connected bridgeless simple cubic graph. Each stage preserves the nonzero discrepancy modulo p. This proves statement 2, including 2-connectivity. There is no need to test possible lift labelings exhaustively.

For fixed g the size bound can be polynomial in log h. To see the required elementary prime bound, put X integer, and L_X=lcm(1,...,X). Every binomial coefficient binom(X-1,k) divides L_X, since Legendre's formula bounds its p-adic valuation by floor(log_p X). Thus log L_X >=(X-1)log2-log X, and log L_X <=log_2(X)*sum_{p<=X} log p. Taking X=O_g((1+log|Delta|)^2) sufficiently large guarantees sum_{B<p<=X} log p>log|Delta|, for fixed B=max(2g,C(g)+1); some such p does not divide Delta. Since |Delta|<=Q^{3n/2} and n=O(log P)<=O(log h), the cover order n p^{max(1,ceil(log2(g/2)))} is polynomial in log h for fixed g. This is intentionally weaker than a uniform O_g(log P) claim.

## 6. Reproduction and limits

Run python3 ../sims/cubic_transfer_agent70.py from this directory. Exact Fraction/integer diagnostics: 9 groups of orders 4,5,6,8,9; 386 half-edge states; 156 compressed-sector basis cases; 104154 literal cap labelings; exact A recovery for each group. The two order-four groups give counts 852 and 840 respectively for the simple cubic 3-lift K_{3,3} of the triple-edge dipole, both congruent modulo 3 to its zero base count. The diagnostic is not the proof; the algebra above is symbolic for arbitrary h,t2 and the cover argument is independent of the test cases. The cyclic cover method here does not imply preservation of planarity or bipartiteness, and the resulting cubic order bound is not uniformly logarithmic in P. Simultaneous bipartite cubic distinction and stronger edge-connectivity remain open in this manuscript. No independent review, formal Lean verification, or original open-problem solution is claimed.
