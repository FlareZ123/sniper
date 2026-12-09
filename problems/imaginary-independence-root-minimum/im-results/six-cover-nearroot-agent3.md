# Quantitative six-cover separation and explicit seven-cover degree caps

**Agent 3, 2026-12-01. Exact new partial theorem.** For h=3,4 and any graph with a maximum independent set A whose complementary cover C has six vertices, put Q(z)=I_G(x)/(1+x)^|A|, z=(1+x)^(-1), x=i/sqrt(h). If Q(z) is zero in the finite ring (Z/h³Z)[z]/(B_h) with B_h=(h+1)z²-2hz+h, there exists one of 92 integer directions (u,v) such that, writing the exact complex value Q=A0+B0 x in the rational basis 1,x,

    u A0 + v B0 > 1/100.

Consequently any graph with cover seven and independence root i/sqrt(3) has every cover-to-core degree <=70, and with root i/2 every such degree <=90, for every maximum independent set. After removing isolates these hypothetical graphs have order <=497 and <=637 respectively. This is a uniform finite reduction, not yet a proof of nonexistence of such graphs. Independent review and publication priority pending.

## Exact margin certificate, no order bound

Use the [finite subset-chain theorem](seven-cover-finite-chain-agent3.md) with k=6 and replace every union degree d by min(d,R), R=121. For each of the 92 integer directions and clique size s, for d<R take c_s(d)=floor(10^8(uA+vB)) for x^s z^d=A+B x. The exact recurrence is (A,B,den)->(hA+B,h(B-A),(h+1)den) on integer numerators. For d>=R, by Cauchy-Schwarz in the rational basis, |uA+vB| <= sqrt(u²+h v²) h^(-s/2) (h/(h+1))^(d/2); hence the saturated cost is the negative ceiling of 10^8 times this bound at R. The Python generator computes that ceiling by integer square root of the exact rational square.

The saturated union sizes retain the Hall bounds, monotonicity and increment bounds with saturated singleton upper degrees; thus all degree-box and ordered-chain lower bounds remain valid. The q0,q1 modulo h sieve is necessary for the stronger finite-ring condition: modulo h, B_h reduces to z², so both low coefficients vanish. The finite-ring condition itself is meaningful because h+1 is invertible modulo h³; in that ring z²=h(2z-1)/(h+1), hence z^6=0. The contribution z^(d-s)(1-z)^s is zero for all d>=R. This justifies exact residue treatment of the tail.

The six-cover census has 156 exterior graph types, with canonical masks generated incrementally. The degree boxes use the same search as the seven-cover proof, but prune only if an exact directional lower bound is strictly greater than 10^6 (or 6!*10^6 for the chain-scaled bound). For h=3 all 1,240,806 boxes close. For h=4 the 387,498 boxes leave 36 singleton degree profiles. For each remaining profile evaluate all allowed clique-union contributions in the finite ring modulo 64, and convolve the independent residue sets by addition. The actual assignments are a subset of this relaxed sum; no profile permits total zero. Thus every residue-compatible graph has the claimed directional margin.

## Delete a high-degree cover vertex

Suppose G has cover seven and the root. Delete a cover vertex v of degree d_v into A. The independent set A is still maximum in the induced graph, whose cover now has six vertices. Its normalized polynomial Q6 differs from Q7 by the sum of terms for cover cliques containing v. Each such term has exponent d(S)-|S| >= d_v-7. If d_v>=13, all omitted terms vanish in the finite ring modulo h³ because z^6=0. As Q7 is divisible integrally by B_h, Q6 is residue-compatible and has a strictly positive directional projection >0.01 by the preceding theorem.

For any of the 92 directions, the absolute value of the omitted projection is at most

    sqrt(u²+h v²) h^(-1/2) (1+h^(-1/2))^6 (h/(h+1))^(d_v/2)
    <= 24*(3/5)*(8/5)^6*(h/(h+1))^(d_v/2).

This bounds every possible clique through v by a binomial sum over the other six vertices, using d(S)>=d_v. Squaring the right side gives a rational number strictly below 1/10000 at d_v=71 for h=3 and d_v=91 for h=4, and decreasing thereafter. These inequalities are included in the replay. Since Q7=0 exactly, its omitted projection must cancel that of Q6, contradiction. Thus the claimed caps hold. Every nonisolated vertex of A belongs to some cover neighborhood, so after deleting isolates its size is <=7 times the cap. Isolate deletion preserves the root.

Replay from repository root:

    python3 problems/imaginary-independence-root-minimum/sims/six-cover-nearroot-agent3.py

This is stronger than the previously established nonvanishing at cover six for these h in that it gives a uniform margin on the residue-compatible subclass, and an explicit all-order degree cap at cover seven. It does not claim uniform nonvanishing margin among graphs not satisfying the congruence, nor an upper-bound witness.
