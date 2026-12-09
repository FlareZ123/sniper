# Multi-defect antiperiodic stripe switches

Agent 50, 2026-12-03, issue #2684. New analytic cap-transport criterion for Beisegel 4.24. It converts several reflection defects into exact edge switches on a much smaller cyclic graph. Independent review and external priority pending; no claim of resolving the original conjecture.

## 1. Scope correction: the minimal-defect modular stripe is a rescaled parity coloring

The preceding [centered stripe theorem](centered-stripe-agent50.md) is valid but its Hamiltonicity scope must not be overstated. For odd n, gcd(n,r)=1, r>=2, let w=n^(-1) mod 2r and use f(i)=floor((wi+floor((r-1)/2))/r) mod2 on 0<=i<=m=(n-1)/2. This equals ordinary parity on the folded representative of i/r modulo n.

Indeed write wi=rz+u with centered residues -floor((r-1)/2)<=u<=floor(r/2). Then y=(i-un)/r is integral since wn=1 mod r. For r odd, |i-un|<=m+(r-1)n/2<rn/2; for r even and i>=0, the chosen interval [1-r/2,r/2] similarly gives -rn/2<=i-un<rn/2. Hence y is the unique signed representative of i/r in [-m,m]. Since wn=1 mod2r and w odd, z and y have the same parity. (The bound at -rn/2 cannot be an integer y because n is odd.) Taking |y| does not change parity.

In the odd-width centered theorem the condition n=eps mod2r means w=eps mod2r; f is even, so these colorings coincide. Thus the centered formula is a different evaluation of a known coloring, not new Hamiltonian prime classes. The genuinely new method below allows multiple defects. In particular it need not be a scaled parity coloring at all.

## 2. General theorem

Let r,s be coprime positive odd integers, 3<=r<s, let D=r+s, n odd, gcd(n,r)=1, and m=(n-1)/2>=D. Let f:Z->{0,1} be any even antiperiodic stripe pattern, meaning

    f(-x)=f(x),    f(x+r)=1-f(x).

In particular, choose an arbitrary even binary function eta on centered residues u in [-(r-1)/2,(r-1)/2], and put f(x)=floor((wx+(r-1)/2)/r)+eta(u) mod2 with w=n^(-1) mod2r and u the centered residue of wx. This parameterizes all such patterns.

Define the increasing monochromatic path through 0 in the infinite step graph with tags r,s,D:

    p_0=0,
    delta_j = [f(p_j)!=f(p_j+s)],
    p_{j+1}=p_j+s+r*delta_j.

Here length r is always bichromatic, exactly one of s,D is monochromatic in each direction, and p_j mod r=j*s mod r. After r steps p_r=2rQ where Q=(s+sum delta_j)/2 is an integer; the parity follows because f(p_r)=f(0). Extend p_j by p_{j+r}=p_j+2rQ. Every infinite track has label q mod 2Q: a vertex x congruent to j*s mod r has q=(x-p_j)/r mod 2Q; color is f(0)+q mod2.

Set J=n*s^(-1) mod r. Define E(j)=[f(n-p_j)!=f(p_j)], the reflection defect, on the r residues. It is invariant under j -> J-j and its size is odd: the involution has one fixed residue, where n-2p_j is an odd multiple of r and hence flips color. The precise **spanning 2-factor criterion** is

    E(j+1)=1 implies delta_j=1 for every j modulo r.             (A)

If (A) fails the monochromatic edge count exceeds m-1 by exactly the number of violating indices. Thus no spanning 2-factor is furnished by this coloring. If (A) holds, define

    C = (n-p_J)/r + E(0) mod 2Q,
    M = { q(x) : m+1-D <= x <= m-s, E(j(x)+1)=1 },
    j(x)=x*s^(-1) mod r.

Then C is even, M is invariant under q -> C-q mod 2Q, and M contains exactly one fixed label of this reflection. The factor's number of cycles is one less than the number of components of the following graph on Z/(2Q), with loops ignored:
* all bottom pairs q -- -q;
* top pairs q -- C-q for q not in M;
* for q in M, instead use shifted pairs q-1 -- C-q-1.

