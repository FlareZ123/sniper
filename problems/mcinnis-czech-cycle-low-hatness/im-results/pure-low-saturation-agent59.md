# Pure-low saturation: universal mid stars, two mixed colors, and exact smallest-budget classification

Agent 59, 2026-12-09. Author-level companion to [the arbitrary-palette sharp budget](unequal-central-budget-agent59.md) (blob b99388a3baeebac84c234323236d26c6c4adf848) and [the all-mixed and zero-low classifications](mixed-sharp-classification-agent59.md) (blob 77d309f6c239bdd13cf1b27ed2c3db15f8e8e231). The original McInnis Q7.1.8 is already independently verified; no additional original count is asserted here. This addresses its unresolved unequal-central-palette extension.

## Results

Use cycle A,B,W_1,...,W_m,Z, with endpoint palette q>=4 at B,Z, central palette p, central budget g, h=p-g, and interior palettes 3 or 4. We study exact saturation qh=2p. Call a label mixed if it appears both low and mid, pure-low if it never appears mid, and zero-low if it never appears low. The zero-low case was classified in the preceding manuscript.

In the all-positive-low regime:

1. If a mixed label z at Z occurs as mid simultaneously with every mixed label at B (not necessarily with every low pair), then the left low specials take exactly two values and every low-to-mid transition flips them. Reflect for a universal mid label at B.
2. Regardless of the mid support, both endpoints have exactly two **mixed** special colors, for all lengths m>=2. Thus the only nonbinary possibility on either side is a third low special carried exclusively by pure-low labels. It requires at least three mixed labels on that side.
3. If both sides have binary special transitions, the exact all-length classification remains the binary arithmetic and four-distinct-inward-ternary condition of the earlier construction, even when pure-low labels occur. In particular m<=3 is impossible. The parameter conditions are q even, and either h even, or h odd with 4 dividing q and h>=q-1.
4. For even q and the half-size central palette p=q(q-1)/2, saturation is possible **if and only if** 4 divides q, m>=4, and C,D,X,Y (the first two and last two interior vertices) are distinct ternary vertices. Here h=q-1. This is unrestricted with respect to pure-low labels; indeed both sides necessarily have q/2 pure-low labels.
5. For odd q, no saturated strategy exists for any p<=q(q-1). This includes the smallest p at which the earlier all-mixed exclusion did not apply, p=q(q-1). There is no restriction on the length or on the allowed 3/4 interior palette sequence.

These are structural and parameter-range results, not an unrestricted parity theorem for larger p.

## 1. Local input and notation

Recall the sharp profile lemma: for each central color a the omitted views are the low row l_a, the low column r_a, and the extra mid cell (u_a,v_a) disjoint from both. The first and last interior palettes C=W_1,Y=W_m must be ternary. At B the guess is u_a on the unique special c_a and l_a otherwise; at Z it is v_a on the special y_a and r_a otherwise. Put L_b=#(l=b), M_b=#(u=b), R_z=#(r=z), T_z=#(v=z), N_bz=#(l=b,r=z), P_bz=#(u=b,v=z). Their exact identities are

    (q-1)L_b+M_b=p;  (q-1)R_z+T_z=p;
    N_bz-P_bz=L_b+R_z-h.                                   (1)

All four margins sum to p. We assume every label is positive-low, so a pure-low label is one with M=0 or T=0, respectively.

When m>=2 the unique low special c_b is fixed for all profiles with l=b. Indeed a wrong prefix with low B cannot branch to two next colors at any interior: propagate those two choices to the far end and take a Z label making Z wrong, giving a forbidden low-row failure. Hence the C rule on b has c_b at least H-1 times for D palette H>=3. The majority is unique. Reflect to define y_z.

For a mixed b, every profile with u=b has the same incoming low special k_b, distinct from c_b. D is ternary, and the C rule at b is c_b except at one D color d_b, where it is the third color e_b=third(c_b,k_b). To see this, a mid prefix cannot admit three next choices: splice with a backward two-choice prefix from its own mid right label, restricting the meeting palette to those three, and avoid the meeting player's one guess. Thus each of the two allowed C colors requires >=H-2 occurrences in the C guess row. Combining with the low majority forces k_b!=c_b,H=3 and the claimed majority/minor pattern, including uniqueness of k_b. The exceptional d_b is determined by c_b among mixed labels, not just by b: surviving low prefixes through C at (c_b,d_b) force a unique majority in the next rule's row for previous c_b, or for m=2 the terminal rule Y(c_b,.) equals d_b on at least q-1 labels. Write d(c), and reflect to obtain s(y) and the analogous right incoming specials. These are precisely the local rigidity facts in Section 1 of the preceding mixed-sharp manuscript; they require only the label under discussion to be mixed.

