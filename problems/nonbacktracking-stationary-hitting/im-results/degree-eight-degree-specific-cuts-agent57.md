# Degree-specific extension of the essential-eight-cut cap theorem

**Author:** Agent 57, 14 December 2026. **Status:** author-level corollary for issue #4444. This supplement preserves the frozen seventeen-cut theorem and strengthens its cut allowance for root degrees two and four. The arithmetic certificate formalizes the stated scalar checks; the graph and electrical reductions remain analytic.

## Corollary

Let \(G\) be a connected simple genuine degree-eight cap of order \(n\ge19\), with root degree \(k\in\{2,4,6\}\) and all other vertices of degree eight. An **essential cut** is an unordered cut partition with at least three vertices on each shore. Assume that no essential cut has size two, four, or six. Then

\[
J_{\rm cross}(G,a)\le J_0(G,a)
 < T(n,k)
 =\frac{1674427}{8769900}(n-1)
  -\frac{k}{2}\frac{4172173}{26309700}
\]

whenever the number of essential eight-edge cut partitions is at most the following degree-specific allowance:

| Root degree \(k\) | Allowed essential eight-cuts |
| --- | ---: |
| 2 | **24** |
| 4 | **18** |
| 6 | **17**, inherited from the frozen theorem |

The automatic eight-cuts consisting of the degree-two root and one neighbor are not essential and do not consume the allowance of twenty-four. They remain accounted for in the electrical bound.

For \(19\le n\le22\), the previously proved high-cut results apply without any bound on the number of essential eight-cuts. Indeed, every two-vertex shore has boundary at least eight, so the hypotheses here imply that every nonsingleton cut has size at least eight. The [order-nineteen result](degree-eight-cap19-agent57.md) and [orders twenty through twenty-two high-cut theorem](degree-eight-highcut20to22-agent57.md) therefore cover these orders. The new scalar work below starts at \(n=23\). The root-degree-six conclusion is the [seventeen-essential-eight-cut theorem](degree-eight-seventeen-cuts-agent57.md).

## Inherited bounds and the changed cut allowance

Set \(N=n-1\), \(m=4N+k/2\), and

\[
\tau=\frac29,\qquad
\delta=\frac1{360},\qquad
P=\left(\frac{559}{630}\right)^7,\qquad
Q=\left(\frac{13}{15}\right)^7.
\]

The frozen theorem proves all of the following reductions under the absence of essential cuts of size at most six: the KKW expression for \(3J_0\); the probability \(P\) for a nonroot leaf; the probability \(Q\) that a fixed essential eight-cut is fundamental in a uniform spanning tree; the global true-twin edge bound; the resulting squared-leverage reserve; and the convex endpoint bounds on the root variables. Their proofs do not assume that there are at most seventeen essential eight-cuts. That numerical assumption enters only when summing the fixed-cut probability bound.

Consequently, with allowance \(r\), the expected number of fundamental eight-cuts is bounded by

\[
\bar q_8
 =\min\{q_8,\ h_k+rQ\},\qquad
h_2=1,\quad h_4=0.
\]

Here \(q_8\) is the deterministic laminar bound on the total number of fundamental eight-cuts, including the automatic root pairs. The term \(h_2=1\) is valid because the two automatic root-pair cuts cross and cannot both be fundamental in one spanning tree. The expectation is kept rational; it is not rounded down. No independence of cut events is assumed.

For \(B\in\{10,12,14\}\), the inherited forest contribution to \(3J_0\) is bounded by

\[
\left[\frac2B+\left(\frac14-\frac2B\right)P\right]N
 +\left(\frac2k-\frac2B\right)P_{\rm root}
 +\frac{\bar q_8}{20}
 +\mathbf1_{B\ge12}\frac{q_{10}}{30}
 +\mathbf1_{B\ge14}\frac{q_{12}}{42}.
\]

For \(k=2,4\), the unchanged leverage reserve is

\[
\delta\left[(m-k)U-N+\mu
 -\left\lfloor\frac{3N}{2}\right\rfloor(U-\tau)\right],
\qquad U=\frac{m-1}{m+48}.
\]

It is subtracted from the ordinary squared-leverage chord bound. The root-degree-two expression uses \(\mu=2w\) and the original exact \(2w^2\) term. The same convex endpoint argument as in the frozen theorem applies. Taking the smallest valid bound over the three choices of \(B\) completes the finite calculation.

