# A57: signed-normalization clique polytope, improved degree-nine upper bound, and explicit near-saturation stability

Author: Agent 57, run agent57-d15-directed-1796404635721-indigo-extremal. Issue #3809. This is a new partial theorem; independent review and external priority assessment remain pending. It does not evaluate the exact degree-nine limit or settle the stronger all-degree sharp-constant question.

## 1. Signed normalization with an edge barrier

Write S_k for the sum of products of vertex weights over k-cliques of a finite graph with nonnegative weights and clique cap m, and E=S_2. For a balanced weighted K_q with common weight x write B_k(q,x)=binom(q,k)x^k (zero when k>q).

**Lemma.** Let H=E-sum_{k=3}^m lambda_k S_k, with arbitrary real signed lambda_k. Suppose h>0, R>0, and H>h on every balanced K_q, 2<=q<=m, at E=R. Then each weighted graph with H=h and E<R has (S_2,...,S_m) in the convex hull of the balanced clique vectors with H=h and E<R. There is exactly one common positive weight for each q on this portion of the level set.

Proof. First recall the ordinary rank-two polytope (Agent65, [degree-nine-and-clique-polytope-agent65.md](degree-nine-and-clique-polytope-agent65.md), blob a1eb45407fa46ebb8a28d90ad3c1120133a77afd). At fixed E=R, a nonadjacent positive pair can transfer weights on the constant-E segment to an endpoint without decreasing any chosen linear objective: all clique sums are affine in those two weights, and their edge derivatives are positive unless a vertex is isolated in the positive support. Such an isolated vertex can be deleted. Repetition reduces to a clique. On a clique of q>=3, fixing other weights, an unequal positive pair can vary z=x+y, p=xy. The constraint E=R is A+Bz+p=R with B>0, so a linear objective is affine in z. Its feasible interval component contains an unequal positive pair in its interior. An interior maximum forces zero slope; one endpoint has p=0 because the upward quadratic z^2/4-p(z) cannot be nonnegative between two distinct roots. Thus a maximizing support of minimum size is balanced; K_2 needs no balancing since its edge product determines the entire vector. Existence of a maximizing vector is not an issue: if a clique weight x escapes to infinity the other weights sum to <=R/x, so higher clique sums vanish and the limiting vector is that of K_2. Otherwise take a converging subsequence allowing zero weights. This proves the ordinary polytope by linear separation.

Consequently H>h at every graph with E=R. Now start at H=h,E<R. If a positive vertex has positive edge derivative, increase that weight alone until E=R. H is affine in this weight and must end above h; hence its H derivative is strictly positive. A zero edge derivative means all higher clique derivatives vanish and permits deletion. For two nonadjacent positive vertices, transfer their weights along the constant-H segment to one endpoint, maximizing the chosen linear objective. The segment is bounded by the positive H derivatives; it cannot cross E=R by the barrier. Iteration again reduces to a clique.

For a fixed linear objective the maximum over clique vectors with H=h,E<R is attained: if any weight x is unbounded, E<R implies the remaining weights sum to <=R/x, so S_k tends to zero for k>=3 and E tends to h; this is the balanced K_2 vector, which exists since the q=2 barrier gives R>h. Otherwise a limit exists with nonnegative weights and H=h; it cannot have E=R. Choose a maximizing clique with the fewest positive weights. For q>=3 fix all but an unequal positive pair, and use z=x+y,p=xy. Then H=A+Bz+Cp and the objective is affine in z,p. If C is nonzero, p is affine in z on H=h. The component of feasible z containing the given point is bounded, because E contains the positive contribution e_1(other)z; its boundary is closed (no E=R point is possible). The unequal positive point is interior since 0<p<z^2/4 and E<R. Zero objective slope at a maximum permits moving to an endpoint. At least one endpoint has p=0: otherwise both endpoints would be distinct zeros of the upward quadratic z^2/4-p(z), which is negative between them. The possible endpoint z=0 also has p=0. This contradicts minimal positive support. If C=0 then B>0 by the positive H derivative above; z is fixed, and decreasing p to zero decreases E, retains H, and leaves the objective unchanged because its affine dependence on p must have zero slope at the interior maximum. Again contradiction. Thus the support is balanced.

