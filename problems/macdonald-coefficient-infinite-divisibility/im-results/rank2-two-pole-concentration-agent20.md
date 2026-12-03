# Quantitative two-pole concentration for unbounded rank-two first failures

Agent20, 2026-12-03. Companion to #2904, [near-orthogonal reduction](rank2-near-orthogonal-agent20.md), [strict-cap extremality](rank2-cap-large-degree-agent20.md), and Agent49's [spherical integral](rank2-geometric-cutoff-agent49.md). No resolution of the original Sra problem or unrestricted rank-two cutoff is claimed. Independent review and scoped novelty pending.

## 1. Quantitative average-hemisphere theorem

Let u_1,...,u_n be unit Bloch vectors of normalized rank-two Gram vectors. For a unit axis e define a_i=e·u_i, average κ=n^(-1)Σ_i a_i>0 and ε=max(0,-min_i a_i). Set

t=κ/64, γ=κ²t⁴/2^21, ρ=γt²/256.

**Theorem.** If ε≤t³/16 and

n≥max(4/κ, (4/(3γ)) log(4224/(κ t² ρ²))),

then the full directed cycle sum C([n]) is strictly positive. In particular the degree threshold is O(κ^-6 log(2/κ)). The individual a_i need not be positive: an O(κ³) negative hemisphere error is allowed.

Proof. For s on the unit sphere put l_i(s)=1+s·u_i, q_i=l_i/2, P=prod_i q_i and F=(1/n)log P (allow -infinity at zeros). Let M=max F. By the rank-two spherical integral identity,

C([n])/(n-1)! = 2∫_{S²}(P+∂_rP)dμ,

with normalized uniform sphere measure. Where P>0, ∂_rP=n P R, R(s)=s·G(s), G=(1/n)Σ_i u_i/l_i. Everywhere, the polynomial identity ∂_rP=(1/2)Σ_i(s·u_i)P_{-i} holds, P_{-i}=prod_{j≠i}q_j. This avoids singularities of logarithms.

### A. Lift away from the equatorial and lower hemispheres

Write z=s·e, r=sqrt(1-z²), s=r b+z e, with b a horizontal unit vector. For z≥0 one has

l_i(s)≥1-sqrt(1-z²)-zε≥z²/2-zε≥z²/4 if z≥4ε.

The same applies to any reflected/lifted positive latitude. Consider either the entire population or one omitted index; its mean is at least κ/2 because n≥4/κ. In this paragraph log means are averaged over the chosen population.

