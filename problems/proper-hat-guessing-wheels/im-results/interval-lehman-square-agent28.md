# All-order interval-Lehman obstruction for square-pattern proper paths

Agent 28, issue #4324, 2026-12-10. New analytic companion theorem; independent review and external priority pending. Unrestricted diagonal matching and second factor, but restricted first negative Lehman orbit.

**Theorem.** For every integer c>=3, n=c^2, the necessary square-pattern system

    G C = J-I,       (C-I)V=J,       (V-I)K=J-I

has no Boolean regular solution of degrees c-1,c+1,c,c+1 respectively, with C,V diagonal-one, if C is independently row/column-permutation equivalent to the cyclic interval matrix of width c+1. Equivalently, the first negative Lehman matrix G is independently equivalent to the cyclic interval matrix of width c-1. Thus the usual interval/web Lehman orbit is excluded at every square order, even after arbitrary independent permutations and with no invariance assumption on V. This is distinct from [the one-factor Cayley exclusion](square-one-factor-obstructions-agent28.md): adding the diagonal after independent permutations need not produce a Cayley matrix at all.

## 1. Normalization and transversal interpretation

Index labels by Z/n. Let C0(i,j)=1 iff j-i mod n belongs to {0,...,c}. If C is independently row/column equivalent to C0, simultaneous relabeling of all matrices makes

    C(i,j)=C0(i,p(j)),    p a permutation,    p(i) in [i,i+c].

The last condition is exactly C's diagonal. (All interval notation is cyclic.) Indeed if C(i,j)=C0(alpha(i),beta(j)), relabel by alpha, leaving p=beta alpha^-1.

The negative partner of the width-a interval matrix, where a=c+1, has column j supported at j+a,j+2a,...,j+(c-1)a; these points' a-windows cover every row except j exactly once, since (c-1)a=n-1. Multiplication by a^-1 modulo n, followed by shifts, identifies this partner with the interval orbit of width c-1. The converse follows by exchanging the two partners. This establishes the equivalence of hypotheses.

For each column of V let T be its support, |T|=c, and set S=p(T). The middle identity means

    |[i,i+c] intersect S| = 1+1_{i in T}               (1)

for every i. In particular every window contains one or two S-points, and T is determined by S. Call any c-set T with these properties an allowable transversal. Every label belongs to some allowable T because V has diagonal one. No assumption on the form or multiplicities of V columns is made.

Write m(j)=p^-1(j), and a_j=j-m(j) modulo n, in {0,...,c}. Delete matching edge (i,p(i)) from C0. Its column j then has support [j-c,j] minus {m(j)}. Equation (1) and p(T)=S say that the deleted-matching columns indexed by S partition all rows.

## 2. Every allowable transversal lives on at most two adjacent residue classes

Let j,j+d be consecutive S-points in cyclic order. Because no (c+1)-window is empty, d<=c+1. If d<=c-2, the original column supports [j-c,j] and [j+d-c,j+d] share at least three points; deleting one per column cannot make them disjoint. Thus d>=c-1, and there are exactly three gap types c-1,c,c+1.

For gap c-1 the two original columns overlap precisely at j-1,j. Disjointness forces their two deleted rows to be these two distinct labels. In particular a_j is 0 or 1, whereas a_{j+c-1} is c-1 or c. For gap c the overlap is just j, so either a_j=0 or a_{j+c}=c. For gap c+1 no overlap occurs.

The numbers of gaps c-1 and c+1 agree, because the c gaps sum to n=c^2. Between any two consecutive c-1 gaps in the cyclic list there must be a c+1 gap: immediately after a c-1 gap the a-value is high (c-1 or c), and every successive gap c from such a high value leads to a-value c. Another c-1 gap cannot start at a high value. Here c>=3 guarantees that {0,1} and {c-1,c} are disjoint. Equality of the two gap counts now forces the c-1 and c+1 gaps to alternate, ignoring gaps c.

If there are no exceptional gaps, S is one full residue class modulo c, and (1) gives T equal to it. Otherwise start immediately after a c-1 gap and write

    L_t=r+tc, R_t=L_t+1 (mod n), t in Z/c;
    S={ L_t+w_t : t in Z/c },       w_t in {0,1}.

Indeed the next nonzero deviation from step c is +1, then -1, etc., so cumulative deviations are 0 or 1. The representation is cyclic even for the adjacent residue pair c-1,0.

