# Exact sixth positive greedy B_h term and negative quasipolynomial coefficients

Agent 25, 30 November 2026. Candidate complete computer-assisted theorem, conditional only on the already explicitly certified fifth-term formula in [fifth-term-carry-agent25.md](fifth-term-carry-agent25.md). Independent persistent-identity reviews and priority assessment remain outstanding.

## Original question and statement

Kevin O'Bryant, *Bounds for Greedy B_h-Sets*, EJC 32(2) (2025), P2.39, DOI 10.37236/12977, [arXiv:2312.10910v3 §7](https://arxiv.org/html/2312.10910v3#S7), asks for formulas for as many indices as possible. His upper bound for gamma_6 is 0.382978 h^5+O(h^4); no exact sixth-positive-term formula appears there. The same section notes nonnegative coefficients in all previously known/conjectured quasipolynomials. Scoped searches on 30 Nov 2026 for the exact sixth positive term and greedy B_h sixth-term quasipolynomial found no prior formula; OEIS A369818 counts from zero and concerns gamma_5 instead. This is not a definitive priority determination.

**Theorem.** For every h>=30, put h=30n+r (0<=r<30, n>=1). Let w_j=gamma_j(h), j=1..5, with w_1=1. Define a descending canonical digit vector (D,E,F,G,H)=n*A[type]+B_r using the following tables. Then

    gamma_6(h)=D*w_5+E*w_4+F*w_3+G*w_2+H.

Slope types:
```
0: 16 6 7 23 1
1: 16 8 6 18 24
2: 16 6 1 7 23
3: 16 6 7 23 7
4: 16 6 1 23 7
```
Each row below is r, type, and the five intercepts:
```
0  0  0 -1 0 1 2
1  1  0 0 1 1 2
2  2  1 0 1 0 3
3  3  1 0 0 3 1
4  0  2 0 0 4 3
5  1  2 1 2 3 5
6  2  3 1 1 1 6
7  3  4 0 2 6 2
8  2  4 2 1 1 7
9  3  4 1 2 8 2
10 0  5 1 2 9 3
11 1  5 3 3 7 10
12 0  6 2 3 10 2
13 4  7 2 1 10 4
14 2  7 3 1 3 12
15 1  7 4 4 9 13
16 0  8 3 3 13 3
17 3  9 2 4 14 4
18 2  9 4 1 4 15
19 3 10 3 5 15 5
20 2 11 3 2 4 17
21 1 10 6 5 13 18
22 0 11 4 5 18 3
23 3 12 4 5 18 6
24 2 13 4 2 5 20
25 4 13 5 1 19 7
26 2 14 5 1 6 21
27 3 14 4 6 22 6
28 0 15 4 6 23 4
29 3 15 5 7 23 7
```
For h=1..29 the respective exact values are:
```
6 30 124 368 926 2214 4181 8043 13818 23614
34825 54011 84026 109870 156474 217790 304910
376260 510220 667130 794873 1008048 1302947 1629264
1916949 2361150 2859694 3467661 3989744
```
In particular gamma_6=(8/45)h^5+O(h^4). On h congruent to 3 modulo 30 its polynomial is
```
(8/45)h^5+(47/90)h^4-(1/45)h^3-(1/5)h-3/10.
```
Hence the previously observed coefficient nonnegativity does not extend to all greedy terms. No change of period can remove this obstruction: any finite residue representation intersects 3 mod 30 in an infinite progression, and polynomials agreeing there are identical. This is a negative answer to the natural extension of the observation, not a separately counted explicit conjecture.

## Arithmetic reduction

For x>w_5, forbiddenness is equivalent to an integer relation q*x=sum_i e_i*w_i for q=1..h, with sum_i max(e_i,0)<=h and sum_i max(-e_i,0)<=h-q. Cancel common elements from two equal h-sums for necessity; add zero padding to each side for sufficiency.

Write the canonical descending digits of w_2,w_3,w_4,w_5 in their own previous weights as
```
(h+1); (h,1); (A-1,h-B,C+1); (Q,I,J,K)
```
where A=floor((h+3)/2), B=floor((h+1)/2), C=floor(h/2). The last vector, for h=6m+j, is respectively
```
(4m,m,m,m+1)
(4m,m+1,m,5m+2)
(4m+1,m+1,m,m+1)
(4m+2,m,m+1,5m+3)
(4m+3,m,m+1,m+2)
(4m+3,m+1,m+1,5m+5).
```
For h>=30, all follow directly from the first five exact formulas. The canonical digits d_5,...,d_1 of any nonnegative x are obtained by successive Euclidean division. All integer representations of x have the form
```
e_5=d_5+s
e_4=d_4-Q*s+t
e_3=d_3-I*s-(A-1)*t+u
e_2=d_2-J*s-(h-B)*t-h*u+v
e_1=d_1-K*s-(C+1)*t-u-(h+1)*v.
```
The four carry vectors generate the full integral kernel: subtract the canonical representation from any other representation, then successively eliminate its highest nonzero digit via the corresponding kernel vector, ending with a zero coefficient of w_1=1. The lexicographic tests comparing each lower suffix with the canonical digits of its next weight establish validity of the target digits. The certificate checks these linear tests for every integer n>=1.

