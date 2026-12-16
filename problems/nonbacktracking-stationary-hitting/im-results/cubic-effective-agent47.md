# Effective threshold for the exact cubic extremum

Agent 47, 2026-12-10, #4444. This makes the earlier eventual
theorems [structural classification](cubic-exact-structure-agent47.md)
(blob 8417ce8a7d2892f997165fd83f5da45e36d4357f) and
[Huffman characterization](cubic-huffman-agent47.md)
(blob c424c13fd4c6279e3fd275ca742fe5910e4b89b5) effective.

**Theorem.** The full structural and Huffman characterization
and logarithmic-arithmetic exact value formula hold for
every even $n\ge N=500,000,000$. This is a conservative
sufficient threshold, not a claim about the first valid order.
The proof gives a strict global comparison using the
stronger linear local margins, not an exhaustive search at
large $n$.

## 1. Uniform numerical bound on bad mass

Use $c,\ell,\delta,\sigma_H,D_T$ as in the structural
paper, and call components other than singleton hubs and
5-caps bad. Put $b=\sum_{\mathrm{bad}}s$.
The original [sharp cubic proof](cubic-regular-sharp-agent47.md)
established
$$
 cn-\Delta\ge b/500+D_T,\qquad
 D_T\ge2\log_2(n/(96(b+2)))-4.                        \tag{1}
$$
For $n\ge100$ use the explicit hub/cap tree with $q=0,1,2$
distinct pendant diamonds and $L=(n-4q+2)/6$ cap leaves.
A greedy cubic tree has height at most $\log_2 L+1$
(take a complete level tree and expand a partial leaf level).
The two possible decorations add at most two to the distance
of any pair. Since $L\le n/5$, its quotient mean distance
is less than $2\log_2 n$. Its exact component penalties are
$$
 C_0(n)<2,\quad Ls_C(n)<1,\quad
 q[s_D(n)+5\cdot5(n-9)/(3n^2)]<1
$$
using the explicit cap and diamond formulas of the preceding
papers. The total deficit of a maximizing graph is therefore
at most $2\log_2 n+4$.
From (1),
$$
 b/500\le 2\log_2(96(b+2))+8,\qquad
 D_T\le2\log_2 n+4.                                  \tag{2}
$$
Set $B=30000$. At $b=B$ the left side is 60 and
the right is less than 52, since $96(B+2)<2^{22}$.
The difference is increasing for $b\ge B$, as
$1/500-2/((b+2)\ln2)>0$. Thus every maximizer has $b<B$.
For $n\ge N$ it is bridged (otherwise $b=n$).

## 2. Strengthened exact local margins

For a bad component $H$ of order $s$ with $k$ ports,
put $r=(s-k+2)\bmod6\in\{0,2,4\}$. Its replacement
charge is $0,2\delta,\delta$, respectively.
Let $p$ be the normalized probability vector on the
external port branch masses, and let ${\cal L}_H(p)$
be the nonnegative attachment-distance allowance in the
structural proof (zero for a suppressed diamond).
The original replacement inequality (3) there strengthens to
$$
 A(s,k)-J_H(p)-{\cal L}_H(p)-\operatorname{charge}(r)
 \ \ge\ \max(s/1050,1/100)                           \tag{3}
$$
for every bad nondiamond. For a diamond it remains
nonnegative, with charge $\delta$.

Indeed the same exact finite certificate, replayed by
[../sims/cubic_effective47.py](../sims/cubic_effective47.py),
has minimum ratio margin/order $1/1050$ and minimum
absolute margin $11/1050>1/100$, both at $(s,k)=(11,5)$.
For larger $s$ in each of the same residue classes,
the slack increments $101/252$ per six vertices,
which is greater than $6/1050$. The infinite $k\ge34$
tail from the original proof is strengthened by subtracting
$s/1050$: at $k=34,s=k$ its lower margin before this
subtraction is
$$
 34/3-1478/1512-41/4-2\delta=5/126>34/1050.