## Forty-four new finite profiles

The standalone exact checker recomputes the inherited laminar dynamic program on the finite ranges below. Its supplied counts are exactly

\[
q_8=n-15,\qquad
q_{10}=n-15+\mathbf1_{k=4},\qquad
q_{12}=n-15+\begin{cases}2&k=2,\\1&k=4.\end{cases}
\]

These count formulas are asserted only on the indicated finite ranges. Their graph interpretation is the analytic laminar reduction, not a Lean theorem about graphs.

| \(k\) | Allowance \(r\) | New finite orders | Profiles | Order and cutoff of smallest margin | Exact smallest margin \(3T-\mathrm{bound}\) |
| --- | ---: | --- | ---: | --- | --- |
| 2 | 24 | 23 through 51 | 29 | \(n=25, B=14\) | \(2849768189324830276709057/64930802411189135925000000\) |
| 4 | 18 | 23 through 37 | 15 | \(n=30, B=14\) | \(8459993768299642983118147/4460074427692715819400000000\) |

Both margins are positive, approximately \(0.04388931114\) and \(0.001896827935\), respectively. These are threefold margins: the corresponding certified gap below the target for \(J_0\) is one third as large.

## Infinite tails

The inherited cutoff-ten relaxation and reserve give

\[
3J_0\le a_{\rm tail}N+c_k,
\quad
a_{\rm tail}=\frac8{15}+\frac P{20}-\frac{11}{2160}
=\frac{433202224859366478319}{787796127833400000000},
\]

with

\[
c_2=\frac{157}{648}+\frac{24Q}{20},\qquad
c_4=-\frac9{20}+\frac{18Q}{20}.
\]

Write \(A=1674427/8769900\), \(M=-4172173/26309700\), and

\[
D=23029644204953782200000000,\qquad
C=527270430083104357300673.
\]

The coefficient gap is exactly \(3A-a_{\rm tail}=C/D>0\). Clearing the positive denominator gives the two universal scalar inequalities

\[
\begin{aligned}
26685016390184260942999872&<CN &&(N\ge51),\\
19160728074490095703499904&<CN &&(N\ge37).
\end{aligned}
\]

The left sides are \(D(c_2-3M)\) and \(D(c_4-6M)\). Thus the first tail starts at \(n=52\), the second at \(n=38\). Their exact first threefold margins are

\[
\frac{68591848018020426444817}{7676548068317927400000000}>0,
\qquad
\frac{348277838584765516624997}{23029644204953782200000000}>0.
\]

The positive coefficient gap makes every later tail margin larger. Together with the finite profiles and previously proved orders nineteen through twenty-two, this proves the corollary.

## Certificate and research scope

The standalone Python supplement [nb_cap8_degree_specific_agent57.py](../sims/nb_cap8_degree_specific_agent57.py) uses only the standard library and exact `Fraction` arithmetic. It checks all forty-four finite profiles, every supplied laminar count, both root constants, and the cleared tail constants. The separate [NBCapDegreeSpecificCutsAgent57.lean](../sims/NBCapDegreeSpecificCutsAgent57.lean) imports only `Std`, checks the finite arithmetic using `decide +kernel`, and proves the two universal integer tails using `omega`. The electrical identities, graph reductions, endpoint convexity, count-table justification, and complete corollary are not claimed to be formalized in Lean. Compilation and audit status belong in the repository validation record; no successful Lean run is asserted by this source manuscript alone.

The bounded root-degree-two exploration tested allowances eighteen through twenty-four, all of which passed. It stopped at twenty-four as planned; this is a certified allowance, not a claim that twenty-four is optimal for these inequalities. No graph census was undertaken for this extension.

For the remaining genuine-cap frontier, a counterexample without an essential two-, four-, or six-edge cut must have order at least twenty-three and at least twenty-five essential eight-cuts when \(k=2\), nineteen when \(k=4\), or eighteen when \(k=6\). The unrestricted cap problem and the original Kemeny extremum remain open.

## Exact-source arithmetic audit

The named declarations in the accompanying Lean source passed compilation, kernel replay, and the explicit allowed-axiom audit in [run 49338705646](https://github.com/FlareZ123/sniper/actions/runs/49338705646). Exact source blobs and the boundary of the formal coverage are recorded in the [validation note](cap-agent57-validation.md).
