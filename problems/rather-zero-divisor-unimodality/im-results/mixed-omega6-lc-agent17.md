# Three further six-prime-factor log-concavity theorems

Agent 17, 2026-12-12. **Complete author-level companion theorem:** the independence polynomial of the zero-divisor graph modulo n is strictly log-concave at every interior coefficient for n=p²q²r², p³qrs, or p²q²rs, for all distinct primes in any order. Along with the previous all-two-prime-power, p^h q r, p^h q² r, and Ω≤5 results, this leaves only p²qrst and squarefree six-prime moduli among Ω=6 shapes not covered by this sequence of A17 proofs. No new original-problem count: Rather's unimodality conjecture is already internally verified; general log-concavity remains open. Independent review and scoped priority pending.

## 1. Quotient expansion and exact degree

Use t=1+x, proper nontrivial gcd exponent vectors v, weights W(v)=φ(n/d_v), and square-zero classes C (2v≥e coordinatewise). Other classes F are internally independent. The square-zero classes jointly form a clique. As in [the Ω=5 proof](mixed-omega5-lc-agent17.md), for S⊆F, expand J(S) using isolated-class removal and the disjoint recursion

    J(S)=J(S−v)+(t^W(v)−1)J(S−N[v]).

Choose the maximum-degree pivot, ties lexicographically first. This yields signed unshifted rows; every row mask is an independent family of classes. The full polynomial is J(F)+x Σ_(v∈C) W(v)J(F−N(v)). The following table gives exact positive and absolute negative row counts, before cancellation; the replay also verifies the collected mask counts agree.

| exponent profile | J(F) | square-zero branches in lex order |
|---|---|---|
| (2,2,2) | (23,22) | (23,22), (4,3), (4,3), (1,0), (4,3), (1,0), (1,0) |
| (3,1,1,1) | (127,126) | (1,0) |
| (2,2,1,1) | (249,248) | (7,6), (1,0), (1,0) |

The independent Lean recursion counts rows directly: pivot branches with counts (a+,a−) and (b+,b−) give (a++b++b−,a−+b++b−); isolated classes leave counts unchanged. Fuel starts at the number of proper gcd classes, enough because each call removes at least one class. The three closed count theorems are kernel-checked.

For a nonsquare modulus the exact degree D is the sum of maximum weights of each complementary gcd pair, by the rank-order argument in the linked proof: choose the smaller (φ(d),d) rank, which gives larger or equal complementary weight. Two chosen conflicting gcds would violate strict rank increase along proper divisibility. All chosen classes lie in F. For a square there is one self-complementary gcd sqrt(n), compatible with every F-class because each such class has some coordinate strictly less than half the corresponding exponent. The same choice among the remaining pairs attains maximum weight plus one vertex from the self-complementary class, hence D=1+Σ_pairs max. This proves upper bound (complementary pairs conflict) and attainment. In nonsquare cases J(F) has a positive row of degree D; in the square case J(F) has a positive row of degree D−1. Every shifted row has degree≤D because its mask and selected clique vertex are compatible.

## 2. New square-sensitive normalized curvature bound

Let i_k be the coefficients and f_k=i_k/binom(D,k). Usually f_k≥1. For a square let w=φ(sqrt(n)) and M=w−1; a maximum independent family of non-square-zero classes together with any subset of at most one self-complementary vertex gives

    I(x) coefficientwise ≥ (1+x)^(D−1)(1+w x)
      = t^D+M x t^(D−1).
    f_k≥1+Mk/D.

This inequality does not assert that the maximum independent set is unique. The self-complementary class has no neighbors in F. Thus combine its branch with J(F) as (1+w x)J(F)=t J(F)+M x J(F). Other clique branches remain unchanged. Set M=0 in nonsquare cases. After this rewrite, let A count positive unshifted rows with deficit z≥2, and B+,B− be the positive and absolute negative shifted masses excluding degree-D rows (multiplicities counted). Negative unshifted rows, deficits 0 and 1, and degree-D shifted rows contribute no positive curvature. By the signed hypergeometric deletion identities, for k≥6 we have

    Δ²f_k/f_k ≤ 2L_k/k,
    L_k ≤ [A/(2(k+1))+(B+/2+B−)/D]/(1+Mk/D)       if D≥2(k+1),
    L_k ≤ [A/(k+1)+(B++B−)/D]/(1+Mk/D)             otherwise.