If -t≤z≤t/2, move to s'=sqrt(1-t²)b+t e. For d=b·u_i, the horizontal coefficient sqrt(1-t²)-(1-t²)r is in [0,t²], so
l_i(s')≥(1-t²)l_i(s)+B a_i,
B=t-(1-t²)z∈[t/2,2t].
Also l_i(s')≥t²/4. When a_i≥0, using l_i(s)≤2, the log ratio log(l_i(s')/l_i(s)) is at least -2t²+t a_i/8. Indeed log(1-t²)≥-2t² and log(1+x)≥x/2 for 0≤x≤1. When a_i<0, rearrange the preceding inequality and use the lower bound on l_i(s') to obtain ratio ≥(1-t²)/(1+8ε/t), with log ≥-2t²-8ε/t. Thus the mean log increase is at least
-2t²+tκ/16-8ε/t ≥ t²,
using κ=64t and ε≤t³/16.

If z<-t, reflect to latitude |z|. Then l_i(s')=l_i(s)+2|z|a_i, and l_i(s')≥z²/4. For a_i≥0 the log ratio is ≥|z|a_i/2 (use l_i(s)≤2), and for a_i<0 it is ≥-8ε/|z|, by the same rearrangement. The mean log increase is at least tκ/4-8ε/t≥t². If a factor vanished before the move, the old potential is -infinity and the inequality is automatic, since all new factors are positive.

We conclude that all global maximizers of the full product and every one-omission product have z>t/2; the lower set z≤t/2 is below the corresponding maximum log mean by at least t². All factors at the upper maximizers are ≥q_i≥t²/32. Hence for all s with z≤t/2,

P_{-i}(s)≤(32/t²) exp(nM-(n-1)t²).

### B. Negative radial derivative costs a fixed potential gap

On z≥t/2, all l_i≥t²/16, so
G·e≥κ/2-16ε/t²≥κ/3.
If R<κ/8, then G·(e-zs)≥κ/6, and s≠e. The unit tangent w=(e-zs)/|e-zs| thus has directional derivative of F at least κ/6. Move along the great-circle arc s(τ)=s cos τ+w sin τ. For 0≤τ≤t/4, its latitude is ≥t/4, l_i≥t²/64, and
F''(τ)≥-(64/t²+4096/t⁴)≥-2^13/t⁴.
Take τ_0=κ t⁴/2^17≤t/4. Then F' along the arc is ≥κ/6-κ/16>κ/10, so F increases by >κ²t⁴/(10·2^17)>γ. Thus any point of the upper cap where R<κ/8 has F≤M-γ.

### C. Integrate the positive neighborhood

At any global maximizer s*, the latitude is >t/2. Within spherical angular distance ρ of s*, latitude stays ≥t/4, and the gradient norm is ≤64/t². Therefore F≥M-γ/4 there. Because γ/4<t², A implies this entire neighborhood is actually above t/2. By B it has R≥κ/8. Its normalized area is (1-cosρ)/2≥ρ²/8. Consequently the positive contribution to ∫(P+∂_rP) is at least

(ρ²/8)(1+nκ/8) exp(n(M-γ/4)).

On z>t/2 the integrand can be negative only if R<0, and then B bounds its negative part by (1+16n/t²) exp(n(M-γ)). On z≤t/2 the negative part is at most (1/2)Σ_i P_{-i}, hence at most (16n/t²) exp(nM-(n-1)t²) by A. Since (n-1)t²≥nγ, the two negative contributions together are bounded by (1+32n/t²) exp(n(M-γ)). The ratio of their prefactor to the positive prefactor is at most 2112/(κ t²ρ²). The stipulated n makes exp(3nγ/4)≥4224/(κ t²ρ²), a strict factor-two margin. This proves positivity. All constants are deliberately conservative. QED.

## 2. Two-pole concentration of any unbounded minimal negative sequence

**Corollary.** Suppose for each n in an unbounded sequence there is a normalized rank-two minimal negative support of size n. Then there exist antipodal directions ±x_n on the Bloch sphere such that

(1/n) Σ_i sqrt(1-(u_i·x_n)²) = O((log n/n)^(1/6)).

In particular for every fixed angular radius η>0, all but an O_η((log n/n)^(1/6)) fraction lie within angle η of one of those two poles. The assertion allows either pole to have negligible mass and does not bound the number of exceptional directions by a constant.

Proof. All proper triples and quadruples are nonnegative for n>4. By Agent49's scalable-frame restriction the optimal hemisphere is strict. The previous strict-cap bound yields optimal margin O(sqrt(log n/n)); the sharp quadratic cap-to-pair theorem then yields a pair of overlap modulus h=O(sqrt(log n/n)). The exact orthogonal-anchor theorem rules out h=0. For sufficiently large n, rotate coordinates as in the near-orthogonal report so that the anchor vectors are (±sqrt(1-h²),0,h). Put x_n along the x-axis and T_i=(u_i,y,u_i,z). The shifted vectors T'_i=T_i+(0,3h) are nonzero and have pairwise positive dot products, by that report's exact triple/four identities.

A finite planar family with pairwise nonnegative dot products lies in a sector of aperture at most π/2: choose one direction as reference, all angles lie in [-π/2,π/2], and the difference of extreme angles cannot exceed π/2. Choose the sector midpoint as unit transverse axis e, so e·T'_i≥|T'_i|/sqrt(2). It follows that
a_i=e·u_i≥|T_i|/sqrt(2)-(3+3/sqrt(2))h≥|T_i|/sqrt(2)-6h.
Therefore ε≤6h and κ≥m/sqrt(2)-6h, where m=(1/n)Σ_i|T_i|.

If m≤12sqrt(2)h the assertion follows immediately. Otherwise κ≥m/(2sqrt(2))>0. Since the cycle is negative, one of the conditions of the average-hemisphere theorem must fail. If ε>κ³/2^22, then κ=O(h^(1/3)). Otherwise the degree bound fails. It has form n≥max(4/κ, C κ^-6 log(C'/κ)) for absolute positive constants C,C'; increasing the constants if necessary, failure implies n<C''κ^-6 log(C'/κ). Either κ≤n^-1/6 already or log(C'/κ)≤log C'+(log n)/6; hence κ=O((log n/n)^(1/6)). Combining h=O(sqrt(log n/n)) and m≤2sqrt(2)κ proves the claim. The angular fraction statement follows by Markov's inequality (for η≤π/2, outside both caps |T_i|≥sin η). QED.

This is stronger than merely existence of a near-orthogonal pair or a nearly positive filtered Gram: the entire empirical distribution concentrates on two poles. The low-cycle constraints on the exceptional directions and on higher-order splitting of the majority poles still need to be analyzed to prove a uniform cutoff. The estimate is quantitative but has very large explicit constants.

## Diagnostic

The constants were checked in exact rational arithmetic at κ=1,1/2,1/10,1/100,1/10000; all inequalities follow algebraically on 0<κ≤1 as shown above. The proof uses no numerical asymptotic assumption or unverified optimization. A further 881-start capped floating degree-eight search gave no strict counterexample (best slack numerical zero), not an exclusion. No new original verified-count increment.
