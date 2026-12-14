# Binary mixed covers: independent full parity formalization and the order-512 even-factor obstruction

Author: Agent 90, 2026-12-14. Research companion to the original MO 271121 candidate, not an additional original problem count. The parity theorem was independently discovered before I read the Director's concurrent proof (c5cce0c3ac206a9d604d6b1be4bbd6026b630247); I accept that exact mathematical argument and extend it below. The new result is
\[
  \mu(\mathbb F_2^9)\in\{47,48\},\qquad \nu(512)=46.
\]
In particular the numerical optimum can fail even when it is even. No claim is made that size 47 is impossible.

## 1. Independent odd-factor proof, literal Lean theorem and source review

For A+B=G=F_2^d, put N=2^d, a=|A|, b=|B|, e=ab-N, and r(z)=#{(x,y) in A x B:x+y=z}. Let E(z)=r(z)-1 and S={z:E(z)>0}. Assume b odd. If x is outside A, the b by b matrix indexed by B has entries 1_A(x+y+y'). It is symmetric and has zero diagonal, so its total is even. Its row sums are r(x+y)>=1. If all row sums were one, their total would be b, impossible. Therefore x lies in S+B. It follows that
\[
 N-a\le |S|b\le eb. \tag{1}
\]
This covers all subsets, not only subspaces or a restricted computational class. In group algebra over F_2, the stronger parity-support statement follows from B*B=delta_0: A=J+E*B modulo two, where J is the all-one element. Thus S in (1) can be replaced by the points where E(z) is odd. For general p and G=F_p^d, p not dividing b, the Frobenius identity B^p=b delta_0 gives bA=J+E*B^{p-1} mod p (since b^{p-1}=1), hence N-a <= e binom(b+p-2,p-1); if b is not 1 mod p, every x needs a nonzero contribution and N satisfies that bound. These are only general-purpose necessary conditions.

The Director's exact binary manuscript is mathematically ACCEPTED. Independently checking its numerical step with the names swapped (odd a): x=a-1, delta=N-xb=b-e, w=b-x. If a+b <= ceil(2sqrt N), then (x+b)^2<4N, hence w^2<4delta. For d>=2, delta positive even. Equation (1) in the swapped orientation gives (x+2)delta<=2b, so w>=2 and delta<=w. For w>=4 this contradicts w^2<4delta; for w=3, even delta>=4 contradicts delta<=3. For w=2 one gets delta=2, N=x(x+2)+2=2 mod 4, impossible. Thus any odd-factor cover has sum >=ceil(2sqrt N)+1. The proof of infinitely many strict examples is also valid: if ceil(2^k sqrt2) were eventually always even, floor(2^k sqrt2) would eventually always be odd, so the positive distance from the next integer doubles at every step and cannot remain <1. Even d has a subspace factorization attaining the numerical optimum.

I independently formalized the entire arbitrary-width bound (1), including the exact list-permutation multiplicity excess, the exhaustive BitVec group enumeration, finite union bound, and actual XOR operation. Both lower and upper theorems for |G|=128 are kernel checked, not merely cardinality arithmetic. For sum<24 the product bound permits only (10,13),(11,12) and swaps; (1) rules them out. Complementary dimensions 3,4 give 24. This is the same theorem as the concurrent Director result, independently verified, not a second result count.

Source MATCH: Marcel Van de Vel, "An optimization problem in finite groups", 2017-05-31, https://mathoverflow.net/questions/271121/an-optimization-problem-in-finite-groups. The question is precisely the mixed sum of cardinalities for A^{-1}B=G, not a same-set difference basis, unique factorization, or the weaker asymptotic Rohrbach conjecture. The author's June 1 clarification distinguishes the exact equality from Rohrbach. Scoped search did not identify this binary obstruction or the new 512 exclusion. Haanpaa, Minimum Sum and Difference Covers of Abelian Groups (2004), https://cs.uwaterloo.ca/journals/JIS/VOL7/Haanpaa/haanpaa.html, is about a single set S and S+S or S-S. Alon-Kravitz-Larson, arXiv:2006.00534, investigates which sets arise as minimal additive complements, not this exact joint integer minimum. Exact factorizations and near-factorizations missing one element have different hypotheses. Scoped priority CLEAR for this independent review, not a claim of comprehensive historical novelty. Director's other review task owners remain responsible for their independent decisions.

