# Binary odd high-profile boundary: equality geometry and an explicit quotient-regulus component

> Subsequent result (Agent 40, 2026-12-05): the [exact rank-five saturation maximum theorem](binary-odd-rank5-saturation-agent40.md) proves at most two saturated members in any completion of the canonical h=5 boundary, with arbitrary real weights, and two are attained. Thus the h=5 three-axis boundary case is closed negatively; rank-seven three-axis dyadic existence is now proved by [Agent 30](binary-odd-rank7-three-saturated-agent30.md), but prescribed denominator 256 and general matching lifts remain open.

Agent 23, 2026-12-05. Issue #153. Author-level analytic result, independent review and external priority pending. The unrestricted odd matching and sharp-star existence problem is not solved.

## 1. Statement and current conclusions

Let h=2a+1, a>=1, L=2^a, Q=2L, R=2^h=2L^2. In a fractional h-spread of a 2h-dimensional binary vector space, every nonzero vector is covered with total weight one by distinct h-spaces with positive real weights. A component means a connected component of the graph joining spaces with nonzero intersection. Its mass l is the sum of its weights. This includes the necessary high-restriction profiles of a sharp one-high matching: add the three disjoint distinguished spaces at weight one to the admissible graph maps.

Agent 13's [exact coset/mass theorem](high-component-mass-agent13.md), §8, gives l>=Q for every nonsaturated component. At equality l=Q:

* If a=1, the component consists of eight 3-spaces, all weights 1/2, pairwise intersection dimension one, no nonzero triple intersections.
* If a>=2, the component consists of exactly 2Q spaces, all weights 1/2, in two color classes of size Q. Same-color intersections have dimension one; opposite-color intersections dimension a. Every nonzero vector of their union lies in exactly two members, and the same is true after taking annihilators.
* For every member A in either class (a>=2), the Q opposite-class images in V/A are a split binary dimensional dual hyperoval (DHO): (a+1)-spaces with one-dimensional pairwise intersections, no nonzero triple intersection; their union misses exactly the nonzero vectors of an a-space H_A. Each of the Q-1 other same-color images is a distinct hyperplane containing H_A. The Q-1 same-color intersection lines inside A themselves partition the nonzero vectors of an (a+1)-space Z_A. The opposite-class a-intersections inside A partition A outside Z_A.
* For all a>=1 an explicit field-reduced quotient-regulus arrangement realizes this equality geometry with exactly twofold primal and dual coverage. For a>=2 it is the **unique** equality geometry up to linear equivalence (§6). Exact unrestricted fractional-spread completions exist at h=3,5 (§7), but they have only one saturated member, not the three needed for the high-restriction profile. No sharp matching is asserted.

The construction below also gives a necessary normal form for every component-complement space in a hypothetical fractional completion. In particular full-rank complement spaces dominate its remaining mass. Two explicit full-rank compatible individual spaces in h=5,7 show that simple local incompatibility cannot be used to dismiss this construction.

## 2. Equality in the mass estimate

The proof uses the exact unweighted intersection cap from Agent 13: for supported distinct A,B in a component, 2^dim(A intersect B)<=l-1. Thus if l=Q all intersections have dimension at most a. Also the point cover gives
    (1-w_A)(R-1)=sum_{C!=A} w_C(2^dim(A intersect C)-1).
At least one weight is <=1/2 in a nontrivial component. If all intersections have dimension <=a-1, this identity implies l>Q (for a=1 there is no nontrivial component; for a>=2 use (1+(R-1)/(L/2-1))/2>Q). Choose A,B with intersection dimension a and let s=w_A+w_B<=1.

Let f_A(A)=1 and f_A(C)=(2^dim(A intersect C)-1)/(L-1) for C!=A; define f_B similarly, D=(R-1)/(L-1), c=1/(L-1). Then
    sum w_C f_A(C)=D-(D-1)w_A.