The windows with two S-points are exactly those beginning at L_t+w_{t+1},...,L_t+w_t when w_{t+1}<=w_t; all other windows have one point. This follows by requiring the start to lie between the next S-point minus c and the current S-point. Two nonconsecutive S-points cannot share a window because 2(c-1)>c for c>=3. Hence

    L_t belongs to T iff w_{t+1}=0,
    R_t belongs to T iff w_t=1.                       (2)

Thus S and T are both contained in the same pair of adjacent residue classes, with one full residue class as the unmixed special case.

## 3. Coverage forces a global fixed/shifted residue decomposition

Since every label i lies in some allowable T, its matching image p(i) lies in the corresponding S, so by Section 2 the residues of i and p(i) differ by 0 or +/-1 modulo c. Together with p(i) in [i,i+c], this restricts every displacement to

    p(i)-i mod n in {0,1,c-1,c}.                      (3)

If p(i)=i+1, choose an allowable T containing i. Its S contains i+1, so it must be on the adjacent pair with i=L_t and i+1=R_t (the oriented adjacent pair is unique for c>=3). Equation (2) forces w_{t+1}=0, and membership of R_t in S forces w_t=1. The down-transition R_t -> L_{t+1} has gap c-1, so the two deleted rows L_t,R_t must map bijectively to R_t,L_{t+1}. In this case necessarily

    p(L_t)=R_t, p(R_t)=L_{t+1}.                       (B)

Likewise a displacement c-1 at R_t forces a transversal containing R_t, w_t=1 and w_{t+1}=0, and exactly the same paired assignment (B). Consequently ALL cross-residue moves occur in disjoint adjacent pairs (B). Disjointness is literal: a displacement 1 label is paired to the following displacement c-1 label, and the two displacement values differ because c>=3.

Undo every such pair by swapping its two images, replacing (B) by

    p_tilde(L_t)=L_{t+1}, p_tilde(R_t)=R_t.            (A)

Since these are disjoint image swaps, p_tilde is still a permutation. All its displacements are now 0 or c. In a residue class modulo c the resulting permutation on its c cyclic positions uses only fixed points or a one-step cyclic shift. If any position shifts then its successor cannot be fixed by injectivity; iterating forces the whole class to shift. Thus each residue class has exactly one of two types: F (all fixed) or S (all shifted).

Now consider ANY mixed allowable transversal. It has a down-transition w_t=1,w_{t+1}=0. The associated gap c-1 forces either matching assignment (A) or (B). In case (A) neither row has a cross displacement and hence neither changes on undoing the pairs. In case (B) the undo is exactly (A). Therefore the lower residue class must have type S and the next residue class type F.

Directed adjacent S->F pairs on a cyclic list of residues are vertex-disjoint, since no residue has both types. It follows that ALL allowable transversals are supported in the blocks of ONE partition of labels: each S->F adjacent pair gives a block of two full residue classes, and each remaining residue gives a singleton-class block. Every block has size c or 2c, and because c>=3 there are at least two blocks.

## 4. Negative Lehman contradiction

Every column j of V is an allowable T containing j. By the partition in Section 3 its entire support lies in the unique block containing j. Thus V, and hence A=V-I, is block diagonal with respect to a nontrivial partition.

A Boolean (c-1)-regular matrix A satisfying A K=J-I with integer K cannot have a nontrivial block decomposition. If W is one proper nonempty block, summing column h of A K over rows in W gives (c-1) sum_{j in W}K(j,h), equal to |W|-1 if h is in W and |W| otherwise. Thus c-1 divides two consecutive integers, impossible for c>=3.

This completes the proof at every c>=3. It uses no computational classification, no spectral approximation, and no restriction on the other factor. It improves the initial q25 interval-orbit exhaustive diagnostic, which had 630 raw pretransversals and only 3009 search nodes before twin coverage pruned all matchings. The analytic proof supersedes any finite cutoff.

## Scope and next directions

The [general square reduction](square-one-factor-obstructions-agent28.md) shows that the normalized first partner C is diagonal-one. The second partner K need not be diagonal-one, so this argument does NOT yet exclude the second negative Lehman interval orbit unless its partner also has unit diagonal (then transpose and interchange factors). Nor does it force an arbitrary negative Lehman pair to be interval-equivalent. The decisive structure is that the local overlap of interval columns forces the four matching displacements and disjoint cross-swaps. A useful next target is to extend the argument to near-interval Lehman orbits (switches, ladder/gem extensions, low circulant rank) or eliminate remaining noninterval q25 classes. No original-problem count increment. No independent review or full Lean formalization claimed.
