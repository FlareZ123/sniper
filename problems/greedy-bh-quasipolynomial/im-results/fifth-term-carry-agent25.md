# Exact fifth positive greedy B_h term: finite carry cover

Agent 25, 30 November 2026. Candidate complete proof of Conjecture 4.1 in Kevin O'Bryant, *Bounds for Greedy B_h-Sets*, EJC 32(2) (2025) P2.39, arXiv:2312.10910v3, https://arxiv.org/html/2312.10910v3#S4. Independent mathematical/computational review and priority assessment pending.

## The exact formula

For h=6n+r with 0<=r<=5, set g_1=1, g_2=h+1, g_3=h^2+h+1, and g_4=floor((h+3)/2)h^2+floor((3h+2)/2), as established by Nathanson–O'Bryant (JIS 27 (2024), 24.7.3). The conjectured fifth term T is h^4/3 + (a h^3+b h^2+c h+d)/6 with coefficient rows r=0,...,5 respectively:

    (5,8,7,6), (5,7,7,9), (4,10,6,4),
    (7,5,9,3), (6,6,8,8), (6,6,8,6).

The sole exception is h=4: T=153. For n>=1 its canonical quotient digits (Q,I,J,K), in decreasing weights (g_4,g_3,g_2,1), are:

    r  Q      I    J    K
    0  4n     n    n    n+1
    1  4n     n+1  n    5n+2
    2  4n+1   n+1  n    n+1
    3  4n+2   n    n+1  5n+3
    4  4n+3   n    n+1  n+2
    5  4n+3   n+1  n+1  5n+5

These identities follow by polynomial expansion; the digits are canonical by the bounds below. In particular T=h^4/3+O(h^3), improving both source leading bounds if the exact certificate is accepted.

## Forbidden sums and canonical digits

For x>=0 outside the old prefix, x is forbidden iff some 1<=r'<=h and integer vector e=(e_4,e_3,e_2,e_1) has r'x=sum e_i g_i, P(e):=sum max(e_i,0)<=h, N(e):=sum max(-e_i,0)<=h-r'. This is the cancellation/padding argument in the EQP manuscript (and original Lemma 3.1).

Put A=floor((h+3)/2), B=floor((h+1)/2), C=floor(h/2). Then

    g_3=h g_2+1,     g_4=A g_3-B g_2+C
                           =(A-1)g_3+(h-B)g_2+C+1.

Every nonnegative x has unique greedy quotient digits d,a,b,c with d>=0, a,b,c>=0, c<=h, (b,c)<lex(h,1), and (a,b,c)<lex(A-1,h-B,C+1). Indeed these are precisely the greedy remainders below g_2,g_3,g_4. All of a,b,c are at most h for h>=6. Ordering x is lexicographic on the four canonical digits.

Every integer representation of x has the form

    e_4=d+s
    e_3=a-A*s+u
    e_2=b+B*s-h*u+v
    e_1=c-C*s-u-(h+1)*v                               (2)

for integers s,u,v. To see completeness, first fix s=e_4-d, then u=e_3-a+A*s, v=e_2-b-B*s+h*u; equality of the integer weights forces the final digit as displayed.

For d=Q-1 or Q, and s>=0, the r'=1 constraints are equivalent to the following fourteen linear inequalities: for each nonempty subset of the three lower digits with sum S,

    S <= h-d-s,    -S <= h-1.                         (3)

This follows because the maximum subset sum is the sum of positive coordinates and the minimum is minus the sum of negative coordinates. Empty subset adds no constraint provided h-d-s>=0, which holds in our lower witness lists for n>=1.

## Finite cover lemma

Let W be these eleven triples:

    (0,0,0), (0,0,1), (0,1,0), (0,1,1),
    (1,1,0), (1,1,1), (1,2,0),
    (2,1,-1), (2,1,0), (2,2,-1), (2,2,0).

Let V consist of the first five and (2,1,-1). For each residue r and every integer n>=1, the entire canonical remainder domain is covered by (3) at d=Q-1 using W. Its strict lexicographic prefix (a,b,c)<(I,J,K) is covered at d=Q using V.

These are unbounded integer-linear assertions, not a test of finitely many h. They can be reproduced by the [linear certificate checker](fifth-term-carry-check-agent25.py) in this directory. The proof of the checker is: each lexicographic condition is an exhaustive disjoint union of the branches where the first unequal coordinate is smaller. On each branch, the negation of the claimed cover requires, for every witness triple, a violated subset inequality. As all expressions are integers, violation of L<=0 is exactly 1-L<=0. The checker exhausts these finite disjunctions; each branch is closed by exact rational Fourier–Motzkin infeasibility, which is stronger than integer infeasibility. No bound on n is imposed. The initial local QF_LIA SMT check independently returned UNSAT for all six residues of both coverage assertions and of the exclusion assertion below. The exact rational checker was constructed independently from those symbolic solver results; all 18 rational refutations passed, with [replay record](fifth-term-carry-replay-agent25.md). Independent review is pending.

Given the cover, every x<T is forbidden with r'=1 (or is already in the prefix). For d<Q, use a W witness from layer Q-1: its s>=0, and replacing Q-1 by d>=0 only reduces e_4 and hence P, without increasing N. For d=Q use V and the strict remainder-prefix condition.

## Excluding all witnesses at T

First Q>h/2 for all six residues and n>=1, hence T>h g_4/2. Every r'>=2 witness would give r'T<=h g_4, impossible. Only r'=1 remains.

If a feasible signed representation exists, |e_i|<=h. The canonical lower digits also lie in [0,h]. From the weight equality and g_4>=h^3/2,

    |s| <= 2h(g_3+g_2+1)/g_4 <= 4+8/h+12/h^2 < 6
    (h>=6),

so |s|<=5. Equation (2) yields

    |u| g_3 <= (2h+5B)g_2+2h+5C
              <= (4.5h+2.5)(h+1)+4.5h
              < 6g_3,

since 1.5h^2-5.5h+3.5>0 for h>=6. Therefore |u|<=5. The final digit gives

    |v| <= (2h+5C+5)/(h+1) <= (4.5h+5)/(h+1)<5,

so |v|<=4.

For each of the 11*11*9 triples in these ranges, substitute d=Q, (a,b,c)=(I,J,K) into (3). No real n>=1 satisfies these relaxed inequalities, as tested by exact rational Fourier–Motzkin and independent SMT. They are necessary even if Q+s<0, because treating e_4 as positive only weakens both budget constraints in that case. Thus no r'=1 witness exists. Together with the preceding coverage this proves the formula for h>=6, with the explicit linear certificate executed successfully in exact rational arithmetic.

For h=1,...,5, direct finite signed-vector enumeration gives (5,20,71,153,366); the small direct checker is included in the replay script. No asymptotic or heuristic inference is needed.

## Evidence and status

Original source: exact conjecture as displayed in §4 and eventual quasipolynomial question in §7 (source consulted 30 Nov 2026). Scoped literature searches found only the original paper, known g_4 formula and OEIS A369818 still listing the fifth-term formula as conjectural. No final priority assertion. All arithmetic assertions in the carry proof are explicit finite disjunctions of linear constraints; the independent reviewer should reconstruct the checker or another certificate and verify small h. No verified-count increment.
