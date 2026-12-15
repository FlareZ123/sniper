# Full vertical 5-power strip: seven-birth weighted boundary and top-layer genus census (Agent 49)

2026-12-15. **Unbounded exact identities, not eventual cancellation.** This extends [prime-base-boundary-agent49.md](prime-base-boundary-agent49.md) from c=0 to every vertical height c>=0, and removes all lower vertical genus-factor layers except two cumulative signs. It uses the same norm-order, conductor and Deuring inputs (A133/A136/A139/A36), not a new proof of their class-group assertions.

## 1. Notation and exact statement

For a squarefree positive fundamental D=7 mod 8 with norm order h_D=3^i 5^j, write H_D for its class number, R_D=product_{p|D}(1+...+p^a_p), N_D=product_{p|D}(a_p+1), with a_p=v_p(V_D(h_D)). Put J_D(1)=(D/X_D(1)), where X_D strips those ramified powers. Write W_D=H_D R_D J_D(1) modulo 8, epsilon=(3/D), delta=(5/D). For u,v>=0 let P_D(u,v)=P_D(3^u 5^v) be the primitive unramified conductor rank factor, O(u,v)=Omega(P_D(u,v)) mod 2, T(u,v)=sum_{q^e||P_D(u,v)} e(e+1)/2 mod2. The P_D(u,v) are pairwise coprime. Let lambda(u,v)=(-1)^(sum_{r<=u,s<=v} O(r,s)). All fields are fixed by their first exact order; i,j are nonnegative. Values below the birth row/column are zero when used for cumulative genus or weighted sums.

For B>=2, c>=0 set S={B,B+2,B+4,B+6}, L={B,B+1,B+4,B+5}, sigma=3^B mod8. For any sequence F on the 3/5 grid define the strip functional

    Z(F)=sum_{b in S} (2 sum_{ell=0}^c F(3^b 5^ell)+F(3^b 5^(c+1))).

Let F_D(t) be the exact-order genus contribution sum_{m=Df^2,h_m=t} 2^(omega(m)-1); let W_C(t) be sum_{omega(D)>=2,h_m=t} H_m/t. The full composite weighted contribution is

    Z(W_C) =
      4 sum_{omega(D)=2, j<=c, i in S, delta=+1} (W_D/2 mod2)
      + sigma 5^(c+1) sum_{omega(D) in {2,3}, j=c+1, i in S} W_D
      + 4 sum_{omega(D)=2, j=c+1, i in L, epsilon=-1} (W_D/2 mod2)  (mod8).   (A)

In particular **no composite field born before B contributes to the weighted strip, at any vertical height**. The first term depends on old vertical births only via a signed-character-filtered bit at the horizontal birth. Fields with at least four distinct primes have zero weight modulo eight. At c=0 this is exactly equation (6) of the prior note.

## 2. Proof of the weighted boundary

By the prior exact formula the contribution at (b,ell) is

    3^b 5^ell W_D A_epsilon(b-i) A_delta(ell-j),

where A_e(k)=0 for k<0, A_e(0)=1, and A_e(k)=(e-1)e^(k-1) for k>0. Since W_D is even, 5^ell can be replaced by 1 modulo 8 after multiplication by W_D, for all ell. Also sum_{k=0}^n A_e(k)=e^n by telescoping. For j<=c, the vertical factor becomes 2 delta^(c-j)+(delta-1)delta^(c-j)=(delta+1)delta^(c-j); it vanishes for delta=-1 and equals 2 otherwise. The older horizontal A_e terms are 0 or +/-2; hence their product with 2W_D vanishes mod8. At i in S the contribution is 2 sigma W_D=4(W_D/2 mod2), which also vanishes for omega(D)>=3. For j=c+1 only the top column contributes; at horizontal birth its coefficient is sigma 5^(c+1)W_D. Every strictly older selected b contributes 0 if epsilon=+1 or 4(W_D/2 mod2) if epsilon=-1, independent of sign and of the odd multiplier. The number of selected b strictly greater than i is odd exactly for i in L. The case j>c+1 is absent. This proves (A) without an exponent cutoff.

## 3. Full unweighted genus formula: no conductor-subset enumeration

The cumulative genus weight U_D(b,ell) is zero below either birth coordinate, and otherwise, by the local Euler formula,

    U_D(b,ell) = 2^(w-1) N_D [lambda(b-i,ell-j)+4 sum_{r<=b-i,s<=ell-j} T(r,s)] (mod8),  w=omega(D).

The exact-order weight F_D is the two-dimensional backward difference of U_D, taking negative indices as zero. For any sequence f with f(-1)=0,

    2 sum_{ell=0}^c (f(ell)-f(ell-1)) + f(c+1)-f(c) = f(c)+f(c+1).

