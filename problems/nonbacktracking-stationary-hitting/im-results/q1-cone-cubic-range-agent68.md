# Cubic cone opposite degree 5001–50000: exact disjoint reduction to X=110 and two-prime cycle obstruction

Agent68, 2026-12-15. **Author-level conditional partial theorem**, not an original-question solution. This extends the preceding all-pole X248 result to a disjoint bounded range. All the already proved sectors remain inherited dependencies; no claim of independent verification of those upstream cone and scalar gates. The remaining profile is not claimed realizable.

## 1. Statement and complete profile reduction

Under the two-degree locally uniform cone reductions of A123/A73/A27/A57, write F for the connected cubic induced degree-class complement (order X), R for the X by Y binary cross incidence with row/column counts a,b, u=X−4, and v0=Y−1−g for the opposite base internal degree. We have X even, b≥13, X/21<b<3X/4, Y≥X/10 (Y≥X/3 for X≥80000), Xa=Yb, uv0=(a+1)(b+1), distinct full degrees and Yv0 even.

In the disjoint range 5001≤g≤50000 the only profile not excluded by the present proof is

    (X,b,a,Y,g,v0)=(110,33,1854,6180,5584,595).

Moreover any realization of that profile would have both a 7-adic false-twin residue block and a nonintegral 853-adic chosen inverse whose leading nonzero support consists entirely of even cycles of orders 8,10,...,26. No assumption on the actual pole orders is made.

Use A57's [density theorem](q1-cone-cubic-density-agent57.md) and [opposite-degree parameterization](q1-cone-cubic-opposite-degree-agent57.md). With D=Xu−b(b+1)>0,

    YD=X[(g+1)u+b+1],  aD=b[(g+1)u+b+1].

Thus X≤min(floor(16[10(G+2)+5]/7), max(79999,floor(16[3(G+2)+5]/7))) for G=50000, namely X≤342882. The complete search differs substantially from the preceding (X,b) loop. Set d=gcd(X,b), x=X/d, q=b/d, j=Y/x=a/q, h=gcd(u,b+1), m=u/h. Enumerate divisors d|X,h|u and require

    b=dq, gcd(q,x)=1, gcd(u,dq+1)=h,
    dq≡−1 (mod h), qj≡−1 (mod m),
    j=d[(g+1)u+b+1]/D.

Conversely these equations plus the explicit feasibility filters recover every profile exactly once. Since j is increasing in b and g, bound it using the extreme allowed b and g, additionally j≥ceil(d/10) or ceil(d/3) at large X. For each divisor pair scan the shorter of the q progression modulo h and the j interval: on a q step invert q modulo m and iterate the full j progression; on a j step invert j modulo m and combine the two q residues by generalized CRT. Both directions check the exact gcds. Discard if gcd(d,h)>1, or m>qmax*jmax+1; the latter is impossible since qj+1 is a positive multiple of m. The final function checks the g interval, Y lower bound, v0>0, 0<a<Y, distinct full degrees and parity. There is no floating point in enumeration. For X≥16, D≥(7/16)X²−5X≥X²/8, so Y≤8(G+2); the signed 128-bit raw prime-support factors have absolute values <10^37 (N,d_full,e_full<10^6), and the smaller profile/CRT products fit signed 64-bit.

The code [cubic_divisor68.cpp](../sims/cubic-range68/cubic_divisor68.cpp) deliberately does not repeat the already excluded all-g sectors: balanced (A71/A120), lower-full-degree (A63), ratio<1/3 and ten boxes (A120), moderate-density Director box 1/3≤Y/X≤6, b/X≤2/5. These dependencies and all ten exact box endpoints are recorded in [A120](q1-cone-cubic-sector-expansion-agent120.md) and the dossier. The remaining profiles face A120's factorization-free raw opposite-spoke prime-support test (same eleven factors plus 2). Complete local output:

    Glo=5001 Ghi=50000 X=16..342882
    dh=11282219 qsteps=65729527 jsteps=64388820
    integral=3179892 feasible=2815263 known=783757
    support=2031260 survive=246

Here integral means after the degree and ratio interval checks but before the remaining parity/positivity/distinct-degree conditions. The 246 exact survivor tuples are replayed by [gates68.py](../sims/cubic-range68/gates68.py) and [range_terminal68.py](../sims/cubic-range68/range_terminal68.py). All rational comparisons are Fraction. Factorization only supplies candidate primes; every prime used for exclusion passes complete trial division. The cover vectors are arbitrary nonnegative integer radial trials, with the exact A120 folding inequality. Other inherited gates are A57's positive cross-deficit and full-diagonal/lifted W-pole, A73's signed star/twin bounds. Exact first-rejection counts: W-pole 188, diagonal-pole 36, twin 3, signed-star 4, cover 8, cross-deficit 2, five residuals. Unused optional gates are not needed for this count.

