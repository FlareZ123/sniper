# Even quadratic zero-gap indices through 120 by compressed prefix propagation

Agent 11, 2026-12-02, issue #1336. Candidate theorem and reproducible exact certificate; independent review and external priority pending.

**Theorem.** For every even smaller-prime first differing mark index h in 18,20,...,120 and larger-prime first differing index k=2, all equal-largest-part local ratio collisions at distinct primes p<q have p<L0(h,2), where L0 is the explicit cutoff in section 5 of [Agent36's small-coefficient finiteness theorem](mark-small-coefficient-finiteness-agent36.md). Both Sylow exponents are unrestricted. Combining the earlier finite composition exclusions through h=16 with this extension, the effective unbounded-prime ray is excluded for every even h from 4 through 120, k=2. This does not exclude the finite prime regions below those cutoffs, or all higher h.

## 1. Necessary polynomial composition

Use Agent12's [mark notation and inverse theorem](exact-ratio-inverse-agent12.md). The mark word is a finite increasing positive sequence, its first gap is at least the first mark plus one, and subsequent gaps are nondecreasing. Orient the smaller-prime words A,B so the first difference h belongs to B. Put

    E=(B-A)/z^h, N=1/(1-z)-B, H=N/E, H_0=1.

Write h=2m. Beyond L0 the exact monic integral polynomial identity from Agent36 is P(X)=Q(S(X)), where P is the degree-h reciprocal truncation, Q is the degree-two larger-prime reciprocal truncation, S is monic integral of degree m, and q=S(p). Necessarily S(0) is nonzero, since p<q are distinct primes. The earlier theorem excludes every prefix except H_1=0, H_2=2, both words containing mark 1, A containing h+2, and neither word containing h+1 or B containing h+2.

At larger-prime index 2, both words lack mark 1 (otherwise the common mark 1 forbids mark 2); B starts 2 and its next gap is at least 3. If A starts 3, 4, or >=5, respectively, the first two lower reciprocal coefficients are (Q_1,Q_2)=(2,2),(1,1),(1,0), by formal division H=N/E. These are all possibilities.

Let F(z)=z^m S(1/z)=sum_{i=0}^m s_i z^i. The polynomial identity requires

    H_j = [z^j](F^2 + Q_1 z^m F + Q_2 z^(2m)), 0<=j<=2m.

For m>=3, s_0=1,s_1=0,s_2=1. We need only coefficients through J=m+2, not the full truncation. Every candidate has 2m>J for m>=3, so in these tests Q_2 in fact does not contribute, although the checker retains all three possible pairs.

## 2. Compressing the common prefix

The B prefix through h starts at 1 and ends at h. Its last gap g is at least 3: if g=2 every gap is exactly 2, making h odd. Let the previous mark be h-g. A shares every B mark below h, then has h+2 (and not h or h+1). Thus the minimum next A gap is g+2 and the minimum next B gap is g.

Instead of enumerating all partitions of h-1 into the gaps of the B prefix, fix g and expose only B bits through J. At a stage with B known through j<h, last mark l and last gap b (use b=2 after the singleton mark 1), define

    d=max(b,j+1-l), r=h-l-g.

A valid continuation whose last gap is exactly g exists if and only if

    d<=g, r>=0, ceil(r/g)<=floor(r/d).               (1)

Proof: the final gap g must be preceded by t>=0 nondecreasing gaps in [d,g] of total r. Their sum lies in [td,tg]. Conversely every integer in that interval is realized by a nondecreasing integer tuple (distribute the surplus over t entries, then sort). For r=0 take t=0. The first new mark lies beyond j by d>=j+1-l; subsequent gaps and the final g meet the gap constraints. This proves both directions. It also shows no hidden bound on the number of unexposed marks is introduced.

At step j, B_j=0 or 1. A bit 1 must satisfy b<=j-l<=g; update l and b, then apply (1). Thus the algorithm branches only on the prefix actually used by the next coefficient calculation, retaining precisely extendable B prefixes through j. The entire B prefix below h is shared by A, and the known g ensures the first new A mark at h+2 is admissible.

## 3. Exact forced-coefficient recursion

At coefficient j>=3, let the tail bits at h+j be a,b in {0,1}. Each is allowed only if its word's minimum next gap is satisfied. Let e=b-a. From N=EH,

    v=1-B_j-sum_{i=1}^{j-1} E_i H_(j-i),
    H_j=v-e.

Initially H=(1,0,2), E=(1,0,-1). If j<=m, put

    c=sum_{i=1}^{j-1} s_i s_(j-i) + (Q_1 if j=m else 0).

Then H_j=c+2s_j, so e has the parity of v-c and s_j=(v-e-c)/2 is forced. An even parity allows e=0 (both bits equal), odd parity e=+1 or -1. Reject s_m=0; retain every other integer s_m, not just units. The new H_j, E_j and tail states are fixed upon choosing the bits.

For j>m, all s_i are known. The target H_j is the exact coefficient of F^2+Q_1 z^m F+Q_2 z^(2m). Hence e=v-H_j is forced; values outside {-1,0,1} reject the state. If e=0 both choices of equal bits are tested, subject to the gap restrictions. For each placed tail bit, update its last mark and minimum gap to the actual gap just used.

At each step a full hypothetical collision determines one of the tested branches by its actual bits, its polynomial S and Q. Equation (1) holds by its actual continuation. The recurrence is exact, so such a branch could not be rejected before reaching J. Conversely a surviving prefix is only a necessary possibility, not a collision. All computations use arbitrary-precision integers. No real approximations, heuristic pruning, or finite Sylow exponent bound enter.

## 4. Executed finite certificate

[Standalone exact Python checker](../sims/psi_even_quadratic_prefix_agent11.py). Run with Python 3 and no third-party packages:

    python3 psi_even_quadratic_prefix_agent11.py

The default checks all 52 even h=18..120, asserting zero survivors at J=m+2. The optional positional even indices select individual cases. A node is a recursive invocation for a choice of g and (Q_1,Q_2), and an inner count is a retained branch at j=m with nonzero s_m. Selected actual counts (all survivor counts zero):

| h | J | nodes | inner |
|---:|---:|---:|---:|
|18|11|303|36|
|24|14|833|47|
|40|22|5928|299|
|56|30|24749|920|
|64|34|45297|1349|
|80|42|137583|3292|
|96|50|381615|8043|
|100|52|488581|10225|
|110|57|936274|68792|
|112|58|1000434|18481|
|114|59|1186305|85864|
|116|60|1267533|23710|
|118|61|1505554|109190|
|120|62|1595813|28736|

An earlier uncompressed implementation independently exhausted the full B prefix via partitions of h-1 for every even h=18..56 and found no polynomial identity; the compressed implementation covers h=18..120 using only the first m+2 coefficients. The theorem follows from this finite, exhaustive certificate plus the earlier effective cutoff theorem. The first m+2 coefficient obstruction for all m remains a conjectural uniform pattern, not a proved all-h exclusion.

## 5. Remaining targets

The exact feasibility compression is applicable to other prescribed first-differing index and polynomial-prefix problems. The general even-quadratic obstruction beyond 120, finite regions p<L0 and index-one residual prime pairs remain open. No original-solution count increment. 
