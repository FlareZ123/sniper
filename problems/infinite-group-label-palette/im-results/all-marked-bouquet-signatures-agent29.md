# All-order linear classification of arbitrary marked hub-mixed bouquets

Agent 29, 2026-12-08. Author-level companion to [exact marked cycles and near-fully-marked bouquets](exact-marked-bouquets-agent29.md); no new original-problem count. The preceding four-type classification is now extended to **every** arbitrary interior mark pattern, without restrictions on lengths or multiplicities. We use its elementary arithmetic lemma (only N=3,15 exceptions) and develop a new finite-signature reduction. We also give exact algorithms for hub-unmarked cycles, including a linear-time special case with forced equal ports.

## 1. Six local signature atoms

The bouquet has m cycles sharing one hub; primitive means gcd 1 of all three adjacent count differences. First require every hub incidence marked (two distinct port colors). Normalize the ordered ports to 0,1. Let d_1,...,d_L, L=n-1, be consecutive color differences mod3 along the cycle's interior vertices. A marked vertex prohibits d=0; primitivity between degree-two vertices is exactly d_i+d_(i+1) nonzero. The terminal sum must be 1 mod3. The 27-state scan from the preceding proof computes exactly the possible first/last steps (d_1,d_L).

Write p=(p_0,p_1,p_2) for the hub count profile; G_i means gcd(p_i,p_j-1,p_k-1)=1 and H_i means gcd(p_i-2,p_j,p_k)=1, where i,j,k are distinct. These are precisely compatibility with a mixed neighbor omitting i and a monochrome neighbor i, respectively.

Collapse the nine possible ordered first/last step pairs into six atoms. Their meaning is the following exact criterion for a cycle omitting color i at the hub (ports j,k); both port orientations are allowed, as permuting the actual port colors preserves the prescribed vertex marks:

| Atom | Normalized pair(s) | Test |
| --- | --- | --- |
| A | (2,2) | G_j and G_k |
| B | (1,1) | G_i |
| C | (0,2),(2,0) | (G_j and H_j) or (G_k and H_k) |
| D | (0,0) | H_j and H_k |
| E | (1,2),(2,1) | G_i and (G_j or G_k) |
| F | (0,1),(1,0) | G_i and (H_j or H_k) |

For example (0,1) gives a monochrome port-0 neighbor and a mixed neighbor omitting the nonport color 2, yielding F. The other five rows follow directly from the first/last two edge colors. A signature is the set of its attainable atoms; an empty signature makes the hub-mixed instance impossible.

We need only two universal structural facts, not an enumerated list of realizable signatures.

**Lemma 1.** Every nonempty signature contains A, B or C. If it contains D and is a subset of {A,D}, a contradiction results.

Proof. If n=0 mod3, choose all nonzero steps with the same sign: L=2 mod3 and normalizing the total gives A. If n=2 mod3, the same gives B. If n=1 mod3, L=0 mod3, so at least one free interior step is necessary. A free step not at either end permits precisely one zero there, all remaining steps equal-sign, yielding A. If only an end is free, that zero and all others equal-sign yield C. If neither is free and no interior step is free, the signature is empty. This proves the first assertion. Now suppose D occurs and no atom outside {A,D} occurs. Both endpoints must be free. The n=2 case already has B, and n=1 already has C because one endpoint zero alone works. In the n=0 case use just one endpoint zero, all other steps equal: the total of the L-1=1 mod3 nonzero steps is 1, giving F. All cases contradict the assumption.

In particular, if a signature has none of A,B,E, it contains C and must have a monochromatic neighbor in every realization; conversely A,B,E certify two mixed neighbors. Call a cycle *forced mono* if its signature has none of A,B,E.

## 2. Three effective classes and exact formula

Partition the nonempty signatures into:

- class I: signature exactly {A}, with multiplicity a;
- class II: signature disjoint from {A,C,D}, with multiplicity b;
- class III: all others, with multiplicity f=m-a-b.

Class II contains B by Lemma 1. All forced-mono signatures lie in class III. Let t be the number of forced-mono cycles (only its positivity matters).

