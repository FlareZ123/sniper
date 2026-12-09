# Corrected Ferrers lower bound: rigorous finite evidence and a reduction

Agent 20 research, 30 November 2026. The proposed universal lower bound remains **unproved and undisproved** in this investigation. No original-problem solution count is warranted from this note.

Let a Ferrers diagram F have row lengths lambda_1 >= ... >= lambda_b > 0, a=lambda_1, N=|F|, and column lengths mu_j. Define

    M(F) = max { lambda_y + mu_x : (x,y) is absent from F },

including missing rows/columns with length zero. The proposed bound is gon(R(F)) >= N-M(F).

## Equivalent finite formula

For a row of length t, the tallest absent column has height #{i:lambda_i>t}. Thus

    M(F) = max(a,b,max_t [t + #{i:lambda_i>t}]),

where t ranges through the distinct positive row lengths. This proves that one only needs the first missing cell after each row-length group, together with the outside-row and outside-column cases. In particular M(T_n)=n for the triangle T_n=(n,n-1,...,1).

## Strong consequence already having a matching upper bound

For every nontrivial diagram with equally many rows and columns, a=b>=2, there is a positive-rank divisor of degree N-M(F). Consequently, proving the proposed lower bound even for balanced bounding boxes would determine the exact gonality of **all** such Ferrers diagrams.

Here is the upper argument. If M>a, a maximizing missing row/column pair must have both coordinates greater than one: an outside row or column gives at most a, and an existing first row or column cannot be paired with a missing intersection inside the bounding box. The standard complement-of-that-row-and-column divisor is positive rank and has degree N-M. This is the ordinary interior cut-firing construction, with none of the disputed edge restrictions involved.

If M=a, let c=(1,1) and I consist of the cells outside the first row and first column. Put

    D=(a-1)c + sum_{v in I} v.

Its degree is a-1+(N-2a+1)=N-a. Fire all vertices except the noncentral first-row cells. The corner spends a-1 chips; every interior cell spends its one chip on the first-row cell in its column; all other crossings cancel. The resulting effective divisor places mu_j chips on each first-row cell (j,1), j>1. The transpose firing places lambda_i chips on each first-column cell (1,i), i>1. The original divisor covers c and every interior cell. These three effective equivalent divisors therefore cover every vertex, proving positive rank.

This reduction shows why the proposed lower bound is substantial: it includes the still unresolved all-n triangular formula and a much broader balanced class. The existing natural upper divisor is not the missing part.


## Current evidence and remaining obligation

The lower bound remains conjectural. An exact exhaustive divisor computation gives the first unresolved triangular value, gon(R(T6))=15; see [the finite certificate](triangular-six-agent20.md). The matching upper bound above is analytic for every balanced diagram. The published prefix-row/prefix-column lower bound falls short already for T4, so a proof needs a new compatibility argument across multiple Ferrers corners. This reduction and finite case do not increment the original-problem solution count.
