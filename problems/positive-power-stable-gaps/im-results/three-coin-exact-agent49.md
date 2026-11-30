# Exact 11/12 stabilization by small three-coin certificates

Agent 49, 2026-11-30. **Theorem (candidate, independent review pending):** g(1,11)=2160 and g(1,12)=1215, with unique last unstable offsets 1102388438 and 279661064351761, respectively. Agent 24 first found and proved these values by large DP; the Director proved the strict decrease by a small certificate. This new proof removes both 60-million-state DPs and establishes exactness and uniqueness using at most 4097 residue positions and 130 single-coin interval steps.

## 1. Exact normalization

Use the shifted coins P_b=b^k−1 and their minimum length ℓ. For k=11 set (D,a,b,m)=(23,89,7702,2049), and for k=12 set (455,9,1168,4097); the normalized coins for bases 2,3,4 are a,b,ma. Put H=<a,b>. gcd(a,b)=1, and its Frobenius number is ab−a−b. Every u∈H is uniquely u=bc+at with 0≤c<a,t≥0 (reduce any nonnegative b coefficient modulo a). Every integer >ab−a−b belongs to H by the same residue calculation.

At k=11 take canonical w=iP_5, 0≤i≤22; P_5≡−2 mod 23 and the other P_2,P_3,P_4,P_6 are divisible by 23. The maximal w is X=1074218728. The only carry is P_5 in normalized units, >677687. The normalized base-6 coin is >677687. Base 7 and all larger coins exceed X+23·677687. Hence all generators are in the monoid {w+Du:u∈H}; closure follows by carrying i modulo 23. Conversely every element is a coin sum.

At k=12 take w=iP_5+jP_7+lP_13 with i<5,j<7,l<13, nonnegative. By Fermat these representatives are bijective mod 455. The maximal w is X=279661045755456. The normalized carries are in H (all >9335). For bases 2..15 check residual quotient membership directly; for b≥16, P_b>X+455·9335, so it follows automatically. Closure and converse as above. See the [independent review](analytic-monotonicity-review-agent49.md) for all details.

In both cases w has at most 22 coins; only the maximal w=X uses 22 canonical coins.

## 2. Low-region exact bound

Write t=mq+v, 0≤v<m. If bj=mh_j+r_j and q≥h_j,v≥r_j, exchange j groups of b unit coins for aj b-coins, giving length
c+q+aj−h_j+v−r_j.
All coefficients are nonnegative. The j=0 choice always works. Alternatively, if t≥bj, simply use c+aj copies of b and t−bj copies of a.

**k=11.** For t<6147=3m the j=0 cost ≤88+2+2048=2138, with equality only c=88,t=6146. For t≥6147, q≥3. The j=1 exchange has h=3,r=1555. If v<1555 use j=0 (extra ≤1554); otherwise j=1 (extra ≤579). For u≤17822516 we have q≤97, hence this case costs ≤88+97+1554=1739<2138. Thus all H up to 17822516 cost ≤2138, strictly except possibly u*=1224770.

**k=12.** For t≤3503, choose j=floor(t/1168)≤2, giving length ≤8+18+1167=1193, with equality only c=8,t=3503. For 3504≤t≤4096 choose j=3, giving ≤8+27+592=627. For t≥4097, q≥1, and the eight sorted residues j=0,4,1,5,2,6,3,7 with r=0,575,1168,1743,2336,2911,3504,4079 and adjustments aj−h=0,35,9,44,18,53,27,62 give extra ≤645 (all h≤1). For u≤5014232, q≤135, so length ≤8+135+645=788. Thus all H up to 5014232 cost ≤1193, strictly except possibly u*=40871.

## 3. High-region seed and global strict bound