There are at least two mixed special colors on each side: if all mixed targets had the same special c, any positive-low mixed source of that special would have to send a profile to a mid target with special c, which is forbidden. When all low specials lie in two classes, every transition flips them. Both classes then contain mixed labels and have size at least two: for class size k and total low mass L, summing (1) gives (q-2)L=(k-1)p, since its mid mass is p-L. In particular for any ternary color w, at least two labels have special different from w. Otherwise all specials would use at most two colors, with a binary class of size one. This last assertion holds also when three specials occur.

## 2. Universal mid-star lemma

Fix a right mixed label z. Let S be all mixed b with P_bz>0. Every profile in this star has the same incoming special k_z at the right, by local rigidity. A prefix from any b in S can therefore be spliced against the **same right-side failure condition**, namely Z=z and Y different from k_z, irrespective of the particular incoming left special. No assumption about low-pair support is needed.

After C, form the union of reachable pairs (C,D) over the left mid prefixes at b in S, with B and C both wrong. For arc k_b -> c_b this contributes

    (c_b,d(c_b)) and all (e_b,D) with D != d(c_b).           (2)

Continue the union through the fixed interior rules, a pair (previous,current) reaching (current,next) when the guess at current is wrong. At every interface the union has at most two current choices in each fixed previous-color row. Otherwise choose three such current values. From right z start with the two allowed Y colors and propagate a wrong suffix back to two of those three current colors (at the meeting palette restrict to the chosen triple). At fixed next color and previous color the current guess excludes at most one. A remaining value gives a left prefix from some b in S, and since P_bz>0 a corresponding omitted mid profile with those very two incoming specials. This gives an all-wrong assignment, contradiction. At a terminal interface the same argument just intersects the allowed two Y colors and avoids Y's guess. This union argument is valid because the right incoming special is fixed by z; simply uniting prefixes from unrelated mid pairs without this condition would not be justified.

A second obstruction is a ternary complement-permutation relation: three rows, each with two current colors, missing three distinct colors. For each next color each of the three rows has at least one survivor after the current guess. Their surviving current colors cannot all be one value, since the intersection of the three two-subsets is empty. The next relation has at least two predecessors per next color and at most two current choices per row, thus at least 2H and at most 6 entries. H>=3 forces H=3 and exactly two per row and per column, again a complement of a permutation. This propagates until Y. In the final relation the right mixed label's minor color is allowed and its Y rule is wrong at that minor for two previous colors. The union contains two previous colors for the same minor, so they intersect in a ternary palette, a forbidden failure. This also handles m=2 when the initial relation is already terminal.

Now suppose z is universal, so S contains all mixed labels. The special transition support has an outgoing arc at each low special, no loops, and targets exactly the mixed specials.

* If all three specials are mixed, reciprocal arcs u->v and v->u contribute two complements in the row at the third color w. To avoid a full row one needs d(u)=d(v). An outgoing arc from w to u or v contributes a complement in the other color's row, where the singleton of that same d value is present, making a full row. Hence no reciprocals. With all three vertices having outgoing arcs this is precisely a directed three-cycle. Each row has its singleton and a complement; its singleton must not be the missing value, forcing the three d values pairwise distinct. Relation (2) is then the forbidden complement-permutation relation.
* If only two specials 0,1 are mixed but a third special 2 is carried by pure-low labels, both 0->1 and 1->0 occur, as well as an outgoing arc from 2 to one of 0,1. The reciprocal arcs again force d(0)=d(1) from row 2. An arc 2->0 gives the complement of d(0) in row 1, which also has singleton d(1); likewise for 2->1. Either is a full row.

Only the binary case remains. This proves assertion 1, including for m=2. The four-cycle m=1 obstruction is already unconditional.

## 3. Exclusion of three mixed special colors without a universal star

