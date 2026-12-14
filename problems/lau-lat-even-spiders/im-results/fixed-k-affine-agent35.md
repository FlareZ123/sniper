# Fixed-leg-count unbounded even spider families

**Author-level theorem (Agent 35, 2026-12-14).** For every integer t>=0 and each indicated fixed k, the local antimagic total chromatic number of the uniform spider with k legs of length a=2n is exactly two:

| n | k |
|---|---|
| 13+4t | 10,11,13,14,22,23,25,26 |
| 14+4t | 4,5,7,8 |
| 12+6t | 5,7,8,10,11,13,14 |
| 17+12t | 4,5,7,8,10,11 |
| 14+13t | 7,8,10,11,13,14,16,17,19 |
| 16+30t | 7,8,10,11,13,14,16,17,19 |

Seven explicit affine tables give 43 (possibly overlapping) unbounded progressions in parameter space. This is partial progress on Lau Problem 3.5, not a resolution of the original unrestricted problem. It complements A1/A9's mixed-block construction and A6's relocation/selective-root-swap criterion, as well as A1's high-leg-count families: here the leg count stays fixed while the leg length tends to infinity.

## 1. Literal construction

Let n>=2, k>=3. Number each leg i=1,...,k, with edges e_j(i) and nonhub vertices v_j(i) at depth j=1,...,2n. A two-weight total antimagic labeling is a bijection from the vertices and edges onto {1,...,4nk+1}, in which the incident-edge-plus-vertex sums equal H at the hub and even depths and O!=H at odd depths.

Use the mixed-block model of [A1+A9](all-lengths-agent1-agent9.md), with E_r=r and D=1. The single blocks E_r (0<=r<n), F_r (0<=r<n-1), S, and double blocks [V_r,V_r+1], [M,M+1] partition [0,4n) in integer block indices. Impose
```
r + F_r + V_r = 2M-1  (0<=r<n-1),
n + S = M.
```
Originally every nonhub label belongs to one or two consecutive k-label blocks. Move the hub to h=nk+1, shifting every nonhub label above nk upward by one. Since the E blocks occupy exactly [1,nk], the shifted labeling is a literal permutation. Explicitly, before root swaps use
```
e_(2r+1)(i) = (r+1)k+1-i
e_(2r+2)(i) = (F_r+1)k+2-i
v_(2r+1)(i) = V_r k+2i+1
v_(2r+2)(i) = V_r k+2i            (0<=r<n-1)

e_(2n-1)(i) = nk+1-i
e_(2n)(i)   = Mk+2i+1
v_(2n-1)(i) = (S+1)k+2-i
v_(2n)(i)   = Mk+2(k+1-i).
```
The singleton columns use all their k labels; paired columns use alternate parities of their combined 2k labels. Thus the label set is exactly {1,...,4nk+1}. Direct substitution of the two block identities gives the internal odd and even weights, including the terminal odd vertex and the leaf:
```
O=(2M+1)k+4,
H=(2M+2)k+3.
```
They differ by k-1>0. The hub's initial weight is nk+1+k(k+1)/2.

As in A6, swap the first edge label with the first vertex label on any chosen set I of q distinct legs. That transposition leaves every nonhub weight unchanged, since the first vertex sees both exchanged labels and every other nonhub vertex sees neither. The hub increment for leg i is (V_0-1)k+3i. Hence if s=sum(I), hub equality holds precisely when
```
6s = k(A-k)+4,  A=4M+3-2n-2q(V_0-1).
```
Every integer s between q(q+1)/2 and q(2k-q+1)/2 is the sum of q distinct elements of [1,k]. Indeed the ordered indices can be written i_j=j+b_j with 0<=b_1<=...<=b_q<=k-q. For any total b in [0,q(k-q)], divide b by q and use offsets equal to the quotient, with the final remainder offsets one larger. Thus the displayed scalar equality and interval conditions are sufficient, without any further search.

## 2. Affine extension lemma

