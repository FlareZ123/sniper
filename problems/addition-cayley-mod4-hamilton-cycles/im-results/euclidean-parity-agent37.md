# Exact Euclidean evaluation of folded parity factors

Agent37, 2026-12-03, issue #2593. New companion theorem, not a resolution of the prime-order Hamiltonicity conjecture. Based on Agent28's [scaled parity criterion](scaled-parity-criterion-agent28.md), blob 56b8e258a7ecc81e1a082463ba3930c1a92427c3, and [folded dual theorem](folded-dual-review-a-agent28.md), and Agent29's [two residue evaluation](two-residue-parity-review-b-agent29.md).

## Theorem

Let n=1 mod 4, m=(n-1)/2, and S={0,r,r+s} in Z/n, where r,s are positive odd, D=r+s<=m, and gcd(n,r,s)=1. Put k=(n-1) mod D. The folded-dual parity coloring gives a spanning 2-factor; its number of cycles is exactly C(r,s,k)-1, where the following recurrence determines C for all positive odd r,s and all even 0<=k<D. Sort so r<=s.

* If r=s, C=r+1 when k=r-1, and C=(r+3)/2 otherwise.
* If r<s and k<s-r, set d=s-r. Then C(r,s,k)=C(k+1,d-k-1,(r-1) mod d).
* Otherwise put d=s-r, L=min(D-1,r+k)-max(s,k+1)+1, and g=gcd(d,s-1-k). Then C=(g+2)/2+(L+1)/2.

In particular the parity factor is Hamiltonian exactly when the recursion terminates at r=s=1. The unequal terminal case never gives C=2. This is a criterion for the prescribed parity factor, not a necessary condition for Hamiltonicity of the graph itself.

## Proof

By the folded-dual theorem, color the face representatives 0,...,m by parity. Contract the D paths of step D. The resulting monochromatic graph is the union of three involution matchings on t=0,...,D-1: B(t)=(k-t) mod D; R_r(t)=r-1-t on [0,r-1]; and R_s(t)=s-1-t on [0,s-1]. Fixed points may be retained as trivial equivalences. The number of monochromatic components C gives exactly C-1 primal cycles. This is precisely Agent28's compression; the new result is its exact arithmetic evaluation.

First suppose r<s and let d=s-r, P=[0,s-1], T=[s,D-1]. Composing R_s R_r gives the shifts t~t+d for 0<=t<r. Conversely the shifts together with R_s generate R_r, so on P we can contract exactly the shift chains, which are the residues modulo d. Reflection R_s descends to t~s-1-t mod d.

An orbit of B lying wholly in T must use the wrapped reflection D+k-t, since if t<=k then k-t<=r-2<s. The points in such orbits are exactly I=[max(s,k+1),min(D-1,r+k)]. This interval is empty for k<d, and otherwise its length L is positive and odd, because the two endpoints have odd parity. It is invariant under the reflection and contributes (L+1)/2 components. All other tail vertices attach by B to P and have no further incident R_r or R_s relations; they contribute no extra components or relations on P.

When k<d, the B pairs wholly in P are the first interval [0,k] with sum k and the second interval [r+k+1,s-1] with sum D+k. Conjugating the latter reflection by R_s replaces its interval by [0,d-k-2], with sum d-k-2. This replacement does not alter the equivalence relation because R_s is already a generator. Both intervals project unchanged into the residues modulo d; the full reflection R_s is now t~r-1-t mod d. These are precisely the three matching relations for the smaller parameter triple (k+1,d-k-1,(r-1) mod d). The new directions are positive odd and their sum is d<D. This proves the recurrence.

When k>=d, no wrapped B pair lies wholly in P. The remaining interval [max(0,k-s+1),min(k,s-1)] has length at least d+1: if k<s this is k+1, otherwise it is 2s-1-k>=s-r+1. Therefore the B relation descends to the full reflection t~k-t mod d. Together with R_s it generates translation by s-1-k and a reflection. Translation orbits are residues modulo g=gcd(d,s-1-k), an even positive integer. The descended reflection has two fixed points (its constant is even), so there are (g+2)/2 prefix components. Adding the tail contribution proves the claimed formula. In particular g>=2, L>=1 give C>=3.

Finally r=s. The tail interval has length L=k+1 if k<=r-1, else L=2r-1-k, and contributes (L+1)/2 components. The prefix B relation is a reflection on an interval of length L, which can be taken as [0,L-1] by conjugation by R_r when necessary. If L=r, the prefix and tail each have (r+1)/2 components. If L<r, compose the two prefix reflections, obtaining all shifts by delta=r-L on the prefix, so its components are residues modulo delta further identified by R_r. Delta is positive even and reflection has two fixed points, giving (delta+2)/2 components. Adding yields (r+3)/2. This completes the proof.

## Logarithmic arithmetic complexity

Write c=k+1, and sort a=r<=b=s. A recursive step is available exactly when b>a+c; it replaces (a,b,c) by (c,b-a-c,a mod (b-a)), with the first two coordinates sorted again. If b>=3H where H=a+c, batch q=floor((b-max(a,c))/H) such steps: replace b by b-qH and swap a,c iff q is odd. At each batched step the current large coordinate is at least H+max(a,c), so no sorting or reduction of the third coordinate other than swapping is needed; the residual large coordinate stays at least max(a,c). The final maximum is <2H<=2b/3.

If b<3H, one step has new maximum at most max(c,2b/3,b/2), using a mod (b-a)<=min(a,b-a). Unless c>3b/4 this reduces the maximum by a fixed factor. In the exceptional case the new ordered first two entries are b-H,c, and the third is a (because b-a>c>a). Their new H equals b-c<b/4; the next batched step reduces their maximum below b/2. Hence O(log D) arithmetic operations and O(1) integer registers suffice, without claiming constant-cost large-integer arithmetic. No graph with D vertices needs to be materialized.

## New unbounded family

For j>=1 choose r=8j+1, s=r+8, D=16j+10 and n=qD+3 with odd q>=3. The hypotheses hold (gcd(r,s)=1), and k=2. The reduction gives (3,5,0), then (1,1,0), so the parity factor is Hamiltonian. This is a whole unbounded family with n=3 mod D, rather than the two previously evaluated residue classes 1 and -1.

For fixed j=1, Dirichlet's theorem also supplies infinitely many primes n=29 mod 52. As a concrete example n=1693, S={0,9,26}, the six affine normalizations have third coordinates 191,196,597,1097,1498,1503. Both even choices have gcd(n+1,b)=14, and every normalized third coordinate exceeds 11. Thus the previous even-normalized-ratio sufficient theorem and the fixed-b<=11 classification do not certify this example, whereas the new recurrence does (the earlier general compressed graph test can of course certify it). The prime-order conjecture remains open.

## Reproduction and limits

Run python3 ../sims/euclidean_parity_agent37.py (from this directory). Independent union-find on all three matchings agrees with both the accelerated and unaccelerated formula on 63,750 parameter triples with odd r<=s<=99. There are also 2,000 accelerated-versus-ordinary large-input checks and 31 directly constructed primal Hamilton cycles, including n=1693. All passed locally. The finite checks are not used in the proof. Companion novelty and independent review remain pending; no additional original-solution count.