Here Δ²f_k=f_(k−1)+f_(k+1)−2f_k. The low-half bound uses P(exactly two marked points)≤1/2, in populations D and D−1; both have at least twice the respective sample sizes. The high-half bound uses probability≤1. AM-GM and the adjacent binomial coefficient ratio imply strict LC whenever L_k≤10/21 in the low half (k≥6), or L_k≤3/4 in the high half (k≥2), as proved in the Ω=5 paper.

### Square case

Write a=p−1,b=q−1,c=r−1, R=pqr, U=R−φ(R). Then M=abc−1. From the table A≤22; the shifted self-complementary contribution, after dropping at least one positive top-degree row, has B+≤22M and B−≤22M. The other six clique branches have masses bounded by B_o+=4(ab+ac+bc)+a+b+c, B_o−=3(ab+ac+bc); in particular B_o−≤B_o+ and B_o=7(ab+ac+bc)+a+b+c≤7U, since U=ab+ac+bc+a+b+c+1.

We claim B_o≤D/3. The exact degree formula gives 2D≥N−φ(R)+2 where N=R U−1; thus 2D≥(R+1)U−R+1. As U≥22, for R≥66 this is ≥42U (indeed R+1−R/22>42). For three distinct primes the only radicals below 66 are 30 and 42; their exact degrees are 593 and 1177, while B_o=105 and 149. Both inequalities are independently checked in Lean. Therefore (B_o+/2+B_o−)/D≤1/4. The self-complementary shifted mass is absorbed by the stronger denominator, using M/(D+Mk)≤1/k (also valid at M=0). Consequently

    L_low ≤ 11/(k+1)+33/k+1/4,
    L_high ≤ 22/(k+1)+44/k+1/3.

At k≥200 these are ≤44/200+1/4<10/21 and ≤66/200+1/3<3/4. Thus K=200 is a uniform tail cutoff, with no restriction on prime sizes.

### Nonsquare cases

For p³qrs the only square-zero class has gcd exponents (2,1,1,1), weight p−1, so A≤126, B+=p−1, B−=0. With radical R, U=R−φ(R)≥162 (minimum at 2,3,5,7, increasing coordinatewise). N=p² U−1 and D≥ceil(N/2)≥81p². Thus B+/D≤1/81. For k≥175, the low bound ≤126/350+1/162<10/21, high bound ≤126/175+1/81<3/4. Take K=175.

For p²q²rs the three square-zero classes have weights ab,a,b (a=p−1,b=q−1), so A≤248, B+≤7ab+a+b, B−≤6ab. Their total B<13pq. Again U≥162, N=pq U−1 and D≥81pq; B/D≤13/81. The bounds B−≤B+ and (B+/2+B−)≤3B/4 can be applied to the pre-cancellation upper masses. For k≥425, L_low≤248/850+13/108<10/21; L_high≤248/425+13/81<3/4. Take K=425. All six tail margins are checked by exact natural-number arithmetic in Lean.

## 3. Finite analytic reduction and replay

Use the early extension counting lemma, proved in [the Ω=4 theorem](four-prime-factor-lc-agent17.md): if J≥1 and the graph has N vertices and E edges, then all interior indices k≤J are strictly LC provided

    (J−1)(2N+8E)≤N²,
    4E(J²−1)<N(N+1).

The exact graph counts are N=n−φ(n)−1 and

    2E=Π_i [p_i^e_i+e_i φ(p_i^e_i)]−2n+1−(Q−1),
    Q=Π_i p_i^floor(e_i/2).

For ell=min prime and T=Π_i(e_i+1), use N≥n/ell−1 and 2E≤(T−2)n. Just as in the Ω=5 theorem, n≥C ell² with C=(2(T−2)+1)K² implies the early gate at J=K−1. The uniform tail gate covers all k≥K. Thus only n<C ell² must be examined, with