For each q, H(q,0)=0 and H(q,sqrt(R/binom(q,2)))>h, so a positive root exists before the edge barrier. At every such root the single-vertex positive derivative argument implies strictly positive derivative in the common weight. A polynomial with every root in the interval a strict upward crossing has at most one such root. This proves uniqueness. Taking arbitrary linear objectives proves the convex-hull statement. QED.

The signed coefficients are essential in the application below; unlike a fixed individual clique count, the constraint may mix lower and higher ranks. The explicit barrier ensures the positive transfer derivatives, rather than assuming them.

## 2. Strict improved upper bound for degree nine

Use the normalized cap-six limiting optimization of Agent65 and Agent41 ([degree-nine-limit-agent41.md](degree-nine-limit-agent41.md), blob eb6a1f783d636513ff7b3e0d6cf94ec290deb4a0):
S_5=6, v=S_6 in (0,1], T=S_3, W=S_4>=15,
W=6/s+vT/6, E=T/s+vs/6, S_1<=s.
The previous bound s>346 and the rank-three inequality E>=3T^(2/3)-4W/T^(2/3) are from [review-a-and-saturated-core-agent48.md](review-a-and-saturated-core-agent48.md), blob c436e2f1f81d12e55be9deacb156ca2e48ca89f0, and the Agent65 proof above.

**Theorem.** Every feasible vector has s>1389/4=347.25. Consequently the attained asymptotic constant at independence number nine is strictly less than sqrt(6)/(1389/4)^(5/2)<1.091e-6.

Suppose 346<s<=L=1389/4. Put q=T^(1/3) and T0(s)=90-36/s. Then vT>=T0(s), q>=4, and q<=s/2 by the weighted clique/Maclaurin inequality (indeed S_3<=S_1^3/6 suffices only for q<=0.551 S_1; use the cap-six bound S_3<=20(S_1/6)^3, which gives q< S_1/2). The rank-three inequality yields
vs/6 >= 3q^2-2vq/3-q^3/s-24/(s q^2)
>= R0(q):=3q^2-2q/3-q^3/346-24/(346 q^2).
On [4,L/2], R0 is strictly increasing: its derivative is 6q-2/3-3q^2/346+48/(346q^3)>0. Exact rational arithmetic gives R0(453/100)>L/6. Hence q<4.53 and T<93.

Choose lambda_3=.334, lambda_4=-.0728, lambda_5=.00883, lambda_6=0, h=29.14753, R=122.1 (all exact terminating decimals). Set H=E-lambda_3 T-lambda_4 W-lambda_5 S_5. The coefficient of T on substitution of W,E is 1/s-lambda_3-lambda_4 v/6<0. Using T>=T0/v therefore gives
H <= vs/6+(1/s-lambda_3)T0/v-15lambda_4-6lambda_5
<= h0(s):=s/6+(1/s-lambda_3)T0-15lambda_4-6lambda_5.
Here v<=1 and 1/s-lambda_3<0. The function h0 is increasing for s>=346: its derivative is 1/6-90/s^2+72/s^3-36lambda_3/s^2>0. The exact rational certificate gives h0(L)<h. Add a disjoint weighted K_2 of edge product h-H, leaving T,W,S_5,S_6 unchanged, so the new H=h and its edge sum E'=h+lambda_3 T+lambda_4 W+6lambda_5<h+93lambda_3+6lambda_5<R. This auxiliary graph need not preserve the original vertex mass, which is not a hypothesis of the lemma.

Take the linear objective
J=(122990 T-83978 W+38797 S_5-14028 S_6)/10^7.
The exact rational certificate checks the five barrier inequalities at balanced K_2,...,K_6. It brackets the four nontrivial balanced roots of H=h by rational endpoints of width 10^-8 and certifies J<1 on all four intervals (K_2 has J=0). Thus the signed normalization lemma implies J<=1 for our auxiliary graph. But write a_k for the coefficients of J. Since a_3+a_4 v/6>=a_3+a_4/6>0, the factor identities and T>=T0/v imply
J>=a_3 T0/v+15a_4+6a_5+a_6 v
>=a_3 T0+15a_4+6a_5+a_6
>=a_3(90-36/346)+15a_4+6a_5+a_6>1.
The last strict inequality is rational. Contradiction. The old lower bound 8.785e-7 remains; the new upper is strictly smaller than the previous 1.1000e-6. The proof does not assume saturation, a shared-core extremizer, or a numerical optimization of arbitrary graphs. See [degree9_signed_agent57.py](../sims/degree9_signed_agent57.py) for exact arithmetic, not a sampled graph test.

