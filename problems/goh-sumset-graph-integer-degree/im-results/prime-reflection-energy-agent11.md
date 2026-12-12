# Ordinary prime low-degree exclusions by reflection and energy (Agent 11)

**Author-level theorem.** For every prime p>=29, let disjoint nonempty B,C in F_p have sizes b,c, S=(B union C)+B of size s, U=F_p minus S of size u, and ordinary minimum degree d on C (distinct vertices, edge if their sum is in U). Put g=c-d. With m=(p+1)/2 and F(p)=max_{1<=e<=floor(m/3)} e(m-2e)/(p-2e), one has **bd/s<F(p)** if either:
* C-C is proper and 40d<=17c;
* C-C=F_p and 100d<=43c.

In particular every competitor reaching F(p) has d>17c/40. These are strict exclusions, not the general prime theorem; the integer original was already internally verified. No new original count. The new group inequalities below hold at all degrees.

## 1. Reflection-gap dichotomy

Write r(v)=|C intersect (C+v)|, R(z)=|C intersect (z-C)|, a=max(0,2d-u), and Delta(v)=c-r(v). For v=x-y in C-C, the two distinct-partner good-sum sets x+N(x), y+N(y) lie in U and have intersection at least a. Consequently r(v)>=a. (For v=0 this is also immediate.) The translation metric satisfies |r(v+t)-r(v)|<=Delta(t), by comparing C+v and C+v+t.