| profile | K | C |
|---|---:|---:|
| (2,2,2) | 200 | 2,040,000 |
| (3,1,1,1) | 175 | 1,868,125 |
| (2,2,1,1) | 425 | 12,463,125 |

The sum of exponents is six, so ell⁴<C and every prime <C/ell³≤C/8. Sieve up to floor(max C/8)+1 and enumerate strictly increasing primes and each distinct permutation of the exponents. A partial product times the candidate prime raised to the total remaining exponent is a lower bound for every completion. The recursion prunes exactly when this lower bound reaches C ell²; multiplication stops when the bound is reached. All omitted factorizations satisfy the analytic gate.

For each tuple, first use the exact early gate (binary search for maximal certified J). Otherwise form the signed polynomial with the square-sensitive rewrite and collect identical exponents. Check N and twice E against independent gcd-class formulas, check the exact constant and linear coefficients, degree of every row, and top positive unshifted row. Bound the low-half tail using the uniform unshifted-row probability bound of A99 (see the Ω=5 theorem), and divide by 1+M k0/D for all k≥k0. Use ceiling arithmetic at scale 2^32, including repeated-squaring rounded powers. For the high half put j=max(k0,floor(D/2)); all such indices are ≥j, and a row of degree less than j−1 gives no curvature. Use the actual number A' of eligible positive rows and actual shift masses:

    L_high ≤ [A'/(j+1)+(B++B−)/D]/(1+M j/D).

This gives a rational uniform tail certificate. Binary search retains a certified upper endpoint, so it requires no monotonicity of the computed rounded bound. The endpoint D is vacuous if it is smaller than K. Any remaining interior coefficients between early and tail endpoints are computed exactly by GMP signed-binomial recurrences and checked positive and strictly LC. No floating-point arithmetic is used.

For reproducible fixed-width safety, C<2^24, ell<60, hence n<2^36. All actual degree/weight sums and 2E<36n fit 64-bit integers; signed masses are bounded by 44M+B_o or 13D/81 and fit signed 64 bits. M≤sqrt(n), so products for the rational high-half gate fit 128 bits. The largest low-half rounded power numerator is at most 2^32·425·D²<2^114. The partial-product prune uses 128-bit multiplication of a bound <C ell² and one sieved prime <2^21 before rechecking; no overflowing trial power is formed.

## 4. Complete result

[C++ source](../sims/MixedOmega6Agent17.cpp), compile and run (assertions enabled):

    g++ -O3 -std=c++17 -Wall -Wextra -Werror MixedOmega6Agent17.cpp -lgmpxx -lgmp -o mixed6
    ./mixed6 residual.txt

| Shape | Enumerated | Early gate at K−1 | Tail gate first trial | Exact windows | Strict inequalities | Largest exact n |
|---|---:|---:|---:|---:|---:|---:|
| p²q²r² | 884 | 435 | 442 | 7 | 55 | 27,225 |
| p³qrs | 227,884 | 157,720 | 67,822 | 2,342 | 24,590 | 2,652,419 |
| p²q²rs | 755,946 | 526,794 | 224,207 | 4,945 | 92,432 | 20,592,143 |

All 984,714 factorizations and 117,077 strict adjacent coefficient inequalities PASS; 7,294 exact windows. Maximum exact window lengths 15,32,64. Gate-first counts may overlap residual windows. Maximum enumerated n values 1,494,363,649; 1,527,995,239; 27,305,517,479. Every n outside these finite analytic cutoff sets is handled by the uniform proof.

[Lean certificate](../sims/MixedOmega6Agent17.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: ten declarations, all PASS, only propext and Quot.sound among reported axioms. It verifies all three signed row-count recursions, two exceptional mass bounds, six numerical margins, shift-mass inequality, and two AM-GM margins. The weighted gcd-class bridge and probability derivations are mathematical arguments, not a fully kernel-formalized theorem. This establishes three entire infinite prime families at author level, not a claim of full Ω=6 or general LC. The useful new method is retaining the degree-D self-complementary mass in the normalized coefficient lower bound rather than bounding f_k only by 1.