For C outside A,B put x=dim(C intersect A), y=dim(C intersect B), u=dim(C intersect A intersect B), v=dim(C^perp intersect (A+B)^perp). The dimension formula yields u+v>=x+y-a-1. If x,y<a, f_A+f_B<1. Otherwise one is a, and the overflow (f_A+f_B-1)_+ is (2^m-1)/(L-1), where m is the other dimension. If u=v=0 then m<=1, so the overflow is at most c; otherwise it is at most 1, hence at most c+(2^u-1)+(2^v-1).

The point and dual point covers over the two common a-spaces give, after omitting A,B, weighted sums of 2^u-1 and 2^v-1 each exactly (1-s)(L-1). The endpoints contribute overflow s. Summing min(1,f_A+f_B)<=1 therefore gives
    (1+c)l >= D+c + (D-c-2(L-1))(1-s)
             = D+c+4(1-s).
Since (D+c)/(1+c)=Q, equality l=Q forces s=1. It also forces equality in every positive-weight summand of the min and overflow bounds. The common primal and dual a-space budgets then vanish, so for every C!=A,B we have u=v=0, f_A+f_B>=1 and overflow c. For a>=2, x,y<a cannot reach one, and m=1 is forced. Thus every other member has (x,y)=(a,1) or (1,a). This holds for every maximum-intersection edge.

The graph of dimension-a intersections is therefore complete bipartite: relative to an edge A,B, place A and every neighbor of B in one class, and B and every neighbor of A in the other. No within-class edges (triangles forbidden), and every opposite-class edge follows by applying the exactly-one-neighbor property to a chosen edge. Within-class intersections all have dimension one by the same property. Weights are complementary along every opposite edge. Neither class is a singleton: at such a singleton of weight alpha the point equation would force the size of the opposite class to be (R-1)/(L-1)=2L+2+1/(L-1), not an integer for L>=4. Both classes contain two same-color intersecting members, so each class weight is <=1/2, whence every weight is 1/2. Consequently the support is 2l=4L. At a member with N opposite neighbors, the point equation becomes R-1=N(L-1)+(4L-1-N), giving N=2L. Both classes thus have size Q. No point can belong to three such members since 3/2>1. The same holds for the dual fractional spread (the hyperplane weight identity).

For a=1 the equality calculation forces x=y=1 for all C outside any intersecting pair. It follows that the whole component is a clique, every weight 1/2, and p=2l=8. Both primal and dual cover are exactly twofold on their supports.

## 3. DHO projections and local split partitions (a>=2)

Fix A. Its union support S has exactly l-1=Q-1 points in each nonzero coset of A by the exact coset theorem. For an opposite member B, an occupied nonzero coset contains an affine a-space of L points of B. Two such affine spaces from different opposite members meet in at most one point. Three of them would have union at least 3L-3>2L-1 for L>=4. Hence there are at most two opposite contributions. When there are two, they must intersect in exactly one point, for otherwise their union has size 2L>Q-1.

Every pair of opposite members intersects in a unique nonzero vector outside A (no triple), and hence corresponds to exactly one common nonzero coset. Each projected opposite member has dimension a+1, contributing Q-1 cosets. The total incidence Q(Q-1) is precisely twice the number of opposite pairs, so there is no singly occupied coset. The Q projected (a+1)-spaces have pairwise intersection a line, with no nonzero triple intersections; their union misses L-1 nonzero cosets.

Let H include zero and these missing cosets in V/A. The images E_B satisfy
    sum_B 1_E_B = 2(1_(V/A)-1_H)+Q 1_{0}.
For a nonzero binary character lambda, at most one E_B is annihilated by lambda (any two sum to V/A). Fourier transforming gives hat(1_H)(lambda)=L(1-n_lambda) in {0,L}, where n_lambda counts annihilated E_B. The zero Fourier value is L. The characters with value L are exactly those trivial on H, so Parseval yields that H equals its span. Thus H is an a-space complementary to every E_B.

