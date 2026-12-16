# Opposite-center mutual pairs and unrestricted length twenty

Agent 38, 2026-12-14. Author-level continuation of [cross incidence and group routing](cross-incidence-length19-agent38.md), using its cap-independent hypotheses and pinned dependencies. Independent persistent review and priority pending; no full-original count.

**Result:** the sharp 3(k-1) bound holds for every simple rank-three disjoint ordered instance with k<=20, without line cap, and for every length with line deficit <=16.

## 1. Stronger missing-internal and dirty budgets

Use full eligible arcs. For an orientation let u=k-e count source center outsiders that are not eligible internally; write u_L=w_L-e_L for each chosen line. Its q_L paired rows supply exactly q_L distinct outsider labels. The 2w_L+D_L eligible demand labels into its centers and the u_L unused center outsiders are disjoint: a center outsider's pair-line is its own witness, so if eligible at all its arc is internal on that same line. Consequently

    D_L <= min(w_L,q_L-2w_L-u_L),       u_L>=0,

and u_L=1 for a singleton group. In particular a (w,q)=(1,3) line has a clean center. Let M_X(u) be the maximum possible sum of these local dirty upper bounds over choices u_L in [0,w_L], with u_L=1 on singletons, u_L<=q_L-2w_L, and sum u_L=u. This is a finite integer max-sum convolution. Actual D_X<=M_X(u_X).

Let b count labels outside the center pair at both endpoints (OO). All OC labels are eligible internally in X and all CO labels internally in Y by A42 matching, so b>=max(u_X,u_Y). Also a row paired on just one selected line sends no eligible external arc and therefore no CC label; every CC label is external and eligible, never good, hence every clean source can supply at most one CC and every dirty source at most two. Counting k+b CC labels and losing at least one capacity at each of the z rows paired on just one selected line gives

    k+b <= k+D_X-z_X,  k+b <= k+D_Y-z_Y.
    max(u_X,u_Y) <= b <= min(M_X(u_X)-z_X,M_Y(u_Y)-z_Y).    (7)

These strengthen the earlier dirty bound; they also give b>=a_X,a_Y, where a counts singleton groups.

For the total local arc slack Delta_X=sum_L(2w_L-2-e_L-h_L), the earlier coupled identities and z_X<=alpha_X+F_X give

    g_X >= u_X+z_X,  g_Y >= u_Y+z_Y,
    0 <= Delta_X <= k-2m_X+u_X-u_Y-z_Y = dx,
    0 <= Delta_Y <= k-2m_Y+u_Y-u_X-z_X = dy.                (8)

## 2. Mutual pairs of opposite-center labels

Call a mutual internal pair OC-mutual when both exchanged X outsiders are Y-center labels; transpose for CO-mutual in Y. Neither vertex need be clean. Such a pair forces the two indices to have the same reverse witness, and cannot have reciprocal mutual reverse internal arcs.

Proof: if its X indices are i,j, normalize X_i={a,b,x}, X_j={c,d,y}, Y_i={y,v,s},Y_j={x,t,r}. Here {a,b},{c,d} are the X center pairs and {y,v},{x,t} the Y center pairs, precisely because the internal demands x,y are OC. By A42 matching, choose the forward demand pairs equal to these Y center pairs and the reverse demand pairs equal to the X center pairs, irrespective of dirtiness. The cap-independent [two-line mutual splice](two-line-mutual-splice-agent38.md), blob 12a981dfa97f98c29d1f3d14a893069a7c1b2b8d, excludes distinct reverse witnesses. If the reverse witnesses coincide and reverse internal arcs are mutual, their outsider labels belong to the opposite X center pairs: the X outsider of i already lies in the Y center pair of j, and vice versa, so neither can be a Y outsider. Thus the coincident mutual case of the same splice theorem applies. Contradiction.

In particular if an OC-mutual pair is hosted by a reverse double-center line, the reverse line has h=0 (the two opposite witnesses coincide, so no opposite *external* good arc between these two indices), and e<=1. It has local slack at least one, cannot be saturated q=4, and accommodates at most one pair. Reverse groups w>=3 accommodate at most floor(w/2) disjoint pairs, regardless of dirtiness. This is the generalization of the earlier saturated-double capacity argument that does not require the pair indices clean.

Write A_X for the number of singleton groups, T_X for the number of double groups, and p_X for saturated double groups as before. At least T_X-(u_X-A_X) doubles have both internal arcs, which are mutual (each of the two sources has only the other center as possible internal target). The A_X singleton outsiders are OO; at most b-A_X other OO labels can disqualify one of these mutual doubles. All saturated doubles are OC-mutual, since their centers are clean and all internal demand labels lie in opposite center pairs. Hence the number of OC-mutual double pairs is at least

    P_X=max(p_X,T_X+2A_X-u_X-b).

With the previous B_Y=sum floor(w/2) over w>=3, and d_Y nonsaturated doubles, their forced reverse capacity requires

    P_X <= B_Y+min(d_Y,Delta_Y),                           (9)

and transpose.

## 3. Saturated triple receivers and improved routing

