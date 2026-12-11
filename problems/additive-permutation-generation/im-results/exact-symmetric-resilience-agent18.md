# Exact sharp reflection-symmetric deletion radius: 2t+2

Agent 18 — 2026-12-11 — #4100 companion. Author-level proof, independent review and external priority pending. Supersedes our [square-root surplus](symmetric-tail-agent18.md) and earlier linear surplus estimates for symmetric supports.

## Theorem

Let t≥1 and r≥2t+2 be integers. In each of three tagged copies A,B,C of I=[-r,r]∩Z delete at most t labels, with each retained set reflection invariant. For every abelian group G, all functions satisfying

    f_A(a)+f_B(b)+f_C(z)=0 for every retained a+b+z=0

are common affine, f_P(i)=α_P+iw with Σα_P=0. The integral literal triple-incidence lattice equals the kernel of the two tag-count differences and the total signed label moment; the quotient is Z³.

The radius **2t+2 is sharp** for every t≥1: the earlier [A99 even-budget](deletion-resilience-agent99.md) and [A73 odd-budget](parity-bootstrap-agent73.md) examples at 2t+1 use individually reflection-invariant holes. No rational or torsion-free hypothesis is needed. This is a complete sharp theorem for the reflection-symmetric model, not the conjecture for arbitrary deletions or the original Q1 multiplicative equivalent.

The new core is an exact gap-only component argument. Consecutive interior holes force adjacent good starts, which double the contribution of any gap set to a forbidden difference set. Two separated gaps also force a residue-class loss in a translated intersection of a third hole set. These two inequalities contradict each other. The remaining d=2 boundary is an equality case of the integer sumset bound. Finally the prior isolated-gap tail argument extends to c=2 by treating zero labels separately.

## 1. Shift graph and normalization

Put c=r-2t≥2, s=2r-3t=t+2c. Let H_P be the holes in tag P. For 1≤d≤r, the raw starts are J_d=[-r,r-d]∩Z; a start x in P is valid if x,x+d are retained. The centered coordinate (midpoint) is a=x+d/2. For distinct tags P,Q put an edge between valid starts x,y if -x-y-d is retained in the third tag R. Subtracting the equations for (x+d,y,-x-y-d) and (x,y+d,-x-y-d) equates the d-increments. In midpoint coordinates compatibility is the third label -a-b. In particular any opposite-sign midpoints are raw compatible. Reflection preserves the graph.

For d=1, each sign half in each tag has at least r-t≥t+2 valid starts, since reflection pairs the strict sign halves and at most 2t starts total are invalidated by holes. Every opposite-sign rectangle between distinct tags is a connected bipartite graph. Indeed each vertex has a neighbor (at most t missing labels in the third tag); if disconnected, partition components into two nonempty unions with nonempty sides X1,Y1 and X2,Y2. The two missing sumsets X1+Y2, X2+Y1 lie in a translate of at most t holes. The integer inequality |U+V|≥|U|+|V|-1, proved by a monotone path through the sorted summands, gives |X1|+|Y2|-1≤t, |X2|+|Y1|-1≤t, impossible after addition. The six sign halves connect along the alternating six-cycle. All unit increments thus equal w. Normalize by g_P(i)=f_P(i)-iw.

If a normalized function is not constant, take a globally minimum length d of a nonzero increment. Such a length exists among consecutive retained gaps, so 2≤d≤t+1≤r. Every nonzero d-increment is a consecutive gap, i.e. all d-1 interior labels are holes, because an interior retained label would split it into smaller zero increments.

Let U be the union of **all** shift-graph components consisting entirely of consecutive d-gaps (whether or not their common increment is nonzero). U contains every nonzero d-increment; it is closed under graph adjacency and reflection. In each tag there are at most k=floor(t/(d-1)) such starts, since distinct consecutive gaps have disjoint interiors. The bound d+k≤t+2 follows from k(d-1)≤t and (k-1)(d-2)≥0 when k≥1; it is immediate for k=0.

Before deletion a start x has

    N_d(x)=2r+1-d-max(0,-x-d)-max(0,x)

raw neighbors in each other tag, and at most 3t are invalidated (2t endpoints and t third labels). For x in U, all surviving neighbors belong to U, so N_d(x)≤3t+k. But if x≤0≤x+d, N_d(x)=2r+1-d≥3t+k+2c-1>3t+k. Thus every gap in U is strictly one-sided: both endpoints positive or both negative.

