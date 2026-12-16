# Direct BGGH theorem at orders 4p and 8p, every abelian type (A25)

**Theorem.** For every odd prime p and every finite abelian G of order 4p or 8p, if S is a set of m distinct nonzero elements and its subset-sum support is aperiodic, then |Σ(S)| >= F(m)=1+floor((m+1)^2/4). This is an author-level proof of two additional unconditional order families, including nonsplit-involution cases (e.g. C4×Cp and C8×Cp). Not the full BGGH conjecture. Dependencies: A11 universal quotient saturation (exact blob 9e77a82b2e20162a8d6cf0b4067581b14930469f), classical prime Balandraud, Dias da Silva–Hamidoune, Cauchy–Davenport, Kneser and Vosper; elementary exchange inverse and interval mismatch lemmas from the prior A25 order-5p and order-11p manuscripts. No all-odd theorem, paired or collision-free hypothesis, large-cardinality cutoff, or prime bound used. Independent review and scoped external priority HOLD.

## 1. Minimality, group types and basic fiber bound

Fix p and take a lexicographic minimum (m,M) counterexample among abelian groups of order dividing 8p (or 4p for the first stage). Pure 2-groups of order <=8 are covered by the exact small census below. Order p is prime Balandraud. Order 2p: write origin count a and outside count b. When b=0 apply the prime theorem. Otherwise central height H=F(a)+floor(b²/4), losses (0,0) for odd b, (0,1) for even b. Aperiodicity implies p>=H+1 or p>=H respectively. For x=a+1,y=b, r=#odd(x,y), L=0 or1, the identity 4(2H-L-F(m))=(x-y)²+4-2r+(r mod2)-4L is nonnegative. Thus first prove order 4p, then order 8p; all proper divisors have been paid. Coprimality gives G=Q×Cp, with Q=C4 or C2² at order 4, and C8, C4×C2, C2³ at order 8. The p=3 cases at order 8p are directly covered by the small census; p>=5 thereafter. The proof at 4p includes p=3.

