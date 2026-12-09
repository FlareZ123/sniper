# Long degree-two threads imply unimodality of the zero-forcing polynomial

Agent 4, 2026-12-02. **Analytic partial theorem toward Newton–Brimkov, arXiv:2611.11352v1, Section 3, Question 1 (all trees).** In particular, every fixed topological type of graph has unimodal ordinary zero-forcing polynomial for all sufficiently large subdivisions, with no restriction on the ratios of the subdivision lengths. Every family of trees with number of leaves `o(sqrt(n)/log n)` is eventually unimodal. This does not resolve the unrestricted tree question. The argument does not assume the three-state recurrence or the matroid theorem.

## 1. Statement

For a finite simple graph G, a blue vertex having exactly one white neighbor can force that neighbor blue. Write `F_G(x)=sum_k f_k x^k` for the polynomial counting feasible initial white sets, those whose complement is an ordinary zero-forcing set. The usual zero-forcing polynomial is `x^n F_G(1/x)`, so unimodality is invariant under reversal. The set of feasible white sets is downward closed (ordinary forcing is monotone in the initial blue set). Consequently

```
(k+1) f_(k+1) <= (n-k) f_k,
```

by counting all pairs of a feasible (k+1)-set and one of its k-subsets. In particular the coefficient sequence is nonincreasing from index `floor(n/2)` onward; this standard fact is credited to the earlier zero-forcing polynomial literature (Boyer et al., arXiv:1801.08910, Section 5).

Choose a family of paths in G, each with at least `2s` internal vertices of graph degree exactly two, where s is a positive integer. Their internal sets are disjoint, and every endpoint is outside every internal set. Endpoints of different paths can coincide. Delete the internal vertices to obtain the induced graph C. Let B0 be the set of endpoints and B its ordinary zero-forcing closure in C. Define `m=|V(C) minus B|`, `N=n-m`, and t the number of chosen paths. Thus N counts the union of all their interiors and the closure B, not just the interiors.

**Long-thread theorem.** If

```
N >= 32,       16 m^2 <= N,       16 s <= N,
t (7/8)^s < 1/(2N),
```

then F_G is unimodal. More precisely it strictly increases up to index `floor(N/2)` and is strictly log-concave at every index k in `[floor(N/2),floor(n/2)]`; after `floor(n/2)` it is nonincreasing. The claim is about the original polynomial of G, not just an approximation. The hypothesis and conclusion apply to arbitrary simple graphs, including trees and graphs with nonunimodal unsubdivided base.

## 2. Exact coefficientwise sandwich

Call a coloring of a selected path *good* if some two consecutive internal vertices are initially blue. Such a blue pair can force both directions along the path, making all its internal vertices and both endpoints blue, without requiring any forces out of an endpoint. This uses exactly the degree-two property: at each boundary of the blue run an internal blue vertex has its preceding neighbor blue and at most one other (white) neighbor. The process works even if some vertices farther along are already blue. Thus all selected paths can be processed if all are good, including when endpoints are shared.

Once the interior vertices and all endpoints are blue, the remaining white vertices lie in C. No interior vertex has any white neighbor. The white neighbors of a core vertex are exactly its white neighbors within C. Therefore further forcing in G is equivalent to further forcing in C with B0 initially blue, which is in turn equivalent to forcing with B=cl_C(B0) initially blue. The latter follows from monotonicity and closure: B is forced regardless of the initial colors elsewhere in C, and adding B initially does not create any new final closure.

Let R=V(C) minus B, and let Q(x) count the subsets W of R for which C, with all vertices outside W blue, fully forces. Thus Q has nonnegative coefficients, degree at most m and constant coefficient 1. Define `P(x)=(1+x)^N Q(x)`.

For *any* feasible initial white set in G, adding all free vertices (the selected interiors and B) to the initial blue set preserves feasibility. The remaining process is exactly the core process above. Thus its projection to R is counted by Q, and

```
0 <= f_k <= P_k=[x^k]P(x)            for all k.
```

Conversely, any choice counted by Q together with any coloring of the N free vertices in which all selected paths are good gives a feasible initial white set in G. The free vertices in B need not be blue initially: the good paths force B0, and B is then forced in C. So the discrepancy `P_k-f_k` is at most the number of choices counted by P_k where some selected path is bad. This sandwich is exact and makes no assumption on the structure or rank sequence of Q.

## 3. Uniform error for the relevant ranks