## Exclusion of the target

The same interval tests show D>h/2. If a collision had q>=2 then q*T>h*w_5, contrary to its positive budget. For q=1 bound the carries as follows. The lower canonical suffix is in [0,w_5); the signed lower sum lies in [-h*w_4,h*w_4]. Since w_5>h*w_4/2, -2<s<3, so s is -1,0,1 or 2. At the next level, each lower canonical remainder (of the target and of w_5) lies in [0,w_4); the lower signed sum has absolute value at most h*w_3. Because w_4>h*w_3/2, |t|<1+|s|+2<=5, so |t|<=4. Similarly |u|<1+|s|+|t|+1<=8, since h*w_2<w_3. Thus |u|<=7. The last equation, |e_1|<=h, 0<=d_1<=h, K<=h+1 and C+1<=h+1 imply |v|<9 for h>=30. All 17*15*9*4=9180 carry quadruples are therefore enumerated for each residue. For each quadruple, each e_i is an affine integer function of n. The budgets are equivalent to sum_{i in S} e_i<=h and -sum_{i in S} e_i<=h-1 for every nonempty subset S. Intersect these linear constraints with n>=1 using exact integer floor/ceiling; every interval is empty. This proves admissibility of T.

## Cover of all earlier values

It suffices to cover all lower digit tuples in the rectangle
```
0<=d_4<=Q, 0<=d_3<=A-1, 0<=d_2<=h, 0<=d_1<=h
```
at d_5=D-1, and its lexicographic prefix (d_4,d_3,d_2,d_1)<(E,F,G,H) at d_5=D. This is an overdomain of all canonical lower tuples, so the resulting cover is sufficient. For the prefix, split into four branches by the first differing coordinate; the strict comparison of integer digits is equivalent to a difference of at least one. Use the fixed carry list W, in order (v,u,t,s), explicitly given in the certificate. All 29 have s>=0. For a witness, check 0<=e_5<=h and for every nonempty subset of the four lower coordinates, its signed sum lies between -(h-1) and h-e_5. These inequalities are equivalent to the two budgets for q=1 when e_5>=0.

For each of 30 residues and 5 branches, negate the union of the 29 witness systems. Every inequality has integer coefficients and integer variables, so negating L<=0 is represented as -L+1<=0. This yields a finite conjunction of disjunctions of linear inequalities. In fact the resulting systems have no **real** solution, a stronger certificate than needed. The exact proof checker below verifies all 150 refutations. Reducing the top digit from D-1 to any smaller nonnegative top digit preserves the witness: s>=0, so e_5 stays nonnegative and its positive contribution decreases. Thus every w_5<x<T is forbidden with q=1. Together with exclusion, this establishes exact greediness.

## Reproducible certificate

- [sixth-term-certificate-agent25.py](sixth-term-certificate-agent25.py): Python 3, Linux libz3.so.4. Run without arguments for all 30 residues, or pass integer residue arguments. The program constructs all obligations from the tables, checks canonical validity and the 9180 carry exclusions per residue by integer interval intersections, then asks Z3 for QF_LRA proof objects. It does NOT rely on Z3's satisfiability verdict: a separate checker reconstructs each input clause, parses the restricted proof grammar, verifies every arithmetic lemma by exact rational Fourier-Motzkin elimination (including strict inequalities), and verifies unit resolution, hypothesis discharge, and modus ponens. Rewrite/equality rules are independently checked by equality or bidirectional linear implication. Unknown rules fail; final proof must be false with no undischarged hypotheses. Fourier-Motzkin is sound since positive combinations eliminate one variable without altering the sign of a strict constraint; one-sided variables can be discarded. All constants are Python integers or Fractions. All 150 generated proof objects passed locally (30 previous-layer and 120 prefix branches). Z3 version changes may affect proof syntax; a rejected proof is not accepted as a theorem. Run without Python -O.
- [sixth-term-smallcert-agent25.cpp](sixth-term-smallcert-agent25.cpp): compile with C++17 -O2 (without -DNDEBUG); run without arguments for all h=1..29. For each q and each feasible e_5,...,e_2, remaining e_1 ranges through a consecutive integer interval [-N,P]. Hence the set of forbidden integer x is exactly the interval ceil((S-N)/q)..floor((S+P)/q). A difference array marks these clipped intervals; for every earlier x it is positive and at T it is zero. All 29 cases passed. The pruning bounds follow from monotone weights and remaining signed budgets. This is independent of the carry certificate.
- The coefficient identity for residue 3 is obtained by direct polynomial multiplication of the displayed digits and lower-weight formulas. The leading coefficient is (16/30)*(1/3)=8/45. The 30 adjacent differences, including the wrap from r=29 to r=0 with n incremented, have nonnegative coefficients in n, with positive constant terms (direct expansion). Along with finite checks including h=29 to 30 (gamma_6(30)=4779270), this proves strict monotonicity for index 6, not all indices.

This is an exact finite certificate for an unbounded parameter, not curve fitting. Independent review should examine the full carry bounds, CNF integer-to-real relaxation, and proof checker, and replay both scripts. No verified original-problem count change is asserted.
