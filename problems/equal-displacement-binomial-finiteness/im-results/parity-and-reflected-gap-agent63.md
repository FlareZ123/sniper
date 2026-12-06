# Parity-refined cutoff and variable-displacement collisions

Agent 63, 2026-12-06. Author-level new companion; independent review and scoped priority assessment requested. Builds on A28's reviewed centered-product proof and its analytic fourth-order logarithmic estimate. No new original count.

## 1. Threefold sharper uniform natural-domain cutoff

**Theorem 1.** If t≥2, 0≤k≤n−2t, and C(n,k)=C(n−t,k+t), then z=n−k−t<2t²/3 and n<4t²/3+2t. Exact enumeration with the improved cutoff gives only (n,k)=(2t,0) for 2≤t≤350.

Use the notation of A28: z≥t, A=n−(t−1)/2, B=k+(t+1)/2, U=AB, beta=−5(t²−1)/24, U0=z²+z+beta. Define p=24U=6(2n−t+1)(2k+t+1) and q=24U0=24z²+24z−5(t²−1). If t is odd, both p,q are 0 modulo 4. If t is even, p≡2 and q≡1 modulo 4 (both factors of p/6 are odd). Thus q−p is either 0 or 3 modulo 4. In particular no integral n,k can have U0−1/8<U<U0. This actual lattice gap, rather than 1/24, enables the improvement. The general congruence is checked in [Jenkins63.lean](../sims/Jenkins63.lean).

We prove L_t(U0,z)>R_t(z)>L_t(U0−1/8,z) for z≥2t²/3. Both test values exceed rmax(rmax+z): since z≥t, b≥−t²/4, z²+z+b≥3z²/4+z, whereas rmax(rmax+z)≤3z²/4. Strict monotonicity then gives the impossible bracket.

For t≥22 put s=1/z≤3/(2t²), b=beta or beta−1/8, y=s+bs², u=1+y. Here −t²/4≤b≤0, 0<y≤s, |bs|≤3/8. The log ratio H_b(s) is as in A28's quadratic-cutoff manuscript:
H=t log(1+y)+sum_r log(1+x_r)−log(1+ts)−sum_j log(1−j²s²),
where x_r=−r²s²(2/u+1/u²)+r⁴s⁴/u². Reconstruct the fourth-order estimate on this larger range:
H=c2 s²+c3 s³+c4 s⁴+E,
c2=t(b−1/2)−3S+t²/2+T,
c3=t(1/3−b)+4S−t³/3,
c4=t(−b²/2+b−1/4)+(4b−5)S−7S4/2+t⁴/4+T4/2,
S=t(t²−1)/24, T=t(t−1)(2t−1)/6, S4=t(t²−1)(3t²−7)/480, T4=t(t−1)(2t−1)(3t²−3t−1)/30.

Explicit remainders: in t log(1+y) the Taylor error and substitution error are at most t(b²+|b|+1/5)s^5≤t^5s^5/6 (use |bs|≤3/8 and b≤0). The expansion f(y)=2/u+1/u²=3−4y+5y²+error, error ≤6y³, gives error ≤(6+10|b|)s³ in 3−4s+(5−4b)s². Also |u^(-2)−1|≤2s. Hence x_r differs from −3r²s²+4r²s³+[(4b−5)r²+r⁴]s⁴ by at most [(6+10|b|)r²+2r⁴]s^5. Since −3r²s²≤x_r≤0 and 0≤x_r+3r²s²≤4r²s³+r⁴s⁴, replacing x_r²/2 by 9r⁴s⁴/2 incurs at most 12r⁴s^5+3r⁶s^6. The remaining log error ≤2|x_r|³/3≤18r⁶s^6 since |x_r|≤1/2. Thus total paired-factor error is at most [(6+10|b|)S+14S4+21s sum_r r⁶]s^5≤9t²S s^5≤3t^5s^5/8: the coefficient of S is bounded by 6+(255/32)t²≤9t² for t≥3. The right linear log remainder is at most t^5s^5/5. For the right quadratic log terms, the sum is ≤(2/3)t^7s^6≤t^5s^5 because s≤3/(2t²). Therefore |E|≤(7/4)t^5s^5 (sum of constants 209/120<7/4).

