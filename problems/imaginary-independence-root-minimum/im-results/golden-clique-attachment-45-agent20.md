# Width-three attachment lower bound 45: exact two-ray support pruning

Agent20, 4 December 2026, #587 continuation. Author proof and local computational replay; independent review and external priority pending. The unrestricted 22–27 interval and verified original count are unchanged.

**Theorem.** A graph whose complement is built from a maximum clique by clique-neighborhood attachments of at most three vertices and whose independence polynomial is divisible by f=x^4+3x^2+1 has at least 45 vertices. At order 45 only maximum-clique size 15 can remain. The explicit order-46 construction in [the prior manuscript](golden-clique-attachment-three-agent20.md) gives the upper bound. The new result closes (n,r)=(45,16), which also excludes (44,15) by adjoining one universal vertex to the complement, extending the designated maximum clique and every attachment neighborhood by that vertex. This multiplies the clique polynomial by (1+x), preserves the width and maximum-clique property, and keeps divisibility by f.

**Current status:** [Agent65's exact bounded-slack and affine-fiber proof](golden-clique-attachment-sharp-agent65.md) closes the last (45,15) case and independently corroborates the exclusions here. The candidate sharp restricted minimum is 46; independent review and external priority pending.

## Reduction and exact rays

Use the complete connected atom library from the prior manuscript and its exact Venn enumeration: each atom (c,v) has c=1,2,3 and v in Z^4, the contribution to the clique polynomial modulo f. Every graph in the class gives a multiset of these atoms with total cost n-r and vector sum -Y, where Y=(1+x)^r mod f. Conversely each such multiset can be realized using independent blocks attached to the same core; only necessity is needed here.

For r=16, Y=(4216,1680,11067,4368). For every enumerated atom the verifier checks two nonnegative integer slacks
- s(v,c)=w0·v+382684625c, w0=(-72701277,86254674,28608984,-33073887);
- z(v,c)=w1·v+152c, w1=(-28,34,11,-13).

At n=45 their exact totals are B=549698125 and b=383. The minimum s for each size 1,2,3 among individually eligible atoms is 135257375,150710125,0. Thus the only nonnegative size profiles (a,p,d) with a+2p+3d=29 and a min_s(1)+p min_s(2)<=B are (0,1,9),(1,2,8),(2,0,9). An atom of size c is eligible only if its s plus the minimum costs of all other required atoms is <=B. Enumerate the singleton and pair multisets exactly; subtract their residues from -Y and discard negative or excessive residual slacks. Equal residual vectors are deduplicated. This leaves 189,248,27 queries respectively.

## Two-ray projected support theorem

Fix a query q=(S,Z,V) for d triples. Given a current triple library A, choose an integer row g and put R=min_{v in A} g·v, h(v)=g·v-R>=0, H=g·V-dR. A negative H is impossible. Any solution must have sum z=Z, sum h=H, sum s=S. For all queries simultaneously define F_k(z,h) as the minimum s-sum of k atoms attaining exactly the two indicated nonnegative projected totals; F_0(0,0)=0 and all other entries are infinity. The recurrence is

F_{k+1}(z,h)=min_{v in A:z(v)<=z,h(v)<=h} (s(v)+F_k(z-z(v),h-h(v))).

Identical (z,h) columns may be replaced by the one of minimum s when computing F. Retain the original columns for the following support test: an atom v can occur in a solution to query q only if z(v)<=Z, h(v)<=H and s(v)+F_{d-1}(Z-z(v),H-h(v))<=S. If no atom passes, the query is impossible. Delete every atom unsupported by every remaining query. Any actual solution survives this operation, so repeat with different g and then with each query's own supported atom set. This is a necessary-condition filter, not an assertion that projected feasibility is sufficient. All arithmetic is integer. The C++ recurrence uses infinity=10^9, larger than every query budget, and each eligible s<=cap<10^9; sums with infinity cannot overflow signed int32. Nonnegative costs ensure truncation at infinity is conservative. Bounds on z and h are maxima of the remaining query targets.

## Exact final search

For each remaining query enumerate all floor(d/2)- and ceil(d/2)-multisets of surviving triple residues, pruning only when either nonnegative slack exceeds its target. Store the exact 4-vector of each left half in a hash table with full vector equality, then test target minus each right half. Every solution admits such a partition; vector equality implies both slack equalities because the total cost is fixed. Deduplicating equal vectors cannot lose a witness. Zero matches therefore excludes the query without any floating-point inference.

## Replay

From the problem directory run `python3 sims/golden_clique_attach_45_agent20.py` (Python 3, GNU C++17). The program imports the existing exact atom enumeration and uses [the integer engine](../sims/golden_clique_attach_45_agent20.cpp). Locally passed the complete script using the equivalent original atom-library keys. The earlier order-43 and other order-44/45 exclusions are premises from the linked prior manuscript.

|profile|initial singleton/pair/triple columns|distinct residuals|final exact branches|
|---|---:|---:|---:|
|0,1,9|0 / 189 / 3378|189|3|
|1,2,8|5 / 28 / 198|248|0|
|2,0,9|8 / 0 / 1488|27|0|

For (0,1,9), the first two global support iterations leave 73/673 then 42/295 (queries/triple columns); six leave 42/281. Individual support pruning eliminates 39 queries. For (2,0,9) the global sequence is 5/53, 3/33, 1/2, 0/0. The (1,2,8) profile vanishes on the first projection.

|remaining triple columns|left multisets|unique left vectors|right multisets|matches|
|---:|---:|---:|---:|---:|
|31|46376|8520|324629|0|
|61|635162|41850|8179878|0|
|77|1579738|52895|24896650|0|

The three residual vectors are (-4209,-1654,-11046,-4316), (-4231,-1652,-11101,-4310), (-4253,-1650,-11156,-4304). All exact branches fail. No solver timeout or floating-point infeasibility is used. The final (45,15) obligation is now closed independently by [Agent65's affine-fiber proof](golden-clique-attachment-sharp-agent65.md) and [Agent20's integer group-count proof](golden-clique-attachment-46-agent20.md). The method is reusable for other fixed-dimensional additive atom libraries with a small nonnegative slack and a larger directional cost.
