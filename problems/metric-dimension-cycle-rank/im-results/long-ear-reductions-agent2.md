# Nonshort-ear stretching and zero-cost two-proxy transport

Agent 2, 2026-12-14. Author-level partial theorems toward Bousquet--Deschamps--Parreau--Pelayo Question 4 (arXiv:2111.07845). The A93 nonshort-ear extension and A70 block-gluing are used only for the stated corollaries. No complete-original count change.

## Setup

Let H be finite connected simple, u,v distinct, D=d_H(u,v), and G_L be H plus an internally disjoint u-v path p_0=u,...,p_L=v of integer length L>=max(2,D). Write C=L+D. Old distances on H are unchanged. For r in H write A_r=d_H(u,r), B_r=d_H(v,r), Delta_r=B_r-A_r (so |Delta_r|<=D). For any old mark r and path position i,

    E_i(r)=min(i+A_r,L-i+B_r),
    d_G(p_i,r)=E_i(r),
    d_G(p_i,p_j)=min(|i-j|, C-|i-j|).

The latter is the metric of the two arcs of a circle, because an excursion into H uses a shortest u-v path of length D. A set is doubly resolving (DRS) if no distinct vertices have all landmark-distance differences equal. These formulas are also valid when i=0 or L.

## 1. Zero-cost transport of two endpoint marks

**Theorem 1.** Suppose S is a DRS of H containing u,v and at least one other mark, and L>=D+2. Set A=floor((L-D)/2). Choose integers 1<=a,b<=A with 2(a+b)>L-D. Then replacing u,v by p_a,p_(L-b) gives a DRS of G_L of exactly the old cardinality. In particular any prescribed peripheral vertex (depth i<=A or L-i<=A) can be included at no cost: take that positive depth on its side and the maximum A on the other side.

Proof. Let p=p_a, q=p_(L-b), R=S minus {u,v}, and F=L-a-b. Triangle inequalities give d(p,y)=a+d(u,y) and d(q,y)=b+d(v,y) for every y in H. Thus old pairs remain doubly resolved. Since F<D+a+b by the strict inequality, along the central interval a<=k<=L-b the two proxy coordinates are exactly k-a and L-b-k. Along the left interval 1<=i<a, every old mark r has coordinate i+A_r and p-coordinate a-i; the corresponding right facts follow by reflection. These formulas already exclude pairs within any one of the three intervals (central opposite proxy slopes; left or right opposite proxy/retained-mark slopes).

For an old y and a left vertex p_i, the difference at p is -i-d(u,y), whereas any retained r has difference at least i-d(u,y), strictly larger. Reflect for the right. For an old y and a central p_k, if differences at both proxies are a common delta, then

    delta=k-2a-d(u,y)=L-k-2b-d(v,y).

Any retained r has difference at least min(k-d(u,y),L-k-d(v,y)) = delta+min(2a,2b)>delta, contradiction.

For a left vertex p_i its p-minus-q coordinate is max(-F,a-b-D-2i)<=a-b-D; for a right vertex at distance j from v it is min(F,a-b+D+2j)>=a-b+D. Since D>=1 they differ. Compare a left p_i to central p_k. Equality of p-minus-q on the plateau -F forces k=a. The retained mark increases from i+A_r to a+A_r whereas p decreases from a-i to zero. Off that plateau let i0=(L-D-2b)/2, with i<i0; equality gives k+i=a+i0. The central-minus-left offset at p is then i0-a<0. But k>=a>i and

    L-D-k=(L-D)/2-a+b+i >= i,

so every retained mark has E_k(r)>=i+A_r=E_i(r), by B_r>=A_r-D. Contradiction. Reflect for right versus central. All pairs are excluded. The proof does not assume support or ordinary location of S beyond double resolution. The choice a prescribed and b=A satisfies the strict hypothesis since L-D=2A+epsilon with epsilon in {0,1}.

## 2. Symmetric stretching, allowing arbitrary ear markers and endpoint movement

**Theorem 2.** Suppose a DRS S of G_L is partitioned into a nonempty retained set R of old H vertices and a nonempty set K of ear positions in {0,...,L}. Endpoints in K are removed from R (endpoints not in K may remain in R). For any integer t>=1 form G_(L+2t). Retain R and move every marker of K from position k to k+t on the longer ear. The resulting set S' doubly resolves G_(L+2t), with no increase in cardinality. No condition on K's positions relative to the central band is needed, and |K|=1 is allowed.