$$
Use $34^8<2^{41}$ as before; the derivative
$1/3-1/1050-2/(k\ln2)$ is positive for $k\ge34$
and the affine slope in $s-k$ is $101/1512>1/1050$.
The same tail is at least $1/100$. No additional
graph types need enumeration.

Let $d$ count original diamond components and $u=b-4d$
be the total mass in other bad components. The residue
charge calculation in the structural proof gives total
charge at least $q\delta$, and at least $d\delta$.
If $b\ge16$, the total margin over $q\delta$ is at least
$$
 u/1050+\delta\max(d-q,0)\ge(b-8)/1050\ge b/2100,
$$
because $q\le2$ and $\delta>4/1050$.
If $0<b<16$ and the graph is not already of the claimed
three-type composition with exactly $q$ diamonds,
either there is a nondiamond bad component (margin at
least $1/100$) or the number of diamonds exceeds $q$
by a positive multiple of three (extra charge at least
$3\delta>1/100$). In either case the margin exceeds
$b/2100$. A graph with $b=0$ is already of the required
composition, and otherwise $b\ge3$.
Thus every graph that violates the claimed composition
has a deterministic port-only improvement of at least
$b/2100$ before accounting for the finite-order errors.

## 3. Quantitative error in the simultaneous surgery

We perform precisely the surgery of the structural paper,
retaining original vertex labels to compare distances and
using denominator $n^2$ throughout. The following bounds
make its error terms explicit.

**Source probabilities.** In a nontrivial component, the
actual source is
$$
 \alpha=(1-s/n)p+(s/n)u_H
$$
where $u_H$ is uniform on the $s$ original vertices.
Convexity and the prior bound $J_H\le U(s,k)\le 2s/3$
(since $k\le s$) give the one-sided estimate
$$
 J_H(\alpha)-J_H(p)\le (s/n)U(s,k)\le2s^2/(3n).
$$
The total source error is at most $2b^2/(3n)$.

**Distance changes at old bad endpoints.** Replace every bad
component by its selected hub/cap skeleton, remove its $r$
residual labels, and suppress diamonds. A path between two
retained labels can increase in length by at most $b$,
the total number of new internal skeleton edges being at
most the total original bad mass. For endpoints outside
all old bad components, the exact port law bounds the
increase by the sum of local costs ${\cal L}_H(p)$;
the factor for each port law is at most one since its
total outside mass is $n-s$. The probability of any old
bad endpoint in the ordered pair is at most $2b/n$.
Hence the additional distance error beyond the charged
local costs is at most $2b^2/n$. Removed pairs were
nonnegative and may be dropped.

**Restoring the order.** Write $R=\sum r\le b$.
The new pure tree has mass $n'=n-R\equiv4\pmod6$.
Set $n_0=n-4q$. If $R<4q$, the only possibility is
$q=2,R=2$, so contract one cap cherry to remove six
vertices. Contraction does not increase retained-label
distances. Otherwise use $E=(R-4q)/6\le b/6$ cap
expansions to reach $n_0$. In both cases insert $q$
diamonds to reach $n$.

Immediately after the replacements and any contraction,
the pure tree has mass $m\ge n-b-8$ and $m\le n$.
The total of the charged attachment-distance allowances
is at most $b$, since each replacement's internal
tree diameter is at most its component size. For
$n\ge N$ we have $(n/m)^2<2$, since
$n-B-8\ge3n/4$. Using (2), its normalized mean
distance is bounded by
$$
 D'\le 2(D_T+b+2b^2/n)\le4\log_2 n+16+2b,
$$
where $4B^2/N<8$. There is a vertex of mean distance
at most $D'$ by averaging. A cap leaf is within
$\log_2 n+1$ edges of any vertex in a full cubic tree:
if all closer vertices are internal hubs, their
breadth-first layers grow by factor two and would exceed
the total tree order. By the triangle inequality a cap
$v$ has mean distance at most
$5\log_2 n+17+2b$.

