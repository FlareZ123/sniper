# Conic repair of both elation spokes; subcubic bipartite minimality

Agent52, 5 December 2026. A strengthening of [the general private-edge and degree-two spoke repair theorem](elation-edge-repair-agent52.md), for Lu Q7.1. Author proof, independent review and external priority pending.

## Statement

Let K be the algebraic closure of F_2 and E(K) the elation graph with two copies of K x (K/{0,1}); incidence is y+t+xs in {0,1}. Use H(L), a, v_i, A_i, T_ij and W_ij as in the preceding manuscript.

**Conic repair lemma.** Let L be a finite simple bipartite link and i one of its vertices. Suppose L-i has a realization by distinct projective points and distinct projective lines in PG(2,K), with the neighbors of i on the point side (dualize if necessary). Only specified incidences are required. Suppose these neighbors lie on a nonsingular conic C whose nucleus N is off every represented line, off every represented point, and off the line joining any two distinct represented points. Then BOTH H(L)-aA_i and H(L)-v_iA_i embed in E(K).

**Corollary 1.** If L is inclusion-minimal nonrealizable as a determinant-one link over K and is bipartite, then each of its spokes at any vertex of degree at most three is repairable.

**Corollary 2.** Every such L of maximum degree at most three gives a genuinely inclusion-minimal forbidden H(L) in an infinite family E_(2^(mr)), r>=1, for some positive integer m depending on L. In particular no per-edge finite search is needed for these links. More generally, for bipartite inclusion-minimal links only degree-at-least-four spokes remain to be checked, and the conic lemma also handles higher degrees when its hypothesis holds.

The family-specific statement does not assert universal affirmative forcing for proper subgraphs in arbitrary positively curved graphs.

## 1. Generic projective coordinates compatible with the conic

A nonsingular conic in characteristic two has a nucleus: its polar bilinear form has one-dimensional radical, represented by N; N is off C, and each tangent passes through N. To see the properties needed here directly, take a nonzero vector V representing a point of C and a second independent isotropic vector U on C with nonzero polar pairing with V. In the basis V,U,N the quadratic form, after rescaling coordinates, has equation XY+Z^2=0, with V=(1,0,0), N=(0,0,1). The other conic points have representatives U(t)=(t^2,1,t); a line through N has equation alpha X+beta Y=0, hence meets the conic in a single double point. These statements also follow by solving the quadratic after choosing V and using the nondegenerate two-dimensional polar quotient.

Write P for any represented point of L-i and ell for any represented line. First choose V generically on C so that:
- V lies off all represented lines, all lines NP and all lines PP' for distinct represented points.
- V is not any represented point, intersection of two represented lines, or intersection NP with a represented line (the latter exists uniquely since N is off all represented lines).
- For distinct represented lines ell,ell', the scalars ell(V)/ell(N) and ell'(V)/ell'(N) differ.

The last condition excludes the intersection of C with the line given by the nonzero linear form ell/ell(N)+ell'/ell'(N). All exclusions are finite, since a nonsingular conic is not contained in any line. Fix V. In the above conic parametrization, choose U(t) with t initially transcendental. The affine chart has infinity line VU(t) and origin N. Write each represented point in the homogeneous basis U(t),V,N, and divide its first two coordinates by the third; call the resulting vector u_P=(r_P,b_P). For a represented line set u_ell=(r_ell,b_ell)=(ell(V)/ell(N),ell(U(t))/ell(N)). In characteristic two each prescribed incidence becomes det(u_P,u_ell)=1. Nonzero pairwise nonproportional directions hold generically: point-point collisions would put N on PP'; line-line direction collisions would put ell intersect ell' on the infinity line; mixed collisions would put NP intersect ell on that line. By choice of V, the latter finitely many points are avoided by generic t. Every r,b is nonzero generically.

