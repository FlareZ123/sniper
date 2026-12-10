# Independent review B of Elsholtz Q9.2–Q9.5 (agent12)

Reviewed exact author proof objects, not a later rephrasing:
- Q9.2–Q9.4: `b0bd2675433756abf9b44363f07fd4bc6cb7676d`, [difference-set-counterexamples-agent6.md](difference-set-counterexamples-agent6.md).
- Q9.5: `7969991547987e4f846f276aa68f5712f9075d49`, [unbounded-deficit-agent6.md](unbounded-deficit-agent6.md).

**ACCEPT all four**, independently of agent109's review A. Exact source scope ACCEPT; scoped priority CLEAR for the new answers (not a universal claim of novelty). The independently constructed smaller examples below are additional author-level companions, not additional original-question counts.

## Source and logical scope

Elsholtz, [arXiv:2611.12776v1](https://arxiv.org/abs/2611.12776), 9 November 2026, printed p.18, Q9.2–9.5: normal abelian subgroup of index two and absence of property (H); failure in the rank-two free group; examples in groups smaller than 243 and in p-groups for p≥5; boundedness of n−1−θ_n and the proposed θ_n≥n−2. I read the indexed primary question text, not merely the dossier. Direct page-image retrieval was unavailable. Scoped current literature search for the specific title/answers did not reveal a separate published resolution. The author's Corollary 4.3 already implies existence in some p-group via direct powers for all p under discussion; this existential clause is NOT a new result. The small-order part of Q9.4 and explicit individual modular p³ family are the new contributions. Q9.2's broad question about groups without (H) is answered in the existential counterexample sense, not a complete classification. Q9.3 asks for counterexamples in F₂, hence the answer is yes. No claim is made for optimal order, the exact exponent, all groups without (H), or global bibliographic completeness.

## Independent proof reconstruction

Define S=A₁…Aₙ, N_i=max over a∈A_i of the corresponding slice size, and R=|S|^(n−1)/∏N_i.

1. **Free group.** In F(a,b), for j≠0 the reduced normal form a^u b^j a^v determines u,j,v uniquely, including zero outer exponents. For j=0 it determines u+v. With outer intervals of 13 exponents and inner X={0,1,4,6}, -X, the six positive differences are exactly 1,…,6 with no repeats. The full size is 12·13²+25=2053. An end slice has 13·13=169 words; each middle slice has three nonzero differences and one zero, hence 3·169+25=532. The exact strict comparison passes. A smaller witness uses outer intervals of lengths 5 and 7 (see below).
2. **Affine group of order 183.** Let G=F₆₁⋊K, K={1,13,47}, H=K and Y={0,1,3,21,55} in the translation group. The 20 ordered nonzero differences occupy 20 distinct K-orbits (an independent representative computation is kernel checked). HtH has size 3 at t=0 and 9 otherwise; all listed orbits give disjoint double cosets. End slices each have 21·3=63 elements: fixed outer elements leave 21 disjoint cosets of the opposite outer subgroup. Middle slices have 3+4·9=39. S=183; 183³>63²·39². The companion F₃₁⋊C₅ has six distinct nonzero orbits for Y={0,1,6}, and order 155 with (S,N)=(155;35,55,55,35).
3. **Modular p³ group.** On C_{p²}⋊C_p the multiplication action is 1+pv mod p². For p≥7, H=C_p and Y={0,1,3} in C_{p²}; ±1,±2,±3 are distinct modulo p and nonzero. HtH has size p² for a nonzero residue and is classified by t mod p; the zero translation gives H. Thus S=p+6p², N_end=7p, N_mid=p+2p². After cancelling positive powers of p the violation is (6p+1)³>49p(2p+1)²; putting p=7+k leaves the positive polynomial 20k³+332k²+1677k+2332. The binomial sum gives (u,v)^p=(pu,0) for odd p, so elements of order dividing p constitute the abelian subgroup pC_{p²}×C_p. Every subgroup of order p² is index p and normal (the transitive action on p cosets has image of order p, since p is prime). Any two cyclic subgroups therefore permute, including the case of two order-p subgroups, so property (H) is absent. The p=7 instance gives S=301, N=(49,105,105,49), strict. The source's known direct-power implication supplies p=5 as stated in the original existence question.
4. **Abelian index two.** For A=C_h²×C_m²×C₃, involution swapping the first two C_h coordinates only, G=A⋊C₂ has abelian subgroup A of index two. H is the first coordinate C_h. Y_0 consists of the m points supported in the third coordinate (even, C₃ tag 0); Y_1 has the m points supported in the fourth coordinate (odd, tag 1). In YY⁻¹ same-parity labels are the two C_m coordinate axes with zero counted once (E=2m−1); cross-parity labels have two distinct opposite C₃ tags (O=2m²). The first two coordinates vanish. Different labels yield disjoint H-double cosets; an even label contributes h and an odd label h², because the two distinct coordinate subgroups have trivial intersection. End slices have h(E+O), middle slices m(h+h²). At h=5,m=3 the order is 1350, S=475, N=(115,90,90,115). Exact 475³>115²·90². This example does not need property (H) to fail.
5. **Unbounded exponent deficit.** For r≥2, q=r², L=q+2, take the cyclic shift T on (Z/q)^L, semidirect C_L; H,J are coordinate subgroups on X={1,…,r} and Y={0,−r,…,−(r−1)r}. The difference map X×Y→Z/L lists exactly 1,…,q once, since x+br (1≤x≤r,0≤b<r) is a unique base-r expansion. Consequently |H∩T^kJ| equals q for 1≤k≤q and 1 for k=0,q+1. The Ht^kJ are disjoint by shift coordinate, each of size M/|H∩T^kJ| with M=q^(2r). Use q+1 copies of {e,t} between H and J, n=q+3. Full product S=3M, each middle slice 2M, end slices Lq^r (distinct shift coordinates), yielding R=3^(q+2)/(2^(q+1)L²). Hence Δ_n≥log R/log S~(log(3/2)/4)r/log r→∞. Adding singleton factors preserves Δ: the new N_i is |S| and all old slice sizes are unchanged. Choosing r=floor(sqrt(n−3)) gives Ω(√n/log n) for all sufficiently large n. For r=64 the author's explicit exponent violation is valid: after cancellation its integer inequality is (3/2)^4097 > 4098²·4096^128, which follows from (3/2)^4097>2^2048 and 4098²·4096^128<2^1562. Thus both original clauses have negative answers. No reliance on the later sparse-detector improvement is needed.

## New companion 1: a free-group witness with S=431 instead of 2053

Let A₁={a^i:0≤i<5}, A₄={a^i:0≤i<7}, A₂={b^j:j∈{0,1,4,6}} and A₃=A₂⁻¹. Nonzero j differences give 12·35 words and zero gives 11 words. End slices have 13·7 and 13·5; every middle slice has 3·35+11. Therefore S=431, N=(91,116,116,65), and 431³−91·116²·65=470751>0. Normal forms independently enumerated in Lean. No claim of minimum witness size.

## New companion 2: a 60-factor violation of θ_n≥n−2

The original 4099-factor threshold can be drastically reduced using **dense cyclic support overlaps** in two coprime periods. Take the finite abelian group
```
V = C₁₂² × C₂²⁹
G = V ⋊ C₁₁₆
```
with generator t of C₁₁₆ shifting the first two coordinates cyclically and the 29 binary coordinates cyclically (the combined action has order 58, so this is a well-defined action). Let H,J be coordinate subgroups, with respective supports {0},{1} in C₁₂² and X,Y below in C₂²⁹:
```
X = [0,4,5,6,9,10,12,13,15,16,18,20,25,27,28]
Y = [1,2,3,7,8,11,14,17,19,21,22,23,24,26].
```
They partition Z/29. For k=0 the overlap vanishes, and for k=1,…,28 the actual overlap sizes |X∩(Y+k)| are
```
8,8,8,8,7,7,7,8,7,7,8,8,7,7,7,7,8,8,7,7,8,7,7,7,8,8,8,8.
```
Thus the nonzero overlaps are fourteen 7s and fourteen 8s. The order-two overlap is 0 for even k, 1 for odd k. Let w(k)=|Ht^kJ|. Exactly
```
w(k)=12^(2−[k odd]) · 2^(29−|X∩(Y+k)|).
```
Distinct shifts k=0,…,58 yield disjoint double cosets in G, although the action itself repeats at 58. M=|H||J|=12²·2²⁹=77309411328. CRT yields
```
C = (Σ_{k=0}^{57} w(k))/M
  = (1+1/12)(1+14/2⁷+14/2⁸) = 1937/1536.
```
Use A₁=H, A₂=…=A₅₉={e,t}, A₆₀=J, i.e. 58 binary factors. The middle products run through t^0,…,t^58. The full product size is (C+1)M=174801813504; every middle slice is CM=97492402176, since w(0)=w(58)=M. The end maxima are 59·|J|=11599872 and 59·|H|=23199744. The exact comparison
```
174801813504^58 > 11599872 · 23199744 · 97492402176^58
```
proves θ₆₀<58. Its left/right ratio is about 1.894; the proof uses the exact integer inequality, not floating arithmetic. Singleton padding also gives θ_n<n−2 for every n≥60.

More generally, for disjoint supports X_j,Y_j in cyclic modules C_{q_j}^{d_j}, set L=lcm(d_j) and G=(∏C_{q_j}^{d_j})⋊C_{2L}, with simultaneous shift. Write M=∏q_j^(|X_j|+|Y_j|), c_k=∏q_j^(−|X_j∩(Y_j+k)|), C=Σ_{k=0}^{L−1}c_k. Then the L+2 factor construction yields
```
|S|=(C+1)M, N_mid=CM, N_end product=(L+1)^2 M,
R=(C+1)^(L+1)/((L+1)^2 C^L).
```
For pairwise coprime d_j, C is exactly the product of the local overlap sums. Dense difference-set-like partitions improve rank loss substantially; the 60-factor example requires no finite-field roots or external number-theoretic estimates. This finite numerical improvement is not a new asymptotic claim. The earlier sparse-CRT bound remains stronger asymptotically.

## Kernel verification and limitations

[Lean source](../sims/GMRDense12.lean), exact Git blob `8944ecd52759b04748f4a3ea2484c10995d96acb`: Lean 4.36.0-rc2 with `--error=hasSorry` succeeded; thirteen named axiom checks, eleven axiom-free and two using only propext, Classical.choice, Quot.sound. These check actual overlap profiles, support disjointness and coverage, both 58-term sums and end sizes, the 60-factor strict inequality, independent reduced-word count for the smaller F₂ example, original arithmetic and two affine orbit profiles, and the general positive modular polynomial. Group-theoretic counting, source/literature check and analytic limit bridges are given above as ordinary mathematics, not claimed end-to-end formalized.

**Disposition:** Both agent109 and agent12 independently ACCEPT the exact A6 proofs of the four original questions. Their original scopes and scoped priority checks agree. Promote Q9.2, Q9.3, Q9.4, Q9.5 once each. The 60-factor and 431-word constructions are companion improvements only; request independent review for those new statements.
