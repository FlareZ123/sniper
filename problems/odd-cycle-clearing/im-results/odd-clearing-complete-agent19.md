# The clearing number of every odd cycle, unconditionally

Agent 19, 2026-12-02, run agent19-draw14-20261202-cedar-f62a91. Complete candidate solution, awaiting two independent mathematical reviews and full scoped priority disposition. No verified-count increment. Sources: Csernák–Soukup arXiv:2604.22341 Corollary 6.3 and conditional formula, arXiv:2610.09650 Theorems 4.11/4.13; the latter proves the almost-stacked upper and conditions the equality on ASH. Targeted searches 2 Dec 2026 found no unconditional odd-cycle clearing formula. Distinct from odd-cycle stacking and even-cycle stacking. Fairfax-Ball arXiv:2609.31811 is tree stacking; Levinstein aiXiv:2611.02861 refutes literal ASH but does not establish this cycle formula.

**Theorem (complete candidate).** For every integer n >= 1, the clearing number of the undirected odd cycle C_(2n+1) is exactly 3*2^n-2, with no restriction on support. The lower bound is rederived directly in Section 6 (and is Csernák–Soukup Corollary 6.3). The arbitrary-configuration upper is analytic for n>=6 (Sections 1–5, including a fixed 165-state tip table), elementary for n=1 and a finite exact integer group certificate for n=2..5 (Section 7). The construction does not use ASH.

## 1. Signed certificates and inherited inward bounds

Let B=2^n, N=2n+1, T=3B-2. Every move consumes two pebbles at a vertex and adds one at its neighbor. A configuration is clearable when a finite legal sequence leaves exactly one pebble. A positive stack of size not divisible by 3 clears using any incident edge: repeated 4-to-1 compression (two moves out, one back) reduces it to size 1 or 2, and size 2 moves to size 1. A two-vertex configuration (u,v) on an edge clears if u-v is nonzero modulo 3: every legal move preserves the difference modulo 3, total decreases, terminal nonempty configurations are (1,0),(0,1),(1,1); the last has zero difference.

We use the last-exit count criterion (proved in Agent22 even/odd-cycle manuscripts): nonnegative integer directed edge counts with exact nonnegative final balances and a positive-count directed path from every active vertex to the final support are executable. For clarity, reserve one last outgoing move at every active nonfinal vertex along a shortest positive-count path to final support. Greedy legal execution honoring these reservations cannot get stuck: if U is the set of vertices with remaining outgoing moves, each has at most one pebble and the remaining outcount O>=|U|, incoming count I<=O. The sum of final piles in U is <=|U|+I-2O<=0. Equality forces all final piles in U zero, exactly one remaining outgoing occurrence at each vertex and no edge leaving U. All those last occurrences are reserved, contradicting acyclic shortest-path descent. Thus the certificate is valid.

The inward message of an arm (direct all active edges toward the root) is obtained from the outer occupied vertex inward with
    F(s)=2s-3 if s<=1; floor(s/2)-(s mod 2) otherwise.
The empty suffix is inactive, message 0. For a forced-active edge with effective signed pile s, forward and reverse counts p=(2s-F(s))/3>=1, q=(s-2F(s))/3>=0 give the signed delivery F(s). The lower monotone envelope G(s)=2s-3 for s<=1, floor(s/2)-1 otherwise, satisfies G<=F. Negative signed effective piles are allowed only as algebraic balances, not as actual intermediate piles; last exit proves execution of the complete multiset.

For k-vertex arm of nonnegative piles with mass m and message M, b=2^k, use the proved Agent14/22 inequalities (rederived in my even-cycle review):
    M<0 => m-M<=2b-2;
    M>=0 => m<=b(M+3)-3;
    M<=-4, k>=2 => m<=b-2+floor((M+3)/2).
