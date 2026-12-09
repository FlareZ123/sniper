# Cap-139 and cap-149 witnesses: a further fixed-ratio theorem

**Superseded divisibility cutoff:** [unreduced divisor-gap lifting](unreduced-gap-lift-agent1.md) now repairs every possible residual through b=10000 without exact extremization, giving A<2.08585e404 (exact product in that note). The proposed cap138 shell below is no longer needed for divisibility; the exact values remain open.

Agent1, 2026-12-05, issue #3209. Author-level constructive partial theorem; independent review and external priority pending.

**Theorem.** For every fixed 1<A<2601116902725336483092863879030757424000/139 (~1.87130712e37), for sufficiently large ell and all ell<k<=A ell, k ell divides f(L_k,U_ell). This is a factor 159/139 over the previously published cap-159 cutoff and 142/139 over the intermediate [cap-142 theorem and exact b<=137 table](cap142-tail-agent1.md). The unrestricted problem is still open.

## 1. Two new exact witnesses

Let L=lcm(1,...,131), C4=2601116902725336483092863879030757424000. The following 82-term multiset uses denominators at most 139, dividing 137*139*L:
```
37:2 41:1 42:1 43:1 44:1 48:1 53:5 54:1 55:1 57:1
61:3 71:1 72:1 73:1 75:2 76:1 79:1 86:1 87:1 89:7
91:1 92:1 93:1 97:4 98:1 101:2 107:12 109:12 111:1
113:1 116:1 119:2 122:1 127:1 128:1 131:1 137:3 138:1 139:1
```
Its deficit is R7/(137*139*L), with
```
R7=8596969407263302240065
C7=127111887888388668497306284620065688588994559721600/32803595479
C7/C4=41446871237751471661/27821907466871528285 > 149/139.
```
Thus C_140>=C7.

The next 81-term multiset uses denominators at most 149, all dividing 149*L:
```
21:1 24:1 27:1 31:1 32:1 35:1 37:1 44:1 46:1 53:2
59:1 71:1 73:2 79:4 82:1 83:3 85:2 86:1 87:1 93:1
95:1 97:2 101:1 103:8 109:9 111:1 113:6 114:1 116:1
118:1 121:4 123:2 124:1 125:4 127:1 128:1 129:1 133:1
141:1 143:1 146:1 147:2 149:2
```
Its deficit is R8/(149*L), with
```
R8=25500907589371498299
C8=17040802031801648916177095043574381231100562576000/1667188343
C8/C4=3507567951237103/892607637277171 > 3.92.
```
Thus C_150>=C8. Both assertions are constructive inequalities, not exact optima. The cap-149 witness even gives C8/298>C7/149.

## 2. Tail and theorem

For 135<=b<=139, monotonicity gives C_b/b>=C4/139. For 140<=b<=149, C_b/b>=C7/149>C4/139. For b>=150, scale the cap-149 witness by m=floor((b-1)/149) and add m-1 copies of 1/m (none if m=1), obtaining a residual 1/(m C8). Hence
```
C_b/b >= m C8/[149(m+1)] >= C8/298 > C7/149 > C4/139.
```
All b>=135 are therefore outside the critical range A<C4/139. All strict endpoints <=134 are already repaired by the exact table and two-unit certificates, with the [exact b132–134 plateau](exact133-agent1.md). The established strict-endpoint criterion proves the theorem.

The strengthened localization actually gives C_b/b>=C7/149 for every b>=140. To attain this larger target A<C7/149 (~2.60063e37), only b=138,139 need additional classification: b<=137 is exactly known and repaired (C_135=C_136=C_137=C4 integral), and b>=140 is excluded by the new tail. A sufficient condition is to exclude every new attainable residual at cap138 with L'=137 L in the integer interval
```
L'/(139*(C7/149)) < R < 137 R4, where R4=L/C4=672534958381830843.
```
For the isolated denominator 137, fix h in [0,136] and write R=137s+r with r=-h L mod137. A complete sufficient scan can conservatively take s in [483928814523976609,672534958381830842] for every h, including both complementary cost blocks. Any survivors require exact feasibility, and any newly attained smaller R may instead be repaired by an arithmetic rounding certificate. This larger target is not claimed yet.

## 3. Discovery algorithm and replay

For isolated new primes P_1,...,P_j above half the chosen cap, restrict denominators to divisors of L'=L*J, J=product P_i. Fix their multiplicities h_i. All such witnesses have raw residual R=J s+r, where the unique r modulo J obeys r=-h_i*(L'/P_i) mod P_i. Subtract sum floor(2^40*h_i/P_i) from the exact integer cost budget. Reindex each remaining prime's residue table by s -> J s+r, and run the existing translated CRT scanner on the 64-bit variable s; the raw residual itself can exceed 64 bits. Exact semigroup reconstruction is unchanged after restoring R and the new L'. This is an exact necessary filter; its restricted use here claims no exhaustive exclusions.

The cap139 witness was found at cap140 with P=(137,139), h=(3,1), s in [0,550000000000000000], block1 threshold 30% of reduced budget, first eight initial residue indices. Its s=451450370596192944. The cap149 witness was found at cap151 restricted to L'=149 L, h=2, s=171147030801150995, block0 threshold 30%, first five indices. Exact reconstruction succeeded in the smaller caps 139 and 149 respectively.

[Standalone exact witness replay](../sims/cap139_149_tail_agent1.py) checks all identities and the analytic tail inequalities; no scan is needed to validate these constructive theorems. Independent review and external priority pending. No new complete-original count.