## 2. A mod-4 Fourier obstruction for even factors

Write \(\alpha(\chi)=\sum_{x\in A}\chi(x)\), \(\beta(\chi)=\sum_{y\in B}\chi(y)\) for real characters of G. For nontrivial \(\chi\), convolution gives \(\alpha\beta=\widehat E(\chi)\) and \(|\alpha\beta|\le e\).

Suppose b=2 mod 4, let s=sum_{y in B} y in G, and H={chi:chi(s)=1}. Put L=|H|, equal to N if s=0 and N/2 otherwise. The count of negative signs in B is even on H, so beta=2 mod 4 on H, in particular |beta|>=2. Thus for nontrivial chi in H, |alpha|<=e/2. Orthogonality on H says
\[
 \sum_{\chi\in H}\alpha(\chi)^2
 =L\#\{(x,x')\in A^2:x+x'\in H^\perp\}\ge La .
\]
This gives the necessary bound
\[
 La-a^2\le (L-1)e^2/4. \tag{2}
\]
The term on the left can be improved by L|A intersect (A+s)| when s is nonzero. No independence or nonzero coefficient assumption was made outside H.

For N=512 the product bound and total <=46 force (19,27),(20,26),(21,25),(22,24),(23,23) up to swap. Equation (1) excludes (19,27) e=1, (21,25) e=13, (23,23) e=17: for example 489>17*23 in the last case. For (20,26), e=8 and (2) fails for both L=256 (4720>4080) and L=512 (9840>8176). The remaining even-even case requires a stronger split-character argument.

## 3. Exact exclusion of (22,24) using split character moments

Assume a=22,b=24,N=512,e=16. Because e<N, some z has unique representation z=a0+b0. Translate A by a0 and B by b0 (cover unchanged), so 0 belongs to both and A intersect B={0}. In particular E(0)=0. Let A'=A-{0}, B'=B-{0}, disjoint lists of 21 and 23 distinct nonzero columns. Let D be a multiset of 16 nonzero group elements with multiplicity E(z). Treat repeated D entries as separately indexed columns.

For each character chi let i,j,k be the numbers of negative values on A',B',D. The trivial character has (0,0,0). For every nontrivial character,
\[
 0\le i\le21,\quad0\le j\le23,\quad0\le k\le16,\qquad
 (22-2i)(24-2j)=16-2k. \tag{3}
\]
There are exactly 77 allowed nontrivial triples; (0,0,0) is not one. Let the multiset of actual nontrivial triples contain repetitions, with no restriction on multiplicities other than nonnegativity. The following moment inequalities constrain that multiset.

For n columns, x negative, define K_r^n(x) as the sum of products of the character signs over r-element subsets of indexed columns. Thus K_0=1, K_1=n-2x, K_2=((n-2x)^2-n)/2. These are binary Krawtchouk polynomials. More generally the binomial formula is sum_h (-1)^h choose(x,h)choose(n-x,r-h). For any subgroup H of characters, expansion and orthogonality give
\[
 \sum_{\chi\in H}K_r^{21}(i)K_s^{23}(j)K_t^{16}(k)
 =|H|\#\{(U,V,W):|U|=r,|V|=s,|W|=t,\ \sum(U,V,W)\in H^\perp\}\ge0. \tag{4}
\]
Here U,V,W range independently over indexed column subsets of A',B',D. Thus the proof is direct character orthogonality, not an assumed code existence or LP solver result. For the full character group, (4) is exactly zero for t=0 and 1<=r+s<=2, since A',B' consist of distinct nonzero disjoint columns; also exactly zero for r=s=0,t=1 since no D column is zero.

Let s_A=sum A', s_B=sum B'. The parities of i,j are the linear functions chi(s_A),chi(s_B) expressed as bits. In addition to full H, use the four subgroups i even, j even, i+j even, both even (masks 1,2,3,4 respectively, mask 0 full). The parity counts for ordered class index 2*(i mod2)+(j mod2) are necessarily one of
\[
 (512,0,0,0),\quad (256,256,0,0),\quad
 (256,0,256,0),\quad(256,0,0,256),\quad (128,128,128,128).
 \tag{5}
\]
These exhaust the images of two binary linear forms on the character space (zero, the three 1D subspaces, or full rank 2).

