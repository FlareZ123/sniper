# Bicyclic minimum: exact phase transition (Agent82, 2026-12-10)

Companion to [the maximum theorem](bicyclic-extremum-agent82.md). We use the three family formulas and electrical derivation there. This is a new complete extremal theorem within the same dossier; no additional numbered original count.

**Theorem.** Among connected simple n-vertex graphs of minimum degree two with n+1 edges, the unique (up to isomorphism) minimizer of the stationary hitting-time NBRW Kemeny constant is:

- theta with three path lengths (1,2,n-2), for 4 <= n <= 224;
- two cycles of lengths 3 and n-3 connected by one edge, for n >= 225.

There is no equality at the crossover. No such graph exists for n<4.

**Proof.** Write m=n+1. The bicyclic core trichotomy is exhaustive: theta, figure-eight, barbell. For theta lengths a<=b<=c, a>=1, b>=2, a+b+c=m, the numerator over 18m^2 is
```
10m^3-24m^2+2m+3(m-1)(ab+ac+bc)+3abc.
```
Fix b and a+c. The variable part is 3(m-1+b)ac, strictly increasing in ac. Replacing (a,c) by (1,a+c-1) decreases it strictly unless a=1; this is admissible. Then fix a=1 and b+c=m-1; the corresponding coefficient is positive again, so reducing b to 2 minimizes strictly. Thus the unique minimizing theta has lengths (1,2,m-3), with numerator
```
T=10m^3-15m^2-22m+3.
```
The figure-eight numerator over 18m^2 is (m-2)(10m^2-m+6ab), where a,b>=3 and a+b=m. Minimize ab at (3,m-3); the resulting numerator exceeds T by 12m^2-66m+105>0 for m>=6 (positive leading coefficient and negative discriminant).

For a barbell let c be connector length (1<=c<=m-6), a,b>=3, a+b=m-c. Its numerator over 24m^2 is A+B ab, where
```
A=15c^3-33c^2m+9c^2+21cm^2+6cm+6c+13m^3-27m^2+2m,
B=21m-45c-18.
```
Define Q(c)=A+3(m-c-3)B and P(c)=A+(m-c)^2 B/4. When B>=0 the numerator is at least Q(c), achieved by (a,b)=(3,m-c-3); when B<0 it is at least P(c), since ab<=(m-c)^2/4. For u=m-c-6>=0 and v=c-1>=0 direct expansion gives
```
3P(c)-4T = (59/4)u^3+42u^2v+273u^2+24uv^2+528uv+1777u
            +8v^3+192v^2+1840v+4152 >0.
```
Thus every barbell with B<0 is strictly worse than the minimum theta. For B>=0 we have
```
Q(c)-Q(1)=(c-1)[21u^2+9uv+36u+3v^2-6v+21].
```
The bracket is strictly positive, since 3v^2-6v+21=3(v-1)^2+18. At c=1, B=21m-63>0 for m>=7, so this family attains Q(1) uniquely at the unbalanced cycles (3,m-4). Hence the global minimum is the smaller of T/(18m^2) and Q(1)/(24m^2) when m>=7; for m=5,6 the theta already wins.

The sign of Q(1)/(24m^2)-T/(18m^2) is the sign of
```
p(m)=3Q(1)-4T=-m^3+231m^2-1310m+2346.
```
For m=7+x with 0<=x<=218,
```
p(7+x)=x^2(210-x)+1777x+4152
       >= x(1777-8x)+4152 >0.
```
For m=226+x, x>=0,
```
p(226+x)=-x^3-447x^2-50126x-38334 <0.
```
The crossover is between m=225 and m=226 (n=224 and n=225). Strict comparisons establish uniqueness and complete the proof.

Exact boundary values p(225)=11346, p(226)=-38334. The polynomial identities can be checked by expanding the family formulas; the exact symbolic derivation and small graph check in the companion maximum theorem also cover the minimum formula inputs.