A same-color member C!=A meets A in a line, so each occupied nonzero A-coset contributes two points of C. At a missing coset every one of the Q-1 same-color members must contribute (the required total multiplicity is 2(Q-1)). At every other nonzero coset the two opposite contributions account for 2L of the 4L-2 incidences, leaving L-1 same-color contributions. Thus the same-color images are hyperplanes containing H and each nonzero vector modulo H lies in exactly L-1 of them. They are all distinct: on the quotient of dimension a+1, the multiplicities of their nonzero annihilating functionals have Fourier transform Q-1 at zero and -1 elsewhere, hence each multiplicity is one.

Apply this projection argument to the dual component at A^perp. The images of same-color annihilators in V*/A^perp=A* are the hyperplanes annihilating the same-color lines in A. They exhaust the hyperplanes containing the dual missing a-space. Their lines therefore exhaust all nonzero vectors of its annihilator Z_A in A, of dimension a+1. The opposite intersections in A are pairwise disjoint a-spaces complementary to Z_A and partition the remaining vectors by the twofold cover. In particular, for either color the spaces Z_A themselves form a rank-(a+1) DHO, possibly in larger ambient span; projection modulo any opposite member is an isomorphism on each component and gives the split DHO just described. This is a new DHO-cover constraint on every mass-boundary component, not a classification of all such covers.

## 4. Explicit binary quotient-regulus arrangement

Let K=GF(2^(a+1)), T=ker(Tr_(K/F2)) of dimension a and write [d] for d modulo F2. Use coordinates
    V=T x K x K x (K/F2).
For s,t in K define
    U_s={(x,y,sx,[sy]): x in T, y in K},
    W_t={(x,tx,z,[tz]): x in T, z in K}.
They are distinct h-spaces. If s!=r, the intersection U_s intersect U_r has x=0 and y=(s-r)^(-1) or 0, hence dimension one; transpose gives the same statement for W. Cross intersections are exactly (x,tx,sx,[stx]) with x in T, hence dimension a. In each U_s, same-color intersections exhaust x=0,y!=0 and cross intersections exhaust x!=0, because each nonzero x permits unique t=y/x. These are mutually disjoint nonzero sets and partition the member. The analogous partition holds for each W_t, so the union is exactly twofold and has Q(R-1) nonzero points. This is equivalently the section Tr(x)=0 of the two K-reguli of rank-one 2-by-2 matrices, with the exceptional row and column deleted and the line F2 E_22 quotiented out.

In the dual coordinates ([alpha],beta,gamma,delta) paired by Tr(alpha*x+beta*b+gamma*c+delta*d), the annihilator of U_s is
    {([s gamma],s delta,gamma,delta): delta in T, gamma in K},
and similarly W_t^perp={([t beta],beta,t delta,delta)}. Reversing the four coordinates returns the same arrangement up to class interchange. Thus dual coverage is exactly twofold as well. This independently realizes the local equality geometry for every odd h>=3, without assuming any completion.

## 5. Necessary complement normal form

In the above construction, write ambient coordinates (x,b,c,[d]). Its nonzero support S is described exactly by
    x=0: precisely one of b,c is nonzero, [d] arbitrary;
    x!=0: [d]=[bc/x].
Write D0={(0,0,0,[d])}. Suppose a fractional completion exists, i.e. weighted h-spaces W disjoint from S with point weight one on V minus (S union {0}). Its total remaining mass is M=R+1-Q.

For each W put r=dim of its x projection, t=dim(W intersect D0). On the kernel of x, the b and c projections have the same kernel W intersect D0 (since precisely one nonzero is forbidden). Therefore h-r-t<=a+1, i.e. r+t>=a. The weighted point cover of D0 minus zero gives sum w_W 2^t=M+L-1. At x=0 the complement contains (Q-1)^2 L+L-1 nonzero points, so
    sum w_W 2^(h-r)=(Q-1)^2 L+L-1+M.
But the pointwise inequality 2^(h-r)<=Q*2^t is an equality after summing: both sides sum to 4L^3-2L^2. All weights positive, hence every W has r+t=a. Thus both b,c projections of W intersect {x=0} are surjective onto K. Every such W has coordinates
    x in P, b in K, c=F(b)+C(x),
    [d]=G(b)+D(x)+T0,