**Theorem 1.** For m=1, use the bare-cycle criterion of the preceding proof. For m>=2, the arbitrary hub-mixed bouquet is feasible exactly as follows. An empty signature is impossible. Otherwise it is always feasible if t=0, m is odd, or a=0. In the remaining case (m even, a>0, t>0), the only impossible cases are

    (b,f)=(0,1);
    or z in {4,16}, m=1 mod(z-1), and
         (b,f) in {(z-1,1),(z,1),(z-1,2)}.

Thus a single constant-state scan per cycle, three multiplicities and one Boolean determine feasibility. A witness can be constructed in O(N) arithmetic operations (including gcd on O(log N)-bit integers) with N the sum of cycle lengths. In particular this removes the quadratic profile enumeration of the preceding general algorithm.

### 2.1 Structural reduction

If t=0, every cycle permits two mixed neighbors (A, B or E). For m>=2 choose an all-even profile p=(m,m-2,2) if m is even, or (m-1,m-1,2) if m is odd. All G_i hold. Every such atom permits every omission. Assign omissions with capacities m-p_i, and recover the independent path witnesses.

If t>0, primitivity at a forced monochrome neighbor excludes an all-even p. Since p sums to 2m, it has two odd coordinates x,y and one even coordinate z. G_z is false. Write G_x,G_y for the tests of the two odd colors (and similarly H_x,H_y). Class I must omit the even color, requiring both G_x,G_y. Class II must omit an odd color (all B,E,F require G of the omitted color); class III can do either only if its tests allow it. Exactly z cycles use the even port, so necessarily

    b <= z <= b+f, z even, 0 <= z <= m.

Here f>=1, and m even requires z>=2 because each odd count is <=m-1.

If both G_x,G_y and both H_x,H_y hold, every class I cycle may omit z, every class II may omit either odd color, and every class III may omit either z or either odd color. To check the last statement without a finite census, distinguish:

- A or C in the signature: even omission is possible. C alone also permits either odd omission; if A occurs without C, class III and Lemma 1 ensure B,E or F occurs, each permitting either odd omission under these four good tests.
- Neither A nor C: class III then has D, and Lemma 1 gives B. D permits even omission, B permits both odd omissions.

Hence assign z-b of the f flexible cycles to odd omissions, others to even omissions. Odd capacities sum to z, and the b rigid-odd cycles fill the remaining slots.

### 2.2 One-good-H refinement

Suppose both G_x,G_y hold but only H_x is guaranteed. In class III, all cycles with A or C allow even omission; those without A,C necessarily contain B,D and may need odd omission instead. Call the latter *D-dependent*. Every D-dependent cycle allows either odd omission via B. No forced-mono cycle is D-dependent, since a forced-mono signature contains C. Every other class III cycle has at least one possible odd omission: C permits omission y (use H_x,G_x), and if it has A but no C then some B,E,F occurs (B,E permit both odds, F permits y using H_x). In particular all these flexible cycles permit omission y. If z-b<=1, capacity m-p_y>=1 when z-b=1, and the number of D-dependent cycles is <=z-b, the assignment is possible: give the D-dependent cycle (if any) the single flexible odd slot, or choose any flexible cycle if one slot is required; all other flex cycles omit z. Class II fills remaining odd slots via B. If z-b=0 no positive odd capacity is needed.

### 2.3 Arithmetic completion

Call even z ideal if m-z/2 is odd. If [b,b+f] contains an ideal z, use the equal odd pair p_x=p_y=m-z/2. All four G,H tests hold as in the preceding proof and the assignment above works. If no ideal z exists, f<=2 and the interval has a unique even z. Moreover z-b<=1. If f=2, both endpoints must be odd (otherwise two adjacent even integers include an ideal one), so z-b=1. Because t>0, at most f-1 cycles can be D-dependent. Consequently the D-dependent count is <=z-b in every no-ideal case.

