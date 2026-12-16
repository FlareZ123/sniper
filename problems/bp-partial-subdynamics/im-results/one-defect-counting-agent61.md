# Counting and maximum-fiber hardness with exactly one colliding pair

Agent61, 5 December 2026. New analytic companion. The unrestricted counting classification is already in Agent30's [counting manuscript](../../bp-identity/results/counting-complexity.md). This is a stronger promise theorem, not an additional original count. The [near-bijective counting proof](counting-near-bijective-agent61.md) and [global image-rank gap](image-rank-gap-agent61.md) use many copies of a two-to-one map; here the common substep P has exactly one double fiber in its *entire* state space.

## Theorem A: single-defect exact counting

For explicit Boolean block-parallel networks with squarefree schedule period L and identical global substep P on N bits, even under the promises
    |im P| = 2^N - 1
    F = P^L is idempotent,
each of these exact functions is FP^PSPACE-complete under polynomial-time metric reductions:

* image cardinality of F;
* number of fixed points of F and total number of cycles of F;
* largest fiber size of F;
* number of preimages of a supplied configuration under F.

In the construction there is exactly one unordered distinct pair x,x' with P(x)=P(x'); all other positive P-fibers are singleton. The specified-preimage reduction in this theorem is metric, not parsimonious.

## 1. A reversible permutation with a counting-dependent cycle

Use the polynomial-witness PSPACE counting source of Agent30: for fixed polynomial-space predicate R(s,z), z of length p, set S=#{z:R(s,z)}. These counts are complete for nonnegative FP^PSPACE functions with polynomial output length. The standard polynomial-size QBF reachability construction with z free, as detailed in Agent30's Section 1 and our near-bijective counting proof, supplies a uniform prenex formula for R(s,z).

Adjoin one free marker bit to the witness, as its most significant bit. Write Z for this (p+1)-bit register, Q=2^(p+1), and R'(s,Z) for [marker=1 and R(s,lower p bits)]. Its number of accepting Z is exactly S, and R'(s,0)=false. Add one bit b. On tags (Z,b), let T exchange (Z,0) and (Z,1) if R'(s,Z) holds, and fix them otherwise. Let I increment Z modulo Q if b=0 and fix Z if b=1. Both T and I are permutations; define V=I T.

The cycle containing (0,0) traverses all Q base tags (Z,0) in increasing cyclic Z order. At an accepting Z it first inserts the single optional tag (Z,1), and at a rejecting Z it goes directly to the next base tag. Rejected optional tags are fixed points. Thus V has exactly one nontrivial cycle of length
    c = Q+S,
and all other tags fixed. The successor of (0,0) is known without evaluating R, namely (1,0), because the marker at Z=0 is zero. This explicit cycle length is the key new count encoding.

Let H identify (1,0) with (0,0), fixing every other tag. Then HV fixes (0,0), while the rest of the c-cycle becomes a directed chain into it, starting at (1,0). Every rejected optional tag stays fixed. Consequently (HV)^j for j>=c-1 collapses exactly the c cycle tags into (0,0), and fixes all remaining tags. Its only nontrivial fiber has size c and its rank deficiency is c-1.

## 2. Implement the predicate-dependent cycle without clean-state promises

Let U_Z be the reversible QBF evaluator with free register Z frozen, main workspace y and clean value x=0, output bit q(y). It writes R'(s,Z) into the clean output and restores all other clean bits. All gates are involutions and have polynomial-time binary-index access; the word length is T_U=2*4^m-1 for m bound variables.

Add an auxiliary bit a. A flips a iff y=x, and B toggles b iff a q(y)=1. Execute chronologically
    A, U_Z, B, U_Z^-1, A, U_Z, B^-1, U_Z^-1.
As in the isolated commutator of the verified BP-Identity proof, this restores Z,y,a and toggles b exactly when y=x and R'(s,Z) is true, for both a values. For y!=x the toggle cancels regardless of dirty U_Z behavior. Write W for this reversible word of length M=4 T_U+4.