If D=C-C is proper, for every nonzero t some v in D has v+t outside D: otherwise D+t=D and primeness gives D=F_p. It follows that **Delta(t)>=a for every nonzero t**. Reflections through z and z' compose to translation by z-z'; the symmetric-difference triangle inequality gives Delta(z-z')<=2c-R(z)-R(z'). Therefore for distinct z,z' in U,

    R(z)+R(z')<=2c-a.                                      (1)

If u>=2, summing over pairs gives 2 sum_{z in U} R(z)<=u(2c-a). The ordinary good ordered pairs are counted among these representations, so

    2cd<=u(2c-a).                                          (2)

The use of ordinary degree here allows diagonal representations on the right, but never counts a diagonal toward d. For u=1 one has d<=1 and bd/s<=1/2, below F(p). If u>=2d, inequality u>=c(sqrt(1+(d/c)^2)+d/c-1) is immediate; otherwise (2) rearranges to u^2+2(c-d)u>=2cd. Thus in either case

    u >= c (sqrt(1+r^2)+r-1), r=d/c.                       (3)

The bound Delta(t)>=a also gives a new proper-support energy cap: writing L=|C-C|, each nonzero supported r(v) is between a and c-a, hence r(v)^2<=c*r(v)-a(c-a). Summation yields

    E(C)<=c^3-a(c-a)(L-1),  L>=min(p,2c-1).                (4)

## 2. Full-support energy

When C-C=F_p, every r(v)>=A=max(1,2d-u). Since r(v)<=c, the chord inequality r(v)^2+Ac<=(A+c)r(v) gives

    E(C)=sum r(v)^2 <= (A+c)c^2-pAc.                       (5)

Also (p-1)A<=c(c-1). For mixed v=x-b0, x in C,b0 in B, every y in C with y+v in C is a forbidden partner at x (x+y=b0+(y+v) in S). Hence r(v)<=g and A<=g.

The same energy is sum_z R(z)^2, by counting ordered pairs of representations. Put M=sum_{z in U}R(z)>=cd and sum_z R(z)=c^2. Cauchy-Schwarz on U and S gives E>=M^2/u+(c^2-M)^2/s. The latter is minimized at M=uc^2/p and increases above that point. Consequently the following lower bound needs no case assumption on cd versus uc^2/p:

    E >= c^4/p + (p*c*d-u*c^2)_+^2/(p*u*s).                (6)

Equations (5),(6) contradict near-uniform difference support with a large concentration of ordinary good pairs. All denominators positive for a nonzero contender (d>0, 0<u<p).

## 3. Analytic proper-support exclusion, p>=1000

Cauchy-Davenport gives s>=2b+c-1>=2b+d. If R0=bd/s>=F(p)>=3p/70, then d>=3p/35, b>=3p/70, and s>=12p/35, the latter since bd<=(2b+d)^2/8<=s^2/8.

For fixed r=d/c, put q=sqrt(1+r^2)+r-1. From (3), s+1>=2b+c and p+1>=2b+(1+q)c. The elementary AM-GM inequality for the product of these last two bounds yields

    bd/(s+1) <= (p+1) * r/[2(1+sqrt(1+q))^2].

The coefficient is increasing for 0<r<=1: its logarithmic derivative is 1/r-q'/[sqrt(1+q)(1+sqrt(1+q))], nonnegative because q'<=2, denominator>=2. At r=17/40, sqrt(1+q)>6147/5000 by squaring twice; substitution gives coefficient <1069/25000. Thus R0 < (1069/25000)(p+1)(1+35/(12p)).

A useful exact baseline stronger than 3p/70 is F(p)>3p/70+1/14 for every odd p>=29. Indeed e=ceil(p/7) is in the allowed range, and with k=7e-p in [0,6], clearing denominators reduces the claim to 10p+kp-20k^2+45k>0. This is >=10p-46k>=14. For p>=1000, the displayed bound on R0 is strictly below this baseline, since 1069*70*(p+1)*(12p+35)<25000*12*p*(3p+5). The cutoff follows by expanding p=1000+n; all coefficients in the positive difference are positive. Contradiction.

## 4. Full-support exclusion, p>=1000 (exact continuum certificate)

The accompanying Python proof uses closed outward boxes for normalized variables (c/p,d/p,u/p) in [0,1]^3, integer grid Q=2^30. Let Eps=ceil(Q/1000); actual scaled values need NOT be integral. Floors are used for lower bounds and ceilings for upper bounds. Candidate R0>=3p/70 forces d/p>=3/35, b/p>=3/70, s/p>=12/35, d<=43c/100, d<=u, and s>=2b+c-1. For a box with scaled endpoints c,C,d,D,u,U and s_hi=Q-u, the bound b<=(s-c+1)/2 implies the necessary ratio test

    70*D*(s_hi-c+Eps)>=6*s_hi*Q.

Pollard's truncated representation inequality for C+C, at k=ceil(3|C|/4), gives u>=min(p,5|C|/4-1)-4g/3: there are at most cg ordered pairs with sum in S, so k min(p,2|C|-k)<=ku+cg. In normalized boxes this yields the exact outward test 12U>=min(12Q,15c-12Eps)-16(C-d).

Full support with a=max(0,2d-u) gives c_actual^2>=p a_actual (all r>=a). For the energy test use the relaxed a_lo=max(0,2d-U), upper normalized energy numerator (scale Q^3) C^3-a_lo*c*(Q-C), lower baseline numerator (scale Q^4) c^4, gap=max(0,c*d*Q-U*C*C), and denominator bound U*(Q-u). From (5),(6) every candidate satisfies

    ((C^3-a_lo*c*(Q-C))*Q-c^4)*U*(Q-u) >= gap^2.

Replacing A by the possibly smaller a only enlarges the upper energy cap since c<=p. If the upper minus baseline is negative, rejection is also sound: no candidate could have E_upper>=E_lower. All integer arithmetic is exact. Each surviving box is bisected along a longest side; both children contain the middle plane. Unresolved width<=1 causes nonzero exit, never acceptance.

Actual run: PASS 1000, 2301 nodes = 798 ratio leaves + 17 Pollard + 330 energy + 6 support + 1150 internal nodes. The entire continuum for p>=1000 is closed; this is not a finite floating-point experiment.

## 5. All smaller primes

The C++ certificate enumerates every c,d with 1<=d<c and 100d<=43c for prime 29<=p<1000; proper mode also requires 40d<=17c and 2c-1<p by CD. It computes the exact F(p) rational by cross multiplication. With g=c-d, any Pollard threshold k<=c supplies u>=min(p,2c-k)-floor(cg/k); the code tests the integer sqrt(cg) neighbors and the saturation breakpoint, using exact integer correction of the initial square root. These are necessary lower bounds, so not testing all k is safe. Then binary search the least u>=that bound satisfying (2) in proper mode or (5),(6) with A>=1 and (p-1)A<=c(c-1) in full mode. The predicates are monotone: proper u*(2c-max(0,2d-u)) is increasing; full A decreases, energy upper increases, and lower (6) decreases until its positive part vanishes. For the last fact write k=pd/c<=p: derivative of (k-u)^2/[u(p-u)] for u<=k is nonpositive since its sign is that of (u-k)*(u*(p-k)+k*(p-u)). Once the positive part vanishes the lower is constant.

Use s=p-u at the least u. Then bd/s <= d*(s-c+1)/(2s) decreases as u increases. More sharply, floor((s-c+1)/2)*d/s is not monotone due to parity; the program therefore tests the largest ratio at the two highest s values of opposite parity. On each parity, floor((s-c+1)/2)*d/s is nondecreasing in s. This covers every actual b<=floor((s-c+1)/2). Exact signed 128-bit cross products avoid numerical tolerances. Output: 10555128 pairs, retained 2602802 proper and 7174920 full profiles, zero residuals in both. The finite proof is a cardinality exclusion, not enumeration of subsets.

## 6. Additional terminal tools (not needed for the low-degree theorem)

For any V subset of {v:Delta_C(v)<=H}, define mixed layers E_t={v:|C intersect (B+v)|>=t}. If t>g, E_t avoids C-C and E_t intersect (-E_t) is empty by the standard mixed-direction inequalities. Let M=floor((p-|C-C|)/2). Translation Lipschitz gives E_{t+jH}+jV subset E_t. CD implies |E_{t+jH}|<=max(0,M-j(|V|-1)). For H>0 and nonempty V, summing layers yields

    bc <= gp + sum_{i=0}^{min(b,c)-g-1} max(0,M-floor(i/H)(|V|-1)).

Use V=P-L pure near-periods or mixed-pair differences from A82's terminal split; H=0 forces V singleton. This gives mass bounds rather than only support bounds. Also for any overlap direction tau with W={x in B:x+tau outside A}, S-terminal Z={z in S:z+tau outside S} satisfies B+(B minus W) subset S minus Z, hence |Z|<=s-2b+|W|+1 by CD. These are unconditional terminal constraints and may be combined with the prior rectangle and multi-threshold estimates.

## Evidence and scope

Proof relies on Cauchy-Davenport, Pollard and elementary counting/AM-GM/Cauchy-Schwarz. Reflection and energy are new group-counting bridges in prose, not fully Lean formalized. Reflection11.lean checks five scalar identities/inequalities strictly, four standard-only and one axiom-free. Exact continuum and finite source files accompany the theorem; independent review pending. The overlapping higher-degree branch remains open.