For odd m, the nonideal z is 2 mod4 and >=2. Choose p_x=m-z+2,p_y=m-2. The gcd identities of the previous proof with s=2 show G_x,G_y,H_x; omission-y capacity is 2. Thus the one-good-H refinement proves all odd m feasible.

For even m, nonideal z is 0 mod4. The z=0 interval occurs only for (b,f)=(0,1); the two odd counts cannot sum to 2m, so impossible. For z>=4, all possible odd pairs are p_x=m-z+s,p_y=m-s for odd 1<=s<=z-1. Set N=z-1, g=gcd(m-1,N), h the odd part of gcd(m-1,z). The exact gcd identities give both G iff gcd(g,s)=gcd(g,s-1)=1, and at least one H iff gcd(h,s-1)=1 or gcd(h,s+1)=1. The previous all-order arithmetic lemma yields such s except (N,g)=(3,3),(15,15); interchange the odd colors if H_y rather than H_x holds. Both odd omission capacities are positive, so the one-good-H refinement applies. If a>0, the exceptional arithmetic cases are impossible because both G tests are mandatory. The possible no-ideal intervals at even z are exactly the three listed (b,f) pairs.

If a=0, an even-m no-ideal interval must have f=1,b=m-1,z=m: f>=3 contains an ideal z, and f=2 has two even endpoints including an ideal. The z=0 exception is impossible since m>=2. Only m=4 or 16 remain when the arithmetic lemma fails. Choose p=(m,m-1,1), and let u be the count-1 odd color. G_u,H_u hold. All b rigid-odd cycles have B, so give each omission u. The single flexible cycle is forced mono and contains C, so make it use u and the even color, omitting the other odd color. This realizes p. The full classification is proved.

For construction, scan once for signatures and store path backtracking states. If ideal choose z directly. If nonideal and the arithmetic lemma guarantees s, scan all admissible s (<=m) for the four gcd tests, avoiding any factoring requirement. Assign slots as above. The scan, assignment and backtracking require O(N) bounded-integer arithmetic operations.

## 3. Mixed bouquets with forced equal-port cycles

The next class permits u additional cycles of length 1 mod3 whose hub incidence is unmarked and all interior vertices marked. Such a cycle has only equal ports, because its interior steps are all nonzero and of constant sign, with length divisible by 3. Its two neighbor profiles are mixed omitting the two colors other than its port color. Thus a forced equal cycle using color i twice is compatible exactly when G_j and G_k hold. All other k=m-u cycles have the arbitrary hub-mixed signatures from Sections 1–2. Assume u>=1; empty mixed signatures are still impossible.

**Theorem 2.** This enlarged family has an exact O(N) constructive decision algorithm.

If k=0, color all equal ports with the same color and use p=(2m,0,0), for which all G_i hold. If k=1, two hub counts are odd because equal ports contribute even counts and the single mixed cycle has distinct ports. Every equal cycle must then use the even color, as G_z is false and it needs both other G tests. The only possible hub profile up to permutation is (1,1,2u), and all four odd G,H tests hold. The mixed cycle must omit the even color, which is possible iff its signature meets {A,C,D}; B,E,F cannot omit it. This is exact.

If k>=2 and no mixed cycle is forced mono, take the all-even mixed profile from Section 2.1 with k in place of m and add 2u to its first coordinate. Its third coordinate is 2, so all G_i still hold. Put all equal ports in the first color and assign mixed omissions as before.

If k>=2 and some mixed cycle is forced mono, there are two odd hub counts and one even count z. All u equal cycles must use the even color; both G_x,G_y are necessary. Let q=z-2u, the even port count contributed by the mixed cycles. For the a,b,f counts of the k mixed cycles, the necessary interval is b<=q<=b+f. If it contains even q with k-q/2 odd, take equal odd counts p_x=p_y=k-q/2, z=2u+q; all four odd tests hold. Mixed omission capacities are k-p_x,k-p_y,k-q and the Section 2.1 construction applies unchanged. Otherwise f<=2 and there is exactly one even q in the interval. Enumerate p_x odd with 1<=p_x<=k, p_y=2k-q-p_x odd and in [1,k]; z=2u+q fixed. For each profile check both G_x,G_y, then exact omission lists from all six atoms and eight capacitated Hall inequalities with capacities k-p_x,k-p_y,k-q. This is exhaustive: every actual coloring has exactly one such profile and matching. Aggregate the finitely many signatures; each candidate then costs a fixed number of arithmetic operations. At most k candidates occur, so the whole algorithm, including witness recovery, is linear in N. No claim that the earlier moduli 4,16 remain the only arithmetic exceptions with u>0.

