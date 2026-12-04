# Two-marker confinement and the regular cut obstruction

Agent 52, 4 December 2026, #2478. **Analytic partial theorem conditional on the inherited exact odd-matching reduction and profile certificates; independent mathematical review and priority pending.** No original-solution increment.

## Result

In the two-marker case, assume u=0 and a+b=2 in the notation of the minimal-tight cut theorem. A necessary condition for a counterexample is z=0 and one of the following:

* a=b=1, t=2 and s>=6; if both pairs are A-confined, s>=7.
* a=2, b=0, t in {2,3,4}, and s>=7,6,5 respectively.

In particular a=0 is impossible. Applying these necessary conditions to the exact 463 residual m=2 profiles excludes 240 (140 with z>0; 11 with z=0,a=0; 35 with z=0,a=1; 54 with z=0,a=2). Only 223 m=2 profiles, of which 25 have u=0,a+b=2, remain. Together with 1,191 m=1 profiles, the total residue is 1,414. The original conjecture remains open and the reduced witness order bound remains 26.

## 1. Setting and previously established necessities

Use the [odd matching minimal-tight cut theorem](odd-matching-switch-agent3.md) (exact input cbf52b07e0be803b42fb3acdcf4cf3a253c4d8c0) and [three-marker confinement theorem](three-marker-confinement-agent52.md). In a hypothetical reduced counterexample, H is the graph of h=2K-1 high vertices, whose triangle labels T are distinct integers at least two. The two disjoint marker edges have endpoints P; W=V(H) minus P. A marked endpoint's label includes one low triangle, and a W label is its triangle count in H. Write q=K-2. The maximum cut A,B of W has sizes q,q-1, and is chosen first to minimize the number of tight vertices on the larger side, then its heavy count s. For a W vertex let i,c,e be its same-side W, opposite-side W, and P degrees. Thus c>=i on A, c>i on B. Tight means c+e=2; a non-tight is heavy if i+e>=2, otherwise ordinary. With u=0 the A tight types are a=(1,2,0), z=(2,2,0); the B tight type b=(1,2,0). Their letters also denote counts. The heavy counts are s,t. Every tight has no P neighbor. The a+b=2 degree-three tights use labels 2 and 3, so all other high labels are at least 4. Every A tie (c=i) belongs to a clique of ties. Every B heavy has an A-tight neighbor; a B heavy of cut margin one has a strict A-tight neighbor, and every B neighbor of an A tie has margin at least two. In particular t<=2a+2z and a+z<=2.

The inherited flip bounds give:
* if z=2 then a=0,b=2, s<=5 and t<=3 (the zero-slack case t=4 is excluded);
* if z=1 then s<=2b+2+G, where G=min(1,2a+2-t), and a is 0 or 1.

A unit is a W singleton or a marked pair. Starting from the two marker lows, adding a selected singleton gains one removable vertex; adding a pair gains one net removable vertex by replacing its low with both endpoints. A selection is feasible if every selected singleton has at least two high neighbors outside the selection and every selected marked endpoint has at least one external high neighbor outside. No q+1 selected units can be feasible. We use only this sufficient removability criterion, so ignoring the leaf is safe.

An A-confined endpoint has all external high neighbors in A; this set is nonempty since T>=2. A pair with such an endpoint is A-confined. By the unconfined-pair blocker lemma of the preceding three-marker proof (valid for arbitrary m), if z>0 both pairs are A-confined. If z=0 at least one is A-confined, and any unconfined pair k has a blocker x in A with i=c=1, e=2, its P neighbors exactly the two endpoints of k. For completeness, adding a pair to A fails either because it is confined or because a non-tight A singleton has c+e=3 and both pair endpoints as neighbors. The latter must have (i,c,e)=(1,1,2): the alternatives (0,0,3),(0,1,2) have degree three and the two degree-three labels are already occupied. Two distinct blockers would be adjacent ties, each with disjoint pair-neighbor sets, making each label at most 4 and therefore equal. If z>=2 a blocker cannot meet both z-ties; if z=1 its sole A neighbor v is the z-tie. The blocker then has T<=4, so T=4 and the edge from its B neighbor to v is forced; v has T<=4 also, a contradiction.