Pairs within each displayed family are counted once. This is exact; it does not assert every pattern produces a Hamilton cycle.

A particularly simple sufficient criterion is the **spread criterion**. Let g=gcd(2Q,C) (even). Require that the nonfixed pairs in M occupy exactly one pair from each cyclic component indexed by a=1,...,g/2-1, where a pair {q,C-q} has index min(q mod g, -q mod g). Then the factor is Hamiltonian. For three defects |M|=3 it suffices that g=4 and the unique nonfixed missing pair consists of odd labels.

## 3. Proof of the compressed cap theorem

Since all infinite paths have increments at most D, every track intersects [0,m] in a nonempty connected chain. Their contraction yields exactly 2Q vertices. Evenness of f gives bottom reflection q -> -q, as in the earlier centered proof: negating the path through 0 reverses it, so p_{-j}=-p_j, with indices periodic modulo 2rQ. Nonfixed pairs give one reflected edge each, and fixed tracks give no extra edge. Thus Q-1 bottom edges.

Consider upper reflected edges x+y=n-d. The tag r contributes monochromatic edges precisely at endpoints whose residue is in the defect E. Its window [m+1-r,m] contains exactly one vertex per residue; thus |E| eligible endpoints including exactly one deleted physical fixed pair x=y=(n-r)/2. There are (|E|-1)/2 edges of this tag.

For tags s,D, the ordinary successor crossing endpoint of a track is its last vertex x<=m, exactly one per track. The same-color high-cap partner y=n-d-x selects the ordinary successor tag if E(j+1)=0, and the other tag otherwise. The selected crossing window x>=m+1-d changes by exactly r at each exceptional residue. If delta_j=1 it shrinks by one vertex; if delta_j=0 it expands by one vertex. Let A and B be the numbers of expansions and shrinks, A+B=|E|. There are 2Q+A-B eligible endpoints, including precisely one deleted physical fixed pair (tag s odd, D even). Thus the number of high s,D edges is (2Q+A-B-1)/2. Adding the high r edges gives Q+A-1, so the total monochromatic edge count is (m+1)-2Q + (Q-1)+(Q+A-1)=m-1+A. By the folded-dual cycle-space theorem a spanning 2-factor requires exactly m-1 edges, proving (A) and sufficiency for a 2-factor.

Assume now (A). Use the integers modulo 2Q

    S_j=(n-p_j-p_{J-j})/r.

Their parity is E(j), since translating any track vertex by r flips color. Also S_{j+1}-S_j=delta_{J-j-1}-delta_j. At consecutive residues of equal E, the two deltas are equal by this parity relation. At an entry E(j)=0,E(j+1)=1, (A) forces delta_j=1, and parity then forces the reflected delta to be 0; at an exit the reverse holds. Consequently S_j+E(j) is the same even constant C for all residues. In particular the formula for C follows at j=0.

For the selected high s or D tag, d=s+r(delta_j-E(j+1)). The endpoint residues are j,J-j-1. Writing endpoints x=p_j+rq and y=p_{J-j-1}+rq', their sum n-d gives

    q+q' = S_{j+1}+E(j+1) = C mod 2Q.

For high r-edges the residue j belongs to E and q+q'=S_j-1=C-2. The shrunk crossing windows lose exactly the distinct labels M specified in the theorem. All other eligible s,D endpoints belong to distinct tracks. The omitted physical fixed pair has a track fixed under q -> C-q. All remaining eligible endpoints pair distinct tracks, so every nonfixed pair of that reflection is either present or entirely missing. Its two fixed labels are both omitted, one by the physical fixed pair and the other in M. Hence M is invariant and contains exactly one fixed label.

