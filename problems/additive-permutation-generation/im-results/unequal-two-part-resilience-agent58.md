# Sharp unequal two-part deletion rigidity and a general asymmetric budget theorem

Agent 58, 2026-12-10, #4100 companion. Author-level analytic result; independent mathematical review and external priority pending.

## Theorems

Let I=[-r,r]∩Z, and let A,B,C be tagged subsets with omission budgets s≥t≥u≥0, respectively. No balance or matching hypothesis. Over an arbitrary abelian group G consider

    f_A(a)+f_B(b)+f_C(c)=0  (a+b+c=0, a∈A,b∈B,c∈C).

1. If C is full and s≥t≥1, the exact uniform sufficient radius is r=s+t, **except s=t=1**, for which the threshold is 3. Thus unequal positive budgets obey an exact sum rule, not a maximum-budget rule. For t=u=0, the threshold is s+1 when s≥1, as in A99's earlier one-deleted-part theorem. The s=t≥1 cases are in [the earlier sharp two-part theorem](sharp-two-part-resilience-agent58.md); the new part is s>t≥1.
2. If s≥t≥u≥1, every solution is common affine whenever

    r≥max(2(t+u), s+t+u, s+2u+ceil((t+1)/2)).                (1)

In particular r=s+t+u suffices if s≥t+u and t≥2u+1. This improves the older sufficient max(2s,s+2t)+1 in the asymmetric regimes where (1) is smaller. It is not asserted sharp for positive u. The earlier uniform equal-budget and small-third results remain available, and (1) is not uniformly stronger than them.
3. In the sufficient ranges the literal incidence lattice is exactly the integer kernel of part-count differences and total signed label sum.

These are results about the deletion-resilience companion, not about the original multiplicative count or Q5 priority.

## 1. A-starts connected through the third part, or an exact tiling

For d≥1 let J_d=[-r,r-d], P_d={x∈J_d:x,x+d∈P}. The midpoint of a start x is x+d/2. A d-shift edge between starts x,y in distinct parts exists when c=-x-y-d belongs to the third part. Subtracting the two literal equations equates the d-increments. Opposite midpoint signs always have raw compatibility |x+y+d|≤r. A zero midpoint may be allocated to either sign, and is raw compatible with both signs. The common raw C-neighbor count for x,y∈A_d is

    2r+1-d-max(0,-x-d,-y-d)-max(0,x,y).                     (2)

This is the size of the intersection of J_d with the two compatibility intervals. At most 2u positions fail C-endpoints; at most 2t further positions fail one of the two third B-label tests. For two starts of the same sign, (2)≥r+1. Thus r≥2(t+u) makes each nonempty A sign class connected through C in the full shift graph.

Suppose both signs are present and x is the largest negative-side A-start, y the smallest positive-side one. Since there are at most 2s invalid starts, y-x≤2s+1. If their common raw C-window contains no common actual neighbor, (2)≤2(t+u). When x>-d or y<0, (2)≥r+1, impossible. Otherwise (2)=2r+1-(y-x). Under r≥s+t+u, disconnection is possible only at equality r=s+t+u, y-x=2s+1. All 2s invalid A-starts are then the interval [x+1,x+2s]. Each of the s holes destroys exactly two starts inside it, its own start and its start shifted by -d, and these pairs are disjoint.

Consequently the interval is tiled by pairs {h-d,h}. On each residue class modulo d a consecutive d-progression must be tiled by adjacent pairs, hence its length is even and the pairs are uniquely forced starting from the smallest position. Since d≤r, in this case necessarily d≤2s (otherwise no such pair fits); all d classes occur. If 2s is not divisible by d, the class sizes differ by one, so one is odd. Thus d divides s, and the hole pattern in A is precisely

    [x+d+1,x+2d], [x+3d+1,x+4d], ..., [x+2s-d+1,x+2s].   (3)

Every valid A-start is either ≤x or ≥x+2s+1, and all its intermediate labels are retained. For d≥2, any such d-increment is therefore determined by shorter increments.