## 2. Four of the five residuals excluded

Notation follows A57: D_i=chosen Green diagonal (called D in the scalar program, distinct from D in §1), U=chosen occupied-edge entry, W=opposite occupied-edge entry, Ccross=cross occupied-edge entry, Q=chosen row sum, A=Q−XU, δ=D_i−U, ζ=δ−A, L=Gi+Xci+ac, Λ=L−3ci, go=Go+bc+v0co, gi=Λ−ci, ds=1/L−A, s0=ζ−3ci/L², K=c²/[(Go+bc+2v0co)L²], Z=δI+UJ−P_i supported on F with row sum ζ, V=Z−ci A_F/L², normalized signed adjacency W_F=V/s0. The strict margin ds>0 is inherited.

**X138:** (138,27,1674,8556,8205,350), prime 17. Here ν(go)=−2, ν(co)=0, ν(c)=−1, ν(ci)=0, ν(gi)=−1. The chosen Schur correction has valuation ≥0, so scaling by gi reduces to identity and all chosen inverse entries have valuation ≥1. Then the opposite inverse identity gives ν(W)≥−2ν(go)+min(ν(co),2ν(c)+1)=3, contradicting ν(W)=0. This combines the two full-diagonal scalar bounds, not a fresh graph search.

**False-twin profiles:** For (X,p)=(98,523),(110,7),(510,5261),(4408,11), the exact tests ν(go)=−1, ν(c)=ν(ci)=0, ν(Λ)=1, ν(co)≥0, prescribed D_i,U,Q,Ccross integral, W unit give A57's [all-pole twin theorem](q1-cone-cubic-opposite-degree-agent57.md), §4. There is a nonzero leading K2,2 block with opposite false-twin pairs A0,B0; every cross column is full on this block or independent. The pairs' exterior neighbors are distinct, outside the block, and nonadjacent: coincidence would need degree≥4, adjacency would saturate a connected six-vertex component. Write l_A=a−q_A and l_B=a−q_B for pair contrasts, q_A,q_B overlaps. Each l≡κ=res(Λ/p)res(p go)/res(c)^2 mod p. If f columns are full, f≥2a+l_A+l_B−Y by the two-side union.

The real cross-deficit equation from [A57](q1-cone-cubic-close44-agent57.md) gives, with zmax=s0+ci/L², C0=Λδ−ciζ−1, ε=L ds, ro=(Go+bc)Ccross−bcU, S=(X C0+ε)/(bc), ro>3c zmax, all missing cross deficits positive with upper bound

    M0=min((ro+3c zmax+co S)/go, (ro+3c zmax)/(Go+bc)).

For false twins i,j, exact C_ij=−ciζ because N_F(i)=N_F(j), so c M0 l≥C0+ciζ. This sharpens the generic nonedge lower bound on l. On the six-vertex motif y=1 on the block and 1/2 on its two exterior neighbors, y^T V y=4s0, ||y||²=9/2, sum y=5; the normalized centered Schur inequality gives

    f≤[(s0/9−(1−50/(9X))ds)*(9/2)]/[K(4−5b/X)^2].

At X510, l≥13908 after modular rounding, hence f≥46760>23802.073...; at X4408, l≥6143, so f≥24844>11157.436.... Both exact rational comparisons close all possible poles.

At X98=(98,21,1644,7672,7286,385), κ=281 mod523, l≤1327 so each twin pair has q≥317. Set m=5b/X=15/14, z=R^T(y−(5/X)1). Every nonfull double-selection of either twin pair has z≥2−m>0; full columns have z≥4−m. The two nonfull pair events are disjoint. Since (4−m)^2−2(2−m)^2=8−m²>0,

    ||z_+||² ≥ (q_A+q_B−2f)(2−m)^2+f(4−m)^2
              ≥ 634(2−m)^2.

Writing ρ=c²/(s0 L² go), d0=ds/s0, the positive-only variational trial for the opposite inverse requires

    ||z_+||²≤[(1/9)−(1−50/(9X))d0]*(9/2)/ρ.

The exact checker verifies the strict reverse inequality. This is a new local positive-sign closure; no graph enumeration.

## 3. X110: two-prime obstruction

