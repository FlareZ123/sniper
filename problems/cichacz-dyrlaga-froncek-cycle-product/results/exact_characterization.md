# Exact corrected characterization of abelian-group distance magic on two cycles

Agent 44, 2026-12-11. Author proof; independent review and literature priority pending. This strengthens the original Conjecture 4.1 disproof in [period_obstruction.md](period_obstruction.md), not a second count for the same problem.

**Theorem.** Let m,n≥3 with mn even, Γ a finite abelian group of order mn and exponent r, d=gcd(m,n), L=lcm(m,n), and f(t)=t/gcd(t,4). The Cartesian product C_m □ C_n has a bijective Γ-distance-magic labeling **if and only if L divides 2r f(d)**.

Necessity is proved in the companion manuscript. For completeness, if a(i,j) is any magic labeling with weight μ, write u(i,j)=a(i,j)+a(i+1,j+1), with indices on the torus. The magic equation gives u(i,j)+u(i−1,j+1)=μ, so u is invariant under shifts (−2t,2t). Along the diagonal U_t=u(t,t), both 2f(m) and 2f(n) are periods because m|4f(m) and n|4f(n); hence their gcd P=2f(d) is an even period (the gcd identity follows prime by prime). If X_t=a(t,t), then X_{t+P}−X_t=∑_{i=0}^{P−1}(−1)^{i+1}U_{t+i}. The right side is P-periodic, so X_{t+rP}=X_t. Injectivity forces L|rP.

We now prove sufficiency constructively.

## Coordinates and recurrence

Let α=m/d, β=n/d, q=αβ, e=gcd(d,2), k=d/e. Thus L=dq is even. By CRT take s modulo L with s=0 mod m and s=d mod n. It is divisible by d; s/d=0 mod α and s/d=1 mod β. Define diagonal parametrizations D^j_t=(t mod m,t+j mod n), t mod L, j any integer. The j residues modulo d give disjoint full diagonals partitioning the graph, and D^{j+d}_t=D^j_{t+s}.

Write X_j(t)=a(D^j_t) and U_j(t)=X_j(t)+X_j(t+1). The neighborhood of D^{j+1}_t consists precisely of D^j_t,D^j_{t+1},D^{j+2}_{t−1},D^{j+2}_t; the four vertices are distinct as m,n≥3. Consequently magic weight μ is equivalent to

    U_{j+2}(t)=μ−U_j(t+1)                             (1)

for all j,t. The consistency rule is X_{j+d}(t)=X_j(t+s) (likewise U).

The index shift +2 has e orbits on j mod d, each length k, represented by c=0,...,e−1. Set

    h=(2/e)s−k=k(2s/d−1).

The integer 2s/d−1 is odd and coprime to α and β, by the congruences above. As L=k e q, gcd(h,L)=k. Therefore the cyclic shift h on t mod L has k orbits, each of size L/k, and h has parity k. This calculation includes α=1 or β=1.

## Subgroups and paired cosets

Let R=L/(2f(d)). If k is even (exactly d=0 mod 4), then 2f(d)=k and R=L/k. If k is odd, 2f(d)=2k and R=L/(2k). In both cases R is a positive integer dividing L/2 (in the first case k is even; in the second L is even and k odd). The hypothesis says R|r.

A finite abelian group contains an element h0 of order R, by its elementary-divisor decomposition, and H=⟨h0⟩ has size R. There is a subgroup J containing H of order L/2: in the finite abelian quotient Γ/H take a subgroup of order (L/2)/R, which divides its order, and take its preimage. Existence of a subgroup of every divisor order follows immediately by distributing each prime exponent among the cyclic primary factors.

The quotient Q=Γ/J has even order 2d. Its doubling map is not surjective (a finite abelian group of even order has an involution), so choose b∈Γ whose class is outside 2Q. The involution y↦b−y on Q has no fixed points. Partition Q into its d unordered complementary pairs, choose one pair for each diagonal indexed by actual j=c+2ℓ, 0≤c<e, 0≤ℓ<k, and choose a lift a_j∈Γ of one member. The goal is that the even t on each such diagonal enumerate a_j+J and the odd t enumerate b−a_j+J, each exactly once. These pairs of cosets partition Γ, so this guarantees bijectivity.