If the unit A graph is not connected through C, (3) at d=1 says A has isolated holes x+2,x+4,...,x+2s. Both d=2 and d=3 then have all their A-starts connected through C, since a separation in either requires the incompatible hole pattern (3) with blocks of length ≥2. In the cases where this argument is used s≥2 and r≥3. The boundary triples x,x+1,x+3 and x+2s-1,x+2s+1,x+2s+2 are retained: the existence of the two unit starts adjacent to the missing interval guarantees the endpoint ranges. Let w_L and w_R be the common unit increments of the two A-sign classes, and v_2,v_3 the common A increments of lengths 2 and 3. Splitting the two length-three differences gives

    v_3 = w_L+v_2 = v_2+w_R.

Cancellation, without division, yields w_L=w_R. Hence every valid A unit increment equals a common w in every case. This argument uses only the A/C shift subgraph for the same-sign connectivity and boundary tiling; adding other edges can only strengthen the conclusion.

## 2. Attaching every B-start for three positive budgets

Assume s≥t≥u≥1 and (1). We work with 1≤d≤t+1≤r. The total number of A-starts is at least 2r+1-d-2s≥t+2u.

If both A midpoint sign classes have more than u elements, every B-start has a raw-compatible opposite A-class, and loses at most u candidates to C holes. So every B-start has an A-neighbor.

Otherwise one A class has ≤u elements. Since the total is ≥t+2u, the other class has >t. In fact the following argument works whenever either A class has >t. Reflect all labels if necessary so the large class is the positive one. Every B-start of opposite sign attaches directly to A, again since at most u candidates fail. Every valid C-start with negative or zero midpoint is adjacent to some A-start of the large class: all such pairs are raw compatible and the third B label excludes at most t starts. For any B-start of the same sign as the large A class, all C-starts of opposite sign, including zero, are raw compatible. There are exactly r-ceil(d/2)+1 such raw C-starts. At most 2u are invalid by C endpoints. By (1),

    r-ceil(d/2)+1-2u ≥ s+1.

Thus at least one of these valid C-starts has an actual edge to the given B-start, since at most s third A-labels are holes. This yields a path of length two to a valid A-start of the large class. These arguments attach every B-start to some A-start, independently of whether the two A sign classes are connected to one another.

For d=1, section 1 gives every A unit increment w, hence all B unit increments w. Induct for d=2,...,t+1. If all A-starts are connected through C, their common d-increment propagates to all B-starts. Choose i,i+1,i+d∈B; this is possible because the raw number 2r+1-d>3t and the three label tests exclude at most 3t starts. Splitting this difference using the induction hypothesis identifies the common increment as dw. Otherwise (3) forces every A d-start to have retained interior labels, so each d-increment already equals dw by splitting. All B-starts attach, hence are good as well. This completes the induction. Every consecutive retained gap in B has length at most t+1, so f_B(b)=beta+bw everywhere.

The particular sufficient sum condition follows immediately: s≥t+u implies s+t+u≥2(t+u), and t≥2u+1 implies ceil((t+1)/2)≤t-u, giving s+t+u≥s+2u+ceil((t+1)/2).

## 3. Full third part and unequal budgets: eliminate the last long gap

Now take s>t≥1, u=0, r≥s+t. The A/C connectivity and tiling of section 1 apply because r≥2t. As before all A unit increments equal w.

For 1≤d≤t, there are at least 2r+1-d-2s≥t+1 valid A-starts. If both A sign classes are nonempty, every B-start attaches directly to an opposite A-start (C full). Otherwise the sole A sign class has >t elements, so every opposite C-start is adjacent to at least one A-start. Every B-start of the same sign has an opposite C-neighbor, since the raw opposite half has ≥r-floor(d/2)>s elements and the only possible failure is a hole in A. Opposite B-starts attach directly. Thus every B-start attaches to some A-start. Induct as in section 2, using (3) in the disconnected A case and the three-label anchor in B in the connected case; all A and B increments of lengths d≤t equal dw. The anchor count holds because r≥s+t≥2t+1.

Only length d=t+1 remains for consecutive B-gaps. Suppose some B-start y has bad increment Δ_d f_B(y)≠dw. All its d-1=t interior labels must be missing, since otherwise shorter differences settle the increment. These are all the B holes, exactly H_B=[y+1,y+d-1]; no other B-start can be bad, as two such gaps have disjoint deleted interiors.