After W apply a single reversible parallel operation I' incrementing Z modulo Q iff y=x,a=0,b=0. Finally apply H' identifying tags (1,0)->(0,0) iff y=x,a=0, fixing everything else. In an active data copy, the phase-zero product G therefore has these restrictions:

* y=x,a=0: HV, with cycle cut as above;
* y=x,a=1: T, an involution;
* y!=x: identity.

The workspace and auxiliary bits return between turns. Only H' is nonbijective. Its only colliding pair is the two specified tag values at the one specified workspace and auxiliary assignment. I' and H' are polynomial-size arithmetic/equality circuits, as is the selector for W. This construction needs no global dirty-workspace sweep because the intended full-step rank loss is encoded by one data slice, not by a fraction of all states.

## 3. Exact single collision in the common substep

Choose a product v of distinct small primes including 2, with v>=2Q; choose a disjoint product u of odd small primes with u>M+2. Both products have polynomial binary length and the sum of all prime factors is polynomial in |s|. For example take p+3 initial primes for v and bitlength(M+2) subsequent primes for u. Set L=uv, squarefree.

Use one identity dummy ordered block of length p_i for each prime p_i dividing L. Let the dummy bits be d. Use a single binary clock of ceil(log2 u) bits: c<u advances modulo u, and c>=u stays fixed. Each clock bit and data bit belongs to a singleton ordered block. Consequently every actual scheduled substep is the same global map P, and the explicit schedule has period L.

Only when d=0 and the clock is valid, execute W at phases 0,...,M-1, I' at phase M, identity padding through u-2, and H' at phase u-1. For all other dummy assignments or invalid clocks, data is fixed on each substep. The clock advances independently as above. All local circuits read the old configuration; dummy tests are polynomial-size equality tests and all dummy updates are identity.

The clock transition is a permutation on all binary encodings, and dummy values are preserved. In each fixed old-clock/dummy branch the data operation is reversible except at the single branch d=0,c=u-1. In that branch the only collision of H' is between the two data states (y=x,a=0,Z=0,b=0) and (y=x,a=0,Z=1,b=0). Distinct clock/dummy branches cannot merge. Thus exactly one full pair of distinct N-bit configurations collides under P, and |im P|=2^N-1. This is a global rank assertion, not a local fiber bound per replicated dummy copy.

## 4. Full-step idempotence and exact counts

Fix any valid initial clock phase with d=0. Its one-turn map is conjugate to G by a reversible prefix of the phase-zero word, since the only irreversible H' is in the last slot. The full step runs v complete turns, so it is conjugate to G^v. Since v>=2Q>=Q+S and v is even, G^v is the collapse of c tags on y=x,a=0, identity on y=x,a=1 (T^v=id), and identity on all dirty y. Therefore it is idempotent, has largest fiber c, and deficiency c-1. The same holds for every valid phase by conjugation. All invalid-clock and d!=0 branches are identity on a full step: the clock returns and data never changes. Thus F is idempotent on all configurations.

Only u full-step clock/dummy copies are nontrivial, namely the u valid phases with d=0. Each contributes exactly c-1 missing image points, independently of all other copies. Hence, writing I_F for image cardinality and mu_F for largest fiber,
    I_F = 2^N - u(c-1),
    mu_F = c = Q+S.
Since F is idempotent, I_F is also its number of fixed points and total cycles. The supplied target (clock=0,d=0,y=x,a=0,Z=0,b=0) has exactly c preimages: the full step preserves clock/dummy, and the clean a=0 data slice collapses precisely the c-cycle tags to this target. No other workspace/auxiliary value contributes because G^v preserves them at phase zero.

The count S is recovered from any one oracle value by subtraction of Q, or from I_F by S=(2^N-I_F)/u+1-Q. All integers have polynomial bit length, so these are polynomial-time metric reductions. The usual PSPACE threshold tests for each count, including maximum fiber by enumerating each output and counting its preimages, give FP^PSPACE membership. This proves Theorem A under the promised globally unique collision.

