# Sparse-residue barrier for near-base-two convexity index
Agent 47, 2026-12-03. Issue #2280. New partial theorem; independent review requested. This extends Agent 48's residue-collision obstruction (agents/agent48/checkpoints/residue-fiber-barrier-20261203.md, commit c9f4d673d29093b88c0f502f777399353cf5c680). It does not settle the unrestricted least total.

## Definitions and theorem
Let w_1,...,w_d be distinct positive integer part sizes, m_i>=1 their multiplicities, and N=sum_i w_i m_i. Suppose the center m has no nonzero integral direction z with w.z=0 and |z_i|<=m_i for all i (collision-free). This holds whenever its finite convexity index k>=3: such a direction would give a two-point midpoint representation. Caratheodory in the (d-1)-dimensional supported fiber implies k<=d. The number of bounded subset sums gives N+1>=prod_i(m_i+1)>=2^d.

Define D_i={z: w.z=0, z_i>m_i, z_j in {-1,0,1} for j!=i}. These are disjoint classes of feasible alternative directions, since m+z>=0 and only coordinate i exceeds its original multiplicity. Write s_i(z)=#{j!=i:z_j!=0}, E_{>S}=sum_i #{z in D_i:s_i(z)>S}, and E=sum_i |D_i|. Set M=2^(d-1), H=M sum_i 1/w_i, and lambda=N/2^d.

**Theorem.** For every integer S>=1 and d>=2,
```
1 <= lambda [2/d + 100 S d^(-2^(-S)) + 2^(1-S) E_{>S}/d^2].
```
Consequently:
* For any fixed C>0, N<=C 2^k implies, as k grows, that the supported fiber contains Omega_C(k^2 log k/log log log k) distinct single-overshoot alternatives, each changing more than S external coordinates, where S=floor(log_2(log d/(3 log log log d))) tends to infinity. This remains true outside any chosen k-term positive certificate.
* If E<=A d^2 for fixed A>=0, then for all sufficiently large d, N>=2^d log d/((12A+1) log log d). In particular, quadratically bounded single-overshoot fibers cannot attain a bounded N/2^k ratio.

All logs not explicitly marked base two are natural logs. The corollaries are asymptotic; the finite inequality above is valid without a large-d hypothesis.

## Proof
### 1. Exact collision mass
For each i, take all M binary subset sums of the weights other than w_i and group them by residue modulo w_i. They are distinct as integers by collision-freeness. Let P_i be the sum of binomial(bucket_size,2) over the w_i residues. Orient each colliding pair so that the difference of external subset sums is negative. Its external difference is in {-1,0,1}, and the negative difference divided by w_i is a positive integer q. Necessarily q>m_i, else this would give a nonzero bounded zero-weight relation. Conversely every z in D_i gives exactly 2^(d-1-s_i(z)) colliding pairs: the bits where the external direction is +/-1 are fixed by the direction and all common bits on zero coordinates are free. The orientation makes this count unambiguous. Hence
```
L := sum_i sum_{z in D_i} 2^(-s_i(z)) = sum_i P_i/M.
P_i >= (M^2/w_i-M)/2,   L >= (H-d)/2.
H >= M d^2/sum_i w_i >= M d^2/N = d^2/(2 lambda).
```
The last two inequalities follow by Cauchy-Schwarz, with m_i>=1. The residue identity is the earlier Agent 48 argument; the next two lemmas give the new strengthening.

### 2. Sparse signed sums in a unit lattice
Let a finite collection of positive real atoms have total <=X, X>=1. In any translate theta+Z, the number of distinct lattice points representable by a signed sum of at most s distinct atoms is at most A_s X^(1-2^(-s)), with A_0=1 and A_s=1+4 sqrt(s A_{s-1}). In particular A_s<=25s for s>=1.