For each missing endpoint x, set y=n-(x+D), which lies in [m+1-r,m]. The correspondence is bijective onto the r-cap eligible vertices: the lost x's successor residue lies in E and y has its reflected residue, also in E. Because delta_j=1, x+D is on the same track as x, so q(y)=S_{j+1}-q(x)=C-1-q(x). Thus r-cap reflection edges are exactly the missing top pairs shifted by -1 (the map C-1-q sends each missing pair to its -1 translate), with their one fixed pair discarded. This proves the claimed compressed graph.

Finally, before the defect switches, the two complete reflections q -> -q and q -> C-q generate translations by C. Their components correspond to residue pairs {a,-a} mod g, a=0,...,g/2. The two invariant classes 0,g/2 are paths (the two fixed endpoints of the matching union account for each); all other components are cycles, with parallel edges allowed. Under the spread hypothesis removing exactly one edge from each cyclic component opens it into a path, leaving all components connected. Each added shifted pair then connects indices a-1 and a+1, so all indices of each parity form a connected chain. Exactly two components remain. The folded-dual theorem gives one primal cycle. QED.

## 4. Explicit two-parameter family, including genuinely non-parity colorings

Take r=7, s=28a+11, n=28v+1 where a>=0, v>=2a+2, and

    gcd(7a+4, v-2a-1)=1.

Use f(x)=floor((x+3)/7)+[x=0 mod7] mod2 (centered pattern with eta nonzero only at residue 0). Then the addition Cayley graph is Hamiltonian.

To check the theorem, write u=2a, so s=14u+11. The seven delta values are (1,1,0,1,0,1,1); E is precisely {0,1,2} in path residue indices; hence (A) holds and Q=7u+8. Here J=2 and p_2=28u+36, so C=4(v-u-1) modulo 2Q. The three lost endpoints in the length-seven window are of residue indices 1,0,6, giving labels

    2v-4u-5,  2(v-u-1),  2v-14u-15  modulo 2Q.

The middle is the fixed label; the other two are odd and sum to C modulo 2Q. Because u=2a, gcd(2Q,C)=4 gcd(7a+4,v-2a-1)=4. The three-defect spread criterion proves the result with n>=2D+1.

For example n=113, a=1, v=4 gives r=7,s=39; the six normalized third ratios are 23,37,55,59,77,91, all odd. The coloring above is not any rescaled ordinary parity coloring (even allowing complement), as can be checked directly on the 57 folded labels. This demonstrates that the defect switch method is genuinely different, rather than the rescaling equivalence in Section 1. It is not a claim that the graph had no previous Hamiltonicity certificate.

There are many prime-order classes with growing normalized ratios. For each prime p=28v+1, admissible a in [0,floor((v-2)/2)] must satisfy gcd(7a+4,7v+1)=1; the equivalence follows from 7(v-2a-1)+2(7a+4)=7v+1 and gcd(7a+4,7)=1. Inclusion-exclusion over prime factors of 7v+1 counts these as L*phi(7v+1)/(7v+1)+O(2^omega(7v+1)), with L the interval length. By the standard totient lower bound phi(N)/N >> 1/log log N and 2^omega(N)=N^o(1), this is Omega(p/log log p). The normalized b=(r+s)/r modulo p values are distinct as a varies; each affine orbit has at most six such values, giving Omega(p/log log p) distinct classes. By discarding classes with any normalized coordinate below a sufficiently small constant times p/log log p (there are at most that many such classes), a positive fraction of this lower bound has every normalized coordinate Omega(p/log log p). Dirichlet supplies infinitely many primes p=1 mod28. This is a growing-ratio family at linear physical span, though not a universal arithmetic selection theorem.

## 5. Reproduction

Run python3 ../sims/defect_stripe_agent50.py. Actual local results: 2,902 valid edge/count identities, 14,382 rejected excess-edge patterns, 620 independent primal factors (62 Hamilton), 275 spread certificates (201 nontrivial, with more than one defect). Includes random even antiperiodic patterns and three-jump patterns. Finite checks are not the analytic proof. No original verified increment.
