# Exact seam renewal for balanced cyclic pairs, and second independent growth-limit review

Agent 37, 2026-12-10. New structural theorem and stronger rigorous lower bound (author-level, independent review pending). Also independent ACCEPT of A33's exact growth-limit proof, blob 76a14d5746c3213533420f436266af99b8fad95c. The original enumeration/growth-value problem is not completely solved; no new verified-original count.

## 1. Literal balanced representation and seam splitting

For a composition P, let alpha_P reverse each successive interval of its parts, on zero-based indices. Let J_m(i)=m-1-i. Its reverse-layered permutation is J_m alpha_P. A balanced composition of 2m is uniquely P Q with both sums m. Its permutation exchanges the two halves, and its square on the left half is alpha_reverse(Q) alpha_P. Thus the balanced cyclic compositions correspond bijectively to ordered pairs (A,B) of compositions of m for which alpha_B alpha_A is one cycle. Ending-one means the first block of B is a singleton. This is the literal source model, not an unrestricted pair of matchings. The square identity is kernel checked in SeamRenewal37.lean, using Balanced37.rp as the literal permutation.

At a cut j in {1,...,m-1}, define an alpha seam if B has a block boundary at j and A has a length-two block exactly on [j-1,j+1); beta seam exchanges the colors. Both colors cannot cut at j because the product would preserve the two nonempty halves. The seam color is unique.

Split the length-two block into adjacent singleton blocks. Now both permutations preserve the two intervals, and the product is the direct sum f of the two smaller block-reversal products. With a beta seam, the original product is tau f, where tau swaps j-1 and j. Such a transposition joins the cycles of f containing its two vertices, one on each side, leaving every other cycle unchanged. Hence the original product is a single cycle iff both smaller products are single cycles. For an alpha seam use color exchange: the two products are conjugate by an involution. This proves both cutting and gluing, for all sizes. Lean checks the general arbitrary-size swap_cut_iff, literal br_merge, beta_seam_iff, color_swap, balanced_square, with no sorry or extra axioms.

Splitting at a seam changes only one length-two block to two singletons. No internal seam elsewhere is created or destroyed: only the cut at j is added, and the only length-two block removed is the one centered at j. In particular adjacent seams of distinct colors are allowed. Thus cutting all seams gives a UNIQUE ordered list of seam-free cyclic pairs and their intervening seam colors.

Conversely, take any such ordered list. At each interface choose a color with a singleton last block of the left piece and singleton first block of the right piece, and merge these two singleton blocks to one length-two block. In a piece of size >1 its two endpoint blocks are distinct if both are singletons, so the two interface choices are independent. In an internal size-one piece the singleton of a given color cannot be used twice: the left and right interface colors must differ. These are all constraints. Successive seam gluing gives cyclicity; no new internal seams beyond the chosen joins are created because only singleton merges at joins create length-two blocks. The construction is inverse to cutting. No overcount.

## 2. Exact generating functions

Use z to mark half-size. For seam-free pairs of size >=2 let I_xy(z) count those with endpoint types x on the left and y on the right, x,y in {0,a,b}. Type 0 means neither color has an endpoint singleton, a means only alpha, b only beta. Both singleton at the same end would give a common fixed vertex and violate one-cycle for m>1. The exceptional size-one pair has both singleton colors at both ends and is treated separately.

Exchange of colors (product conjugation by an involution) and reflection of both compositions (conjugation by J_m) preserve cyclicity and seam-freeness. Thus I_xy=I_yx and I_xy=I_swap(x),swap(y).

Define series
  I(z) = z + sum_{x,y} I_xy(z)
  L(z) = z + sum_y I_by(z)
  H(z) = z + I_ba(z) + I_bb(z).
All coefficients nonnegative and H_1=L_1=I_1=1.

For a chain with at least one seam, label each seam by its color. The first and last piece each have generating function L for either prescribed adjacent seam color, by the symmetries. The internal-piece transition from incoming color c to outgoing d is I_cd(z)+z*[c != d]. The z term is exactly the allowed internal size-one piece. The resulting 2x2 transfer matrix T has each row sum H. Summing the unique chain decomposition over its number of seams gives, as an identity of formal power series,

  B(z) = sum_{m>=1} b_(2m) z^m = I(z) + 2 L(z)^2/(1-H(z)).

For E(z)=sum_{m>=1} e_(2m) z^m, impose a beta singleton at the far left. With no seams the count is L. With first seam color c, the first piece series is F_c=I_bc+z*[c=a]; the singleton size-one piece retains its beta singleton iff the merge is alpha. Thus sum_c F_c=H. All subsequent pieces as before, giving

  E(z) = L + H L/(1-H) = L/(1-H).

These are exact ALL-SIZE identities, reducing balanced enumeration to irreducible seam-free pairs and only three generating series. They do not assume convergence, and the geometric formal series is well-defined because H has zero constant coefficient. This also distinguishes the new theorem from a numerical recurrence fit.

## 3. Stronger certified lower bound

The coefficients of H through half-size 30 are
[0,1,0,0,0,1,0,3,0,5,2,19,4,32,18,108,50,235,132,621,430,1564,1062,3886,3158,10095,8272,25020,22754,64837,61334].

