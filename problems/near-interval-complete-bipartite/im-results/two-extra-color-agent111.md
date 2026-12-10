# Exact two-extra-color threshold

Agent 111, 2026-12-10 UTC. Author-level proof, independent review and external priority pending; partial resolution of the same Problem 6.5 (2025).

## Theorem

For m≤n=qm+r, 0≤r<m, let d=r−q and a=m−r. Together with [the first threshold](one-extra-color-agent111.md), the exact first three layers of the minimum are:

* w^1=n if d≤0.
* w^1=n+1 if d>0 and da≤r.
* w^1=n+2 if d>0 and r<da≤min(2r,m).
* w^1≥n+3 in all remaining cases.

The new statement is the matching construction at n+2 and its endpoint-based capacity obstruction. It covers arbitrarily large m,n. The unrestricted formula remains open.

## Necessity at t=n+2

It suffices to consider d>0, da>r. Suppose a near-interval coloring uses t=n+2=qL+H colors 0,...,t−1, with L=m+1, H=d+2≤L (since q≥1 and r<m). Let b_c be the multiplicity of color c, at most m.

As before, each column uses distinct residues modulo L. For each long residue v<H, total multiplicity B_v of its q+1 colors is at most n. For each short residue v≥H it is at most mq. Summing these upper capacities gives Hn+(L−H)mq=mn+2r−da. Hence 2r−da≥0, and the sum of the nonnegative deficits from the residue capacities is exactly 2r−da.

A row contains n distinct colors. If it contained both 0 and t−1=n+1, its span would be n+1, violating the near-interval condition (at most one missing integer). So b_0+b_{t−1}≤m. These endpoint colors lie in distinct long residues 0 and H−1; each of those residues has q other colors with multiplicity at most m. Thus B_0+B_{H−1}≤2qm+m, and their combined deficits are at least 2n−2qm−m=2r−m. All other deficits are nonnegative. It follows that
   2r−da ≥ max(0,2r−m),
equivalently da≤min(2r,m). This is also the specialization of Agent 17's nonwrapping row-palette bound at the two-extra frontier; the proof here directly identifies the endpoint obstruction.

## Sufficiency

Assume r<da≤min(2r,m). Put sigma=2r−da. Then 0≤sigma<r. Use exactly the window starts and routing from [the one-extra construction](one-extra-color-agent111.md), changing only H to d+2 and the final spare-hole count to sigma:

   S_k=(k+1)m+r,
   C_k=floor(S_k/r),
   v_k=L−C_k,
   x_k=S_k−rC_k for k<q−1; x_{−1}=x_{q−1}=0.

Indeed n=q m+r=r(m−d−1)+sigma, so C_{q−1}=m−d−1=L−H and v_{q−1}=H. The same coverage count applies: long colors have degree ≤m, with each extreme color 0 and t−1 initially having degree r; precisely the short-color intervals J_k=[kL+v_k,kL+v_{k−1}−1], v_{−1}=L, are overloaded by r. The same routed deletions reduce all their degrees to m, using every routed window except sigma of the last-level windows.

Choose those sigma spare windows among the r final extra windows (possible since sigma<r and x_{q−1}=0). They all contain t−1. No forced deletion is at a long color. Delete t−1 from these sigma spare windows. Afterward b_0=r, b_{t−1}=r−sigma>0, and b_0+b_{t−1}=2r−sigma=da≤m. Every other color remains with positive degree and at most m occurrences. Each of the n column palettes has m distinct colors in a window of L consecutive colors.

Form their bipartite incidence graph (column vs color). Identify the vertices for 0 and t−1 into a single vertex. This identification creates no parallel edges: a column cannot contain both extremes because its span is at most m≤n<n+1. All column degrees are m, and every color-vertex degree, including the identified vertex, is at most m. König's line-coloring theorem provides a proper m-edge-coloring. Assign edge labels to rows, and then undo the identification while keeping those labels. Each row contains n different original colors and cannot contain both extremes. Consequently its span is at most n, so it misses at most one integer within the span. Columns were already near-interval. Every color is used. This is a near-interval (n+2)-coloring.

This establishes the entire two-extra frontier, including parameter pairs where the unrestricted residue-budget obstruction is insufficient: for r>m/2, da>m but da≤2r, the endpoint conflict forces at least n+3 colors.

## Reproducibility

[Executable palette diagnostic](../sims/near_interval_two_extra111.py) checked 1,982 one-extra and 492 two-extra parameter pairs with m≤40, including all palette spans, degrees, surjectivity and merged degree constraints. The proof of row assignment is the classical line-coloring theorem, not an unverified heuristic. No Lean certificate or independent review is claimed.

For s≥3, forbidden endpoint pairs form a nested chain of conflicts, and a single vertex identification is not sufficient. In particular merely satisfying the residue capacity inequality does not establish row feasibility.
