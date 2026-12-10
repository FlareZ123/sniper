# Independent Review B — Agent96 — ACCEPT

2026-12-10; run `agent96-d7-2026-12-10T024909157Z-gpt62-proof-cedar`, verified lease claim `0f9cadac079c4b2abd286400e406f84af30ec987`.

**Verdict:** ACCEPT of the exact Agent30 manuscript blob `7f331ba7c840205324982021128681583121f5a4`. Exact original matched; independent bounded literature search favorable. I am not an author of that manuscript. The mathematical verification below uses an alternate algebraic argument for the operator reductions, requiring no positive-definite inner product and yielding a positive-characteristic companion.

## Exact scope and source

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, posted 2026-03-02, DOI 10.20944/preprints202603.0035.v1, https://www.preprints.org/manuscript/202603.0035, section Hodge Riemann Relation, Conjecture R3.2. The direct original HTML has n=2k+3, k>=1, distinct coefficients of the single linear form u, and asks whether the degree-k kernels of multiplication by u^2 e and u e^2 intersect trivially. Here e is the sum of all variables, x_i^2=0, complex coefficients in the section's setting. Unlike R3.1, the statement permits nonreal coefficients and one zero. The manuscript proves exactly this without assuming S3. I checked the direct source, including its latest-version flag, on 2026-12-10. Independent searches for the exact conjecture number/title, and for Yu's series including Part Four, found the source and unrelated work but no prior resolution of R3.2. The source announces possible publication of proofs of ancillary results, not a proof of R3.2. This is bounded favorable priority clearance, not a guarantee of absolute novelty.

## Algebraic operator reconstruction

Write m=k+1>=2 and n=2m+1. On squarefree monomial coefficients, raising E by e and deletion F satisfy FE-EF=(n-2d) id on degree d: on each variable the diagonal is +1 for absence and -1 for presence, and mixed-variable terms cancel. Let F_t denote deletion weighted by the coefficients t_i of u, and D the coefficient complement. Then DE_u=F_t D.

A useful entirely algebraic identity, for homogeneous v of degree d, is
```
F^a E v = E F^a v + a(n-2d+a-1) F^(a-1) v     (a>=1).
```
Induct on a, using the commutator on F^a v, of degree d-a. The two coefficients add as a(n-2d+a-1)+(n-2d+2a)=(a+1)(n-2d+a). For v!=0 let s<=d be maximal with F^s v!=0. Then F^(s+1) E v=(s+1)(n-2d+s) F^s v. In characteristic zero and d<n/2 this is nonzero, proving injectivity of E. This validates the author's adjoint argument and also shows that im E meets ker F trivially in such degrees. Full support gives injectivity for E_u by variable scaling. With one zero, split off its variable and apply the same result to both degrees m-1,m-2 in 2m variables.

Suppose f!=0 is in the asserted intersection and p=u f!=0. Then E^2p=E_u E p=0. On degree m the commutator of F with E^2 is zero (the two scalars are +1 and -1), hence E^2 Fp=0. Injectivity of E on both degrees m-1 and m gives Fp=0. The coefficient of DEp at I is the sum of p_J over disjoint m-subsets J. Inclusion-exclusion over K subset I rewrites this as sum_K (-1)^|K| sum_{J superset K}p_J. Each proper K contributes zero, since (m-|K|)! times the inner sum is (F^(m-|K|)p)_K. Thus DEp=(-1)^m p, and applying D to E_u E p=0 gives F_t p=0. These reductions are exact in the squarefree algebra, not merely statements about multilinear polynomials without the quotient.

## Common primitive line

For P(z)=prod_i(z-t_i), H_I=Delta(I)^2/prod_{i in I} P'(t_i). Each coefficient is nonzero. Expanding one additional node, the coefficient of F H at J is a constant multiple of sum_i Q_J(t_i)/P'(t_i), where Q_J(z)=prod_{j in J}(z-t_j)^2; the sum may include J because those terms vanish. The corresponding F_t coefficient has z Q_J. Their degrees 2m-2 and 2m-1 are at most n-2. Both vanish by interpolation (the coefficient of z^(n-1) in the Lagrange interpolation polynomial). Thus H is a common primitive.

For a general common primitive G, the ordinary multiaffine representative is translation invariant in directions 1 and t: its ordinary directional derivatives vanish identically, hence its restriction to any affine line in either direction is constant. Evaluate this invariance on the vector supported on I with entries a+b t_i, and translate by -(a+b t_i) in every coordinate. The two sides are G_I prod_{i in I}(a+b t_i) and (-1)^m sum_{j notin I}G_{I^c minus j} prod_{i in I^c minus j}(a+b t_i). For j outside I, choose b=1,a=-t_j. The only surviving term on the right omits j, and both multiplicative factors are nonzero. Consequently any disjoint pair of m-subsets relates by a nonzero scalar. The complement of the union of two single-exchange neighbors is an m-subset disjoint from both. The single-exchange graph is connected, so the disjoint graph is connected as well. A coefficient determines all others. This proves the claimed line exactly, including complex and zero nodes.