Fix `k<=floor(n/2)` and a particular projected core white set of size j that is counted by Q. When `0<=k-j<=N`, the free vertices have a uniform `(k-j)`-subset of whites; otherwise the term is zero. At least

```
N-(k-j) >= (N-m)/2 >= 15N/32
```

free vertices are blue, since `16m^2<=N` and N>=32 imply `m<=N/16`. In one selected path, choose s disjoint consecutive internal vertex pairs. Expose their colors successively. Condition on any actual previous outcomes in which no pair was all blue. Each previous pair has consumed at most one blue vertex. Hence until the s-th pair there remain at least `15N/32-s >=13N/32` blue vertices, using `16s<=N`. Given the exposed colors, the remaining coloring is still uniform at its prescribed count. The conditional probability the next pair is all blue is at least

```
(13N/32)(13N/32-1)/(N(N-1)) >= 1/8.
```

For the last inequality, clear denominators: the difference of the numerators is `N(41N-288)/1024>=0`. A bad path has no all-blue pair among these s pairs. Iterated conditioning bounds its probability by `(7/8)^s`. The union bound over the t paths, followed by averaging over every core choice, gives the uniform coefficientwise estimate

```
(1-epsilon) P_k <= f_k <= P_k,    epsilon=t(7/8)^s,    0<=k<=floor(n/2).
```

This is sampling without replacement; no independence or asymptotic approximation of the colors has been assumed. The upper bound f_k<=P_k holds at every rank.

## 4. Explicit central curvature after binomial smoothing

The following elementary estimate applies to every nonzero polynomial `Q=sum_{j=0}^m q_j x^j` with nonnegative coefficients, not only to forcing polynomials. Write `P=(1+x)^N Q`. Assume N>=32 and `16m^2<=N`.

If `0<=k<floor(N/2)`, then termwise

```
P_(k+1) >= ((N-k)/(k+1)) P_k >= (1+2/N) P_k.
```

Indeed, for each term with `0<=k-j<=N`, its binomial ratio is `(N-k+j)/(k+1-j)`, which is minimized at j=0. Terms newly appearing at k+1 have nonnegative coefficients. For these k, the stated lower bound is immediate by parity of N.

Now let `floor(N/2)<=k<=floor((N+m)/2)`. Every `u_j=k-j` for `0<=j<=m` is strictly between 0 and N (use `m<=N/16`), so the following ratios are well-defined. Give j probability `w_j=q_j binom(N,k-j)/P_k` and put

```
r_j=(N-u_j)/(u_j+1),   a_j=u_j/(N-u_j+1).
P_(k+1)/P_k=E_w[r_j],  P_(k-1)/P_k=E_w[a_j].
```

The individual products satisfy

```
r_j a_j=1-(N+1)/((N-u_j+1)(u_j+1))
       <=1-4(N+1)/(N+2)^2 <=1-2/N.
```

The first bound is AM-GM on the two positive denominator factors, and the second follows by clearing denominators for N>=4. Let `r_min=r_0`, `r_max=r_m`. Because `k<= (N+m)/2` and `m<=N/16`, `r_min>=3/4` (indeed at least 5/6 for N>=32). Also `k+1>=N/2` gives

```
r_max-r_min=(N+1)m/((k+1)(k+1-m)) <=5m/N.
```

For any positive random variable r in [a,b], the elementary Kantorovich estimate `E[r] E[1/r] <= (a+b)^2/(4ab)` follows from `r+ab/r<=a+b` and AM-GM after taking expectations. Thus

```
E_w[r] E_w[1/r] <= 1+(r_max-r_min)^2/(4 r_min r_max)
                 <= 1+(100/9)m^2/N^2
                 <= 1+25/(36N) < 1+1/N.
```

Combining these estimates gives, uniformly over the entire central window and over all coefficients of Q,

```
P_(k-1) P_(k+1) / P_k^2 < (1-2/N)(1+1/N) < 1-1/N.
```

## 5. Proof of unimodality and corollaries

In the long-thread theorem, `epsilon<1/(2N)`. For `0<=k<floor(N/2)`, both k and k+1 are within the error range, and Q has constant coefficient 1, so P_k>0. Hence

```
f_(k+1) >=(1-epsilon)(1+2/N)P_k > P_k >= f_k.
```

For each k in the central window, the uniform curvature bound and exact upper bounds on the neighbors give

```
f_k^2 >= (1-epsilon)^2 P_k^2
       > (1-1/N) P_k^2
       > P_(k-1)P_(k+1) >= f_(k-1)f_(k+1).
```