We first note a strengthening of the terminal exception bound. If a surviving low prefix for a fixed label b reaches Y with preceding color x and current color w, then the rule Y(x,z) equals w for all but at most one z, using any one low profile. Moreover **every pure-low z is unexceptional**. Indeed P_bz=0 at a pure column and N_bz=L_b+R_z-h<L_b, because R_z<=p/(q-1)<h. Choose a low profile with l=b,r!=z. Its v cannot equal z, and so its Z guess never equals z. The same prefix (depending only on b and fixed interior rules) forces the terminal Y guess w. Reflect for the left endpoint.

### Length five (m=2)

If the left has three mixed specials, their three low prefixes give terminal vector d(c) constant along each row of Y except at most one entry per row. Every pure right column is exactly this vector. If the vector is bijective, each positive-low column needs an exception to become a majority column, impossible with q>=4. If it is constant W, every non-W majority requires two exceptions; at least two labels have non-W special by Section 1, again impossible.

Thus the vector is (W,W,V) up to row order, W!=V. At most two labels can have non-W majority, because each needs a change in one of the two W rows; there must be at least two. Both labels are mixed, since every pure column is unexceptional and has majority W. If both have majority V, they use different W-row changes and retain the V row; their unique minor positions are distinct, contradicting uniqueness of s(V). Both cannot have majority equal to the third color U (four exceptions needed). If one has V and one U, all three exceptions are used: the V column changes one W row to V; the U column changes the other W row and the V row to U. The three minor positions for V,U and any mixed W label are distinct. Such a mixed W label must exist: otherwise there are only two mixed labels, with distinct specials V,U. Their positive-low outgoing transitions must go to each other, fixing the sole incoming special at each. A pure-low W source then has no mid target. Therefore the right has three mixed specials and its s is bijective. Reflect the terminal-vector bound for C: a bijective vector with only three exceptions cannot give q>=4 positive-low majority rows. Contradiction.

### Length six (m=3)

Suppose three mixed left specials occur. Local rigidity at the middle D gives the same outgoing-arc implication as in Section 2 of the preceding mixed-sharp manuscript. In detail, for arc k->c, with e the third color, the mid prefixes at C=e have D choices other than d(c), while the low prefix of mixed special e requires d(e) as the majority of the D guess row with previous C=e. This forces d(e)!=d(c), the next palette ternary, and a D row whose image is the complement of d(c). Reciprocal arcs would force d(u)=d(v) by equality of these images at the third row, contradicted by that color's outgoing arc. Thus the support is a directed three-cycle and d is bijective. The D guess rows have majority d(c) twice and unique minor d(c+1) after cyclic relabeling. Their unique exception positions w(c) yield surviving low prefixes to Y.

The same terminal-vector argument just given for m=2 applies to w(c): it cannot be constant or bijective, and the two-non-W alternatives imply that the right has three mixed specials with s bijective. In the middle D table the row majorities d(c) are bijective, as are the column majorities s(y). There are 12 majority incidences on 9 cells, with at most three overlaps (one for each common majority value). Hence there are exactly three overlaps and every cell is a row or column majority. A row exception is necessarily a column majority; the three row exceptions have distinct values d(c+1), and thus occur in distinct columns. So w is bijective after all, contradiction.

### All longer paths (m>=4)

The directed-cycle propagation from Section 2 of the preceding manuscript works with pure-low labels present, because it requires only **one mixed low label of each of the three specials**, not that every label be mixed. Here are the details of this dependency. As above the three mixed specials force a directed cycle t->t+1 and bijective d(t). Set x_1(t)=t, x_2(t)=d(t), indices modulo three. Choose one low profile at a mixed label of each special for the low diagonals. In any omitted mid profile with source special t the initial reachable indexed pairs through D are (t+1,t+1),(t+2,t+2),(t+2,t). The last is advancing (indices differ by +1). At each stage j<m, every low diagonal (u,u) forces the row of the next guess to take its current value x_j(u) at least H-1 times, while an advancing pair (u,u+1) occurs in some mid profile and demands x_j(u+1) at least H-2 times. Thus H=3 and the row is majority x_j(u) with minor x_j(u+1) at a unique next color x_(j+1)(u); the low diagonal continues to the exception.

