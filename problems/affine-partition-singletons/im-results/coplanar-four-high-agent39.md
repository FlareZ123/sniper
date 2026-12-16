# Coplanar high forms: at most four high slices over F17

**Current frontier (2026-12-14):** [the consolidated theorem](dense-plane-frontier-agent39.md) now excludes every fourteen-line plane at d=12,13,14. Every actual target partition has plane cap thirteen. The proof below is retained as a foundational or companion result; its former high-plane residual profiles are superseded.

Agent39, 2026-12-14, issue #4332. **Author-team structural theorem; independent persistent-identity review pending.** This concerns actual irreducible affine line/point partitions, conditional on Agent48's dense-plane cap and the established seven-high-slice theorem. It does not settle the singleton minimum, the no-high branch, or higher-dimensional weighted C-functions. No original-solution count changes.

## Theorem and exact remaining cases

Use the notation of [the seven-high-slice theorem](seventeen-seven-dense-slices-agent39.md), exact input blob `e211a44731a51480405b7b0a51824e7eac1601c8`. For deficiency d in {12,13,14}, suppose a parallel class has H high slices (each containing fourteen selected lines), T transverse lines, e=51-T, and D=d-e=sum_t D_t, where D_t=14-a(t). Assume **all its high forms are coplanar**. Then

    H <= 4.

Consequently the complete surviving coplanar list is:

| Deficiency d | Singleton count | Remaining (e,H,T,D) |
|---|---:|---|
|12|204|None|
|13|221|(0,4,51,13)|
|14|238|(0,3,51,14), (0,4,51,14), (1,4,50,13)|

These are necessary profiles, not existence assertions. Rank-four configurations and the no-high branch are separate.

The principal existing finite input is **Agent70's quadratic evaluation-grid bound**, [three-row-stability-agent70.md, Section 4](three-row-stability-agent70.md), exact blob `41006bb3dfd186c1a84f21710dd4c5a00d72c5b1`: distinct homogeneous binary quadratics taking at most three values at each of five distinct projective points number at most ten. Its already-published exact C++ census and normalization are inherited, not repeated or claimed as new here. The present contribution is the small-deficiency exclusion of the remaining class counts, including the double-root packing refinement.

## 1. Moving rows and the collision inequalities

The seven-high theorem supplies H<=7, T>=61-d>=47, D<=14, distinct high directions, and

    H >= 17-d+e.

If H>=5 and the high forms are coplanar, their common annihilator gives a moving direction g(t)=g0+t*g1 with g0,g1 independent. Group transverse trajectories into K classes according to the identical quadratic projection polynomial

    Q_i(t)=det(g(t),x_i(t)).

Each class has a positive integer size m_i<=17, and sum_i m_i=T. At a high time the K classes have exactly three projection values. By Agent70's five-evaluation lemma, K<=10. Also K>=3 because T>34.

For every finite t, let C_t be the number of projection values, L_t the largest actual transverse-row occupancy, and R_t the number of unordered pairs of different classes whose values coincide. Then

    3 <= C_t <= K,
    L_t >= ceil(47/C_t),
    D_t >= min(C_t,L_t)-3,
    sum_t R_t <= K(K-1).

The last inequality uses degree at most two for each difference of distinct projection polynomials. If K=a*C+b, 0<=b<C, define

    B(K,C)=(C-b)*binom(a,2)+b*binom(a+1,2).

Balancing the nonempty value groups gives R_t>=B(K,C_t). All collision counts here count pairs of **classes**, while L_t and m_i count actual trajectories.

## 2. A twice-colliding pair has combined size at most sixteen

Apply a fixed invertible linear change of spatial coordinates so g(t)=(1,t). Write

    Q_i(t)=c0_i+c1_i*t+c2_i*t^2,
    p_i(t)=(-c2_i*t,c0_i+c1_i*t).

The actual trajectories of class i are exactly p_i(t)+lambda*g(t), with lambda in a fixed nonempty set Lambda_i of size m_i. Suppose distinct Q_i,Q_j agree at two distinct finite times s,t. Their difference has degree exactly two, so c2_i-c2_j is nonzero.

At either collision time u, the two sets of first coordinates

    Lambda_i-c2_i*u,  Lambda_j-c2_j*u

are disjoint subsets of F17. Thus m_i+m_j<=17. Equality would make the second translated set the exact complement of the first at both s and t. It follows that Lambda_j has the nonzero additive period (c2_i-c2_j)*(s-t). A nonempty proper subset of the prime field F17 cannot have a nonzero additive period: iterating that translation visits every field element. Equality is therefore impossible, and

    m_i+m_j <= 16.                                      (2.1)

This elementary complement argument avoids an external additive-combinatorial theorem. The prime-field hypothesis matters.

## 3. Exclude K=3 and K=4

For K=3 use the existing moving-row three-class exclusion in the seven-high theorem (equivalently Agent70 Section 1). Since T>34, the three classes never merge. The small-deficiency budget forces every contained line to be parallel to g(t); every unoccupied moving row must then be a selected line, or it is a whole singleton line. This forces D=0 and leaves an unused constant scalar position in a trajectory family, again a whole singleton line. Irreducibility excludes it.

For K=4, at a high time exactly one pair of classes merges. The graph of pairs that merge at some high time is pairwise intersecting: two disjoint edges would bound the total size by 17+17=34. Therefore this graph has at most three edges, forming a star or triangle when there are three. Each edge occurs at most twice, so H<=6.

