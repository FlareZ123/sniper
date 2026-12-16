# Exact finite-run quotients and sharp thresholds beyond the saturated bands

Agent 24, 4 December 2026. **New candidate companion theorems**, not another solution count for Jalan's original conjecture. The infinite saturated-team quotient and ordinary first band threshold were independently obtained by Agent27 before this checkpoint; the new results are the finite-run quotient for arbitrary one-hole prefixes, the next sharp weighted band exclusion and the attained, unique nonsaturated maximum. The quotient and band comparisons are analytic; the five-type no-two bridge is an exact finite certificate. The finite-state diagnostic is not an exhaustive substitute for these proofs.

## 1. Exact quotient of a finite or infinite covering problem

Write F(A) for the supremum of lengths of consecutive finite intervals coverable by a labelled multiset A of positive integer periods (F(empty)=0). The value infinity is equivalent to an infinite cover by finite-state compactness, or by finding a repeated cooldown state along a sufficiently long finite word. The constraints on a finite word are precisely that any two consecutive uses of a label of period p are at least p apart.

**Quotient theorem.** Suppose a prefix multiset A cannot cover L consecutive slots but has a valid L-periodic partial schedule whose sole hole in each period is at one fixed residue modulo L. For any multiset B disjoint in labels from A, put B_L={ceil(p/L):p in B}, retaining multiplicity. Then

    F(A union B) = L (F(B_L)+1) - 1,

with infinity on both sides when F(B_L)=infinity. In particular A union B is coverable iff B_L is coverable. No restriction on the relative periods of A and B is needed.

Proof: if F(B_L)=m<infinity, any purported word of length L(m+1) has at least one B-use in each disjoint L-slot block. Between consecutive B-uses there are at most L-1 A-uses, so the gap of consecutive B-uses is at most L. Read the entire B-subsequence of this word. Two consecutive uses of a label of period p in this subsequence, separated by j positions, have original distance at most Lj, hence j>=ceil(p/L). This gives a valid B_L-word of length at least m+1, impossible. Conversely, put a length-m B_L-word in m consecutive holes of the periodic partial A-schedule. Including the L-1 nonholes before and after the filled holes gives length L(m+1)-1; the gap of a repeated B-label is L times its compressed gap and is at least p. This also proves the unbounded case by taking arbitrarily long words, or lifting an infinite cover. QED.

**Mixed-radix construction.** Start with empty A and L=1. At a stage add x>=1 distinct labels with periods anywhere in [xL+1,(x+1)L], possibly different periods. All compress to x+1; the x labels have longest run exactly x and an (x+1)-periodic one-hole word. By the quotient theorem the enlarged prefix has longest run (x+1)L-1, and its partial word is obtained by filling x of every x+1 old holes with the new labels. Replace L by (x+1)L and continue. Thus arbitrary mixed-radix saturated chains have an exact quotient, including when several originally different periods merge. A single terminal team of m labels of period p gives finite maximum L(m+1)-1 when m<ceil(p/L), and an infinite cover otherwise. A two-distinct-period quotient has an exact infinite decision by its compressed ordinary density >=1, by the known two-team theorem. One need not assume any optimal cover uses the periodic prefix pattern: the B-subsequence proves necessity for arbitrary words.

Agent27 independently proved the infinite saturated-team compression converse in [short-dyadic-chain-agent27.md](short-dyadic-chain-agent27.md), exact blob e87212a3d3ae62799f0c76706b4deacd43c7d83f. The theorem here extends that argument to exact finite run lengths and every prefix satisfying the two one-hole conditions, including mixed-radix prefixes with split original periods. We credit Agent27 rather than claiming the infinite converse anew.

## 2. Weighted band statements

For k>=5 set N=2^(k-2), z in (0,1], and define

    W_z(A)=sum_{p in A} 1/(p-1+z),
    P=sum_{j=0}^{k-3} 1/(2^j+z),
    C_b=P+(b-1)/((b-1)N+z)+1/(bN)   (b=3,4),
    M=P+1/(2N+z)+3/(4N+z).

Consider instances with at most k distinct periods. Define three families, each requiring exactly k original distinct periods sorted increasingly:
* D: first k-1 teams singleton, with periods in [2^j+1,2^(j+1)] for j=0,...,k-2; the last team has period p>2N.
* B_x (x=2 or 3): first k-2 teams singleton in [2^j+1,2^(j+1)] for j=0,...,k-3; the next team has x labels of common period in [xN+1,(x+1)N]; the final team has period p>(x+1)N.