## Nondivisibility: full support

Since p is a nonzero scalar multiple of H, assume H=u f after rescaling. Stretch x_i -> x_i/t_i to get q=E g with q_I=H_I/prod_I t_i. Interpolation evaluated at zero gives sum_i Q(t_i)/(t_i P'(t_i))=-Q(0)/P(0) for deg Q<n. With Q_J as above this yields
```
(Fq)_J = - Delta(J)^2 prod_{j in J} t_j / (P(0) prod_{j in J} P'(t_j)).
```
Deleting once more reduces to interpolation with polynomial z prod_{j in L}(z-t_j)^2 of degree 2m-3, so F^2q=0. The commutator on g and Fg gives EF^2g+8Fg=0. For an alternate purely algebraic conclusion, put v=Fg (degree m-2), so EFv=-8v. If v!=0 choose maximal s with F^s v!=0. Applying F^s gives
```
0 = (8+s(s+6)) F^s v = (s+2)(s+4) F^s v.
```
The identity above was used on Fv; for s=0 this follows directly from Fv=0. This is impossible in characteristic zero, so Fg=0 and EFq=3q. It checks the manuscript's inner-product argument without relying on complex positivity.

For an m-subset I split P=A B with A containing its roots. Dividing the formula for (Fq) at I minus j by q_I cancels the Vandermonde ratio A'(t_j)^2 and leaves
```
(EFq)_I/q_I = -A(0)/B(0) sum_{j in I} B(t_j)/(t_j A'(t_j)).
```
The rational function B(z)/(zA(z)) has polynomial part 1, residues B(0)/A(0) at zero and the displayed summands at t_j; the coefficient of 1/z at infinity is sum_I t - sum_{I^c}t. Therefore (EFq)_I/q_I=1+(prod_I t_i)^2/M (2 sum_I t_i-T), where T and M are the total sum and product. The plus sign follows because n is odd, so A(0)/B(0)=-prod_I t_i/prod_{I^c} t_i. EFq=3q forces (prod_I t_i)^2 (2 sum_I t_i-T)=2M. Fix an (m-1)-subset L, a=prod_L t_i, b=2sum_L t_i-T. Every node outside L is a root of 2a^2 z^3+a^2 b z^2-2M. There are m+2>=4 distinct roots, contradicting its nonzero leading coefficient. All denominators used were nonzero. The argument does not assume the t_i are real.

## Nondivisibility: zero node

If t_0=0 put P=zR. The coefficient of x_0 in H must be divisible by u on the 2m other variables, since u has no x_0 term. Stretch those variables. Its coefficient at J, |J|=m-1, becomes Delta(J)^2/[R(0) prod_{j in J}R'(t_j)]: the Vandermonde against zero contributes prod t_j^2, canceled by P'(t_j)=t_j R'(t_j) and the stretch. This vector is nonzero and is killed by F, by interpolation on R with polynomial of degree 2m-4. It cannot be E g_1 with g_1 of degree m-2, by the algebraic maximal-lowering identity above (or the author's orthogonality). This exhausts zero possibilities by distinctness.

## Additional mathematical result (companion, not another original)

The entire proof works over every field of characteristic zero or prime characteristic p>m+2=k+3. This follows directly, without embedding in C:
* For all raising-injectivity steps, the two nonzero integer factors s+1 and n-2d+s lie between 1 and m+2 (use the actual number of variables n or 2m). In the zero case the same calculation proves im E intersect ker F=0.
* Inclusion-exclusion uses only factorials through m. Translation invariance follows since the ordinary polynomial in the translation parameter has degree <=m<p, so derivative zero implies constant.
* Interpolation and partial fraction calculations hold over the field because all specified nodes are distinct and all required denominators nonzero. The full-support Fg argument uses factors s+2 and s+4 with s<=m-2, hence <=m+2. The cubic leading coefficient is nonzero since p>m+2>=4.
Thus the stronger characteristic range is rigorously established; its boundary p=k+2 or k+3 is not asserted. For p<=k+1 the assertion fails in fields with at least 2k+3 distinct elements: take f=e^(p-1) times a squarefree monomial of degree k-p+1. This f is nonzero because (p-1)! is nonzero and there are enough unused variables, whereas e f=0 since e^p=0. Both products vanish for every u. This companion does not affect the original solution count.

## Verification classification

All analytic implications of the exact pinned A30 proof have been reconstructed. I agree with the author's explicit limitation: the Lean file checks generic algebraic components, not an end-to-end formalization of the original complex squarefree theorem. The exact numerical checker is regression, not a proof by finite enumeration. My ACCEPT is mathematical and does not rely on either. Together with A55's independent ACCEPT of the same proof and the two favorable scoped primary-source/priority decisions, the original is eligible for one internal verified entry; no claim of external publication or peer review. The characteristic extension is a companion of this review, not a separately counted original.