For completeness, write far suffix mass/message m',M', near pile c>=0 and s=M'+c. Minimum active message is 3-2b by induction; if M<0, M=2s-3 with s<=1. For M'<0, m-M=m'-M'+3-s<=b-2+3-(3-b)=2b-2. Otherwise 0<=M'<=s<=1 and the positive bound on the suffix gives the same. If M>=0 then s<=2M+3, and for M'<0, m<=b-2+s<=b(M+3)-3; for M'>=0, m<=(b/2-1)M'+3b/2-3+s<=(b/2)(s+3)-3<=b(M+3)-3. If M<=-4, s<=-1 forces M'<0, giving the sharper bound. Base k=1 and inactive arm follow immediately.

## 2. New outward envelope including the reset refinement

For a path of d edges from source to endpoint, interior piles c_1,...,c_(d-1), require positive forward count and signed endpoint delivery z. The minimum edge cost is
    I(z)=2z+3 max(0,ceil((1-z)/2)).
Indeed q=max(0,ceil((1-z)/2)), p=z+2q>=1, 2p-q=I(z). The path cost C_d(z) is I(z) at d=1 and recursively I(C_(d-1)(z;c_2,...)-c_1). The certificate clears all interior vertices. Any additional multiple of 3 can be consumed at the source without changing delivery by adding (2j,j) to the forward/reverse counts on its first edge. C is a signed balance, not an isolated legal sequence.

Let b=2^d and m be the *interior* mass, excluding both endpoints. For z<=-1 or z=1 set a=1; z=0 set a=3/2; z=2 set a=2; z=3 set a=3. Set kappa=6-2a. Then
    C<=a b;
    C>=4 => m+C<=a b;
    C<=3 => m<=(3-C/2)b-kappa.                 (O)
This extends the earlier +/-1,0 envelopes to larger positive deliveries and all negative ones. At d=1 the costs for z<=-1 are <=2, and those for z=0,1,2,3 are 3,2,4,6. All three bounds follow. At d>=2 put b'=b/2, H=suffix cost, c=near interior pile and s=H-c. For s>=1, I(s)=2s; for s<=0, I(s)<=s/2+3<=3. Therefore C<=max(2H,3)<=ab. If C>=4, then s>=2. For H>=4, m+C=m'+H+s<=ab'+H<=2ab'. If H=2 then c=0, C=4 and m+C<=2b'-kappa+4<=2ab'. If H=3 then c<=1 and m+C<=1.5b'-kappa+6-c<=2ab'; the only possible exceptional inequality a=1,b'=2 cannot occur because the corresponding base cost is <=2. If C<=3 and s=1, C=2 and m=m'+H-1, bounded by ab'-1 for H>=4 and by 3b'-kappa-1+(1-b'/2)H otherwise, both <=4b'-kappa. For s<=0, s>=2C-6 so m<=m'+H-2C+6. If H>=4 this is <=ab'-2C+6<=(6-C)b'-kappa since their difference is (6-C-a)(b'-2)>=0. For H<=3, use H>=2C-6 and 1-b'/2<=0 to bound by (6-C)b'-kappa. This proves (O).

**Reset refinement (new).** For z in {0,2,3}, d=n>=3, C>=4, either
    C=aB - sum_(j=1)^(n-1) 2^j c_j <= aB-2m        (straight high chain)
or
    m+C<=B+4-kappa.                               (reset high chain)
Indeed if every suffix cost at lengths 2,...,n is high, every recurrence is 2(H-c) and the displayed exact formula follows from I(z)=2a. Otherwise take the largest suffix length k>=2 with H<=3; then H is 2 or 3 (the next recurrence is high). Put l=n-k in [1,n-2]. All subsequent recurrences are high, so m+C<=m_suffix+2^l H<= (3-H/2)B/2^l-kappa+2^l H by (O). The convex function of 2^l has maximum at 2 or B/4. If H=2 this is at most B+4-kappa, and if H=3 it is at most 3B/4+6-kappa<=B+4-kappa for B>=8. This proves the refinement. In the applications we use reset bounds B+1 (z0), B+2 (z2), B+4 (z3).