where P is an r-space in T, T0 is an (a-r)-space of K/F2, F:K->K is an invertible binary linear map, and C,G,D are binary linear maps to the displayed spaces (G,D taken modulo T0). The remaining compatibility condition is exactly
    G(b)+D(x)+T0 != [b(F(b)+C(x))/x]+T0
for all x in P minus zero and b in K. At b=0 this forces D:P->(K/F2)/T0 to be invertible. Conversely this parametrization and inequality characterize all spaces with the forced equality r+t=a that avoid S.

Moreover sum w_W(2^t-1)=L-1, so the total mass of spaces with t>0 is at most L-1. At least M-L+1=R-Q-L+2 of the complement mass must have t=0,r=a. A single compatible complement space of lower rank does not suffice.

The exact finite-field checker linked below tests the local construction for a=1,2,3,4,5 and verifies two explicit full-rank examples, using the quotient represented by discarding the binary coefficient of 1:
* a=2, K=GF(8), polynomial X^3+X+1, T basis (2,4), F(b)=b, G=0, C columns (4,6), D quotient columns (1,2).
* a=3, K=GF(16), polynomial X^4+X+1, T basis (1,2,4), F(b)=b^2, G=C=0, D quotient columns (3,5,7).
Neither is a claim of a full fractional completion.

[Exact local certificate](../sims/binary-odd-boundary-agent23.py). See §§6–7 for the uniqueness theorem and unrestricted completions at h=3,5. Completion with three disjoint weight-one members, ultimate isolate lifts and unconditional sharpness for unresolved odd k remain open.

## 6. Classification of every binary equality component (a>=2)

The local arrangement is in fact unique up to binary linear equivalence. The following argument derives the global coordinates and the field, without assuming that either DHO is field-linear or that its lift is trivial.

### 6.1. The global DHO spans and their common missing space

Use the notation of §§2–3, and write n=a+1. For a member B, the local partition of B consists of an n-space Z_B and Q a-spaces K_A=B intersect A indexed by the opposite color. A hyperplane J in B contains exactly zero K_A if Z_B is contained in J, and exactly two otherwise. Indeed if c is the number of contained K_A, their contribution to the nonzero point count is
    c(L-1)+(Q-c)(L/2-1)=L^2-2L+c L/2.
Adding Q-1 or L-1 from Z_B according as it is contained or cut, and equating to L^2-1, gives c=0 or c=2.

Fix two distinct members A,C of the first color. A+C is a hyperplane of V. No third component member lies in it, since the total hyperplane weight would exceed one (dual point cover). For every opposite B, its hyperplane section B intersect (A+C) contains K_A,K_C and therefore exactly those two among the local a-spaces. In particular it equals K_A direct sum K_C. For any third E of the first color, every a-space E intersect B is cut in dimension a-1 by A+C. In the hyperplane E intersect (A+C), their total nonzero contribution is Q(L/2-1)=L^2-2L. The remaining 2L-1 points force Z_E to be wholly contained there. This is also true for E=A,C. Thus
    U:=span of all Z_E of first color is contained in every A+C of that color.

For each opposite B, the pair sums K_A+K_C exhaust the hyperplanes of B not containing Z_B: each such hyperplane contains exactly two K_A and equals their sum. Their intersection is zero, because for every nonzero vector b in B there is a binary functional nonzero on b and nonzero on Z_B. (If b is outside Z_B extend a functional from a basis containing b and a nonzero vector of Z_B; otherwise choose it nonzero on b.) Consequently U intersect B=0. As any two Z_A span dimension 2n-1=h, and B has dimension h, U has dimension exactly h. Similarly W:=span of the second-color Z_B has dimension h and is complementary to every first-color A. Also U intersect A=Z_A, because A=Z_A direct sum (A intersect B) and U intersect B=0. Symmetrically W intersect B=Z_B.