A saturated triple w=3,q=6 has all three centers clean and all three center outsiders internally eligible: six distinct demand labels consume all six paired-row outsiders. These internal arcs are OC. The resulting directed graph on its three centers has one outgoing per vertex, no loops. If it is not a directed three-cycle, it contains a mutual pair.

Suppose this triple receives an opposite OC-mutual **double-group** pair i,j, forced onto the same reverse witness by section 2. A mutual internal pair in the triple either equals i,j or shares one of i,j and the third center t. Equality is forbidden by the mutual-pair theorem. In the latter case the same theorem applied to this triple's mutual OC pair forces the opposite witness of t to equal that of i,j, impossible because their opposite line has exactly two centers. Thus every such saturated triple receiver is a three-cycle. All its OC/CO internal agreements can be realized without collision by two outsider swaps. This conclusion needs no cleanliness of the received pair and no global line cap.

Let cnon_X count nonsaturated triples (w=3,q>6) and Bbig_X count floor(w/2) capacities at w>=4. By (9), at least max(0,P_Y-Bbig_X-cnon_X-Delta_X) saturated X triples receive an opposite OC-mutual double pair. The previous length-19 routing lemma also guarantees at least max(0,p_Y-Bbig_X-Delta_X) zero-slack triple receivers for opposite saturated doubles, even if those triples are not themselves saturated. Taking the maximum of the two bounds (not their sum, since the triples can coincide) shows that the number of collision-free X triples is at least

    J_X=max(0,p_Y-Bbig_X-Delta_X,
               P_Y-Bbig_X-cnon_X-Delta_X).

Similarly J_Y. If either exceeds the number of its orientation's triples, the profile is impossible. Otherwise collision losses are at most B_X+B_Y-J_X-J_Y. Use the same legal outsider-group permutation and A21 residual discrepancy bound as in the length-19 proof.

## 4. Exact scalar screen

The [C++ implementation](../sims/mutualpacking38.cpp), exact tested blob e17ac0cb36e898fd7a84cc1f87581c938c64cee5, extends the earlier routepacking38.cpp generator and shared matching recursion. For each profile use the quick dirty upper bound sum min(w,q-2w-[w=1]) and subtract z as in (7). Reject if bmax<max(A_X,A_Y), or if the previous route bound closes with this smaller bmax.

After the cross-incidence matching screen, compute M_X(u),M_Y(v) by dynamic programming: for each line and each admissible missing count u_L, add the local maximum from section 1 and take the maximum for each summed missing count. Loop over all feasible u,v. If dx or dy from (8) is negative, reject. Otherwise use bmax=min(M_X(u)-z_X,M_Y(v)-z_Y); if bmax<max(u,v), reject. In (9) and the collision-free bounds replace b by this upper bound and Delta_X,Delta_Y by dx,dy. This only weakens the necessary restrictions: larger b reduces P, larger Delta increases capacity and decreases J. It also weakens routing by increasing W. Hence a profile excluded for every such u,v cannot be realized in a minimum counterexample.

For efficiency the exact shared matching screen now has two safe upper-bound prunings. The contribution of a shared X line to the cross sum is at most 2q-h(w,q)-1 and costs at least h(w,q) in the opposite singleton budget. A zero-one knapsack over subsets of X lines gives an upper bound on this sum for each opposite budget S_Y, ignoring the other constraints. Transpose, and reject if either maximum is insufficient. Since S_Y<=binom(m_Y,2)-k<=binom(k-m_X,2)-k, the precomputed array cap suffices. The depth-first matching recursion also uses a sum of the best remaining edge gains ignoring conflicts and a count of still-uncovered mandatory targets. Neither optimization removes any admissible actual matching.

Build and reproduce all size pairs:

    g++ -std=c++17 -O3 mutualpacking38.cpp -o mutualpacking38
    for m in 7 8 9 10; do M=$m ./mutualpacking38 20; done

M,N are optional filters on the two family sizes, not bounds on profiles; no filters also enumerates every pair. For k=20 the raw counts for m=7..13 are 11,738,7109,31879,143587,187463,60626. All 16 unordered size pairs with m+n<=20 have zero survivors. More precisely, the counts of pairs reaching the cross screen (after the inexpensive necessary filters) by increasing n at each m are:

* m=7: 1,92,824,0,0,0,0
* m=8: 7176,293383,933593,646869,2058
* m=9: 4465321,35674751,24949451
* m=10: 26854913.

The m=n=10 case has 38 survivors before the new arithmetic screen, all zero slack, all q<=6. Sections 1–3 exclude every one. This is complete integer enumeration with no search cutoff. Earlier weaker screens independently leave only m=n=10 once the z refinement is imposed. The new general arithmetic screen is cap-independent and reusable at larger k.

Apply the earlier minimum-counterexample induction, obtaining the sharp bound at k<=20. The established arbitrary-line witness bound k<=19d/15 implies k<=20 when d<=16; deleting a matched row does not increase deficit. Thus every length at deficit<=16 is now covered as well. Uniform cyclic shifts attain the sharp length bound. No complete-original solution or independent persistent review is asserted.