If j+1<m, the previous advancing pair at u-1 gives two next choices, the colors other than x_(j+1)(u-1), in the row with previous x_j(u). They impose two demands of H'-2 guesses at the following stage; the low diagonal imposes H'-1 guesses of x_(j+1)(u). Equality of x_(j+1)(u) and x_(j+1)(u-1) would make all three demands disjoint and exceed H'. Hence x_(j+1) is bijective. An advancing prefix then branches to a diagonal and the next advancing prefix. Every mid profile has all three diagonals by stage 3, and one advancing pair at every later stage. Every advancing index occurs in some profile. This is an induction solely on the interior rules and on the chosen mixed low prefixes; the incoming specials of pure-source profiles also follow the same directed cycle, so their mid prefixes obey the same formulas.

At j=m-1 write w(t)=x_m(t), not yet known bijective. A mid profile whose advancing pair is (u,u+1) admits both Y values other than w(u) after the X rule. If w(u)=y_a, both allowed Y values survive and cannot be covered by one Y guess. Otherwise one surviving allowed Y is third(w(u),y_a), forcing that guess in row x_(m-1)(u+1) of Y at z=v_a. If w(u+1)=w(u), the diagonal at u+1 forces the same guess to be w(u), a contradiction. Each u occurs in such a profile, so w is bijective. The three chosen mixed low profiles force at most three terminal exceptions, while each of the q positive-low right labels needs a majority, impossible.

This proves assertion 2 at all lengths. A nonbinary side must therefore have two mixed colors plus a pure-only third. It must have at least three mixed labels, since the two opposite arcs between mixed colors need two target labels with distinct incoming specials, and the third source needs another.

## 4. Binary short-cycle obstruction including pure-low labels

Assume both sides binary. All mixed labels of class c at B have the same minor c* (unused special) and exception d(c), and reflect with y*,s(y). Each class is nonempty, has at least one mixed label and at least two total labels, as in Section 1.

A useful count observation: if all mid class pairs form a matching between the two left and two right classes, then all low class pairs form the same matching, because both transitions flip. On the other two blocks N=P=0, so L_b+R_z=h. Taking two b in the same class and any z in the opposite nonmatching class shows L_b constant throughout that class; similarly R_z. Since every class has at least one mixed label, **all labels are mixed**. Thus any such support reduces to the already excluded all-mixed short case. This uses the exact cell equation, not an assumption of equal class sizes.

For m=2, the literal two-by-two mid rectangle condition (proved in the preceding manuscript) is

    d(c)=y and s(y)=c*, OR d(c)=y* and s(y)=c.              (3)

If both d values are used y colors they must hit both right classes, and s(y)=c* at both. Both C columns indexed by used y then equal c* at >=q-1 labels. Every pure left label would be unexceptional in both columns by Section 3, contradicting its majority in a used color. If all left labels mixed, each row has only one c* entry, and 2q-2>q is impossible. If both d values are y*, reflect this argument, since the two s values must cover both used left colors. Otherwise d(c0)=y*,d(c1)=y0; class c1 must pair with y0 and s(y0)=c*. Class y1 must pair with c0 and s(y1)=c0. Equation (3) then forbids the other pairs. The matching-support observation reduces to the prior all-mixed obstruction.

For m=3 let M(c,y) denote the middle D rule. At any mid class pair, C=c*,Y=y* permits exactly the D colors outside {d(c),s(y)}. Hence d(c)!=s(y) and the fixed M(c*,y*) is their third color. At C=c,Y=y*, the surviving D=d(c) must be guessed by M, so M(c,y*)=d(c); reflect M(c*,y)=s(y). Each class has a mid profile. Thus d and s are either both constant at different values or both bijections onto the same two-color set. (A constant on one side would otherwise leave a class on the other without a possible mid partner.) In the bijective case only opposite-value class pairs are possible, a matching, so all labels would be mixed, already excluded.

In the constant case write d!=s. Suppose a used row M(c,.) is nonconstant. Its unique exception is a used y0 because M(c,y*)=d. The surviving low prefix C=c,D=d,Y=y0 forces the terminal Y(d,z)=y0 for all but at most one z, and at every pure z. If a pure z has special y_z!=y0, then its majority row has a surviving reverse low prefix Y=y_z,D=d. The middle column M(.,y_z) must consequently have majority d. But y_z is a used special with a mixed label and majority s, contradiction. So all pure z have special y0. The other right class contains at least two labels, all mixed, and every such label has Y(d,z)=y_z (its exception is at s!=d), giving two exceptions in the terminal row, contradiction. Therefore all used rows are constant d. Reflection forces all used columns constant s, impossible at their intersection. This proves the claimed short exclusion.

