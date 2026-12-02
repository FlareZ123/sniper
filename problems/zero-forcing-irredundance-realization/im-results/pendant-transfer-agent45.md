# Exact pendant-star and short-pendant-path transfer

Agent45, issue #1858. New analytic companion; no claim of external priority or independent acceptance. This also eliminates the expanded/special-tail finite branch of the maximal-pair classification. Write C(R) for ordinary zero-forcing closure in a finite simple graph H; K(R) for closure with one specified vertex v prohibited from forcing (it may be observed). An irredundant set for either closure is a set S with each s outside the closure of S−s. For ordinary closure this is equivalent to ZIr by the private-fort characterization. Write I(H)=ZIR(H), I_K for maximum K-irredundant size, M(H) for the set of all inclusion-minimal forcing cardinalities. Thus min M=Z, max M=upper Z. All empty profile maxima below are minus infinity.

## 1. Attaching a star across a bridge

Form G by adjoining c adjacent to v and to k>=2 new leaves L, and no other edges.

**Theorem.** M(G)=k−1+M(H), and I(G)=max{k−1+I(H), I_K}. If deg_H(v)<=1, I(G)=k−1+I(H), hence all three parameters shift by k−1, preserving both well-forcedness and the upper irredundance gap.

Proof. Every forcing set needs at least k−1 leaves, since any pair of unseeded leaves is a fort. If any leaf is selected, c is redundant as a seed. With k−1 leaves, c is observed but blocked from H by the missing leaf until v is observed; thus H follows exactly C(R), where R is the core seed set, and the missing leaf is eventually observed iff v is. Core minimality is equivalent to ordinary minimal forcing in H; leaf deletion is protected by two white leaves. This lifts every cardinality in M(H). With all k leaves selected, c can observe v and H follows C(R+v). Core minimality is ordinary minimality conditional on v, and deletion of one leaf fails to force iff C(R) is not all H. Equivalently R+v is a minimal forcing set of H containing v (in particular v is not in R). Its new cardinality is k−1+|R+v|. This proves the first assertion.

For irredundance, between one and k−1 leaves forces c, blocks c from H, and permits exactly the ordinary irredundant core profiles; leaf deletions are protected by two unseeded leaves. The optimum is k−1+I(H). With all k leaves, a leaf deletion observes the missing leaf iff v is in C(R); core deletions follow C((R−r)+v). Thus R+v is ordinary irredundant containing v, and the total size is at most k−1+I(H). With no leaf and c selected, H follows C(R), and the size is at most 1+I(H). Finally, with neither c nor any leaf seeded, v cannot force in H while c is white. If v ever forces c, all its H-neighbors are already blue and it cannot act again. The new hub remains blocked by k white leaves. Thus the restriction of closure to H is exactly K, and the optimum of this last profile is I_K. This proves the maximum formula.

If deg_H(v)<=1, then K(R)=C(R) for every R avoiding v: an unseeded v of degree one can only be observed by its already blue sole neighbor, and then cannot act; isolated vertices cannot act. For a K-irredundant S avoiding v this immediately gives ordinary irredundance. If v belongs to S, S−v is ordinary irredundant since its deletion closures equal K and are contained in the corresponding K-closures for S. Thus I_K<=I(H)+1, which is dominated by the k−1+I(H) branch. QED.

## 2. Attaching a path of length 1, 2 or 3

Let G_l be H with an induced pendant path v x1 ... xl, with no other new edges, l=1,2,3. Write L(R) for the condition N_H[v] subset K(R). All the formulas use only ordinary and disabled-row closures in the *same* H, with no enumeration of the extended graphs.

No tail seeds: H follows K(R); the entire tail is observed iff L(R). Indeed v can first observe x1 precisely when its other neighbors and v are blue; this force cannot help any H-vertex. A terminal leaf seed xl observes the entire tail and v, after which H follows C(R+v). A sole x1 seed (when l>=2) makes H follow C(R); the remaining tail is observed iff v is observed. In length three, a sole x2 seed makes H follow K(R) and the remaining tail is observed iff L(R). For length three the pair {x1,x2} observes v and x3. No irredundant profile contains the terminal leaf with another tail seed, since that leaf by itself observes the other. The only possible multiple-tail profile is therefore {x1,x2} for l=3.

Define four families of integers:
* A = minimal K-forcing cardinalities (inclusion-minimal R with K(R)=H).
* C_F = |R|+1 for R not containing v, C(R+v)=H, every r essential conditional on v, and K(R)!=H.
* B_F = |R|+1 for ordinary minimal forcing sets R with K(R)!=H.
* D_F = |M|+1 for ordinary minimal forcing sets M containing v.

Then
M(G_1)=A union C_F;
M(G_2)=A union C_F union B_F;
M(G_3)=A union C_F union B_F union D_F.

The no-tail and leaf profiles give A and C_F by the preceding closure description, testing deletion of every seed. The near-end singleton gives B_F; its deletion forces iff K(R)=H. The middle singleton at length three cannot occur in a minimal forcing set because if it forces then K(R)=H and it is redundant. For the length-three pair, let R be the core seeds. Removing x2 forces iff C(R)=H; removing x1 forces iff K(R)=H. Thus minimality at the pair is exactly C(R)!=H, and at each r exactly conditional minimality in C(R+v). This means M=R+v is an ordinary minimal forcing set containing v. The cardinality is |M|+1, proving D_F.