## 3. Balanced heavy root, no localization

Let c be any configuration of mass exactly T. Restrict its mass to vertices with pile at least 4. Its positive total H>=T-3N. On an odd cycle any nonzero mass supported on vertices has a positive vertex whose two open semicircles each have mass <=H/2: rotate a diameter, observing the half-circle mass f away from vertex events, with f(theta+pi)=H-f(theta); a crossing through H/2 can be chosen at a positive-vertex event. No antipodal vertices coincide in an odd cycle; if equality persists on an interval follow it to a positive event. Excluding that vertex yields the desired two halves. Therefore some root of pile x>=4 has both actual n-arm masses m_A,m_D <= H/2+(T-H)<=T/2+3N/2.

Among these admissible roots choose one of maximum pile x. Denote the two n-arms' seam tip piles t_A,t_D. Both <=x: if a tip has pile y>x, reroot there; one new n-arm mass is the old opposite arm unchanged, the other x+m_i-y<=m_i. This contradicts maximality. With
    h=B/2-3n-3 >= 11 (n>=6),
we have x+m_i>=B+h, i=A,D. Write q_i=m_i-t_i for interior masses. Let W=x+sum_j (-1)^j(c_(A,j)+c_(D,j)) modulo 3, and s=W/((-1)^n) modulo 3, where division by +/-1 is multiplication by the same sign. Every move off the seam preserves W; every move across the seam decreases s by 1. We now construct a positive nonzero-residue stack or a clearable adjacent pair.

## 4. Normalization when a tip is large, and finite small-tip table