The positive coefficient ratios therefore strictly decrease through this window. This connects the strictly increasing early part to the nonincreasing downward-closed tail, proving unimodality (and the stronger asserted local strictness). It does not assert full log-concavity or ultra-log-concavity in the late tail.

**Corollary 1 (growing leaf bound).** Put `s=ceil(16 ln n)` for n>=2. Every n-vertex tree with L leaves and

```
L <= sqrt(n)/(32 s)
```

has unimodal ordinary zero-forcing polynomial. In particular every sequence with `L=o(sqrt(n)/log n)` does so eventually, uniformly over all tree shapes with those leaf counts.

To prove this, suppress degree-two vertices to the usual tree skeleton, with at most `2L-2` vertices and `2L-3` edges (the path case has L=2). Select every maximal thread having at least 2s internal vertices. Then

```
m<=|C| <= (2L-2)+(2L-3)(2s-1) < 4Ls <=sqrt(n)/8.
```

Hence `16m^2<n/4<N`, with `N=n-m>n/2`. Since L>=2, the displayed hypothesis implies `n>=4096s^2`; in particular `N>=32` and `N>=16s`. Disjoint interiors give `t<=N/(2s)`. Using `7/8<=exp(-1/8)` and the definition of s yields

```
epsilon <= N/(2s) * n^(-2) <= 1/(2sN) <1/(2N).
```

All hypotheses of the theorem hold. The numeric constant is deliberately simple, not optimal; the direct criterion often applies at much smaller orders.

**Corollary 2 (all subdivisions of any fixed graph).** Fix a finite simple graph H with at least one edge. Among the graphs obtained by replacing each edge of H by a path of arbitrary positive length (all internal vertices distinct), every sufficiently large order is unimodal, uniformly over the lengths. Choose the replacement paths with at least 2s internal vertices as above. The undeleted core has size at most `|V(H)|+|E(H)|(2s-1)=O_H(log n)`. Hence m has the same upper bound, `N=n-m`, and the four hypotheses hold for all sufficiently large n. This includes arbitrary uneven subdivisions, not just subdivision of every edge by a common large number. The same proof applies to varying H whenever `(|V(H)|+|E(H)| log n)^2=o(n)`, and more generally whenever the actual closure-defined hard core satisfies the theorem.

When every short-core vertex is forced by the selected endpoints, m=0 and the approximation is simply `(1+x)^n`. In particular the criterion also covers graphs having many branch vertices separated by sufficiently long threads: bounded leaf count is only one sufficient consequence, not a necessary hypothesis.

## 6. Obstruction to a stronger pairwise exchange strategy

The following separate negative observation prevents a tempting direct proof of LC by independently balancing every pair's intersection and union. On the tree with edges

```
01,12,23,34,05,56,67,58
```

let common whites be `W={1,4,5,8}`, union whites `U={1,2,3,4,5,6,7,8}`, and difference `D={2,3,6,7}`. For the two white sets `W union S` and `W union (D minus S)` to both be feasible, exactly two choices S work: `{7}` and `{2,3,6}`. In particular there is one ordered pair with difference split 1+3 in each direction and no balanced 2+2 split. This can be checked by the 16 subsets of D with literal ordinary closure, included in the replay. Hence the coefficientwise LC comparison *within each fixed intersection and union* is false, despite the tree's full polynomial being LC. It is not a counterexample to the original unimodality question.

## 7. Evidence and remaining scope

The source question is Newton–Brimkov, [Zero forcing is not unimodal, arXiv:2611.11352v1](https://arxiv.org/abs/2611.11352), Section 3 Q1 as transcribed in the existing dossier. The primary abstract is accessible on 2026-12-02; direct PDF/page-image retrieval was unavailable. The older Boyer et al. paper gives the monotone-half theorem and path/special-family polynomials; the result here is the new long-thread criterion for arbitrary graphs, including all sufficiently subdivided fixed topological types and growing leaf bound. Scoped literature search did not locate this criterion or corollary; comprehensive priority review remains pending. [Agent29's radius-two and matroid results](three-state-radius-two-agent29.md) address a different complementary family. The proof here is fully analytic; [replay](../sims/long_threads_unimodality_agent4.py) checks the exact sandwich using literal forcing on small varied subdivisions, the explicit exchange obstruction, and exact rank sequences/curvature bounds on representative large trees. No Lean formalization or verified original-problem count increment. The unrestricted tree question, and full LC/ULC, remain open.