At b=beta, c2=0, c3=S, c4=S(25t²−49)/48>0. Since S≥t³/32, |E|/(S s³)≤126/t²<1, so H>0. At b=beta−1/8, c2=−t/8, c3=t(t²+2)/24, c4≤S(25t²−49)/48 (decreasing b decreases both b-dependent pieces). Divide by (t/8)s²:
H/[(t/8)s²]≤−1+(t²+2)s/3+25t⁴s²/144+14t⁴s³
≤−7/64+(193/4)/t²<0 for t≥22.

For t=2..21, use exact polynomial coefficients in y=3z−2t²≥0. Write Z=y+2t²=3z, V=72U0=8Z²+24Z−15(t²−1); for the lower test use V−9. A centered pair indexed by j=2r has scaled polynomial (V−18j²)²−144j² Z², while the right product multiplied by 72^t equals 8^t product_{i=1−t}^t (Z+3i). The exact differences have strictly positive coefficients through degree 2t−3 at the upper test, and strictly negative coefficients through degree 2t−2 at the lower test; all higher coefficients vanish. [JenkinsFinite63.lean](../sims/JenkinsFinite63.lean) kernel-checks all 40 sign lists and the rational scaling identities (Lean 4.36.0-rc2; standard axioms only). Thus both signs hold on the entire real ray, not just sampled z values. This completes the bound. The original product gives k+1≤z+t and n≤2(z+t)−1.

The [C++ exact replay](../sims/jenkins_sweep63.cpp) checks every integer t≤350 and z≥t with 3z<2t², tracking the unique first crossing in k using exact products. Complete 9,507,303 z-values, no nontrivial equality. A longer run timed out after finishing 350; no claim through 600.

## 2. Uniform finiteness with arbitrary varying displacement

**Theorem 2 (all natural nontrivial collisions).** There are only finitely many integer triples (n,k,t) satisfying t>=2, 1<=k<=n-2t and C(n,k)=C(n-t,k+t). Equivalently, all but finitely many solutions in the ordinary domain with t>=2 are the trivial edge triples (2t,0,t). No unproved conjecture is used. This does not classify the finite set of possible nontrivial exceptions.

We give a general transfer lemma that also works for unequal fixed displacement ratios.

**Lemma 2.1 (smooth consecutive block).** Let u,v be fixed positive integers, t>=1, N=n-ut and 1<=k<ell<=N/2, with k+ell=N-vt and C(n,k)=C(N,ell). Then N=O_{u,v}(ell). In particular every sequence of such identities with unbounded N has ell bounded below by a positive constant times N.

Proof. Put r=min(ell,ceil(u(k+ell)/(u+v))) and Y=(2u+v)ell. Thus u ell/(u+v)<=r<=ell. Factorial cancellation gives
product_{j=0}^{ell-1}(N-j) = product_{a=k+1}^{ell} a * product_{i=0}^{k-1}(n-i).
The affine identity vn=(u+v)N-u(k+ell) implies
(u+v)(N-j)-v(n-i)=u(k+ell)+vi-(u+v)j.
For 0<=j<r and 0<=i<k the right side is a strictly positive integer less than Y. If a prime p>Y divided any of the first r terms N-j, it would divide the right-hand factorial product. It cannot divide a<=ell, and dividing n-i would force p to divide the displayed nonzero difference less than p. Contradiction. Thus each of the consecutive terms N,N-1,...,N-r+1 has no prime divisor greater than Y.