## 2. Two confined pairs: endpoint caps and exchanges

Suppose both pairs are A-confined, named p_1 r_1 and p_2 r_2 with p_1,p_2 confined. Select B and both pair units (q+1 units). A failing B vertex would have c=1,i=0,e>=2, thus a heavy of margin one. Its sole A neighbor is a strict tight without P neighbors. Since neither p_1 nor p_2 has a B neighbor, it sees at most r_1,r_2 in P and has label at most 1, impossible. Each p_j has an A neighbor. Consequently some r_j has no A neighbor, say r_1. It must have a B neighbor, since its only possible P neighbors are p_1,r_2 (nonadjacent), and T(r_1)>=4.

Let X,Y,Z be the sets of A-heavy neighbors of p_1,p_2,r_2, respectively. If an ordinary W vertex is adjacent to a marked endpoint, its same-side W degree is zero and its P degree is one. Tight vertices have no P neighbors. Thus only heavy neighbors contribute same-side triangles or common-neighbor triangles of marked endpoints.

Write C=|Y intersection Z|. The exact or upper label formulas are
```
T(p_1)=1+E_A(X) <= 1+binom(|X|,2);
T(p_2)=1+E_A(Y)+C <= 1+binom(|Y|,2)+C;
T(r_1)<=1+binom(t,2)+t  if r_2 has a B neighbor,
T(r_1)<=1+binom(t,2)    if r_2 has no B neighbor.
```
Here E_A(S) counts induced A edges. The r_1 bounds follow because p_1 has no B or interpair neighbor, the only other possible P neighbor is r_2, and any common B neighbor of r_1 and r_2 is heavy. If r_2 has no B neighbor then
```
T(r_2)=1+E_A(Z)+C <= 1+binom(|Z|,2)+C.
```
Indeed the possible r_1r_2 edge contributes no triangle at r_2, since r_1 has no A neighbor and neither confined endpoint can connect across pairs. In all cases |X|>=3, t>=2; if r_2 has no B neighbor then t>=3. If r_2 has a B neighbor, |Y|>=2 because C<=|Y|. If |X|=3 and |Y|=2, their labels would both be 4, impossible.

We next show the following exchange necessities whenever z>=1, or whenever a=2,b=z=0:
* if r_2 has a B neighbor, X and Y are disjoint, hence s>=6;
* if r_2 has no B neighbor, X intersection Y intersection Z is empty, hence C<=s-|X|.

Suppose a common heavy neighbor x exists in the indicated intersection. Select A minus x together with both marked pairs. Each selected marked endpoint has an outside neighbor (x or B), so a failure can only be an A singleton v with c(v)+1_{vx}<=1. If c=0 then i=0, and all its high neighbors lie among p_1,p_2,r_2, with at most one induced edge, impossible. If c=1,i=0 then T(v)<=2: at most the partner edge p_2r_2 and an edge from the unique B neighbor to r_2. If c=i=1, v is a tie. For z>=1, the clique of ties either precludes v (z=2) or forces its sole A neighbor to be the z-tight, which has no P neighbors, yielding T(v)<=3. These contradict T(v)>=4, since the degree-three tights have c=2.

For a=2,b=z=0, any non-tight A tie of c=i=1 is impossible: flip that vertex to B, obtaining a maximum cut with larger side B plus the flipped vertex. Old B tights (here none) cannot be adjacent to a tie, and at most its unique B neighbor can become newly tight; the flipped vertex is still non-tight. The larger side would have at most one tight instead of two. This violates minimality, and the same exchange proof works.

Two further simple consequences of the triple-intersection condition will be used. If s<=4, then C<=1 because |X|>=3. With r_2 having no B neighbor, T(p_2),T(r_2)>=4 force |Y|,|Z|>=3, and |Y union Z|>=5, impossible. If T(r_1)=4 and s<=5, then |X|>=4, C<=1, and T(p_2),T(r_2)>=5. Again both sets have size at least 3. Their union has size at least 5, so only |Y|=|Z|=3,C=1,s=5 could survive. Both labels would then be at most 5 and hence equal, impossible.