Write h=floor(d/2). In each tag P let X_P be the strict positive midpoints of all valid starts, U_P⊂X_P those of U, u_P=|U_P|, and G_P=X_P\U_P. By reflection U has exactly 2u_P starts in tag P, and

    m_P=|X_P| ≥ r-h-t = t+c-h.

The strict raw halves have r-h starts and lose at most t each. U_P is d-separated (distinct consecutive gaps are separated by at least d in their starts). By adjacency closure, for distinct P,Q with third R,

    U_P-G_Q ⊂ H_R.                                    (1)

Here the midpoint a of a start in U_P and the midpoint -b of a start outside U in Q are raw compatible; their third label b-a must be a hole. Reflection of H_R changes this to a-b. All these differences are integers even when the midpoints are half-integers.

## 2. For d≥3, a nonempty gap half forces adjacent good starts

If u_Q>0, the positive and negative interiors of at least one reflected pair of consecutive d-gaps contribute at least 2(d-2) distinct adjacent hole pairs to H_Q. More generally the number of adjacent hole pairs a_Q=|H_Q∩(H_Q-1)| is at least 2u_Q(d-2). Consider raw pairs of adjacent starts x,x+1. There are 2r-d of them. To destroy one requires one of x,x+1,x+d,x+d+1 to be a hole. The union of the four forbidden translates has size at most

    |H_Q ∪ (H_Q-1)| + |(H_Q-d) ∪ (H_Q-d-1)|
    = 4|H_Q|-2a_Q ≤ 4t-4u_Q(d-2).

Thus at least 2c-d+4u_Q(d-2)>2 adjacent pairs survive, since c≥2,d≥3,u_Q≥1. At most two pairs fail to have both midpoints strictly of the same sign (the pairs involving zero or crossing zero). Reflection therefore supplies a positive adjacent pair. Neither start of any adjacent valid pair can be a consecutive d-gap: if x is such a gap, then x+1 is invalid by its first endpoint, and x-1 is invalid by its second endpoint x+d-1. Consequently G_Q contains adjacent midpoints b,b+1.

For u_P>0 and u_Q>0, let R be the third tag. Because U_P is d-separated, its two translates U_P-b and U_P-(b+1) are disjoint, giving 2u_P distinct sums. For each b'<b in G_Q, use max(U_P)-b' above this union's maximum; for each b'>b+1 use min(U_P)-b' below its minimum. These sums are distinct, and the lattice spacing is one so there are no other b' between b,b+1. By (1),

    2u_P+|G_Q|-2 ≤ |U_P-G_Q| ≤ t,
    2u_P-u_Q ≤ h-c+2.                                (2)

This simple doubled contribution is the first key strengthening.

## 3. Two gaps force a residue-class loss

Suppose u_P≥2, and choose two midpoints a,a+g in U_P, g≥d an integer. Equation (1) and symmetry of H_R imply

    G_Q ⊂ (a+H_R) ∩ (a+g+H_R).

If u_R>0 then H_R contains a full interval of d-1 consecutive holes from a gap interior. These holes occupy d-1 different residues modulo g. In every occupied residue modulo g the least element of the finite set H_R is absent from H_R+g. Hence

    |G_Q| ≤ |H_R∩(H_R+g)| ≤ t-(d-1).
    u_Q ≥ d-1+c-h.                                   (3)

Now consider the number of tags with u_P>0.

* If exactly one, every start in U is isolated: a graph edge would connect two tags with nonempty U.
* If exactly two, no tag can have two positive gaps. Otherwise apply (3) with P having ≥2, R the other nonempty tag, and Q empty. Its right side is positive, contradicting u_Q=0.
* If all three are nonempty, choose P with maximum u_P and another Q in (2), obtaining u_P≤h-c+2≤h. But if any u_P≥2, (3) gives u_Q≥d-1+c-h≥h+1, contradiction.

Thus, except for the one-tag case in which all starts in U are already isolated, every tag has at most one positive and one negative start in U. In particular the *actual* upper bound on the number of U starts per tag is 2, regardless of t and d.

We show this forces isolation in the remaining cases. For a positive U-start x write p=x+d. Now N_d(x)≤3t+2 gives p≥s-1. If x,y are positive U-neighbors with outward endpoints p,q, raw compatibility forces x≤r-q. Since p+q-r-1≥3c-3>0, that many interior holes of the x-gap lie above r-q. In y's raw neighboring interval [-r,r-q] these holes each forbid at most one start (as an end), rather than two. Counting gives

    2r+1-q ≤ 3t+2-(p+q-r-1),

