# Explicit integral reconstruction and short trade generators for arbitrary row length

Agent30, 2026-12-11, continuation of #4476. Author-checked general linear theorem, independent review and external priority pending. This strengthens the constructive side of [A21's general incidence kernel and saturation theorem](general-kernel-signed-agent21.md) and generalizes [the five-sage integral trade calculation](complete-trade-space-agent30.md). It does not impose the one-hot color condition and is not an unrestricted solution of the original puzzle.

## Statement

Let n>=5. Let M_n be the ordered-neighbor incidence map from local view weights to seating sums, with n! rows and n^2(n-1) columns. A local view is a left endpoint pair, an ordered interior triple, or a right endpoint pair. For every abelian group G, construct a single integer-coefficient operator B_n from G-valued seating functions to local view weights such that

    M_n B_n M_n = M_n.

Consequently P_n=M_n B_n is an integral projection onto the image of M_n over every abelian group. A seating function H has a local-weight lift iff P_n H=H, and B_n H is then an explicit lift. No division in G, rational solve, or enumeration of all unknown local weights is needed.

Moreover, for every seating p let r_p be the integer coefficient row of H(p)-(P_n H)(p). The r_p generate the entire integral trade lattice ker_Z(M_n^T). Each has signed coefficient l1 norm at most

    10 E_n,  E_n = 1+12(n-2)+300(n-3).

Thus each is a difference of two seating multisets of equal cardinality at most 5 E_n (multiplicities allowed). Every row-length n has explicit trade generators of linear support and linear total multiplicity, despite the factorial size of the seating space. The reconstruction uses at most 4n^3-14n^2+6n+3 distinct probe seatings.

## Off-diagonal rectangle lemma

Let B_ij be an arbitrary G-valued table on ordered distinct labels from a set of size m>=4. Write

    R(a,b;c,d)=B_ac-B_bc-B_ad+B_bd

for four distinct labels. Choose distinct r,s,t,u. By subtracting row and column potentials, put B_rj=0 for j!=r, B_is=0 for i!=s, B_st=0 and B_tr=0. These 2m-1 distinct edges form a spanning tree of the complete bipartite graph minus its diagonal: the row-r and column-s stars share their central edge, and the two added edges connect the omitted row-s and column-r. A tree can be zeroed by choosing one potential arbitrarily and solving successively along edges, using subtraction only. Rectangles are unchanged by this gauge.

Every remaining entry is then determined:
- B_ij=R(i,r;j,s) if i,j are outside {r,s} and i!=j.
- B_sj=R(s,r;j,t) if j is outside {r,s,t}.
- B_ir=R(i,t;r,s) if i is outside {r,s,t}.
- B_sr=R(s,t;r,u)+B_su+B_tr-B_tu.

All rectangles used have four distinct labels. The last formula involves at most three rectangle terms because B_tr=0 and the two other entries were previously reconstructed. This gives an explicit rectangle-to-table map with each entry using at most three signed rectangles, and exactly m^2-3m+1 rectangle evaluations. For genuine rectangle data it returns the original table up to row and column potentials. It is also defined for arbitrary rectangle data, without assuming consistency.

## Stage 1: recover interior triples modulo pair potentials

For an arbitrary seating function H let D(a,b;c,d) be the value on the seating beginning abcd minus the value on the seating beginning bacd, with identical suffix (choose the other labels in increasing order). If H=M_n x for local weights L,I,R, the only changed terms are

    D(a,b;c,d)=L_ab-L_ba+I_abc-I_bac+I_bcd-I_acd.

Fix the middle label c. For four distinct labels a,b,d,e outside c, the rectangle of the table I_acd (row a, column d) is

    I_acd-I_bcd-I_ace+I_bce = D(a,b;c,e)-D(a,b;c,d).

This is a signed sum of four H-values. Apply the off-diagonal lemma independently at each c on the n-1 labels other than c. Obtain I^0_abc using at most 12 signed seating values per entry. For genuine H, the remaining table is separable at each middle label:

    I_abc-I^0_abc = A_ab+B_bc.

For arbitrary H define H_1(p)=H(p)-sum_i I^0_(p_i,p_(i+1),p_(i+2)). When H was genuine, writing a,b for the first two labels and d,e for the last two gives

    H_1(p)=F'_ab + sum_(i=2)^(n-2) C_(p_i,p_(i+1)) + G'_de,

where F'=L+A, G'=R+B, C=A+B on ordered pairs. This follows by shifting the overlapping pair-edge sums: the first edge contributes only A, the last only B, and each other edge both.

## Stage 2: recover the nonseparable interior pair table

Let D_1(a,b;c) be H_1(abc...)-H_1(bac...) with identical increasing suffix. Because n>=5, the final pair is unchanged. For genuine H,

    D_1(a,b;c)=F'_ab-F'_ba+C_bc-C_ac.