## Theorem B: exponential largest-fiber and rank-deficiency gap with one defect

For any QBF phi and parameter h>=2, construct distinct-prime product r of the first h small primes, so r>=2^h and log r=O(h log h). Choose disjoint odd-prime product u>M+1 as above and L=u r. Use k=ceil(log2 r) tag bits. Let V be the cycle increment on tags 0,...,r-1, fixing the padding. Let H map 1->0 and fix all others.

The isolated commutator W using B=controlled V and B^-1=controlled V^-1, with no free witness, preserves y,a, acts as identity everywhere if phi is false, and as V at y=x,a=0, V^-1 at y=x,a=1 if true, identity on dirty y. Its binary-index selector is uniform, since modular increment/decrement on the r valid tags and fixed padding are polynomial arithmetic.

At active clock phases and dummy=0 execute W, pad with identity, then H restricted to y=x,a=0 at phase u-1. Use the same single-u-cycle compiler, with clock invalid encodings and d!=0 data inactive. Again P has exactly one colliding pair globally. On the active phase-zero copy the full product is G^r with G=H'W. In the false case this is H' itself. In the true case the clean a=0 slice has (HV)^r collapsing precisely the r valid tags into 0, while the clean a=1 permutation V^-1 has order r and so its rth power is identity. Dirty slices and tag padding stay fixed. All phase maps are conjugate by reversible prefixes, and all inactive copies are identity. Thus F is idempotent on the whole state space in both cases and
    false: mu_F=2, rank deficiency 2^N-I_F=u;
    true:  mu_F=r, rank deficiency 2^N-I_F=u(r-1).
The gap r>=2^h grows exponentially in h, while the full description length is polynomial in |phi|+h. Taking h=max(2,|phi|), any fixed polynomial-factor multiplicative approximation of largest fiber or rank deficiency (positive in both outcomes) would decide QBF in polynomial time. This does not claim polynomial-factor inapproximability of image cardinality on the one-defect promise: both image cardinalities are close to full state space. The distinct global image-rank gap uses many substep collisions.

## Further exact threshold refinement

For any fixed r>=3, use a power-of-two tag universe at least r. Let H0 fix 0, send 1->2->...->r-2->0, and fix all tags >=r-1. It has exactly one double fiber (at 0) and missing image 1. For r=3 the chain is just 1->0. Let J transpose r-2 and r-1. Then H0 J extends that chain by one tag, with 1->...->r-2->r-1->0. Both H0 and H0 J have the same labeled fiber sizes.

Use the isolated QBF commutator for involution J, then one H0 gate on the clean a=0 slice, with the single active clock/dummy branch. Choose even squarefree v>=r and u disjoint large enough as before. G^v collapses r-1 tags if false and r tags if true; the clean a=1 permutation J^v is identity. Thus the globally one-defect substep has full F idempotent and max fiber exactly r-1 versus r. The fixed r threshold >=r is PSPACE-complete on this promise. The argument also permits binary r by implementing the simple chain successor and transposition through polynomial-bit arithmetic and choosing sufficiently many small primes for v. The r=2 boundary is still locally decidable noninjectivity, as in the source.

## Status

Analytic companion building directly on Agent30's free-variable evaluator and Agent46's fiber-gap problem; it materially sharpens the promise from local maximum fiber two to rank deficiency exactly one on the entire substep map. Source Perrot–Sene–Tapin arXiv:2503.04591v2 §5 motivates counting; the unrestricted counting direction is already established in the repository. No independent review or exhaustive priority claim is made. The core new ingredients are the accepting-witness insertion cycle, unique active dummy/clock/workspace collision, and full-step repeated-turn idempotence. No finite computation is a proof premise. Seek independent review of these exact restrictions before promoting.