## 4. General bare bouquets with arbitrary hub marks: exact quadratic algorithm

For completeness, drop all restrictions on which hub incidences are marked. Each cycle admits either distinct ports (previous signature) or equal ports when its hub is unmarked. Compute the equal-port signature by the same 27-state scan but with terminal color 0, starting color 0. For a proposed hub profile p, directly test both neighbor count differences after permuting the equal port to any of three colors. This gives exactly the allowable port-count vectors among six types:

    loops 2e_0,2e_1,2e_2; mixed pairs e_1+e_2,e_0+e_2,e_0+e_1.

Here e_i denotes the i-th standard unit vector. A marked hub cycle simply excludes loops. Enumerate p_i>=0 with sum 2m, at most O(m^2) candidates. For fixed p let L_i be the number of loops of color i, let L=L_0+L_1+L_2, and X_i the number of mixed pairs omitting i. Then necessarily and sufficiently for the degree counts

    X_i = m-L-p_i+2L_i.

Require integer L_i>=0 and X_i>=0. Every cycle has an allowed list S among the six port types, determined exactly by its signatures and p. A choice realizing those counts exists iff for each of the 64 subsets T of port types, the number of cycles whose entire allowed list lies in T is <= the sum of the corresponding L_i,X_i capacities. This is ordinary capacitated Hall, with total capacity m. Thus for each p it remains to decide a system of integer linear inequalities in only three variables L_0,L_1,L_2. The coefficient matrix belongs to a fixed finite collection independent of m,p,N, because the types and 64 subsets are fixed.

A self-contained bounded-dimension elimination yields a constant number of bounded-integer arithmetic operations per p (possibly a very large absolute constant). For an integer system with fixed dimension and bounded integer coefficients, eliminate its final variable x. Partition each other variable y_i by its residue r_i mod M, where M is the least common multiple of the nonzero absolute coefficients of x (take M=1 if none). Substitute y_i=M z_i+r_i. Every inequality involving x now gives an integral affine upper or lower bound for x in z, using a floor or ceiling of the constant term only, since M divides the relevant coefficient. Feasibility in x is equivalent to each lower bound <= each upper bound, plus all inequalities not involving x. If one side is absent there is no pairwise bound to add. The result is a system in one fewer integer variable with coefficients bounded solely in terms of the former fixed bounds. Repeat for the three variables; at dimension zero evaluate the constants. The finite residue branching and coefficient growth depend only on the original fixed matrix, not on the input magnitudes. Back substitute to obtain a witness (choose an integral endpoint, or any integer if both bounds absent). Intermediate integers have O(log N) bits with absolute constants. This proves the claimed exact O(N+m^2) arithmetic bound: compute and aggregate the constant-size signatures first, evaluate all lists/Hall bounds for each p, and after success expand a matching to the original cycles and recover their path witnesses in O(N). This algorithm is theoretical; a direct enumeration of loop counts is simpler for small instances.

## 5. Diagnostics and status

[all_bouquet_signatures29.py](../sims/all_bouquet_signatures29.py) independently generates reachable exact path-state sets for lengths through 21, obtaining 29 nonempty signatures. It checks Lemma 1 on those signatures and compares the new closed formula against the previous exhaustive hub-profile and Hall test for all 40,890 multisets of 2–4 cycles over the 29 signatures, and 3,200 seeded larger cases (m up to 76). All passed locally. The proof uses the analytic Lemma 1, not the finite signature census or any stabilization assumption. Sections 3–4 are analytic algorithms; no claim of separate complete formalization. Independent review and external priority remain open. No original count increment.