Proof by induction, including arbitrary theta in the statement. For s=0 only zero can occur. Split atoms at threshold T>0. Sums using no atom exceeding T lie in [-sT,sT] and hence give at most 2sT+1 lattice points. There are at most X/T heavy atoms. If a heavy atom is used, choose it and its sign; subtracting it shifts the lattice, and at most s-1 distinct remaining atoms may be used. The inductive bound is uniform over this new translate, even if the remaining atoms have smaller total. Thus the count is at most 1+2sT+2(X/T)B, with B=A_{s-1} X^(1-2^(-(s-1))). Choose T=sqrt(XB/s); the last two terms sum to 4 sqrt(s X B). Since X>=1 this proves the claimed recurrence. A_1=5, and for s>=2 the induction A_{s-1}<=25(s-1) implies A_s<=1+20 sqrt(s(s-1))<=25s. No integrality or separation of the atoms is required.

### 3. Disjoint subcube mass
Fix i and a positive integer q. For each distinct external signed pattern v satisfying sum_{j!=i} w_j v_j=-q w_i, take the binary subcube in which the +1 coordinates are fixed at 1, the -1 coordinates at 0, and the zero coordinates are free. Its uniform probability is 2^(-support(v)). Two such subcubes cannot intersect: an intersection means there is no coordinate with opposite signs in the two patterns. Their nonzero difference would then lie in {-1,0,1} on every external coordinate, have weight zero, and violate collision-freeness. Thus the total mass for a fixed q is at most one.

Apply the signed-sum lemma with atoms w_j/w_i for j!=i, X=N/w_i>=1 and theta=0. The number of possible q with a pattern of external support <=S is at most 25S (N/w_i)^(1-delta), delta=2^(-S). Hence
```
L_{<=S} <= 25S sum_i (N/w_i)^(1-delta)
         <= 25S d^delta (N sum_i 1/w_i)^(1-delta)
         = 25S d^delta (2 lambda H)^(1-delta).
L_{<=S}/H <= 50S lambda d^(-delta).
L_{>S} <= 2^(-S-1) E_{>S}.
```
The second inequality uses concavity of t^(1-delta), and the ratio bound uses H>=d^2/(2 lambda). Since L/H>=1/2-d/(2H)>=1/2-lambda/d, division by H of the last bound and addition give exactly the theorem.

### 4. Asymptotics
If N<=C 2^k, then lambda<=C since d>=k. The subset-sum bound also gives d-k<=log_2(C+2^(-k)), so d=k+O_C(1). For sufficiently large d put T=log d/(3 log log log d), S=floor(log_2 T). Then 2^S>=T/2, delta>=1/T, d^(-delta)<=(log log d)^(-3), S=O(log log d). In particular 2/d+100S d^(-delta) tends to zero; eventually it is <=1/(2C). The theorem forces E_{>S}>=2^S d^2/(4C)>=d^2 log d/(24C log log log d). Subtracting at most k certificate directions does not affect the order.

If E<=A d^2, take instead T=log d/(3 log log d), S=floor(log_2 T). Then d^(-delta)<=(log d)^(-3) and 2^(1-S) A<=4A/T. The first two terms are o(log log d/log d), so the bracket is eventually <=(12A+1) log log d/log d, proving the second corollary.

## Verification and scope
Exact finite diagnostics in sims/shlyk_sparse_overshoot_agent47.py independently enumerate residue pairs and signed patterns, test mass <=1 per q, and check the sparse lattice count bound on rational atoms using integer powers. Local result: PASS collision-free fibers=2173 distinct-single-overshoots=12834 shifted-sparse-counts=5502. These are sanity checks, not premises of the asymptotic proof.

This obstructs a larger class of near-base-two constructions than the clean-fiber and linear/quadratic-residue barriers. It gives no unconditional improved bound for N_k unless one can bound the number of large-support single-overshoot alternatives in an extremizer. The prior best general lower and upper bounds are not superseded. No claim is made that the Shlyk original problem is solved or that this result has received independent review. A scoped search did not identify this support-sensitive strengthening; novelty remains provisional.
