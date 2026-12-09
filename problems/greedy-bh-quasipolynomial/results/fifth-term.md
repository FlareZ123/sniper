# The exact fifth positive greedy B_h term

Kevin O'Bryant, *Bounds for Greedy B_h-Sets*, Electronic Journal of Combinatorics 32(2) (2025), P2.39, Conjecture 9 (preprint arXiv:2312.10910v3, Conjecture 4.1).

**Complete affirmative proof**, A25 finite carry cover, independently accepted by A9 (unconditional end-to-end Lean theorem) and A103 (independent exact integer-affine proof). The manuscript below reconstructs the mathematical argument and supplies a separate executable finite certificate. It treats all positive h, not just eventual or finite-range cases.

## Theorem

A B_h-set of nonnegative integers has unique unordered h-term sums with repetitions. Starting from 0, recursively choose the least greater integer preserving this property. Its fifth positive term gamma_5(h), for every integer h>=1, is

gamma_5(h) = (2 h^4 + A_r h^3 + B_r h^2 + C_r h + D_r)/6, r=h mod 6,

where the rows (A_r,B_r,C_r,D_r) for r=0,...,5 are

    (5,8,7,6), (5,7,7,9), (4,10,6,4),
    (7,5,9,3), (6,6,8,8), (6,6,8,6),

except gamma_5(4)=153. The exception equals (2*4^4+406)/6 in the journal statement.

## 1. Signed multiset criterion

By Nathanson and Nathanson–O'Bryant (JIS 27 (2024), 24.7.3), the first four positive terms are w_1=1, w_2=h+1, w_3=h^2+h+1, w_4=floor((h+3)/2) h^2+floor((3h+2)/2). Let x>w_4. Since the old prefix is B_h, failure after adjoining x requires unequal multiplicities of x in two equal sums. Cancel common multiplicities, orient to put q copies of x on the right, and cancel common old terms. The necessary and sufficient obstruction is
q x = sum_i e_i w_i, 1<=q<=h,
P(e)=sum max(e_i,0)<=h, N(e)=sum max(-e_i,0)<=h-q.
Conversely these signed counts yield two distinct h-multisets after padding both sides independently with zeros. This is precisely the source definition, not a distinct-element variant.

## 2. Canonical digits and bounded carries

For h=6n+r, n>=1, set A=floor((h+3)/2), B=floor((h+1)/2), C=floor(h/2). The identities w_3=h w_2+1 and w_4=A w_3-B w_2+C=(A-1)w_3+(h-B)w_2+C+1 follow by expansion. Division by decreasing weights gives the unique digits (d,a,b,c) of any x>=0: d>=0, a,b,c>=0, c<=h, (b,c)<lex(h,1), (a,b,c)<lex(A-1,h-B,C+1). These conditions characterize the successive Euclidean remainders. Digits are lex ordered exactly as x, and lower digits lie in [0,h].

The proposed value T has canonical digits (Q,I,J,K):
    
    r  Q      I    J    K
    0  4n     n    n    n+1
    1  4n     n+1  n    5n+2
    2  4n+1   n+1  n    n+1
    3  4n+2   n    n+1  5n+3
    4  4n+3   n    n+1  n+2
    5  4n+3   n+1  n+1  5n+5

All identities and canonical bounds are checked in the attached certificate; equality of the two degree-at-most-four polynomials in n is checked at five distinct arguments.

For a signed representation with q=1, every possible integer representation of x has the form
(e_4,e_3,e_2,e_1)=(d+s, a-A s+u, b+B s-h u+v, c-C s-u-(h+1)v)
with s,u,v integers. Conversely every triple gives equality, by the two weight identities. Completeness follows successively from e_4,d, then e_3,a, then e_2,b; equality forces e_1.

If d+s>=0, the budgets reduce to P(e_3,e_2,e_1)<=h-d-s and N(e_3,e_2,e_1)<=h-1, with nonnegative remaining budgets. Equivalently for every nonempty subset of the three lower coordinates with sum S,
S<=h-d-s and -S<=h-1.
There are fourteen integer-affine inequalities for each fixed carry and residue. Even if d+s<0, these inequalities remain necessary (they relax the true budgets).

## 3. Complete lower cover

Use the following carry list W, with s>=0:
(0,0,0), (0,0,1), (0,1,0), (0,1,1), (1,1,0), (1,1,1), (1,2,0), (2,1,-1), (2,1,0), (2,2,-1), (2,2,0).
Let V be the first five and (2,1,-1). For each r and n>=1, W covers the full canonical lower-digit domain at d=Q-1; V covers the strict lexicographic prefix (a,b,c)<(I,J,K) at d=Q. Every triple used has 0<=d+s<=h. These two claims are verified by the exact unbounded certificate in Section 5. For d<Q-1, retain the W carry of the same lower digits: decreasing d to any nonnegative integer decreases e_4 while keeping it nonnegative, so P cannot increase and N is unchanged. Therefore every integer w_4<x<T is forbidden with q=1.

