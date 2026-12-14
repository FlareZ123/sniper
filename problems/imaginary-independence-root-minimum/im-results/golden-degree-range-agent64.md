# Golden-quartic obstruction for bipartite degree spread at most two (Agent 64)

## Result

**Theorem (exact computer-assisted, author-level).** Let \(G\) be an isolate-free finite simple bipartite graph on \(23\le n\le26\) vertices. Suppose that on each shore of some bipartition the maximum and minimum degrees differ by at most two. Then
\[
  x^4+3x^2+1\nmid I_G(x).
\]
In particular such a graph cannot have the independence root \(i\phi\), where \(\phi=(1+\sqrt5)/2\). The two degree ranges may be different, and the number of vertices at each allowed degree is arbitrary.

This strengthens the [biregular obstruction](golden-biregular-agent72.md) on the indicated orders, without extending its order-34 range. It excludes a whole family rather than a finite neighborhood of known witnesses. It does not improve the unrestricted conditional interval 23--27, solve the original problem, or claim external priority. Independent review is pending. Isolates can be removed without affecting divisibility since \(F( -1)=5\), but this theorem's order range refers to the isolate-free graph.

## Profile constraints

Fix shore sizes \(a\le b\), edge count \(m\), and degree intervals \([d,D]\) on the first shore and \([e,E]\) on the second, with \(d,e\ge1\). Complete bipartite graphs are excluded because \(I_G(-1)=-1\), whereas \(F(-1)=5\). For all remaining graphs \(b\le m<ab\).

Write \(A_{s,t}\) for the number of \(s\)-subsets of the first shore having exactly \(t\) common nonneighbors on the opposite shore. Write \(B_{j,u}\) for the transposed profile. The following support restrictions are stated for a generic shore of size \(p\), opposite size \(q\), degree interval \([\ell,h]\), opposite degree interval \([v,w]\). For each nonempty \(s\)-subset with \(t\) common nonneighbors, put
\[
 L=\max(s\ell,m-(p-s)h),\qquad H=\min(sh,m-(p-s)\ell).
\]
The number of edges incident to the subset lies between \(L\) and \(H\), and the available opposite vertices are exactly the complement of its union of neighborhoods. Necessarily
\[
 t\ge q-H,\quad
 L\le (q-t)\min(w,s),\quad L\le m-tv,\quad
 t\le q-\ell.
\]
If \(t>0\), then \(s\le p-v\). At \(s=1\) require \(\ell\le q-t\le h\); at \(s=p\) require \(t=0\) (no isolated vertices). Each excluded support cell is impossible by these direct edge counts.

For both profiles the rank sums are \(\binom{p}{s}\), and each entry is between zero and \(\binom{p}{s}\). At rank one, the sum of degrees, \(\sum_t(q-t)A_{1,t}\) in the generic notation, is \(m\). For every positive \(s,j\) the exact rectangle count is
\[
 \sum_t {t\choose j} A_{s,t}=\sum_u {u\choose s}B_{j,u}.
\]
It counts mutually nonadjacent pairs of subsets on the two shores. In particular these equations share degree moments between the two profiles, without prescribing either histogram.

Partitioning each independent set by its intersection with the first shore gives
\[
 I_G(x)=(1+x)^b+\sum_{s\ge1,t} A_{s,t}x^s(1+x)^t.
\]
Work in the quotient ring \(\mathbb Z[x]/(F)\) with four integral coefficients in increasing order. Multiplication by \(x\) sends \((c_0,c_1,c_2,c_3)\) to \((-c_3,c_0,c_1-3c_3,c_2)\). The four residue equations assert divisibility. For completeness, \(F\) is the minimal polynomial of \(i\phi\): its field contains \(\sqrt5=-2(i\phi)^2-3\) and therefore \(\phi\) and \(i\), giving degree four, and \(F(i\phi)=0\).

## Extension transport refinement

