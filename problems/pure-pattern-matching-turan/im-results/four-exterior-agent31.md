# Even crossing/nesting blocker: four-exterior theorem and exact eight/nine omissions

Agent 31, 2026-12-12. Author-level analytic companion to Barát–Freschi–Tóth Q4.1. Independent review and scoped priority pending. No new original-problem count. This extends Agent 91's central-component charging theorem, not the previously verified negative answer to Q4.1 itself.

## 1. Statement

Let \(k=2r\ge4,\ n=2k+t,\ t\ge2,\ m=t+2,\ B=\binom m2\). For any deletion set \(F\) whose complement avoids both pure crossing \(X_k\) and pure nested \(N_k\) matchings, call the core cells the long edges
\[
  (a,b)=(r+a,3r+b),\qquad 0\le a\le b\le m-1.
\]
There are \(B+m\) such cells. Let \(K\) be the retained cells, \(E_X\) the deleted X-capable edges outside these cells (X-capable means length \(k,\ldots,k+t\)), and \(E_N\) all other deleted edges outside these cells. Write \(e_X=|E_X|,\ e_N=|E_N|\). The extreme core cell \((0,m-1)\) is itself non-X-capable and is counted in the core, not in \(E_N\). All deleted short edges, including those within the core interval, are counted in \(E_N\).

**Four-exterior theorem.** If \(e_N\le4\), then
\[
             |F|\ge B+\lfloor m/2\rfloor.
\]
In particular, for every even \(k\ge4\) and all \(t\ge0\), the deletion minimum is at least \(B+\min(5,\lfloor m/2\rfloor)\). Combining the parity construction and the earlier small cases gives the exact answer
\[
   \operatorname{ex}(2k+t,\{X_k,N_k\})
      =\binom{2k+t}{2}-\binom{t+2}{2}-\lfloor(t+2)/2\rfloor
          \quad(0\le t\le9).
\]
The two new orders \(t=8,9\) have deletion minima 50 and 60, respectively. Any counterexample to the parity formula at a larger order must use at least five non-X-capable deletions outside the core cells.

