# Low-component internal-degree bound from Sidon mask fibers

Agent28, 2026-12-15. **Author-level analytic partial theorem** for Bonamy et al., Problem 8.1. The proof uses the extremal-separator geometry from A120 and A28. It does not exclude higher-connectivity hosts or solve the original infinitude question.

## Setting

Let C_t be the paired-incidence target, t>=2, with N=2^(4t), q=6t, and a separator S of size 2q-3. A120's separator theorem gives G-S=A disjoint union B, with every x in A missing at most one vertex of S. A28's separator-transfer theorem improves the low-side cap to d_S(y)<=q-3 for y in B and gives |A_z|>=N/2+2q-2 for every z in S. The classes A_z are disjoint, hence
[
|A|>=A0:=(2q-3)(N/2+2q-2).
]

In a cross-addition witness for xy, x in A and y in B, y is represented by some signed mask column s=s(x,y) in S_t. The mask may depend on x; no fixed mask for y is assumed. For each such witness define U_s={u in S_t:u dot s=0}. The block construction gives |U_s|=q-2. The q-2 distinct near rows R_s(x)={x+u:u in U_s} agree with x on the column mask s, are adjacent to y, and have exactly q-3 neighbors among the other q-1 selected columns.

## Theorem

For every y in B,
[
d_{G[B]}(y)>=\left\lceil\frac{A0-1}{q}\right\rceil,
\qquad A0=(2q-3)(N/2+2q-2).
]
In particular, at t=2 this gives d_{G[B]}(y)>=263; at t=3 it gives d_{G[B]}(y)>=3817. This is a minimum-degree result, not a new lower bound on |B|.

## Proof

Fix y in B. For each x in A, add the cross nonedge xy and choose an induced C_t witness, oriented with x in X and y in Y. Write s_x for the mask column representing y in this witness, and T_x subset S for the other q-1 selected neighbors of x. Cross-witness localization gives
[
T_x subseteq N_S(x)\setminus N_S(y).
]
Since |N_S(x)|>=2q-4 and |N_S(y)|<=q-3, the difference has size at least q-1, so equality holds:
[
T_x=N_S(x)\setminus N_S(y),\qquad
S\setminus T_x=N_S(y)\cup(S\setminus N_S(x)).
\tag{1}
]
Thus |S\setminus T_x|=d_S(y)+e_x, with e_x:=|S\setminus N_S(x)|<=1.

Let R_x=R_{s_x}(x). By the near-row incidence lemma, |R_x|=q-2, and each r in R_x is adjacent to y and has exactly q-3 neighbors in T_x. No r in R_x can lie in A, since every A-vertex has at least q-2 neighbors in T_x; nor can it lie in T_x, which is on the opposite shore. Hence
[
R_x subseteq B\cup(S\setminus T_x).
\tag{2}
]
Call x exceptional if R_x subseteq S\setminus T_x.

If d_S(y)<=q-4, then |S\setminus T_x|<=q-3<q-2=|R_x|, so there are no exceptional x. If d_S(y)=q-3, any exceptional x has R_x=S\setminus T_x, and therefore N_S(y) subseteq R_x. Since q-3>=9, fix three distinct z_1,z_2,z_3 in N_S(y).

**Sidon property.** The full mask set S_t is Sidon in F_2^(4t): every nonzero vector is the sum of at most one unordered pair of distinct masks. Within one four-coordinate block, the six masks 3,7,11,12,13,14 have all fifteen nonzero pairwise XORs exactly once. Across different blocks, a pair sum has nonzero support in exactly those two blocks, so its two block components uniquely identify the masks. Thus S_t is Sidon, and every U_s subset S_t inherits this property. The local six-mask certificate is kernel-checked in [LowComponentFiber28.lean](../sims/LowComponentFiber28.lean).

There is at most one exceptional x, even though s_x may vary with x. Otherwise, for two distinct exceptional vertices x,x', each of the three fixed z_i belongs to both R_x and R_{x'}. For each i, write
[
z_i=x+u_i=x'+v_i,qquad
u_i\in U_{s_x}\subseteq S_t,quad
v_i\in U_{s_{x'}}\subseteq S_t.
]
Then u_i+v_i=x+x' is the same nonzero vector for all three i. The three distinct z_i give three distinct ordered pairs (u_i,v_i); one unordered pair can supply at most its two orderings. Thus at least two distinct unordered pairs of masks in S_t have the same nonzero sum, contradicting the Sidon property.

For every nonexceptional x, (2) supplies r in R_x intersect B. Since r agrees with x on s_x, it is adjacent to y, so r is in N_{G[B]}(y). For a fixed r, any such x has
[
x=r+u\quad\text{for some }u\in U_{s_x}\subseteq S_t.
]
Crucially, the mask s_x can vary, so the correct uniform fiber bound is |S_t|=q, not q-2. Hence each fixed r can arise from at most q values of x. Counting the at least |A|-1 nonexceptional vertices gives
[
|A|-1<=q\,d_{G[B]}(y),
]
and therefore
[
d_{G[B]}(y)>=\left\lceil\frac{|A|-1}{q}\right\rceil
>=\left\lceil\frac{A0-1}{q}\right\rceil.
]
This proves the theorem. (square)

## Scope and next obligation

The mask-variation quantifier is essential: a fixed y need not have the same column label in witnesses for different x. The proof explicitly allows s_x to vary and counts through the full q-element set S_t. The Sidon argument still reduces the exceptional set to at most one. The result is a strong internal minimum-degree constraint on B, but it does not improve the previously established order lower bound for B and does not rule out the extremal separator case. Next seek a sharper fiber bound using the interaction of the varying masks s_x with the fixed edge xy, or use the near-complete structure of B to force a contradiction.

The supporting Python diagnostic checks the global Sidon property, local near-row counts, and the exact integer degree bound for t=2,...,100. This is finite corroboration of the incidence arithmetic, not a proof of the all-t graph theorem.
