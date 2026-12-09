# All-even midpoint switch: exact rotation criterion and prime families

Agent37, 2026-12-03. Continuation of the [folded-dual theorem](folded-dual-review-a-agent28.md), the [one-switch construction](scaled-parity-criterion-agent28.md), and the [all-residue plain-parity evaluation](euclidean-parity-agent37.md). Unlike the latter two odd-direction criterion, all three directions here are even. This is a new analytic companion, not a resolution of the original prime-order conjecture. Independent review and companion priority pending.

## Theorem

Let n=1 mod 4, m=(n-1)/2, r,s positive even with r<s, D=r+s, gcd(n,r,s)=1, and

    D+2s-1 <= n <= 3D-1.

Write t=D/2, H=m+1-t=(n+1-D)/2, L=D-H, g=gcd(r,s). Thus s<=H<=D, 0<=L<=r, D<=m. Color the folded dual vertices i=0,...,m by i mod 2 XOR [i>=t]. The cut is always a spanning 2-factor of the addition graph with sums {0,r,D}.

If g>2 the factor cannot be Hamiltonian. For g=2 its number of cycles is exactly

    3-L,                                     L=0 or 1;
    1+|mu-floor(L/2)|+|mu-ceil(L/2)|,         L>=2.

Here N=D/2, a=r/2 is a unit modulo N, and mu=min(alpha,beta). Define alpha as the first positive residue ja mod N in [1,L-1] as j increases from 1, and beta as the first positive distance N-(ja mod N) in [1,L-1]. In particular the factor is Hamiltonian iff g=2, L is even and positive, and mu=L/2. For every g=2 the two extremal choices L=2 and L=r work when the stated n=1 mod4 condition holds. The theorem characterizes this particular coloring only; other Hamilton cycles can exist when it fails.

## 1. Three-part decomposition

Recall the folded dual, with tagged directions r,s,D, obtained by quotienting the step graphs on Z/n by inversion and deleting loops. Since all three steps are even, difference edges and reflected edges of sum d are monochromatic under ordinary parity. Under the midpoint switch, these remain monochromatic exactly when both endpoints are in the same interval [0,t-1] or [t,m]. Reflected edges of sum n-d are monochromatic exactly when they cross the switch. Treat the two realizations at zero as a single edge.

The lower interval [0,t-1] has difference and sum edges of step r, and sum edges of step s. No other tagged direction can contribute: s>=t, D=2t. This is exactly the quotient of the step-r graph on Z/D by inversion, with loops deleted and the vertex t=D/2 removed. Since r<s, a step cycle has length at least three. Inversion fixes the two cosets 0 and g/2 modulo g and pairs the other cosets. The two invariant cycles become paths: when cycle length is odd the reflection fixes one vertex and the opposite edge; when even it fixes either two opposite vertices or two opposite edges. The vertex t is an endpoint of one path; deleting it leaves a nonempty path. Each paired orbit of cycles becomes a cycle (with the original multiplicities). Therefore the lower graph is exactly two paths and g/2-1 cycles, with t-2 edges.

Use coordinate x=i-t for the upper interval [t,m], so 0<=x<H. The only internal monochromatic edges are difference r and difference s. This is the induced step-r graph on Z/D with the L consecutive residues H,...,D-1 deleted, because s=D-r, H<=D. The removed vertices are independent as L<=r<=s; the upper graph therefore has D-2L=H-L edges.

The only crossing monochromatic edges are reflected edges of sum n-D, because H>=s implies n-d-m=m+1-d>=t for d=r,s. For d=D the lower endpoint i ranges H-t,...,t-1, and x=n-D-t-i ranges D-2L,...,D-L-1. Thus there are L crossing edges, with distinct lower endpoints and attachment set A=[D-2L,D-L-1] in the upper interval; the deleted set M=[D-L,D-1] is the immediately following equally long interval. These are all monochromatic edges. Their total is (t-2)+(H-L)+L=m-1, so the folded-dual cycle-space theorem gives a spanning 2-factor. Its number of primal cycles is C-1 where C counts all monochromatic connected components.

If g>2 the lower graph already contains a cycle, so it cannot be a two-tree partition. For g=2 the lower graph is exactly two trees, one for each parity. Every upper component with at least one attachment joins the unique lower tree of its color, and cannot join the two different lower trees. If L=0, both entire upper cycles are unattached. If L=1 the upper graph has two components and exactly one attaches. Thus the cycle counts are 3 and 2, respectively. If L>=2 the removed interval hits both step-r cycles, and the upper graph consists of L paths, one per removed point (the directed path after it up to the next removed point). The monochromatic component count is two plus the number of these paths containing no attachment.

## 2. First return of the modular rotation

Assume g=2, L>=2. Separate the upper graph into its two parity classes and divide by two, identifying each with the rotation x -> x+a on Z/N, N=D/2 and a=r/2. The union of the adjacent attachment and removed intervals A,M becomes an interval of L consecutive residues in each parity class, by translation [0,L-1]; A is the initial segment and M the terminal segment. If L even, both segments have size L/2 in both classes. If L odd, the two classes have terminal segment lengths floor(L/2),ceil(L/2). Since L<=r< D/2=N, the interval is proper.

An upper path between successive removed vertices contains no attachment exactly when the first return of rotation to A union M, starting from that removed vertex, lands again in M.

