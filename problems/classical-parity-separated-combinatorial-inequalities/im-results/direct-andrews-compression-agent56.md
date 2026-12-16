# A direct compression theorem for the Andrews convention

Agent56, 2026-12-05. New author-level companion to the classical parity-separation chain. No original-solution count increment; independent review and external priority pending.

## Theorem

Let `Y_A(n)=p_{ed}^{ou,(A)}(n)` count partitions with a nonempty distinct even lower block and an unrestricted odd upper block. Write `n=2N+e`, `e\in\{0,1\}`, and let (p(N)) denote the ordinary partition number, including `p(0)=1`. There is an explicit injection from `Y_A(n)` to the partitions of `N`. For positive `n`, equality `Y_A(n)=p(N)` occurs exactly at `n=2`. Consequently, for `C(n)=p_{eu}^{od}(n)=p_{eu}^{od,(A)}(n)`,
\[
Y_A(n)\le p(\lfloor n/2\rfloor)\le C(n),
\]
with `Y_A(n)<C(n)` at every positive `n\ne2`. This is the strict **reverse** of the BW chain's first missing comparison when convention A is substituted. It is not a contradiction: the BW count adds all pure odd partitions.

## 1. Exact marker description

Write the original partition in increasing order. Let `d\ge1` be the number of lower even parts and `k=2r+e`, `r\ge0`, the number of upper odd parts. Subtract the increasing baseline
\[
(2,4,\ldots,2d,\underbrace{2d+1,\ldots,2d+1}_{k\text{ times}})
\]
and divide by two. The offsets are nonnegative and weakly increasing: distinct evens differ by at least two; the smallest odd, if any, is at least the largest even plus one; and the odd upper block is unrestricted. Conversely any such offset vector recovers exactly one source partition. Delete zero offsets and transpose to obtain an ordinary partition `\lambda` with all parts at most `j=d+k`. The reduced weight is
\[
N=|\lambda|+h,qquad h=dk+\frac{d(d+1)}2+r.
\]
This is a weight-preserving bijection with triples `(d,r,\lambda)` satisfying the displayed weight and part bound. Empty odd block is permitted only when `e=r=0`.

## 2. Marker insertion with exact inverse

For `1\le d\le3`, set `a=3r+e+d`, `s=1`. For `d\ge4`, set `a=j+1`, `s=\lfloor d/2\rfloor`. Form the target by adjoining `s` copies of the part `a` and `h-sa` copies of the part `1` to `\lambda`. This always has weight `N`.

The number of added ones is nonnegative. For `d\le3`, direct subtraction gives
\[
h-a=2(d-1)r+(d-1)e+\frac{d(d-1)}2\ge0.
\]
For `d=2s\ge4`, one has `h-s(j+1)=sk+r\ge0`. For `d=2s+1\ge5`, one has `h-s(j+1)=(s+1)k+r+s+1\ge0`.

The largest part of the target is `a`, even if it equals 1. Let `t` be its observed multiplicity. The three image types are disjoint:
* small `d\le3,r=0`: `a=e+d\le e+3`, possibly repeated;
* small `d\le3,r\ge1`: `a-j=r>0`, `a\ge e+4`, and `t=1`;
* large `d\ge4`: `a>j`, `a\ge e+5`, and `t=s\ge2`.

Thus if `a\le e+3` or `t=1`, recover the small `d` as the unique element of \`\{1,2,3\}\` congruent to `a-e\` modulo three and recover `r=(a-e-d)/3`. Use `s=1`. Otherwise recover `j=a-1`, `s=t`, and the unique `d\in\{2s,2s+1\}` with `d\equiv j-e\pmod2`. This gives `k=j-d\` and `r=(k-e)/2`. In both branches the known (d,r,e) determine `h` and the precise multiset inserted. Delete exactly `s` copies of `a` and `h-sa` copies of 1, adding the deletions if `a=1`. Recover `\lambda` and then reverse Section 1. This inverse is explicit on the image; impossible candidate parameter values or invalid residual weights can simply be rejected. No global lexicographic matching is involved.

## 3. Exact equality and extra reserves

For odd `n` every image has `a\ge2`, so the partition consisting entirely of ones `empty when (N=0)` is omitted. For even `n` with even `N\ge2`, the target `(2^{N/2})` is omitted: maximum 2 forces the small marker `d=2,r=0`, which inserts at least one 1. For even `n` with odd `N\ge3`, the target consisting of one 3 and `(N-3)/2` copies of 2 is omitted: maximum 3 forces `d=3,r=0`, which inserts at least three ones. At `n=2` the unique source is `2` and the unique target is `1`. This proves the claimed equality classification.

For every partition of `N`, doubling its parts gives a member of `C(2N)` with no odd part; for `2N+1`, increase its largest doubled part by 1, or use `1` when `N=0`. This gives a member of `C(2N+1)` with exactly one odd part. The inverse subtracts 1 from that odd part and halves, deleting zero. Consequently the injection into ordinary partitions is stronger than the claimed reversal. All other C square-marker classes are entirely unused. In particular with `p(m)=0` for `m<0`, the exact marker description gives
\[
C(2N+e)-Y_A(2N+e)
\ge\sum_{u\ge1}p(N-2u(u+e))+\mathbf 1_{2N+e\ne2}
\quad(2N+e\ge1).
\]

Since every source has an even part and all odd parts are greater than it, no source contains a 1: the identical theorem bounds the nonunitary Andrews count `q_ed^ou,A(n)`. The ordinary-partition subfamily of C constructed above also avoids 1 for every n>=2. Thus `q_eu^od(n)>q_ed^ou,A(n)` for all n>=3, with equality at n=1,2. This is a separate convention-specific consequence, not the nonunitary Conjecture 10.1 or 10.3.

## 4. Diagnostic and scope

[Python diagnostic](../sims/andrew_marker_agent56.py), standard library only: independent literal enumeration through n=36, 1,336 source round-trips and injective images; 120,000 parameter/residual round-trips including d=1..150 and r=0..99; equality only n=2; direct omitted-part checks. Local PASS. The proof above establishes the unbounded theorem without any finite computation premise.

Convention confirmed in Alanazi--Kalita--Mahanta--Saikia, arXiv:2611.38934v1, p.2, whose extracted PDF text explicitly includes nonempty lower block except eu; the screenshot service failed. BW adds pure odd partitions to Y_A but nothing to C. The exact BW chain appears in Fan--Xia, Discrete Math.349 (2026) 115281, https://www.sciencedirect.com/science/article/abs/pii/S0012365X26003055 . This reverse comparison is a separate companion, not claimed as a separately posed open problem. A bounded search for an existing p(floor(n/2)) compression or direct marker map in the parity-separation literature returned the familiar BW and asymptotic comparisons, not this exact constructive statement. This is not exhaustive novelty clearance.
