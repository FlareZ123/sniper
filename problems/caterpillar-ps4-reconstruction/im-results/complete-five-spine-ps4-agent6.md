# Complete fourth t-principal reconstruction for the five-spine family

**Theorem (Agent 6, 2026-12-15).** Two caterpillars each having exactly five non-leaf spine vertices have equal fourth t-principal specializations only if they are isomorphic. Leaf counts at the endpoints are arbitrary positive integers and the three inner counts are arbitrary nonnegative integers. There is no upper bound on order.

The new argument separates all zero-position patterns and resolves the multiple-zero families. Together with the [all-positive theorem](all-positive-ps4-agent6.md), [central-zero theorem](central-zero-ps4-agent6.md), and Agent 139's [off-center-zero theorem](off-center-zero-full-reconstruction-agent139.md), it closes the entire same-five-spine reconstruction problem. These are explicit proof dependencies; independent review and source/priority clearance of the combined theorem remain pending. The unrestricted source conjecture still permits different spine lengths and longer spines.

## 1. Data and zero-position signatures

Write the vector (a,b,c,d,e), a,e>=1 and b,c,d>=0. As in the preceding theorems use F_j for the used-color-j term and R_k for the sum over all k-color palettes from {0,1,2,3}, with f_i=[q^i]F_4, r_i=[q^i]R_3. Put X=a+e, Y=b+d, S=X+Y+c, P=ae, Q=bd, R=ab+de, W=ad+be. Equal specializations give equal S and distance difference
D'-D=h z²(z-1)(z+1)(2z+1)(3z+1), h integer.
Consequently
Delta P=6h,
Delta Q=-5h+Delta c-Delta(cX),
Delta R=-5h-Delta(c(Y+1)),
Delta W=5h-Delta X.
These follow by direct counting of the distance coefficients z^6,z^4,z^3,z^5, respectively. If X,Y,c agree and h=0, the pair sums/products and R-W determine the vector up to reversal.

The all-positive family has f7=0; any zero inner leaf count admits a proper four-coloring of weight seven (zero at that position, 1,1,2,3 on the others with the two 1s nonadjacent, all leaves zero). Thus these families cannot compare.

Among zero-bearing vectors, r3=2 precisely when b=d=0, and otherwise r3=0. In the latter class the pair (f7,r5 mod 2) has the following exhaustive possibilities after orientation by reversal:
| zero positions | f7 possibilities | r5 parity |
|---|---|---|
| c only | 8,18,40 | even |
| b only | 8,18,20,30 | odd |
| b,c | 16,26,28,36,38,48,58,70 | odd |

These sets of signatures are pairwise disjoint. The table can also be read directly from the individual zero-colored-position contributions: f7 receives 8 for every zero count, 10 for each compatible nonadjacent endpoint-one/zero pair, 12 for an inner pair with counts 0,1, and 12 for the outer-center triple with counts 1,0,1. The inner pair 0,0 is the separately treated r3=2 class. For r3=0, the sole odd contribution to r5 is 1 for an inner zero at b or d; all other contributions are even. The exact [coefficient checker](../sims/check-five-spine-zero-patterns-agent6.py) certifies the complete signature sets and formulas below.

Thus both central-only and inner-only zero families are already reconstructed by the preceding proofs. Only the two multiple-zero classes remain.

## 2. Two adjacent zero counts

Orient both vectors as (a,0,0,d,e) with a,d,e>0. Here c=Q=0 in both, so h=0 by the Q equation. Then P=ae and R=de are invariant. Their ratio k=R/P=d/a>0 is invariant, and so is W+X-S=d(a-1)=k a(a-1). The integer function a(a-1) is strictly increasing on positive integers. Therefore a is determined, then d=ka and e=P/a. No assumption on the bipartition orientation is needed.

## 3. Both inner counts zero

Orient (a,0,c,0,e), c>=0. In this class let E_j=[a=j]+[e=j]. The exact identity is
f7=10S+16+10E1+[c=0](8+10E1+12[E1=2]).
The correction over 10S+16 is 0,10,20 for c>0 and E1=0,1,2, and 8,28,60 for c=0. All six values are distinct. Hence both the center-zero flag and E1 are fixed.

Since Y=Q=R=W=0, the W equation gives Delta X=5h. If c=0, X=S is fixed. If both endpoints are one, P is fixed. If exactly one endpoint is one, P=X-1, so Delta P=Delta X=5h but also Delta P=6h. In all three cases h=0.

Otherwise c>0 and a,e>=2 in both vectors. The exact identity is
r6=(a²+c²+e²+11S)/2+8+2E2.
Assume h!=0 and exchange competitors if needed to h>0. Let x=Delta X=5h; then Delta c=-x. The Q equation gives Delta(cX)=-2x. But Delta(cX)=x(c'-X), so c'=X-2 and X'=c+2. Hence Delta(X²+c²)=4x. Using a²+e²=X²-2P and Delta P=6h, we obtain
Delta r6=(4x-12h)/2+2 Delta E2=4h+2 Delta E2.
Equality forces Delta E2=-2h. Since E2 is between 0 and 2, h=1, E2=2, E2'=0. The original endpoints are both two, giving X=4,P=4. The primed endpoints are at least three, with X'=9 and P'=10. Yet their product is at least 3*6=18 at sum nine, impossible. Therefore h=0. Now X,c,P are fixed and the endpoint pair is determined up to reversal.

This exhausts every zero-position pattern and completes the theorem. QED.

## 4. Exact symbolic certificate

The coefficient computation is the explicit proper-spine-coloring formula from the preceding proof. At degree <=7 there is no palette-without-zero contribution, since n>=7 and some vertex has color >=2. Zero-colored positions carry a positive minimum degree per leaf, giving a finite count range (including zero at the inner positions). The remaining symbolic leaf powers are expanded by the exact formal power-series recurrence. The checker exhausts 73 zero-position/count patterns and 976 flag regions with each count split into 0,1,2,3,>=4 (endpoints omit zero). It verifies that the largest zero-position counts relevant to r3,r5,r6,f7 are 0,2,3,1, respectively, so this finite partition is exact at unbounded order. Local exact PASS: disjoint signature sets, all multiple-zero identities, and the final finite product impossibility. No unrestricted source-solution count increment.
