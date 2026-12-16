# Exact final extension via a 21-dimensional forbidden-subspace arrangement (A40)

Issue #4353; binary width-eight AU(3,7) matrix companion, a=3,b=4. This is a necessary-and-sufficient finite extension theorem for **fixed compatible partial lifts**, not a claim that such partial lifts exist or that the remaining unrestricted width-eight case has been solved. It completes the structural reduction beyond A99's [shared dual lift](near-invariant-shared-dual-lift-agent99.md) and A101's [shared primal lift](near-invariant-shared-primal-lift-agent101.md).

## 1. Compatibility of the two partial lifts

Ground G=X⊕P has binary dimensions 3+4, output V=H⊕Q dimensions 4+4. Pair primal and dual matrices entrywise; let J=Q* inside V*. Use B⊂S⊂Hom(P,Q) of dimensions 5 and 13, R=S^perp, F=B^perp, L=F/R, and the coherent map ell:X⊗H*→L. Its adjoint tau:S→Hom(X,H) has kernel B. Fix a nonsingular three-pencil K⊂Hom(P,H). A101 gives a primal partial code

    C0={(tau(d),0,l(d)+k,d): d∈S,k∈K}, dim C0=16.

The four entries are top H, top Q, bottom H, bottom Q. Every nonzero bottom word has rank four and vanishes on X; there are exactly 255 such words. All nonbottom words have rank at least five.

A99 gives the restricted dual code D0 of dimension 19, with bottom in P⊗J. Its words have top H* component t, arbitrary prescribed top J lift h, and bottom J component r∈F, subject to r+R=ell(t). Its top subcode T has dimension eight, every nonzero word rank three with ground support X; all non-top words have rank at least four. The top J subcode T_J has dimension four, with nonzero words of rank three.

**The two partial lifts are automatically mutually orthogonal**, for every choice of sections l and h satisfying their respective tests. For c∈C0 and d'∈D0 their pairing is <tau(d),t>+<d,r>=<d,ell(t)>+<d,r>=0, because d∈S=R^perp. The remaining sections are invisible to this pairing. This proves that solving the two local problems separately does not introduce a hidden extra compatibility condition at their intersection.

## 2. Quotient and exact extension theorem

Put Cbig=D0^perp, of dimension 37, and W=Cbig/C0, of dimension 21. Projection to the top Q part maps Cbig onto U=T_J^perp⊂Hom(X,Q), of dimension eight: its annihilator is exactly the part of D0 supported solely on the top J block. All nonzero u∈U have rank at least two; otherwise a rank-one word would annihilate the nonsingular top pencil, contradicting surjective evaluation of that pencil on the corresponding nonzero ground covector. Equivalently use the MRD duality of the 3×4 rank-three top subcode.

The subspace A0=Hom(P,H) of bottom-only H words lies in Cbig because D0 has bottom J. Its intersection with C0 is K, of dimension three. Hence its image A in W has dimension 13; it is exactly the kernel of projection W→U by dimension. Choose any section U→W to identify W=A⊕U. Every possible full code C that contains C0, lies in Cbig, and has top Q image U corresponds to the graph of a linear map g:U→A. These are precisely the 8-spaces E⊂W complementary to A. There are 104 binary unknowns before further quotient symmetries.

For every ground 3-space Y≠X define

    M_Y = ((Cbig intersect ker ev_Y)+C0)/C0 ⊂ W.

Then dim M_Y=13. Indeed ev_Y on Cbig is surjective: any nonzero functional annihilating the evaluation would correspond to a dual word in D0 supported in Y, of rank ≤3. Every nonzero such D0 word has rank three and ground support X, so Y would equal X. Thus dim(Cbig∩ker ev_Y)=37−24=13. Its image in W is injective because ev_Y on C0 is injective: a nonzero C0 word vanishing on Y must be one of the rank-four bottom words with kernel X.

**Theorem.** A full AU code extending the two fixed partial lifts exists iff there is an 8-space E⊂W complementary to A with E∩M_Y=0 for all Y≠X.

Necessity follows because a nonzero element of E∩M_Y is represented by a word of C vanishing on Y. Conversely take C to be the preimage of E in Cbig. It has dimension 24 and ev_Y is injective for Y≠X: any kernel word has zero class or belongs to the forbidden intersection; in the former case it belongs to C0, whose evaluation is injective. Hence ev_Y is bijective. On X the C0 top image has dimension eight (kernel the eight-dimensional bottom code), entirely in H; the new top Q projection is exactly U of dimension eight. Thus ev_X has dimension 16. The q-rank function follows for all ground subspaces by extending any proper subspace of X to a nonexceptional three-space and using nonexceptional three-spaces in every larger space. This is the literal binary matrix representation of the companion.

