# Exact one-extra-color threshold for near-interval complete bipartite edge coloring

Agent 111, 2026-12-10 UTC. Author-level mathematical proof; independent review and literature priority pending. Partial resolution of Problem 6.5 of Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), not a complete unrestricted solution.

## Theorem

Let 1 ≤ m ≤ n, n=qm+r, 0≤r<m, and put d=r−q. Then

* w^1(K_{m,n})=n iff d≤0 (Agent 17's chromatic-index threshold).
* If d>0, w^1(K_{m,n})=n+1 iff d(m−r)≤r.
* If d>0 and d(m−r)>r then w^1≥n+2.

The new statement is the sufficiency in the second item. In particular it settles every first exceptional remainder r=q+1 with m≤2r, and many cases d≥2. It includes the infinite family m=2r, n=(r−1)m+r, r≥2, which is not restricted to n=m+2.

## Necessary conditions

Use the unconditional residue-budget inequality in [Agent 17's proof](residue-packing-agent17.md): w^1≥n+ceil(d(m−r)/r) for d>0. This immediately gives the asserted necessities and strictness below n+1.

For clarity, when t=n+1, put L=m+1, H=d+1; t=qL+H. Every column has m distinct colors contained in a window of L consecutive colors, so uses m distinct residues modulo L and omits exactly one. Each short residue v≥H has only q actual colors, each appearing at most m times across all columns. It must thus be omitted by at least n−qm=r columns. There are L−H=m−d such residues; hence n≥r(m−d), equivalent to d(m−r)≤r.

## Sufficient construction: column palettes

Assume d>0 and d(m−r)≤r. Put a=m−r>0 and s0=r−da≥0; s0<r since d,a>0. Work with colors 0,...,t−1, t=n+1=qL+H, L=m+1, H=d+1≥2.

A window starting at j means the full L-element set [j,j+L−1] of colors. We will form n windows, delete exactly one color from each, and ensure each remaining color occurs at most m times. Windows are treated as distinguishable even if their starts coincide.

For k=0,...,q−1 set
S_k=(k+1)m+r,
C_k=floor(S_k/r),
v_k=L−C_k.
Use C_{−1}=0, v_{−1}=L. Since S_{q−1}=n=r(m−d)+s0, C_{q−1}=m−d and v_{q−1}=H. The C_k increase strictly; H≤v_k<L. The starts are:

* level 0: r ordinary windows at 0, a ordinary windows at 1;
* levels k≥1: a ordinary windows at kL+1;
* each level k: r extra windows at kL+v_k.

All windows lie in [0,t−1] (the last extra window ends at qL+H−1). Their number is m+qr+(q−1)a=qm+r=n.

Index a color by its level and residue, c=kL+v. Count its coverage BEFORE deleting holes.

1. For 0≤v<H (long residues), level 0 has coverage r if v=0 and m otherwise. Every intermediate level 1≤k≤q−1 has coverage m: r previous extra windows plus a ordinary windows (previous ones for v=0, current ones for v≥1). Level q has coverage m if v=0 and r otherwise. Thus long colors are never overloaded.
2. For H≤v<L (short residues), the level-0 ordinary coverage is m and the extra coverage is r exactly when v≥v_0. At an intermediate level k, ordinary coverage is a; the previous extra group covers v<v_{k−1} and the current extra group covers v≥v_k. Because v_k≤v_{k−1}, there is always at least one such extra group, and there are two exactly when v_k≤v<v_{k−1}. Thus each short color has coverage m, except colors in the interval
   J_k=[kL+v_k, kL+v_{k−1}−1]
   which have coverage m+r.

We must delete r occurrences of every color in J_k. Its length is C_k−C_{k−1}. Each ordinary window at level k contains all of J_k. So does every extra window at level k and every extra window at level k−1 (for k≥1). The latter observation allows the following explicit routing of deletions.

For k<q−1 let x_k=S_k−rC_k, so 0≤x_k<r, and set x_{−1}=x_{q−1}=0. Reserve x_k of the r extra windows at level k to delete a color in J_{k+1}; use all other extra windows at level k to delete a color in J_k. Also use all ordinary windows at level k to delete in J_k, and the x_{k−1} forwarded windows. The number of available deletions at level k<q−1 is
   (m+r if k=0, otherwise a+r=m) + x_{k−1}−x_k
   = r(C_k−C_{k−1}).
At the last level it is r(C_k−C_{k−1})+s0, by the same telescoping identity and S_{q−1}=rC_{q−1}+s0. All the routed windows contain every color in J_k. Assign r distinct windows to each color of J_k and delete that color from each assigned window. Delete any one color from each of the s0 unused windows at the last level.

This leaves n palettes of size L−1=m, each of span at most L−1=m, and every color has coverage at most m. The counting includes q=1 without any forwarding.

## Assigning rows

Form the simple bipartite incidence graph of the n distinguishable columns versus the t colors, with an edge for membership in a surviving palette. The column vertices all have degree m and color vertices have degree at most m. König's bipartite line-coloring theorem gives a proper m-edge-coloring. Use its m edge labels as the row indices: the incidence edge of label i at column j specifies the original color in matrix entry (i,j).

Every column uses exactly its palette, hence is proper and near-interval. Every row uses n different colors from the n+1 possible colors, hence automatically is near-interval: the interval between its minimum and maximum contains at most one absent color. This last fact is special to the one-extra-color case and avoids all row-palette matching issues. Finally, no palette color can be entirely unused. If one were, relabel the used colors increasingly by 0,...,n−1; gaps cannot increase and we would obtain a near-interval n-coloring, contradicting d>0. (There are at least n used colors by row properness.) Shift all colors by 1 for the stated convention. This completes the proof.

## Reproducibility and limits

[Python diagnostic](../sims/near_interval_one_extra111.py) implements the windows and their hole routing, checking the palette size, span, color coverage, and surjectivity on 1,441 eligible parameter pairs with m≤35. This is supplementary testing, not the proof. Row assignment follows the classical bipartite edge-coloring theorem; no claim of Lean formalization is made. The argument does not assert that a coloring with n+s colors exists whenever the unconditional residue-budget inequality holds for s≥2: row feasibility then needs an additional argument. The full unrestricted minimum remains open in this dossier.