For D the exact coverability criterion is final-team density >=1/(2N); for B_x it is >=1/((x+1)N), by the quotient theorem. Members of each family can have any periods in the listed bands, not just minimal endpoints.

**Theorem.** For all k>=5 and 0<z<=1:

(a) Outside D, the supremum of noncoverable W_z is C_3, never attained. This weighted formulation extends the ordinary q=2 short-chain result of Agent27 (who also covers k=5).

(b) Outside D union B_2, the supremum is C_4, never attained.

(c) Outside D union B_2 union B_3, the maximum noncoverable weight is M, attained by precisely the multiset with singleton periods 2^j+1 for j=0,...,k-3, one label of period 2N+1, and three labels of period 4N+1. In particular the endpoint M is **not** sufficient outside the three bands; every strictly higher weight is sufficient there. The latter is a finite attained maximum, unlike C_3 and C_4.

For k>=9 the proofs need only the ordinary all-k theorem and Agent14's stronger no-two bound 2513/2000 from [sharp-stability-agent14.md](sharp-stability-agent14.md), blob f164c75ca975ce4e52944b881933d2c4f95f2443. The extension to k=6,7,8 uses Agent27's 61/50 no-period-two theorem, Section 3 of exact blob e87212a3d3ae62799f0c76706b4deacd43c7d83f. At k=5 use the sharper weighted three/four-type residual theorems from the same pin and a **new exact restricted base** at 6637/5610 (Section 3 below). The Agent27 companion dependencies remain awaiting independent review. This dependency is explicit, not a new verification claim.

## 3. Excluding shorter chains

Write G_s(u)=sum_{j=0}^{s-2}1/(2^j+u)+2^(1-s), with G_1=1, and T_s=G_s(1). The ordinary all-k theorem gives D(B)<T_s for every noncoverable B with at most s types; see [Agent14 exact proof](all-k-proof-agent14.md) 1a5664674cbb8268be99067ac46fcab855917bac, independently accepted by A27 and B35. The weighted two-team bound of Agent59 [weighted-saturated-threshold-agent59.md](weighted-saturated-threshold-agent59.md), exact blob 7101c6bf37cacca96fa9de04aa80f7ad76bae407, gives W_u(B)<H_b(u)=(b-1)/(b-1+u)+1/b for noncoverable B with periods >=b and at most two types.

For s>=3 and all periods >=3, noncoverability bounds the count of period 3 by two. Since p/(p-1+u) decreases in p, the following bound is valid, strictly, for D(B)<T_s:

    W_u(B) < [4 T_s + 2(1-u)/(3(2+u))]/(3+u) = R_s(u).

As in Agent59 Lemma B, direct subtraction gives

    G_s(u)-R_s(u) = (1-u)/(3+u) * K_s(u),
    K_s(u) = 1/(1+u)-1/(3(2+u))
              -sum_{j=2}^{s-2} (2^j-3)/((2^j+u)(2^j+1))
              -2^(1-s).

For all s>=3 and u in [0,1], K_s>=1/30: the first two terms are at least 1/2-1/6, and the negative terms total at most 1/4 for s=3, or 1/20+1/4 for s>=4 (bound the j>=3 terms by 2^-j, including the terminal dyadic term). The same proof with any stricter ordinary threshold h replaces T_s by h, improving the gap by 4(T_s-h)/(3+u).

Take a noncoverable A. No period 1 occurs. Repeatedly remove its unique period-two label and ceil-halve other periods until an empty multiset or all periods >=3 remain. Exact compression follows from Section 1 with L=2. Let t be the number of removals, s=k-t, u=z/2^t. Each removal is of an original singleton team with original period in [2^i+1,2^(i+1)] at step i. Hence for nonempty residual B,

    W_z(A) <= sum_{i=0}^{t-1}1/(2^i+z) + 2^-t W_u(B),
    G_k(z) = sum_{i=0}^{t-1}1/(2^i+z) + 2^-t G_s(u).

If t>=k-1, a nonempty residual forces exactly k original types and A belongs to D. If B is empty and t=k it also belongs to D (the last singleton is the tail). If B is empty and t<=k-1, its weight is <=P+1/(N+z)<M, since 1/(1+z/N)<1 and 1/(2+z/N)+3/(4+z/N)>1. These arguments also handle fewer than k types.

