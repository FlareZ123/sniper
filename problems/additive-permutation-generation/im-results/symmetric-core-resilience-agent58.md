# Symmetric deletions: radius 13t/6+1

Agent 58, 2026-12-10, Issue #4100. Author-level companion; independent mathematical review and external priority not established.

## Theorem

Let t≥7 be an integer, r≥ceil(13t/6)+1, and I=[-r,r]∩Z. Let the three tagged retained sets A,B,C each omit at most t labels, and suppose **each is invariant under reflection x→-x**. Over every abelian group G, any solution of

    f_A(a)+f_B(b)+f_C(c)=0  whenever a+b+c=0

has common affine form f_P(x)=α_P+xw with α_A+α_B+α_C=0. Consequently the incidence lattice of retained literal zero-sum triples is the exact integer kernel of the two part-count differences and the total signed label moment, with quotient Z³. This gives asymptotic deletion fraction 3/13 for individually symmetric supports, compared with 3/14 in the unrestricted theorem. It does not assert an unrestricted 13/6 bound, nor the sharp 2t+2 conjecture. The known balanced parity obstruction at r=2t+1 for even t has symmetric supports.

This proof uses symmetry of the retained sets, **not** any assumed symmetry, division, order, or torsion-freeness of the values of f.

## 1. Short shifts and the common slope

For 1≤d≤t+1 a d-start in tag P is x∈[-r,r-d] with x,x+d retained. Its centered coordinate is x+d/2. Join starts x,y in distinct tags when z=-x-y-d belongs to the third retained tag. An edge equates their d-increments by subtracting the two literal equations. Opposite-sign centered coordinates are always raw compatible. The raw neighborhood size in either other tag is

    N_d(x)=2r+1-d-max(0,-x-d)-max(0,x).

Endpoint holes destroy at most 2t candidates and third-coordinate holes at most t.

By reflection of the retained set, the two strict sign halves of the valid starts have equal cardinalities. Their raw sizes are r-floor(d/2); the number of invalid starts in either strict half is at most t, because the total invalid count is at most 2t and reflection exchanges the strict halves. Put D=3 for 7≤t≤12 and D=5 for t≥13. When 1≤d≤D, each strict half has at least t+2 vertices: r-floor(d/2)-t≥t+2. Indeed r≥2t+ceil(t/6)+1.

For any opposite halves X,Y in distinct tags, every pair is raw compatible. A missing edge corresponds to a sum in a fixed forbidden set of size at most t. Since both sets have size >t every vertex has a neighbor. If the bipartite graph were disconnected, partition it into two nonempty unions of components with vertex sets X1,Y1 and X2,Y2 (all four nonempty). The integer sumset bound |U+V|≥|U|+|V|-1 for nonempty finite U,V follows by walking along sorted elements. Apply it to X1+Y2 and X2+Y1, both forbidden; adding gives |X|+|Y|≤2t+2, a contradiction. Hence every such opposite-half graph is connected. The six sign halves are connected through the six-cycle of distinct-tag opposite-sign pairs. A valid zero-midpoint start joins any other tag's strict half since that half has >t vertices. Thus the whole d-start graph is connected.

Write w for the common unit increment. For each d=2,...,D (up to t+1), there exist i,i+1,i+d retained in one tag: there are 2r+1-d>3t raw choices and at most 3t are lost. Splitting along this triple proves by induction that the d increment is dw. Normalize g_P(x)=f_P(x)-xw, so all these short increments vanish and the triple relations are unchanged.

## 2. A globally minimal bad gap must be isolated

If all valid increments of lengths ≤t+1 vanish, every part is constant after normalization, by telescoping consecutive retained gaps. Otherwise let d be the globally minimal bad length and call a d-start bad if its g-increment is nonzero. We have D<d≤t+1. All d-1 interior labels of a bad d-start must be holes, since any retained intermediate would split it into smaller good increments. There are at most k=floor(t/(d-1)) bad starts in each tag because these consecutive gaps have disjoint interiors. Every neighbor of a bad start is bad, so N_d(x)≤3t+k. Here Dk≤t, and the range implies

    2r+1-d>3t+k,   3r-6t+1>2k,   2r-4t>k.

For D=3 this follows from t≤12 and r≥13t/6+1; for D=5 use k≤t/5. Thus no bad start straddles zero. A positive bad start x has p=x+d≥s+1-k, where s=2r-3t; a negative bad start satisfies -x≥s+1-k.