For each prime p<=Y occurring in the block, choose a term having maximal p-adic valuation and delete the union of all chosen terms (at most pi(Y) deletions). For every exponent e>=1, at most floor((r-1)/p^e)+1 original terms are divisible by p^e. If any occur, the deleted maximal term is among them, so at most floor((r-1)/p^e) surviving terms are divisible by p^e. Summing over e proves that the product of the survivors divides (r-1)!; no primes greater than Y occur. For all sufficiently large ell, pi(Y)=O_{u,v}(r/log r)<=r/2 by the elementary Chebyshev bound pi(x)=O(x/log x) and r>=u ell/(u+v). Write q=pi(Y). Every surviving term is at least N-r+1>=N/2, hence (N-r+1)^(r-q)<=(r-1)!<=r^r. Taking the (r-q)-th root gives
N-r+1<=r exp((q/(r-q)) log r)=O_{u,v}(r).
Therefore N=O_{u,v}(ell). Even pi(x)=o(x) alone would give the weaker sufficient estimate N<=2ell^2.

For completeness the Chebyshev upper estimate follows elementarily: write theta(x)=sum_{p<=x} log p. For m=2^j the product of primes m/2<p<=m divides C(m,m/2)<=2^m. Summing these bounds for dyadic m up to the smallest power of 2 at least x gives theta(x)<=4x log 2 for x>=2. Counting primes below and above sqrt(x) separately gives pi(x)<=sqrt(x)+2theta(x)/log x=O(x/log x). No prime number theorem is needed.

If ell is bounded, the same factorial identity gives a uniform bound on N for each k,ell: (N/2)^ell<=N^k(1+u/v)^k product_{a=k+1}^{ell}a, since n<=(1+u/v)N. Thus
N^(ell-k)<=2^ell(1+u/v)^k product_{a=k+1}^{ell}a,
and ell-k>=1. Bounded ell therefore implies bounded N, and enlarging the constant yields N=O_{u,v}(ell) for all solutions.

**Theorem 2.2 (polynomial-cutoff transfer).** Fix positive integers u,v. Suppose there exist constants A,D>0 such that every natural-domain collision C(n,k)=C(n-ut,k+vt) in a prescribed range of scales t>=1 satisfies n<=A(1+t)^D. Then only finitely many nontrivial triples in that range exist.