We use the classical crossing quota (Capoyleas–Pach) as in [Agent 91's proof](central-components-agent91.md). The new ingredient is a monotone mixed outer nesting, whose final pair is a *retained* exceptional cell. It avoids the overlap that would invalidate treating constant outer rows as disjoint.

## 2. Component quota and crossing witnesses

For \(h=0,\ldots,t\) let
\[
 I_h=\{(j+h,4r+1-j+h):r+1\le j\le2r\}.
\]
These disjoint rows consist of short edges. Mark \(h\) if \(F\cap I_h\ne\varnothing\); let \(H\) be the set of marks. Join vertices \(h,h+1\) of the path \(0,\ldots,m-1\) exactly when \(h\in H\). A cell is regular if its endpoints lie in the same component, exceptional otherwise. Let \(K_{\rm reg},W\) be the corresponding sets of retained cells.

Let \(\lambda(H)\) be the maximum number of component boundaries selected subject to no singleton component being incident to two selected boundaries. Pairing successive components gives
\[
 \lambda(H)\ge \lfloor(m-|H|)/2\rfloor.
\]
For a contiguous interval \(J=[p,q]\) of \(L\) path vertices, retain the first \(r-1\) original vertices, the middle interval \([r+p,3r+q]\), and the last \(r-1\) original vertices, compressing their order. The order becomes \(2k+L-2\). The crossing quota gives at least \(\binom L2\) X-capable missing edges when \(L\ge2\). There are \(\binom{L+1}2\) core cells in this induced graph. Every other X-capable missing edge is an original exterior X-capable deletion with a unique label \(h\in[p,q-1]\): for a left-exterior-to-middle edge of length \(\ell\), use \(h=\ell-k\); for a middle-to-right-exterior edge, use \(h=k+t-\ell\). This follows by shortening lengths by \(p\) and \(t+1-q\), respectively. Exterior-to-exterior edges on opposite sides are too long, and same-side edges too short. Thus
\[
 |K_J|\le L+|E(J)|,
\]
where \(E(J)\subseteq E_X\) contains the labels in \([p,q-1]\). For \(L\le1\) the same bound is trivial.

At a component boundary \(h\), a retained regular cell \((a,h)\) in the left component and \((h+1,d)\) in the right component give the middle two pairs of a crossing matching, unless the outer crossing row
\[
 E(h)=\{(j,j+k+h):1\le j\le r-1\}\cup
       \{(j+h,j+k+t):r+2\le j\le k\}
\]
contains a deletion. Indeed in the ordered selected vertex set \(u_i=i+q_i\), take the nondecreasing shifts \(q_i=0\) for \(i\le r-1\), \(q_r=a\), \(q_i=h\) for \(r+1\le i\le3r\), \(q_{3r+1}=d-1\), and \(q_i=t\) thereafter. All exterior edges in \(E(h)\) have label \(h\).

Choose \(\lambda(H)\) boundaries. At each whose row is not hit, at least one incident endpoint has no incident retained regular cell. Assign such an endpoint; in each component the assignments are distinct by the singleton restriction. Removing them leaves a contiguous subinterval. Apply the induced quota there; the charged interior label sets are disjoint between components and disjoint from all boundary labels. This proves Agent 91's regular charge
\[
                  |K_{\rm reg}|\le m-\lambda(H)+e_X.       \tag{1}
\]
We will refine (1) when a cut contains exterior X deletions, to avoid charging those deletions twice.

## 3. Greedy outer cuts

A retained exceptional cell \((a,b)\) has \(a<b\) and some unmarked \(h\in[a,b-1]\). Set the nesting shifts \(q_r=a,\ q_{r+1}=\cdots=q_{3r}=h,\ q_{3r+1}=b-1\). Its inner pairs are \(I_h\), all retained. For the other \(r-1\) outer pairs it suffices to find nondecreasing left shifts \(0\le L_j\le a\) and nonincreasing right shifts \(b-1\le R_j\le t\) such that every
\[
            O_j(L_j,R_j)=(j+L_j,4r+1-j+R_j),\quad 1\le j\le r-1
\]
is retained. With these shifts the selected ranks are strictly increasing and the displayed edges and central cell form a literal \(N_k\).

First fix \(L_j=0\). Starting at threshold \(t\), at row \(j\) take the largest available \(R\in[0,\text{threshold}]\) and lower the threshold to it. If no such \(R\) exists lower it to \(-1\) and stop. Let \(u=t-\text{final threshold}\). For every skipped \(R=t,t-1,\ldots,t-u+1\) choose the deleted edge \(O_{j_R}(0,R)\) at the first drop below \(R\). It was eligible and not selected. These \(u\) edges are distinct, and \(j_R\) is nondecreasing as \(R\) decreases. They are all exterior, as \(j_R<r\). If the final threshold is at least \(b-1\), the entire greedy path would complete the nesting. Therefore \(b\ge m-u\).

Symmetrically fix \(R_j=t\), raise the initial threshold \(0\) greedily to the smallest available left shift, using \(t+1\) on failure. Let its final value be \(v\). The skipped values \(L=0,\ldots,v-1\) give \(v\) distinct exterior deleted edges \(O_{i_L}(L,t)\), with \(i_L\) nondecreasing as \(L\) increases. Necessarily \(a<v\). Both cuts are empty or both nonempty: the first failure of the common row \(O_j(0,t)\) occurs at the same row \(j_0\). Their only common edge, in the nonempty case, is \(O_{j_0}(0,t)\), because equality of a left-cut and a right-cut edge forces \(R=t+L\), hence \(R=t,L=0\). The combined cut size is \(u+v-1\).

In the left cut the first three skipped values \(R=t,t-1,t-2\), when present, have length at least \(k+t+1\); the right cut has the same property for \(L=0,1,2\). Since \(e_N\le4\), we cannot have both \(u,v\ge3\) (five distinct exterior long non-X deletions). Reflect the order if necessary, so \(1\le v\le2\) and \(u\ge v\) when the cuts are nonempty. Every exceptional retained cell belongs to the rectangle
\[
                   0\le a<v,\qquad m-u\le b\le m-1.       \tag{2}
\]
Reflection preserves the entire problem and swaps \(u,v\).

## 4. The mixed outer prefix and the two-row capacity

If \(v=1\), the rectangle contains one row and \(|W|\le u\). Suppose \(v=2\), hence \(u\ge2\). The common cut edge occurs at \(j_0\). For \(j=1,\ldots,r-2\), use the mixed prefix
\[
  R_j=t-1,\qquad L_j=0\ (j<j_0),\quad L_j=1\ (j\ge j_0).
\]
Every such edge is exterior and of length at least \(k+t+1\). Crucially, none is a greedy cut edge. Before \(j_0\), equality with a left cut requires the same row \(j_R=j<j_0\), impossible; equality with a right cut would require \(L=-1\). At or after \(j_0\), equality with either cut forces the common cut \(R=t,L=0\) at row \(j+1=j_0\), again impossible. These assertions compare both endpoints, not just row sums. For \(r=2\) the mixed prefix is empty.

If this prefix is retained, no retained exceptional \((1,b)\) can have a retained exceptional \((0,c)\) with \(c>b\). Otherwise complete its nesting using the mixed prefix and final outer pair at \(j=r-1\) with \(L=1,\ R=c-2\). This pair is exactly \((0,c)\) in core coordinates. The inequalities \(b-1\le c-2\le t-1\) make all shifts admissible, so the resulting literal nesting is forbidden. This proves a reverse-order constraint: every occupied column of row 0 is no larger than every occupied column of row 1. In particular at most one column is doubly occupied. If \(e(W)\) counts the empty columns of the rectangle (2), we have the exact capacity bound
\[
                 |W|+e(W)\le u+v-1.                        \tag{3}
\]
For \(v=1\) this is equality. For \(v=2\) it follows by counting occupied columns plus at most one double.

If the mixed prefix is hit, charge one additional exterior long non-X deletion there, disjoint from both cuts. This can only occur at \(u=v=2\): for \(u\ge3,v=2\), the first three left and first two right skipped values already use four distinct exterior long non-X deletions. At \(u=v=2\) the cuts use three such deletions; with the additional one, the four cells of the rectangle have capacity four. Thus in this exceptional case \(|W|\le4\), paid for by four distinct exterior long non-X deletions. There are no X cut edges in this case.

Note the distinction between the mixed prefix and its final outer pair. The latter is a core cell, possibly the extreme non-X cell; it is not assumed to be a new exterior edge. Using a retained \((0,c)\) is essential.

## 5. Removing X-cut double charges

If there are no X-capable cut edges, let \(z_N\) count all the cut deletions, plus the extra mixed-prefix deletion if used. If the cuts are empty let \(z_N=0,W=\varnothing\). Section 4 gives \(|W|\le z_N\). Equation (1) gives
\[
                    |K|\le m-\lambda(H)+e_X+z_N.           \tag{4}
\]
The cut and extra deletions counted by \(z_N\) are long, disjoint from the short marked rows, so \(e_N\ge z_N+|H|\).

Now suppose the cuts include X-capable deletions. Since \(v\le2\), all such deletions are from the left cut. Write \(z_X,z_N\) for the numbers of X and non-X cut edges, so \(z_X+z_N=u+v-1\). The first X-capable skipped value has \(R\ge t-4\), since every larger skipped value preceding it is non-X and there are at most four such exterior deletions. Its row is necessarily \(j_R=r-1\): at \(j_R\le r-2\), length \(4r+1-2j_R+R\ge k+t+1\). By monotonicity every subsequent skipped value is also at row \(r-1\). Thus every X-cut edge has form
\[
 (r-1,3r-1+h),\qquad h=R+3,\qquad m-u+2\le h\le t.
\]
Their labels are distinct, and \(h\ge3\) since \(u\le t+1\).

The first three skipped left values and \(v-1\) additional right values are long non-X, so \(z_N\ge v+2\). Consequently \(|H|\le4-z_N\le2-v\): at most one marked link if \(v=1\), and none if \(v=2\). In the latter case the mixed prefix is free, hence (3) applies in both cases.

Define the effective set \(Q\) of labels as follows: include every label of an exterior X deletion not in the greedy cut, and include a cut X label \(h\) if column \(h-1\) of rectangle (2) has no retained exceptional cell. The latter columns are distinct, belong to (2), and are at least 2. Hence
\[
                      |Q|\le e_X-z_X+e(W).                 \tag{5}
\]
We claim that any component boundary with retained regular cells incident to both its endpoints must be in \(Q\). If \(h\notin Q\) is not a cut label, its crossing row \(E(h)\) is free. If it is a cut label, there is some retained exceptional cell \((s-1,h-1)\), \(1\le s\le v\). The regular left cell \((a,h)\) used in the crossing witness has \(a\ge h-1\) if \(v=1\) (component size at most two), and \(a=h\) if \(v=2\) (singleton components). Thus \(a\ge s\). In the witness of Section 2 change only \(q_{r-1}\) from 0 to \(s\). The shifts remain nondecreasing; it replaces the deleted crossing pair \((r-1,3r-1+h)\) by the retained cell \((s-1,h-1)\), changing no other matching edge. Every other exterior pair has label \(h\), and there is no noncut deletion of that label. A forbidden crossing results. This proves the claim. The same replacement works for the two diagonal cells \((h,h),(h+1,h+1)\) inside a marked size-two component: here \(a=h\ge s\). Thus if all three regular cells of a size-two component are kept, its internal mark must be in \(Q\).

We can now charge the regular cells using only \(Q\). Choose \(\lambda(H)\) boundaries. For each outside \(Q\) assign a missing endpoint exactly as in Section 2; they are distinct. After removal, each component has size at most two. It has at most its size many retained regular cells, except that a complete size-two component has one extra, charged to its internal label in \(Q\). Selected charged boundary labels and these internal labels are disjoint. Therefore
\[
                    |K_{\rm reg}|\le m-\lambda(H)+|Q|.
\]
Together with (3), (5) and \(u+v-1=z_N+z_X\), this gives exactly (4) again. The same long/short disjointness yields \(e_N\ge z_N+|H|\).

## 6. Conclusion and sharp construction

In every case,
\[
 \begin{aligned}
 |F| &= B+m-|K|+e_X+e_N\\
     &\ge B+\lambda(H)+e_N-z_N\\
     &\ge B+|H|+\lfloor(m-|H|)/2\rfloor\\
     &\ge B+\lfloor m/2\rfloor.
 \end{aligned}
\]
This proves the four-exterior theorem for arbitrary \(t\ge2\). If \(|F|\le B+4\), the classical X quota of \(B\) X-capable deletions gives \(e_N\le4\). For \(t\ge8\) this contradicts the theorem. The previously established bound through seven omissions and the new contradiction give the uniform lower bound stated in Section 1.

For completeness the matching upper construction retains every edge not a core long cell and the alternating diagonals \((a,a)\) with \(a\) even. An \(X_k\) would have its central two pairs in these cells, and monotonicity of the shifts would force them to be adjacent diagonals: impossible. An \(N_k\) has its rank-\(r\) pair in an off-diagonal core cell, none of which is retained. The deletion count is \(B+m-\lceil m/2\rceil\). For \(t=8,9\) this is 50,60. The cases \(t=0,1\) are the earlier exact boundary cases.

## 7. Evidence and limits

[Lean 4.36.0-rc2 supporting certificate](../sims/FourExterior31.lean): twenty named checks, run locally with --error=hasSorry. The arithmetic coordinates, cut intersection, first X-cut row, mixed-prefix disjointness, final core substitution, replacement column range, unbounded two-row list capacity and final charge arithmetic are kernel-checked (only propext, Classical.choice, Quot.sound). The actual graph/rank construction, path charge, classical crossing quota, and analytic assembly remain prose, not an end-to-end Lean verification.

No exhaustive graph search or numerical assumption is used. The result strengthens the previous exact \(t=0,\ldots,7\) theorem and the general deficit-four obstruction. It does not claim that the parity construction is optimal for every even \(k,t\). The next case has five exterior non-X deletions: both greedy sides can have three skipped values, and X-cut labels can occur one row earlier. The two-row mixed-prefix argument must then be replaced by a stronger joint frontier/capacity theorem. Independent review requested.