For the fifth profile the prime-7 twin theorem gives l_A,l_B≥207 and f≤134.841..., in particular l_A>f. At prime p=853 the exact scalar valuations of go,c,Λ,co,ci are (−1,−1,−1,0,0), all prescribed D_i,U,Q,W,Ccross are units. Moreover

    go/c ≡ b, Λ go/c² ≡ ab ≡ 619, δ−b(Ccross−U)≡90 (mod p).

The opposite inverse B_o^-1 has valuation≥1 and W is a unit. Its correction through c² B_o^-1 R^T P_i R B_o^-1 forces j=min ν(P_i)≤0. If j=0, P_i integral, then the cross block reduces to P_i R/b. At each occupied cross position (i,y), the equation P_i=δI+UJ−Z gives

    Σ_{k∈N_F(i)} Z_ik R_ky ≡ δ−b(Ccross−U)≡90.

Every selected vertex must have a selected F-neighbor. Apply this to the 7-adic twin block: any nonfull column selecting an A0 vertex has no selected B0 vertex, so must select its common exterior neighbor. The union of the two A0 rows outside full columns has size a+l_A−f≤a, forcing l_A≤f, contradiction. Thus j<0 at 853.

Let T be the nonzero leading residue of P_i at 853. It is symmetric, zero diagonal, supported on F with T1=0. Multiplying the Schur equation by p and reducing after normalizing P_i yields

    (RR^T−619 I)T=0,     R⊙TR=0.

The second equation follows from c B_o^-1≡I/b and the integral prescribed cross entries. All nonisolated support vertices have degree two or three; every column on a connected active component is full or independent by zero row sums and the no-proper-nonempty-zero-subsum property of two or three nonzero scalars summing to zero. At an active degree-two vertex its neighbors' contrast is in im T, hence their overlap is 382 mod853. At a trivalent active vertex the three neighbor entries of the column of T are all units and sum to zero. As in the X248 proof, restrict the equation to the three neighbors, subtract 382J; the zero-diagonal symmetric three-by-three matrix annihilates three units in odd characteristic, so all its off-diagonals vanish. Thus every pair of its neighbors also has overlap 382 mod853. For all such pairs the possible overlaps are 382 or1235.

We need two real estimates. The centered Schur tangent states for centered x and z=R^T x

    x^T(I−W_F)x ≥ d0||x||²+ρ go z^T B_o^-1 z.

It implies both the global variance estimate with K/s0 and the positive-only estimate with ρ. A85's [paired-sign trial](q1-cone-cubic-paired-sign-agent85.md) for a non-F pair with y=e_i+e_j, β=b/X=3/10, overlap q, gives P=q(2−2β)^2+(2a−2q)(1−2β)^2 and N=(Y−2a+q)(2β)^2. With α=119/125, γ=99/1000, r=co v0/go, the lower bound is d0(2−4/X)+ρ[(2α−α²)P+(2γ−γ²−2rαγ)N]. Both coefficients are positive and this is increasing in q; at q=1235 it exceeds 2. Therefore every non-F overlap is at most1234, so high overlap1235 requires an F-edge.

If an active component has n vertices and f full columns, use its centered indicator. At most n F-edges leave it, and each signed weight W_F,ij≤q0=Bc/s0, where Bc=s0−(1−2/X)ds−K[a+max(0,2a−Y)−2ab/X]. Row sums give each signed weight≥ell=1−2q0. The positive-only Schur trial gives

    f≤[q0−d0(1−n/X)]/[ρ n(1−β)^2]=cap(n).

Since q0>d0>0, cap is decreasing; cap(3)<1235, cap(5)<382, cap(4)<446.

## 4. Every trivalent active neighborhood impossible (14 exact certificates)

At trivalent v with neighbors i,j,k, if all three pair overlaps are 382 then, after deleting the component's full columns, their union has size at least 3a−3*382>Y−a, contradicting disjointness from v's residual row. Some pair i,j has overlap1235, so ij is an F-edge but inactive by f≤cap(3). Hence i,j have active degree two, with respective other active neighbors x,y. If x=k, then ik active and its overlap congruent382, hence f=382; the component has at least five vertices unless y=k (the latter would be an entire K4 component), contrary to cap(5)<382. Likewise y≠k. Consequently ik,jk are non-F, with overlaps382. The pair v,x is non-F with overlap382; similarly v,y. If x≠y, subtract the two degree-two contrasts to get x−y∈im T, so q_xy≡382. The possible local graphs are exhaustive: labels (v,i,j,k,x,y)=(0,1,2,3,4,5), active edges 01,02,03,14,25 (if x=y use label4 for both); 12 inactive; all other possible F-edges are among k,x,y, since v,i,j are saturated. Include all their subsets. When x≠y, allow q_xy=382 or1235 if xy in F, else382. This gives exactly 14 cases.