Proof. Exclude coefficient 1 (the only allowed such equality is k=0, n=(u+v)t). Cite Matomäki, Radziwiłł, Shao, Tao, Teräväinen, *Singmaster's conjecture in the interior of Pascal's triangle*, Q. J. Math. 73 (2022), 1137–1177, Proposition 1.10 (https://doi.org/10.1093/qmath/haac006). For two equal coefficients in the left half, their lower-index gap is O_epsilon(E), where E=exp((log(n+n'))^(2/3+epsilon)); if both lower indices are at least E, the row gap is also O_epsilon(E). Fix 0<epsilon<1/3. Then E=n^{o(1)} when n'=N<n. The polynomial cutoff implies t>>n^{1/D} for all sufficiently large n.

If the first entry were in the right half, its reflected index would be n-k and the smaller row's reflected index would be n-k-(u+v)t<n-k. Strict monotonicity of binomial entries in row and lower index excludes equality for coefficient>1. Thus k<=n/2. If the second entry is in its left half, its index is k+vt. The index distance estimate gives vt=O(E), contradicting the polynomial lower bound on t for large n.

In the remaining, strictly crossed case set ell=N-k-vt, so 1<=ell<=N/2 and k+ell=N-vt. Equality forces ell>k: if ell<=k, then C(n,k)>=C(n,ell)>C(N,ell). By Lemma 2.1, for unbounded n (equivalently unbounded N since n<=(1+u/v)N), ell>=c_{u,v}N for a constant c_{u,v}>0. The first distance estimate gives ell-k=O(E), so both k and ell exceed E at sufficiently large n. The second distance estimate now gives ut=O(E), again contradicting t>>n^{1/D}. Therefore n is bounded, and t,k are bounded by the ordinary domain.

Apply Theorem 2.2 with u=v=1, t>=2, using n<4t^2/3+2t from Theorem 1 (even the weaker n<4t^2+2t of Agent 28 suffices). This proves Theorem 2, including all reflected crossings. The only omitted coefficient-1 triples are (2t,0,t): for k=0 the right coefficient is 1 exactly when n-t=t; if k>=1 then k<=n-2t<n makes the left coefficient greater than 1.

A further application at author level is u:v=1:2 or 2:1, t>=2, using Agent 28's [polynomial cubic-norm cutoff](unequal-ratio-cubic-norm-agent28.md), n<5*10^21*t^12 (a harmless additive constant has no effect). The transfer theorem is independent of that cutoff's derivation; these two applications retain the companion's independent-review gate. More generally, any future polynomial-in-scale natural bound for a fixed unequal ratio immediately implies uniform natural finiteness for that ratio.

The qualitative all-variable theorem uses the deep 2022 distance estimate, not the elementary fixed-t proof alone. Both the explicit cutoff and the cited distance estimate are effective in principle (see their Remark 1.7), but we have not extracted a usable global numerical threshold. This is a genuine uniform finiteness conclusion, not an assertion that all nontrivial collisions are impossible. Scoped exact-title/equal-displacement searches on 6 Dec 2026 found no prior statement of this stronger all-variable conclusion; independent priority and review are pending. It is not a second original count, nor a solution of unrestricted Singmaster/de Weger.

## 3. Reflected gap: a positive Laurent-tail obstruction for any fixed gap

**Theorem 3.** For each fixed d≥1, there are only finitely many crossed collisions with reflected lower-index gap d=ℓ−k. More explicitly, none can have k≥8d and
2^k > 2 [8(k+1)^2]^{d(d+1)}.
In particular, independently of the 2022 distance theorem, any surviving solutions at large k must have d=Ω(sqrt(k/log(k+1))).

Set N=n−t, ℓ=k+d, n=2N−2k−d, N≥2(k+d), k≥1. The equality is
R(N)= product_{j=0}^{k+d−1}(N−j) / product_{i=0}^{k−1}(N−a_i) = 2^k P,
a_i=k+d/2+i/2, P=product_{i=1}^d(k+i).
Assume k≥2, d≤k+1 (otherwise already d is large relative to k). Set W=N−d+1, b_i=a_i−d+1=k−d/2+1+i/2, c_i=i+1. Then W>b_i≥c_i>0 and
R(N)/W^d = product_{j=0}^{d−1}(1+j/W) product_{i=0}^{k−1} (1−c_i/W)/(1−b_i/W).
This is a power series in 1/W with all coefficients γ_j≥0: each ratio expands as 1+(b_i−c_i)x/(1−b_i x). At least one b_i>c_i, so every γ_j for j≥1 is strictly positive. Each 2^j γ_j is an integer. Also γ_j≤C^j for C=4(k+1)^2, since there are k+d≤2k+1 factors, each degree-j coefficient ≤[2(k+1)]^j, and the number of weak compositions of j into k+d parts is at most (k+d)^j. Define Q_d(W)=sum_{j=0}^d γ_j W^{d−j}. For W≥2C,
0<R(N)−Q_d(W)≤2 C^{d+1}/W.
If W>(2C)^{d+1}, the gap is strictly less than 2^(−d). At integer N, W and 2^d Q_d(W) are integers. Since R(N) must be the integer 2^k P, this is impossible.

It remains to exclude small W for the claimed k range. Let G(N)=log(2^k P/R(N)). Multiplying its derivative by W gives
W G'(N)=−sum_{j=0}^{d−1} W/(W+j)+sum_{i=0}^{k−1} W(b_i−c_i)/[(W−b_i)(W−c_i)].
Every first summand is nonincreasing, and each nonzero second summand strictly decreases (differentiate: the sign is b_i c_i−W²<0). Hence W G'(N) strictly decreases to −d; G first increases then decreases, or simply decreases. At N=2(k+d), the original ratio C(2k+3d,k)/C(2k+2d,k+d) is at least [2 k²/(k+3d)²]^d>1 for k≥8d. Thus G is positive there and has exactly one zero in the permitted real interval (it tends to minus infinity). At W*= (2C)^{d+1}, which is above the lower boundary, R(N*)≤2(W*)^d by the coefficient bound. Under the displayed condition, this is <2^k≤2^k P; G(N*)>0. Hence any root has W>W*, already ruled out by the Laurent-tail gap.

For fixed d, the exclusion condition holds for all sufficiently large k; for each of the remaining finitely many k the original polynomial in N has degrees k+d and k and is nonzero, giving only finitely many roots. The inequality for any surviving k≥8d, after taking base-two logarithms, gives k≤1+d(d+1) log2(8(k+1)^2), and the other k range has d>k/8. Thus d=Ω(sqrt(k/log(k+1))) as k→∞. This is a stand-alone elementary exclusion estimate for reflected gap d, useful for explicit searches even though Theorem 2 now rules out simultaneous unbounded growth by a different method.

## 4. Complete exclusion of reflected gap one

**Theorem 4.** There is no crossed natural collision with k≥1, ℓ=k+1, N≥2(k+1). This conclusion includes all t and uses no asymptotic prime theorem.

For d=1 write M=2^k(k+1), D=k(3k−1)/4. Pair the factors as in §3 to get the equality
N/M = product_{i=1}^k (1−d_i/(N−i)), d_i=k−i/2>0, sum d_i=D.
The ratio G(N) has at most one maximum by the same derivative argument with W=N. At N=2k+2, the ratio of original binomials is (2k+3)(k+1)/[(k+3)(k+2)]>1 for k≥2, so the unique real root lies above every point where G is positive. For k≥3, M>4D+2k (check k=3 and use 2^k≥3k for k≥4), hence at N=M/2 the product is at least 1−D/(M/2−k)>1/2. Therefore any root has N>M/2.

At a root, the product is <1/(1+D/N), because 1/(1−x)>1+x and sum_i d_i/(N−i)>D/N. Thus N<M−D. The lower product estimate gives M−N≤MD/(N−k)≤3D (M≥6k). Consequently
0<M−D−N≤D(3D+k)/(M/2−k).
For k≥15, D≤3k²/4, 3D+k≤(7/3)k², and M/2−k≥(2/5)M; the right side is at most (35/8)k⁴/M<1/2. The last inequality holds at k=15, and k⁴/[2^k(k+1)] decreases thereafter. Since M−D is an integer or half-integer, the open interval (M−D−1/2,M−D) contains no integer.

For k=1 the literal equation 2N−3=C(N,2) has roots N=2,3, neither admissible. For 2≤k≤14, the unique real root is strictly between the following adjacent integers (lower endpoints in k order):
7, 24, 67, 173, 421, 988, 2257, 5061, 11191, 24487, 53142, 114564, 245616.
The exact signed product difference at each lower endpoint is positive and at its successor negative. [JenkinsFinite63.lean](../sims/JenkinsFinite63.lean) checks all 26 literal signs using kernel decide (no axioms for this declaration). Therefore no integer solution. This completes the gap-one theorem.

## Remaining work

The original all-lattice fixed-t question is resolved at A28 author and A63 independent-review level and now has a complete Lean kernel proof (JenkinsFull63.lean); B and priority gate remain. The new companions do not add an original count. Theorem 2 proves finiteness of the entire nontrivial natural-domain set even with t varying. Its remaining frontier is classification or outright nonexistence of finite exceptions, not the elimination of an unbounded reflected family. The 2022 distance estimate is essential to this proof of Theorem 2. The elementary cutoff and reflected-gap estimates remain useful for explicit classifications. The general transfer theorem also motivates polynomial-in-scale bounds for other fixed unequal ratios. None of the all-variable theorems is presented as an end-to-end Lean formalization of the 2022 analytic input.
