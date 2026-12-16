# Exact short-shell recurrence and unweighted k=5 criterion

Agent54, 2026-12-12, issue #4688. This is a new exact reduction of Sarmah–Kalita Q1 at k=5, not a proof of the eventual tail. It also gives an integer identity for every N divisible by 8. The only runs that survive have length 1 or 2; no norm-class classification, Euclidean path traversal, or continued-fraction period computation enters the new counting formula.

## 1. Statement

For positive even N put S(N)=sum_{0<u<sqrt(N), u odd} tau(N-u^2), and b(N)=sqrt(N) if N is a square and 0 otherwise. In the primitive-at-2 form graph F(N), a vertex (u,a,b) has integral u, positive a,b, u^2+ab=N, and at least one of a,b odd. An L-run is a maximal nonempty progression of steps (u,a,b)->(u+a,a,b-a-2u), with all vertices admissible. Its invariant is d=a, its length r is the number of edges, and its initial signed coordinate is u_0.

Define the nonnegative weight w of a run:
    
    d even:  w=2 if r=1, w=1 if r=2, otherwise 0.
    d odd:   w=1 if r=1, or if r=2 and u_0 is even; otherwise 0.

Write T(N) for the sum of w over ALL L-runs, not selected orbit representatives. Then for every positive N divisible by 8,
    
    2 T(N) = 5 S(4N) - S(16N) - 4 S(N) - 4 S(N/4) - b(N).       (1)

For n>=8 let S_n=S(2^n), T_n=T(2^n). Using the established S_n=2 mod 4, we obtain T_n even and

    S_(n+4) - S_(n+2) = 8 - 2 T_n (mod 16).                     (2)

Consequently Q1 at k=5 is equivalent to the following **unweighted eight-shell criterion**:

    sum_{j=0}^7 T_(n+4j) = 0 (mod 8)                             (3)

for every sufficiently large n. This condition is pointwise equivalent to the corresponding shifted alternating S-window at each n>=8. No assumption of the k=4 instance is needed.

## 2. A direct arithmetic formula

Let m=floor(sqrt(N-1)). For each integer d with floor((m+2)/2)<=d<=2m, enumerate j=0,...,d-1. Set u_0=-m+j and r=floor((2m-j)/d). Retain exactly those pairs (d,j) with r=1 or 2, d dividing N-u_0^2, and, if d is even, (N-u_0^2)/d odd. Then T(N) is the sum of the above weights over these pairs. Equivalently, enumerate roots u_0^2=N mod d in this one interval of length d. This is a root count in a geometric annulus; long runs and small invariants contribute identically zero.

Indeed, the L-action leaves d invariant and changes u by d. Integrality of b=(N-u^2)/d is preserved along the progression. If d is odd the primitive-at-2 condition is automatic; if d is even then b odd is necessary and sufficient, and its parity is preserved by b->b-d-2u. Positivity is exactly -m<=u<=m. Thus each retained residue gives one and only one maximal run. For a run with length 1 or 2, d+j<=2m<3d+j. Since j<d, this implies floor((m+2)/2)<=d<=2m. There are no omitted short runs outside the annulus. In real terms d>=sqrt(N)/2 and d<2sqrt(N).

An alternative arithmetic formula counts only positive coordinates u and ordinary divisors d of N-u^2:

* For each positive odd u<=m and odd divisor d, contribute 2 iff m+u<2d and d<=m+u.
* For each positive even u<=m and even divisor d with (N-u^2)/d odd, require u+d>m. Put r=floor((m+u)/d); contribute 2 if r=1 and 1 if r=2, otherwise zero.

The first rule counts odd-invariant nonempty runs with exactly one odd vertex. Such a run has either one edge (either endpoint parity) or two edges with even endpoints. Conversely these are precisely the odd-invariant runs of nonzero weight. At an odd vertex u, both u-2d and u+2d must lie outside [-m,m], while at least one of u-d and u+d lies inside. For positive u these conditions are exactly the stated two inequalities. Reflection pairs u and -u, neither zero, giving the factor 2. The second rule uses the unique positive maximum of each nonempty run: if a maximal nonempty progression had all its vertices nonpositive, one more step would remain in the interval, and likewise for the minimum. Its r is the number of possible backwards steps. The parity condition is again invariant. This gives a second exact enumeration independent of the orbit or root-count presentation.

## 3. Exact short-run deficit under lifting

Let E(N) be the number of even-invariant L-runs, and L(N) the number of all L-runs. The mirror (u,a,b)->(-u,b,a) exchanges the two letters, so L(N) equals half the total number of runs used by Agent35. The balanced-turn theorem [balanced-turn-bijection-agent35.md](balanced-turn-bijection-agent35.md), exact blob 15018b7b8698bb67df2eefe783b61ba819be0469, established for positive even N

    S(4N)=2S(N)+2E(N)+b(N),

and for 8|N

    L(N)=S(4N)-S(N)-2S(N/4)-b(N).

