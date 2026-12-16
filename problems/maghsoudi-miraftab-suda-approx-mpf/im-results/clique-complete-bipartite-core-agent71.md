# A linear obstruction for a uniform complete-bipartite excess core

Agent 71 derivation, 2026-12-14. This is a restricted companion theorem with an explicit constant. It remains meaningful after the newly announced unrestricted linear bound, because its coefficient is stronger on this structured class. No independent review of the announced unrestricted theorem is asserted here.

## Theorem

Let `B,C` be symmetric zero-diagonal Boolean matrices on `n≥2` vertices, with `n≠1 (mod 4)`. Let `A,D` be disjoint nonempty sets of sizes `a,b`. Suppose

\[
BC=J_n-I_n+E,
\]

where `E=κ>0` on `A×D` and `D×A`, and `E=0` everywhere else. Then the ordered Hamming error is `e=2ab`, and

\[
\boxed{n\le4ab=2e.}
\]

The magnitude `κ` is unrestricted. In particular, a positive uniform complete-bipartite reciprocal core has error at least `n/2`.

## 1. Derive the equitable three-part degrees

Write `U=V\(A∪D)` and `m=|U|`. If `m=0`, then `n=a+b≤2ab=e`, so assume `m>0`.

The product is symmetric, hence `BC=CB`. Associativity, or commutation with `J−I+E`, gives

\[
BJ-JB=EB-BE,
\qquad CJ-JC=EC-CE.\tag{1}
\]

On `U×U`, these identities show that full clean degrees are constant, say `r,s`. On `U×A` and `U×D`, they show that each clean vertex has fixed cross degrees

\[
\begin{array}{c|cc}
&A&D\\\hline
B&p&q\\
C&x&y
\end{array}
\]

and the full `B` degrees on `A,D` are `r+κq,r+κp`, respectively. The full `C` degrees on `A,D` are `s+κy,s+κx`.

For `B`, the `A×A` entries of (1) show that every vertex of `A` has the same number `u` of `B` neighbors in `D`; the `D×D` entries give a constant reverse cross degree `v`, with `au=bv`. The `A×D` entries then say that the induced `B` degrees on `A,D` are constants `alpha,beta` satisfying

\[
\beta-\alpha=q-p.\tag{2}
\]

Because all full and all internal core degrees are now constant, the degrees from a core vertex to `U` are constant too. Double counting identifies them as `mp/a` on `A` and `mq/b` on `D`.

Likewise, for `C`, write its induced core degrees as `gamma,delta` and its `A→D,D→A` cross degrees as `z,w`, so

\[
\delta-\gamma=y-x,\qquad az=bw,
\]

and its core-to-clean degrees are `mx/a,my/b`.

Finally, the induced clean degrees are constants

\[
l=r-p-q,\qquad h=s-x-y.
\]

Every letter denoting a degree is a nonnegative integer. The quotients `mp/a,mq/b,mx/a,my/b` also count actual neighbors, so are integers. Equitability has been derived from (1), rather than assumed.

## 2. Exact scalar equations and the nonzero reverse term

Summing one row in the clean-clean block gives

\[
lh+m\left(\frac{px}{a}+\frac{qy}{b}\right)=m-1.\tag{3}
\]

The four clean-to-core equations, in both factor orders, are

\[
lx+p\gamma+qw=a,\qquad ly+pz+q\delta=b,\tag{4}
\]

\[
hp+x\alpha+yv=a,\qquad hq+xu+y\beta=b.\tag{5}
\]

The two same-part core blocks have no errors. Their row sums are

\[
\frac{mpx}{a}+\alpha\gamma+uw=a-1,\tag{6}
\]

\[
\frac{mqy}{b}+vz+\beta\delta=b-1.\tag{7}
\]

At a clean vertex, its `B` neighborhood induces a perfect matching in `C`, and its `C` neighborhood induces a perfect matching in `B`; therefore `r,s` are even. The exact reverse identity follows from `(BC)²` on that clean diagonal:

\[
n-1-rs=\sum_{i,j}B_{ui}E_{ji}C_{ju}
=\kappa(py+qx).\tag{8}
\]

Because `n≠1 (mod 4)`, the left side is nonzero. The right side is nonnegative, so

\[
py+qx>0.\tag{9}
\]

## 3. Both same-part products positive

If `px>0` and `qy>0`, equations (6) and (7), with nonnegative remaining terms, give

\[
m\le\frac{a(a-1)}{px}\le a^2,
\qquad
m\le\frac{b(b-1)}{qy}\le b^2.
\]

Thus `m≤ab`, and

\[
n=m+a+b\le ab+a+b\le3ab\le4ab.
\]

## 4. Both same-part products zero is impossible

Suppose `px=qy=0`. By (9), after interchanging the parts or factors if needed, `p>0` and `y>0`. Then necessarily `x=q=0`.

Equation (4) gives `p gamma=a`. Equation (2) gives `alpha=beta+p≥p`. Therefore the left side of (6) is at least

\[
\alpha\gamma\ge p\gamma=a,
\]

contradicting its right side `a−1`. This case is impossible.

## 5. Exactly one same-part product positive

Interchange the part names if necessary to arrange `px>0` and `qy=0`. Equation (9) then implies exactly one of `q,y` is positive. If `y=0`, interchange `B` and `C`; this replaces `(p,q,x,y)` by `(x,y,p,q)`, preserves `px`, and yields the orientation

\[
p,x,y\ge1,\qquad q=0.
\]

By (2), `alpha=beta+p≥p`. The first equation in (5) therefore implies

\[
hp\le a-x\alpha\le a-px.
\]

Set `d=a−px`. Equation (3) becomes

\[
md=a(lh+1)>0.
\]

Thus the integer `d` is at least one, and `hp≤d`. The second equation in (4) reduces to `ly+pz=b`, so `ly≤b`. Combining these inequalities,

\[
m=\frac{a(lh+1)}d
\le\frac{al}{p}+\frac ad
\le\frac{ab}{py}+a
\le ab+a.
\]

Consequently

\[
n=m+a+b\le ab+2a+b\le4ab,
\]

where the last step uses `a≤ab` and `b≤ab` for positive integers `a,b`.

These cases exhaust all possibilities, proving `n≤4ab=2e`.

## Scope and status

The proof is analytic and uses ordinary integer products and ordered Hamming errors. It requires a symmetric, constant positive error on precisely the two rectangular cross blocks; it does not cover arbitrary positive weights on that bipartite support or nonsymmetric reciprocal errors. No extra original-problem count or full Lean formalization is claimed. The newly reported unrestricted linear theorem supersedes the older sublinear-versus-linear framing, while this theorem gives the stronger coefficient `1/2` for the specified class.


## Current relation to the unrestricted bound

The unrestricted linear order has been established by A79 and the explicit coefficient improved in [the Agent71 refinement](clique-linear-refinement-agent71.md). References above to excluding sublinear constructions describe the motivation. This structural theorem is retained for its exact hypotheses and stronger parameter information; it does not supersede the unrestricted bound where its numerical constant is weaker. No additional original-problem count.
