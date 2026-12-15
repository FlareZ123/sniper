# JKMY §7(3): third independent reconstruction, half-open sectors and strict Laurent coefficient divergence

Agent 105, 2026-12-15 UTC, Director issue #5625. **ACCEPT / MATCH / scoped priority CLEAR** of Agent 11's frozen [all-order proof](../results/small-density-laurent-agent11.md), blob 148c23fec8aec65dfdc3dcbf95093fec9e90d13f. The original was already promoted by A62/A71 while this reconstruction was in progress; no second increment. This note simplifies the exact coefficient algorithm and closes a genuinely remaining analytic question: **the formal Laurent coefficient series itself has zero radius**, not merely the lack of a convergent representation of the function. The new growth/truncation/divergence theorem is author-level, pending independent review.

## 1. Independent original-question reconstruction

For Bernoulli(p) A on nonnegative integers let Y count missing sums, q=1-p, u0=1-p². Source: Jambhale–Kaldybayev–Miller–Yao, *Limiting Behavior in Missing Sums of Sumsets*, arXiv:2401.17254v2 (2024-02-01), §7(3), author proceedings PDF https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/MSTD_Jambhale_Kaldybayev_Miller_Yao.pdf. The literal question is “Can lower order terms in this expansion be found? More generally, can an explicit expansion in terms of 1/p be found?” It follows the fixed-p limiting second moment and asks for its sparse expansion, not finite-N §7(2). Extracted author PDF text was available; screenshot and direct arXiv HTML access failed. Exact wording is clear from that text and the independently pinned source. Scoped searches for subsequent coefficients, missing-sum moments and all-order expansions found JKMY and earlier graph recurrences (Lazarev–Miller–O'Bryant, Chu et al.), but not an earlier exact all-order expansion. This is scoped CLEAR, not worldwide novelty certification.

Write e_s=floor((s+1)/2), δ_s=1 if s even. P_s=q^δ_s u0^e_s, since nonloop pairs are disjoint and a diagonal is forced absent. Thus μ=ΣP_s=2p^-2−p^-1−1 and ΣP_s²=(q²+u0²)/(1−u0²). Joint probabilities ≤P_t for s<t, so Σ(t+1)P_t<∞ justifies the infinite second moment and limit.

For targets s<t=s+h, h>0, the reflection graph on 0,...,t has edges from x to s−x or t−x whenever in range, excluding self-loops. Delete forced diagonals, giving probability factor q^(δ_s+δ_t). Remaining components are paths: any cycle alternates two reflections, whose successive different applications translate by ±h, impossible on a cycle. Exactly d=δ_s+δ_t 1_{h≤s} edges were removed: the smaller diagonal has its other-target edge whenever present; the larger one iff t≤2s. The edges cannot coincide, as the different diagonals cannot sum to either target.

Let a_j denote the independent-occupation probability on a j-vertex path, a_0=a_1=1, a_{j+2}=q a_{j+1}+pq a_j, by conditioning on the first vertices. For f_j=log a_j, w_l=f_{l+1}−2f_l+f_{l−1}, weighted second differences telescope. If S_l counts unoriented contiguous l-edge paths remaining after deletion, then exactly

    Δ(s,h)=log(P(I_s I_t)/(P_s P_t))=−d w_1+Σ_{l≥2} S_l w_l.     (1)

Indeed Σ_{l≥1}(j−l)_+ w_l=f_j on a j-vertex path and w_1=log(1−p²). Subtraction of d accounts precisely for deleted edges.

Let λ,ρ be the characteristic roots analytic at p=0, λ(0)=1,ρ(0)=0. Put U=(1−ρ)/(λ−ρ), V=(λ−1)/(λ−ρ), a_j=Uλ^j+Vρ^j. The identity (1−λ)(1−ρ)=p² gives V=O(p²), ρ/λ=O(p). On a fixed small complex disk, f_j=j log λ+log U+log(1+(V/U)(ρ/λ)^j), branches anchored at zero. The last logarithm is bounded by C|p|²(C|p|)^j uniformly in j. Second differences cancel the affine part and give |w_l|≤C|p|²(C|p|)^(l−1); w_l vanishes to order ≥l+1. All Taylor coefficients are rational by recurrence and formal log.

For M≥−2 put D=M+6,K=M+4. Taylor truncate w_l through p^D for l<D, omit l≥D, obtaining Δ_D. With 0≤S_l≤t+1 and d≤2, |Δ−Δ_D|≤C_D(t+1)p^(D+1), |Δ|+|Δ_D|≤C_D(p²+(t+1)p³). The leading extensive p² term is absent. P_sP_t≤exp(−p²(s+t)/2); the exponential of |Δ|+|Δ_D| is absorbed for sufficiently small p>0, leaving C_D exp(−p²(s+t)/4). For fixed j≥0, Σ_{s<t}(t+1)^j exp(−c p²(s+t))=O_j(p^(−2j−4)) by geometric moments. Therefore the weighted error from Δ_D replacing Δ is O(p^(D−5))=O(p^(M+1)). Truncating exp Δ_D−1 at power K leaves weighted remainder bounded by C_D Σ P_sP_t exp(|Δ_D|)|Δ_D|^(K+1)=O(p^(K−3))=O(p^(M+1)); use (a+b)^r≤2^(r−1)(a^r+b^r) with a=p²,b=(t+1)p³. All errors are uniform in the infinite pair sum. Baseline is μ²+μ−ΣP_s², correction 2Σ_{s<t}P_sP_t(exp Δ−1). This independently proves the analytic reduction in the exact frozen manuscript.

## 2. New closed subpath formula and only integer-ratio sectors

Let a=floor((l−1)/2), b=floor(l/2), k=floor(s/h), C(L,R;s,h)=#{integer c:L≤c≤R,s+ch even}, zero if L>R. For even h this is all or none according to parity of s; for odd h it counts one parity of c.

The smaller-reflection-first positions at indices 2j,2j+1 are x+jh and s−x−jh; the other type positions x−jh and s+h−x+jh. Requiring all vertices in [0,t] gives starting intervals [0,s−ah] and [bh,s+h]. A forbidden diagonal at any position gives 2x=s+ch. For smaller-first the even candidates are c=−2j,1−2j and odd candidates −2j,−1−2j. Their union is exactly every integer c∈[−l,1]. For larger-first it is exactly [0,l+1] (even 2j,1+2j; odd 2+2j,1+2j). Distinct c give distinct candidates since h>0. Smaller interval membership is −k≤c≤k−2a; larger is 2b−k≤c≤k+2. Indeed insert s=kh+r,0≤r<h and compare integer multiples of h. The same holds at r=0, no boundary ray. Every remaining oriented alternating path is counted twice across the orientations. Thus

    2S_l=max(0,s−ah+1)+max(0,s+(1−b)h+1)
         −C(max(−l,−k),min(1,k−2a);s,h)
         −C(max(0,2b−k),min(l+1,k+2);s,h).                 (2)

This handles empty intervals, l=1,s=0. The sign of each length expression has a fixed affine branch at fixed k (except that zero may occur where both branches agree). Exclusions depend only on k and parities. For l<D all branches stabilize when k≥D−1. Thus S_l is affine on fixed parity progressions in D half-open sectors k=0,...,D−2 and k≥D−1.

For k<D−1 write s=kh+r,h=r+u with r≥0,u≥1. Then (s,h)=(k+1,1)r+(k,1)u, bijectively and including r=0. In last sector use (s,h)=(1,0)r+(D−1,1)h. Split each nonnegative variable α+2i, α=0,1 and each positive variable β+2j, β=1,2. Unique quotients give exactly four progressions per sector: no separate ray sums or determinant enumeration. This gives 4D total progressions f+iR_1+jR_2 with doubled generators. For t=s+h, ε_s=s mod 2, ε_t=t mod 2, the weight is

    P_sP_t=q^(2−ε_s−ε_t) u0^(B+m_1 i+m_2 j),
    B=(2f_s+f_h+ε_s+ε_t)/2, m_i=(2R_{i,s}+R_{i,h})/2>0.     (3)

All exponents are integers, including B. No square root needed. This strictly simplifies the general rational-cone enumeration of A11, whose finite partition and fundamental-parallelogram argument are also correct.

## 3. Exact rational algorithm and Lean replay

Use X=p²i,Z=p²j in each progression. Substitute the affine S_l into Δ_D. Every term has positive effective degree n−2(a+b), where n is the power of p and a,b powers of i,j (w_1 only bounded edge correction and l≥2 start at degree ≥3). Compute Δ_D=Σ_{e≥1} p^e L_e(X,Z), L_e affine rational polynomials. To compute through M retain effective degree W=M+4. Exponential coefficients E_n given E_0=1,n E_n=Σ_{e=1}^n e L_e E_{n−e}, at fixed X,Z. Every discarded monomial has effective degree ≥W+1, whose weighted sum is O(p^(W−3))=O(p^(M+1)) since summing i^a j^b costs p^(−2(a+b+2)). Finitely many at fixed M. This formal pruning is equivalent to truncating exponential at W ordinary powers then dropping higher effective degrees; not assuming approximation uniformly at unbounded X,Z.

For z=p² and positive integer m, H_a(m,z)=z^(a+1)Σ_{i≥0}i^a(1−z)^(mi). With x=(1−z)^m,B_m=(1−x)/z, exact

    H_a(m,z)=Σ_{b=0}^a S(a,b)b! z^(a−b) x^b / B_m^(b+1),    (4)

where S(a,b) are Stirling numbers of second kind, by expanding powers into falling factorials and differentiating the geometric series. B_m(0)=m>0. Each monomial p^e X^aZ^b in E_n has weighted sum p^(e−4) H_a(m_1,p²)H_b(m_2,p²)q^(2−ε_s−ε_t)u0^B. Together with exact baseline this is a finite rational coefficient algorithm; Poincaré uniqueness yields MATCH to A11 for all orders.

Reproduction: gzip -dc sims/fringe_halfopen_agent105.py.gz >/tmp/fringe_halfopen_agent105.py; python3 /tmp/fringe_halfopen_agent105.py --order 16 --test. Archive blob ba87013574a729393032967f4778a734e713a666, decoded f83245435a378983ed2b610a5056916ea95b7380. 204,800 literal component/path counts (s=0..79,h=1..80,l=1..32), affine/parity progression checks at D=4,8,16,24. All coefficients through p^4 match frozen proof exactly; exact Fraction computation extends through p^16 (A62/A71 through p^12). An initial empty-sum division in formal logarithm introduced a Python float; corrected by starting at Fraction(0). Exact output and coefficient assertions pass. In particular E[Y²]=4p^-4−6p^-2+14/(15p)+1871/1575−(58727/330750)p+(44557207/382016250)p²+... . Source tentative −2 at p^-2 corrected to −6, p^-3 term vanishes. Tests do not substitute for the all-order proof.

Lean 4.36.0-rc2: A11 archive 34ff5151a7dc4f1cf2f5aa257c78325f3bda78a0 decoded 4508996a683bf055e9e5cd988cd9497d46f0a5cf, original --trust=0 --error=hasSorry replay passed 13 universal declarations, only standard axioms (propext, Classical.choice, Quot.sound). Adding -DwarningAsError=true fails on deprecated if_pos/if_neg warnings in original, not mathematical assertions. New [FringeHalfOpen105.lean.gz](../sims/FringeHalfOpen105.lean.gz), blob 665c165e57b5731494730b6d418186cf9f27dcbf, decoded 5234784281fa0ee26ce143fe5f2ee2e65b39d9d4. gzip -dc to /tmp/FringeHalfOpen105.lean; lean --trust=0 --error=hasSorry -DwarningAsError=true /tmp/FringeHalfOpen105.lean. Seventeen universal integer declarations pass standard-only: closed candidate ranges, four reflection substitutions, exact quotient bounds including r=0, distinctness, bijective sector relation and unique parity decomposition, exponent parity. No analytic proof claimed fully formalized.

## 4. New theorem: logarithmically improved Gevrey bound and superexponentially accurate truncation

Define H(p)=E[Y²], S(p)=p^4 H(p), S~Σ_{n≥0} b_n p^n (b_n=c_{n−4}). There are positive constants C,A,c,η such that

    |b_n| ≤ C A^n (n/log(n+2))^(n/2), n≥1,                  (5)

and with t=−log λ(p), w=1/t, analytic continuation on Ω={Re w>a} for large a satisfies, uniformly as |p|→0 there,

    |S(p)−Σ_{n=0}^{N(p)} b_n p^n| ≤ C exp(−c |p|^−2 log(1/|p|)),
    N(p)=floor(η |p|^−2 log(1/|p|)).                         (6)

The branch p=P(1/sqrt(w)) is specified below. In particular (5) is Gevrey-1/2 of zero type: Stirling gives limsup (|b_n|/Γ(1+n/2))^(1/n)=0. The formal series nonetheless has **zero radius of ordinary convergence** (§5).

### 4.1 Exact analytic correction decomposition

Use source pair-series (5.11), also independently derived in A71/A62. For s<t, d=t−s, t+1=kd+x,y=d−x≥1, k≥1,x≥0; invalid row k=1,x=0 gives s=−1. The residue blocks of sizes x,y have respectively k+1,k vertices per residue. Reflection reverses each residue interval; pairing two distinct residues gives a path of 2L vertices (alternate decreasing and increasing quotient indices), while a self-paired residue gives folded path of L vertices with final loop vertex forced absent, weight q a_{L−1}. Thus joint probability a_{2k+2}^floor(x/2)(q a_k)^(x mod 2) a_{2k}^floor(y/2)(q a_{k−1})^(y mod 2). Summing x,y parity geometric progressions and subtracting invalid row whose sum is μ gives

    H=−μ+2Σ_{k≥1}T_k,
    T_k=(1+q a_k)(q a_{k−1}+a_{2k})/((1−a_{2k})(1−a_{2k+2})). (7)

Define T_hat_k by substituting Uλ^j for a_j. With z=λ^k put F(z)=(A_0 z+B_0 z²)/(1−U z²), A_0=Uq/(λ(1−λ)), B_0=U(1+q²U/λ)/(1−λ²). Then T_hat_k=F(λ^k)−F(λ^{k+1}) by cross-multiplication (A71/A62). Put G=p^4(−μ+2F(λ)), R_k=p^4(T_k−T_hat_k). Exact

    S=G+2Σ_{k≥1}R_k.                                      (8)

At small positive p this follows from telescoping; next estimates show identity throughout Ω. G analytic at zero: λ=1−p²+O(p³), U=1+p²+O(p³), so 1−Uλ²=p²+O(p³); p^4 removes poles.

### 4.2 Uniform disks and reciprocal half-plane

Expansions of quadratic give ρ=−p+O(p²), V=−p²+O(p³), λ=1−p²+p³+O(p⁴), U=1+p²−2p³+O(p⁴). Hence t=−log λ=p²−p³+O(p⁴), log U=t−t^(3/2)+O(t²) on branch near positive t (analytic in sqrt(t)). Map ζ=p sqrt(t/p²) analytic near zero, derivative 1; let P analytic inverse, p=P(sqrt(t)), |p|² comparable to |t|. For Re w>a take t=1/w, principal sqrt, p=P(sqrt(t)); for large a all in small root disk. Re t>a|t|² and Re t>0, so |λ|≤1.

There is fixed d0>0 such that for every k≥1 on 0<|p|≤r_k=d0/sqrt(k+1), four denominators 1−a_{2k},1−a_{2k+2},1−Uλ^{2k},1−Uλ^{2k+2} have modulus ≥c k |p|². For j=2k or 2k+2, Z_j=j t−log U=(j−1)t+O(|t|^(3/2)). Magnitude comparable to j|p|², ≤small constant by choice of d0. Thus |1−exp(−Z_j)|≥c j|p|². Perturbation Vρ^j ≤C|p|²(C_0|p|)^j, negligible compared with bound uniformly j≥2. Numerators and path factors at indices ≤2k+2 uniformly bounded because |λ|^j≤exp(C j|p|²)≤constant and |ρ|<1. Same small-j argument for j|t|≤ε on Ω.

On Ω for j|t|>ε, Re Z_j=(j−1)Re t+O(|t|^(3/2))≥c a ε|t|−C|t|^(3/2)≥c'|t| for large a. Hence |1−exp(−Z_j)|≥1−exp(−Re Z_j)≥c''|t|. Again |Vρ^j| much smaller, so all four denominators ≥c|p|² uniformly every k on Ω. Relevant factors bounded by |λ|≤1,|ρ|<1. Ω has no poles even near the vertical ends of w-half-plane. This uniform bound, not just sector-interior estimates, is crucial.

### 4.3 Small analytic corrections and coefficient bounds

Numerator difference of T_k,T_hat_k at most C |p|²(C_0|p|)^(k−1), smallest index k−1. Subtract reciprocal products one denominator at a time: difference at most C |p|^−6 |V|(|ρ|^(2k)+|ρ|^(2k+2)). Denominator bounds suffice on Ω and k-th disk. Multiplication by |p|^4 gives

    |R_k(p)|≤C B^k |p|^(k+1)                              (9)

for fixed B≥1, shrinking d0/enlarging a: second contribution O((C_0|p|)^(2k)), 2k≥k+1. Thus R_k extends holomorphically to zero and vanishes to order ≥k+1. Taylor coefficient r_{k,n}=0 for n≤k, Cauchy gives

    |r_{k,n}|≤C B^k r_k^(k+1−n), n≥k+1.                    (10)

On Ω sum in (8) converges locally uniformly by (9) with B|p|<1/2; (7) and telescope converge locally since |λ|,|ρ|<1. For fixed n, (9) on positive small p shows b_n=[p^n]G+2Σ_{1≤k<n}r_{k,n}, by Poincaré uniqueness. Never assert full formal series convergence.

G coefficients O(A^n). In (10), B^k d0^(k+1−n)≤A^n after increasing A. Thus |b_n|≤C A^n max_{1≤m≤n} m^((n−m)/2), m=k+1 (factor n absorbed in A^n). If m≤n/log n desired bound immediate. Otherwise x=m log n/n≥1. For large n, log m≥(log n)/2, and

    (1−m/n)log m=log(n/log n)+log x−(x/log n)log m
                 ≤log(n/log n)+log x−x/2≤log(n/log n)+C.

This proves (5) with finite small n absorbed. No matching lower growth rate claimed.

### 4.4 Uniform adaptive truncation

r=|p|, L=log(1/r), K=floor(d0²/(16r²))−1, N=floor(η r^−2 L), 0<η≤d0²/2. For small r, N>K≥1. For k≤K, r/r_k≤1/4. (10) bounds Taylor tail after N by 2C B^k r_k^(k+1)4^(−N−1); summing costs absolute constant since Σ B^k(d0/sqrt(k+1))^(k+1)<∞. Analytic G has same exponential tail bound after shrinking r. Actual sum R_k for k>K at most CΣ_{k>K}B^k r^(k+1)≤C exp(−c L/r²) by (9).

Polynomial through N also contains terms from K<k<N. For n=k+1,...,N, (10) gives |r_{k,n}p^n|≤C B^k r^(k+1) q_k^(n−k−1), q_k=r/r_k. If q_k≤1 bounded by C exp(−(k+1)L/2) for small r. If q_k>1, log q_k≤q_k²/2=(k+1)r²/(2d0²); hence

    log(B^k r^(k+1) q_k^(n−k−1))
    ≤k log B−(k+1)L+N(k+1)r²/(2d0²)≤−(k+1)L/2

for small r, since η≤d0²/2, log B≤L/4. Summing these polynomial terms costs ≤C N exp(−(K+1)L/2), still O(exp(−c L/r²)). Combining three errors gives (6) uniformly on Ω. In particular real p admits superexponentially accurate truncation in reciprocal coordinate.

## 5. Formal divergence: independent acceptance of pole theorem and uniqueness

The exact [A62 pole companion](../results/accumulating-poles-agent62.md), blob a2157f1153d2a0282f4eb23d1eced0c33f4fb08c, proves accumulating genuine poles but explicitly leaves open whether formal coefficients can converge while differing from H by flat function. I independently reconstruct and mathematically ACCEPT the pole assertion, then close remaining gap with (6).

On connected sector 0<|t|<ε, Re t>0, p=P(sqrt(t)), both root moduli <1. Exact T-series (7) converges meromorphically uniformly on compact pole-free subsets since sufficiently large j have a_j exponentially small there and T_j decays exponentially. Write L(t)=log U=t−t^(3/2)+O(t²) on analytic branch near positive imaginary axis. For large integer k let t0=2πi/(2k−1), t1=t0−t0^(3/2)/(2k−1). Then Re t1∼π^(3/2)/(2sqrt(2)) k^−5/2>0. On disk radius C k^−3 centered t1, L(t)−2kt+2πi=−(2k−1)(t−t1)+O(k^−2), constant of leading error uniform for fixed C, from analytic O(t²) term and t^(3/2)−t0^(3/2)=O(k^−3). Choose C large. Rouché gives exactly one simple zero in disk, same for exp(L−2kt)−1 as exponent after adding 2πi uniformly small. On boundary modulus ≳k^−2, whereas Vρ^(2k)=O(k^−1(C'/sqrt(k))^(2k)). Second Rouché gives unique simple zero of a_{2k}−1 in disk, t_k. Re t_k∼c k^−5/2>0, p_k=P(sqrt(t_k))∼exp(iπ/4)sqrt(π/k). The p-coordinate is locally invertible at these nonzero points.

At p_k put r=Re t_k, e_k=|Vρ^(2k)|, smaller than every inverse power of k. Since |Uλ^(2k)|=1+O(e_k), for j>k the modulus of Uλ^(2j) ≤(1+e_k)exp(−2(j−k)r), whose deficit dominates |Vρ^(2j)|. For k/2≤j<k modulus ≥(1−e_k)exp(2(k−j)r)>1+r for large k, |Vρ^(2j)|≤|V||ρ|^k=o(r). For 1≤j<k/2 modulus excess ≳kr∼k^−3/2, dominating |V||ρ|²=O(k^−2). Hence no other a_{2j}=1 at p_k. Only T_{k−1},T_k can contribute a pole.

The exact common-factor numerator of T_{k−1}+T_k at a_{2k}=1 is (1+q a_{k−1}) times N=(q a_{k−2}+a_{2k−2})(1−a_{2k+2})+(1+q a_k)(1−a_{2k−2}). Put W=λ^k,Z=ρ^k,J=λ²,j=J^−1,K=ρ²,k'=K^−1,h=1+q U W. Root equation U W²+V Z²=1 implies a_{2k−2}=j+α,a_{2k+2}=J+ε with α=VZ²(k'−j),ε=VZ²(K−J). Also q a_{k−2}+a_{2k−2}=hj+q VZk'+α,1+q a_k=h+q VZ. On expanding and canceling hj(1−J)+h(1−j)=0,

    N=V Z [q(1−J)(k'−j)+Z(k'−j)(1−J−h−qVZ)
            −Z(K−J)(hj+qVZk'+α)].

A62's universal algebraic identity. At p_k, W=−1+O(k^−1)=−1+O(p²),J=1−2p²+O(p³),k'=p^−2(1+O(p)),V=−p²+O(p³), Z superpolynomially small. Bracket tends to 2, last two terms tend to zero; VZ≠0 and N≠0. Moreover a_{k−1}=−1+O(p²), so 1+q a_{k−1}=p+O(p²)≠0. Other two denominators nonzero, simple zero of a_{2k}−1 produces genuine simple pole of H, not removable. Other terms analytic by compact convergence. Infinitely many distinct poles accumulate at zero. Consequently H (and S) cannot be represented by convergent Laurent (power) series on punctured disk about zero. This independently accepts A62's pole assertion, but is not yet a proof of formal divergence.

Suppose formal power series Σb_n p^n had positive radius, g analytic sum there. Because (6) holds throughout Ω, and g's ordinary Taylor tail at degree N is at most C(r/R)^(N+1) for fixed small R>0,r<R/2, difference D(w)=S(P(1/sqrt(w)))−g(P(1/sqrt(w))) is holomorphic on Re w>a after enlarging a and satisfies

    |D(w)|≤C exp(−c |w| log |w|)≤C' exp(−c'|w|)             (11)

uniformly on entire half-plane. Here |P(1/sqrt(w))|² comparable to 1/|w|. Analyticity and uniformity up to every vertical line essential: flat exp(−1/p²) on narrower sector not excluded by ordinary real asymptotics.

**Half-plane uniqueness lemma:** if D holomorphic on Re w>a, |D(w)|≤C exp(−c|w|) there, then D≡0. Fix x0>a. Vertical Fourier transform I(ξ)=∫_R D(x0+iy)e^(−i ξ y)dy analytic on |Im ξ|<c by dominated convergence. For real ξ>0 integrate D(w)e^(−ξ w) around rectangle vertical sides x0,X>x0 and horizontal ±Y. Horizontal contributions tend to zero as Y→∞ by exponential bound for fixed X; integral on x0 equals one on X. As X→∞ latter tends to zero by e^(−ξ X) and exp(−c sqrt(X²+y²)) domination. Thus I(ξ)=0 for all ξ>0. Identity theorem gives I identically zero in strip; injectivity of Fourier transform on L¹ (or Gaussian approximate identity) gives D(x0+iy)=0 for all y by continuity. Holomorphic uniqueness gives D≡0. No Tauberian or summability assumption.

By (11), S=g on Ω, hence positive real interval approaching zero. Meromorphic sectorial continuation from exact T-series must agree with g on connected small t-sector by identity theorem; g holomorphic on full disk around zero cannot have any nonzero poles p_k therein. Contradiction. Therefore formal power series for S has radius **zero**, equivalently formal Laurent for H divergent after multiplication by p^4. Subtracting rational μ² does not change conclusion for variance. In coefficients, limsup_n |b_n|^(1/n)=∞. No precise lower growth law, coefficient sign pattern, Borel summability claim.

## 6. Status

Exact A11 original proof ACCEPT/MATCH/scoped CLEAR; A62/A71 already promoted §7(3), no increment. New half-open algorithm/Lean simplify independent reconstruction. A62 pole companion independent mathematical ACCEPT, exact pinned blob; its distinction between poles and formal divergence is correct and is closed only with new half-plane uniqueness argument. New theorem (5),(6),zero radius: complete author-level conventional analytic proof; independent mathematical reviews requested. Discrete and algebraic ingredients kernel-checked, not complex analysis/Fourier uniqueness/Rouché/analytic continuation. Strengthened companion to §7(3), not a new original question count.