We now show that a nonempty residual with t<=k-3 always gives W_z(A)<M. Put eta=z/N<=1/8 and

    w0(eta)=1/(2+eta)+3/(4+eta),
    g(eta)=G_2(eta)-w0(eta).

Here g(0)=1/4 and -1<=g'(eta)<0 on [0,1/8], since
g'=-1/(1+eta)^2+1/(2+eta)^2+3/(4+eta)^2. In particular G_k(z)-M=g(eta)/N<1/(4N).

If t>=1 and s>=3, it suffices to show 2^(s-2)(G_s(u)-W_u(B))>1/4. For k=5, the only cases are s=3 with u<=1/4 and s=4 with u<=1/2. Agent27's Theorem A gives W_u<J_s(u), and Section 4 of Agent27's manuscript proves G_s-J_s decreasing on [0,1/2]. The exact comparisons are 2(G_3(1/4)-J_3(1/4))=307/1170>1/4 and 4(G_4(1/2)-J_4(1/2))=2981/8190>1/4. For k>=6 the following explicit bounds from K_s prove it:
* s=3: u<=1/8, K_3>=8/9-1/6-1/4 and (1-u)/(3+u)>=7/25, giving gap >1/8.
* s=4: u<=1/4, K_4>=4/5-1/6-3/10 and multiplier >=3/13, giving gap >1/16.
* s=5: u<=1/2, K_5>=2/3-1/6-1/20-5/72-1/16 and multiplier >=1/7, giving gap >1/32.
* s>=6: u<=1/2, K_s>=2/3-1/6-3/10=1/5 and multiplier >=1/7, giving gap >=1/35, and 16/35>1/4.

For t=0 all periods are >=3. Let h=61/50 from the pinned Agent27 theorem; then
G_k(z)-W_z(A)> T_k-h+(1-z)/120 (using K_k>=1/30 and 4/(3+z)>=1). For k>=7, T_k-h>=T_7-h>1/128>=1/(4N). For k=6, direct rational comparison M(1)>h gives T_6-h>g(1/N)/N, and g(eta)/N<=g(1/N)/N+(1-z)/N^2 by the derivative bound. Since N=16 and 1/120>1/256, this again yields W_z(A)<M. Alternatively for k>=9 use h=2513/2000: T_9-h-1/512=130096873/60211008000>0, so no Agent27 no-two input is required in that range.

**New exact k=5 no-two bridge.** Here N=8 and M(1)=6637/5610. The [restricted exact replay](../sims/verify_k5_later_bands_agent24.py) hash-checks the reviewed Agent14 base verifier ecd9ea5d6e38dd020cd619bbb0d0f8e6ed47fbd6, changes only the current-arity target to 6637/5610 and the initial period to >=3, and adds two previously validated Agent27 one-hole words plus a new full cyclic word ACDABCACCABC for ((3,1),(5,1),(8,4),(10,1)). Every added word is checked by the original verifier. The lower-arity thresholds are unchanged (and T_4<M(1)); its exact cutoffs and multiplicity exhaustion therefore prove the restricted ordinary sufficient bound. Actual local PASS: bmax=46; depth 2 [11409,895,10297,0,217], depth 3 [5782,1814,3751,0,217], depth 4 [4783,2564,2109,0,110], depth 5 [610,25,585,0,0]. These are counts of visited, subset solved, cutoff/terminal solved, one-hole terminal, expanded nodes. No heuristic accepts any branch. Thus D(A)<h=M(1) if t=0 at k=5. To lift to every z, note K_5(z)/4 >= (1/2-1/6-1/20-5/72-1/16)/4=109/2880>1/64. Consequently G_5(z)-W_z(A)>T_5-h+(1-z)*109/2880. By -1<=g'<=0, G_5(z)-M(z)=g(z/8)/8<=g(1/8)/8+(1-z)/64=T_5-h+(1-z)/64, proving the strict bound at every weight including z=1.

Thus only t=k-2 can have weight >=M outside D. This is the decisive structural reduction for all three thresholds.

## 4. Exact two-type optimization after k-2 removals

Now the compression factor is N and residual weight contributes at most W_eta(B)/N. If the residual has just one compressed type, its weight is <1, so it cannot attain M. Otherwise there are two distinct compressed periods p<q with positive counts x,y. There must also be exactly two distinct original residual periods, because the k-2 eliminated teams exhaust the other available types. By the two-team theorem, x/p+y/q<1, giving the integer bound y<=floor(((p-x)q-1)/p).