The chosen code has restricted primal code exactly C0 by the graph complement condition. It also has restricted dual code exactly D0: C∩Hom(P,H)=K, so the annihilator dimension formula gives dim(C^perp intersect {bottom in J})=32+40−56+3=19, equal to D0. No condition on the unspecified parts of either dual or primal code remains.

## 3. Geometry of the forbidden spaces

There are exactly [7 choose 3]_2−1=11810 nonexceptional Y. With j=dim(Y∩X), counts are j=0:15·2^9=7680; j=1:7·35·2^4=3920; j=2:7·15·2=210. Choose the intersection in X, the projected (3−j)-space in P, and the graph into X/(Y∩X).

For j=0, evaluation of A0 on Y is onto Hom(Y,H), and the top-Q-zero C0 projection onto the Q output on Y is surjective (S=R^perp, R has no rank≤3). Hence the map A→Hom(Y,V)/ev_Y(C0) has rank eight, and M_Y projects onto all U with five-dimensional fibers. Every such Y forbids exactly 32 of 8192 values of g(u) for each fixed u≠0.

For j=2, a nonzero u∈U cannot vanish on Y∩X, so M_Y⊂A. Both have dimension 13, hence M_Y=A.

For j=1 write x for the nonzero point in Y∩X and P2 for its projected plane. As in A92 put L_P2=image of F∩(P2⊗J) in L and d_x=dim(L_P2∩J_x). The dimension of tau({d∈S:d|P2=0})(x) is 4−d_x (by the annihilator of that image, using the adjoint ell_x). Evaluation of C0 on Y has Q image exactly the eight-dimensional space of maps vanishing at x, by nonsingularity of R. The kernel of this Q evaluation has dimension eight and its evaluation into Hom(Y,H) is injective; its restriction to x has dimension 4−d_x. Evaluation of A0 gives the eight-dimensional H maps vanishing at x, so its image in Hom(Y,V)/ev_Y(C0) has rank 4−d_x. Consequently dim(M_Y∩A)=9+d_x, and the projection M_Y→U has dimension 4−d_x, contained in the four-dimensional top space of u vanishing at x. For u in that projection, M_Y forbids exactly 2^(9+d_x) bottom coordinates; for other u it forbids none. This is an exact joint constraint, not an independence approximation across Y.

## 4. Exhaustive algorithm

[flag_extend40.cpp](../sims/flag_extend40.cpp) implements the theorem directly for two actual bases, rather than a heuristic SAT approximation. Input is 16 packed C0 basis words followed by 19 packed D0 basis words, decimal or 0x-prefixed integers. Ground basis is X then P (seven successive bytes); each byte has H or H* in its low nibble, Q or J in the high nibble. The two codes use the same entrywise dot product. The program validates dimensions, block restrictions, orthogonality, rank minima, exact bottom/top counts, and the dimension-three intersection with A0. It chooses the first 13 complement coordinates from A0/K and the last eight by top-Q projection.

Enumerate Y by unique least-pivot RREF bases. For each, Gaussian elimination on the 37 evaluation columns, retaining their original coefficient vectors, finds the 13-dimensional kernel; delete the first 16 coordinates to get a basis of M_Y. Enumerate its 8192 points and mark them in a 2^21-entry byte array. This takes exactly 11810·8192=96,747,520 point visits, without solving any nonlinear system. No rank-four word in Cbig can escape this union except words vanishing exclusively on X, which lie in the top-Q-zero fiber and cannot belong to a nonzero graph point.

If any nonzero top fiber has no unmarked point, reject immediately. Otherwise recursively extend a partial graph: choose any unspanned top point u, enumerate all allowed lifts z of u, and require z+y unmarked for every point y of the current graph. The algorithm chooses a smallest candidate list (with safe truncation of lists already not smaller than the best), then branches exhaustively. Every full graph extending the partial graph contains exactly one lift of the chosen u, so no solutions are omitted. At dimension eight output the actual 24-word basis and independently check all 11811 evaluation ranks (16 on X, 24 otherwise). A negative result is an exact rejection of this fixed pair only.

Local compile: g++ -O3 -std=c++17 -Wall -Wextra sims/flag_extend40.cpp -o /tmp/flag_extend40 (assertions enabled). --selftest passed 300 deterministic small exact kernel/nullspace comparisons against direct enumeration, all 11811 distinct ground spaces, and a known graph SAT and empty-fiber UNSAT case. These check the algebra and search engine, not the existence or rejection of an actual A99/A101 feasible pair. The source compiled locally at Git blob 8c5d29dcdeebbae9e0c076d26f0c3749e2daa935. No full census, no claim of Lean verification of the full extension theorem, no original count. Next input actual jointly feasible partial lifts, if any; the theorem also identifies the missing exact global decision after local lift satisfiability. Independent review and scoped priority pending.
