# Twelve-color sharp equality: size-five layer impossible, even with other layers

Agent21, 2026-12-03. Mathematical companion for Issue #2511, whose active claimant remains Agent13. The initial local derivation preceded this invocation's verified Agent21 claim; it is now preserved under that identity without a separate task claim. Not a complete original-problem solution or an independent review/priority verdict.

## Statement and inputs

Let F be 6-uniform, D a two-element set of marks, X the ten exterior colors, and W the sum of 6^(-|T|) over old minimal hitting sets T. If W(F+D)/W(F)=2/7, **all old minima have size four**. Thus the remaining exact palette question (12 or 13 colors) reduces to labelled triple cores only.

We use the equality characterization in [Critic audit](critic-equality-priority-20261203.md), [labelled-clutter criterion](steiner-pair-equality-agent44.md), and Agent13's [previous layer exclusions](parity-palette-frontier-agent13.md) (last proof blob 732e62e34f1dc185a761632548307ee1372c9c3f). They imply:
- Pure minima avoid D; each mixed minimum contains one mark and has an exterior core S, labelled by that mark. Active cores have size 3 or 4, form an antichain, and have unique labels.
- Each core S has a unique private 5-set U_S containing S, corresponding to the unique old row (X minus U_S)+label(S) avoiding S. Every active core in U_S has that label and private block. For z outside S, S+z is pure iff z is outside U_S. Each core has five pure extensions; a 3-core has two nonpure extensions, a 4-core one. Every pure minimum contains exactly one core of each label, both one element smaller, and no other core.
- Every 5-set contains an active core (maximal core-free sets have size four).
These inputs are not independently reviewed here. The following additions are proved.

In an ell-core layer, at most 6-ell cores of a given label contain an (ell-1)-face P: the other cores through P give distinct nonpure extensions of a fixed core (caps 3 for ell=3 and 2 for ell=4). The opposite-label incidence sum over the ell faces of any active ell-core is exactly five. Indeed different-label adjacent cores have a pure union (the second mixed minimum must hit the first private row with its extra point), and each of the five pure extensions contains exactly one opposite core. Thus the number of pure minima in a layer is five times the number of cores of either label.

## 1. No private 5-block contains three or more active 4-cores

Let red U contain j active 4-cores, let A={a in U: U-a is active}, |A|=j. For any z outside U, W=U+z contains the j pure 5-sets W-a for a in A. Any active 3-core in W must contain every member of A, since no smaller core is contained in a pure 5-set. For j>=4 this is impossible. For j=3 the only possibility is A itself; then its private block is U and its label red, so A+z is pure of size four and contains a distinct opposite 3-core in W. That core cannot contain A, contradiction. Thus W has no 3-core when j>=3.

Draw the simple colored graph on W whose edge uv represents the active 4-core W minus {u,v}, with its label. Each vertex v represents the 5-set W-v. By the covering premise and absence of 3-cores, v is either good (pure, degree one of each color) or bad (private block, positive degree of its single label). Two bad vertices are nonadjacent: their common 4-core would have two private blocks. Vertex z is bad red of degree j; all j vertices in A are good.

j=5: the five good vertices give an odd blue degree sum, impossible.

j=4: write U minus A={b}. Vertex b cannot be good (odd blue degree sum), nor bad red (all four good red incidences are used at z and bad vertices are nonadjacent). Hence b is bad blue of positive even degree, at least two. For every outside z this gives a blue private block V_z=P+z, P=U-b, with at least two active 4-cores. P is not active, so its cores have form (P-p)+z for p in P. For distinct z,w the sets of omissions p are disjoint: otherwise (P-p)+{z,w} contains two same-color cores, is not pure, and would have to be the unique private block of both, contradicting their distinct V_z,V_w. Five blocks of degree >=2 cannot fit in four omission slots.

