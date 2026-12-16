# Width-six signature universe: exact enumeration and arithmetic

**Status:** verified combinatorial reduction; not a graph theorem and not a reachable-state closure.

## Definition

A path record consists of two unordered endpoint labels from the six live labels, a subset of the other labels marked as live internal vertices, and a total path-edge length \(l\). If it uses \(s\) live labels, then \(s\ge 2\), the internal set has size \(s-2\), and \(l\ge s-1\). Its contribution to the coarsened budget is \(l+2\).

A signature is an unordered collection of \(k\in\{0,1,2,3\}\) pairwise vertex-disjoint path records, with
\[
\sum_{j=1}^k(l_j+2)\le 32.
\]
There can be at most three components because each component uses at least two of the six live labels.

## Closed-form count

Fix component sizes \(s_1,\ldots,s_k\ge2\), with \(S=\sum s_j\le6\). The number of ordered choices of disjoint used-label sets is
\[
\frac{6!}{(6-S)!\prod_j s_j!}.
\]
For each component, choose its unordered endpoint pair in \(\binom{s_j}{2}\) ways. Write \(l_j=s_j-1+x_j\), where \(x_j\ge0\). The budget condition becomes
\[
\sum_j x_j\le 32-S-k.
\]
The number of such length assignments is \(\binom{32-S}{k}\). Dividing by \(k!\) removes the artificial component order. Thus the number of \(k\)-component signatures is
\[
\sum_{\substack{s_1+\cdots+s_k=S\\s_j\ge2,\ S\le6}}
\frac{1}{k!}\,
\frac{6!}{(6-S)!\prod_j s_j!}
\left(\prod_j\binom{s_j}{2}\right)
\binom{32-S}{k}.
\]

The resulting counts are:

| Components | Signatures |
|---:|---:|
| 0 | 1 |
| 1 | 6,720 |
| 2 | 138,690 |
| 3 | 39,000 |
| **Total** | **184,411** |

For three components, \(S=6\) forces \(s_1=s_2=s_3=2\). Hence the records form a perfect matching of all six labels, have no live internal labels, and satisfy \(l_1+l_2+l_3\le26\). There are 15 perfect matchings and \(\binom{26}{3}=2,600\) admissible length triples, giving \(39,000\).

## Deficit-bucket compatibility

For a sorted six-entry deficit vector, let \(e\) be the number of labels with deficit at most two and \(i\) the number with deficit at most one. For \(k\) components, choose \(2k\) endpoints from the \(e\) eligible labels, pair them, choose \(r\) internal labels from the remaining \(i-j\) low-deficit labels, assign each internal label to one of the \(k\) components, and choose admissible lengths. The resulting exact count is
\[
\frac{(2k)!}{2^k k!}
\sum_{j=0}^{\min(i,2k)}
\binom{i}{j}\binom{e-i}{2k-j}
\sum_{r=0}^{i-j}\binom{i-j}{r}k^r
\binom{32-2k-r}{k}.
\]
There are \(\binom{9}{3}=84\) sorted deficit buckets. Exactly 80, 64, and 28 buckets are endpoint-compatible with one, two, and three components, respectively.

## Reproduction and scope

Run python3 sims/width6_signature_count.py. It explicitly enumerates path records, disjoint pairs, and perfect matchings for triples, then checks the closed form and all 84 deficit buckets.

Run lean sims/WidthSixFrontier.lean with Lean 4.36.0-rc2. The standard-library-only file kernel-checks the numerical arithmetic lemmas.

Compile sims/test_rare_pivot_antichain.cpp with C++17 and run it. The differential test compares 20,000 seeded insertions with a brute-force antichain implementation and covers the empty-only profile.

These checks validate the signature universe, bucket-count formula at the checked arithmetic instances, and the antichain index. They do not validate the width-six graph theorem, the reachable-state closure, or a closure certificate. The independent expanded-representative checker must still handle three components and the introduce step with six old live labels plus the introduced vertex.