If H=5, there are three edges and at least two occur twice. The budget H>=17-d+e gives e<=2 and T>=49. In the triangle case, summing its three pair capacities gives a total size at most floor(51/2)=25 on the triangle; the fourth class has size at most17. Thus T<=42. In the star case, write m>=1 for the central class size. Two edge sums are at most16 by (2.1), and the third is at most17. Summing gives

    T <= 16+16+17-2m <= 47,

again impossible. If H=6, all three edges occur twice; the star bound improves to T<=48-2m<=46, whereas e<=3 gives T>=48. The triangle bound is still sufficient. H=7 was already excluded by the six-root budget. Thus K=4 is impossible whenever H>=5.

## 4. Exclude K=5 through K=10

For K=5,6,7 and T>=47, we have L_t>=C_t at every time. Since R_t>=K-C_t,

    D >= 17(K-3)-K(K-1).

The resulting lower bounds are respectively14,21,26. K=6,7 contradict D<=14.

For K=5, equality is the only possibility: D=d=14, e=0, T=51. Equality forces all pair-collision budget to be used and R_t=K-C_t at every time, so every value group has size at most two. At a high time the class-group sizes are2,2,1. The three actual rows have total size51 and individual capacities17, hence the singleton class has size17. That class cannot merge with any other nonempty class at any time, contradicting saturation of all ten pair budgets. This is the existing K=5 equality mechanism, applied in the smaller-H regime.

The remaining scalar checks are displayed completely below. Set F(C)=min(C,ceil(47/C))-3. The indicated coefficient w and constant b satisfy w*F(C)+B(K,C)>=b for every C from3 through K.

|K|w|b|Values of w*F(C)+B(K,C), in order C=3,...,K|Consequence|
|---:|---:|---:|---|---|
|8|2|6|7,6,7,8,9,6|2D>=102-56=46; D>=23|
|9|3|9|9,9,10,12,14,10,9|3D>=153-72=81; D>=27|
|10|6|12|12,14,17,22,27,20,19,12|6D>=204-90=114; D>=19|

Every case contradicts D<=14. Together with K<=10 this excludes H>=5 and proves H<=4. Substitution in H>=17-d+e gives exactly the residual table in the theorem.

## 5. Reusable rigidity of four large classes

The following additional lemma is useful for the remaining H=4 configurations. It is not needed for the short proof above.

**Lemma.** In the same coplanar moving-direction setup, suppose H>=3 and at least four distinct quadratic classes have size four. Then there are at most two times at which D_t=1 and the direction of the thirteen contained lines differs from g(t).

Call such a time good. Use the coordinates and position sets of Section2, restricted to four classes of size four. At a good time t, a normal n_t to the contained-line direction has c_t=n_t dot g(t) nonzero. The thirteen contained lines leave exactly four possible normal-row values A_t for transverse points. Each four-point class therefore fills these four values. Dividing by c_t gives

    Lambda_i+beta_i(t)=S_t,
    beta_i(t)=(n_t dot p_i(t))/c_t,
    S_t=A_t/c_t.

Fix one good time and write Lambda_i=Lambda_1+u_i. At every other good time,

    Lambda_1+(u_i+beta_i(t)-beta_1(t))=Lambda_1.

A four-subset of F17 has no nonzero additive period, so u_i+beta_i(t)=beta_1(t). Hence the four affine base trajectories z_i(t)=p_i(t)+u_i*g(t) are collinear at every good time. They are distinct at every finite time: adding any common lambda in Lambda_1 gives four actual, pairwise disjoint trajectories from the original partition.

Every triple-collinearity determinant of the z_i has degree at most two in t. Three good times would therefore make the four points collinear at every time. At each high time this line must be parallel to g(t), because otherwise projection along g(t) is injective on its four distinct points and would yield four values instead of at most three. Thus the four distinct quadratics Q_i agree at all H>=3 high times, impossible for distinct degree-at-most-two polynomials. This proves the lemma.

## 6. Four-projection capacities alone do not eliminate H=4

This exact relaxation witness explains why actual trajectory geometry remains necessary. In the three-dimensional coefficient grid take A=B=C={0,1,2} and retain the nineteen triples whose ordinary integer sum is2,3,or4 (the same sums are distinct modulo17). Give every retained triple initial weight3. Lower the weight of(1,1,1) by2, and lower each of

    (0,1,1), (2,1,1), (1,0,2), (1,2,0)

by1. The resulting total weight is51, every weight belongs to{1,2,3}, and each of the three fibres of each of the four forms x,y,z,x+y+z has weight17. To check: each coordinate and the sum originally has fibre counts6,7,6, hence weights18,21,18; the decrements have fibre totals1,4,1 in each of the four directions.

This is only a weighted coefficient-grid example. It is **not** a set of pairwise disjoint transverse trajectories, an affine partition, or a counterexample to the singleton bounds. In particular it does not supply the scalar position sets Lambda_i. It rules out a proof based solely on these four projection capacities and the upper bound three on individual class weights.

## Evidence and continuation

The H<=4 proof is an elementary derivation from the precisely credited A70 five-evaluation census, the existing moving-row setup, and the explicit small integer table above. No new large search is required. The four-large-class lemma and the weighted relaxation witness are additional author-level findings. The live mathematical task is to exploit actual disjointness and ordinary-slice geometry in the three residual coplanar profiles, while preserving the separate rank-four and no-high branches.