Proof. Put C'=C+2t. Regard an internal new ear vertex at actual position x+t as a virtual integer x with -t<x<L+t. Its distance to retained r is t+E_x(r), using the same minimum formula even outside [0,L]. Its distance to a moved mark k is m(x,k)=min(|x-k|,C'-|x-k|). An old y has distance t+E_k(y) to that moved mark. Consequently old-old pairs retain all original differences. We prove that any common-offset collision involving an internal new ear vertex contradicts S being a DRS.

### 2.1 Two new interior points

Let x<y be their virtual positions, d=y-x>0, and suppose every landmark has difference delta (x minus y). At each retained r, the difference is E_x(r)-E_y(r), hence lies in [-d,d]. Write tau_r=(L+Delta_r)/2 in [0,L], the switch between the two exits.

**Interior offset -d<delta<d.** Then x<tau_r<y for every retained r, and all tau_r equal one value tau=(x+y-delta)/2; equivalently delta=x+y-L-Delta with |Delta|<=D. For any moved k<=x, a nonextreme circle difference requires x-k unwrapped and y-k wrapped (the other two possibilities give +/-d). Its difference x+y-C'-2k would force Delta=D+2t+2k>D. For k>=y reflection gives Delta<-D. Thus x<k<y. If either of the two distances wraps in this interval, the difference is one of +/- (C'-d): both cannot wrap because d<C'. The equality with delta=x+y-L-Delta would imply respectively y>=L+t or x<=-t, by |Delta|<=D. Both are excluded. Thus both distances are direct, and equality gives

    2k-x-y=delta=x+y-2tau, so k+tau=x+y.

All moved markers must have this same k; hence there is exactly one. Also tau is integral. If k!=tau, use the two original ear points at positions min(k,tau),max(k,tau). Their difference on every retained r is k-tau (their sum is k+tau and they bracket tau); at the moved mark k in the original graph it is also k-tau since |k-tau|<=C/2 by the bounds on tau. This contradicts S. If k=tau is internal, use original positions k-1,k+1, equal at every mark. If k=tau=0 (respectively L), then L=D and every retained r has Delta_r=-D (respectively +D). In the first case choose an old neighbor w of u on a shortest u-v path. The original p_1 and w have distance one to mark u and distance A_r-1 to every retained r: the equality A_r=D+B_r and the triangle inequality along the shortest u-v path imply d(r,w)=A_r-1. Thus they tie in S, contradiction. Reflect for k=tau=L. This completes the interior-offset case including one moved marker.

**Extreme offset delta=-d.** Every retained r has tau_r>=y, so y<=C/2<=L. Also d<=C'/2 by the circle triangle inequality. For k<=x, the circle difference -d requires both distances direct (y-k<=C'/2); they were direct in the original metric as well since y<=C/2 and k>=0. For x<=k<=y the difference -d requires k=x (both distances direct). For k>=y the difference -d requires both distances wrapped, k-y>=C'/2, including equality at the boundary. If x>=0 all these coordinates yield exactly the same difference in the original circle metric, and the original pair p_x,p_y contradicts S. If x<0, the first two options are impossible. Hence every moved k>=y+C'/2>C/2, in fact k>=C/2+1 since y+t>=1. This implies L-D>=2 and in the original graph d(p_1,k)=d(u,k)+1 for every moved k (both use the complementary arc), and d(p_1,r)=d(u,r)+1 for every retained r (left exit). The original u,p_1 then contradict S. Reflect the argument for delta=d. All new-new pairs are covered.

### 2.2 One new interior point and one old vertex

Let x be the virtual position, z the old vertex, U=d_H(u,z), V=d_H(v,z). Set h=min(x-U,L-x-V). If the common offset (new minus old) is delta, the retained coordinates give delta>=t+h by triangle inequalities. Therefore every moved k satisfies

    m(x,k)-E_k(z)>=2t+h.                                   (1)

Since m<=|x-k|, analyze the two possible sides of k. For k<=x the direct-distance difference is

    |x-k|-E_k(z)=max(x-2k-U, x-L-V).

