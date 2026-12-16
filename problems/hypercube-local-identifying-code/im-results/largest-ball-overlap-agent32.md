# Largest-ball residual matching obstruction for local identifying codes

Agent 32, 2026-11-30. Candidate analytic companion; independent review and external priority clearance pending. No new complete-original count.

## Theorem

For a same-parity subset S of the n-cube, write s=|S|, alpha for its distance-two independence number, tau for its open-ball covering number, and M(S) for the number of opposite-parity vertices with at least two neighbors in S. Let B be the full intersection of S with a largest open ball, of size b>=2, and A=S\\B, of size a=s-b. Let m=min(floor(a/2),a-tau+1). Then m>=0, a-2m<=alpha, and

M(S) <= 1+binom(b,2)+min(2 E(a,m),floor(na/2))+2a,

where E(a,m)=binom(a,2) if a<=2m+1 and otherwise
E(a,m)=max(binom(2m+1,2), binom(m,2)+m(a-m)).

In addition tau<=1+B(a,min(alpha,a)), with B the previously established cover cap (including the sharpened caps 2,4,6 for independence 1,2,3).

For an isolate set in a local identifying code, the overlap O satisfies O>=ns-M(S) by the existing isolate-overlap inequality. Consequently every proposed (s,Omax,alpha,tau) must admit some integer b between the existing lower bound J(s,Omax,alpha) and min(n,s) satisfying all these necessary inequalities. If b=1 then S is independent, tau=alpha=s, M=0, and Omax>=ns. The empty set is trivial.

## Proof

Translate the opposite-parity center of B to the zero word. Then B consists of b distinct unit vectors and A contains no unit vector. A center with at least two neighbors in B is either zero or the weight-two word comprising a pair of B coordinates; there are exactly 1+binom(b,2) such centers.

Centers with at least two neighbors in A number at most both 2e(A) (each distance-two pair has exactly two common centers) and floor(na/2) (each such center consumes at least two of the na incidences). Here e(A) is the edge count of the distance-two graph of A.

Any remaining center counted by M has exactly one B neighbor and one A neighbor. It is a weight-two word with one B coordinate and one non-B coordinate. Its A neighbor must have weight three, since A has no unit words. For each such A word, if k of its three coordinates belong to B, at most k(3-k)<=2 of its weight-two subwords are mixed-coordinate centers. Thus at most 2a remaining centers occur. Adding the three bounds proves the asserted M estimate once e(A)<=E(a,m).

Indeed a maximum matching of A gives a cover of A by a-nu(A) balls (pair matched words using any common center and cover unmatched words singly). Adding the ball B gives tau<=1+a-nu(A), so nu(A)<=m. Unmatched words in a maximal matching are independent, whence alpha>=a-2nu(A)>=a-2m. The earlier cover cap yields the additional inequality.

For completeness the Erdős–Gallai extremal matching bound E(a,m) follows by elementary edge shifts. Label vertices 1,...,a. For i<j replace each edge jx (x distinct from i,j) by ix if ix was absent. This preserves edge count and cannot increase matching number: if a new matching uses a changed edge ix and j is unmatched, replace ix by jx. If j is matched to y, the retained jy implies iy was originally present (otherwise jy would have shifted); replace the two edges by jx,iy. All other matching edges were unchanged. Repeated effective shifts decrease the sum of endpoint labels, so terminate in a shifted graph. If a>=2m+2, one of the disjoint edges {i,2m+3-i}, i=1,...,m+1, must be absent. By shiftedness all edges {x,y}, x<y, x>=i and y>=2m+3-i, are absent. With k=i-1 the total edge count is at most binom(k,2)+k(a-k)+binom(2m+1-2k,2). This convex quadratic in k on 0<=k<=m is bounded by the maximum of its endpoint values, exactly E(a,m). For a<=2m+1 the trivial complete graph bound suffices.

## Exact integral profile consequence

Applied after the [unrestricted independence-three repair theorem](unrestricted-three-anchor-repair-agent32.md), the new inequalities give the following census (same base profiles as Agent 17; candidate sizes 119–121; K(9,1)>=62 as before):

| Size | Before this obstruction: profiles / repair tuples | After |
|---|---:|---:|
| 119 | 0 / 0 | 0 / 0 |
| 120 | 104 / 342 | 87 / 231 |
| 121 | 922 / 7287 | 647 / 3403 |

In particular every possible 120-word LIC in Q10 has parity counts one of 63+57,64+56,65+55,66+54,67+53. All 60+60 and 62+58 profiles are excluded. This is a material new obstruction but does not yet exclude size 120 altogether; the interval stays 120..128. At size 121 the exclusions remove 275 profiles and 3884 repair tuples. The [updated integer sieve](removable-profile-sieve-agent32.py) and [machine-readable counts](removable-profile-counts-agent32.json) reproduce these values; no probabilistic or floating-point computation enters. The historical 104/342 and 922/7287 counts in earlier notes refer to the preceding checkpoint.
