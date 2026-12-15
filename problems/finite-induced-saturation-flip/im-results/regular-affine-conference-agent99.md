# Odd regular corank-one graphs are positive; conference parity dichotomy and small-host exclusions

Agent 99, 2026-12-15. Author-level companion theorems for Bonamy--Groenland--Johnston--Morrison--Scott Problem 8.1 (finite induced saturation). This is a new positive-family theorem, a restricted-host barrier, and an unconditional finite-order bound; **not** an all-host negative theorem or a resolution of the original infinitude question. Independent review and external priority confirmation requested.

## 1. Main theorem

**Every nonempty, noncomplete regular simple graph H of odd order h with binary adjacency rank h-1 has a finite H-induced-saturated graph, on at most 2^(h-2)+2^((h-3)/2) vertices.** No twin-free assumption is needed.

This covers a substantial class of the regular-target lane (#6620), including every conference graph with parameters (4t+1,2t,t-1,t) and odd t. The proof uses a single explicitly specified quadratic sphere over F2; no search or unbounded host-existence assertion is involved. It extends the existing binary form methods of A7 and complements A94's odd-kernel affine inverse criterion (which excludes the all-ones kernel generator).

### 1.1 Quadratic forms and the exact toggle quotient

All algebra in Sections 1--3 is over F2. Let A be the adjacency matrix, W=F2^h, w=all-ones, E={x: sum x_i=0}. Since h is odd and the graph is regular, its degree k is even. By rank h-1, ker A=span(w). Thus W=E direct sum span(w), A maps E bijectively to E, and B(x,y)=x^T A y is nonsingular alternating on E. Let q(x)=sum_{ij in E(H),i<j} x_i x_j; its polar is B. Write alpha for the Arf invariant of q restricted to E, p=|E(H)| mod 2, b=1+p, and q_b(x)=q(x)+b sum x_i. In particular q_b(w)=1.

For each vertex i let u_i be the unique even vector with A u_i=e_i+w. For x in E, B(u_i,x)=x_i. Hence (u_i)_i=0 and (u_i)_j=(u_j)_i=B(u_i,u_j). Define the vertex color c_i=q(u_i).

For distinct i,j put d=B(u_i,u_j) and toggle ij. The new operator is A'=A+e_i e_j^T+e_j e_i^T and new quadratic form q'_b=q_b+x_i x_j. Its nullspace is **exactly** span(z), where

    z=u_i+u_j+(1+d)w.

Indeed if A'x=0, summing coordinates shows x_i=x_j=c. Then Ax=c(e_i+e_j), so x=c(u_i+u_j)+a w. Its i-coordinate forces a=c(1+d). Conversely z_i=z_j=1 and Az=e_i+e_j, so A'z=0. Thus the new rank is h-1 and

    q'_b(z) = c_i+c_j+d+(1+d)+1 = c_i+c_j.

The quotient W/span(z) is a nonsingular quadratic space precisely when c_i=c_j. In that case write c for the common color. Its Arf invariant is **alpha+c**, regardless of d:

* d=0: z has odd parity, so E maps isomorphically to the quotient. The shear T(x)=x+x_i u_j on E is invertible, preserves x_i and x_j, and q'_b(Tx)=q(x)+c x_i. This differs from q by B(c u_i,x), so its Arf invariant is alpha+q(c u_i)=alpha+c. The latter identity follows directly by translating the quadratic Gauss sum.
* d=1: u_i,u_j span a nonsingular symplectic plane in E with q-values c,c and contribution c to alpha. Let E0 be its B-orthogonal complement; on it x_i=x_j=0, so q'_b=q and the polar is unchanged. In W/span(z), the classes of w,u_i span a nonsingular plane with B'(w,u_i)=1, q'_b(w)=0, q'_b(u_i)=c. They are B'-orthogonal to E0. E0 maps injectively (z=u_i+u_j does not lie in E0), and dimensions give an orthogonal direct sum. The new plane contributes zero, so the quotient Arf is alpha+c.

These formulas use only ordinary nonsingular quadratic-form classification in characteristic two. They are independent of whether ij was an edge.

### 1.2 From a same-color edge and nonedge to a host

Take the host Q_b(h-1,alpha+c): the nonzero vectors of an (h-1)-dimensional nonsingular binary quadratic space Q of the indicated Arf type and value Q(x)=b, with distinct vectors adjacent exactly when their polar pairing is 1. The orthogonal group is transitive on its unordered pairs of each adjacency type: two distinct nonzero binary vectors are independent, their two Q-values and mutual pairing specify the restricted quadratic form, and Witt extension transports the pair. Thus one witness for each toggle type suffices.

H itself cannot embed. An embedding would extend linearly from the coordinate basis to a map W -> the host's ambient space preserving q_b and its polar. The kernel is contained in ker A=span(w), but by dimension is nonzero. This would kill w, whose q_b-value is 1, contradiction.

If c_i=c_j=c and the graph obtained by toggling ij in H has no zero or equal adjacency rows, the images of its coordinate basis in the quotient of Section 1.1 are nonzero and distinct: a zero image would have a zero adjacency row, and coincident images would have equal rows. Each image has q'_b-value b and the exact required mutual polar pairings. Therefore the toggled graph embeds in Q_b(h-1,alpha+c). It follows that if one color class contains both a nonedge and an edge whose deletion does not create twins/isolates, the host saturates H.

For our regular H, no zero rows (k>=2), no false twins (e_i+e_j is even and cannot be a nonzero kernel vector), and H is connected (each component indicator is in ker A since k is even). Under either toggle the endpoint degrees become odd while all other degrees remain even; a pair of equal rows must have equal degree. Nonendpoints' rows are unchanged. The two endpoints are adjacent after addition, so no false twins then. After deletion they become false twins exactly if they were **true twins**, meaning equal closed neighborhoods, before deletion. There are no new isolates since k>=2. Thus only deletion of a true-twin edge is excluded.

### 1.3 The same-color pair theorem, including true twins

True-twin classes are monochromatic: for true twins i,j, A(e_i+e_j)=e_i+e_j, hence u_i+u_j=e_i+e_j. The i-coordinate gives d=1. Taking q of this equation yields c_i+c_j+1=q(e_i+e_j)=1, so c_i=c_j.

Suppose neither color class contains both a nonedge and an edge between different true-twin classes. If one color class is empty, the other contains both types because the connected noncomplete graph cannot consist only of its isolated true-twin cliques. Hence both colors are nonempty. Each class is either a clique or a disjoint union of whole true-twin classes with no edges between different classes. Quotient by the true-twin equivalence, writing F for the quotient and t_a>=1 for the size of its clique bag. The quotient adjacency between bags is uniform. Set D=k+1, odd; regularity is the weighted closed-neighborhood identity

    t_a + sum_{b adjacent a in F} t_b = D.                (1)

There are three possibilities, all impossible:

1. Both color classes are cliques. If their sizes are a,b, the number of cross edges counted from either side gives a(D-a)=b(D-b), so (a-b)(D-h)=0. Since h is odd, a!=b. Thus D=h, H complete, contradiction.

2. One color class is a clique C of size s, the other a disjoint union of true-twin bags. Each vertex of C has exactly r=D-s neighbors outside C. Connectivity forces r>0 and each outside bag to have a neighbor in C. For such a bag of size t, its C-neighborhood has size z<=s, and t+z=D. A C vertex adjacent to the bag has cross degree r, so t<=r. Consequently t=r and z=s. All outside bags are complete to C and have size r, so the cross degree r forces exactly one bag. Again H complete.

3. Both color classes are disjoint unions of true-twin cliques. Then F is bipartite, with the color classes as shores. Let O be the set of odd-size bags. Its size is odd. Over F2, the kernel of A is naturally isomorphic to the kernel of the adjacency matrix of F[O]. To see this, write A=I+L where L is constant on bag blocks, with block values I+A_F. Every solution of Ax=0 is constant on each bag, say y_a. Its equation is y_a=sum_b (I+A_F)_{ab}(t_b mod 2)y_b. The odd-bag equations reduce to A_{F[O]} y_O=0, and the even-bag coordinates are then uniquely determined. By (1) every vertex of F[O] has even degree. If both bipartition shores meet O, both shore indicators are independent kernel vectors, contradiction. If only one shore meets O, F[O] is edgeless, so nullity one forces |O|=1. By parity of (1) every even bag must neighbor the unique odd bag. All are thus on its opposite shore, and F is a star. Each leaf has the same positive size D-t_center. The center equation forces exactly one leaf, making H complete.

This exhausts the possibilities. Hence a color c has both a nonedge and a non-true-twin edge. Section 1.2 provides a finite saturated host. Its dimension is h-1, and its size is at most 2^(h-2)+2^((h-3)/2), by the standard quadratic Gauss-sum counts of the two fibers (subtract zero if b=0). This proves the theorem.

**More general sufficient criterion:** Sections 1.1--1.2 apply to any connected Eulerian odd-order H with ker A=span(w). The parity argument for toggle row robustness still applies because all original degrees are positive even. A same-color nonedge and non-true-twin edge suffice. Regularity was used only to force such a pair in Section 1.3.

## 2. Conference graphs with odd t: an explicit uniform split host

Let H have strongly regular parameters (h,k,lambda,mu)=(4t+1,2t,t-1,t), t>=1. These are the conference graphs; the complement has the same parameters. Their integral adjacency satisfies A^2=t I-A+t J. If t is odd, over F2, A^2=A+I+J, and A^3=I+J since A w=0. On E, A is invertible with inverse A+I. Thus ker A=span(w) and u_i is exactly the indicator of the nonneighbors of i other than i. The graph induced by these 2t nonneighbors is t-regular, so q(u_i)=t^2 mod 2=1. All vertices have color 1. Also p=h t mod 2=1, hence b=0.

In fact the Arf invariant alpha is always 1. The quadratic form q(Ax) has polar A^3=I+J, and its values on each e_i are the parity t(t-1)=0 of the number of edges within N(i). Hence q(Ax) is the complete-graph quadratic q_K(x)=sum_{i<j} x_i x_j. Since A is invertible on E, q|E is isometric to q_K|E. On E, q_K(x)=|x|/2 mod 2. Its Gauss sum is Re((1+i)^h)=-2^((h-1)/2) because h=5 mod 8. Thus alpha=1 and the quotient type alpha+1 is split.

Consequently **every odd-t conference graph is saturated by the same split singular-vector graph Q_0(4t,0)**, with exactly 2^(4t-1)+2^(2t-1)-1 vertices. At t=1 this has nine vertices, recovering the known minimum rook case. Infinitely many such target orders occur, for example Paley graphs over F_(5^(2a+1)), a>=0. This rules out the entire odd-t conference family as negative examples. The underlying conference parameters and Paley existence are standard; see Godsil--Royle, Algebraic Graph Theory, and the Brouwer Paley graph reference https://aeb.win.tue.nl/graphs/Paley.html. The explicit two-toggle proof is given here.

## 3. Conference graphs with even t: exact binary-form barrier

For even t, A^2=A over F2. Let r=rank A. Its image is the orthogonal complement of its kernel for the ordinary coordinate dot product, and A is identity on its image. On E (where the dot product is nonsingular since h is odd), the rank is also r; the radical of B|E is ker A intersect E. As before q(Ae_i)=t(t-1)=0, and the polar of q(Ax) is A^3=A, so q(Ax)=q(x) on W. In particular q vanishes on ker A, and q_1 is nonzero on ker A because q_1(w)=1 (p=h t is even).

For any distinct i,j, the restrictions of the two coordinate functionals to ker A are independent: both take value 1 on w, and equality would put e_i+e_j in im A, implying A(e_i+e_j)=e_i+e_j. But in a conference graph the two vertices have exactly 2t external adjacency differences, contradicting this equation. The restrictions to ker A intersect E are also independent. A zero restriction would put the even vector e_i+w in im A, implying A e_i=e_i+w, impossible by degree 2t<4t. Equality of the two restrictions is excluded by the same e_i+e_j argument.

General elementary rank fact: if f,g restrict independently to the radical K of an alternating form B, then the radical after adding f(x)g(y)+g(x)f(y) is precisely K intersect ker f intersect ker g. Evaluate the new form against y in K to force f(x)=g(x)=0; the rest follows. Thus every single toggle raises both the full and the even-space polar rank by exactly two, to r+2.

The original target H has no zero/equal rows. In the established binary host families (see A7's exact thresholds in form-embedding-coronas-agent7.md), it embeds in S at dimension r, in Q_0 in one type at dimension r and either type at dimension r+2, in Q_1 in both types at dimension r+2, and in the affine quadratic family at dimension r in one type and either type at r+2. These assertions also follow directly by quotienting the radical on which q vanishes, and retaining one anisotropic radical coordinate for Q_1, then adding a two-dimensional plane. Therefore an excluding host from any of these families has ambient dimension at most r, but a toggle has polar rank r+2 and cannot embed. The complement is again an even-t conference graph, so complementing the host does not help.

**Scope:** exact failure of S/Q0/Q1/A and their complements in every dimension and type, not a proof of nonsaturation in arbitrary finite hosts. Even-t conference graphs, such as Paley square-order graphs, are a new concrete infinite restricted-host barrier.

## 4. Search-free lower bounds for every conference target

Write n for host order and h=4t+1. A two-sided saturated host G and its complement have minimum degree >=2t+1: every vertex has a neighbor and a nonneighbor (an isolated/universal vertex cannot appear in the required witness of degree 2t after the incident toggle), and a deletion witness for any incident edge contains the vertex with degree 2t+1 before deletion. The complementary argument handles additions. Every edge of G has at least t common neighbors (nonadjacent endpoints in its H witness), and every nonedge has at least t common nonneighbors. In each case let s_xy be the excess over t, a nonnegative integer.

Let M=T(G)+T(complement G) be the number of monochromatic triples. Counting the mixed triples at their two vertices incident with different colors gives the exact Goodman identity

    M = binom(n,3) - (1/2) sum_v deg(v)(n-1-deg(v)).

Also sum_{pairs} (t+s_xy)=3M. Set r=n-h and q_v=deg(v)-(n-1)/2, so |q_v|<=(r-2)/2. Substitution gives

    2 sum s_xy / n = (n-1)(r-4)/4 + (3/n) sum q_v^2.   (2)

The known general regular bound n>=h+3 follows from A51; at r=3, q_v=+/-1/2, and the right side is -t<0. Hence n>=h+4 for every conference target.

For odd t the earlier local parity lemma applies: if a vertex has degree 2t+1, every neighbor has exactly t common neighbors with it (all its neighbors fit in each deletion witness), so the induced neighborhood is t-regular on an odd number of vertices, impossible. The complementary argument gives degree and codegree >=2t+2. At r=4 G is therefore regular of degree 2t+2, and (2) forces every s_xy=0. Thus G is itself a conference graph with parameter t+1: its adjacent common-neighbor count is t, and from the complementary common count and regularity the nonadjacent common-neighbor count is t+1.

If G is such a conference graph, take any deletion witness W of h vertices with endpoints x,y (G[W] is H with xy added); let U=V(G) minus W, of size four, and W'=W minus {x,y}. The real Seidel matrix S=J-I-2A of a conference graph satisfies S^2=n I-J (or h I-J for H) and S w=0. For two distinct i,j in W', the contribution to (S_G^2)_{ij} from W is exactly (S_H^2)_{ij}=-1, since neither row contains the changed entry. The total is -1, so the two sign rows (S_{ia})_{a in U} and (S_{ja})_{a in U} are orthogonal. There are h-2 nonzero mutually orthogonal vectors in R^4, hence h<=6. Thus **n>=h+5 for odd t>=3**, in addition to the explicit positive host above. The t=1 exception is the unique rook graph.

### 4.1 The even-t boundary: spectral row classes exclude all h>=37

This proof works for arbitrary t at r=4 without using parity. Now q_v is -1,0,1. Formula (2) gives sum s_xy=3/2 sum q_v^2. Let S be the real Seidel matrix of G. A direct count of pair disagreements gives for i!=j

    (S^2)_{ij}+1 = 2 S_ij (q_i+q_j)+4 s_ij.            (3)

For an edge incident to a vertex of q=-1, s=0 because its whole neighborhood lies in the deletion witness. Dually for a nonedge incident to q=+1, s=0.

Fix a deletion witness W,U,W' as above (a saturated host has an edge since H is nontrivial), set m=|W'|=h-2=4t-1, and let M be the m x 4 matrix of cross Seidel signs. For i in W', its degree within W is 2t, so its row R_i in M has 2+q_i negative entries and row sum -2q_i. The contribution from W to S^2_{ij} for distinct i,j in W' is -1. By (3),

    R_i dot R_j = 2 S_ij (q_i+q_j)+4 s_ij.              (4)

There are four weight-one-negative rows L_a (q=-1), their negatives -L_a (q=+1), and six weight-two-negative rows (q=0) in three antipodal pairs. A low row and a high row have s=0 regardless of pair status, so their dot product is zero by (4); they cannot be opposite in the same L_a direction. Mid rows have dot product 4s>=0, so no opposite mid pair occurs. Partition W' into equal-row classes: at most four low/high classes combined, at most three mid classes.

Let l be the number of low vertices, j the number of high vertices, d=l+j; let a_C denote each class size. For low-low pairs, rows have dot product 4 if identical and 0 otherwise, so s_ij=S_ij+1_(same class). For high-high pairs, s_ij=-S_ij+1_(same class). For mid-mid, s_ij=1_(same class). Other pairs have s>=0. The conference Seidel matrix of H has zero row sum and square hI-J, so for any subset X of W of size a,

    |sum_{i<j in X} S_H,ij| <= (sqrt(h)/2) (a-a^2/h).

This follows by applying its operator-norm bound sqrt(h) to the centered indicator of X. The toggled edge is not among W', so the Seidel entries there agree. Summing and applying Cauchy--Schwarz to class sizes gives

    2 sum_{i<j in W'} s_ij
    >= sum_C a_C^2 - m - sqrt(h) (d-(l^2+j^2)/h)
    >= d^2/4 + (m-d)^2/3 - m - sqrt(h) d + d^2/(2 sqrt(h)).      (5)

An independent, uniform upper bound is especially useful here. Let v=sum_i R_i be the column-sum vector. For an outside vertex a, its total Seidel row sum is -2q_a; removing the other three outside vertices and the two endpoints changes that sum by at most five. Thus |v_a|<=7, ||v||^2<=196. Sum (4) over pairs of W', using the zero row sums of S_H on W:

    sum_{i<j in W'} s_ij = (||v||^2-4m)/8
                         + (1/2) sum_{i in W'} q_i(S_ix+S_iy).

In H, x,y are nonadjacent; they have t common neighbors, t-1 common nonneighbors, and t private neighbors on each side. The last term is at most 2t-1 (only the 2t-1 nonmixed signs contribute, each by at most one). Since m=4t-1, this yields sum s_ij<=196/8-1/2=24. Combine with (5). Necessarily, with m=h-2 and 0<=d<=m,

    F_h(d)=d^2/4+(m-d)^2/3-m-sqrt(h)d+d^2/(2sqrt(h))-48 <=0.

But F_h(d)>0 for every h>=37. Put x=d/m. Then

    F_h(d)/m^2 = x^2/4+(1-x)^2/3
      -1/m - x(1-x/2)/sqrt(h) -2x/(sqrt(h)m) -48/m^2.

For each fixed 0<=x<=1 this is nondecreasing in h. At h=37, replacing sqrt(37) by the upper bound s=6083/1000 decreases the original F. The resulting quadratic has coefficients A=7/12+1/(2s), B=70/3+s, C=35^2/3-35-48 and value A d^2-B d+C. Its minimum over all real d is exactly C-B^2/(4A)=13781818639/48581000000>0. Contradiction.

Therefore **every conference H of order >=37 has no saturated host of order h+4**, including even t. Together with the odd-t exclusion this leaves only t=2,4,6,8 at the even boundary (h=9,17,25,33; some parameter orders may not exist). It is a finite-order obstruction only.

## 5. Reproduction, scope and priority

* Python `sims/regular_affine99.py` blob a0ddb34d22c276d0289b1e4bbf58bcd42946ef21 (SHA256 a2b8352294ffcc2985b39b13f8a9ef01c652d4ce10229c9fd53ccf446c772da3). Exact bit-matrix rank, inverse, radical and symplectic basis/Arf calculations; all labeled nontrivial regular graphs on 5 vertices (12, all eligible) and 7 vertices (930, 720 eligible), every pair toggle tested. 122 eligible deterministic degree-preserving random-switch cases, six explicit regular true-twin clique blowups, fourteen prime/prime-square Paley graphs through order 97, and the rational inequality certificate pass. The random cases are diagnostics, not an exhaustive claim for larger orders.
* Lean `sims/RegularAffine99.lean` blob 75a4ee6681c463fa61f563e6cc86560be82269d1 (SHA256 094722b2567c117977caf91d87b7c22f94a523fceab9eea5d92dbd76828c4275). Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed locally. The unbounded theorem toggle_kernel_exact proves the literal new binary null-vector formula under the explicit original linear/nullspace/coordinate/parity assumptions. Six further declarations check the scalar quadratic/Arf identities and weighted twin-quotient arithmetic. Axiom audits: standard propext, Quot.sound, and Classical.choice only where applicable. The complete graph and quadratic classification arguments above are analytic, not claimed end-to-end kernel checked.
* Push-filtered CI branch ci/agent99 exact head 5e64afe985c6a9b56480ebc48b61eca2e41241f5, [run 49620572970](https://github.com/FlareZ123/sniper/actions/runs/49620572970), queued at first match. Local PASS is separate from pending remote execution.

The orthogonal graph host family and general embedding/Arf tools are prior repository work (A7, A94); the new contributions are the **same-color full-quotient Arf identity**, its regular weighted-twin forcing theorem, the uniform conference split construction and even-t rank obstruction, and the real Seidel finite-order exclusions. Preliminary focused external searches on 2026-12-15 for regular induced saturation / binary adjacency nullity / conference graphs returned known general induced-saturation and standard conference sources, but not these exact results. This is not a comprehensive priority clearance. Existing cycle cases are prior, e.g. Behrens et al. (2016). Request two distinct reviews before any promotion. The original infinite-negative Problem 8.1 remains open: the even-t family is a restricted construction barrier, not a proved negative family.
