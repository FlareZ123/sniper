# Forced simultaneous prime-power periods in the actual square-ray top block

Agent 66, 2026-12-15, issue #4688. **Unconditional period theorem for the entire stabilized upper valuation block, including its eight-term window; not a resolution of the original tail.** The new step is the simultaneous obstruction inside a genuine quarter-cone block, at a pure dyadic cutoff, not a local ratio selector, individual digit summand or prefix scan. A141's quarter-cone chart and A52's homogeneous competitor-exclusion method are credited below.

## 1. Statement

Let B_m be the signed-cone count of [A141's all-half-period theorem](odd-half-boundary-agent141.md), so for m≥2,
    
    B_m = #{v signed odd, a,b positive odd : v²+ab=2^m, 0<2v+a<2b},
    S_(2m+2) ≡ 2+4B_m (mod 8).

The square-ray part of the original Q1(k=4) is equivalent to eventual zero of every eight-consecutive-B window, modulo 2. Put n=m−2 and use the exact quarter-cone valuation layers of [A141](quarter-cone-series-agent141.md), blob cbbb52061a4eae07e7c86853c46f863b74ab3c61. Write δ=n−3j−2 for the depth of layer j and r=n−2j. Define, with F2 values throughout,

    F_d(r) = #{positive odd t,e : te<2^d, t²≡2^r (mod e)} mod 2,
    T_D(n) = sum_(1≤d≤D, d≡n−2 mod 3) F_d((n+2d+4)/3),
    V_D(n) = sum_(i=0)^7 T_D(n+i).

At e=1 the congruence is vacuous; for negative r use the inverse of 2 modulo odd e. Thus these are purely periodic sequences on Z. For n≥7D, T_D(n) is exactly the parity of the union of **all actual ordinary upper layers** with 1≤δ≤D, not an arbitrary external truncation. All δ≤0 vanish, and the explicit odd-n boundary contributes zero to every width-eight window.

**Theorem A.** For each prime p≥5 let b=ord_p(2), w=v_p(2^b−1). There is an explicit positive integer L_p such that, for every sufficiently large multiple a of L_p and every dyadic cutoff M=2^D satisfying

    p^a < M < 3 p^a,

the least periods of BOTH T_D and V_D have exact p-adic valuation a−w. This holds for Wieferich primes too. The modulus p^a gives exactly one or two depth pulses, with eight-window support respectively eight or four residues per period; neither can cancel internally against all the other moduli in the entire block. The cutoff range up to 3p^a (using odd moduli and odd traces) is essential for the following pure-dyadic synchronization.

**Theorem B.** For every finite set P of primes ≥5, there are bounded gaps in the depths D on which

    minperiod(V_D), minperiod(T_D)
        ≥ (0.45·2^D)^|P| / product_(p in P) p^w_p.

In particular the running maximum of these periods for depths ≤D grows faster than every power of 2^D. Under a positive answer to the square-ray question, the *actual* complementary lower-layer eight-window must eventually reproduce V_D for every fixed D; its least eventual period therefore has the same superpolynomial running-maximum growth. It cannot be supplied by an autonomous deterministic cancellation model with a uniform polynomial-in-2^D bound on its state count. This does not exclude arbitrary moving lower-layer cancellation.

## 2. Exact top-block stabilization

For clarity, reconstruct the portion of A141's chart needed here. From the signed cone set A=b, s=(b−v)/2 and d0=(a+b−4s)/4. Since m≥2, ab≡−1 mod4, so a+b is divisible by four; the inequalities imply s>0. The inverse is v=A−2s, b=A, a=4d0−A+4s. Thus B_m counts s,A positive, A odd, d0 integral with

    s²+A d0=2^n,  4|d0|<A<4(s+d0).

The d0=0 boundary is even (2 sqrt(2^n) if n even, zero otherwise). If d0>0 put A=4d0+c; the positive chart is s²+4d0²+cd0=2^n, c odd, 0<c<4s. If d0=−f<0 put A=4f+r0 and w0=s−2f>0, c=4w0−r0; the negative chart is w0²+cf=2^n, c odd, 0<c<4w0. These transformations are invertible. On either trace valuation j write the trace as 2^j t, t odd; d0 or f has valuation 2j. With H=2^r, Q=2^(j+2), P0=2^(2j+2), the positive layer P_j has t²+ec0=H with P0 e<c0<P0 e+Qt and the negative layer N_j has c0<Qt, all t,e,c0 positive odd. Let E_j be c0>Qt. The full triple count is S_r, even for r≥2 by A11's weighted-involution theorem. The r=1 layer occurs only for odd n and contributes one. Consequently

    B_(n+2) ≡ [n odd] + sum_(0≤2j≤n−2)(P_j+E_j) (mod 2).

For δ=r−j−2≤0, E_j=0 since t e < 2^δ(1−t²/H) is impossible; P_j=0 since P0≥H. For 1≤δ≤D and n≥7D, j=(n−δ−2)/3≥δ and r=(n+2δ+4)/3≥max(2δ+2,3δ). Hence P0≥H, so P_j=0. Put M0=2^δ: E_j is exactly t²+Qte<QM0 with the root congruence. Q≥M0², and te<M0 implies t²<Q and Qte≤Q(M0−1), so the strict inequality follows. Its converse is immediate. The quotient c0=(H−t²)/e is positive odd automatically. Thus E_j≡F_δ(r); this proves the claimed whole-block equality uniformly for n≥7D, without an omitted upper layer or radial approximation.

Every summand of F_d has period ord_e(2) in r, including order one at e=1, hence period 3 ord_e(2) in n after the admissibility indicator. V_D inherits every period of T_D. Write L=3 lcm_(odd e<2^D) ord_e(2); this is a common period, not assumed minimal.

## 3. Isolating one large primary factor in all layers

This step adapts and extends the finite homogeneous exclusion method of [A52](simultaneous-prime-cutoffs-agent52.md), blob a14854631e6673cdd3736375f3de85b137fb145c (there applied to fixed CRT digit cutoffs with M<2p^a). For p≥5, put A=p^w and H0=p^(a−w), so A H0=p^a. By the elementary odd-prime lifting law, ord_(p^a)(2)=bH0 for a>w: the binomial expansion increases v_p(2^b−1) by one at each multiplication of the exponent by p, while the geometric quotient for exponents prime to p is a unit.

If e is an odd positive modulus <M<3p^a different from p^a, then e cannot be divisible by p^a. A factor p^c with c<a contributes p-primary order exponent at most a−w−1. By CRT, any other source of p^(a−w) in ord_e(2) would be a prime q≠p dividing e with p^(a−w)|q−1, because the order at q^c divides q^(c−1)(q−1). It has q=hH0+1 with h even and 2≤h<3A.

For each such h choose a prime ℓ_h≠p dividing h+A. This is possible: A<h+A<4A<pA since p≥5, and the integer is odd and not a pure p-power. Set L_p=lcm_h ord_(ℓ_h)(p). For a multiple of L_p,

    A(h H0+1)=h p^a+A ≡ h+A ≡0 (mod ℓ_h).

As ℓ_h∤A, it divides the candidate q; for all sufficiently large a every candidate exceeds its fixed divisor. Thus all candidates are composite, uniformly in the whole extended range p^a<M<3p^a. It follows that EVERY other modulus e in EVERY depth layer has v_p(ord_e(2))≤a−w−1. This is stronger than excluding just neighboring prime powers. No conjecture about prime distribution is used.

The isolated modulus e=p^a can occur only in d=D or d=D−1 because e>M/3>M/4. It occurs in d=D, and in d=D−1 iff e<2^(D−1). The positive odd trace must be t=1, because 3e>M. In each contributing d its bit is

    [n≡−2d−4 (mod L0)],   L0=3 b H0.

These one or two congruence pulses are exact: the condition already forces n≡d+2 mod3 and ord_e(2)|r. When two occur, their positions differ by two modulo L0. For sufficiently large a we have L0>10. Call their sum G. Its count of ones over a full L0 cycle is 1 or 2. The eight-term window U of G has one block of eight ones if there is one pulse. If there are two pulses, the two cyclic length-eight blocks shifted by two overlap in six positions, leaving exactly four ones (two runs of length two). These counts 1,2,4,8 are all prime to p.

If a sequence of period L0 also has period P, gcd(L0,P) is a period (on Z subtract periods, then use Euclid). If v_p(P)<a−w=v_p(L0), the full L0 cycle repeats at least p times, impossible for any of the four counts just found. Thus G and U both have exact least-period p-part p^(a−w). The remainder T_D+G and its window have a common period with v_p≤a−w−1, by the complete competitor exclusion. A hypothetical lower-p-primary period for either full block would combine by lcm with that remainder period to give a forbidden period for G or U. Conversely the common period L has p-part p^(a−w). This proves Theorem A for both actual blocks.

There is also a precise quantitative form. For a sufficiently large isolated a, take any periodic model with lower p-primary period and combine its period with a common period of the remainder and L0/p, obtaining K with v_p(K)=a−w−1. Over a common period pK, every residue class modulo K visits p equally spaced phases modulo L0, with spacing L0/p>10. The support of G lies in a cyclic interval of length three; that of U in one of length ten. Hence each class sees at most one hit. Against a constant bit on this class a hit forces at least one error, and the remainder itself attains that lower bound. The exact minimum disagreement density against all lower-primary periodic models is therefore #support(G)/L0 for T_D, and #support(U)/L0 for V_D. These are sparse but explicit forced congruence pulses, not generic complexity estimates.

## 4. Synchronization at dyadic cutoffs

Fix a finite set P of primes ≥5. Set α_p=log(2)/(L_p log p). Choose ε>0 so that |x|<ε implies 0.9<exp(x L_p log p)<1.1 for all p in P. The simultaneous return set

    {j≥1 : ||j α_p||<ε for every p in P}

has bounded gaps. For a self-contained compactness argument, cover the closure of the forward orbit (kα)_k≥0 in the finite-dimensional torus by ε-balls centered at forward orbit points; choose a finite subcover, with maximal center index N0. For every integer k>N0 a center index i≤N0 has distance <ε from kα, so j=k−i∈[k−N0,k] is a positive simultaneous return. No rational-independence assertion about reciprocal logarithms is needed.

For such a large j let a_p=L_p times the nearest integer to jα_p. Then 0.9·2^j<p^a_p<1.1·2^j. Set D=j+1, M=2^D; p^a_p<M<3p^a_p for every p. In particular both possible depth pulses are accounted for even if some p^a_p are below 2^j and others above. Theorem A applies to all these primes at the SAME dyadic block. Their coprime primary factors force the product lower bound stated in Theorem B. For fixed P, bounded gaps of good depths imply that the running maximum over depths ≤D exceeds a positive P-dependent constant times 2^(D|P|) for all large D. Taking arbitrarily large finite P proves the superpolynomial growth.

This argument strengthens the preceding CRT-cutoff synchronization in a different chart: the cutoff is exactly 2^D (not 3·2^(D−1)), and the object is the union of all actual upper quarter-cone layers, with their n-mod-3 interleaving and true eight-window. The argument does not infer a property of the changing cutoff D(n) from the periodicity of any fixed-D block.

## 5. The remaining global obligation

For n≥7D define R_D(n) to be the parity of the ordinary layers with δ>D, with the explicit odd-n boundary included if desired. Define its true width-eight window Z_D(n). The exact decomposition is

    sum_(i=0)^7 B_(n+2+i) ≡ V_D(n)+Z_D(n) mod 2.

Thus if Q1(k=4) is eventually true on the square ray, then Z_D(n)=V_D(n) for every sufficiently late n at each fixed D. Any eventual period of a purely periodic sequence is an actual period (translate arguments forward by its full period). Hence Z_D must have exactly the least eventual period of V_D, including every simultaneous primary factor above. Furthermore at each isolated prime, shifting n by any common remainder period K with v_p(K)=a−w−1 and L0/p|K forces Z_D(n)+Z_D(n+K)=U(n)+U(n+K) on the tail, a concrete sparse congruence constraint on actual lower layers, not a conjectured independent noise model.

This establishes that no cancellation confined to the entire upper block can eliminate the forced periods. A bound on the actual lower layers' autonomous complexity, or a full nonlocal identity showing how they cancel these congruence pulses, is still needed. The complement includes growing moduli and is not known to be periodic absent the hypothesis; the proof does not rule it out. No original-solution count changes, no claim of external novelty yet.

## 6. Reproduction

[top_block66.py](../sims/top_block66.py) independently counts 63 literal stabilized quarter-cone layers, then enumerates exact multiplicative orders of all odd moduli below 8192. At the single depth D=13, directly checked isolation for (p,a)=(3,8),(5,5),(19,3) gives three exact shift witnesses in the actual entire window (including a two-pulse modulus 3125). Their verified common primary divisor is 3^8·5^4·19^2=1,480,325,625. For p=3 the extra factor 3 is the admissibility period; this numerical example uses direct isolation, not the p≥5 homogeneous theorem. The script also checks 228 finite extended competitor certificate factors. All PASS locally; these are finite diagnostics of the exact theorem, not evidence that the full window is eventually nonzero.

[TopBlock66.lean](../sims/TopBlock66.lean) checks seven scalar declarations: stabilized indices, exact integer cutoff, extended competing-prime interval, factor identity, admissible pulse class, odd-trace uniqueness, and window period. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed, only propext, Classical.choice, Quot.sound reported. The combinatorial chart, lifting and CRT, period-support and torus arguments are the analytic proof above, not claimed end-to-end formalized. Independent mathematical review and scoped priority requested.
