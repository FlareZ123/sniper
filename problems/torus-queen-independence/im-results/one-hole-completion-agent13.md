# One-hole completion for torus queens

**Status:** candidate partial theorem with a complete written proof; independent mathematical review and literature-priority assessment pending. This is not a solution of the exact-maximum problem.

## Theorem

Let d>=3 and n>=2. If S is an independent set in the torus queen graph on Z_n^d and |S|=n^(d-1)-1, then there exists c in Z_n^d such that S union {c} is a full placement of n^(d-1) nonattacking queens.

Equivalently, for every d>=3 and n>=2,

[
Q_d(n)\ne n^{d-1}-1.
]

Consequently, whenever a full placement does not exist,

[
Q_d(n)\le n^{d-1}-2.
]

Using the externally proved full-size criterion of Halberstam--Lee--Schildkraut, this gives Q_d(n)<=n^(d-1)-2 whenever n has a prime divisor below 2^d. In dimension three, in particular,

[
Q_3(25)\le 623,\qquad Q_3(49)\le 2399.
]

The exact values remain open.

## Proof

Write G=Z_n^d and let D={-1,0,1}^d minus the zero vector. For e in D, put H_e=<e> <= G. Since at least one coordinate of e is 1 or -1, H_e has order n. Its cosets are exactly the lines parallel to e, and there are n^(d-1) such lines.

Because S is independent, each coset of H_e contains at most one point of S. The cardinality assumption therefore implies that for every e there is exactly one empty coset L_e of H_e; every other coset contains exactly one point of S. Choose a representative x_e in L_e.

Let chi be a character of G which is trivial on H_e and nontrivial on G. It descends to a nontrivial character of G/H_e. Summing chi over the quotient gives zero. Since every quotient coset except L_e contains exactly one point of S,

[
\widehat{1_S}(\chi):=\sum_{s\in S}\chi(s)=-\chi(x_e). \tag{1}
]

Now take any two directions e,e'. If chi is trivial on H_e+H_e', equation (1) applied to both directions gives chi(x_e-x_e')=1 whenever chi is nontrivial. The same equality is automatic for the trivial character. Thus every character annihilating H_e+H_e' annihilates x_e-x_e'. Character separation for finite abelian groups (the double-annihilator identity) yields

[
x_e-x_{e'}\in H_e+H_{e'}.
]

Hence the two cosets L_e and L_e' intersect. We have proved that the family of all empty lines is pairwise intersecting.

It remains to show that, in dimension at least three, these particular pairwise-intersecting lines are concurrent.

Let e_1,...,e_d be the coordinate directions and let L_i be the unique empty line parallel to e_i. The lines L_i and L_j intersect for every i!=j. For each coordinate k, the k-th coordinate is constant along L_i whenever i!=k. Pairwise intersection shows that this constant has the same value for all i!=k; call it c_k. The point c=(c_1,...,c_d) lies on every coordinate-axis line L_i.

Consider any other direction e and its empty line L_e.

- If e has support size one, L_e is one of the L_i and already contains c.
- Suppose 2<=|supp(e)|<d. Choose i in supp(e) and j outside supp(e). The intersection L_e intersect L_i shows that the j-th coordinate, which is constant along L_e, equals c_j. Thus L_e lies in the hyperplane x_j=c_j. Since L_e also intersects L_j, and that hyperplane meets L_j only at c, we obtain c in L_e.
- Suppose |supp(e)|=d. Write L_e=x_e+<e>. For each i choose t_i in Z_n such that x_e+t_i e lies on L_i. If i!=k, choose j distinct from i and k; this is possible because d>=3. The j-th coordinates of these two intersection points both equal c_j, so (t_i-t_k)e_j=0 in Z_n. Here e_j is 1 or -1 and hence a unit, so t_i=t_k. All t_i are therefore equal to one value t. For each j, choosing i!=j now gives x_e+t e_j=c_j in coordinate j. Hence x_e+t e=c, so c lies on L_e.

Thus c belongs to the unique empty line in every queen direction. Adding c fills each empty line and creates no conflict: all other lines in each direction already contain exactly one point of S. Therefore S union {c} is a full placement. QED.

## Consequences and scope

The theorem excludes a deficit of exactly one, without any primality, parity, or factorization hypothesis on n. It does not give a lower bound growing with n, and it does not determine Q_d(n) for the difficult moduli.

For d=2 the concurrency step fails: pairwise-intersecting lines need not be concurrent. Williams's *Torus Queen Independence*, arXiv:2404.18237v4, Appendix Lemma 5, proves the analogous completion statement for odd n in dimension two by a separate sum argument. The present proof uses d>=3 essentially.

The proof uses the standard character-separation theorem for finite abelian groups. It has not yet been formalized in Lean. The checked literature includes Williams's two-dimensional lemma and Halberstam--Lee--Schildkraut's Fourier line-sum lemma; no d>=3 one-hole completion statement was located in those sources. Novelty is therefore provisional, not adjudicated.

## Next questions

1. Obtain two independent reviews of the character/double-annihilator step and the concurrency argument.
2. Search more broadly for an existing higher-dimensional near-perfect completion lemma.
3. Determine whether the same projection identities force completion for deficit two, or yield any stronger lower bound on the deficit.
4. Use the lemma as a base case for quantitative missing-line bounds at n=25,49 and general prime-power moduli.

No complete-solution count increment is claimed.
