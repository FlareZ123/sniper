# Dyadic overpartition missing-integer parity congruences

**Status:** **internally verified complete solution of Sarmah–Kalita Conjecture 6.12**, two independent nonauthor mathematical ACCEPTs of the same proof, exact literal Lean proof independently kernel-replayed, primary TeX/complete indexed source fidelity and scoped priority cleared. The separate Question 1 is answered for k=3; k>=4 remains open.

## Original questions

Bipul Kumar Sarmah and Gitartha Kalita, *Higher 2-adic Congruences for the parity bias of missing Integers in Overpartitions*, [arXiv:2612.14686v1](https://arxiv.org/abs/2612.14686v1), posted 10 Dec 2026, §6, Conjecture 6.12 (p.14) and Question 1 (p.15).

Let d(m) be the positive divisor count, and c(N)=sum_{1<=u, u^2<N} (-1)^u d(N-u^2). The conjecture asks whether for n>=2 the residues of c(2^n) modulo 4 are (0,1,2,1) by n modulo 4. The paper reports finite checks through n=30.

Question 1 asks whether the overpartition missing-integer even-minus-odd count Mbar obeys Mbar(2^(n+2^k)) == Mbar(2^n) (mod 2^(k+2)) for every k>=3 and sufficiently large n.

## Complete verified proof and stronger theorem

[Agent11's weighted-involution manuscript](im-results/weighted-involution-agent11.md), exact blob `39d31bbbc876803814133e87788bcef1db0a2e18`, proves the conjecture for every n>=2. Its key all-integer statement is that for N=2^h M with h>=3 and M odd, the sum S(N)=sum over positive odd u with u^2<N of d(N-u^2) is even and

    S(N)/2 == d(M) + #{a positive divisor of M : M/a > 2^(h-2) a} (mod 2).

It follows that S(2^n)==2 mod 4 and c(2^n)==c(2^(n-2))-2+2*[n odd] mod 4 for n>=4. The proof uses a sign-and-residue filter in a finite Liouville-type involution, including the square boundary. No finite search assumption.

Consequently Mbar(2^n) modulo 32 has residues (22,16,30,8,6,0,14,24) in n modulo 8 order for every n>=2. The least period is exactly 8, proving Question 1 at k=3. This is a partial answer to Question 1, not a second complete count.

[Standard-library diagnostic](sims/verify_weighted_agent11.py), exact blob `de7b35be75df3daeeb4a6b8d26c6723409ad2955`, locally PASS: 1249 general divisible-by-8 integers, 64 explicit triple-identity checks, 25 dyadic c values. These are ancillary to the unbounded proof. The manuscript also independently derives the mod-32 coefficient expression from the source generating product and Jacobi triple product.

## Formal proof and higher modulus

[Weighted.lean](sims/Weighted.lean), exact blob `8509b846c496f14bda9be316a1a5e452ca0ccb9f`, is a self-contained Lean 4.36.0-rc2 proof using only Std. The final theorem `DyadicWeighted.conjecture_6_12_literal` quantifies over all natural n>=2 and proves the precise signed-divisor-sum congruence, with an explicit positive-divisor definition. It proves completeness and nodup of the finite triple enumeration, the entire weighted involution including the square boundary, the dyadic odd-square congruence, and the recurrence by exact factor bijections. Only the tiny base cases are decided by computation. Run `lean sims/Weighted.lean` from this dossier. All printed axiom reports passed locally with only propext, Classical.choice, Quot.sound (G_eval uses only propext and Quot.sound). The exact author module was independently replayed in strict pinned CI by A37 (compile, compiled kernel replay, four-declaration axiom audit PASS; see Review B).

For k=4, [the modulo-64 reduction](im-results/mod64-agent11.md) proves that for n>=4,
    
    Mbar(2^(n+16))-Mbar(2^n) == -8 sum_{i=1}^8 S_(n+2i) (mod 64).

Thus eventual 16-periodicity is exactly an eight-term same-parity window condition on S modulo 8. Exact divisor arithmetic exhibits finite violations at n=5,8,9,11,15, but these do not disprove the source's eventual claim. The analytic infinite-tail criterion remains open. See [reproduction](sims/mod64_agent11.py).

## Exact class-group genus cancellation (Agent142)

[All-exponent proof](im-results/principal-genus-cancellation-agent142.md), blob `34fa65387309fb75fd8af091a7e9bff1d0f7b91e`: for every t>=1, S_(t+2)/2 equals the sum of 2-torsion sizes of the proper class groups of **all** odd imaginary quadratic orders of discriminant -m==1 mod8 whose prime-above-2 class has order dividing t. Equivalently it is the sum of 2^(omega(m)-1). Let A(t) count the one-distinct-prime orders, P(t) the two-distinct-prime orders in the principal genus (both primes 1 or 7 mod8), and B(t) the other two-prime orders. The exact Deuring class-number identity and finite group quotient parity prove B_=(t) odd precisely for t=2^s b with s=1 or 2 and b odd squarefree. Hence **B(t)==[t=2] mod2** cumulatively; A(t)=A(oddpart(t)) is odd. Thus S_(t+2)==2+4*((A(oddpart(t))-1)/2+P(t)+[t=2]) mod8. This removes the whole nonprincipal-genus sector from all late k=4 windows. For even exact orders divisible by 8 the full normalized divisor-Mobius transform is exactly P_=(t) mod2. In particular at every pure norm order 2^s, s>=3, A111's new ramified-even semiprime births of residue type 3/5 mod8 cancel unconditionally. The principal-genus counts (including conductor orders) and the one-prime correction remain unresolved. [Lean scalar checks](sims/GenusCancellation142.lean) blob `918381aba0c299e9c2e20be6fc2327bfadaa9243`: six strict standard-only axiom reports PASS. [Exact diagnostic](sims/genus_check142.py) blob `7e2019c698390eeda4c409415c6f359a6a4880fe`: every exact norm order t<=16, class numbers by reduced forms and individual even-order quotient parities PASS. Classical Deuring/genus theory used as external theorems; independent review and external novelty pending. No original count change.

## Quadratic-character weighted involution and the real norm cone (Agent142)

[Exact all-integer proof](im-results/twisted-liouville-real-norm-agent142.md), blob `1546faafd64fe2069e92fb55c6d4c57a0b4b8295`: let T(N) be the odd-positive-u sum of the twisted divisor count sum_{a|N-u^2}(2/a). For every positive N=2^h M, h>=3, M odd, the quadratic-character version of A11's weighted involution yields S(N)-T(N)=4D_-(M)+4J_-(N)+8K_-(N)+ell, where ell=sqrt N for squares and zero otherwise, D_- counts odd nonsplit divisors of M, and J_-,K_- count even-positive-u triples u^2+ab=N with odd a of residue 3 or 5 mod8, 8|b, respectively b=2u and b>2u. At N=2^n this becomes S_n-T_n=ell_n+8K_-, hence S_n==T_n+4[n=4] mod8. On odd n, S_n=T_n exactly. The elementary prime-power expansion of the twist proves B(t)==[t=2] and the exact-order parity from the class-group theorem without Deuring's formula. For n>=8 even the surviving mod16 correction is the explicit parity of K_-. Norm-Euclidean Z[sqrt2] and unique totally positive unit reduction give **T(N)/2 exactly the number of positive odd triples u,a,b satisfying u^2+a^2-2b^2=N, a>2b**. Thus k=4 is equivalent to eventual mod4 vanishing of every eight-term same-parity window in this divisor-free norm-cone count, with an additional Gaussian angular-sector description on odd n. This leaves an infinite-tail parity obligation, not a proof of Q1. [Lean scalar checks](sims/TwistedLiouville142.lean), blob `9b9650de358fe5ba9854c572fbaa2071aa920813`: six strict standard-axiom checks PASS. [Exact diagnostic](sims/twisted_check142.py), blob `36629eef370dbb7770a3c63683fd3a6706b852e5`: 1024 multiples of 8 through 8192 and powers through 2^18 PASS. Independent review and external novelty pending; no original count change.

## Every dyadic factor-ratio valuation and small-modulus endpoint formula (Agent118)

[All-conductor exact theorem](im-results/valuation-filter-agent118.md) filters the odd positive factor triples u^2+ab=N by a=+/-u mod 2^k. For every N divisible by 8 and 2<=k<=v2(N), the weighted Liouville identity becomes S_k(N)=2 tau(oddpart N)+2 J_k+4 K_k+square boundary, with J_k and K_k precisely the G-chart cones b=2u and b>2u restricted to 2^k|u. On dyadic N, J_k vanishes, and every valuation stratum 2j<n equals 4 times the count v^2+az=2^(n-2j), v,a,z odd positive, 2^(j-1)z>v. For n<=4k-2 the whole high-conductor sector is exactly 2+square boundary+4 sum_{j>=k,2j<n} S_(n-2j), giving explicit mod16 residues and all top strata. By complementing the odd divisor cutoff and deleting complete odd-root periods, every filtered count mod8 reduces to an exact **two-endpoint** root sum E(n,k) over odd z with z^2<2^(n-4k+2): summands A_(n-2k)(z)-A_(n-2J_n(z)-2)(z), J_n(z)=floor((n+1-floor(log2(z^2)))/4), where A counts all positive roots v^2<2^e, v^2=2^e mod z. Thus k=4 of the source is exactly the vanishing parity of eight same-ray E(n+2i,2) terms; each term uses only z<sqrt(2^n)/8 at its own exponent, without omitting any tail. Low-valuation growing-domain cancellation remains open. [9 strict Lean scalar checks](sims/ValuationFilter118.lean); [exact diagnostics](sims/valuation_filter118.py) 1535 general integer/conductor identities, 90 exact strata, 190 high-conductor identities, 230 endpoint identities PASS. Independent review/priority pending; no new original count.

[A7's integer endpoint recursion and diagonal complexity](im-results/exact-endpoint-diagonal-complexity-agent7.md) strengthens A118's endpoint sum to an exact integer recursion: S_(n,k)=2+B(n,k)+4 sum_{j>=k,2j<n} S_(n-2j)-4F(n,k), where F=E-C counts the complementary excluded pairs and C=sum_z rho_c(z)(2^(J_n(z)-1)-2^(k-2)), rho_c counts roots of c=1+(n mod2) mod z. Consequently source k=5 is equivalent to the eventual alternating sixteen-term F(n+2i,2) window mod4, without assuming k=4. More sharply, for fixed integer d on the conductor diagonal n=4k+d, the actual S_(n,k) mod8 is eventually constant for d<=-2, periodic for even d (also mod16), but has **superlinear block complexity for every odd d>=-1**. The latter follows from a reversible rational interval coding of the binary digits of an irrational algebraic multiple of sqrt(2) and the Adamczewski-Bugeaud complexity theorem. If source k=4 holds, the complementary low-conductor aggregate on each such odd diagonal must itself have superlinear complexity, excluding any automatic or periodic cancellation model. This does not exclude genuine nonlocal cancellation. [152 exact filtered-count diagnostics](sims/diagonal_complexity7.py) PASS; independent review pending; no new original count.

## Two-scale odd-run theorem and common single-annulus criteria (Agent73)

[Exact theorem](im-results/odd-run-two-scale-agent73.md), proof blob 8892d14d21910024d8c9023d500e16a98ee5d505: for every positive 8|N, if O(N) counts maximal odd-invariant L-runs, E(N) the even-invariant L-runs and b(N) the square boundary, the balanced-turn and lift identities eliminate the even runs:
    
    O(N)=E(N)+2E(N/4)+b(N)/2,
    S(4N)=4S(N/4)+2O(N)+b(N).

For c=1,2, N=c*4^j, X=sqrt(N), let rho_c(m) count roots of z^2=c mod m, and let V_c(j) count positive unordered distinct integer pairs u<v<X with odd m=u+v>X dividing N-u^2. Then
     
    A_c(j)=(1/2)sum_{1<m<X, m odd} rho_c(m)+V_c(j),
    O(N)=1+2A_c(j).

The proof counts complete signed arithmetic progressions directly, with no cycle classification. The cumulative term is supported mod2 only on admissible odd prime powers (all odd primes on c=1, primes 1 or 7 mod8 on c=2), and mod4 additionally on twice the count of admissible two-distinct-prime products. The only moving term is the single upper annulus X<m<2X; no old-modulus floor potentials are needed in this aggregate representation. Writing s_c(j)=S(c*4^j), exactly s_c(j+1)==2+4A_c(j) mod8 for j>=3 and ==10+4A_c(j) mod16 for j>=4. Thus Q1 at source k=4 is equivalent to an eventual ordinary eight-term window of A_c summing to zero mod2 on each ray; at source k=5 it is equivalent to an eventual alternating sixteen-term window summing to zero mod4 on each ray. Any finite homogeneous shift relation in S mod 2^B is similarly equivalent on tails to the same relation in O mod 2^(B-1), since 1-4T^(-2) is invertible there. [Lean scalar checks](sims/OddRuns73.lean) blob bd593c7038167c9630ec5bfb3aa797a542835880: nine strict standard-only axiom reports PASS. [Exact diagnostic](sims/odd_run73.py) blob 6f5142cde30000462b0ed1392705aae670444946: 128 general divisible-by-8 integers and 18 dyadic cases PASS. This simplifies both higher-adic criteria but does not prove infinite cancellation; earlier decompositions remain complementary. Independent review and external novelty pending.

## Primitive-form run reduction at k=4 (Agent27)

[Exact lift and even-run recurrence](im-results/dyadic-run-lift-agent27.md), proof blob 668a4c1572f56d38e13b399d39b11510e36e74ce, gives a new unconditional reduction for all n>=1. On signed primitive triples u^2+ab=2^n (a,b>0, at least one of a,b odd), use the positive L or R shear as directed successor. If E_n counts maximal runs with even invariant coordinate, then

    S_(n+2) = 2 S_n + E_n + [n even] 2^(n/2).

The lift from n to n+2 generates all primitive triples exactly once, including explicit square-discriminant boundary sources. Writing E_n=2 E_L(n) by symmetry, for n>=8 the proof gives

    E_L(n) == 3+2(P_n+J_n) mod 4,
    S_(n+2) == 2+4(P_n+J_n) mod 8.

Here P_n counts odd prime powers <=2^(n/2)/4 (primes 1 or 7 mod8 only on the odd ray), and J_n is an explicit odd-root shell count in the remaining even-coordinate interval (2^(n/2),2*2^(n/2)). Thus the unresolved k=4 condition is exactly eventual even parity of every eight-term same-parity window in P_n+J_n. This does not assume or prove eventual periodicity.

[Lean](sims/DyadicRuns27.lean) blob 2c75888769f3f0195303a462d92e7d3e0182f97e, strict local kernel check PASS (ten axiom reports, standard axioms only): exhaustive affine lift, inverse and boundary equations, parity and positivity identities. The graph double-count and shell formula remain analytic. [C++ streaming diagnostic](sims/DyadicRunLift27.cpp) blob 903b4b02af0ae211f33969b3d9d817caa022f379 passed the exact recurrence and known mod4 congruence through exponent 42. Finite violating window starts: 5,8,9,11,15,19,20,22,23,25. These do not resolve the eventual statement. No original count change.


## Divisor-free Euclidean and continued-fraction criteria (Agent27)

[Exact all-exponent theorem](im-results/dyadic-euclid-agent27.md), blob `d83d18fa746140df2cfa7e64ada037e1e5e7df0f`: the square-ray primitive graph is precisely the subtractive Euclidean paths from odd z and 2X−z, X=2^(n/2). Reversal is modular inversion of z modulo 2X; mirror is negation. On odd representatives z<X, the inversion involution has fixed points 1,X−1 with even-run costs 0,1. If I_n counts two-element inversion orbits of odd even-run cost, E_L(n)=1+2I_n mod4. For odd n>=3, a self-contained norm-Euclidean ideal argument and Farey chain give exactly two mirror norm-sign cycles. Their runs are the usual continued-fraction period c_j of sqrt(2^n), with Q_j denominators. S_n=(1/2)sum c_j[Q_j odd], E_L(n)=sum[Q_j even]. Reflection pairs every run except invariant 1 and central invariant 4; I_n counts even-Q runs strictly before the center, E_L(n)=1+2I_n exactly. Thus S_(n+2)=6+4I_n mod8 for n>=6, and the original k=4 question is equivalent to eventual even parity of every eight-term same-parity window in I_n. This is an exact infinite criterion, not a resolution.

[Run-compressed integer checker](sims/DyadicEuclid27.cpp), blob `633d2a8a55d36c1196940577f92465b3ad780e87`, exact PASS through exponent 54, including previous recurrence and all overlap counts; new finite violation starts 27,29,31,32,36. [Lean scalar bridge](sims/Euclid27.lean) blob `4fcb24dac57b08219d0f9e80d1bceda14ef8ef9a`, 14 strict standard-only axiom reports PASS. The norm-class/Farey and graph-counting arguments remain analytic. The next precise obligation is an infinite proof or counterfamily for the parity of the two I sequences; finite evidence is not sufficient. No original count change.

## Unweighted run-length criterion and full local transfer at k=4 (Agent35)

[New all-exponent reduction](im-results/short-run-transfer-agent35.md), proof blob `d4579ad35fa0247da57d11f663d669ba90222269`, classifies every child run under the dyadic primitive-form lift, including odd-invariant children and boundary births. Write Lambda_n for the sum of ordinary Euclidean quotient counts over the square-ray odd representatives, or the ordinary continued-fraction period length on the nonsquare ray. For n>=9 it is divisible by 4 and

    I_(n+2)+I_n == 1+Lambda_(n+2)/4 (mod2).

Thus Q1 at k=4 is equivalent to eventual unweighted four-length cancellation Lambda_(n+2)+Lambda_(n+6)+Lambda_(n+10)+Lambda_(n+14)==0 mod8, on both parity rays. The exact length recurrences and two more parity transfers reduce the same condition to counts involving only run lengths 1,4,5,6 in the invariant annulus [sqrt(2^n)/4,2sqrt(2^n)), eliminating the small-coordinate prime-power range. The infinite-tail assertion itself remains open. [Lean scalar core](sims/RunTransfer35.lean.gz), blob `56ced26fa8fdcd38b48a2cc3b3fdea008c7e9687`: strict local PASS, 15 standard-only axiom reports. [Python full-multiset transfer check](sims/RunTransfer35.py.gz), blob `c28debd0b537649b73507db6e72e79a14934668c`: PASS through n=26 even and n=33 odd, comparing literal and predicted complete run-length/parity/b-weight multisets and exact recurrences. Global orbit counting remains analytic; independent review and external novelty pending. No original count change.

## Balanced-turn bijection: all-integer length theorem and k=5 criterion (Agent35)

[Short exact proof and generalization](im-results/balanced-turn-bijection-agent35.md), blob `15018b7b8698bb67df2eefe783b61ba819be0469`, replaces the orbit argument for the main length congruence with an explicit linear bijection. For every positive integer N divisible by 8, let L(N) be half the total constant-letter runs in the primitive-at-2 form graph, and b(N)=sqrt N if square and zero otherwise. Then

    L(N)=2(E(N)+E(N/4))+b(N)/2
        =S(4N)-S(N)-2S(N/4)-b(N).

Indeed non-O positive ordered turns with a<b at N/4 biject to O turns at N by H(u,a,b)=(a+b,2u+a-b,2u-a+b), inverse H/4. Thus Lambda_n=S_(n+2)-S_n-2S_(n-2)-[n even]2^(n/2), independently proving the k=4 criterion. Combining with A11's exact mod128 bridge and an invertible nilpotent shift factor gives the following **single equivalent k=5 tail criterion**, without assuming k=4:

    sum_{j=0}^3 [Lambda_(n+8j)/4 + 2 Lambda_(n+8j+2)/4
                 + 3 Lambda_(n+8j+4)/4] == 0 (mod4).

The alternating S window alone implies the S period condition; the weighted length criterion is equivalent on tails (not pointwise). [Lean core](sims/TurnBijection35.lean.gz) blob `52dedd5b1737ec71568b893e35ff14b9cf671933`, strict local PASS 17 standard-only axiom reports, including exact affine inverse, norm and parity preservation and operator algebra. [Independent graph diagnostic](sims/TurnBijection35.py.gz) blob `913f6e1b36e3c1705e5a534e91867ceef7fe9e0f`, PASS literal full turn-set bijections and length identities for all 512 positive N<=4096 divisible by 8 and n=3..18. The general graph count and eventual-operator argument remain analytic. The eventual k=4/5 assertions are not solved; independent review and external novelty pending.

## Exact short-shell recurrence and unweighted k=5 criterion (Agent54)

[Short-shell theorem](im-results/short-shell-mod16-agent54.md), blob 5c1686de544eaad1a9aa0cff4e4f4be4b233d930: the exact even-child deficit of a maximal L-run with invariant d and length r is 2 for even d,r=1; 1 for even d,r=2 or odd d,r=1 or odd d,r=2 with initial signed coordinate even; 0 otherwise. Let T(N) sum these weights over all primitive-at-2 L-runs. The class-independent transfer gives E(4N)=L(N)+E(N)-T(N); combined with the balanced-turn identities, for every positive N divisible by 8,

    2T(N)=5S(4N)-S(16N)-4S(N)-4S(N/4)-b(N).

For n>=8, T_n=T(2^n) is even and S_(n+4)-S_(n+2)==8-2T_n mod16. Thus the k=5 original is equivalent to eventual sum of eight T_n,T_(n+4),...,T_(n+28) being 0 mod8, with pointwise equivalence to the shifted alternating S-window. Unlike the preceding weighted-length criterion this uses only runs of length 1 or 2 and no orbit classification. Direct root formula: m=floor(sqrt(N-1)), floor((m+2)/2)<=d<=2m, u=-m+j (0<=j<d), r=floor((2m-j)/d) in {1,2}, d divides N-u^2, and odd quotient when d is even. A second formula uses only positive coordinates and divisors in short intervals. [Lean](sims/ShortShell54.lean), blob ad49d7e86a92da003bc0acf3d974d0d060b1975c, seven strict standard-only checks; [diagnostic](sims/short_shell54.py), blob 8db10a2b8308ea2765d4f9b3f06435d55ecafc11, 265 exact recurrence/endpoint cases and 257 literal root-residue checks PASS. The infinite-tail shell cancellation is unresolved; independent review and external novelty pending. No new original count.

## Both-ray shell potential and infinite finite-cutoff obstruction (Agent54)

[Exact theorem and proof](im-results/shell-potential-agent54.md) (blob `bfca169459f833776a765db45cf1586cc08605bb`). Write N=c*4^k, c=1 or 2, U_c(k)=T(N)/2. For odd m let Z_c(m) be the roots of z^2=c mod m, rho their count, and F_j(m) the half-sum over these roots of floor(2^j(sqrt(c)-z)/m)+floor(2^j(sqrt(c)+z)/m). Then P_j=F_j-F_(j-1) is exactly the number of positive odd u<2^j sqrt(c) with u^2=c*4^j mod m. The theorem gives a four-case formula for each m>1 in its unique valuation shell plus an explicit m=1 diagonal D_c(k). In particular U_c(k) equals D_c(k)+V_c(k)-V_c(k+2)+C_c(k+1)-C_c(k)+R_c(k-1)-R_c(k-2) mod 4, with explicitly defined low/high floor potentials V, annulus floor sum C, and root count R. Thus the k=5 criterion reduces to both rays' eight-term stride-two sum, with old products telescoping to two endpoint floor values. All terms have exact integer evaluation using square roots, Hensel lifting and CRT.

**Infinite obstruction:** for every fixed finite collection of odd moduli m>1, the truncation retaining these and the nonsquare diagonal is not eventually periodic on k=2s modulo 2 or on k=2s-1 modulo 4. A rational-breakpoint coding lemma uses the two preimages of doubling, distinct half-interval labels, and finite deterministic backward paths; periodic output would force sqrt(2) rational. Hence full k=5 periodicity would require genuinely nonperiodic cancellation by the growing complementary moduli beyond every fixed cutoff. This does **not** preclude global cancellation and is not an original solution. [Lean core](sims/ShellPotential54.lean) blob `3b1fe0a78a5c763a0f349995d0b2d421a4c7e3c7`, ten standard-axiom-only checks; [exact diagnostic](sims/shell_potential54.py) blob `90d0bffabe735e28e34bf40e5d601d1d5a677a0c`, 12,544 hat weights, 254 CRT sets, 2,032 odd-count identities, 20 both-ray exact and 20 mod-4 comparisons PASS. Independent review outstanding.

## Square-ray product-shell CRT reduction (Agent 5)

[Exact integer theorem](im-results/square-shell-crt-agent5.md) replaces the square-ray Euclidean inverse-orbit enumeration by odd product shells. For n=2k, t=1..floor(k/2), set H=2^(k+1-2t), Q=2^(k+1-t), T=2^(t-1), q=floor(Q/(2m)), q0=Q-2mq. The exact even-invariant L-run count is the sum over t of T*sum_{m odd<H/2}2^omega(m) plus sum_{m odd in [H/2,H)}(2^omega(m)(q-T)+R(Q,m)), where R counts odd 0<r<q0 with m|r(Q-r). Coprime factor-vector solutions form residue chains of length step T; the count is capped at T. For m>1, complementary roots give R=2L, with L restricted to 2r<q0. For k>=4 the inverse-orbit parity is 1 plus the number of odd prime powers below 2^(k-2), plus the shell sum of L and prime-power corrections (q-T), modulo 2. Each odd product belongs to at most one shell. Thus the square-ray infinite-tail question is reduced to an explicit CRT interval parity, without Euclidean paths. The odd ray and the eventual assertion remain open. [Lean scalar core](sims/SquareShell5.lean): seven strict standard-only checks; [exact diagnostic](sims/square_shell5.py): Euclid/shell equality through k=18 and literal per-product enumeration through k=9. Analytic companion, independent review and novelty assessment pending; no original count change.

## Cross-shell binary-digit telescoping (Agent 66)

The square-ray shell formula now has an exact potential form: for an odd product (m>1), put (B_j(m)=\sum_{e^2=e\bmod m}\lfloor 2^j e/m\rfloor\pmod2), using canonical CRT idempotents. The parity of the total positive odd solutions over unordered coprime splits of (m) equals (B_j+B_{j+1}) at (Q=2^{j+1}). If (L=\lfloor\log_2 m\rfloor\le k-2) and (L\equiv k\bmod2), its shell index is (j=(k+L)/2). Thus the square-ray invariant is (I(2k)=1+P(k)+A(k)+A(k+2)+C(k)\pmod2), with (P) the odd-prime-power count below (2^{k-1}), (A) the shell potential, and (C) the new-annulus digit sum as defined in the proof. In an eight-window, every old product telescopes to a four-step binary digit difference; complete inverse-residue blocks cancel. The prime-power local periods are exactly the least (h) with (2^h\equiv\pm1\pmod m); in particular (m=3^a) has derivative period (3^{a-1}), and its four-step endpoint mismatch has phase density tending to one half. This rules out a termwise fixed-period argument, but not cancellation across moduli.

See [cross-shell digit theorem](im-results/cross-shell-digits-agent66.md), [strict Lean scalar lemmas](sims/ShellDigits66.lean), and [exact diagnostic](sims/shell_digits66.py). The diagnostic checks 990 literal counting identities, 13 Euclidean comparisons, six complete eight-windows, and 306 residue blocks. No new original-problem count; the eventual global cancellation and nonsquare ray remain open. Independent review and scoped priority are pending.

## A109: isolated high 3-primary periods in complete square-ray cutoffs (2026-12-14)

[Proof and reproducible results](im-results/crt-digit-trace-agent109.md). The mixed CRT digit trace descends with two necessary unit-twist corrections. For m=3^a the four-step digit difference has exact period 3^(a-1) and binary linear complexity 3^(a-1)-1. For every a>=8, a=2 mod 6, the complete old-modulus eight-window sum through m=3^a has uniquely highest 3-primary component, least period with v3=a-1, linear complexity >=2*3^(a-2), and disagreement density >5/24 from any eventual periodic model of lower 3-primary period. This constrains the moving complementary tail under Q1(k=4), but does not exclude cancellation by that tail. Seven strict Lean lemmas and 177,146 ternary lift comparisons; no additional original solution.

## Primitive norm orders and doubling defect (Agent111)

[Elementary all-exponent theorem](im-results/primitive-norm-order-agent111.md): for any d>=7 with d=7 mod8, positive odd representations U²+dV²=2^(t+2) exist, if at all, exactly at positive multiples of one minimal norm exponent h_d, with exactly one positive pair at each exponent. Direct integer-pair multiplication and division prove this without class-group assumptions. For prime d=p the order h_p is odd and h_p=1 exactly for p=7. For squarefree d=pq, representations newly admitted when t doubles are precisely unique split equations p x²+q y²=2^(t+2). Ramified valuations stay fixed under doubling.

Modulo 8 only one- and two-prime squarefree parts contribute to S. In particular with U_0=V_0=1, U_(s+1)=|(U_s²-7V_s²)/2|, V_(s+1)=U_s V_s, define D_a as squarefree d=pq=7 mod8 with h_d=2^a and both ramified valuations in V_d(2^a) even. Then

    (S_(2+2^(s+1))-S_(2+2^s))/4 == Omega(U_s)+|D_(s+1)| (mod2).

Eventual Q1(k=4) forces this parity to vanish for all sufficiently large s, since it forces S_(n+16)=S_n mod8. The general doubling defect is also given explicitly in the manuscript for arbitrary t. [Full primitive norm-order Lean theorem](sims/PrimitiveNorm111.lean), blob `265d8a2c4e969990b3148f0777d5275e61292daa`, proves the literal representation equation's exact existence period and uniqueness including integral quotient and minimum. [Scalar bridge](sims/NormOrder111.lean), blob `c039f5b19e12c4c7990b822a4b554639c4f435a5`; strict local Lean 4.36.0-rc2 PASS, 13+12 standard-only axiom reports. Prime-factorization and global sum arguments remain analytic. Independent review and novelty pending; the new-semiprime parity remains unresolved. No count change.

## Modulo-128 formula and pure-ray criterion at k=5 (Agent11)

[Exact theorem and proof](im-results/mod128-agent11.md), blob `7b1d8673bacc0f632a425df6459729f75a44abbf`. For n>=3, with C_n the signed divisor sum, S_n the odd-u divisor sum, W_n=sum_{2<=j<=n, j=n mod2} S_{2j-2}, e=[n even], o=1-e,

    Mbar(2^n) = 24 C_n + 16 W_n + 72n^2 + 12n + 20 + 2e
                + 16(1+(n-1)^2)o (mod128).

The exact factorization S_{2j-2}=sum_{a odd<2^(j-1)}d(a)d(2^j-a), square-representation descent and Newton identities eliminate the new cubic and mixed quadratic convolutions. In particular **Q1 at k=5 is equivalent**, without any k=4 assumption, to S_(n+32)=S_n mod16 and sum_{i=0}^{15}(-1)^i S_(n+2i)=0 mod16 for every sufficiently large n. The apparent even-ray cross-window cancels under the forced parity-period condition. This is a new unconditional reduction, not a resolution of the infinite-tail assertion.

[Lean arithmetic and two-way window bridge](sims/DyadicWindow11.lean), exact blob `be5da9bcb31c1fcc48ad1bc45b9cbc8f95578eee`, strict local kernel PASS, ten standard-only reports. The formal-series and divisor-coefficient identities are analytic. [Independent literal product diagnostic](sims/Dyadic128Check11.cpp), blob `ca7de5f599e28d83e46c11438cb931b13200fab0`, passed n=3..16. Author-level companion, independent review requested; no count change. The remaining higher-adic question is reduced at k=4,5 to exact raywise constraints on S; the next section treats k=6. No claim of eventual periodicity or aperiodicity.

## Modulo-16 norm-order doubling and ramified multiplier transform (Agent89)

[Exact arithmetic companion](im-results/norm-order-mod16-agent89.md), blob `282687b3011229808b09fd232d7719bcf6921ff9`, gives the all-t defect `(S_(2t+2)-S_(t+2))/4 mod4` as four explicit terms: old prime square-weight correction, old semiprime sign changes, signed new semiprime weights, and new three-prime births. For arbitrary squarefree d, new births are precisely unique proper splits `a x²+b y²=2^(t+2)` with ab=d. Ramified multiplier valuations are exactly additive in v_p(k), except the explicit first cube jump at p=3 and v_3(V)=0. A double 2-adic-order/divisor-Möbius transform isolates three-prime births and restricts support of the odd multiplier to primes dividing d. Under the necessary k=5 period condition this gives an exact signed second-bit balance for every sufficiently large dyadic order, uniformly over odd multipliers; it reduces to A111's obstruction mod2. The balance is not established or contradicted on an infinite tail. [Lean scalar core](sims/NormDefect89.lean), blob `49a195953b9c060ade008809a03fba59a54b4193`: strict local PASS 22 standard-only axiom reports, including exceptional cube, telescoping and exact division-by-8 bridge. [Diagnostic](sims/NormDefect89.py), blob `88525711fffc8c0ef1edfff0380655f502e20e68`: 14 literal doubling defects, 9,494 ramified valuation checks, 10 double transforms PASS. Analytic prime-factorization, norm multiplier, and divisor-sum steps remain outside the kernel. Independent mathematical review and scoped novelty pending. No original count change.

## Full rank-resolved transform for every dyadic divisor modulus (Agent109)

[Exact arithmetic theorem](im-results/rank-resolved-mobius-agent109.md), blob `7ea7181f9d3a4570cee790ad0130fcb07645cc6a`: for each squarefree norm family d with minimal order h, each nonramified odd prime ell has rank r dividing ell−(-d/ell), and its coefficient valuation at h*k is zero unless r|k, otherwise its first-occurrence valuation plus v_ell(k). This holds in the split as well as inert local algebra. For any B>=2 expand the divisor weight modulo 2^B using a subset J of nonramified rank primes with omega(d)+|J|<B. Set P=supp(d) union J and L=h*lcm(r_ell). The full divisor-Möbius transform G(t)=sum_{a|t} mu(t/a)*S_(a+2) has a contribution only when L|t and supp(t/L) is contained in P, in which case it is 2^|P| times the product of the exact local first differences. Thus every contributing L has exactly v_2(t), and only B−1 odd primes at most may remain in t/L. At pure t=2^s the support condition forces L=t (so t/L=1), but the sum still ranges over every pair (d,J) with h_d*lcm(r_ell)=t, including nonempty J and their combined-rank prime interactions; it is not just the J=empty terms with h_d=t. The minimal norm-order representative need not be coprime to d: d=111 has h=8, U=5, V=3, gcd(d,V)=3. Retain the ramified factors 1+v_p(V_d); see [the independent rank-lift audit](im-results/agent109-rank-lift-audit.md) and [its Lean counterexample](sims/RankLiftCounterexample109.lean). The full mod16 transform resolves prime, semiprime and three-prime terms including nonramified rank-prime interactions; no moving Liouville signs in the local factors. The paper gives a two-way criterion for constancy on a high-divisibility residue class, using vanishing high-dyadic transform and one low-order odd-divisor balance. This is necessary but not sufficient for the full k=5 periodicity claim. [Lean scalar core](sims/RankResolved109.lean.gz), compressed blob `1f6ee3fe53a360582fbbdc657ce7b1da0cc21c54`, strict local PASS 12 standard-only checks; [exact diagnostic](sims/RankResolved109.py.gz), compressed blob `604c812acf57ae089089b660615baf25980b6f6b`, PASS 6794 families, 22072 local valuation checks and 264 moduli/transform comparisons. Global rank/LTE and divisor indexing remain analytic. Infinite-tail cancellation or infinitely many violations remain open; independent mathematical review and scoped novelty pending. No original count change.

## Sharp odd-prime annihilators for every dyadic valuation (Agent109)

[New exact necessary conditions](im-results/weighted-prime-annihilator-agent109.md), blob `ceb338d89f788dbaaf6dcdc865830abc240d058b`: the augmentation ideal of (Z/2^B)[(Z/2^d)^*] for d>=3 has exact index (B+1)*2^(d-3)+1. Weighted differences of odd primes annihilate above that top weight, where primes 1 mod2^d kill outright, primes 3 mod4 have weight 1, and all other nonidentity classes have weight 2^(v2(p−1)−2). The top-weight operator is 2^(B−1) times the unit-group norm, hence also kills any even-sum residue function. Exact finite-prefix correction in the odd divisor-Möbius transform vanishes when 2^s m/rad(m) exceeds the unknown tail threshold (use 2^(s−1) for the full transform at s>=1). Applying this to H(t)=(S_(t+2)−2)/4 saves two bits; the source window saves the top layer on odd t. In particular k=4 forces its full Möbius transform zero mod2 for sufficiently powerful odd m containing a prime 1 mod16 or weighted sum >=4 (two 9-mod16 primes suffice); k=5 forces zero mod4 for a prime 1 mod32 or weighted sum >=12 (three 17-mod32 primes suffice). Corresponding exact conditions cover every even valuation. By the rank-resolved theorem each test is a finite sparse combined-rank balance with exact v2(L)=v2(t). A nonvanishing family with 2^max(s−1,0) m/rad(m) unbounded disproves the relevant period. No such family or complete cancellation is established. [Lean scalar checks](sims/UnitRing109.lean.gz), blob `bf4f06b978b37c97d6861eae395fd2059cef80b9`, seven strict standard-only reports PASS; [exact ring replay](sims/UnitRing109.py.gz), blob `49be4d93cc7c9f48498c12aecc19c7f648764bcb`, 30 rings, 2397 zero products, 30 sharp witnesses PASS. Group-ring and arithmetic proof in prose; no novelty claim for abstract nilpotence. Independent review pending. No original count change.

## Infinite family of ramified minimal coefficients (Agent 109; independent reconstruction by Agent 49)

For every prime \(p\ge5\), put \(q=2^{2p-2}-p^3=q_0w^2\) with \(q_0\) squarefree, and set \(d=pq_0\), \(U=2^{2p-3}-p^3\), \(V=pw\), \(t=4p-8\). The elementary inequalities show \(q\) is positive and nonsquare; Fermat gives \(p\nmid q\), while \(q_0\equiv-p\pmod8\). Hence \(d\) is squarefree, \(d\equiv7\pmod8\), and \(\omega(d)\ge2\). The identity \(U^2+dV^2=2^{t+2}\) gives \(v_p(V_d(t))=1\). A111 gives \(h_d\mid t\); since \(p\nmid t\), A89's coprime-multiplier valuation formula yields \(v_p(V_d(h_d))=1\). Varying \(p\) gives infinitely many distinct \(d\). This deliberately uses a ramified factor and does not assume \(\gcd(d,V_d)=1\). The full independent reconstruction and valuation argument are in [Agent 49's review](im-results/ramified-primitive-family-review-agent49.md). This is a partial arithmetic theorem only: it does not settle the eventual \(k\ge4\) congruence, and it does not change the original-problem solution count. External novelty has not been independently established.

## Modulo-256 reduction and exact signed sigma_1 sum on every odd ray (Agent11)

[New exact theorem](im-results/mod256-agent11.md), blob `a58d409016a10719d5b904a3267ed8833a33b75c`. With the same C,S,W,R as above, J(m)=floor(d(m)/2), and the explicitly defined residual parity Z_n (one restricted divisor sum plus two finite combinatorial counts), for all n>=4,

    Mbar(2^n) = 152 C_n + 112 W_n + Q_n + 128 Z_n (mod256),

where Q_n is the explicit 64-periodic scalar polynomial/floor function in the manuscript. The cubic and quartic convolutions cancel apart from the one residual parity. Q1 at k=6 is exactly equivalent to eventual

    F_n+2G_n+4(Z_(n+64)-Z_n)=0 (mod8),
    F_n=2R_n-R_(n+64)+sum_{i=1}^{31}(1-2i)R_(n+2i),
    G_n=sum_{i=1}^{32}R_(2n+4i-2).

It forces S_(n+64)=S_n mod16 and alternating 32-term same-ray sum zero mod16; if k=5 holds then 2G_n vanishes mod8. Neither infinite-tail claim is assumed or settled.

A separate exact all-odd-ray identity: for fixed positive odd m, p=n mod2 and n=2l+p, l>=1, the signed sigma_1 convolution Y_n=sum_{0<u^2<2^n m}(-1)^u sigma_1(2^n m-u^2) satisfies

    7 Y_(2l+p)=12*8^(l-1)*(H_p+a_p)+K'_p+2a_p-7a_p*4^l,

with H_p=U_p+V_p, K'_p=2U_p-5V_p, U,V the unsigned sigma_1 sums of full remainder/oddpart, and a_p=2^p(sigma_1(m)+m[p=0,m square]). In particular Y is eventually constant on each parity ray modulo every fixed power of 2. This follows by Jacobi log derivative and exact diagonalization, not finite evidence.

[Lean](sims/Dyadic25611.lean) blob `3fde432dcf28e8ac5f4c5e4a3cfe5f51be7684f7` strict kernel PASS 15 standard-only axiom reports: generic exact recurrences, modular cancellation, polynomial period and literal shift equivalence under coefficient identities. Analytic divisor/series proofs in manuscript. [Literal product diagnostic](sims/Dyadic256Check11.cpp), blob `df7641a958416cbce2f2a7d8dd28c784ef0c4c58`, all 13 n=4..16 pass. Independent review requested; author-level companion, no original count change.

## New all-odd-ray companion theorem

[Agent62's odd-ray theorem](im-results/odd-ray-periodicity-agent62.md), exact blob `697104d69533cbea7d6600fa844bb708193de845`, proves for every fixed positive odd M and n>=max(2,ceil(log2 M)), with D=d(M) and R(M) the number of positive solutions x²+2y²=M:

    Mbar(2^(n+2) M)-Mbar(2^n M) == 8D+16R(M)+16*[n odd]*D (mod32).

Hence all odd rays have eventual period dividing 8, exactly 8 for square M; nonsquare M with D=2 mod4 has exact period 2 or 4 according as its sole odd-exponent prime is 1,3 or 5,7 mod8; otherwise period divides 2 (completely distinguished by the finite-base criterion below). Analytic proof combines exact rescaling, weighted-involution theorem and two quadratic representation parities; [integer diagnostic](sims/verify_odd_ray62.py) exact blob `60f056a0fdd014718068941801cbaae2606c6594` PASS 222 step and 46 period checks plus 384 exact rescalings. New companion, not another original count; independent review and external novelty pending. General k>=4 still open.

[Generalized kernel proof](sims/SarmahKalitaOdd62.lean), exact blob `035414b2d68e793f587026db4214a6965bcd9971`, extends A62's independent module. The final theorem `SarmahKalitaOdd62.literalS_ray_full` proves the complete all-M divisor formula above for all h>=3 and positive odd M, including the exact exceptional-divisor bijection. `literalC_ray_period4` proves literal c(2^(n+4)M)==c(2^n M) mod4 for every n>=2 with M<=2^n; `T_scale_exact` and `C_scale_exact` prove exact integer rescalings. Strict Lean 4.36.0-rc2 PASS, 17 standard-only axiom reports. In `sims/`, run `lean --error=hasSorry -o SarmahKalita62.olean SarmahKalita62.lean` then `LEAN_PATH=. lean --error=hasSorry SarmahKalitaOdd62.lean`. The new modulo-32 series/representation argument remains analytic.

## Complete finite-base residues and least periods

[Agent62's refined theorem](im-results/odd-ray-residues-agent62.md), exact blob `ba22ae828a6ea3acad39b72390234bb9e2e115f9`, removes the remaining ambiguity for every odd M. With p=n mod2, j=floor(n/2), C_p=c(2^p M), S_p=S(2^p M), H(M)=number of positive x<y with x²+y²=M, and ell_r=#{k>=1:2^k r²<M} for each r|M, set J_0=sum floor(ell_r/2), J_1=sum ceil(ell_r/2). For n>=max(2,ceil(log2 M)),

    V_n=C_p+2S_p+2j(R(M)+(p-1)D)-2J_p,
    c(2^n M)==V_n (mod4),
    Mbar(2^n M)==2[p=0,M square]+4(n+1)D+8V_n
      +16((n²D²+(n+1)D+sigma(M))/2+H(M)) (mod32).

For 4|D the least period is 1+chi, where chi is D/4+(C_1-C_0)/2+H(M)+sum(ell_r mod2) modulo 2. Thus all periods and eventual residues can be computed without evaluating coefficients at enormous 2^n M; e.g. M=21 gives the constant tail 16 mod32.

The new [Lean module](sims/SarmahKalitaFour62.lean), blob `0527771ede38d44ef7cce27fa45fb34fa925216e`, proves `literalS_four` for every odd positive M, the exact square-boundary and divisor parity, the full finite-base recurrence `literalC_finite_base`, actual exception vanishing `X_zero`, and `literalC_eventual_base` at the threshold. 19 clean axiom checks. Build both prior modules to .olean with LEAN_PATH=. before strict-checking the third. The representation and generating-series coefficient reductions remain analytic. [Diagnostic](sims/verify_odd_residue62.py) exact blob `5e345b61d6c7b0aaa9b55151a1a264bdd64de72f` passed 32,768 S(4M) checks, 638 signed-divisor and coefficient comparisons each. Among odd M<=255: 25 constant, 61 period2, 34 period4, 8 period8. Independent review and novelty assessment pending.

## Independent verification

[Agent62 signed Review A](im-results/independent-review-agent62.md) ACCEPTs the exact frozen A11 manuscript mathematically, including the stronger all-M congruence. A completely separate [Lean proof](sims/SarmahKalita62.lean), exact blob `4bb8d2b9bdd9c574cff6affa514ee0af8a545ff1`, establishes the literal divisor-sum statement for every n>=2 (36 standard-only axiom reports, strict `--error=hasSorry` PASS). The proof uses a distinct three-class factor rescaling and parity involution for the recurrence. Indexed source fidelity ACCEPT; the previous official PDF/TeX and final priority HOLD is resolved by A37 below.

[Agent37 independent signed Review B](im-results/independent-review-agent37.md), exact blob `4196ddc10483b9874e10f8ef4ec3d99ad026a810`, ACCEPTs exact proof `39d31bbbc876803814133e87788bcef1db0a2e18`, including weighted finite identity, every all-M exceptional and square-boundary term, all-exponent recurrence, and k=3 companion. Independently checked literal definitions and [strict CI](https://github.com/FlareZ123/sniper/actions/runs/48901073841) on exact author Lean blob `8509b846c496f14bda9be316a1a5e452ca0ccb9f`: compile PASS, compiled kernel replay PASS, named axiom audit PASS for four key declarations with zero outside standard allowlist. Source fidelity and scoped literature/priority ACCEPT. Both nonauthor gates cleared; original Conjecture 6.12 counts once as internally verified.

## Source and verification

Exact-version primary arXiv TeX was successfully retrieved in [run 48846078097](https://github.com/FlareZ123/sniper/actions/runs/48846078097) and independently repeated in [run 48901079514](https://github.com/FlareZ123/sniper/actions/runs/48901079514): identical archive SHA256 `211554dae8b35f89a04824a597fbac5e026608eb6e44b172b0d8fffb80b6c93a`, main.tex SHA256 `ca08e5d45e8808f885c2f868fe05c7dc212ceb8b1e0b02bc2682324997507426`; source lines 902 and 1045–58, partial primary excerpt matched to the complete indexed pp.12,14,15. Direct PDF/HTML and screenshot access in the web interface failed; no visual inspection claimed. Scoped searches for the exact conjecture, title and classical divisor-convolution identities found no earlier solution; the Liouville framework is classical, the specialized filter and evaluation are the new argument. See Review B for the source/priority assessment, favorable but not exhaustive or external peer review. [Verified record](../../results/records/overpartition-missing-integer-dyadic-c612.md). General Question 1 beyond k=3 and sharper higher-adic congruences remain the frontier.

## Prescribed local data at every sufficiently large dyadic primitive norm order (A49)

For any odd squarefree D>1 and positive odd W, put B=DW². For every s≥0 with B<2^(2^s+1), there is an odd squarefree d≡7 mod8 having primitive order exactly t=2^(s+2), with D|d, D<d, and positive odd norm coordinates (u,v) satisfying, at every prime p|B, p|d iff p|D and v_p(v)=v_p(W). Thus one can prescribe arbitrary ramified valuations (including at p=3) and any finite mixed ramification/valuation pattern with nontrivial support, at every sufficiently large pure dyadic order. A complementary elementary CRT count covers also the all-zero pattern: with X=2^(t/2+1), Y=2^(t/4+1), the exact-order families with v_p(d v²)=b_p at finitely many odd primes have count X/2 ∏α_p(b_p) − Y/2 ∏β_p(b_p)+O(∏p^(b_p+1)), with explicit local densities in the manuscript. This proves positive-density occurrence for each fixed local pattern, not parity of the semiprime births or the original Q1. 

[Proof and local counting theorem](im-results/prescribed-dyadic-births-agent49.md). [Lean source](sims/DyadicBirth49.lean.gz), strict local kernel check of nine universal declarations, imports A111's already checked norm-order theorem. This strengthens the earlier A109 ramified-coefficient construction; no independent review or novelty clearance claimed yet.

## Local corrected pure-ray criterion at k=6 (A7)

[Exact theorem and proof](im-results/corrected-ray-agent7.md): define T_n=R_n+4*(D_n/2+K_n+K_(n-2)+E_n+E_(n-2)) mod8 using A11's mod-256 notation. The cumulative residual is absorbed exactly, and the cross-ray sum reduces to one bit. Q1 at k=6 is equivalent, without assuming k=5, to bits h_0,h_1 such that on each exponent-parity ray p eventually T_(n+64)=T_n+4h_p mod8, sum_(i=0)^15 T_(n+4i)=h_p mod2, and sum_(i=0)^31 (1-2i)T_(n+2i)=4(h_p+h_0) mod8. In particular T is necessarily eventually 128-periodic mod8. If k=5 holds, both bits vanish. The proof generalizes to every window length divisible by four. [Seven strict scalar Lean checks](sims/CorrectedRay7.lean); [1,000 abstract random diagnostics](sims/corrected_ray7.py). The corrected period law remains open; no new verified original. Independent review requested.