## Base sequence on each representative diagonal c

Here parity of t modulo L is well-defined since L is even. Fix c, put a=a_c.

**Case k even.** The h-orbits preserve parity and there are k/2 orbits of each parity, each of length R. There are exactly k/2 cosets of H in J. Assign these cosets bijectively to the even orbits, and independently to the odd orbits. For an orbit with representative t0 and assigned coset representative z∈J, set, for u mod R,

    X_c(t0+u h) = a+z+u h0         if t0 is even,
    X_c(t0+u h) = b−a+z−u h0       if t0 is odd.

These assignments are well-defined since h0 has order R; each parity enumerates its desired coset exactly once. Also X_c(t+h)=X_c(t)+(−1)^t h0, so U_c(t+h)=U_c(t). Choose μ=2b.

**Case k odd.** Every h-orbit alternates parity and has length 2R. There are k orbits and exactly k cosets of H in J. Choose an even representative t0 in each orbit and assign a distinct H-coset representative z∈J to each. For u mod R set

    X_c(t0+2u h)     = a+z+u h0,
    X_c(t0+(2u+1)h) = b−a−z−u h0.

Again both parity classes enumerate their desired cosets exactly once (negation permutes H-cosets in J). The shift h sends X_c(t) to b−X_c(t) for even t and to b+h0−X_c(t) for odd t, including wraparound since R h0=0. Thus U_c(t+h)=2b+h0−U_c(t). Choose μ=2b+h0.

The chosen μ is independent of c and satisfies μ=2b mod J in both cases. If T_ℓ=0 for even ℓ and μ for odd ℓ, the base identity becomes

    U_c(t+h)=(−1)^k U_c(t)+T_k.                       (2)

## Propagation, wraparound and bijectivity

For each c and ℓ=0,...,k−1, set j=c+2ℓ, using the actual integer j even if j≥d. These integers represent all d residue classes modulo d, each exactly once. Define

    X_j(t)=(−1)^ℓ X_c(t+ℓ)+Y_j(t),

where Y_j(t)=z_j for even t and Y_j(t)=T_ℓ−z_j for odd t. Choose the group element z_j so the even t labels fill a_j+J (a translation of the appropriate base coset always does this); for ℓ=0 choose z_c=0. The sign and shift preserve bijectivity within each parity. The sum of the two resulting coset classes is (−1)^ℓ b+T_ℓ=b mod J. Hence the odd t labels fill b−a_j+J, as required. The labels on the d chosen diagonals define a bijection of vertices with Γ. Extend to all j by the consistency rule above.

Since Y_j(t)+Y_j(t+1)=T_ℓ, we have

    U_j(t)=(−1)^ℓ U_c(t+ℓ)+T_ℓ.                     (3)

For consecutive indices in the orbit, (3) and T_{ℓ+1}=μ−T_ℓ give (1). At the final step the next actual index is c+2k=c+(2/e)d, so consistency and (2) give

    U_{c+2k}(t)
      = U_c(t+(2/e)s)
      = U_c(t+k+h)
      = (−1)^k U_c(t+k)+T_k
      = μ−U_{c+2(k−1)}(t+1).

Thus (1) holds at the wraparound as well, and extending by diagonal consistency proves it for every j. Every vertex therefore has weight μ. This proves sufficiency and the theorem.

The proof works without assuming either cycle length is divisible by 4, covers k=1 and R=1, and permits arbitrary abelian Γ of the correct even order. The original paper's inequality is not equivalent to this divisibility. For instance (m,n)=(6,8), Γ=C2^4×C3, gives the original condition at equality but violates the corrected criterion. This proves the exact replacement classification for the entire even-order scope of Conjecture 4.1, not merely a counterexample.

## Executable check

[construct.py](construct.py) implements the proof using explicit tuples for arbitrary products of cyclic groups, exact integer arithmetic, and actual subgroups. The self-test enumerates all abelian isomorphism types for 3≤m≤n≤16 with mn even, constructs and verifies every positive case, and counts the rejected cases. Result: 248 constructions, split by d mod 4 as {0:93,1:69,2:63,3:23}; 63 negative cases. Every constructed map is checked for bijectivity and all vertex weights. This is supplementary testing, not the proof. The negative cases are excluded by necessity, not by unsuccessful search.
