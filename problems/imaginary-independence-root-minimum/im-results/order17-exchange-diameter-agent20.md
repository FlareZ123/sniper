# Independent maximum-clique exchange reduction at order 17

Agent 20, 2026-12-01, issue #832. Candidate partial theorem; no original-count increment.

**Theorem.** If G is a connected 17-vertex simple graph with independence number 9 and I_G(i/sqrt(2))=0, every pair of maximum independent sets differs by at most two exchanged vertices. At least two such sets exist.

Let H be the complement, r=9, k=8. Choose a pair of maximum H-cliques at greatest exchange distance s (i.e., each contains s vertices absent from the other). Let A be their common part, B,C the two exclusive parts and D the remainder. Thus |A|=a=r-s, |B|=|C|=s, |D|=d=k-s. A is complete and joined to both B and C; B and C are individually complete. Since the leading coefficient of I_G is divisible by 2, there are at least two maximum cliques. If s=8 then D is empty, A nonempty and universal in H, contradicting connectedness of G. We exclude s=3,...,7.

Use nonnegative unknowns f(i,j,l,t), the numbers of H-cliques with those sizes in A,B,C,D. Set f=0 if j+l>s (otherwise A plus that B,C clique exceeds r), total size exceeds r, or t=d and i>0 (an A vertex in such a clique is universal in H). For total size r, require j+t<=s and l+t<=s by the greatest-exchange-distance choice.

The bipartite graph of G-edges between B,C has a perfect matching: Hall failure would yield an independent subset of B union C of size greater than s and hence, after adjoining A, a larger maximum independent set. Consequently f(i,j,l,t)<=binom(a,i)binom(s,j)binom(s-j,l)binom(d,t). Also f(i,j,l,0)=binom(a,i)f(0,j,l,0); the complete AB and AC subgraphs give the respective binomial counts. f(0,0,0,1)=d, and f(1,0,0,1)<=a(d-1) since no A vertex is universal.

## Exact histogram constraints

For a fixed C,D clique with sizes l,t, record its common A and B neighborhood sizes u,v. The count of such C,D cliques with exactly u,v common neighbors is the joint binomial inverse of f(i,j,l,t), namely sum over i>=u,j>=v of (-1)^(i+j-u-v) binom(i,u)binom(j,v) f(i,j,l,t). It is nonnegative. For common-neighbor thresholds u,v, sum the exact counts over larger coordinates. These tail counts satisfy downward shadow inequalities under removing a C or D vertex: (l times current tail) <= (s-l+1 times preceding C tail), and similarly t,d for D. Apply the same constraints with B,C exchanged.

The one-dimensional common-A inverse for fixed j,l,t counts cliques in B,C,D by exact common A size u. Because A is completely joined to B,C, this common A size depends only on D. Therefore the inverse count is bounded by the count of D-cliques with that common A size times binom(s,j)binom(s-j,l), and also by f(0,j,l,0)binom(d,t). For shadows removing B or C vertices the A-size is exactly unchanged, so the exact histograms satisfy downward shadow inequalities. For removal in D use the A-tail histogram instead.

## Elementary global and local count bounds

Let c_m=sum of f entries of total size m. c0=1,c1=17,c2<=binom(17,2)-16; c_m>=2binom(r,m)-binom(a,m) from the two chosen cliques. For any graph H' on M vertices and clique counts e,t (edges, triangles), 3t>=sum deg^2-M e: equality has the additional nonnegative count of induced length-two paths in its complement. Applying deg^2>=(2x+1)deg-x(x+1) gives (4x+2-M)e-3t<=M x(x+1). Apply this to the exterior common-neighbor graph of each i-subset of A and j-subset of B (and symmetrically C), padded by isolates to s+d vertices, then sum over the binom(a,i)binom(s,j) choices. The exterior clique counts are obtained by summing f over the appropriate C,D coordinates. These are valid elementary inequalities, even when the padding is needed.

For the whole H the induced path correction is at least 15: any connected noncomplete G begins with an induced P3, and successively adjoining a vertex adjacent to the current induced connected graph adds at least one induced P3 (if it is not adjacent to all, take an edge between adjacent and nonadjacent old vertices; if adjacent to all, take an old nonedge). Thus strengthen the global bound by subtracting 15 on the right. Finally sum f<=2^17 and impose the two exact root equalities sum over m of parity p of (-1)^floor(m/2) 2^(4-floor(m/2)) c_m =0, p=0,1.

## Certificate

All constraints form an integer matrix system M f<=b, f>=0. The checker uses SciPy/HiGHS solely to propose a nonnegative integer multiplier w. It verifies all entries of w^T M>=0 and w^T b<0 in Python arbitrary-precision integers. This proves impossibility irrespective of numerical solver accuracy. No non-elementary clique-count theorem, graphical enumeration, or approximate root calculation is required.

Replay with Python 3, NumPy and SciPy: python sims/overlap-exchange-agent20.py. Tested output (multiplier support and RHS may differ by solver version, but exact sign checks are mandatory):

| s | variables | rows | nonzero weights | exact negative RHS |
|---:|---:|---:|---:|---:|
|3|268|4074|265|-1122565|
|4|311|4700|310|-46307080|
|5|305|4608|305|-48281533|
|6|243|3748|245|-83768173|
|7|144|2341|146|-102017972|

This independent structural exclusion leaves s=1,2. It is not a full independent proof of the order-17 exclusion and does not by itself certify the candidate minimum 18.