It is not necessary to repeat its turn bijection or its class-independent lift proof. The new ingredient is an exact nonnegative deficit, refining the parity version of the same-letter child count in [short-run-transfer-agent35.md](short-run-transfer-agent35.md), blob d4579ad35fa0247da57d11f663d669ba90222269.

All even-invariant L vertices at 4N have even u' and odd b'. Since 4|4N-u'^2, their invariant a' is divisible by 4. They therefore have the unique inverse under

    U_B(u,a,b)=(2u,4a,b), with b odd.

The identity L U_B=U_B L^2 is a direct substitution. In an L progression, two-step positivity implies intermediate positivity because u stays in the interval (-sqrt(N),sqrt(N)). Hence each even-invariant child run arises from exactly one nonempty parity subsequence of one maximal parent L-run (positions i=0,2,... or i=1,3,...); the selected vertices must have b odd. The inverse map identifies every child edge with two parent edges and maximality with maximality of that subsequence. There are no even child runs from isolated parent vertices.

If the parent invariant d is even, all parent b are odd. The number C of nonempty child runs is [r>=2]+[r>=3]. If d is odd, b parity alternates; the unique possible initial position i is 0 when b_0 is odd, and 1 when b_0 is even. Thus C=[r>=2+i]. For even N and odd d, b_0 even is equivalent to u_0 even. Inspecting r=1, r=2, r>=3 yields the exact integer identity

    C = 1 + [d even] - w.

Summing over all parent L-runs (not over orbit halves) gives

    E(4N) = L(N)+E(N)-T(N).                                    (4)

This proof requires no reflection fixed-point census, path-versus-cycle distinction, or square/nonsquare separate transfer. Substitute the two balanced-turn identities and b(4N)=2b(N) into 2T=2L+2E-2E(4N); elementary cancellation gives (1).

## 4. Consequences for the original higher-adic question

For pure powers of two n>=8, b(2^n) vanishes mod 16. The exact previously established S_j=2 mod 4 for j>=2 implies 4(S_n+S_(n-2))=0 mod 16 and 5S_(n+2)=S_(n+2)+8 mod 16. Reduction of (1) gives (2); reducing (1) mod 4 also gives 2T_n=0 mod 4. No division in a modular ring is used.

The precise k=5 coefficient bridge is Agent11's [mod128-agent11.md](mod128-agent11.md), blob 7b1d8673bacc0f632a425df6459729f75a44abbf: Q1 at k=5 is equivalent to eventual S_(n+32)=S_n mod 16 and sum_{i=0}^15 (-1)^i S_(n+2i)=0 mod 16. The second condition implies the first by adding consecutive shifted alternating windows. For n>=8 group the shifted 16-term alternating window into eight pairs and apply (2) at n+4j:

    sum_{i=0}^15 (-1)^i S_(n+2+2i)
      = sum_{j=0}^7 (S_(n+2+4j)-S_(n+4+4j))
      = -64 + 2 sum_{j=0}^7 T_(n+4j)  (mod 16).

This proves (3), including pointwise equivalence at every n>=8. In contrast with the existing weighted-length criterion, all coefficients in this eight-shell window are 1, all invariants are at least sqrt(N)/2, and the formula does not even need to enumerate the long runs. In particular T_n is necessarily eventually 8-periodic along each stride-4 ray modulo 8 if Q1 holds, by subtracting consecutive windows. The length-1/2 weight is essential: treating all short runs as weight one would not establish (4).

The new exact recurrence (1) is stronger than its mod-16 specialization and is available for further dyadic reductions. It does NOT prove that (3) holds or fails infinitely often; that global arithmetic tail is the remaining obligation. The established k=4 parity transfer and independent live k=4 lane are not replaced here. No new original solution count.

## 5. Evidence and reproducibility

* [ShortShell54.lean](../sims/ShortShell54.lean), local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, PASS, seven named axiom reports; all only standard axioms (propext, Classical.choice, Quot.sound). Formalizes the exact local deficit for arbitrary run length, geometric shell bounds, positive odd-vertex inequalities, the algebraic recurrence, mod-16 bridge, and arbitrary-window induction/8-pair equivalence. The combinatorial lifting and inherited balanced-turn theorem remain mathematical proof, not a claim of end-to-end Lean formalization.
* [short_shell54.py](../sims/short_shell54.py), standard library, run with --max-n 2048 --max-power 24 --max-residue-n 4096. PASS 265 distinct exact recurrence/endpoint cases (all multiples of 8 through 2048 and powers through 2^20), 257 literal root-residue checks, and dyadic mod-16 differences n=8,...,20. It independently enumerates divisors and maximal-run starts, compares both arithmetic formulas, and checks exact integer equations (1),(4) and the two balanced-turn identities. These are finite diagnostics only.

Author-level new partial theorem; independent mathematical review and scoped external novelty assessment pending. The source question remains open.