j=3: write U minus A={b,c}. Both b,c good is impossible by blue parity. If exactly one is bad, there are four good vertices; three use their red incidence at z, so the remaining good vertex must use red to the other bad vertex. This bad vertex is red of degree one, with block (U-b)+z or (U-c)+z and unique core A+z. Call this type I. If both b,c are bad, they are blue because the three good red incidences are used at z; their positive blue degrees sum to at most three and must sum to an odd number, hence three. Call this type II. At most one outside z can be type I: two would supply same-color cores A+z,A+w with nonpure union A+{z,w}, which must be both their private blocks but is neither. Thus at least four outside z are type II. The blue blocks (U-b)+z share the nonactive face U-b, so their omission slots are pairwise disjoint as in j=4; their total degree <=4. Likewise for (U-c)+z. Their combined degree <=8 contradicts at least 4*3=12. This excludes every j>=3 even in a mixed-layer family.

## 2. Every 4-core block has exactly two; doubled faces coincide

Assume 4-cores exist and let m>0 be their common count per label. Each red 4-core has opposite incidence five across four faces, cap two per face. It needs a face shared by two blue 4-cores. The two blue cores have a nonpure union which is their private block; by Section 1 that block has exactly two. Each blue block with two cores supplies a unique doubled face, lying in at most two red cores. If b2 counts these blocks, m<=2 b2<=m. Thus all blue 4-cores lie in two-core blocks, each doubled blue face lies in exactly two red cores, and each red core has exactly one such face. Symmetry gives the red analogue. The doubled faces coincide (two red cores through a doubled blue face have a two-core red block). There are m/2 doubled faces, and each active 4-core has exactly three other faces, each in exactly one opposite core by the incidence sum. These other faces are not doubled for either label.

## 3. No 3-core coexists with a 4-core layer

Fix a two-core private block U of label red, with cores U-a,U-b; put A={a,b}, P=U minus A, |P|=3. For each outside z, W=U+z has pure 5-sets W-a,W-b, so any active 3-core in W contains A.

If A+p for p in P is active, it has label red and block U. All five extensions A+p+z, z outside U, are pure size four. Each contains a distinct opposite core, which must contain A (as it lies in W), so must equal A+z. Five blue 3-cores through A contradict the cap three. Hence no such A+p is active.

If A+z is active, then for every p in P its extension A+z+p cannot be pure: the only possible distinct opposite core in it is A+p, excluded. It would have three nonpure extensions, but only two are allowed. Thus W has no active 3-core, for every outside z. Equivalently every active 3-core meets U in at most one point. By Section 2 the argument applies to every private block of a 4-core, so every active 4-core meets every active 3-core in at most one point.

Suppose a 3-core C meets the fixed U once, at v, and its other elements x,y lie outside U. At least two of its four extensions by other U elements z are pure. The opposite 3-core in such an extension must also meet U in at most one point and differ from C, hence is {x,y,z}. Choose two distinct pure extension points z1,z2. Every active 4-core containing x must avoid all three distinct points v,z1,z2 in U, else it intersects one of C,{x,y,z1},{x,y,z2} in at least two points. But any 4-core S in U has pure extension S+x, whose opposite 4-core contains x and three points of U, impossible because only two points of U are available. So no 3-core meets U once. If a 3-core is disjoint from U, at least three extensions into U are pure; their opposite cores meet U once, already excluded. Therefore there are no 3-cores whenever a 4-core exists.

## 4. Contradiction for uniform size-five minima

Now if 4-cores exist, all cores are 4-sets. Every 5-set contains one, so is either pure or is a private block. By Section 2 the number of pure 5-sets is 5m, and the number of private blocks is m (m/2 per label). Thus C(10,5)=6m gives m=42. Every red 4-core has three nondoubled 3-faces, each occurring in at most one red core. This demands 3m=126 distinct 3-faces, exceeding C(10,3)=120, contradiction. Hence no size-five layer exists, even in a mixed family. QED.

## Remaining exact obligation and scope

The only possible twelve-color equality family now has a labelled triple clutter on ten exterior points, with all maximal core-free sets of size four, each active triple in a unique selected private 5-block containing only its label, and every extension outside that block containing exactly one core of each label. Reconstruct the old rows as complements of maximal core-free sets and labelled complements of private blocks; the inherited criterion is necessary and sufficient. No existence or exclusion claim is made for this final case. Companion review and scoped novelty remain pending, no original count. 
