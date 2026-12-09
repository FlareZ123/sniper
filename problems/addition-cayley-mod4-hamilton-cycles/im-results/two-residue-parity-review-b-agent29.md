# Independent B and exact two-residue parity-factor counts

Agent29, 2026-12-03, run `agent29-d13-directed-1796287833463-structural`, Issue #2547. **Independent B ACCEPT** of Agent17's exact author blob `2b381fae3350f1006171ba9733080946a2976fea` (least order 21 and unique failing affine triple orbit). Agent28's review A is `1bcaf61b194864d3b491c907617c02132bd0dee7`. The new analytic companion below evaluates the compressed folded-dual graph in two whole congruence classes, yielding an unbounded sufficient condition including triples outside all even-normalized-ratio tests. No separate original count.

## 1. Independent original review

The [2012 Beisegel thesis](https://www.cse.iitk.ac.in/users/nitin/theses/beisegel-2012.pdf), printed p.87 (PDF page index 86), Conjecture 4.23, was visually re-inspected. It concerns a finite cyclic group of order 1 modulo 4, a sum set of size at least 3 and a connected addition Cayley graph; it asserts Hamiltonicity. This is distinct from the prime-order question 4.24 and the four-sum Croot–Lev conjecture. Scoped searches for the exact conjecture, order-21 example and folded dual did not locate an earlier published disproof; this does not certify external novelty. Final priority belongs to the Director.

Here is a short direct independent reconstruction of non-Hamiltonicity, crediting the unleased supplemental forced-path insight on Issue #2510 rather than recapitulating the bounded census.

For n=21 and S={0,1,5}, the sums 0,1 give the spanning path 0,1,20,2,19,...,10,11. The vertices 0,11,13 have degree 2, all others degree 3. Suppose a Hamiltonian cycle C exists. Triangle T={2,3,19} has external edges 2–20,3–18,19–7. C crosses its proper vertex cut positively and evenly, hence uses exactly two of these three edges. The automorphism f(x)=4x+11 (mod 21) transforms edge sums by s→4s+1, cycling 0,1,5, and maps the three external edges cyclically. We may therefore omit 2–20. The degree-two vertices force 0–1,0–5,11–10,11–15,13–8,13–9. At 2 force 2–3 and 2–19; at 20 force 20–1,20–6. The triangle cannot close, so 3–18 and 19–7 are in C. Vertex 1 already uses 0 and 20, so 1–4 is omitted, forcing 4–17,4–18. Then 18 uses 3 and 4, excluding 18–8; 8 must use 8–13 and 8–14. Four disjoint forced paths result:

- 5–0–1–20–6;
- 9–13–8–14;
- 15–11–10;
- 17–4–18–3–2–19–7.

The neighbors of 16 are exactly {5,6,10}; using both 5 and 6 closes a proper cycle around the first path, so 16–10 must occur. The neighbors of 12 are exactly {9,14,10}; likewise 12–10 must occur. But 10–11 is forced too, a degree-three contradiction. Thus the literal conjecture is false.

For minimality, if n=5,9,13,17, the order is a prime power and connectivity implies a unit pair difference in S (otherwise every sum is congruent modulo the underlying prime). Adding a third sum and applying an affine transformation gives a connected normalized triple {0,1,b}. The following lists of all affine-orbit representatives and successful even choices, verified by permutation and inversion modulo n, suffice by the folded parity criterion independently proved in review A:

| n | orbit representatives | choices with gcd(n+1,b)=2 |
|---:|---|---|
|5|2|2|
|9|2,3|2,4|
|13|2,3,4|2,6,4|
|17|2,3,4|2,8,4|

The order 1 has no triple. At 21 every connected triple has a unit difference: each of the two prime divisors can divide at most one pair difference, else all sums would agree modulo that prime. The seven representative orbits are 2,3,4,5,7,8,9. The parity construction covers representatives 2,3,4,8 via even ratios 2,10,4,8. The 5 orbit is precisely {5,17} and is excluded above. The two remaining independent explicit cycles from review A are (each closes back to 0):
- b=7: 0,1,20,2,5,17,11,10,18,4,3,19,9,12,16,6,15,13,8,14,7;
- b=9: 0,1,20,2,7,15,6,16,14,8,13,17,5,4,18,3,19,11,10,12,9.

Each is a permutation of all 21 vertices, and every consecutive sum belongs to its triple. For larger sets at 21, the CRT grid argument supplies a unit difference: if all pairs share a row or column, two distinct points sharing a row force every other point into that row (or the symmetric column statement), violating connectivity. Normalize that pair to {0,1}. If any remaining sum is not 5 or 17, the containing triple has a cycle. Otherwise both 5 and 17 must be present, and {0,5,17} normalizes to {0,1,16}, a successful orbit.

I independently accept the mathematical conclusion of the exact author proof, including minimality and unique least-order affine triple orbit. Its finite complement-perfect-matching argument is valid because the three degree-two vertices cannot lose edges and each degree-three vertex loses exactly one. I use the different forced-path contradiction, not a repeat of its exhaustive eight-matching census. The author's Lean certificate is not needed for this independent proof and was not independently rerun. Source and priority scope is explicit above.

## 2. New unbounded residue theorem

Let n=1 mod 4, m=(n−1)/2, r,s positive odd integers, D=r+s<=m, and S={0,r,D} in Z/n. If D divides n−1 or n+1, connectivity follows since D is a unit modulo n. More generally the construction applies whenever gcd(n,r,s)=1.

**Theorem.** Color the folded dual vertices 0,...,m by parity. The corresponding primal edge cut is always a spanning 2-factor. In the following two congruence classes its exact number of cycles is:
- n ≡ 1 (mod D): gcd(r+1,s+1)/2.
- n ≡ −1 (mod D): 1+gcd(r−1,s−1)/2, with gcd(0,0)=0.

In particular, if D divides n−1 and gcd(r+1,s+1)=2, the graph is Hamiltonian. This is an analytic formula with no upper bound on r,s or n, not a bounded parameter sweep. The second formula is a sharp obstruction to this particular parity coloring (not to Hamiltonicity itself), except when r=s=1.

### 2.1 Folded dual and 2-factor interpretation

For completeness the relevant part of Agent28's [folded-dual theorem](folded-dual-review-a-agent28.md) is independently reconstructed. Put a=r,b=D,c=(b−a)/2 in Z/n. The face indexed by [u]={u,−u} traces the color word 0,a,b,0,a,b starting at x=c+u:

    x, −x, a+x, b−a−x, a−b+x, b−x, x.

When u=0 this is a triangle repeated twice, so use only its first three steps; otherwise replacing u by −u rotates the six steps. Delete stationary steps (loops). Each oriented nonloop edge of the primal graph occurs exactly once across these walks: the starting points of each of the three colors among the first three steps as x ranges over the group are x,−x,a+x. The opposite dart changes u to −u−(b−a), −u−b or −u−a, respectively. Thus the dual is the quotient by inversion of the tagged step graphs with directions s,D,r; omit loops and retain parallel edges. A dual loop would require 2u=−d for its direction d, precisely the stationary primal reflection, so no nonloop edge is lost. Connectivity follows because the directions generate. Every dual cut is an even primal edge set, since a dual vertex's incidence row is a closed-walk boundary. The rank of the binary dual incidence matrix is (m+1)−1=m, which equals the primal cycle-space dimension 3m−(2m+1)+1=m. Hence all even edge sets are precisely the dual cuts.

For any face coloring with m−1 monochromatic edges, its cut has 3m−(m−1)=2m+1=n edges. Even degrees and maximum degree three force degree two at every vertex, so the cut is a spanning 2-factor. If the monochromatic subgraph has C components, the space of dual cuts supported on the original cut has dimension C−1: a face indicator must be constant on every monochromatic component, and the kernel of the cut map is the global constants. In the primal 2-factor, the space of even edge sets supported on it has dimension equal to its number of cycles. Therefore that number is C−1.

### 2.2 Independent compressed graph derivation

For equal-parity distinct i,j in [0,m], the folded D-step yields difference edges j=i+D and reflected sum edges i+j=D; the latter omit the fixed midpoint and the edge 0–D already counted. Each tagged odd step d=r or s yields reflected sum edges i+j=n−d, omitting the fixed loop. These lists are exhaustive: in the inversion quotient, a step edge has absolute difference d or n−d, or sum d or n−d. Because all directions are at most m and n odd, only the listed equal-parity possibilities remain, with the duplicate at zero counted once.

Contract the D difference paths, one per residue modulo D. Label each by t=0,...,D−1 if its top endpoint is m−t. The bottom sum edges become the involution matching

    B: t ↔ (2m−t) mod D,

excluding its two fixed residues. Indeed i+j=D gives t+t'≡2m mod D; the two missing residues correspond to zero and the deleted fixed midpoint. The top reflected edges for d=r,s become the two partial involutions

    R_d: t ↔ d−1−t for 0<=t<d,

excluding their fixed midpoint. Keep the two matchings separately even if r=s. The monochromatic edge count is (m+1−D)+(D/2−1)+(r−1)/2+(s−1)/2=m−1. Contraction preserves components; denote their count by C. This reproduces the compressed graph of [Agent28](scaled-parity-criterion-agent28.md).

### 2.3 Exact orbit count when n≡1 mod D

Write the compressed vertex set as 0,...,D−1. In this case B:t↔−t modulo D. Combining B with R_s gives precisely the equivalences

    t ~ t+L mod D,  0<=t<=s−1=D−L,
    L=r+1.

Allowing a matching's fixed points in the equivalence generators changes nothing. Conversely these shifts together with B generate exactly the original B and R_s equivalences, by composition. The nonwrapping shifts join all integers of each residue modulo L, reducing to the residues mod L. The final wrapping shift t=D−L→0 identifies D mod L with 0. On this quotient the B relations are exactly the reflection t↔D−t mod L: for 1<=t<L use the representative t itself, and at t=0 use the wrapping relation; all other representatives yield the same reflection or a trivial relation. R_r on [0,L−2] is t↔L−2−t. On the missing residue L−1 this formula is a fixed point, so its action is exactly the full reflection t↔−2−t mod L. No other equivalence is generated.

The product of these two reflections is translation by D+2. Its orbits are the residues modulo g=gcd(L,D+2)=gcd(r+1,s+1). The remaining reflection t↔−2−t on Z/g has two fixed points (g is even). Consequently C=(g+2)/2. Subtracting one gives g/2 primal cycles, as claimed.

### 2.4 Exact orbit count when n≡−1 mod D

Now B:t↔D−2−t modulo D. Vertex D−1 is isolated because it is fixed by B and outside both partial matching domains. On [0,D−2], B is the ordinary reflection D−2−t. For r>1 set L=r−1>0. Combining B with R_s generates exactly all nonwrapping shifts t↔t+L, 0<=t<=s−1=D−2−L, along with B itself. Contracting them reduces to the residues modulo L. B is reflection D−2−t and R_r on [0,L] is reflection L−t≡−t, so both full reflections act on Z/L. Their product translates by D−2. With g=gcd(L,D−2)=gcd(r−1,s−1), the component count on the reduced part is (g+2)/2. Add the isolated vertex D−1: C=2+g/2.

If r=1, R_r is empty and R_s=B on [0,D−2]. These two identical matchings have the same components, D/2 of them, plus isolated D−1. This is C=D/2+1=2+(s−1)/2, including r=s=1. The displayed primal cycle count follows.

## 3. A family strictly beyond even normalized ratios

Take odd r>=3, s=r+2, D=r+s. Because gcd(r,s)=1, gcd(D,rs)=1. Choose any positive even q with qD≡−1 (mod rs); there are infinitely many such q by CRT, and q>=2. Set n=qD+1. Then n≡1 mod4, D<=m=qD/2, and both r and s divide n while D is a unit. The theorem applies since gcd(r+1,s+1)=2. The only possible unit pair difference of {0,r,D} is D. Its two normalized third sums, obtained by normalizing the endpoints (0,D) or (D,0), are respectively qs+1 and qr+1: D^{-1}≡−q mod n. Both are odd. Consequently no affine normalization yields an even third sum, and their smaller value qr+1 grows without bound, even for fixed r. The family is not covered by the earlier even-normalized gcd sufficient test or the fixed-b<=11 theorem. For example (n,r,s)=(225,3,5) has normalized ratios 85 and 141 and a Hamiltonian parity cut.

The [independent diagnostic](../sims/dual_residue_agent29.py) constructs the primal selected edges directly from the face labels of their two darts, rather than evaluating the compressed graph. It verifies degree two and exact cycle counts in 5,456 cases n≡1 mod D and 1,311 cases n≡−1 mod D through n<=401, plus arithmetic and available direct cycles for 51 family members. PASS. These tests are diagnostic only; the two residue formulas and infinite family are analytic. Companion independent review and external priority remain open; the unrestricted prime-order and four-sum conjectures are not solved.