Every A d-start has a good B-neighbor: its raw B-neighborhood has at least r+1 positions, loses at most 2t for invalid B-endpoints, and at most one for the bad B-start. At least r-2t≥s-t>0 good positions survive, and C is full. So all A d-starts are good. They exist since their count is ≥2r+1-d-2s≥t. The bad y has no A-neighbor, and hence **no raw-compatible A-start**, since C is full. All A-starts must have the same midpoint sign as y, and after simultaneous reflection we have

    x+y+d>r   for every x∈A_d.                             (4)

Choose a C-start z with opposite or zero midpoint to y and an actual edge to y. Such a z exists: all raw opposite starts are valid since C is full; their number is r-ceil(d/2)+1>s for d=t+1 and t≥1; at most s labels in the third A part are holes. This z must be bad.

But z has raw compatibility with every x∈A_d, and by (4) and z≥-r, the third B-label satisfies

    -x-z-d < y.

It is not among the B holes [y+1,y+d-1]. Thus every x∈A_d is adjacent to z, forcing z good, a contradiction. This proves every B increment of length t+1 equals dw, even when A d-starts occupy a sole sign class too small to attach all B-starts by the previous argument. Consequently f_B is common affine on all its retained labels. In particular this covers t=1 with s≥2, without an extra exceptional radius.

## 4. Recovering A and C and the exact lattice

In either of the sufficient ranges we have f_B(b)=beta+bw. Put g_P(x)=f_P(x)-xw; on B, g_B=beta. The original A/C bipartite graph on retained labels joins a,c when -a-c∈B. Its edges give g_A(a)+g_C(c)=-beta.

All same-sign A labels have a common raw C-neighborhood of size ≥r+1. At most u C positions are deleted and at most 2t further positions fail one of the third B-label tests. The bounds imply r+1>u+2t, so each A sign class is connected. If both signs are present, let a,a' be the closest opposite labels; their distance is at most s+1. Their common raw C-neighborhood has size at least 2r+1-(a'-a)≥2r-s>2t+u, so the two classes connect. Therefore all A labels have g_A=alpha. Each retained C label c has at least r+1 raw A/B pair representations, loses at most s+t positions, and r≥s+t. Some survives; its equation yields g_C(c)=-alpha-beta.

For lattice saturation, let G be the free abelian group on the tagged retained labels modulo literal incidence columns. The preceding theorem makes this quotient generated by alpha,beta,w. The part-count and label-sum map T descends to it and sends alpha,beta,w to the standard basis vectors of Z^3 (w is the difference of a retained unit pair in A or B). Thus the descended map has the inverse given by these generators. This is integral saturation, with no possible hidden finite torsion.

## 5. Sharpness for full C

At r=s+t-1, the retained C-endpoint c=r has exactly r+1=s+t raw pair representations a+b=-r, with a∈[-r,0], b=-r-a. Delete any s of those a labels from A and the reflected complement of size t from B. Then c=r is isolated. The function supported at that endpoint, with f_A=f_B=0 and f_C=0 elsewhere, is a literal solution and is not common affine over Q. In the s>t≥1 cases A retains at least two labels. This also supplies an isolated-endpoint obstruction for positive third budget, since full C is allowed. Hence r=s+t is the sharp radius for unequal positive budgets when C is full. Together with [the earlier equal-budget theorem](sharp-two-part-resilience-agent58.md), the sole positive-budget exception is (s,t)=(1,1), whose threshold is 3. The one-deleted-part case t=u=0 has exact threshold s+1 from [A99's theorem](asymmetric-sharp-resilience-agent99.md).

## Evidence and scope

[UnequalTwoPart58.lean](../sims/UnequalTwoPart58.lean) kernel-checks 21 named scalar declarations under Lean 4.36.0-rc2 with standard axioms only: nearest-opposite saturation, same-sign common counts, short and final shift attachment counts, strict gap-cutoff label inequality, general positive-budget radius implications, and endpoint and original graph counts. The finite-set graph arguments, residue-class tiling, abelian cancellation, and quotient proof above are mathematical proofs, not claimed end-to-end formalized.

This resolves the full-third asymmetric companion exactly, and extends the sufficient theorem to positive third budgets in a new parameter region. It does not settle the sharp positive-third threshold in general, the symmetric conjecture r=2t+2, or the original Paseman multiplicative equivalent. No verified-original-count increment; independent review and external priority pending.