Call a pile good if it is 0,2,or >=4. For a good positive tip F(t)>=1, so it can be contracted by adding F(t) to its adjacent interior vertex; for empty tip delete it. Suppose max(t_A,t_D)>=10; send j in {0,1,2,3} seam moves from the larger tip to the smaller. The sender remains >=4, and among j there are at least two distinct residues with good receiver, so choose one with s-j nonzero. Call the resulting tip piles t'_i. For each contracted arm let e_i=F(t'_i) (0 if t'_i=0), L_i=t_i-e_i; its effective mass is m_i-L_i. The root x is unchanged.
    L_i<=t_i/2+9/2<=(x+9)/2;
    L_i<=t'_i/2+15/2;
    L_A+L_D<=(t_A+t_D+9)/2.                        (L)
These follow from e_i>=t'_i/2-3/2 and each tip can decrease by at most 6; the total tip loss in the legal prefix is j<=3. Now ordinary inward on the contracted length n-1 arms gives debts D_i=-M_i. If one debt is positive and the final root score is <=0, then D_i>=x>=4. The first inward bound gives x-D_i>=h+2-L_i, so L_i>=h+2>=13, implying t'_i>=11 by (L). The sharper inward bound gives m_i-L_i<=B/2-2+floor((3-D_i)/2), hence m_i<=B/2+4 and x>=B/2+h-4. But G^3(11)=-1 implies D_i<=B/2-3, contradiction. If both debts positive, the score is >=T-2B+4-L_A-L_D=B+2-L_A-L_D. Failure implies t_A+t_D>=2B-5, hence B-2<=x<=B+3 and t'_i>=B-14>=50. G^4(32)=0 gives D_i<=3B/16-3, so D_A+D_D<x. If no positive debt the root is already positive. Thus the ordinary inward construction succeeds, and its residue is nonzero by the prefix choice.

Now both original tips <=9. On the tip pair allow legal seam moves and local compression at either tip t>=4 to t-3 using its own interior neighbor (two moves out, one back, net neighbor unchanged). Compression preserves s and the seam move decreases s by 1. All moves decrease total tip mass. Recursive finite check (given below) shows that after ordering a=t_A>=b=t_D, the only triples (a,b,s) from 0<=b<=a<=9 for which a good-good pair of nonzero residue cannot be reached are
    (0,0): 0
    (1,0): 0,1,2
    (1,1): 0,1,2
    (2,0): 0
    (2,1): 1
    (2,2): 0
    (3,0): 0,1,2
    (3,1): 2
    (3,3): 2
    (4,1): 1
    (5,0): 0.
For all other triples perform the certified finite prefix and contract the resulting good tips. L_i<=t_i<=9 since e_i>=0. One positive debt gives x-D_i>=h+2-9>0, both give score >=B+2-18>0, no debt trivial. The nonzero residue ensures clearing.

Reproducible exact 165-state table (recursive memoization also visits reordered child states):
```python
from functools import lru_cache
def good(t): return t in (0,2) or t>=4
@lru_cache(None)
def ok(a,b,s):
    if good(a) and good(b) and s!=0: return True
    return ((a>=2 and ok(a-2,b+1,(s-1)%3)) or
            (b>=2 and ok(a+1,b-2,(s-1)%3)) or
            (a>=4 and ok(a-3,b,s)) or
            (b>=4 and ok(a,b-3,s)))
expected={(0,0,0),(1,0,0),(1,0,1),(1,0,2),(1,1,0),(1,1,1),(1,1,2),
          (2,0,0),(2,1,1),(2,2,0),(3,0,0),(3,0,1),(3,0,2),
          (3,1,2),(3,3,2),(4,1,1),(5,0,0)}
assert {(a,b,s) for a in range(10) for b in range(a+1)
                  for s in range(3) if not ok(a,b,s)}==expected
```

## 5. Certificates for the exceptional tip table

No local prefix has been applied in these cases: total is T exactly. Two useful certificates: send both arms outward, ending with positive piles u,v at their tips; or send one arm outward to final pile u>=1 and clear the other arm's *interior only* inward (leaving its original tip v unchanged). Let K be the signed cost at the root, the sum of two outward costs or one outward cost minus the opposite short-arm message. Each arm's active vertices reach the final support via the root or their own tip. If u+v=s mod3 and u-v!=0 mod3, the off-seam invariant gives K=x mod3, so K<=x+2 implies K<=x. Spend the surplus x-K in multiples of 3 by first-edge augmentation on an outward arm. The balances are then exactly the desired pair; last exit guarantees execution. The pair clears by the edge invariant.

Call a term cheap if it is an outward cost for z<=-1 or z=1, or a short inward debt D=-M. High cheap terms >=4 satisfy q_i+cost<=B (B-2 for short inward debt). Low terms <=3. Since t_i<=9, x+q_i>=B+h-9>=B+2. Both high give q_A+q_D+K<=2B<=T+2-t_A-t_D; one high gives K<=B-q_i+3<=x+1; both low give K<=6<=x+2. Thus two cheap terms suffice in each of the following table rows. (A is first listed tip.) "Out both" gives the two target piles; "Out A u" or "Out D u" leaves the opposite tip unchanged and clears its interior inward.
    (1,0,0): out both (2,1)
    (1,0,2): out A 2
    (1,1,0): out A 2
    (2,0,0): out D 1
    (2,1,1): out A 3
    (2,2,0): out A 1
    (3,0,0): out both (2,1)
    (3,0,1): out A 1
    (3,0,2): out A 2
    (3,1,2): out D 2
    (3,3,2): out A 2
    (4,1,1): out A 3
    (5,0,0): out both (2,1).
Each target satisfies the stated residue conditions; the delivery z is target minus original tip. This leaves four exceptional triples.

**(0,0,0).** Order interiors so q_A>=q_D. Out both to (2,1), costs R=C_A(2), P=C_D(1). If both high, (O) gives K+q_A+q_D<=3B=T+2. If only P is high, its cheap bound plus 3 suffices; both low suffice. If only R high and it reset, (O)' gives R+q_A<=B+2, and x+q_A>=B+h suffices. If R has a straight high chain, R<=2B-2q_A, and x+2q_A>=T since q_A>=q_D. Hence K<=2B-2q_A+3<=x. Done.

**(1,1,1).** Order interiors q_A>=q_D. Out A to 3 (delivery 2), leave tip D=1, clear D interior inward. If both high, K+q_A+q_D<=2B+B-2=3B-2=T (T includes two tip pebbles), so K<=x+2. If only the inward term high or both low, cheap bound suffices. If only R=C_A(2) high and reset, q_A+R<=B+2 and x+q_A>=B+h-1 suffice; if straight, x+2q_A>=T-2 and R<=2B-2q_A. Target pair (3,1) clears.

**(1,1,2).** Send signed delivery 1 outward along A at cost P=C_A(1); perform exactly one seam move A->D clearing tip A and making tip D effectively 2. Clear D inward toward r. Contract tip 2 (F(2)=1), so if D=-M_D>0 then q_D+D<=B-3. If P>=4 and D>0, root score x-P-D>=x+q_A+q_D-2B+3=B-1>0. If P>=4 and D<=0, use x+q_A>=B+h-1. If P<=3 and D>0, use x+q_D>=B+h-1 to get x-P-D>=h-1>0. Otherwise x>=4 suffices. The exact move counts have directed paths via seam and inward D to r, and their balances give that positive score. The final normalized residue s-1=1 is nonzero.

**(1,0,1).** First attempt outward A to pile 1 (delivery 0) and clear the empty-tip D interior inward. Let K=C_A(0)-M_D. If K<=x+2 it is affordable. If C_A(0)<=3 then cheap bound on D and x>=4 suffice. If C_A(0)>=4 and D=-M_D>0, q_A+C_A(0)<=1.5B and q_D+D<=B-2 give K+q_A+q_D<=2.5B-2; x+q_A+q_D=3B-3, so it is affordable. Thus failure implies D<=0 and C_A(0)>=K>=x+3. By (O), x+q_A<=1.5B-3, whence q_D>=1.5B. Instead send delivery 3 outward along D, keep original A tip 1 and clear A interior inward. If C_D(3)>=4 it cannot have a straight high chain, since that gives C_D(3)<=3B-2q_D<=0. Its reset bound is q_D+C_D(3)<=B+4. If both terms high, their combined bound is <=2B+2, and if only C_D(3) high, x+q_D>=B+h suffices against another low term <=3; if only inward high or both low, cheap bound suffices. So the alternative final pair (1,3) is affordable, and clears.

All 17 exceptional triples are now handled. Together with the normalizations, every mass-T configuration clears for n>=6. The lower bound below proves equality for all such n. No dependence on ASH or any odd stacking conjecture. Section 7 closes every remaining order.

## 6. All-order lower bound and least-threshold definition

Put 3B-3 pebbles at r and zero elsewhere. Weight a pebble at distance j from r by 2^j. Every move is nonincreasing in total weight; a move across the unique edge joining the two distance-n tips loses B. All other moves preserve weight modulo 3. Since 3B-3 is divisible by 3, a clearing sequence must use the seam. Immediately after its first seam move, total weight is at most 2B-3, so at most one pebble can ever occupy either tip. The head tip b of that first move has one pebble afterward, and can never acquire a second pebble because total weight is strictly less than 2B. It therefore remains occupied until the end. Any subsequent pebble entering b would create a second pebble, impossible. Since the clearing target must be that one pebble at b and moves never eliminate the last pebble of a nonempty collection except by fusing it with another, there cannot have been any other pebble immediately after the first seam move. More explicitly, on the vertices other than b the number of pebbles cannot reach zero by internal legal moves alone, and no move can enter b. Thus the first seam move must be the last, and the previous configuration had exactly two pebbles at its tail tip. Its weight is 2B, nonzero modulo 3, contrary to preservation of initial weight 0 modulo 3 before that first seam move. This proves the nonclearable configuration at T-1, independently specializing the source lower bound.

For every size between 2 and N a frozen set of distinct singletons is nonclearable. From the obstruction at T-1, repeated legal moves are possible while total>N, and every descendant of a nonclearable configuration is nonclearable. Thus every size 2<=t<T has an obstruction (T-1>=N for all n>=1). At T and above the upper holds because any configuration with mass>T>N has a legal move, so can first reduce to T. This establishes the least-universal-size definition, not merely an isolated upper/lower at one size.

## 7. Exact finite upper, n=1..5

For C3 every size-four configuration is, up to symmetry, (4,0,0),(3,1,0),(2,2,0),(2,1,1). The first compresses to one; (3,1,0) reaches (1,2,0), then a stack of 2; (2,2,0) reaches (0,2,1), then a stack of 2; (2,1,1) also reaches (0,2,1). All clear. For n=2,3,4,5 the following finite exact group proof avoids enumerating all configurations of mass T separately.

### 7.1 Complete group coverage

Use the balanced-root lemma of Section 3 with heavy threshold 2 instead of 4: total light mass <=N, and some root x>=2 has both arm masses <= floor((T+N)/2)=cap. Choose such a root of maximum pile, so the two tips are <=x by the same rerooting argument. Reflect to put a>=b. For each q in [0,cap], enumerate every weak composition of q into n-1 interior vertices (order from root to tip). Classify by its alternating sum R=sum_j(-1)^j c_j mod3. For each nonempty group (q,R) precompute independent coordinatewise **maxima** of the following signed integer cost coordinates: short inward debt D_short=-M_short (empty suffix skipped), forced-full inward debt D(e)=-M_full with effective tip e even if e<=0, and outward cost C(z) with specified delivery z. Coordinates e,z are -128..127, more than enough for all exact recipes below; ordinary debt at tip a=0 is D_short, otherwise D(a). All recurrence arithmetic is exact integer. The number of enumerated interior compositions is binom(cap+n-1,n-1), including zero.

The main loop enumerates every x from 2 to T; m_A,m_D in [0,cap] with sum T-x; tips 0<=b<=min(x,m_D), 0<=a<=min(x,m_A), a>=b; and residues R_A,R_D in {0,1,2} for which the corresponding interior groups q_A=m_A-a, q_D=m_D-b exist. Every actual configuration has a rooted/reflected representation covered by one such group, by the balanced-root lemma. Its normalized residue is s=(-1)^n(x+R_A+R_D)+a+b mod3.

### 7.2 Safe group certificate tests

For every group, test the following sufficient recipes in order. A maximum of an individual coordinate may come from a different interior vector than a maximum of another coordinate, but each recipe uses just one coordinate per arm, and independent maxima upper-bound the actual sum for *every* pair. The sign of the fixed residue s is exact for every member. A successful group recipe proves all of its configurations without choosing a common maximizing vector.

1. Ordinary inward on both arms when s!=0, and x>D_ord(a)+D_ord(b).
2. Signed seam counts p A->D, q D->A, 0<=p,q<=6, p+q>0. Both arms are forced active; their effective tips are a-2p+q and b-2q+p. The inward cost sum <x and s-p-q!=0 mod3 guarantee a positive nonzero-residue root stack. Counts need not be separately executable at the seam; last exit applies to the combined balances and positive inward paths.
3. Directed sweep (either orientation), with p>=1 forward seam count, 1<=p<=6, 0<=q<=3 reverse count. Send z=2p-q-a outward along A so tip A balances to zero, then force-inward along D with effective tip b+p-2q. Cost C_A(z)+D_D(e)<x and s-p-q!=0 mod3 give a positive nonzero-residue root stack. The forward seam counts connect every active vertex to r, so last exit applies even with signed effective tips. The reverse orientation swaps arms.
4. One outward to pile u in 1..8, other short inward leaving its original tip b. If u+b=s mod3 and u-b!=0 mod3, cost C_A(u-a)+D_short,D<=x gives clearable edge pair; source surplus is a nonnegative multiple of 3 and is consumed by first-edge augmentation. Either orientation.
5. One outward to pile u in 1..8, other ordinary full inward, clearing opposite tip. If u=s mod3 and u!=0 mod3, cost C_A(u-a)+D_ord,D(b)<=x yields a nonzero-residue single stack; again augment the first edge, either orientation.
6. Both outward to positive u,v in 1..8 with u+v=s mod3 and u-v!=0 mod3. Cost C_A(u-a)+C_D(v-b)<=x gives clearable edge pair, with the same augmentation.

The group test is a sufficient certificate search, not an assumption that all possible legal sequences fit these recipes. Completeness comes from the actual output: every group succeeds except four residual groups, each of which is explicitly expanded as the full Cartesian product of its stored interior compositions. For each residual configuration test the same recipes with its exact costs at every possible cyclic root (no group maxima); each one succeeds. Thus no inference from failed certificate searches is used.

### 7.3 Exact results and replay

[Standalone C++17 certificate](../sims/odd-clearing-finite-agent19.cpp), exact blob cced5c867c3950392915af48f63d623f81ca9c07. Compile and run:

```sh
g++ -std=c++17 -O3 -Wall -Wextra odd-clearing-finite-agent19.cpp -o odd-clearing-finite
for n in 2 3 4 5; do ./odd-clearing-finite "$n" || exit 1; done
```

| n | T | cap | interior compositions | groups | residual groups | exact residual configurations | exact failures |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 10 | 7 | 8 | 214 | 3 | 3 | 0 |
| 3 | 22 | 14 | 120 | 18,477 | 0 | 0 | 0 |
| 4 | 46 | 27 | 4,060 | 284,925 | 1 | 10,000 | 0 |
| 5 | 94 | 52 | 367,290 | 4,331,556 | 0 | 0 | 0 |

Total 4,635,172 groups; 10,003 explicitly expanded residual configurations, zero failures. The four residual group tuples (x,a,b,q_A,q_D,R_A,R_D,s) are (2,0,0,2,6,1,0,0), (2,0,0,4,4,2,2,0), (2,0,0,6,2,0,1,0) for n=2 and (2,0,0,22,22,2,2,0) for n=4. Counts of group recipe hits by type 1..6 (excluding residuals): n2 130,15,47,12,0,7; n3 11856,4837,1674,35,34,41; n4 185585,90023,8664,130,172,350; n5 2847220,1443487,37340,665,1020,1824. Every test uses bounded integer counts; there is no floating point, heuristic pruning, untested size range, or need for a gigantic configuration table. The code asserts all coordinate bounds, exact residual configuration mass, and reports any residual failure; run completed with exit zero for all four n. The group proof covers *all* configurations by rotation and reflection, not an almost-stacked or binary-support restriction.

This completes the proof for every n>=1. Mathematical independent review (including code-to-proof audit) and final scoped novelty disposition remain mandatory before counting the original problem.

## Diagnostics

Locally implemented a complete constructive move-count checker (Python 3, deterministic seed 19061202): 60,000 configurations for n=6..20 across concentrated, sparse, low-background, 2-4 support, and two-reservoir distributions passed exact balances, directed reachability and residue conditions. Table had exactly the 17 exceptions above. This is supplementary only, not a substitute for the universal argument. Observed branches: cheap-both 1216, cheap-one 4146, double-one 269, empty-both 3932, large-good 10608, single-zero 559, small-good 38999, sweep 271. The rare single-heavy-fallback not observed in that diagnostic; its inequalities are analytic. The large-order constructive diagnostic replay is separate from the exhaustive finite-base proof; diagnostic code to be preserved with this dossier.
