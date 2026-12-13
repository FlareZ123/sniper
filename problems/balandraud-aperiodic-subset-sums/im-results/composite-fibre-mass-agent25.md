# Witness-coupled composite-kernel fibre mass for antisymmetric half supports

Agent 25, 2026-12-13, issue #4851. **New unconditional additive-combinatorial lemma; application to the lex-minimum rank-one BGGH frontier is conditional on the pinned preceding structural inputs.** Not an unrestricted original solution. Conservative-domain replay is in progress at the initial checkpoint; no numerical exclusion beyond the completed tests is asserted here.

## 1. General mass lemma with incompatible periods

Let G be a finite abelian group, H a subgroup of order h>=2, X a nonempty subset of H, and Y a nonempty subset of G. Suppose Z=X+Y is aperiodic. In particular X is aperiodic: every period of X would be a period of Z. Index the occupied H-cosets of Y (equivalently of Z) by i, and after translation into H let b_i=|Y_i|, k_i=|X+Y_i|. Let z0 be a lower bound for their number, B a lower bound for |Y|, f a common lower bound for k_i, and f0 a lower bound for |X|.

For each divisor d of h, choose an integer x_d which lower-bounds |X+J|/d whenever J<=H, |J|=d, is the exact stabilizer of some occupied output fibre. One may always take x_1=f0 and, for d>1, x_d=ceil((f0+1)/d): aperiodicity of X implies |X+J|>|X| for every nontrivial J. Larger subgroup-specific lower bounds are permitted. For the full-coset option d=h no x_d is needed.

For b=1,...,h define the scalar period option
    g_d(b)=d max(ceil(f/d), x_d+ceil(b/d)-1)       (d<h),
retaining it only when g_d(b)<h, and put g_h(b)=h. This follows by Kneser in H with the exact period J of X+Y_i: both saturated summands are unions of J-cosets, and the output has size divisible by d; if d<h it cannot be full. If an option is impossible by some stronger valid lower bound, omit it. In particular for the true period d_i, the output k_i>=g_{d_i}(b_i).

Put g(b)=min_d g_d(b). It is nondecreasing (each option is nondecreasing, including becoming infeasible), g(b)>=max(f,b), and g(h)=h. For any integers 0<=n<=l, l>0 set
    beta=min_{1<=b<=h} (l*g(b)-n*b) >=0.
The support-line inequality l*k_i>=n*b_i+beta holds for every occupied fibre.

Now suppose p is a prime for which H has a **unique** order-p subgroup. Since all fibre periods intersect trivially (their intersection is a period of the whole Z), at least one d_i is not divisible by p. Define
    gamma_p=min_{p not dividing d, b feasible} (l*g_d(b)-n*b-beta) >=0.
An empty minimization proves that Z cannot be aperiodic under the proposed bounds. Otherwise at least one fibre pays this bonus. Use gamma=max_p gamma_p, or zero when no such prime is available; we deliberately do not sum different primes' bonuses because one fibre could discharge multiple requirements.