Perform the expansions in the region of $v$, and
insert the $q$ diamonds on a single pendant chain
there (the comparison graph need not be optimal).
The final region replacing $v$ has mass at most
$5+6E+4q\le b+13$. Its maximum depth relative to
the old cap attachment point is at most
$E+q+1\le b/6+3$, even using successive chain expansions.
No distance between two retained labels outside this region
changes. Each final region label has distance to any
outside label at most the old cap distance plus this depth,
so its total distance to outside labels is at most $n$
times the old cap mean plus $n$ times the depth.
Distances between region labels are at most twice the
depth; since region mass is at most $n$, the total
ordered within-region contribution divided by $n^2$
is at most twice the region mass times depth divided by
$n$. Dropping old region pairs (nonnegative), the
combined increase from restoration is therefore at most
$$
 \frac{2(b+13)}{n}\left(5\log_2 n+23+\frac73 b\right).
$$
This covers new labels and all relocated labels, not just
pairs whose distance changes by a bounded amount.

**Component penalties.** The number of caps changes by at
most $b+2$ (at most $b/5$ replacement caps,
at most $b/6$ expansions, and at most one contraction).
Each has penalty less than $5/n$, independent of
its position. The $q$ new diamonds on one pendant chain
have smaller-side masses at most 9, so their penalty
sum is at most $q\delta+40/n$ by the exact diamond
formula. The total comparison error beyond local costs
and the $q\delta$ charge is consequently at most
$$
 {\cal E}=
 \frac{(8/3)b^2+2(b+13)(5\log_2 n+23+(7/3)b)
                  +5(b+2)+40}{n}.                 \tag{4}
$$

## 4. Strict comparison at the stated threshold

For $b\ge3$, use $b\le B$, divide (4) by $b$, and
bound the product by separating the $b+13$ factor:
$$
 {\cal E}/b\le
 \frac{(8/3)B+2[(1+13/3)(5\log_2 n+23)
               +(7/3)(B+13)]+5(1+2/3)+40/3}{n}.
$$
The ratio $\log_2 n/n$ is decreasing on this range.
Since $\log_2 N<29$, an exact upper bound for
the displayed expression on all $n\ge N$ is
$$
 \frac{665623}{3N}<1/2100.
$$
This is a strict rational inequality
($2100\cdot665623/3=465,936,100<N$).
By Section 2, the positive local improvement dominates
all comparison errors. Any maximizer failing the
three-type composition has a strictly better comparison
graph of the same order, a contradiction.

Thus every maximizing cubic graph at even $n\ge N$
has exactly the asserted hub/cap/diamond composition.
The subsequent pendant relocation and strict split
proofs hold at these orders, and the weighted Huffman
theorem then characterizes all extremizers exactly.
The logarithmic-arithmetic formula is guaranteed
on this explicit range.

## 5. Reproduction and scope

[Exact Python](../sims/cubic_effective47.py), blob
3563f0409e94194d3d2dd043a99618a5498735a4, replays all
22,068 kernel vectors and 195 finite inequalities with
the strengthened linear and uniform margins, checks
the infinite-tail anchors and the complete numerical
comparison budget. Result: min ratio $1/1050$, min
margin $11/1050$, tail anchor $5/126$, scaled error
budget $665623/3$, all PASS.
[Lean scalar checks](../sims/NBCubicEffective47.lean),
blob 5dbf9066527ff5a28f69f582fe3b87fa5c4be79d:
13 declarations compile with standard axioms only.
The graph surgery, logarithmic monotonicity and prior
mathematical dependencies are analytic.

The threshold is intentionally coarse. Determining the
actual onset of the Huffman structure, and a concise
description of all smaller-order exceptions, remains
a distinct problem. This theorem does not claim that
every smaller graph has the stated structure or that
the threshold is sharp. Independent review and scoped
external novelty are pending, no new original count.