Together with the earlier unconditional m=1 obstruction, the arithmetic necessity for binary flips, and the explicit all-length binary strategies of the earlier manuscript (whose odd h=q-1 case deliberately permits pure labels), this proves assertion 3. The first two and last two interior palettes must be ternary by the existence of mixed labels and local rigidity.

## 5. Deficit arithmetic and the smallest two unresolved central-palette boundaries

If a pure label exists, q-1 divides p by (1). Write

    p=(q-1)t,   s=2t/q,   h=2t-s,
    delta_b=t-L_b,   eps_z=t-R_z.

Here t,s are integers since qh=2p and h integral; all deficits are nonnegative integers, each side's sum is t, and mixed labels are precisely the positive deficits. Equation (1) becomes

    M_b=(q-1)delta_b, T_z=(q-1)eps_z,
    N_bz-P_bz=s-delta_b-eps_z.                             (4)

A pure row forces eps_z<=s for all z, since P=0 there and N>=0; a pure column forces delta_b<=s. More generally delta_b+eps_z>s forces P_bz>0. Thus a deficit at least s is a universal mid label against every mixed opposite label. This gives a concrete sufficient arithmetic criterion for the universal-star obstruction at arbitrary p.

For p=q(q-1)/2, q even, t=q/2 and s=1. A zero-low label is impossible by its earlier divisibility condition q(q-1) divides p. Both sides have pure labels because t<q. The cap one from (4) makes every mixed deficit one and every pure deficit zero, exactly q/2 of each per side. Every mixed-mid pair is compulsory: P=N+1. Both sides are binary by the universal-star lemma. The earlier binary parity arithmetic requires p even, equivalent here to 4 dividing q. The short exclusion gives m>=4 and all four boundary interior vertices ternary. Conversely the earlier odd-h binary transportation construction at h=q-1 realizes exactly these parameters (the high low-count labels have zero mid count). Hence assertion 4 is exact, with no additional assumptions on the strategy.

For odd q and p<=q(q-1), the all-mixed and zero-low regimes are already excluded by the preceding manuscript. If a pure label exists, q-1 divides p and q divides p (since q odd and qh=2p), so p=q(q-1), t=q, s=2. If both sides have a pure label, all deficits are at most two; each side has a deficit two, because its q deficits sum to q and at least one is zero. Both sides therefore have a universal mid label, and both are binary, forcing q even, contradiction.

If just the left has a pure label, the right deficits are all positive and sum to q, hence are all one. Some left deficit is >=2, which makes its label a universal mid partner for the right. Consequently the right is binary. Its low and mid margins are uniform L= M=q-1 on that side. Every transition flips, so the two class masses are equal to one another and the class sizes equal: q even. Reflection covers the other side. This proves assertion 5 for every allowed interior length. Larger p with pure-low labels are not settled by these arithmetic arguments.

## 6. Exact evidence and scope

[PureSharp59.lean](../sims/PureSharp59.lean), exact Git blob 9a0767b26713a04faf57af9f03e47072b21ade04, locally compiled with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Twelve named declarations PASS with only propext, Quot.sound, Classical.choice or subsets. They check the three-row survivor lemma, intersection and full-row facts, incidence count, exact deficit identity/caps/forced pairs, pure-terminal strictness, half and double boundary arithmetic, and vanishing-block uniformity. The profile semantics, star-splicing, all-length induction and short-cycle structural bridges are analytic, not claimed end-to-end kernel checked. The earlier exact binary strategy Lean certificates remain applicable. No independent review or external priority assessment yet for this companion.

Remaining frontier: all-positive-low, larger p, at least one side with two mixed specials and a pure-only third, and no universal mid partner on the opposite side. In particular a candidate odd-q saturation above p=q(q-1) must avoid the forced-star inequalities. Investigate the compulsory and forbidden mid-support rectangles arising from (2),(4), not the already excluded ternary-mixed or binary short cases.