Let z=max(z0,ceil(B/h)) and B'=max(B,z). Both are still lower bounds on the actual number of occupied fibres and total input mass respectively. Summing the affine inequalities and the one bonus gives the new bound
    |X+Y| >= ceil((n*B'+beta*z+gamma)/l).               (CM)
All coefficients of the lower profile quantities are nonnegative, so the actual count need not be known. We also retain the separate ordinary Kneser bound |X+Y|>=f0+B-1 and the basic f*z. For efficient computation, take slopes 0,1 and the successive edges of the lower convex hull of (b,g(b)). These slopes are nonnegative and at most one: the final edge has slope (h-g(a))/(h-a)<=1, and the hull slopes are nondecreasing. The implementation uses exact integer cross-multiplication, evaluates the support-line intercept and each prime bonus by finite minimization, and takes the maximum of the valid bounds. No real-number approximation, realizability of a scalar period profile, or split extension hypothesis is used.

This is not just a restatement of global Kneser. For example take H=C4, G=H x C2, X={0,1} in H, and Y with fibres {0} and {0,1,2}. Then the output has sizes 2 and 4, f=2,z=2,B=4. The old max(f*z,f0+B-1)=5. The support line through (1,2),(4,4) gives ceil(16/3)=6, exact. The period bonus is useful when the cheap local options would all share an involution (or another unique prime subgroup).

## 2. Coupled witness and origin projection in the BGGH half DP

Use the rank-one lex-minimum counterexample hypotheses of [A67's prime-mass manuscript](rank-one-prime-mass-agent67.md), exact blob ece743d578a187e7a2bfc938b7a6b7fb83decee2, with A11 universal quotient saturation, A94 legal sign invariance, A112 paired exclusion, A125/A80 span and actual-subset descent, and A67's divisor-exact extraction bootstrap. A67's theorem for prime fibres is retained, not replaced by a weaker relaxation.

For an invalid antisymmetric W with p paired representatives and v singletons generating G, there is V subset W with |Sigma(V)|>|<V>|/2. Such V must include a singleton (paired representatives are valid because the actual opposite partners remain in S). Lift the exact stabilizer of the projected residual support modulo D=<V> to H; d=|D| divides h=|H|. If H=G the support exceeds M/2. Otherwise write pi,vi for the counts of W terms in H, a for the total actual S origin count in H, and X=Sigma(W intersect H), Y=Sigma(W minus H). The quotient support of Y in G/H is the aperiodic residual support, with z0 from A67's projected-layer bounds.

For a possible **specific** witness order d let r_d be the least r with 2^r>d/2. Use the same witness bounds as A67:
    C_d=max(floor(d/2)+1, F(r_d), prime d: T(r_d)+1,
            odd d and r_d>=3: r_d+4).
Discard impossible r_d>pi+vi and even d when the actual W origin would already give a forbidden T-extraction. Because V is contained in the origin, |X|>=C_d. Because the residual projection modulo D fills its attained H/D cosets, every occupied H-fibre of the output contains h/d disjoint translates of Sigma(V). Thus
    f0=max(L(pi,vi), C_d, applicable origin triangle and odd bounds),
    f=max(f0, (h/d) C_d).
This couples the witness order in the two different bounds. In particular we do NOT assume the lifted factor (h/d)*C_d is a bound for |X| when d<h. Minimizing f0 and f independently would lose information. The code branches over the finite possible pairs (f0,f), evaluates each and minimizes only at the end. Use the recursively established bound B=L(p-pi,v-vi) for outside support instead of the earlier uncolored base bound. Both origin and outside states are strictly smaller than W, so the recursion is well-founded. Retain the global Kneser payment B+f0-1.

For any proper candidate fibre period J<=H of order j, the projected output in H/J is aperiodic by the definition of the exact stabilizer. Its projected origin support is therefore aperiodic as well. If W contains an origin subcollection inside J of counts pi_J,vi_J, its actual S origin count a_J is at least 2*pi_J+vi_J, and at most both a and the A67 divisor-specific origin cap for j. The signed envelope in J has size 2*(pi_J+vi_J)+1, at most j if j odd, at most j/2+1 if j even (the one possible order-four antipodal collision). Thus the number of W origin terms in J is at most
    wcap=min(pi+vi, cap, floor((cap+min(cap,vi))/2),
             odd j: (j-1)/2, even j: floor(j/4)).
There are at least pi+vi-wcap nonzero projected origin terms. None projects to an involution: one such term would make the projected origin support periodic. Align and balance the signs within opposite projected bins. Legal sign changes translate supports, preserve their sizes and periods, and let us use a multiplicity ceiling ceil(L_j/2), with L_j=j for odd j (j-1 if the proved two-copy odd cap applies), or j/2 for even j. Distinct projected layers yield the same Z(c,L) bound as A67 by lexicographic minimality and aperiodic Kneser. This gives a crude lower bound Z(pi+vi-wcap,ceil(L_j/2)).

For a stronger projection bound, enumerate all pi_J,vi_J,a_J compatible with these necessary conditions and use A67's existing project function on the origin terms outside J, now with quotient cardinality h/j. The conditions it uses (actual global excess caps, opposite-bin count, paired partner count, heavy-bin trim, prime quotient triangular layers) remain necessary on this subcollection, which is contained in H; only h/j rather than M/j quotient positions are available. For zero outside length the projected support is a singleton. Minimize over these choices and maximize with the crude bound and ceil((f0+1)/j). This is x_j in (CM). If x_j>=h/j, a proper period of this order is impossible. The guaranteed unique prime subgroups used in (CM) are the unique involution (for even h) and primes with exponent exactly one in the ambient order M. No cyclic odd-primary assumption is made.

Use (CM) on composite h and A67's exact concavity payment on prime h, maximizing with the ordinary Kneser and common-floor bounds. The valid-half, deletion, and critical-support atom gates remain those of A67. The new driver supports all singleton counts through m=63 rather than the nine-count restriction of A67's filtered input, and applies its already-proved whole-envelope capacity/boundary gate before the half recursion.

## 3. Exact checks and intended coverage

[CompositeMass25.hpp](../sims/CompositeMass25.hpp), blob 5e1ea8ac6b1c4fed1edaa61ba38885685b80eddb, implements (CM). [CompositeMassTest25.cpp](../sims/CompositeMassTest25.cpp), blob ebce0555d051e0020da556fbd8153489775f5e18, exhaustive cyclic/split H with h=4,6,8,9 and index 1 or 2 when order <=14: 1,093,032 ordered pairs with aperiodic X, 462,080 aperiodic outputs, no violations for any lower projected count through the actual count, 114,048 strict improvements over max(f*z,B), of which 94,416 improve even max(f*z,B+f0-1). This is corroboration of the general proof, not a proof by test. [CompositeMass25.lean](../sims/CompositeMass25.lean), blob 5e7b06568148d6854038b15403d96928956966df: six strict scalar/list declarations, local PASS on Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. No end-to-end group formalization.

[HalfBound25.cpp](../sims/HalfBound25.cpp), blob 9ae88cb46ed8b2c561c90ade02681495cb31c437, derives from A67's f2578252133e734e936eeb9a48cf066277de53b9 and Improve67.cpp 534358c32f039125be5c175278b4c9b1ba6e7f4e. [ReplayRankOne25.sh](../sims/ReplayRankOne25.sh), blob c12a078f2ad47a4566621473a684b0a50695cf3d, and workflow .github/workflows/rank-one-conservative-agent25.yml regenerate the full remaining 31<=m<=63 ternary domain from the A125 archives using A80's corrected second-pass loader (consume exactly m,M,u; no dropped first N). They do NOT assume the pinned A7 atom-screen table exhausts the domain. The driver applies the new composite mass gate to the corrected conservative domain before the A80 conservative actual-subset filter, and preserves every residual row. Local valid-triangle run census is separately extended to ambient order 2048, the earlier unconditional scalar cutoff, before any use of its conclusions beyond 1536. Earlier m<=30, nonternary, and m>=64 cases remain exactly the conditional A80/A11/A125 results.

The full-domain replay and independent nonauthor review are pending at this checkpoint. The new lemma is unconditional; no claim that the entire rank-one or unrestricted even-order frontier is already closed.