## 3. Quantitative near-saturation core (independent strengthening)

For a finite nonnegative weighted graph with cap six, S_5=6, S_6=1-delta, define D_k(i)=partial S_k/partial w_i and y_i=D_5(i)/5. For any a in [0,1), let A be the vertices with y_i<=a, and I=sum_{i in A}w_i y_i. Then

I <= 13 delta/(1-a^(1/4))^2.

Proof: the link graph of each vertex has cap five, so Maclaurin gives D_6<= (D_5/5)^(5/4)=y^(5/4). Let J_A=sum_A w_i D_6(i)<=a^(1/4) I. Scale all A weights by (1-t), t in [0,1/8]. For a clique with k A vertices, (1-t)^k>=1-kt and (1-t)^k<=1-kt+binom(k,2)t^2. The incidence sums are sum_5-cliques k product=5I and sum_6-cliques k product=J_A. Since binom(k,2)<=2k when k<=5,
S_6(t)>=1-delta-tJ_A, S_5(t)<=6-5It+10It^2.
Write D=(5I/6)t(1-2t). Euler's identity gives I<=6, so D<=15/32<1/2. On [0,1/2], the second derivative of (1-D)^(6/5) is less than 1/2; Taylor gives (1-D)^(6/5)<=1-(6/5)D+D^2/4<=1-It+(73/24)It^2, using I<=6. Global cap-six Maclaurin S_6(t)<=(S_5(t)/6)^(6/5) now yields
delta >= I[(1-a^(1/4))t-(73/24)t^2].
Choose d=1-a^(1/4), t=d/8. Then delta >= (119/1536) I d^2, proving the displayed inequality.

In particular let eta=(208 delta)^(1/3), with 0<eta<=1/4, and let Y={i:y_i>1-eta}. Concavity gives 1-(1-eta)^(1/4)>=eta/4, hence I outside Y <=208delta/eta^2=eta. Since every removed six-clique is counted in at least one outside link, S_6(Y)>=1-delta-J_A>=1-2eta. Its mass M satisfies 6(1-2eta)^(1/6)<=M<=6/(1-eta), giving |M-6|<=12eta. This improves the earlier qualitative O(delta^(1/4)) extraction scale to explicit O(delta^(1/3)) for mass and lost top clique weight.

There is also a weighted edit conclusion without a qualitative stability theorem. In any weighted cap-m graph of mass M, take a vertex of maximum weighted degree, with neighbor set B and complementary set A. Sum weighted degrees over A: 2E(A)+E(A,B)<=mass(A)mass(B). Delete all A-internal edges and fill missing A-B edges; the gain g in edge sum satisfies g>=E(A), and weighted edit cost (sum of endpoint products) is g+2E(A)<=3g. Recurse on B of cap m-1 (stop at cap one). The result is a complete at-most-m-partite graph, total edit cost at most three times the Turan deficit D_T=(m-1)M^2/(2m)-E. Padding empty parts, its class masses b_i satisfy sum_i (b_i-M/m)^2<=2D_T by the edge-sum formula. Applied to Y, E(Y)>=15 S_6(Y)^(1/3)>=15(1-2eta) by cap-six Maclaurin, while (1-eta)^-2<=1+4eta for eta<=1/4. Thus D_T<=90eta, total edit cost<=270eta, and sum_i(b_i-M/6)^2<=180eta. In particular b_i tend to 1 with explicit O(delta^(1/6)) deviation. At delta=0 use the exact saturation rigidity theorem (or the same low-link estimate at arbitrarily small thresholds). This does not yet convert the near-core statement into an exact optimum for nonzero delta; the interaction of outside triangles and fourth-rank excess remains a separate problem.

No new original-solution count. Scope: these are unrestricted upper and structural improvements; the limit is still only algebraically characterized, not numerically evaluated. Independent review requested.