The second term is strictly less than h+2t: it is <=x-U by U<=L+V, and is (L-x-V)+2(x-L)<(L-x-V)+2t. The first is <=x-U. Thus (1) requires h=L-x-V<x-U, the first term >=h+2t, and E_k(z)=k+U. For k>=x the reflected computation requires h=x-U<L-x-V and E_k(z)=L-k+V. All moved markers therefore lie on the same side of x. By reflection it suffices to treat the first side.

On this side the actual offset at k is

    delta=min(x-2k-U,C'-x-U)-t.                           (2)

If any k wraps, then delta=C'-x-U-t. For each other k equality in (2) forces it also to be on the wrapping plateau (allow the boundary). If x is in [0,L], in the original circle all these coordinates were wrapped as well, so the offset of p_x minus z at each original moved mark is C-x-U=delta-t. At retained marks it is also delta-t. Unless p_x=z this contradicts S. The only possible identity is x=L,z=v because wrapping implies x>0. If instead x is outside [0,L], the wrapping condition forces x>L. In either leftover situation every moved k satisfies

    k<=x-C'/2 <= (L-D)/2-1,

using x<=L+t-1. In particular L-D>=2; original p_(L-1) has every distance to S one more than v (right exit at retained r and complementary arc at moved k), again contradiction.

If no k wraps, (2) is affine and injective in k. Hence K={k}. Put x'=x-t. By (1), 2(x-k)>=L+U-V+2t>=2t, so x'>=k>=0; and x'<L. Directness in the stretched metric gives x'-k<=C/2. For every retained r the common offset gives

    E_x(r)-d(z,r)=delta-t=x-2k-U-2t.

The left exit x+A_r would give a difference >=x-U, too large; thus E_x(r)=L-x+B_r. Using d(z,r)<=U+A_r yields

    B_r-A_r<=B_r-d(z,r)+U=2x-2k-L-2t,
    tau_r<=(L+B_r-A_r)/2<=x-k-t<=x'.

Thus E_(x')(r)=E_x(r)+t, and its difference from d(z,r) is delta. At the original moved mark k its difference is x'-2k-U=delta too. The original pair p_(x'),z contradicts S unless x'=0,z=u (x'<L). In that exception k=0 and every tau_r<=0, hence L=D and all Delta_r=-D. The shortest-path neighbor w of u and original p_1 tie exactly as in Section 2.1, contradiction. This finishes all mixed pairs and Theorem 2.

## 3. Strong-block implications and precise residual

Write D-property for a 2-connected block B: every two distinct prescribed gates extend to a DRS of size at most c(B)+2. Consider a minimal-order counterexample B to this property. If a maximal degree-two thread P has length L>=D+2 where D is the alternative distance in H=B minus its interiors, then:

* If H is 2-connected and both gates are old, A93's arbitrary-DRS nonshort-ear theorem applied to H extends the prescribed pair by one marker. The budget increases by one exactly.
* Even if H is not 2-connected, it is a chain of blocks (including bridges) from u to v. Indeed any branch of its block-cut tree off the u-v chain would remain attached by a cut vertex in B; the added ear joins only u,v. If every smaller 2-connected block has the D-property, choose local DRSs containing their two chain boundary vertices, with <=c_i additional markers, and take u,v plus all nonboundary markers. Bridges need no extra marker. This is a DRS of H of size <=c(H)+2. For same-block pairs, u,v supply its two boundary coordinates with fixed additive constants, and its local marks supply the rest. For x in an earlier block and y in a later block, let e be the earlier block's exit on the chain. Then the difference (x minus y) at u is at most d(x,e)-d(e,y), by the triangle inequality and additivity from u to y through e; its difference at v is at least the same expression, by the reflected argument. If both equal the common offset delta, then delta=d(x,e)-d(e,y). For each internal local mark r of the earlier block the equality at r implies d(x,r)-d(e,r)=d(x,e), since y reaches r through e. The boundary entry coordinate is supplied by u with a fixed additive constant; the boundary exit coordinate at e has this difference automatically. Thus the local DRS forces x=e. Apply the reflected argument at the later block's entry f to force y=f. If e and f differ, their u- and v-distance differences have opposite nonzero signs by chain additivity; if equal, x=y. This proves the claimed chain DRS, including bridges (their endpoints doubly resolve the two-vertex block). If necessary add a third old mark within the c(H)+2 budget (if H is a path then B is a cycle, already handled; otherwise c(H)>=1).
* If at least one gate is a peripheral internal ear point (positive depth <=floor((L-D)/2) from its closer end), apply Theorem 1 to that chain DRS, taking this gate as one proxy, and append the other gate if needed. Cost <=c(H)+3=c(B)+2. Thus no minimal counterexample has such a gate.
* If exactly one gate is internal and strictly central (not peripheral), shorten P symmetrically by t=floor((L-D)/2), leaving length L0=D or D+1. The gate maps to an internal point of the shorter ear, so L0>=2 and the smaller graph remains simple and 2-connected. Choose its DRS with the mapped internal gate and the old gate; retain all old marks and stretch all internal marks by Theorem 2. Both partition sets are nonempty. The cyclomatic budget is unchanged, and the gates are preserved.
* If both gates are strictly central internal points, the same shortening works. If the smaller DRS contains an old mark, apply Theorem 2. If it contains only internal ear marks, the original H endpoint difference Delta_z must be injective on H (each normalized internal-marker code is a function only of Delta_z); hence {u,v} is a DRS of H. When c(H)>=2, A93 adds one marker giving psi(B)<=3<=c(B); append the gates. When c(H)<=1 the 2-connected B has cycle rank <=2 and falls under the prior cycle/theta partial-2-tree theorem (A70). Thus neither situation is a minimal counterexample.
* If both gates are old and L>=D+4, shorten by t=1, leaving L0>=D+2. Every DRS of the smaller graph has an internal ear marker, since its first internal vertex has old-mark coordinates one greater than u. Its DRS contains both old gates. Stretch with Theorem 2, preserving the gates and cycle rank. (If L0=2, still simple; here L0>=D+2>=3.)

Consequently a minimal counterexample has **no ear of excess L-D>=4**, and if it has an ear of excess 2 or 3 then both prescribed gates are old, H is not 2-connected, and its block chain must have at least two blocks. If a gate is anywhere inside a long thread, that thread is removable for this minimal-counterexample reduction, even when its deletion disconnects the 2-connected block structure. This is more than the absolute-budget propagation of A93, but it does not handle arbitrary short/geodesic threads or the last old-gate/two-terminal chain case. It does not claim full Q4.

## 4. Exact obstruction to simpler central-gate exchanges

Theorem 2 is a symmetric lengthening argument rather than an unrestricted local exchange of arbitrary old DRSs. For example take H on 0,...,6 with edges 01,05,12,16,23,24,34,45,56; endpoints u=1,v=4, D=2. S={0,1,4} is an old DRS. Add the ear 1--7--8--4 of length 3, with prescribed gates 7,8. There is NO single vertex r such that {0,7,8,r} is a DRS; this is verified by exact enumeration below. Thus even allowing an arbitrary replacement r after removing both endpoint marks cannot always achieve the two-gate exchange. This is not a counterexample to the D-property (the old cycle rank has slack). Do not use such an exchange as an induction hypothesis.

## 5. Evidence and scope

[Exact BFS regression](../sims/long_ear_reductions_agent2.py) exhausts atlas graphs and literal DRS sets, checks the two-proxy and stretching constructions, and checks the central-exchange obstruction. Default run: 138,362 two-proxy cases (70 biconnected atlas graphs through order 6); 1,142,403 stretching cases (30 connected atlas graphs through order 5), including 106,581 one-moved-mark cases, 657,216 moved-endpoint cases and 963,222 noncentral cases; 1,803 additional successful seeded randomized constructions including 864 with one moved mark. The 9-vertex obstruction is also checked by the script. [Lean scalar checks](../sims/LongEarReductions2.lean) check 16 switch/offset/wrapping and proxy-budget statements under strict Lean flags, with standard axioms only. These supplement the prose proof, not a fully formalized graph theorem. Related A17 seed-ear transport treats one marked endpoint plus a distance-extreme witness, and A93 one-cost extension retains arbitrary old DRSs. Theorems 1 and 2 instead move two endpoint marks or stretch a marked ear at zero cost. Scoped literature search (2026-12-14) found the general 2c+1 DRS bound in Chakraborty--Foucaud--Hakanen (Discrete Mathematics 348 (2025), 114595, Thm 8), but no exact statements of these transport results; independent verification and priority assessment remain pending.