Suppose two positive bad starts x,y in different tags are adjacent, and write p=x+d, p'=y+d. Then x≤r-p'. The raw neighborhood of y in x's tag is [-r,r-p']. Among x's d-1 interior holes, exactly p+p'-r-1 are strictly above r-p' (positive by the bound on p,p'). Each of these destroys at most one raw neighbor candidate, not two. All other endpoint holes destroy at most two, third-coordinate holes at most t, and at most k valid bad starts survive. Therefore

    2r+1-p'≤3t+k-(p+p'-r-1),

which implies p≤3t-r+k, contradicting p≥s+1-k by 3r-6t+1>2k. Reflection excludes negative-negative bad neighbors.

Suppose instead bad x,y of opposite sign in tags P,Q are adjacent, with z=-x-y-d. Every good d-start in the third tag is raw compatible with at least one of x,y, so it must belong to

    (-y-d-H_P) ∪ (-x-d-H_Q),

where H_P,H_Q are the respective hole sets. Both x+j and y+j are holes for 1≤j<d, so the two forbidden sets overlap at the d-1 distinct positions z-j. The union has size at most 2t-(d-1). The third tag has at least 2r+1-d-2t-k good starts, more than this bound by 2r-4t>k. Contradiction. Thus every globally minimal bad start is isolated.

Reflect all labels and functions if necessary, so a chosen isolated bad start in A is positive x>0 with p=x+d. Isolation improves the raw bound to N_d(x)≤3t, giving p≥s+1. In B, every valid strict negative d-start is raw compatible with x and must give a deleted C label, injectively. Its size is at most t, whereas symmetry bounds it below by r-floor(d/2)-t. Hence d≥2r-4t. Since A is reflection-symmetric, the positive gap (x,p) of d-1 holes and its reflected negative gap are disjoint. Put v=t-2(d-1)≥0. At most v holes of A occur anywhere outside these two gaps. Also d≥2r-4t≥t/3+2, so v+1<d. Every other consecutive A gap has length at most v+1<d and is good by minimality. In particular g_A is constant β on the retained central block [-x,x] and constant on each of the two retained tails. Both x and -x are retained. The value at p differs from β by our choice of bad increment. We now contradict this.

## 3. Two connected sign components of the central-block graph

Form a bipartite graph on retained labels of B and C, using edge (b,c) exactly when -b-c is a retained A-label in [-x,x]. All graph edges give g_B(b)+g_C(c)=-β. The graph is reflection invariant as a graph on the labels, irrespective of the function values. Let P_B,P_C be the numbers of positive holes in B,C; by symmetry these are also their negative hole counts, with 2P_i≤t.

Set N=x+1. For B take the positive base interval [1,P_B+v+1] and for C the negative magnitudes [1,N]. The numerical range ensures P_i+v≤x, N-P_i≥v+2, and N≤r. Every base pair is raw compatible because b-j lies in [-x,x]. The retained positive base has at least v+1 labels, and the negative set at least v+2. Their forbidden sum set is contained in the at most v holes of A's central block. The same bipartite sumset argument as in Section 1 (now with forbidden size v) shows the whole rectangle is connected. Symmetrically the positive base in C and the negative B magnitudes up to N lie in another component.

Extend the first component to all retained positive B-labels up to

    M_B=min(r,2x+1-P_C-v).

For a positive B label b≤M_B, choose negative C magnitude j in [max(1,b-x),N]. At least P_C+v+1 raw choices are available, because N-P_C≥v+2 and b≤x+N-P_C-v. At most P_C+v are lost by C and central A holes. Thus there is an edge to its negative C base. Similarly extend positive C to M_C=min(r,2x+1-P_B-v). Both M_i≥x+1.

## 4. Isolation forces holes out of the central window, hence the two components merge

Let L_i count positive holes of tag i in [1,x-1], and O_i count those in [x,r], so L_i+O_i=P_i. Put R=r-p≥0. The reflected gap budget gives d≤t/2+1; the isolated start bound gives x≥s+1-d. These imply

    x-R=2x+d-r≥3r-6t+2-d≥3r-13t/2+1>0.