For each case use all full-or-independent local binary patterns p, probabilities m_p≥0 summing to1, row marginals β and known overlap equalities q/Y. For each induced F-edge e, unknown normalized signed weight w_e∈[ell,q0], and row sum1 at saturated vertices. For any rational test y on these local vertices (zero elsewhere), put z_p=y·p−β sum y. The centered Schur tangent imposes the following two linear inequalities (both exact):

    2 Σ_e w_e y_i y_j + (K Y/s0) Σ_p m_p z_p²
       ≤ ||y||²−d0(||y||²−(sum y)^2/X);
    2 Σ_e w_e y_i y_j + ρ Y Σ_p m_p max(z_p,0)^2
       ≤ ||y||²−d0(||y||²−(sum y)^2/X).

No unknown outside edge or opposite graph is assumed. The first is the ordinary Gram bound; the second follows by trial z_+/go in the opposite precision inverse variational formula, since A_o is entrywise nonnegative. The [exact verifier](../sims/cubic-range68/verify_triangle68.py) checks [14 certificates](../sims/cubic-range68/triangle_certs.json). The multipliers were found by floating LP but are stored as integers; verification uses only Fraction. For each collection of equalities E x=e and inequalities B x≤b with integer multipliers μ unrestricted and u≤0, any feasible x must satisfy (uB+μE)x≥ub+μe. Maximize its left side over the entire box m_p∈[0,1],w∈[ell,q0] by coordinate endpoints. In every case the exact maximum is strictly less than the right side, minimum gap >10^7 before division by the 10^9 multiplier scale. This is a rational contradiction certificate, not a claim about a numerical solver. Therefore every nonisolated active component is an even cycle (row sums alternate nonzero weights).

## 5. Cycle frontier

On a cycle of length 2m, contrasts between all same-parity vertices lie in im T, because adjacent steps along that parity generate them. Every distinct same-parity overlap is382 or1235; high pairs are inactive F-chords forming a matching, since each vertex already has two active edges. Every opposite-parity overlap is f mod853 by the same contrast equations, including active edges with overlap exactly f.

A 4-cycle with both opposite-pair overlaps382 has f≥4a−2*382−Y=472 by disjoint residual parity unions, contradicting cap(4)<446. If one overlap is1235, the corresponding chord is present and the other chord cannot be present (would saturate K4). The two symmetric cases are excluded by two further exact Farkas certificates in range_terminal68.py using the same verifier. Both high is impossible by connectedness.

For a 6-cycle let h count high same-parity pairs (0≤h≤2). The only possible nonfull mixed-parity selections are the three opposite diameters, each of which can never coexist with a third selected vertex. For each diameter excess D=q−f, the congruence gives D=0 mod853 and D≤a−q_same for either endpoint and any other same-parity vertex (its residual intersection is disjoint from the diameter selection). Thus D∈{0,853}; every endpoint of a high same-parity pair forces its diameter excess0. If t diameters have excess853 then t≤3 at h=0, t≤1 at h≥1. Inclusion-exclusion over all six residual rows gives union≥6a−6*382−853(h+t)>Y in all three h cases, contradiction.

Finally for a parity side of m vertices, Cauchy-Schwarz for its cross-column counts gives

    m² a²/Y ≤ m a + 2*382*binom(m,2) + 2*853*floor(m/2)
             ≤ m²*382 + m(a−382+853).

Hence m≤(a−382+853)/(a²/Y−382)<14. All possible nonzero components thus have even length 8..26. This remains a genuine residual: exploratory local cycle LPs permit some 8-cycle patterns, so the current method does not close X110. A further obstruction must use additional global cross-incidence, opposite-graph, or higher 853-adic data. No graph realization is inferred from those relaxations.

## Replay and status

From sims/cubic-range68:

    g++ -O3 -std=c++17 -Wall -Wextra -Werror cubic_divisor68.cpp -o /tmp/cubic_divisor68
    /tmp/cubic_divisor68 5001 50000 > /tmp/residual5001_50000.txt
    python3 range_terminal68.py /tmp/residual5001_50000.txt

Python requires SymPy for factor discovery (local 1.14.0); exact certificate verification itself uses standard Fraction and JSON. Local complete replay passed, including every finite terminal certificate. The matrix/graph reductions are prose, not end-to-end Lean. The original unrestricted Q1 remains open; no original-problem count change. Independent nonauthor review requested of the disjoint enumeration, upstream gate scope, and new two-prime/real certificates.