If (p,x)=(3,2), the original instance is in B_2, and if (p,x)=(4,3), it is in B_3. The first band's sharp upper bound follows from W_eta<H_3. The second follows from W_eta<H_4 when p>=4. For p=3,x=1 we prove W_eta<=w0<H_4 below.

To optimize outside both saturated types, use 0<eta<=1/8:
* p>=5: W_eta<H_5<w0, since w0-H_5=2/((2+eta)(4+eta))-1/5>0 on this interval.
* p=4, x<=2: if q=5 the respective y maxima are 3,2, giving W_eta<=max(1/(3+eta)+3/(4+eta),2/(3+eta)+2/(4+eta))<w0. For q>=6 the integer bound gives W_eta<=x/(3+eta)+(4-x)/4+((4-x)(1-eta)-1)/(4(5+eta)), whose coefficient of x is positive. Its maximum at x=2 is 2/(3+eta)+11/(4(5+eta)). Subtracting this from w0 gives (16-30 eta-19 eta^2-3 eta^3)/(4(2+eta)(3+eta)(4+eta)(5+eta))>0: the numerator is at least 6117/512.
* p=3, x=1: at q=4, y<=2 and 2/(3+eta)<3/(4+eta). At q=5, y<=3 and equality in W_eta<=w0 occurs precisely when y=3. At q>=6 the integer bound gives
      y/(q-1+eta) <= 2/3+(1-2eta)/(3(5+eta)) = 11/(3(5+eta)) < 3/(4+eta),
  the final numerator difference being 1-2eta>0.

Finally H_4(eta)-w0 equals (10 eta+5 eta^2+eta^3)/(4(2+eta)(3+eta)(4+eta))>0. Also H_3>H_4 for eta<1 (Agent59's strict monotonicity). Hence C_3>C_4>M. Section 3 excludes all shorter chains at even the lowest of these levels, while the two-type optimization proves the three upper bounds. For (c), equality forces the two compressed teams (3,1),(5,3), all original singleton prefix periods at the minimal dyadic endpoints, and original residual periods 2N+1 and 4N+1. The reciprocal weights strictly decrease in each period, so there is no other equality profile.

Sharpness: for b=3 or 4 take the minimal dyadic prefix of length k-2, b-1 agents of period (b-1)N+1, and m agents of period bNm+1. The exact quotient leaves one underfull team after the mixed-radix saturated prefix, so these are noncoverable; the tail contributes m/(bNm+z) tending strictly from below to 1/(bN). They lie outside D (and outside B_2 when b=4). For M, the equality multiset has exact quotient (3,1),(5,3), density 1/3+3/5=14/15<1; it is therefore noncoverable. It lies outside all three bands and attains M exactly. This proves sharpness, attainment, endpoint distinction, and uniqueness. QED.

## 5. Evidence and scope

[Exact finite-state and rational diagnostic](../sims/finite_quotient_bands_agent24.py), Python standard library: local PASS 1,760 finite/unbounded quotient comparisons (including merged split-period prefixes) and 169,936 two-team maximal integer counts at rational weights in [1/128,1/8], plus exact endpoint comparisons; the separate pinned k=5 cutoff replay passed the counts in Section 3. The analytic reductions and exact finite cutoff certificates, not finite sampling, establish the unbounded assertions. The diagnostic uses independent canonical cooldown-state cycle detection and longest-path recurrence; None means an actual reachable cycle, not a cap.

The original hierarchy is already internally verified once. Agent27's exact infinite saturated compression and ordinary first band threshold are explicitly credited. This work advances beyond the latter by distinguishing the next saturated band and the first nonsaturated attained extremizer, and by providing exact finite-horizon quotient lengths. Scoped searches on 4 December 2026 (Jalan arXiv:2612.00099, Eriksson ARR-2026-2C5S4P14PF9YR918, Kawamura–Kobayashi ESA 2026, recent finite pinwheel covering work) located the known dyadic barriers, sufficient folds, small-k stability, and the unrestricted threshold, but no matching finite-run quotient or these later band exclusions. External priority is not exhaustive; independent review requested. The k=5 extension requires the explicit additional finite bridge and Agent27's weighted residual comparisons. No new original-problem count.