For each z=0,...,R, use the raw B d-start -r+z. Both endpoints are negative, with magnitudes ≥x (the upper endpoint is at most -x). Its third label against x is R-z∈[0,R]⊂[0,x-1]. The isolated A start has no such neighbor. Thus at least one B endpoint or the C third label is a hole. Each of the O_B reflected holes invalidates at most two z, and C has at most L_C+1 holes in [0,R], including the possible zero. Hence

    R≤2O_B+L_C,   R≤2O_C+L_B.

The second inequality interchanges B,C. Adding, and using P_B+P_C≤t, yields

    L_B+L_C≤min(t,2t-2R).

Write L=L_B+L_C. We claim x>L+v/2+1 (the v/2 is a real bound, equivalent to 2x>2L+v+2). If x>t+v/2+1 this is immediate. Otherwise

    x-(2t-2R)-v/2-1
      =2r-2t-2d-v/2-1-x
      ≥2r-3t-2d-v-2
      =2r-4t-4>0.

Thus the claim holds in either case. In particular x>L_B+1, so there is a least retained positive B-label b≤L_B+1 in [1,x-1]. For c∈[1,x-b] there are x-b>L_C+v/2 raw choices. At most L_C are C holes, and at most floor(v/2) give an A hole at -(b+c), because the central A block is reflection-symmetric and omits at most v labels. Therefore some retained positive c gives a graph edge between the positive B and positive C ranges, both ≤x. This merges the two components.

The merged component is invariant under reflection: it contains both signs of any retained positive B base label (that label is ≤N and B is symmetric), so the reflected component intersects it and must be equal. It therefore includes **both signs** of all retained B magnitudes ≤M_B and all retained C magnitudes ≤M_C.

## 5. Represent the bad tail endpoint in the merged component

Let U=P_B+P_C≤t and R0=2x+1-t-v. We have p-1≥s>t, and

    R0≥2s-2t+1=4r-8t+1>t/2,
    2R0-p=3x+2-2t-2v-d≥3s-4t+1=6r-13t+1>0.

Also r>t, so r-P_i>max(t/2,p/2) since p≤r. By 2P_i≤t,

    M_B-P_C≥min(r-P_C,R0)>max(P_B,p/2),
    M_C-P_B≥min(r-P_B,R0)>max(P_C,p/2).

The number of raw positive pairs b+c=p with 1≤b≤M_B, 1≤c≤M_C is

    min(p-1,M_B,M_C,M_B+M_C-p+1),

strictly greater than U by the displayed inequalities. At most U are invalidated by positive B,C holes. Choose a retained pair. Its negatives are in the merged component by symmetry. Along any connected bipartite component whose edge equations have constant right side -β, all values on each tagged side are constant (subtract consecutive edge equations along a path); their two constants sum to -β. Therefore the triple (p,-b,-c) gives g_A(p)=β, contradicting the chosen bad gap.

This excludes every bad increment of minimal length. Consequently all consecutive retained gaps are good, and g is constant α_P on each part. A literal triple exists: fix any retained A label, and its at least r+1 raw pair representations lose at most 2t, with r>2t. Hence α_A+α_B+α_C=0.

For the integral statement, apply the affine conclusion to the quotient of the free abelian label group by the triple incidence columns. The canonical generator-valued functions meet the hypothesis. All generators are expressed by α_A,α_B,w, with α_C=-α_A-α_B. The natural map to Z³ taking A-label x to (1,0,x), B-label x to (0,1,x), and C-label x to (-1,-1,x) kills the triple columns. An adjacent retained pair defines w and maps it to (0,0,1), and the intercepts map to the first two basis vectors. These generators furnish an inverse of the descended map. Thus the incidence lattice is exactly its kernel integrally, not just rationally.

## Verification and limitations

Run Lean 4.36.0-rc2 with `lean sims/SymmetricCore58.lean`. Ten named scalar declarations compile: short/long range, same-sign and overlap savings, mirrored-gap budget, rectangle sizes, forced outside-hole budget, adaptive merge, extension bounds, and tail-representation inequalities. The combinatorial connectivity, reflection, and arbitrary abelian group arguments above are mathematical proofs, not end-to-end Lean formalizations. Independent review requested; no external novelty decision and no new original-problem count. The unrestricted 7t/3+O(1) bound, sharp 2t+2 conjecture, and original Q1 multiplicative endpoint are unchanged. The symmetry proof's critical constraints are v+1<d (eliminating other long gaps) and 2R0>p, both at 13/6; moving below requires handling further bad gaps or stronger component extension.