Hence the rectangle of C for distinct a,b,c,d is D_1(a,b;d)-D_1(a,b;c). Apply the same off-diagonal lemma on all n labels to get C^0. For genuine H, C_ab-C^0_ab=U_a+W_b for some row/column potentials U,W. Define

    H_2(p)=H_1(p)-sum_(i=2)^(n-2) C^0_(p_i,p_(i+1)).

For genuine H, set T=sum_x(U_x+W_x). The sum of the remaining interior edge weights is exactly

    T-U_a-U_d-U_e-W_a-W_b-W_e,

since the row coordinates are p_2,...,p_(n-2) and the column coordinates p_3,...,p_(n-1). This expression is a sum of a first-pair function and a last-pair function. Absorb it into F',G'; hence H_2(p)=F_ab+G_de.

## Stage 3: reconstruct endpoints on the disjoint-pair graph

Take the bipartite graph with two copies of all ordered distinct pairs, edges joining disjoint pairs. It is connected: any two left pairs sharing a label have a common right neighbor because n>=5; disjoint left pairs can connect through a left pair sharing one label with each. Each right pair has a neighbor. From a fixed left root all left vertices are within distance 4 and right vertices within 5 (for n>=6 the bounds improve to 2 and 3).

Choose a deterministic breadth-first spanning tree, and for each tree edge ab--de use the H_2-value of ab followed by the other labels in increasing order followed by de. Set the root endpoint weight to zero and propagate the unknown value at each child as the edge value minus the known parent. For genuine H_2 this recovers F,G up to the single additive gauge; for arbitrary H_2 it gives definite weights F^0,G^0. Now output

    L^0_ab=F^0_ab,
    I^*_abc=I^0_abc+C^0_bc,
    R^0_de=G^0_de-C^0_de.

The local seating sum adds I^0 over all triples, C^0 over pair edges 2,...,n-1, cancels the last edge C^0_de, and adds the two endpoint values. Therefore, for every genuine H, M_n B_n H=H. All formulas are integer linear and use only abelian group operations; this proves the projection assertion without a field assumption.

## Trade generation and bounds

In integer matrix notation let P=M_n B_n. The identity (Id-P)M_n=0 makes every row r_p a trade. Conversely any integer row r with r M_n=0 satisfies rP=rM_nB_n=0, so r=r(Id-P), an integer linear combination of the r_p. This is the entire integral kernel, not just its rational span. The all-ones seating function is in the image (give every left endpoint weight 1), so sum_q r_p(q)=0 and the positive and negative multiplicities agree.

The rectangle lemma bounds each I^0 entry by 3*4=12 in coefficient l1 norm. For D_1 the two H-values contribute at most 2, and all I^0 terms cancel except the two first triples in each of the two seatings. Therefore its norm is at most 2+4*12=50, independent of n. A rectangle of C^0 uses two D_1 values, and an entry at most three rectangles, giving norm <=300. Each H_2 value has norm <=E_n. Tree recovery of F^0_ab and G^0_de uses at most 4 and 5 signed H_2-values. Thus the reconstructed seating value has norm <=(E_n-1)+9E_n=10E_n-1 and r_p norm <=10E_n. In particular this is a linear, not quadratic, multiplicity bound. For n>=6 the same argument gives the sharper 6E_n. The construction uses at most four new H-probes per rectangle in each of the first two stages and one per tree edge. The bound is

    4n((n-1)^2-3(n-1)+1) + 4(n^2-3n+1) + 2n(n-1)-1
      = 4n^3-14n^2+6n+3.

The bound does not require the probes to be an independent basis.

## Exact replay and scope

[Standard-library sparse coefficient implementation](../sims/reconstruct30.py) constructs every local-weight linear form directly and checks every resulting trade by literal signed view-multiplicity cancellation. The following complete runs check all n! rows for each n:

| n | Actual probes | Incidence rank (A21) | Tree depth | Trade rows | Nonzero | Max support | Max l1 |
|---:|---:|---:|---:|---:|---:|---:|---:|
|5|108|75|5|120|70|72|98|
|6|246|144|3|720|652|114|130|
|7|486|245|3|5040|4957|150|162|
|8|766|384|3|40320|40209|168|174|

No sampling or modular rank inference. The replay verifies incidence cancellation; the proof above establishes the universal projection/generation theorem. The [Lean core](../sims/SagesReconstruct30.lean) kernel-checks eight algebraic declarations, including the arbitrary-length shifted-edge decomposition by list induction. Lean 4.36.0-rc2 reports only propext and Quot.sound; this is not yet a full Lean formalization of the graph and matrix proof.

    python3 reconstruct30.py 5 6 7 8
    lean SagesReconstruct30.lean

For n=5 the earlier 80 small-coefficient orbit trades remain a more compact practical consistency test. The new result is a constructive all-n lifting/projection and uniform linear-size trade generation theorem. It does not decide which consistent histograms admit one-hot local weights or satisfy decoding. A21's rank and saturation result is prior in-repository work, not claimed new here.