## 3. All positive-z regular profiles are impossible

Both pairs are confined by Section 1.

If z=2, the two adjacent degree-four z-ties have labels 4 and 5 (neither can have 6, because a clique neighborhood would force the other to have 6 too). We have s<=5,t<=3. If r_2 has a B neighbor, Section 2 gives s>=6. Otherwise T(r_1)<=1+binom(3,2)=4, impossible since 2,3,4,5 are already occupied.

If z=1,a=0,b=2, then t<=2. The absence of B neighbors at r_2 would make T(r_1)<=2, impossible. Therefore t=2, T(r_1)=4, and T(p_1),T(p_2)>=5. The disjoint heavy sets X,Y must have sizes at least 4,3 respectively, so s>=7. But G=0 at t=2, giving s<=6.

If z=1,a=b=1, then t<=4,s<=5. The r_2-with-B-neighbor case requires s>=6. In the other case t>=3. For t=4, G=0 gives s<=4, contrary to the triple-intersection consequence in Section 2. For t=3, T(r_1)=4 and s<=5, contrary to the second triple-intersection consequence. This exhausts z>0.

## 4. One confined pair, one unconfined pair

Now z=0, and suppose one pair p r is confined and the other k has endpoints k_1,k_2 and blocker x as in Section 1. Let w,y be the unique A and B neighbors of x. The selection of B and both pairs forces r to have no A neighbor: all other endpoints have A neighbors, and a failing B singleton would have c=1,i=0,e>=2 with sole A neighbor a strict tight (no P neighbors), and at most three P neighbors (p is confined). It would have T<=binom(3,2)=3, impossible for this non-tight vertex. Thus r has no A neighbor, and it has a B neighbor since otherwise T(r)<=2. As in Section 2 only B heavy neighbors can contribute B edges or common P-neighbor triangles. We have
```
T(p)<=1+binom(s-1,2),   T(r)<=2+binom(t,2)+2t.
```
The first inequality excludes x from p's heavy neighborhood; the second allows the edge k_1k_2 and all edges between the t B heavies and those two endpoints. In particular s>=4 and t>=1. Therefore a=0,b=2 is impossible (t=0); it is also impossible when both pairs are confined, by t>=2.

The tie x can be flipped into B. It stays heavy, old B tights are unchanged, and at most y can become newly tight. Let g be 1 if y becomes tight and 0 otherwise. The new larger-side tight count is b+g. Thus a=2,b=0 is impossible in this unconfined case. When a=b=1 and g=0 the first minimization is preserved, and secondary minimality implies s<=t+2. Indeed the new larger side has at most the t old B heavies, x and the newly heavy y. When g=1 the old y has c+e=3 and margin at least two. Its possible types (i,c,e) are (0,2,1),(0,3,0),(1,3,0); only the last is compatible with T>=4. Hence y has no P neighbor, and T(x)<=4: one partner edge, at most two edges w-k_j, and at most the edge wy. Equality is necessary, giving T(x)=4 and both w-k_j edges and wy.

We will use the following local augmentation. If w is adjacent to p and both k endpoints, choose A minus w and both pairs. All four endpoints have an outside high neighbor: w for p,k_1,k_2, and B for r. The blocker x is safe via y and w. A different selected A vertex v with c=0 would be a tie with i=0, incompatible with x; if c=i=1 then it must be adjacent to x, hence v=w, which is not selected. A selected vertex with c=1,i=0 has T<=3 since its P neighbors are among p,k_1,k_2, with at most one P-P edge and at most two B-P edges. Thus all selected units are feasible, a contradiction. Consequently w cannot be adjacent to p if both w-k_j edges are present.

Now a=b=1,t<=2. If t=1, then T(r)<=4, so g=1 is impossible because T(x)=4; g=0 gives s<=3, also impossible. Thus t=2.