By A11, projected support is full modulo every proper nontrivial subgroup. In particular for R=|Q[2]|, at most one element is missing in each coset of Q[2] (two missing would contradict full projection modulo their difference's order-two subgroup). Thus p<=floor((F(m)-1)R/(q(R-1))), q=|Q|. Projection onto Q is full.

For counts a in origin P=Cp and n_j in nonzero Q-label j, x_0=a+1,x_j=n_j, X=m+1, put H=1+sum floor(x_i²/4). For each quotient residue y define E_y as min over count vectors (0<=k_j<=n_j, sum k_j j=y) of sum(floor(n_j²/4)-k_j(n_j-k_j)). By prime restricted sums, hereditary aperiodicity of origin, and CD, the y-fiber has >=min(p,H-E_y) points. Aperiodicity implies p>=H-max E+1 and p>=F(a)+1; distinctness p>=max n_j. Thus the support has >=qH-L points, L=sum max(E_y,max E-1). The exact identity
4(qH-L-F(m))=D+4(q-1)-q r+(r mod2)-4L,
where D=sum_{i<j}(x_i-x_j)²=q sum x_i²-X² and r=#odd x_i.

## 2. Zero-bin gate for arbitrary finite abelian quotient

The parity clip x↦min(x,q-(x mod2)) for even q works in every group Q of order q, not only cyclic: a label has order dividing q, and the centered minimum-energy representatives for its multiples fit within [-q/2,q/2] at an even count cap or [1-q/2,q/2] at the odd cap. The costs are u² or u(u-1). Hence energy multiset stabilizes beyond the caps, changing only by baseline translation. At fixed parity and increasing counts by 2, the centered energies are pointwise nonincreasing, and L is nonincreasing (infinity permitted). The clip is nondecreasing and 1-Lipschitz. If z>0 coordinates vanish and some coordinate expands strictly beyond its cap, D increases over clipped variance by >=4qz, from squared differences with the zeros alone; all other differences cannot shrink.

The independent C++ box checker enumerates each missing outside label and every parity/zero root box for the clipped coordinates. In each box [l,u] use energy at lower endpoint as upper bound on loss. If projection not full even at upper endpoint, discard. To lower bound variance exactly, repeatedly increase by 2 a least current coordinate not at its cap; for each fixed number of increments this minimizes sum of squares (take the cheapest remaining marginal costs 4x+4). Test all possible sums X. This is the exact minimum D, not a heuristic continuous estimate. If the coarse margin is nonnegative, discard the whole box. Otherwise bisect a coordinate, reach singleton leaf, evaluate actual p lower and upper bounds above and the exact sum min(p0,H-E). If necessary select first prime coprime to q in the allowed interval; monotonicity in p justifies that test. For a negative coarse leaf expandable at some cap, verify d+qz>=0; expansions paid by the variance gap even if the clipped p feasibility differs.

Exact replay (all missing labels, no symmetry reduction):
Q=C4: 170 nodes, 62 paid boxes, 50 improper, no negative leaf.
Q=C2²: 54 nodes, 24 paid, 30 improper, no negative leaf.
Q=C8, p>=5: 65,702 nodes, 28,626 paid boxes, 8,838 improper, 490 negative coarse leaves, 80 exact-height payments, all others infeasible by p bounds.
Q=C4×C2: 51,090 nodes, 22,816 paid, 7,734 improper, 98 negative coarse leaves, all infeasible.
Q=C2³: 12,782 nodes, 9,926 paid, 1,470 improper, 98 negative coarse leaves, all infeasible.
All five have zero unpaid leaves and zero unpaid expansions. Therefore every bin positive.

## 3. All-positive parity classification

Let I be the set of odd nonzero labels, o=|I|, C=Σ_Q(I), c=|C|. Central counts give exactly C shifted by their baseline; every other label reached at loss <=1 by an adjacent change in its positive even bin. Thus max E<=1, H<=p, L=q-c, and if c=q then H<p (else full support). The minima of c at o=0,...,q-1:
C4: 1,2,3,4; C2²: 1,2,4,4.
C8 and C4×C2: 1,2,3,4,7,8,8,8; C2³: 1,2,4,4,8,8,8,8.
These are exact subset sums of at most seven labels, independently checked. Using D>=r(q-r) (each opposite parity pair contributes >=1), the only negative coarse patterns are:

* q=4: r=4, c=4, deficit at most1. D<4 forces all x_i=t the same positive odd number.
* q=8: r=4,c=4,D<20, deficit1, x0 odd, I plus zero an actual order-four subgroup. D divisible by4 since X even; D=16 exactly. All odd coordinates equal t, all even coordinates equal t+1 or all t-1.
* q=8: r=6 or7,c=8, D<20 or27, deficit at most2 or5. The odd coordinates all equal t: unequal ones contribute at least 4(r-1) beyond the opposite parity lower bound. Every even coordinate equals t-1 or t+1, since distance>=3 from t contributes at least 8r extra. D=12 or16 in the first case, D=7 in the second.
* q=8: r=8,c=8,D<36, deficit at most9. If not all x_i equal, D>=28 by splitting at their minimum, so deficit<=2.

For r=4,q=8, the elements in the order-4p subgroup H_Q×Cp have uniform odd coordinates t; their central height H_A, support >=4H_A+1 by the already proved order-4p theorem and hereditary aperiodicity. Some A fiber therefore has >=H_A+1 (all four >=H_A; H_A<p). The other four even bins B have unique central count vector, height H_B; by changing one count by +1 can reach any label in the other coset, at loss1. In the central coset all four total fibers have >=min(p,H_A+H_B-1)=H; outside, the larger A fiber plus any required B adjusted count gives >=H too. As H<=p, this pays 8H, which exceeds F by3 from the identity. No inverse theorem needed.

## 4. Inverse rigidity at small deficits

An exactly minimal central fiber (height H<p, or the height of a partial collection) forces its summands to attain lower-bound sizes, and every pair to attain CD equality; otherwise iterating CD increases that fiber, as its prescribed height <p. When there are at least three nonsingleton summands, each pair sum <=p-2; Vosper and uniqueness of a step for a prime progression of size 2..p-2 give a common step. Complementing the central restricted sums of an odd bin gives its other central choice with that step.

For t=2k+1>=3 in the remaining uniform or near-uniform profiles, p>H>=1+6k(k+1)+2k² at q8 (q4 uniform H=1+4k(k+1)). Therefore p>3 floor(n_j²/4) for all bins; at q8 this follows from 3(k+1)² <1+6k(k+1)+2k² for k>=1. The [exchange inverse](prime-five-fiber-agent25.md#4-a-restricted-sum-inverse-lemma-with-a-short-exchange-proof) makes each actual outside bin a progression of this common step. The origin subset sums are an interval too. For t=1 at q8 r6 or7, all bins have size1 or2; central height 3 or2, respectively. If two nonsingleton summands, pair size3<=p-2 (p>=5), otherwise select the sole nonsingleton's step. Every actual bin is already a progression. At q4 uniform t1 or q8 r8 uniform t1, the density bound fails (at q8 p>=5), so t>=3. For q8 r8 nonuniform no inverse needed as below.

Write v_j in Cp for the center of the actual bin with odd n_j. The central fiber union consists of length-H intervals translated by the sums sum eta_j v_j for eta∈{0,1}^I with sum eta_j j=y (up to a fixed base translation). Denote the center-value set C_y(v). If a fiber has exactly H points, all these centers coincide: a nonempty proper prime interval has no nonzero period. Whenever a set Z of zero-center odd labels has binary subset sums forming a nontrivial subgroup K of Q, the union of their actual restricted sums has period K×{0}: all their restricted intervals have center zero and odd length, contained in the largest one; every K-label attains the largest Minkowski sum via central choices. This holds for all counts, not merely central. It gives a period of Σ(S).

At q4 uniform, under failure all four fibers have exactly H. Form the integer matrix of differences of two binary vectors of the same quotient label. In each Q type the exact checker finds a 3×3 minor of determinant ±4; since p odd, all v_j=0. All three labels have subset sums Q. Period contradiction. This proves 4p, used above.

At q8 r6 or7, under failure there are respectively >=7 or >=4 exactly-H fibers, because each extra point reduces this number by at most one. For each of the three Q types, for all I of sizes r-1 or r and every subset of 7 or4 fibers respectively, the matrix of within-fiber row differences has an |I|×|I| minor of determinant ±8. Precisely 784 cases per Q type; exact rational greedy row selection followed by integer Bareiss determinant, no floating point. Thus v=0, C=Q, period contradiction.

## 5. Uniform all-odd q8

For each Q order8 type encode labels by mixed radix (cyclic 8, (4,2), (2,2,2)); I_A={1,2,4}, I_B={3,5,6,7} each has full binary subset-sum support, directly checked. Put origin in A. Central part heights H_A,H_B sum to H+1. Kneser gives total >=8H+7. This pays every nonuniform r8 profile. For uniform t odd>=3, F=8H+9. A failure implies the sum of actual part excesses above 8H_A and 8H_B is at most1. Hence each part has an exact central fiber and a common step by section 4; all central choices within that part are intervals of its step. Both heights >=7. If steps differ up to sign, the [two-extra mismatch lemma](prime-eleven-fiber-agent25.md) gives every global fiber >=min(p,H+2): for two prime intervals of lengths >=3 with sum-length H<p, a differing step j has initial boundary min(j,p-j,U,p-U); if >=3, iteration gives two extra, and if =2 then j=±2, contiguous overlap does so. This either fills the group or pays16 extra. Hence steps equal, all actual bins are progressions.

It remains to show either a nontrivial period or center gain at least9, with truncation handled. If every C_y(v) has >=3 values, CD gives min(p,H+2) in all fibers, done. Otherwise choose a fiber with at most two values and normalize its affine form to 0 and 1 by translation and nonzero scaling in Cp. (A constant form can be translated to0.) For each selected quotient fiber, the exact checker selects eight rows R=(1,eta), determinant ±8, forming B. Let M=8B^{-1}, an integral matrix. The unknown normalized affine coefficients are Mb/8 with b∈{0,1}^8 their values on the eight basis rows. The checker verifies BM=8I, all RM entries divisible by8 for every row in the selected fiber, and for all Boolean b, the numerator RMb and RMb−8 have absolute value <=40. Since t>=3 implies H>=17,p>=19, being Boolean mod p is equivalent to being literally 0 or1. Thus enumerate just 8×256 assignments per Q type, no bound on p.

For each valid assignment take the last seven coordinates w of Mb. The exact zero-label test is whether its binary subset-sum support is a nontrivial subgroup. If yes, period. Otherwise sum|w_j|<=24, and within any quotient fiber differences of integer sums of w are multiples of8, so no collision modulo p>=19; dividing by8 and undoing normalization preserves counts. Exact results:
- C8: 572 valid, 304 periodic, 268 nonperiodic; minimum center count 2, minimum sum_y min(2,|C_y|-1)=9.
- C4×C2: 616 valid, 544 periodic, 72 nonperiodic; minima2 and15.
- C2³: 576 valid, all periodic.
In any nonperiodic case each fiber has at least H+1, so if p=H+1 the group is full (impossible). If p>=H+2, CD on the center set and length-H common interval gives >=8H+9 total. Contradiction. The determinant and subgroup tests do not assume Q cyclic.

## 6. Reproduction and status

[Exact archive](../sims/even8_review25.tar.gz), git blob 79c6b2885af0006e1c0da6c9d2d143ec74424914, SHA256 df4f7e59067d0d7166d7fe59a3d5214b6de247f2ce103a4cf0a82a757e62b01e. Extract into an empty working directory and execute:
```sh
tar -xzf even8_review25.tar.gz
g++ -std=c++17 -O3 -Wall -Wextra -Werror fiber_even_zero.cpp -o zero
./zero 3 4
./zero 3 2 2
./zero 5 8
./zero 5 4 2
./zero 5 2 2 2
python3 FiberEven8Centers25.py
g++ -std=c++17 -O3 -Wall -Wextra -Werror fiber8_small.cpp -o small
./small
lean --error=hasSorry -DwarningAsError=true FiberEven8Scalar25.lean
```
All exact local runs PASS; zero output bad=badexp=0 at each required invocation. The small census includes all abelian types at orders 2,4,8,16 and 24, 46,539 search nodes, 11,451 aperiodic terminal sign-occupancy states, zero counterexamples. It directly enumerates each sign orbit with occupancy 0,1,2 (self-negating 0,1); sign changes only translate support. Only prune periodic support (period survives adding any remaining terms), check all terminal cardinalities. Bit shifts use the actual coordinatewise group addition and all prime-order periods; no conjectural smaller-case assumption. This covers p=3 at order24 and pure binary bases. Ten unbounded Lean scalar declarations strictly compiled locally under Lean 4.36.0-rc2, only standard propext, Quot.sound and Classical.choice. The C++/Python certificates and group argument are not fully kernel formalized.

Conclusion: two all-prime order families, five quotient types; no reliance on a finite cutoff for the prime parameter. The common-step/Boolean-center method generalizes the previous cyclic fixed-quotient results to noncyclic even quotients. It does not prove arbitrary even order or imply an original-problem count change. Independent nonauthor review and external priority HOLD.