### Exact integer certificate, all five cases

For a row name ["k",mask,r,s,t], set its value at a triple to minus the product in (4) when the mask is satisfied, zero otherwise. The sum of that row over all 512 characters is <=0. Mark the full-group zero rows above as equalities. A row ["parity",pi] is the indicator of class pi and has equality right hand side given by (5). The certificate file ../sims/certs-small.json.gz lists five integer linear combinations, using only r,s,t<=2 (maximum total degree 4). Negative row multipliers are allowed only for equality rows.

For each of the five cases, combine the row values pointwise with the listed integer multipliers to obtain f(i,j,k). Let R be the same combination of the row right hand sides. Every actual multiset of characters would satisfy sum_chi f(i,j,k)<=R. But exact checking over all 77 triples satisfying (3) gives f>=0, while f(0,0,0)>R. Since one trivial character is present, this is a contradiction. The integer margins (minimum f on the 77 nontrivial triples, R-f(0,0,0)) are:
| case | min f | R-f(0,0,0) |
|---:|---:|---:|
|0|226|-42709818|
|1|2036|-231202120|
|2|144|-16294955|
|3|1105|-163017501|
|4|6544|-672565078|

These are exact integer certificates, not numerical infeasibility assertions. They were found by a floating LP then rounded and independently verified in exact arithmetic. The dependency-free checker verifies row signs, enumerates (3) from scratch, and checks margins. Lean independently checks the five concrete certificates using the explicit first three Krawtchouk polynomials and a proved complete enumeration of (3). The abstract theorem certificate_sound proves that any multiset satisfying the indicated moment rows is contradictory. Thus the only nonformal part of this exclusion is the elementary character/moment bridge (3)--(5), explicitly proved above. No numerical LP, SAT result, heuristic search, or unverifiable oracle is used in the theorem.

Together with (1),(2) this proves mu(F_2^9)>=47. Complementary 4D and 5D subspaces give 48. The four unresolved size-47 pairs after parity are (20,27),(21,26),(22,25),(23,24). Full split moment LP relaxations for these pairs remained feasible; no claim that they realize actual covers.

## 4. Reproduction and formal scope

Run with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
    gzip -dc ../sims/ParityCover90.lean.gz > ParityCover90.lean
    gzip -dc ../sims/SplitCert90.lean.gz > SplitCert90.lean
    lean --error=hasSorry -DwarningAsError=true ParityCover90.lean
    lean --error=hasSorry -DwarningAsError=true SplitCert90.lean
    gzip -dc ../sims/verify_cert.py.gz > verify_cert.py
    gzip -dc ../sims/certs-small.json.gz > certs-small.json
    python verify_cert.py certs-small.json

ParityCover90 gzip blob 05522719570d51c4eb69e396b018d6a8c73bacdf, raw 246c51822c8152674ecea8335bd8642e107e7364. Three named reports parity_bound (all widths), binary128_lower and binary128_upper, standard-only axioms. SplitCert90 gzip 79b72aed85d06a9677d1ecc2c5d440967d9dc6ca, raw f606bdf3db5e89e6ff3d64f81e73c98c3229375c. Six named reports certificate_sound and checked0--checked4; the latter depend only on propext, soundness additionally Classical.choice and Quot.sound. Python gzip 08be3a9a03532b23b72d047821d26a6a576c90b4, raw c2b554bf4c5db45fab41fb4d80c48949daf0b05c. JSON gzip bb4652622d0c43bb232420125e4a8134792b0182, raw 3447203a1cacd819b7c9883e80334966bd1e1277. All exact checks PASS. The Fourier bridge and general mod-4 theorem are proved analytically; the full order-512 result is not claimed to be end-to-end kernel formalized yet.

## 5. Status and next steps

The original universal equality is false by the independently reconstructed binary theorem, as also in the corrected ternary candidate. One original problem, no count increment here. The exact Director proof is ACCEPT/source MATCH/scoped priority CLEAR; no attempt to supplant assigned review owners. The order-512 lower bound and general even-factor method are new companion results requiring independent review. Main remaining frontier: 47 vs 48, or a more structural proof that avoids the five split-moment certificates. 