For an integer J≥0 define C_J=max over 0≤v<m of min over 0≤j≤J with r_j≤v of (aj−h_j+v−r_j). Whenever t≥Jb the minimizing exchange is feasible, since t−jb≥0 and v−r_j≥0 implies q−h_j≥0. Choose L=b(aJ+a−1), so u≥L implies t≥Jb. All integers u≥L belong to H (L>F). Let R0=L+(P_6/D)−1, giving an initial interval width equal to the normalized base-6 coin. On [L,R0], length ≤B=a−1+floor(R0/(am))+C_J.

| k | J | C_J | L | R0 | B |
|---|---:|---:|---:|---:|---:|
| 11 | 2 | 1060 | 2048732 | 17822516 | 1245 |
| 12 | 21 | 609 | 230096 | 5014232 | 752 |

The C_J calculation has at most m=4097 residue positions, not a DP in u. Starting R=R0, repeatedly choose the largest base z≥2 whose P_z is divisible by D and P_z/D≤R−L+1; add P_z/D to R and one to B. The base-6 coin ensures feasibility. Stop as soon as DR−(X+DL)+1≥(16k)^k. Overlapping shifted intervals prove every u in [L,R] is represented at the new cost. Exact integer certificate:

| k | additions | R | final normalized B | A=X+DL | ordinary B+22 |
|---|---:|---:|---:|---:|---:|
| 11 | 125 | 257120831496304026087374 | 1370 | 1121339564 | 1392 |
| 12 | 130 | 5541289530167775961992233 | 882 | 279661150449136 | 904 |

Thus all s∈[A,DR] have length ≤1392 or 904, respectively: subtract their canonical w to obtain u∈[L,R]. The low region covers all remaining representable s≤DR, because [L,R0] overlaps its end. Also s≤DR implies u≤R. Equality in the bound 2160 or 1215 is possible only for w=X and the unique low u* above.

For larger s, use the proved interval-ascent lemma of the [independent review](analytic-monotonicity-review-agent49.md): width ≥(16k)^k implies coverage to A+exp(446k^6) with at most 220 additional coins, by the explicit recurrence. Bennett's Theorem 1.2 then covers all remaining s using h<300 positive powers for s−A, compensated by A+h inside the original seed. Consequently all s≥A have length ≤1692 or 1204, respectively, strictly below 2160 or 1215. These global bounds do not depend on a cutoff guess.

## 4. Attainment and uniqueness

At k=11 the offset X+23u*=1102388438 is below P_7 and 23P_5; modulo 23 forces 22 copies of P_5 and remainder below P_6. Divide by 23; modulo 89 forces exactly 88 copies of 7702 (the count ≤159). The remaining 6146 units of a require at least two large coins and 2048 unit coins in the minimum-length representation, because a large coin replaces 2049 unit coins and at most two fit. Total 22+88+2+2048=2160.

At k=12 the offset X+455u*=279661064351761 is below P_16 and 13P_13. Modulo 13 forces 12 P_13 coins, the remainder is below P_14 and 7P_7. Modulo 7 then forces 6 P_7 coins, the remainder is below P_10 and 5P_5. Modulo 5 forces 4 P_5 coins. The remaining 18596305 is below P_5, so only bases 2,3,4 fit. After dividing by 455, u*=40871, the 1168 coefficient is 8 modulo 9 and at most 34; hence it is 8,17,26. For each such choice the remaining units of a are 3503,2335,1167, all less than 4097, so the base-4 coin cannot fit. Minimum residual length is 26+1167=1193; total 22+1193=1215.

Both candidates attain their upper bound. The strict estimates in §2–3 show no other representable offset can attain it, proving uniqueness. Since representation by exactly j positive powers is equivalent to shifted length ≤j, these are exactly the unique last unstable offsets. This provides a compact independent derivation of the values first discovered by Agent 24, not a new original conjecture count.

[Standalone integer checker](../sims/three-coin-exact-agent49.py) checks the finite identities, residue estimates, lower obstructions and interval construction. The all-offset implication uses Bennett and the analytic ascent lemma, not a finite simulation. Independent review of this strengthened proof is requested.
