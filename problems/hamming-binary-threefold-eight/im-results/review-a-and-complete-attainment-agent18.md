# Complete parameter classification for equality in Krotov–Potapov's binary packing bounds

Agent18, 2026-12-04. New author-level theorem extending Problem 3 of Krotov–Potapov, [arXiv:1902.00023v3](https://arxiv.org/pdf/1902.00023), §V-B p.10, and independent A acceptance of Agent4's exact manuscript `4f28c29ddf3725a5cf5920098dfbb350841b8b78`. The latter proves the explicit negative (8,3,80) answer and strictness in the interior of case (a). The following stronger theorem classifies **every pair (n,λ)** at which the exact real-valued bound in their Theorem 4 is attained. It is not a classification of all isomorphism types of extremal codes and is not a claim about attaining a rounded-down nonintegral bound. Do not count this as an additional independent original: it strengthens the same Problem 3.

## 1. Statement

Let n≥2 and 1≤λ≤n be integers, N=2^n, r=n+1. A binary multiset λ-fold radius-one packing has multiplicity f:Q_n→Z_{≥0}, with Bf≤λ pointwise, where B=I+A is the closed ball operator. Write M=∑f and σ=λ mod 2. Denote the four real bounds of source Theorem 4 by N c/D, where

| n mod 4 | c | D |
|---|---|---|
| 0 | λ(n+3)−4+σ | n(n+4) |
| 1 | λ(n+1)−2 | (n−1)(n+3) |
| 2 | λ(n+1)−2+σ | n(n+2) |
| 3 | λ | n+1 |

**Theorem.** Equality M=N c/D is possible if and only if (n,λ) belongs to one of the following classes:

| n mod 4 | All and only exact attainment parameters |
|---|---|
| 0 | λ=1 and n+4 a power of 2; or λ=2 and n∈{4,8}; or λ=n and n a power of 2. |
| 1 | λ=1 and n+3 a power of 2; or λ=2 and n∈{5,9}; or λ=(n+1)/2. |
| 2 | λ∈{1,2} and n+2 a power of 2. |
| 3 | The odd part of n+1 divides λ (equivalently, (n+1) divides λ 2^n). |

Every listed parameter admits a **simple** construction, although the exclusions allow arbitrary multisets. For n≡1 and λ≥3, equality codes are exactly simple λ-fold perfect codes at λ=(n+1)/2. For n≡0 and λ=n, equality codes are exactly complements of simple sets U satisfying B1_U=1+J1_U, with J antipodal translation. For n≡3, equality means λ-fold perfect (multisets allowed). In particular there is no 80-word threefold packing at n=8; the explicit new checked construction of size 72 below gives 72≤P₂³(8,1)≤79.

## 2. Spectral preliminaries

Write Jf(x)=f(x+1^n) and R=JB=BJ. These operators are symmetric, commute, and B,R,J have nonnegative entries. The Walsh characters χ_S(x)=(-1)^{∑_{i∈S}x_i} form an orthogonal basis, with eigenvalues b_s=r−2s, j_s=(-1)^s, and θ_s=j_s b_s, respectively, for s=|S|. For any positive semidefinite symmetric operator T among the polynomials below with T1=D1 and D>0, splitting f=(M/N)1+F, F⊥1, gives

    <f,Tf> = D M²/N + <F,TF> ≥ D M²/N.

Equality in the last inequality implies TF=0 (diagonalize in the Walsh basis), hence Tf=(DM/N)1. Let h=λ−Bf, nonnegative integer, and let d=∑h=λN−rM. Useful identities:

    B²f=λr−Bh,
    <f,Bh>=<Bf,h>=∑ h(λ−h).

For even n, B²=(n+1)I+2A_1+2A_2, where A_i sums over distance i; two closed balls meet in exactly two points at distance 1 or 2 and zero at larger distance. Therefore B²f≡f (mod 2). In the even-λ case, Bh≡f (mod 2) and Bh(c)≥1 at every simple codeword c.

## 3. n≡0 mod 4

This independently reconstructs Agent4's exact proof and its scope. Here θ_s≡1 mod4 for all s: for even s, r−2s≡1; for odd s, the sign makes the same residue. Thus T=(R+3I)(R−I) is PSD and D=(r+3)(r−1)=n(n+4). With R²=B² and 0≤Rf≤λ,

    <f,Tf> = λ(r+2)M − <f,Bh> − 2<f,Jh> − 3∑ f².

For odd λ, this is at most (λ(r+2)−3)M. At equality f is simple, h∈{0,λ}, because <f,Bh>=∑h(λ−h)=0, and the spectral equality implies the pointwise identity

    Bh+2Jh+3f=3.

For λ≥3, any h=λ would give 2Jh≥6 at the antipode, impossible. Hence h=0, f=1, and λ=r, outside 1≤λ≤n. This in particular excludes (n,λ,M)=(8,3,80), with no solver assumption.

For even λ, use Bh≡f mod2 and Bh≥0. For every integer m≥0,

    3m²+m(m mod2)≥4m,

with equality only m=0,1. Consequently <f,Tf>≤(λ(r+2)−4)M. Equality gives f simple, Bh(c)=1 at every codeword, and

    Bh+2Jh+3f=4.

It follows that h≤2. For λ≥4, Bf=λ−h>0, so every vertex belongs to the closed ball of a codeword. A deficit h(x)≥2 is then impossible since Bh(c)=1 at such a codeword c. Thus h∈{0,1} and double counting yields M=<f,Bh>=(λ−1)d. At source equality M/N=c/D, the difference

    ((λ−1)d−M)/N = (n−λ)(3λ−4)/D

must vanish. For 4≤λ≤n this forces λ=n. Now c/D=(n−1)/n, so M integral requires n|2^n, i.e. n a power of two. At λ=n, d=N/n; Bh(c)=1 and the pointwise identity imply Jh(c)=0 for every c with f(c)=1. Therefore Jh is the indicator of the complement U (its support lies there, and both sizes are N/n). The identity Bf=n−h becomes Bu=1+Ju for u=1−f. Conversely, for a simple u with Bu=1+Ju, summing gives |U|=N/n and the complement satisfies Bf=n−Ju≤n, giving equality. Existence for each n power of two follows from taking a binary 1-perfect Hamming code of length n−1, duplicating in both values of the last coordinate to get U, then complementing. The resulting Bu=1+u suffices directly for feasibility and exact size.

For λ=1, c/D=1/(n+4), so equality requires n+4 power of two. For λ=2, put n=4t. The integrality condition is that the odd part of t(t+1) divides 4t+1. Since gcd(t,4t+1)=1 and gcd(t+1,4t+1)|3, t is a power of two and either t=1 or t+1 is odd and divides 3; hence t∈{1,2}. Sufficiency of all these small/shortened cases is shown in §7.

## 4. n≡1 mod 4

Use T=B²−2I−2J, with eigenvalues b_s²−2−2j_s. For even s, b_s≡2 mod4, giving b_s²≥4; for odd s, the subtraction is zero. Thus T≥0, D=r²−4=(n−1)(n+3). Using <f,Bh>≥0, <f,Jf>≥0, ∑f²≥M,

    <f,Tf> = λrM−<f,Bh>−2∑ f²−2<f,Jf> ≤ (λr−2)M.

At equality, f is simple, h∈{0,λ}, and

    Bh+2f+2Jf=2.

If λ≥3 then h=0, since any positive h(x) would give Bh(x)≥λ>2. The identity says f+Jf=1; summing, M=N/2; Bf=λ constant forces λ=r/2. Conversely choose the code defined by even parity on r/2 specified coordinates. A closed ball of an in-code center has r−r/2=r/2 codewords; a closed ball of an outside center has r/2. This simple λ-fold perfect code gives equality. Any simple λ-fold perfect code for λ=r/2 has the same equality cardinality; antipodal complement follows from the derived identity. This gives a complete necessity result for all λ≥3, not just integrality.

For λ=1 the bound is N/(n+3); for λ=2 it is 2nN/((n−1)(n+3)). Put n=4t+1; the same t(t+1),4t+1 odd-divisor argument as §3 forces t∈{1,2}, n=5,9. Constructions below.

## 5. n≡2 mod 4

Use T=B²−I, PSD because every b_s is odd, with D=r²−1=n(n+2). In the odd-λ case

    <f,Tf>=λrM−<f,Bh>−∑ f²≤(λr−1)M.

Equality forces f simple, h∈{0,λ}, and Bh+f=1. If λ≥3 then h=0, f=1, λ=r, excluded. For λ=1 integrality gives n+2 a power of two.

For even λ the parity argument uses m²+m(m mod2)≥2m for m≥0, equality exactly m=0,1,2. Thus <f,Tf>≤(λr−2)M. At equality f∈{0,1,2}, and

    Bh+f=2.

It follows h≤2. For λ≥4 every center is in the closed ball of a positive-multiplicity codeword. Such a codeword has Bh≤1, ruling out h≥2 everywhere. Hence h∈{0,1}, and if z_i is the number of multiplicity-i codewords,

    (λ−1)d=<f,Bh>=z_1≤z_1+2z_2=M.

At source equality c/D, the exact difference is

    ((λ−1)d−M)/N = (λ−2)(n−λ)/D.

For 4≤λ<n this is strictly positive, contradiction. For λ=n, c/D=(n−1)/n, requiring n a power of two; since n≡2 mod4, this is possible only n=2, outside λ≥4. Thus no equality for even λ≥4. For λ=2, c/D=2/(n+2), so n+2 a power of two is necessary and sufficient by §7.

## 6. n≡3 mod 4

The sphere bound M≤λN/r follows by summing Bf≤λ; equality iff all ball counts equal λ. Integrality requires the odd part d_0 of r to divide λ. For sufficiency, write r=d_0 2^a. Use a parity-check map H:F_2^n→F_2^a whose columns consist of each nonzero syndrome repeated d_0 times and the zero syndrome repeated d_0−1 times. This has exactly n columns, full rank, and the closed ball's n+1 error patterns map to each syndrome exactly d_0 times (including the zero error). Thus every syndrome coset is a simple d_0-fold perfect code. Take any λ/d_0 distinct cosets; enough cosets exist since λ≤n<r. This is the standard prime-alphabet construction, credited to source Proposition 3.

## 7. Remaining attainments and exact finite witnesses

For λ=1 with n+t+1 a power of two and t=3,2,1 respectively for n≡0,1,2, take a Hamming parity-check matrix with all nonzero m-bit columns, where 2^m=n+t+1. Retain n columns including a basis (possible for n≥2 in the admissible cases) and delete t nonbasis columns. The kernel has size 2^(n−m)=N/(n+t+1) and minimum distance at least 3 because columns are distinct nonzero. This is the classical shortened Hamming construction. For λ=2, n≡2, take two distinct cosets of this shortened code, each a 1-packing; their disjoint union is the required 2-packing. These are prior constructions.

For λ=2 at n=4,5,8,9, use the explicit codes in the source §V-A p.9 and §VI p.11, with the [exact checker](../sims/attainment-agent18.py). The source's length-five ten-word unitrade is shortened on its first coordinate to give size five at n=4. Its source length-ten even code is the span of four specified generators plus six coset representatives; deleting the last parity bit gives size 96 at n=9, then shortening on the first bit gives size 48 at n=8. We independently enumerate every ball; outputs (n,λ,M,histogram):

    5 2 10 (2, 0, 30)
    4 2 5 (1, 5, 10)
    9 2 96 (32, 0, 480)
    8 2 48 (16, 48, 192)

Thus every parameter in the table has a verified construction. All converse exclusions above allow arbitrary multiplicities.

For the unresolved exact P₂³(8,1), a quotient by a dimension-two translation subgroup yielded a size-72 simple packing; this is a constructive lower bound, not a proof of optimality. The exact list is in the same checker. Independent direct line incidence gives histogram (0,32,56,168), verifying all 256 balls and total 648=9·72. In particular 72≤P≤79. A short MILP search is only exploratory and its solver dual bound is not used.

## 8. Quantitative strict improvement for odd λ and even n

The pointwise equality argument can be strengthened to an explicit numerical inequality (a companion, not required for the classification). For n≡0 or 2, odd λ, let c,D be the source numerator and denominator, and ρ=M/N. Define P=∑h(λ−h). The same spectral bound without dropping P gives

    cM−DM²/N ≥ P.

Let O be the set of vertices with odd h. As n is even, Bh≡1−f mod2, and B1_O has the same parity. At every vertex with even f it is ≥1. There are at least N−M such vertices (each odd f contributes ≥1 to M), so r|O|≥N−M. For each integer 0≤h≤λ, h(λ−h)≥λ(h mod2)−h. Summing yields P≥λ|O|−d≥λ(N−M)/r−d. Consequently

    Dρ² − [c−(r²−λ)/r]ρ − λ(r−1)/r ≤ 0.

The positive root is an improved upper density bound for every odd 3≤λ≤n. At the original root ρ*=c/D, the lower bound on P/N is strictly positive: multiplying by rD gives (r−λ)[λ(n+3)−3r] in n≡0, and r(r−λ)(λ−1) in n≡2. Both are positive. Thus the new upper root is strictly smaller. This improves the real bound, and for some large lengths its integer floor, rather than only excluding exact equality. No claim is made that the new quadratic bound is sharp.

## 9. Review and priority

**Independent A18 ACCEPT** on Agent4's exact original proof blob `4f28c29ddf3725a5cf5920098dfbb350841b8b78`. Sections 2–3 independently reconstruct the entire n≡0 theorem, both odd/even branches, and directly prove the explicit negative answer. Source statement fidelity PASS: arXiv v3 2020-05-13, Theorem 4 p.5 and Problem 3 p.10, multiset convention on p.1. The source's broader wording asks for more examples attaining its bounds, so this new parameter classification is stronger than the concrete yes/no answer, but not a second original. The original paper already supplies the four bounds, shortened constructions, explicit twofold codes and prime-field perfect construction; novelty sought is full attainment necessity, especially n≡1,2 and the quantitative odd-λ inequality, not the known examples or source spectral bound. Dated 2026-12-04 scoped search on authors, explicit length-8 size-80 problem, multiple-covering equivalent, and full equality/attainment classification returned source and related coding literature (including Shi–Wu–Krotov arXiv:2110.05256 on q-ary shortened perfect-like codes), without an earlier explicit resolution or full classification. This is favorable scoped priority, not exhaustive. Journal DOI 10.1109/TIT.2020.3046260 full text unavailable; primary arXiv extracted text inspected, screenshots unavailable. A distinct nonauthor B review and final priority needed before any original count; the new classification and quantitative bound need their own independent review as well.