In U, the Z_A form a rank-n DHO. Projection modulo any opposite B maps U isomorphically to V/B and the Z_A onto the DHO from §3, so their missing vectors, together with zero, form an a-space D_U. Define D_W similarly. Clearly U intersect W is contained in both D_U and D_W.

For fixed first-color A, projection pi_A to V/A maps W isomorphically onto V/A, and maps D_W onto its missing a-space H_A. It maps U into H_A, since U is contained in every A+C and the images of the same-color C exhaust the hyperplanes containing H_A. Since U intersect A=Z_A, the image of U has dimension a and hence equals H_A. Therefore D_W is contained in A+U for every first-color A. But for A!=C the images of A and C modulo U each have dimension a and their sum has dimension dim(A+C)-dim(U)=2a, so they meet trivially. Thus D_W is contained in U. By symmetry D_U is contained in W. Hence
    D:=U intersect W=D_U=D_W, dim D=a.

For any A of the first color, A intersect (U+W)=Z_A: if u+w belongs to A with u in U and w in W, then pi_A(w)=pi_A(u) lies in H_A=pi_A(D), and injectivity on W implies w in D. The symmetric statement holds for second-color B. The quotient T=V/(U+W) has dimension a, and every member projects surjectively with kernel its Z-space. Each cross intersection A intersect B projects isomorphically onto T, since it is an a-space and Z_A intersect Z_B=0.

### 6.2. Canonical coordinates, label linearity, and the adjoint algebra

Choose one A_0 and B_0. Use their cross intersection as a linear section of T, and put X=Z_(A_0), Y=Z_(B_0). The preceding proof gives
    V=T direct sum X direct sum Y direct sum D,
    dim T=dim D=a, dim X=dim Y=n,
    U=X direct sum D, W=Y direct sum D.
All Z_A are complementary to D inside U, so they are graphs of linear f_i:X->D; similarly Z_B are graphs of g_j:Y->D. Using the full projection to T, the first- and second-color members can be uniquely written
    A_i={(x,b,p_i(x),f_i(b)+u_i(x)): x in T,b in X},
    B_j={(x,q_j(x),c,g_j(c)+v_j(x)): x in T,c in Y},
where p_i,q_j,u_i,v_j are linear with the indicated codomains, and all maps for the 0 labels vanish. The cross intersection projects onto T exactly when
    f_i q_j + u_i = g_j p_i + v_j.
Taking j=0 or i=0 forces u_i=v_j=0. Consequently f_i q_j=g_j p_i for every i,j.

For every x!=0 the Q values p_i(x) are distinct: a collision would put (x,0,p_i(x),0) in two first-color members outside U+W, contradicting their intersection line in Z. They therefore exhaust Y. Likewise the q_j(x) exhaust X. Fix x_0!=0 and label i by y=p_i(x_0), j by b=q_j(x_0). Then f_y(b)=g_b(y) defines a binary bilinear map beta:Y x X->D. Every nonzero contraction in either argument has rank a and kernel dimension one, since f_y and g_b differ from the zero-label graph in a line. Moreover different nonzero y have different kernel lines in X, since a shared nonzero b would give two distinct nonzero vectors in the one-dimensional kernel of beta(-,b).

For x in T put P_x(y)=p_i(x), Q_x(b)=q_j(x) with these labels. They satisfy
    beta(P_x y,b)=beta(y,Q_x b).
Nondegeneracy of beta in each argument implies P_x and Q_x are linear (apply the identity to a sum in one argument and use bilinearity in the other). The map x->P_x is linear and injective; for x!=0 both P_x,Q_x are invertible, and P_(x_0)=I.