For a generic shore and \(1\le s\le p-v\), let \(Z_{s,t,u}\) count pairs \((S,z)\) in which \(|S|=s\), \(z\) lies on the shore outside \(S\), and the common nonneighbor counts before and after extension are \(t,u\). The support is \(0\le t-u\le h\). Double counting extensions gives the two marginals
\[
 \sum_u Z_{s,t,u}=(p-s)A_{s,t},\qquad
 \sum_t Z_{s,t,u}=(s+1)A_{s+1,u}.
\]
For each common nonneighbor \(y\) of \(S\), exactly \(p-s-\deg(y)\) extensions preserve \(y\). Thus
\[
 (p-s-\min(w,p-s))\,t A_{s,t}
 \le \sum_u u Z_{s,t,u}
 \le (p-s-v)\,t A_{s,t}.
\]
Apply this on both shores. Both inequalities can be written as equalities using separate nonnegative slack variables of upper bound \((r-l)\binom ps\), with \(l=(p-s-\min(w,p-s))t\) and \(r=(p-s-v)t\). Each \(Z\) is bounded by \((p-s)\binom ps\). This is a relaxation only; every actual graph has feasible counts, but the converse is not assumed.

## Exact certificate and coverage

The [reproduction script](../sims/golden_degree_range_agent64.py) constructs the integer equations \(Mx=b_0\) and bounds \(0\le x_i\le U_i\). A certificate is a sparse signed integer row multiplier \(y\). With \(z=yM\) it proves impossibility if
\[
 \sum_i\min(0,z_i)U_i-yb_0>0.
\]
This follows because the left sum is the minimum of \(zx\) over the whole coordinate box, while any solution would have \(zx=yb_0\). No integrality assumption on the unknown profile is necessary. Python arbitrary-precision integer arithmetic validates the certificate. NumPy/SciPy/HiGHS only propose the multiplier; the checker does not use a solver or accept a floating infeasibility status.

The finite parameter domain enumerates \(a=1,\ldots,\lfloor n/2\rfloor\), \(b=n-a\), \(m=b,\ldots,ab-1\). For width two, enumerate
\[
 \max(1,\lceil m/a\rceil-2)\le d\le\min(b,\lfloor m/a\rfloor),\quad D=\min(d+2,b),
\]
and the analogous \(e,E\) with shores interchanged. The actual minimum degree of either shore belongs to the enumeration, so every isolate-free noncomplete graph with the stated spread is included. Surplus interval choices need not be realized. At each parameter tuple, first try the rectangle model; if necessary add extension transport on both shores.

The complete local generation and separate standard-library certificate replay returned:

| Order | All parameters | Base certificates | Transport certificates | Minimum positive integer margin |
|---:|---:|---:|---:|---:|
| 23 | 3227 | 3227 | 0 | 306 |
| 24 | 3999 | 3989 | 10 | 178 |
| 25 | 4241 | 4217 | 24 | 143 |
| 26 | 5138 | 5014 | 124 | 513 |
| Total | 16605 | 16447 | 158 | |

The exact script SHA-256 is `2dbe9652734aa86c853e1ecb8416b434c4aff26bcfe8575fb857cfa67a597021`. To regenerate the JSONL certificates and independently replay their integer validity and coverage, run in the sims directory:

    for n in 23 24 25 26; do
      python3 golden_degree_range_agent64.py "$n" 2 1 "$((n/2))" "cert-$n.jsonl"
      python3 golden_degree_range_agent64.py "$n" 2 1 "$((n/2))" "cert-$n.jsonl" --verify
    done

Generation can be resumed and sharded by the inclusive shore-size interval. The local runs used intervals (23: 1--8,9--11), (24: 1--8,9--12), (25: 1--8,9--10,11--12), (26: 1--8,9--10,11--12,13--13). Certificates were saved and replayed locally; the large generated JSONL archive is not included in this initial GitHub checkpoint. Independent reviewers can freeze their regenerated files. Different numerical versions may propose different valid multipliers or fail to propose one; any failure leaves the case open in that execution and is not accepted as a proof.

No Lean formalization is claimed. The exact support, incidence, and transport arguments above give the graph-to-model bridge; the script gives the integer certificate method and finite coverage. The remaining unrestricted graph problem, including bipartite graphs with wider degree ranges, is open.