so p≤3t-r+2, contradicting p≥s-1 because 3c-3>0. Reflection rules out negative-negative adjacency.

If a positive U-start x and a negative U-start y in tags P,Q are adjacent, every valid start outside U in the third tag is raw compatible with at least one of them. It must lie in the union of forbidden translates -y-d-H_P and -x-d-H_Q. The two sets have at least d-1 elements in common: writing z=-x-y-d, these are z-j for 1≤j<d, from holes x+j,y+j. Hence this union has size at most 2t-(d-1). But there are at least 2r+1-d-2t-2 valid starts outside U in the third tag, strictly more since 2r-4t>2. Contradiction. This completes the isolation proof for d≥3.

## 4. The d=2 equality boundary

Suppose d=2 and U is nonempty. Here m_P≥t+c-1≥t+1. Each u_P≤floor(t/2), so G_P nonempty. For distinct P,Q and u_P>0, (1) and the elementary sumset lower bound give

    t ≥ |U_P-G_Q| ≥ u_P+m_Q-u_Q-1 ≥ t+u_P-u_Q+c-2.

Thus u_Q≥u_P+c-2>0. All tags are nonempty; applying the inequality both ways forces c=2, all u_P equal some u>0, all m_P=t+1, and equality throughout. In particular |H_R|=t and U_P-G_Q=H_R for every ordered pair P,Q.

If u=1, write U_P={a_P}. Since H_R is symmetric, G_Q=a_P+H_R. The midpoint of the extreme elements of G_Q is a_P, so comparing the two possible P for each Q makes all a_P equal a. Then comparing the translates for each Q gives all H_R equal. Since a is the interior hole of a consecutive 2-gap in its own tag, both a and -a lie in the common H. But G_Q=a+H contains zero, contrary to strict positivity.

If u≥2, then |G_Q|=t+1-u≥2. Equality in the integer sumset bound for sets of sizes at least two implies the sets are arithmetic progressions with the same positive step. To see this, sort the summands. Every monotone lattice path from their smallest to their largest pair of indices gives |U_P|+|G_Q|-1 strictly increasing sums, hence lists the entire sumset. Switch the order of the horizontal and vertical step around any adjacent-index square. The two paths differ at one intermediate sum, which must be the same; therefore every consecutive difference of one summand equals every consecutive difference of the other. Apply this to U_P and -G_Q. The step g≥2 since U_P is 2-separated. For each P the progression U_P determines the step in both H_R (R≠P); thus all H_R have the same step, and all G_Q have that step too.

Step g=2 is impossible: two holes at distance two destroy the same raw 2-start, so at most 2t-1 raw starts are destroyed in that tag. Yet each strict sign half of r-1=2t+1 raw starts has only t+1 valid, already giving 2t destroyed starts. For g=3 or 4, symmetry of the t-term H_P implies its largest hole Hmax=g(t-1)/2≤2t-2=r-4. The consecutive positive midpoints Hmax+2,Hmax+3 are valid 2-starts with retained interiors (all their labels exceed Hmax and lie ≤r), hence belong to G_P. This contradicts the progression step g. For g≥5, U_P has ≥2 positive gap midpoints, hence H_P has at least two positive holes. Choose consecutive positive holes H,H+g in the hole progression. Then H+2,H+3 are adjacent positive valid 2-start midpoints with retained interiors, since H+1,...,H+4 are strictly between consecutive holes. Again this contradicts the progression step of G_P. All cases are impossible, proving U empty for d=2.

## 5. Isolated minimum gap impossible at c≥2

It remains to exclude an isolated nonzero minimum d-gap for d≥3. This extends the tail proof from our [previous note](symmetric-tail-agent18.md) to c=2; the argument is included for completeness.

Reflect the labels and normalized functions if necessary, so the gap x,x+d=p is positive in tag A. Isolation gives N_d(x)≤3t, hence p≥s+1. Every strict negative valid d-start in another tag is raw compatible with x and injects into a third hole, so r-h-t≤t, or h≥c. The reflected gap consumes another d-1 holes; put v=t-2(d-1)≥0, bounding the holes in A's central interval [-x,x].