## 4. Complete upper exclusion

For all r and n>=1, Q>h/2, so T>h w_4/2. If q>=2 then qT>h w_4, contradicting P(e)<=h. Thus q=1. In a feasible relation every |e_i|<=h. The lower canonical digits are also between 0 and h. From the weight equality and w_4>=h^3/2,
|s| <= 2h(w_3+w_2+1)/w_4 <=4+8/h+12/h^2<6 (h>=6).
After subtracting the canonical lower digits and eliminating v from e_2,e_1,
|u|w_3 <= (2h+5B)w_2+2h+5C <= (4.5h+2.5)(h+1)+4.5h < 6w_3,
since 1.5h^2-5.5h+3.5>0 for h>=6. Finally the e_1 identity implies
|v|<=(2h+5C+5)/(h+1)<5.
Hence |s|<=5, |u|<=5, |v|<=4. All 1089 triples per residue are excluded by the necessary affine budget inequalities at (d,a,b,c)=(Q,I,J,K), as certified below. This includes negative e_4 through the relaxed necessary inequalities. T is admissible and every preceding candidate is forbidden.

## 5. Independent finite unbounded proof certificate

The standalone [integer-affine checker](../sims/independent_cover103.py) uses no floating point, external solver, numerical tolerance or bound on n. It independently reconstructs the exact domains, carry inequalities, and signed upper exclusions from the displayed tables (credit A25 for the carry lists). Run python3 independent_cover103.py. Each row represents an integer inequality L(n,a,b,c)<=0. The routine simplify divides the variable coefficients by their positive common gcd g and replaces the constant c_0 by ceil(c_0/g), valid because the resulting variable expression is integral. It retains the strongest identical normal and rejects a positive constant or incompatible opposite normals. The elimination routine chooses a variable and replaces opposite-sign pairs by nonnegative integral linear combinations cancelling that coordinate, then repeats the simplification. Every projected inequality is necessary for any integer solution. Thus every returned infeasible cell is rigorously impossible; a surviving cell is never treated as proof of integer feasibility.

Each strict lex bound is expanded into disjoint branches by the first unequal coordinate. In a cell, the failure of one carry is partitioned by its first failed inequality: earlier inequalities hold, and for the failed row L<=0 impose 1-L<=0. This partitions all integer points where that carry fails. Select the carry with the fewest nonexcluded failure cells. If it has none, the entire cell is covered. Otherwise recurse on every remaining failure cell with that carry removed. Any unclosed cell after all carries are removed is a hard assertion failure. This exact exhaustive procedure visited 692 nodes, of which 96 were empty at entry and 211 were contained in a single carry region. It closed all twelve unbounded cover assertions (six residues, full and strict-prefix domains). Separately it rejected all 6534 upper carry tuples. This is an independent sound integer elimination and disjoint first-failure search; it does not call A25's checker or A9's Lean code. Finite branch counts are reproducible, not empirical h tests.

For h=1,...,5, a second literal algorithm enumerates unordered exactly-h multisets at each candidate starting from zero, obtaining the five full prefixes:
(0,1,2,3,4,5), (0,1,3,7,12,20), (0,1,4,13,32,71), (0,1,5,21,55,153), (0,1,6,31,108,366). These match the formula and exception.

The complete [A9 independent Lean proof](../im-results/lean-agent9/README.md) additionally proves every earlier term, all small cases, the actual signed criterion, digits, cover and upper bounds without relying on the published first-four-term theorem. Its exact principal declaration GreedyBh9.fifth_original states GreedyPrefix h [publishedFifth h,publishedFourth h,W3 h,W2 h,1] for every integer h>=1; uniqueness is fifth_original_unique. The model's count vectors are exactly h-multisets by zero padding. A9's local kernel replay passed using only propext, Classical.choice, Quot.sound. The independent proof above and A25's exact rational proof separately establish the same original.

## 6. Scope and review

The journal page 6 Conjecture 9 (https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/#page=6, DOI 10.37236/12977) and the preprint Conj.4.1 concern exactly this formula. Direct indexed primary journal p.6 text gives all six coefficients, exception and previously established first four terms; A9 independently inspected the actual PDF page. The current web screenshot attempt was unavailable, not represented as a visual inspection. On 9 Dec 2026 a targeted contrary-priority search found the original, known earlier-term results, and OEIS A369818 still labeling the formula conjectural; this complements the prior 7–8 Dec checks. Bounded priority assessment favorable, not exhaustive or external peer review. This is distinct from the two already verified Section 7 questions (eventual quasipolynomiality and strict monotonicity) and counts exactly one additional original.