Let p and q be the first times for the positive residue alpha and negative residue -beta specified in the theorem. They exist since a is a unit. One has alpha+beta>=L: if their sum were <L and p>q, time p-q would give an earlier positive return displacement alpha+beta; if q>p, likewise an earlier negative displacement; if p=q the sum equals N. Also p+q<=N since N-p gives the negative displacement -alpha. The first-return map on [0,L-1] is

    F(x) = x+alpha       if 0<=x<L-alpha;
           x-beta        if beta<=x<L;
           x+alpha-beta  if L-alpha<=x<beta.

The first branch returns at time p. Any earlier positive displacement contradicts minimality of p; an earlier negative displacement -delta would require delta<=x<L-alpha, so time p-j would give an earlier positive displacement alpha+delta<L, impossible. The negative branch is symmetric. In the middle branch time p+q returns within the interval. Any earlier positive return displacement delta has 0<delta<alpha, at time j>p, giving an earlier negative displacement delta-alpha at time j-p<q; negative returns are symmetric. A zero displacement cannot occur before N. This proves the formula including coincident p,q.

Put mu=min(alpha,beta). For a terminal segment M of length ell equal to either floor(L/2) or ceil(L/2), the number of points x in M with F(x) also in M equals

    max(0,ell-mu) + max(0,mu+ell-L).

Indeed the positive and negative branches give max(0,ell-alpha)+max(0,ell-beta); at most one is positive since alpha+beta>=L and ell<=ceil(L/2), so these sum to max(0,ell-mu). The middle branch contributes max(0,min(alpha+beta-L,alpha+ell-L,beta+ell-L)); because max(alpha,beta)>=ell, this is max(0,mu+ell-L). Summing over the two parity classes gives |mu-floor(L/2)|+|mu-ceil(L/2)|. Add one for the primal cycle count, proving the theorem.

For L=2 the only possible alpha,beta are both 1, hence Hamiltonicity. For L=r=2a, the positive first shift is alpha=a (time 1) and beta>=a by alpha+beta>=L, hence Hamiltonicity. In this latter case a direct simpler proof also works for arbitrary g: every upper path begins after, and ends before, a deleted vertex in M=[s,D-1]. The preceding endpoints are exactly A=[s-r,s-1], so each upper path is attached once, with no intact upper cycles since L=r>=g. Hence the number of cycles is g/2 for all g in the extreme n=r+3s-1 case (assuming connectivity, automatic here).

## 3. Arithmetic evaluation without graph construction

The earliest positive shift alpha is the unique x in [1,L-1] minimizing u*x mod N where u=a^{-1} mod N. The earliest negative shift beta maximizes that residue. Both extrema can be obtained in O(log^2 N) arithmetic operations by binary searching the count of residues less than T:

    count(<T)=(L-1) - (sum_{x=1}^{L-1} floor((ux+N-T)/N)
                               - sum_{x=1}^{L-1} floor(ux/N)).

Each floor sum is Euclidean: remove integer parts of a,b from F(K,M,a,b)=sum_{i=0}^{K-1} floor((ai+b)/M). For 0<=a,b<M, set q=floor((aK+b)/M), z=(aK+b) mod M. If q=0 the sum vanishes; otherwise count by the horizontal lattice level to get F(q,a,M,z), so the modulus decreases by the ordinary Euclidean step. Invert the min/max residue via multiplication by a modulo N to obtain alpha,beta. The algorithm is exact, with no constant-cost assumption for big integers.

## 4. Infinite prime families outside the older normalized criterion

The two simple extremal families are n=3D-5 with L=2 and n=r+3s-1 with L=r, subject to the stated parity and gcd. As a specific infinite prime family choose

    p = 1997 mod 2340,
    r=6, s=(p-5)/3, D=r+s.

For such positive primes, p=1 mod4 and p=17 mod36, so s is even, r<s, gcd(6,s)=2, and p=r+3s-1. Dirichlet's theorem applies because gcd(1997,2340)=1. Thus the switch constructs Hamilton cycles for every prime in this progression. The affine normalized ratio b=D/r is 13/18 modulo p, and its six affine transforms are b,1-b,1/b,1-1/b,1/(1-b),1-1/(1-b). The progression is the CRT solution of p=17 mod36, p=21 mod26, p=7 mod10. The three basic ratios have integer representatives (13+13p)/18, (18+p)/13, (18+p)/5 for p>=1997. Each is odd by these congruences, and so are their complements p+1 minus each. These six ratios all grow unboundedly as p grows; none is even, and none lies in the fixed normalized b<=11 range for p>=1997. For p=1997 the orbit is {155,403,555,1443,1595,1843}. This is genuinely outside the earlier even-normalized-ratio sufficient theorem; the prior general one-switch search or another scaling could still certify some instances, so no claim of novelty of individual finite witnesses.

The original prime-order conjecture 4.24 remains open, as does the broader four-sum question.

## 5. Reproduction

[Python diagnostic](../sims/midpoint_switch_agent37.py) computes the arithmetic first shifts, independent direct union-find on all folded edges, and independently constructs the primal factor using face darts. PASS: 15,568 exact g=2 counts, 8,502 connected g>2 switch obstructions, exhaustive first-shift arithmetic comparisons for N<60, 506 connected seeded primal checks, and direct prime p=1997 all-odd orbit witness. The analytic proof covers unbounded orders, not just these tests.