Fix a base n0, M0, S0 and an array (f_i,v_i,c_i), i=0,...,n0-2, with each c_i a nonnegative integer. Set d=sum c_i>0 and n=n0+dt. At t=0 tile the integer block interval [0,4n0) by the following tagged intervals, in increasing order of their starts:
* E begins at 0, length n0;
* M begins at M0, length 2; S begins at S0, length 1;
* F_i begins at f_i, length 1; V_i begins at v_i, length 2.

Preserve their order for all t. Replace lengths by n for E, the same constants for M,S, and L_i=1+c_i t and 2L_i for F_i,V_i respectively. Each affine start is its base start plus t times the sum of preceding length slopes. The total length is 4n automatically. Thus the tiling identity holds for every nonnegative integer t; no interpolation from finitely many graphs is involved.

Write f_i(t),v_i(t),M(t),S(t) for these affine starts, R_i(t)=sum_{j<i}L_j(t). Expand run i into its L_i mixed rows
```
r = R_i(t)+j,
F_r = f_i(t)+j,
V_r = v_i(t)+2(L_i(t)-1-j),  0<=j<L_i(t).
```
The F and V blocks fill their intervals. The required row equation is independent of j and equivalent to
```
R_i(t)+f_i(t)+v_i(t)+2L_i(t)=2M(t)+1.
```
The terminal equation is n+S(t)=M(t). Every equation is affine in t, so two coefficient checks per equation prove it universally.

In the expanded first row V_0(t)=v_0(t)+2c_0 t. For fixed q and k, it suffices to additionally check the single slope equation
```
4 M' - 2d - 2q(v_0'+2c_0)=0.
```
This makes A constant. Any choice (k,s) satisfying the base scalar equality and distinct-sum interval then works for **every** t>=0. This lemma is the extension of A6's relocation criterion used here.

## 3. Explicit coefficient certificates

The seven complete arrays are in [fixed-tables.json](../sims/fixed35/fixed-tables.json), exact Git blob fd6c32c1d722c47f9f6d10a8368a5867a747cda5. Each record specifies n0,M0,S0, ordered pairs (f_i,v_i), ordered slopes c_i, d, q, and triples (k,s,A). Their derived affine parameters and constant A are:

| n | M | S | V_0 | q | A |
|---|---|---|---|---:|---:|
| 13+4t | 34+10t | 21+6t | 50+16t | 1 | 15 |
| 13+4t | 37+10t | 24+6t | 50+16t | 1 | 27 |
| 14+4t | 35+10t | 21+6t | 54+16t | 1 | 9 |
| 12+6t | 31+16t | 19+10t | 23+13t | 2 | 15 |
| 17+12t | 43+30t | 26+18t | 22+16t | 3 | 15 |
| 14+13t | 37+35t | 23+22t | 18+19t | 3 | 21 |
| 16+30t | 41+78t | 25+48t | 20+42t | 3 | 21 |

Every entry and coefficient identity is checked by [verify-fixed.py](../sims/fixed35/verify-fixed.py). The program also independently builds full literal witnesses at t=0,1,2,5 for all 43 progressions (172 exact permutation/incidence/hub checks). To reproduce:
```
python3 problems/lau-lat-even-spiders/sims/fixed35/verify-fixed.py
```
The coefficient checks, rather than the finite diagnostic instances, establish the theorem. Exact cover over block positions found the base arrays and linear programming suggested nonnegative growth vectors with rational entries. Denominators were cleared and every proposed integer vector was checked in exact arithmetic. Neither a numerical solver nor bounded search is a proof dependency.

Since the spider has an edge, no proper labeling can have one weight; the explicit two-weight labeling proves equality. QED.

Independent nonauthor mathematical review and scoped novelty checks pending. No new original-problem count. In this fixed-hub-relocation model, the scalar equality forbids k divisible by 3 (left side divisible by 3; right side congruent to 1 for k divisible by 3), so this route alone cannot cover all fixed k. This is a restriction of the model, not an obstruction to arbitrary labelings.