In coordinates where C is XY+Z^2=0 and V,N are as above, Cramer's rule gives
```
r_P=det(P,V,N)/det(U(t),V,P)=P_Y/(P_Z+t*P_Y),
b_P=det(U(t),P,N)/det(U(t),V,P)=(t^2*P_Y+P_X)/(P_Z+t*P_Y).
```
Thus every r_P has one finite simple pole, at t=P_Z/P_Y, and the poles for distinct P differ (V off PP'). Every r_ell is a nonzero constant in t, with distinct r_ell for distinct lines by our V choice. Every r_P/b_P has a finite double pole, because P_Y!=0 and r_P/b_P=P_Y/(t^2*P_Y+P_X).

It follows that distinct old link edges have distinct products r_P*r_ell, by their point's pole, or by distinct line constants if the point is shared. Also every r_P/b_P differs as a rational function from every such product, by the double-pole versus simple-pole order. The r_P are mutually distinct; so are the r_ell. Specialize t in K avoiding all finitely many relevant equalities, zeros and poles. In these coordinates the conic equation in the basis U,V,N has no linear terms in the affine chart: since N is the radical and U,V lie on C, it is r*b=K_0 for some K_0!=0. In particular r_j*b_j=K_0 for all neighbors j of i.

## 2. Bipartition scaling and an injective old lift

Now take c transcendental over K and scale every point-side u_P by c and every line-side u_ell by c^-1. This preserves determinants on all old edges, preserves directions, and gives r_j*b_j=D=c^2*K_0 for every neighbor of i. Below r,b denote the scaled coordinates; let s_j=b_j/r_j. All s_j are nonzero and distinct.

Lift H(L-i) by the usual formulas
```
a=(0,[0]), A_j=(b_j/r_j,[0]), v_j=(r_j^2,[r_j*b_j]),
T_jk=(r_j*r_k,[r_k*b_j]),
W_jk=((b_j+b_k)/(r_j+r_k),[r_j/(r_j+r_k)]).
```
This time no generic shear is needed. Old point first coordinates are all distinct and nonzero: the point-side and line-side singleton coordinates have respective c-degrees +2 and -2, while triple coordinates have degree 0; within each category the inequalities were ensured in Section 1. Old anchor blocks have distinct directions; all old edge blocks have intercept cosets nonzero since both endpoint r's are nonzero, and denominators r_P+r_ell are nonzero as rational functions. Distinct edge blocks have distinct slopes generically in c: the determinant of their two endpoint-sum vectors is a Laurent polynomial whose c^2 coefficient is det(u_P,u_P') on the raw point-side vectors and whose c^-2 coefficient is det(u_ell,u_ell') on the raw line-side vectors. At least one of these coefficients is nonzero for distinct edges. This proves an injective old lift in K(c) using only the conic-compatible chart and bipartition scaling.

## 3. Delete the singleton spoke

Set
```
y=D/(1+D),  A_i=(0,[0]),  v_i=(0,[y]),
T_ij=(r_j/b_j,[0]),  W_ij=(b_j^2/(1+D),[y]).
```
All required incidences are direct. The anchor is incident to A_i; v_i is not because y differs from 0,1. The triple has slope-incidence product 1 with A_j, and product D/(1+D)=y with W_ij; it is incident to A_i as well. v_i is incident to W_ij. Finally v_j has second coordinate [D], and the incidence expression with W_ij is D+y+D^2/(1+D)=0.

For injectivity, the new singleton has anchor first coordinate but a distinct coset. All new triples have distinct nonzero first coordinates r_j/b_j, independent of c; they differ from all old singleton first coordinates by c-degree and from all old triple first coordinates by the inequalities established in Section 1. The new anchor block has slope zero, not an old anchor direction. New W_ij slopes equal c^2 times the raw b_j^2 divided by 1+c^2*K_0; they are mutually distinct since r_j*b_j=D and directions are distinct. Their slopes are nonzero, nonconstant and hence different from old anchor slopes. They also differ from every old W_Pell slope: as rational functions of z=c^2 the new slopes vanish at z=0, whereas the old slope (z*b_P^raw+b_ell^raw)/(z*r_P^raw+r_ell^raw) at z=0 equals the nonzero raw b_ell/r_ell. This also shows that old edge blocks have nonzero slope generically. Thus all necessary noncollisions hold as rational functions.

Avoid finitely many bad values when specializing c in K. The resulting finite embedding repairs the singleton spoke.

## 4. Delete the anchor spoke

Keep the same old lift but let h satisfy
```
h^2+D*h+1=0,  y=h+1.
```
This polynomial is irreducible over K(c): a rational root belongs to K[c] by monicity and integral closedness; then h*(h+D)=1 forces h to be a nonzero constant, impossible because D=c^2*K_0 is nonconstant. Consequently y is outside K(c), and in particular differs from 0,1.

Set
```
A_i=(0,[y]), v_i=(0,[y]),
T_ij=(y*r_j/b_j,[y]), W_ij=(s_j/y,[y]).
```
The anchor is not incident to A_i; v_i is incident to A_i and W_ij. The triple is incident to A_i, A_j and W_ij by products 0, y and 1, respectively (with the stated intercepts). For v_j--W_ij the incidence expression is D+y+D/y. The relation h^2+D*h+1=0 is exactly y^2+D*y+D=0, so that expression vanishes. All remaining edges are present.

The new singleton has the anchor's first coordinate but a distinct coset. The new triples have first coordinates y*r_j/b_j outside K(c), whereas every old point first coordinate lies in K(c); they are mutually distinct since the neighbor directions differ. The slopes s_j/y of new W_ij are outside K(c) and mutually distinct; all old block slopes lie in K(c). New A_i has zero slope and intercept [y]; this is fresh, since old intercept representatives lie in K(c) and y is outside it. Thus the embedding is injective over the quadratic extension.

For specialization, clear all rational denominators in the finitely many required inequalities, including coset inequalities (avoid differences 0 and 1). Every resulting nonvanishing polynomial in h is relatively prime to h^2+D*h+1 over K(c), by the proved nonidentities. Their resultants are nonzero rational functions in c. Choose c in K avoiding their finitely many zeros and poles, and choose a root h of the specialized monic polynomial in K. This preserves all inequalities and the embedding. The conic repair lemma is proved.

## 5. Degree three, and passage to full minimality

Suppose L is bipartite and inclusion-minimal nonrealizable as a determinant-one link over K. Equivalently, it lacks a projective incidence realization, as in the earlier elation criterion. For any degree-three vertex i, use a projective realization of L-ij for one incident edge ij, choosing the neighbors of i on the point side. The two retained neighbor incidences determine the line representing i; its third neighbor j cannot lie on this line, as otherwise this would be a realization of L. Thus the three distinct neighbors of i are noncollinear in the restricted realization of L-i.

Choose their homogeneous representatives to be the three standard coordinate vectors. The conics
```
alpha*X*Y+beta*X*Z+gamma*Y*Z=0
```
with all three coefficients nonzero are nonsingular: the only possible singular point is the radical (gamma,beta,alpha), where the quadratic evaluates to alpha*beta*gamma!=0. Their nuclei exhaust the projective points with three nonzero coordinates. Hence a nucleus can be chosen off every represented line, every represented point and every pairwise point join. Apply the conic repair lemma. Degrees zero, one and two are covered by the preceding general repair theorem. This proves Corollary 1.

Each private edge is repairable by that theorem and link-minimality. When maximum degree is at most three, every edge deletion of H(L) therefore embeds over K. Every finite embedding over K uses finitely many algebraic coordinates over F_2 and so lies in some finite extension. There are finitely many edge deletions; choose a common extension F_(2^m) containing all their embeddings. They persist over F_(2^(mr)) for every positive integer r; the full H(L) is excluded for all q by the necessity of the determinant criterion. Since H(L) has no isolates, every proper subgraph is covered by an edge deletion. Corollary 2 follows.

## Scope

This removes the degree-three gap for *all bipartite* link-minimal obstructions, and gives a higher-degree conic criterion without requiring any computation. The remaining general cases are degree >=4 spokes (and degree >=3 spokes in nonbipartite links); a conic through four or more specified points need not have an admissible nucleus or even exist nonsingularly. This proof neither assumes nor establishes the full Lu Q7.1 classification. No new original-solution count.