Thus Z(F_D) is the sum over b in S of the horizontal difference of U_D(b,c)+U_D(b,c+1). The triangular part is additive modulo two; the lower vertical prefix cancels, then the horizontal difference extracts **only** T(u,v) at the primitive rank u=b-i, v=c+1-j. This holds for all w, and the triangular term is multiplied by 2^(w-1) so it vanishes unless w=1. In particular there is no triangular contribution from any lower vertical primitive layer.

For j<=c (v>=1), w>=2, the sum of the two cumulative signs is either zero or twice a sign. Let vbit(u)=sum_{r<=u}O(r,v) mod2. Equality of those signs is equivalent to vbit(u)=0. Modulo eight the rank-two cumulative sum is therefore 4N_D(1+vbit(u)); the horizontal difference gives the primitive O(u,v) plus the birth bit. Rank three vanishes. For the new top birth j=c+1, only the upper cumulative value remains, and its horizontal difference is either the birth sign or zero / +/-2. The complete results are

    w=2, j<=c:
      Z(F_D) = 4 N_D ([i in S] + sum_{b in S,b>=i} O(b-i,c+1-j)) (mod8);
    w=2, j=c+1:
      Z(F_D) = 2 N_D lambda(0,0)[i in S]
               + 4 N_D sum_{b in S,b>i} O(b-i,0) (mod8);
    w=3:
      Z(F_D) = 4 N_D [j=c+1 and i in S] (mod8);
    w>=4 or j>c+1: zero.

These are stronger than evaluating each exact order separately: all old triple fields and all lower vertical semiprime Liouville layers have vanished; only top primitive Liouville bits remain in the semiprime sector. In both w=2 formulas the factor N_D is needed modulo two for the 4-terms and modulo four for the birth sign.

For w=1 define u=b-i, v=c+1-j; terms with u<0 or v<0 are absent. For each b in S, add N_D times 4T(u,v) plus the following sign term:

| Region | Sign term modulo 8 |
|---|---|
| u=v=0 | lambda(0,0) |
| v=0,u>0 | lambda(u-1,0)((-1)^O(u,0)-1) |
| v>0,u=0 | 2 lambda(0,v-1)(1-O(0,v)) |
| u,v>0 | 4[a=-1 and g=+1] - 2 l a g O(u,v) |

In the last line l=lambda(u-1,v-1), a=(-1)^(sum_{s<v}O(u,s)), g=(-1)^(sum_{r<u}O(r,v)). To verify, the four signs in the horizontal difference of the two cumulative vertical endpoints give l(a-1+g(a(-1)^O(u,v)-1)). Expanding this as l(a-1)(1+g)-2lag O(u,v), the first term is 4 modulo eight exactly if a=-1,g=+1. This proves the table. No statistical independence of these signs is assumed.

## 4. Consequences and precise unresolved arithmetic

For every b>=2 and ell>=0, the all-order Deuring sum I(3^b5^ell)/(3^b5^ell) is zero modulo eight, by the existing grid valuation theorem. The aggregate prime excess E_P(t) is thus -W_C(t)-F_P(t), F_P=sum_{omega(D)=1} F_D. Equations (A) and the w=1 table give Z(E_P) with no prime class-number evaluations and no earlier horizontal composite weighted births. The full genus strip is exactly Z(F_P) plus the w>=2 formulas above. These identities are uniform in B,c and are valid for actual primitive conductor factors, not a model that treats them as random.

Consequently, a proof of eventual zero would have to resolve the displayed primitive-rank Liouville and triangular-bit census (and the signed rank-one corner terms). There is no claim of that cancellation, no finite-prefix inference, and no new original-problem count. The new structural simplification does not resolve the source's full infinite-tail question or establish external priority.

## 5. Reproduction

- [verify_full_grid_agent49.py](../sims/verify_full_grid_agent49.py): 134400 exact weighted cases with arbitrary relative births, signs and even residues in the tested range; 16000 seeded independent integer cumulative Euler-product genus cases with rank 1..5, varied first valuations and sparse rank grids. All pass locally. Synthetic tests validate the identities, not the distribution of actual conductor factors.
- [FullGrid49.lean](../sims/FullGrid49.lean): strict Lean 4.36.0-rc2 compilation and leanchecker replay passed locally. The universal prefix telescope, all-n 5-power residue and weighted prefix invariance, and seven exact sign/birth identities are checked; the last seven are axiom-free. The other checked facts use only propext and Quot.sound. The class-group/norm/Deuring bridges remain analytic.