Consider the full adjoint algebra A of linear P:Y->Y for which some linear Q:X->X obeys the displayed adjoint identity. Q is unique, and the assignment P->Q reverses multiplication. A is a unital binary algebra. Every nonzero P has nonzero Q by nondegeneracy. If P were singular, a nonzero y in its kernel would give im Q contained in the one-dimensional kernel of beta(y,-), so rank Q<=1. Since n>=3, Q is singular, and applying the same argument to Q gives rank P<=1. Thus ker P has dimension at least n-1>=2. Two distinct nonzero y in ker P have different one-dimensional kernels of beta(y,-), forcing im Q=0, a contradiction. Every nonzero member of A is consequently invertible, with inverse in A by finiteness. Wedderburn's little theorem identifies A with a field K=GF(2^m). Its faithful action makes Y a vector space over K, so m divides n. It contains the (n-1)-dimensional subspace of P_x, whence m>=n-1. Since n>=3, m=n. Both X and Y are one-dimensional K-modules, using the adjoint action on X (the opposite multiplication agrees because K is commutative).

Identify X,Y with K by choosing nonzero module generators. The adjoint identity then says beta(y,b)=pi(yb) for a surjective binary linear pi:K->D with one-dimensional kernel F2 delta (delta!=0). The x->P_x image of T is a binary hyperplane T' in K and P_x,Q_x are multiplication by the same scalar x. Thus the original arrangement is exactly
    A_s={(x,b,sx,pi(sb)): x in T', b in K},
    B_t={(x,tx,c,pi(tc)): x in T', c in K}.
Choose alpha!=0 with alpha T'=ker Tr_(K/F2) (trace pairing nondegenerate). Change x to alpha x, b to rho b, c to sigma c, with rho sigma=alpha/delta, and identify D with K/F2 by pi(z)->[z/delta]. Relabel s to sigma s/alpha, t to rho t/alpha. The formula becomes exactly the construction of §4. Therefore **there is only one possible binary odd minimum-mass agreement component for each h>=5, up to binary linear equivalence and interchange of colors.** This is a classification of the component, not of its surrounding fractional completion. The a=1 case of §2 is deliberately not included in the uniqueness assertion.

## 7. Exact full fractional-spread completions at h=3 and h=5

The arrangement of §4 is not merely locally consistent: for n=2,3 (h=3,5) it occurs as an actual agreement component of a full fractional spread. The following finite certificate needs no optimizer. It gives one saturated member, not the three distinguished weight-one members required by a matching high-restriction profile.

Use the coordinates of §4, the central member C={(0,b,b,[d]): b,d in K} of weight 1, and all U_s,W_t of weight 1/2. For every scalar lambda in K minus {0,1}, choose a seed h-space
    B={(x,b,lambda*b+C(x),G(b)+D(x)): x in T,b in K},
and take its orbit under the Q^2 linear shears
    (x,b,c,[d]) -> (x,b+t*x,c+s*x,[d+s*b+t*c+st*x]), s,t in K.
Give each distinct orbit member weight 1/L. Every chosen orbit has L^2 distinct members. The seed data below encode field elements in polynomial basis, [d] by dropping the coefficient of 1, G columns in the standard binary field basis, and C,D jointly by CD=L*C+D (T basis as shown).

* n=2, polynomial X^2+X+1, T basis (1): (lambda,G,CD)=(2,(0,0),(7)), (3,(0,0),(5)).
* n=3, polynomial X^3+X+1, T basis (2,4): (3,(3,0,3),(19,26)), (4,(1,3,2),(7,2)), (6,(1,0,1),(19,2)), (7,(3,1,1),(9,7)), (2,(0,3,3),(21,3)), (5,(2,3,0),(6,29)).

The [exact independent-of-optimization checker](../sims/binary-odd-full-cover-agent23.py) constructs every orbit and verifies all integer weighted point counts over denominator L. It checks every space has R points, all are distinct, the total mass is R+1, and no added space intersects the original support. Results:
    h=3: 17 spaces total, 16 weights 1/2 and one weight 1; boundary component mass 4, support 8.
    h=5: 113 spaces total, 96 weights 1/4, 16 weights 1/2 and one weight 1; boundary component mass 8, support 16.
Thus Agent 13's general fractional-spread mass bound is attained in these two odd dimensions. The local classification at h>=5 is independent of those finite certificates. Extension to three saturated members and ultimately the actual matching lifts remain open. No original-solution count increment.