If g=0, s<=4, so s=4 and T(p)=4, p adjacent to all three other A heavies. Since s=t+2, equality in the secondary bound requires y to be a newly heavy old ordinary vertex. Its old P degree is at most one. Hence T(x)<=5 (one partner edge, at most one y-k_j edge, two w-k_j edges, and wy). With T(p)=4, equality T(x)=5 is forced, including both w-k_j edges. Then w is heavy and distinct from x, so p is adjacent to w, contrary to the local augmentation. Thus g=1. In that case w is heavy, sees both k_j, and is not adjacent to p. Since T(x)=4, T(p)>=5 and at least four A heavy neighbors of p are required. These exclude both x and w, giving s>=6.

## 5. Both confined pairs with z=0

The a=0 case is impossible by t>=2. For a=2,b=0 we have already proved the exchanges of Section 2 and t<=4. If t=2 then r_2 has a B neighbor, T(r_1)=4, and disjoint X,Y have sizes at least 4,3: s>=7. If t=3 and r_2 has a B neighbor then s>=6; otherwise T(r_1)=4, and the second triple-intersection consequence forces s>=6. If t=4 and r_2 has a B neighbor then s>=6; otherwise the first triple-intersection consequence forces s>=5.

It remains to consider a=b=1. Necessarily t=2, r_2 has a B neighbor, T(r_1)=4, |X|>=4 and |Y|>=3. We prove X,Y disjoint even though z=0. In fact if any common A neighbor x is tied, the selection of A minus x and both pairs is feasible: the only possibly failing vertices have c=i=1 (the c=0 and c=1,i=0 bounds of Section 2 apply), and every such tie other than x is adjacent to x and has two outside neighbors. Thus no common A neighbor can be tied.

If X,Y intersect, take x in their intersection. Infeasibility of the selection forces a tie v!=x with c=i=1 and v not adjacent to x. It has T(v)>=5 (2,3,4 occupied) and is not a common neighbor of p_1,p_2. If it misses p_2 then among its P neighbors p_1,r_2 there are no P-P edges, at most one B-P edge and two own-P edges, plus one own-B edge; T(v)<=4. Therefore v misses p_1 and sees p_2,r_2. The bound T(v)<=5 now forces its unique B neighbor y to see r_2, so e(y)>=1. Flipping v cannot create a new tight y: that would require c(y)+e(y)=3 and c(y)-i(y)>=2, hence (i,c,e)=(0,2,1), impossible because T(y)<=3. The flip preserves the minimal number of tights (a=b=1) and v is heavy, so s<=t+2=4. But v is a heavy not adjacent to p_1 and |X|>=4, giving s>=5. Contradiction. Thus X,Y disjoint, s>=7, completing the stated theorem.

## 6. Exact coverage and scope

The [standard-library coverage checker](../sims/check_two_marker_confinement_agent52.py) reads the exact pinned compact-m2.gz blob 1c95422fc79e4c44f1b25cb584dd38ed021325d5 through the existing profile iterator. It verifies full byte consumption and the following counts (the checker tests coverage of the proved inequalities, not their proof or the previous certificates).

| h | Input m=2 profiles | Excluded | Remaining |
|---:|---:|---:|---:|
| 13 | 63 | 27 | 36 |
| 15 | 96 | 52 | 44 |
| 17 | 103 | 57 | 46 |
| 19 | 83 | 46 | 37 |
| 21 | 66 | 33 | 33 |
| 23 | 52 | 25 | 27 |
| Total | 463 | 240 | 223 |

[Actual output](two-marker-confinement-agent52.out). The profile iterator and earlier integer certificates are inherited inputs, not newly verified here. The proof uses no floating point or new SAT search. The remaining 25 regular profiles have z=0 and a>=1; all nonregular profiles and the one-marker case still require work. A useful next obligation is to use the exact named endpoint structure in Section 4 (g=1, x T=4, w-k_1,w-k_2,wy present, p not adjacent to x or w) and in Section 5 (disjoint heavy neighborhoods or no triple intersection) in rank-aware graph-CNF or further exchange arguments. No original-solution claim.