The minimum Z is independent of l: any forcing set with nonempty tail can replace all tail seeds by the terminal leaf (without increasing size), and any no-tail forcing set is described identically by K. Conversely the leaf/no-tail forcing profiles lift to every l. Therefore G_2 is well-forced iff G_1 is well-forced and all B_F cardinalities equal Z. Moreover G_3 is well-forced iff G_2 is well-forced and v belongs to no ordinary minimal forcing set of H. Indeed if M contains v, R=M−v gives both a minimal terminal-leaf profile of size |M| and a minimal adjacent-pair profile of size |M|+1. Here K(R)!=H follows from C(R)!=H. If no such M exists, D_F is empty.

For exact upper irredundance, define:
* C_I = max(1+|R|) for R avoiding v, every r outside C((R−r)+v), and not L(R).
* B_I = max(1+|R|) for ordinary irredundant R and not L(R).
* E_I = max(1+|R|) for K-irredundant R and not L(R).
* D_I = max(1+|M|) for ordinary irredundant M containing v.

Writing I_l=I(G_l), the exact formulas are
I_1=max(I_K,C_I);
I_2=max(I_1,B_I);
I_3=max(I_2,E_I,D_I).

The no-tail profile gives I_K; leaf, near-end and middle singleton profiles respectively give C_I,B_I,E_I by checking each core deletion in its indicated closure, and the tail deletion via L(R). For the pair, removing x2 protects it iff v is not in C(R). Removing x1 protects it iff not L(R), which already follows from v not in C(R). Core deletions test C((R−r)+v). Hence M=R+v is precisely an ordinary irredundant set containing v. This proves D_I. Finally ordinary irredundance implies K-irredundance, so B_I,E_I<=1+I_K. Each M in D_I yields an irredundant terminal-leaf profile of size |M|, so D_I<=1+I_1. In particular
**I_1 <= I_2 <= I_3 <= I_1+1**, with identical Z, and all minimal forcing cardinalities are nested under these three lengths.

## 3. Analytic exclusion of the special-tail branch

The expanded two-terminal case in the maximal-pair structural proof (Agent3's small-certificate-realization-agent3.md and Agent25's complete-realization-agent25.md) is a triangle at d, a pendant leg of length a>=0 at d, and a path of length t>=2 from d to c, with k>=2 private leaves at c. No other vertices or edges occur. Write H for the triangle with pendant legs of lengths a and b=t−1>=1 obtained by removing c and its leaves. The root at the end of the b-leg has degree one in H. By Section 1, all three upper/minimum parameters of G shift exactly k−1 from H. In particular G well-forced implies H well-forced.

We classify these triangle-with-legs graphs analytically. Always Z(H)=2: a triangle vertex other than d together with an existing leg's terminal leaf forces everything (the leaf reaches d, then the triangle fills and any second leg is forced). A singleton never forces: the two nonhub triangle vertices form a fort, and a singleton from that pair has two white neighbors.

If a=0 and b>=3, the first two vertices along the leg from d (neither is a terminal leaf) together with one nonhub triangle vertex form a minimal forcing triple: the adjacent pair reaches d and fills the leg; the triangle vertex then completes the triangle. Deleting the triangle vertex leaves its fort unhit, and deleting either leg vertex leaves two inert nonleaf seeds, with no first force. Thus H is not well-forced. If both legs exist and either has length >=2, choose d, a nonhub triangle vertex, and the first vertex of the longer leg. These three force. Deleting d leaves two inert nonleaf seeds; deleting the triangle seed leaves its fort unhit; deleting the leg seed leaves d blocked by two white leg neighbors after the triangle fills. Again H is not well-forced.

The only possibilities for well-forced H are a=0,b=1 or 2, or a=b=1. Each has I(H)=2. For one leg of length at most two, a triple containing both nonhub triangle vertices is redundant, since those two force the entire graph. A triple containing the terminal leaf and another leg vertex or d is redundant because the leaf observes all of that leg and d. The only remaining triple when the leg has length two contains d, one nonhub triangle vertex, and the first leg vertex; d and the triangle vertex force all H. For two length-one legs, any triple containing d and a leaf is redundant. A triple with both nonhub triangle vertices and a leaf is redundant since the leaf reaches d and either triangle vertex then reaches the other; both triangle vertices also observe d. The remaining triple consists of one nonhub triangle vertex and both leaves: deleting either leaf still lets the other observe d, the triangle fills, and d observes the missing leaf. In each case no irredundant triple exists, hence I=Z=2 and H is well-forced.

Consequently every well-forced special-tail graph satisfies Z=upper Z=ZIR=k+1. This eliminates the 24-case finite branch without a size bound on a,t or k. The same-hub case with a private triangle and two marked pendant legs has Z=2 by the same explicit forcing pair, hence cannot enter the forbidden region Z>=3, even without well-forcedness.

## 4. Diagnostic and scope

Independent local literal-closure diagnostic on every nonempty NetworkX atlas graph of order <=5 with every marked root (1155 rooted cases), for all three pendant-path lengths and star sizes k=2,3, agreed with these formulas. The diagnostic is not needed for the analytic proofs. This companion does not claim that I_K<=I(H)+1 for arbitrary root degree, or resolve the remaining nonleaf low/mixed skeleton cases. Independent review and external priority are pending; no additional original-solution count.
