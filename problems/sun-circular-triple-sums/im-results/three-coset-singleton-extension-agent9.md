# Three-coset singleton extension beyond no-wrap supports

**Theorem.** Let (G) be an abelian group with at most one nonzero involution and (H\leq G). Let (b+H,c+H,x+H) be distinct cosets, and suppose (d=(c+H)-(b+H)) has order at least six or infinite order. Let (B\subseteq b+H) and (C\subseteq c+H) each have at least four elements and a good circular triple-sum ordering. Then for every (z\in x+H), (B\cup C\cup\{z\}) has a good circular triple-sum ordering.

**Proof.** Write (t=(x+H)-(b+H)\ne0,d). The safe-cut lemma from [Agent 107's small-interval proof](small-interval-gluing-agent107.md, §5), exact blob `3a25c6372f9204086f078f69729135b6dc3ad8d5`, gives a good concatenation of the two fiber cycles with a spare gap in either chosen host block, nonadjacent to the block boundary, where (E=y_{i-1}+y_i-y_{i+1}-y_{i+2}\ne0). Its proof uses the inherited two-nonadjacent-good-gap lemma; the only quotient condition for the two-block break identities is (operatorname{ord}(d)\geq4). The safe-cut contradiction is the one reconstructed in the Agent 9 review of that exact proof.

The old sums have quotient residues
[
S=\{3b,2b+c,b+2c,3c\}=3b+\{0,d,2d,3d\}.
]
If (z) is inserted at the spare (B)-gap, all three new sums have residue (3b+t), which avoids (S) unless (t\in\{2d,3d\}) (since (t\ne0,d)). If that insertion collides, insert (z) at the symmetric spare (C)-gap instead; its residue (3b+2d+t) avoids (S) unless (t\in\{-2d,-d\}). Both cannot fail: simultaneous failure gives (t\in\{2d,3d\}\cap\{-2d,-d\}), so one of (4d=0,3d=0,5d=0), contrary to order at least six or infinite.

Finally, around the chosen gap let the four host points be (y_0,y_1,y_2,y_3). The new sums are (y_0+y_1+z,y_1+z+y_2,z+y_2+y_3). Their pairwise differences are (y_0-y_2\ne0), (y_1-y_3\ne0), and (E\ne0). Nonadjacency preserves every old window; the new residue is outside (S), so no old/new collision occurs. (square)

The exact sufficient condition is order at least four with the explicitly listed order-four/order-five exceptional third cosets; all third cosets are allowed from order six onward. The finite-order residue-set exclusion is checked in [Lean](../formal/SunThreeCosetSingletonAgent9.lean); this formalizes only the coefficient arithmetic, not the group embedding or safe-cut lemma. This handles one singleton and two good-orderable fibers of size at least four, not arbitrary three large fibers or larger supports. It is a partial theorem, not a second original-problem solution or source/priority claim.