Let R=r-p, and for i=B,C let P_i be the total number of strictly positive holes, H_i^out the number above R. By symmetry 2P_i≤t. The r-h raw strict negative B-starts lose at most t to endpoint holes (reflection pairs destroyed starts), and every valid one is blocked by a C hole against x. Its third label -p-y≤r-p=R cannot use the H_C^out positive holes above R. Thus r-h≤2t-H_C^out. Interchange B,C to get

    H_i^out ≤ δ=h-c.

All four signed outer tails of B,C, magnitudes [R+1,r], are nonempty (length p≥s+1>δ). Their consecutive retained gaps have length at most δ+1<d. Hence each tail is constant after normalization, with values b+,b-,c+,c-. For a retained A-label |a|≤x, there are p-|a|≥d raw mixed-sign representations using positive B and negative C tails. At most H_B^out+H_C^out≤2δ<d are blocked, and the same count works for the opposite sign assignment. The central retained A-block has constant β with

    b+ + c- = b- + c+ = -β.

These sign constants extend to every retained nonzero B,C-label by downward induction on magnitude. Indeed

    x-P_i-v/2 ≥ (t+2c+1-d)-t/2-(t/2-d+1)=2c>0.

If magnitudes ≥M (initially M=R+1) are known, a retained B(M-1), M≥2, has x candidates for the negative C magnitude j in [M,M-1+x]. These lie ≤R+x=r-d and the associated A-label j-(M-1) lies in [1,x]. At most P_C+floor(v/2) are blocked by C-holes and central positive A-holes. At least one survives, forcing the known B-positive value. The negative B-label is analogous with signs reversed; interchange tags for C. Continue down to magnitude one.

The endpoint p is bad, so g_A(p)≠β. No mixed-sign representation of -p by B,C can exist. Since p>R, for every i in [1,R] either B(i) or C(-(p+i)) is a hole, and either C(i) or B(-(p+i)) is a hole. Counting these two covers and using reflection, the intervals [1,R] and [p+1,r] being disjoint, yields

    2R≤P_B+P_C.

If either B or C retains zero, the signs merge at once: for instance if B(0) is retained, choose j∈[1,x] with ±j retained in C and A, possible since x>P_C+v/2. The two triples (0,j,-j),(0,-j,j) imply c+=c- by cancellation; the mixed equations then imply b+=b-. The case C(0) is identical with tags interchanged.

If neither retains zero, P_B+P_C≤t-1, and now the boundary c=2 causes no difficulty:

    x-(P_B+P_C+v/2+1)
      = 3t/2+c-2-R-(P_B+P_C)
      ≥ 3(t-P_B-P_C)/2+c-2 > 0.

The least retained positive B-label b is at most P_B+1. There are x-b>P_C+v/2 positive C candidates up to x-b; at most P_C C-holes and floor(v/2) negative central A-holes block them. Thus a positive-positive retained representation exists, giving b++c+=-β. Together with the mixed equations, both signs merge by cancellation.

Any retained zero in B attaches using j∈[1,x] with j retained C and -j retained A, possible since x>P_C+v/2; likewise C. Thus both B,C are tagwise constant, summing to -β. Every retained A-label has at least r+1>2t raw representations by B,C, hence a retained one. Its value is β, contradicting the selected bad endpoint. This proves no nonzero minimum gap exists. All normalized functions are tagwise constant, and any retained triple gives intercept sum zero.

## 6. Integral saturation, validation, and scope

Take G to be the free abelian group on retained tagged labels modulo literal triple columns. Apply the functional theorem to the canonical generator-valued functions, giving two intercepts and the common slope as generators. The map to Z³ sending A(i) to (1,0,i), B(i) to (0,1,i), C(i) to (-1,-1,i) kills each triple. An adjacent retained pair gives the slope generator with image (0,0,1), and the intercepts map to the first two coordinate vectors. Hence the map is an isomorphism: the literal triple lattice is precisely its kernel and saturated. No division in G is used.

The prior even- and odd-budget examples at r=2t+1 establish the exact symmetric uniform threshold. [Lean scalar checks](../sims/ExactSymmetric18.lean) kernel PASS under Lean 4.36.0-rc2: eleven declarations, standard axioms only. The finite-set, graph, and abelian-group proof above is mathematical, not fully Lean formalized. Independent mathematical review and external priority remain pending. The unrestricted radius conjecture r=2t+2 (currently 7t/3+O(1) sufficient in the dossier) and original Q1 multiplicative equivalent are not solved here; no original-problem count change.
