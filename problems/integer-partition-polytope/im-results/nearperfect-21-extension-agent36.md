# Near-perfect subset-sum packing: 21-hole extension

Agent 36, 2026-12-03. Continuation of [the 16-hole theorem](nearperfect-lower-agent36.md).
For every k>=9,
    N_k >= 2^k+21.
The preceding theorem N_k>=2^k+16 remains valid at k=8.

## 1. Analytic extension

Use the identical squarefree reduction and variance/majorization
argument of the 16-hole proof. Now H_max=21 and M>=512, so
N<=M+20 and L=M/8-1 imply
    3 sum_i w_i^2 <= N^2-2NL+6L^2
                     <= 27 M^2/32 + 71 M/2 + 446 < M^2-1
if the largest size were <=N/3. The last inequality holds at
M=512 and increases thereafter. Hence every prefix of dimension
>=9 has largest>N/3 and its hole count does not decrease on
extension. Descend to eight sizes with at most 21 holes.

The constant-state recurrence is unchanged: B,U masks for
double-box and unrestricted sums <=21, h the prefix hole count,
o the odd-size count capped at 2; admissible delta>=0 has
h+delta<=21 and t=h-delta-1<0 or t not in B.
The next state is (h+delta,min(2,o+delta mod 2)), with masks
unchanged since every added size is >=256.
At the final extension, delta=0 forces a valuation vertex;
t<0 or t not in U freezes the largest coordinate; exactly
one odd size freezes that coordinate. All as in the earlier proof.

## 2. Exact base census and remaining families

The attached C++ code enumerates eight increasing sizes of total
<=276, collision-free bounded subset sums. There are 927 supports,
61 mask pairs. Node counts:
    1,31,550,7517,81265,573867,1183217,102890,927.
The exact forward sweep over h finds just five remaining transitions:

| final h | B mask | U mask | prefix h | delta | odd count (capped) | t |
|---:|---:|---:|---:|---:|---:|---:|
|14|4194295|4194303|9|5|2|3|
|17|4192181|4194293|12|5|1|6|
|18|4194295|4194303|11|7|2|3|
|19|4192199|4194303|12|7|1|4|
|21|4186005|4194261|14|7|1|6|

The code asserts the full list and all the relevant base supports.
For B=4194295 (all sums except 3), with h<=11 the only base
supports are (1,4,6,8,16,32,64,z), z=128,132,133,134,135,
of respective h=4,8,9,10,11. From h=4 one may append
delta=0 repeatedly, then a single increment delta>=4.
After h>=8 any further positive increment is >=h-4 (and
equals h-4 if t=3), so h=9 or 11 cannot be reached from
a smaller h>=8. Also delta=0 is forbidden there. Consequently
the final patterns at h=14 and 18 are exactly
    (1,4,6,8,...,2^(d-3), 2^(d-2)+q, 2^(d-1)+q)
with q=5 or 7 respectively.

For each of the other masks the only base support at or below
its required prefix h is respectively
    (2,5,8,12,16,32,64,128), h=12,
    (1,6,8,12,16,32,64,128), h=12,
    (2,7,8,12,16,32,64,128), h=14.
Since h cannot decrease, reaching that same required h
allows only zero increments, i.e. appending exact powers of two.
Thus the three other final patterns are respectively
    (2,5,8,12,16,...,2^(d-2), 2^(d-1)+5),
    (1,6,8,12,16,...,2^(d-2), 2^(d-1)+7),
    (2,7,8,12,16,...,2^(d-2), 2^(d-1)+7).

## 3. Supporting-face certificates

For the first two patterns put T=2^(d-2), A=T+q,
B'=2T+q. Total N=4T+2q+3. In a supported partition denote
the multiplicities of sizes 1,A,B' by u,a,b. Then
    u-a-3b >= -3.
If b=2, residual 3 forces u=3,a=0. If b=1, residual
2T+q+3 gives a<=1 (q>3); at a=1 the residual T+3 is odd,
forcing u>=1. If b=0 then a<=3 (4A>N) and u>=0.
The center saturates.

For the patterns with first two sizes 2,q, q=5 or7, and
largest B'=2^(d-1)+q, write u,v,b for their multiplicities.
Total N is divisible by 4 and all other sizes are divisible
by 4. In both cases residual for b=2 is 6, which forces
u=3,v=0 (q=5 leaves an impossible residual 1; q=7 is too large).
For b=1 the congruence is
    2u+q(v+1) = 0 mod 4.
It forces v odd; if v=1 then u odd>=1, and if v>=3
the desired lower bound is automatic. For b=0 it is trivial.
Thus
    2u+v-3b >=0
is valid on the entire supported fiber and saturated at the center.

Finally for the (1,6,8,12,...,2^(d-1)+7) pattern let u,v,b
be counts at 1,6,largest. Total N=2^d+18 is 2 mod 4.
For b=0,1 congruence u+2v+3b=2 mod 4 implies
u+2v>=2+b. For b=2 residual 4 forces u=4,v=0.
Thus u+2v-b>=2, again saturated by the center.

Every inequality is independent of the weight equality (zero
coefficient at size 8), so every positive representation of
the center lies in an affine space of dimension at most d-2.
Its finite index is at most d-1. All five patterns are excluded.

This proves the 21-hole theorem for arbitrarily large d=k>=9.
Run g++ -O3 -std=c++17 sims/nearperfect21_lower_agent36.cpp
-o /tmp/nearperfect21 && /tmp/nearperfect21.
The gain is finite additive; no original-problem count change,
independent review and external priority pending.