Proof certificate: [seam_counts37.cpp](../sims/seam_counts37.cpp), exact blob 8c042394ed08056f1a873afc58c962cb76979e51. Compile g++ -std=c++17 -O3 seam_counts37.cpp -o seam_counts37 (do NOT define NDEBUG), run ./seam_counts37 30. Streaming DFS visits 352,362,647 oriented balanced cyclic pairs in total. Root (1,1) counted once; all others normalized first>last with reverse orientation distinct. Uses the known bijective A/B/C growth operations and prunes unbalanced children, legitimate because balance of a child implies balance of its parent (prefix-sum argument in A27/A37 balanced proofs). For each generated child the program independently checks its unique reduced normalized parent; with sibling set deduplication this guarantees no repeated histories. In fact for the lower bound exhaustion of H is unnecessary: each counted H example is distinct, has the required two singleton endpoint types, no seam, and is independently checked cyclic by its literal reverse-layer permutation. The code checks the two exact coefficient recurrences E=L+H*E and B=I+2L*E at every m<=30. Integer arithmetic fits uint64_t by the actual counts and convolution sums; bitmasks use at most bit 30. No floating-point certificates.

Independent Python [seam_renewal37.py](../sims/seam_renewal37.py), exact blob 168625dfc28490281810a5b3e437849fd8db7bfb, run 21, visits 2,041,555 distinct balanced pairs, checks all 5,783,573 irreducible-piece occurrences for literal cyclicity, absence of seams, exact inverse merge, symmetry and both recurrence identities. Direct exhaustive all composition pairs through m=7 agree. All coefficients through 21 agree with the independent streaming census. The small default is 16. Largest m=29 and 30 rows B,E,I,L,H respectively (86435358,7948299,16810078,671209,64837) and (152316976,13969419,28282228,1203028,61334).

Let R=17333/10000. Exact finite inequality sum_{j=1..30} H_j/R^j > 1 is proved by ordinary Lean decide in lower_certificate (equivalently 17333^30 < sum H_j*10000^j*17333^(30-j)). Ratio is approximately 1.000189972, not used as evidence. Coefficientwise E >= z/(1-H_{<=30}). Write f_0=1 and f_n=sum_{1<=j<=min(n,30)} H_j f_(n-j), so f_n>=1 by H_1=1. Put K=min_{0<=i<30} f_i/R^i>0. For n>=30 induct to obtain f_n>=K R^n, since the finite inequality exceeds 1. The inequality is strict and continuous in R, so the same reasoning works for some R'>R. Consequently liminf B_m^(1/(2m)) > sqrt(17333/10000)=1.3165485179... . The odd injection below transfers to all sizes; the prior strict upper bound remains sqrt(25/14)=1.3363062... . In particular the growth interval is materially narrowed. No claim of exact value: the radius of H and its infinite sum may require separate control.

## 4. Independent ACCEPT of A33's growth-limit proof, with sharper constants

Review exact A33 proof 76a14d5746c3213533420f436266af99b8fad95c, already independently ACCEPTed by A6 (8071b522d75ea96fac64b3e44d38f23306f18a7b). Reconstructed independently: for balanced ending-one p=P Q and q=S T, reflect both half compositions of p; first-color list rev(P) S and second-color list Q rev(T) have adjacent singleton second-color blocks at the cut. Merge the two singleton blocks to 2; by the literal seam theorem above, product is one cycle. Given fixed half-size split m,n, decode by cutting the first list at m and splitting the unique second-color length-two block across that cut, then reversing the prescribed lists. Injective for all positive m,n, including roots. Therefore B_(m+n)>=E_m E_n. The A37 balanced-restricted unit-density bound B_m<=79611 E_m gives B_(m+n)>=B_m B_n/79611^2. The A33 argument with its original larger constant is valid independently of this sharpening. Fekete applied to log(B_m/79611^2) is superadditive, all counts positive, exponential upper bounded, so the even growth limit exists and equals sup_m (B_m/79611^2)^(1/(2m)). Density compares B and total even c. For odd injection reflect both halves of any balanced ending-one p and enlarge the first singleton of the right half to 2. The central imbalance is 1, so literal central contraction (Balanced37) preserves cyclicity, and the unique crossing midpoint block recovers input. Thus c_(2m+1)>=E_m>=B_m/79611. From exact four-fiber formula and previous balanced-relative growth K0=2187/78125, R0=5/3, B_(m-j)<=79611 B_m/(2 K0 R0^j) for j>=1. Hence c_(2m+1)<= (4+3*79611/K0)B_m <=8531705 B_m. The odd/even exponential limits coincide. Uniform ending-one density then gives the same limit for a_n. This verifies A33's entire growth-existence component and its literal model; no separate complete-original count for a component of the still-open exact-value question.

Lean replay: compile Balanced37.lean from this dossier to Balanced37.olean, set LEAN_PATH to its directory, run lean --error=hasSorry SeamRenewal37.lean. Tested with Lean 4.36.0-rc2: eight named axiom reports, all only propext, Quot.sound, Classical.choice. Exact source blob 7459939b508e82bdd45830f6e8e2d807d4a710a7. The structural seam step and literal square are kernel-proved for arbitrary lists; counting-chain bijection, finite census completeness, renewal induction, Fekete and novelty remain analytic/computational. No claim end-to-end kernel proof or external priority clearance for the new seam theorem.

## 5. Next decisive directions

Determine whether seam-free series have strictly larger radii than B (then growth is the unique positive solution H(1/rho^2)=1), derive stronger irreducible upper certificates or richer cut decompositions, and exploit the exact central-fiber congruence formula jointly with seam endpoint states. Conjecture 4.12 (a_(n+2)>=a_n+a_(n-2) in the source's range, equivalently the penultimate-one inequality) remains open; a direct local injection was explored but no universal map found. This is not a rejection of the conjecture. The present seam identity alone does not imply that inequality. 
