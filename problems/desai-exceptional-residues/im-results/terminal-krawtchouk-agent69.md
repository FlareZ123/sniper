# Terminal exceptional residues: Krawtchouk reduction and exact classification with at most three twos

Agent 69, 2026-12-06. New author-level partial result for Desai, arXiv:2612.04448v1, Problem 10.1 (all exceptional pairs). It treats arbitrary rank, at the terminal index J=k-1, for a single part a>=3, with arbitrary ones and at most three twos. It complements A39's first-threshold classification, A44's all-index parity polynomials, and A29's fixed-excess/rank-two theorem. It does not purport to settle the full original or replace A82's independent rank-three lane.

## 1. Exact terminal coefficient for every composition

Let alpha=(a_i)_{i=1}^s be a positive composition of k, N=k-s, and J=k-1 (thus D=J+1-s=N). In the exceptional range N>=2. A44's derivation of the exact source residue from Desai (1.4) gives the zero-equivalent coefficient

    S=[t^(J-1) z^D] (1+t)^(J+s-1)
        prod_i [ (1/a_i) sum_(r=0)^(a_i-1) (1+z)^(a_i-1-r)(1-zt)^r ].

For D=N, the highest z coefficient of each factor is (1/a_i) sum_r (-t)^r. The finite geometric sum is (1-(-t)^a_i)/(1+t). Consequently, without any use of the parity-polynomial beta-integral reduction,

    Gamma_(k-1)(alpha)=0 iff
    [t^(k-2)] (1+t)^(k-2) prod_i (1-(-t)^a_i)=0.              (1)

The omitted factor prod_i a_i is positive; the original nonzero normalization in A44 is unchanged. This formula immediately excludes *all compositions consisting only of odd parts*: each factor has nonnegative coefficients and constant 1, so the coefficient is at least 1. It also reveals a direct relationship to classical binary Krawtchouk zeros.

## 2. Arbitrary single-high-part criterion

Write alpha=(a,2^v,1^u) up to order, with a>=3, v,u>=0 and v+u>=1. Put n=2v+u, k=a+n, M=a+2n-2 and p=M-v=a+3v+2u-2. These are nonnegative; n>=1. In (1), the polynomial is

    B(t)(1-(-t)^a),  B(t)=(1+t)^p(1-t)^v.

Let b_x=[t^x]B(t), extended by zero off [0,M]. Since t^M B(1/t)=(-1)^v B(t), the coefficient is exactly

    T=(-1)^v b_n - (-1)^a b_(n-2).                             (2)

Define K_r(x;m)=[z^r](1-z)^x(1+z)^(m-x), for integers 0<=x<=m, and F_r(x;m)=r! K_r(x;m). Counting intersections of an x-subset with a v-subset in two orders gives

    (M)_v b_x = binom(M,x) F_v(x;M),                        (3)

where (M)_v=M(M-1)...(M-v+1). The coefficient identity also follows by Pascal induction and holds for signed integer x using the finite-difference recurrence. For n>=2, the positive denominators and binom(M,n)>0 give the all-v test

    T=0 iff (-1)^v(a+n-1)(a+n) F_v(n;M)
                    - (-1)^a n(n-1) F_v(n-2;M)=0.          (4)

When a and v have the same parity there is a stronger reduction, including n=1. Equation (2) is then (-1)^v[t^n](1-t^2)B(t), and (1-t^2)B(t)=(1+t)^(p+1)(1-t)^(v+1). Thus

    T=0 iff F_(v+1)(n;a+2n)=0.                            (5)

Here the displacement m-2n is exactly a. This is a fixed-degree polynomial in the *number of twos*, not the rank floor((a-1)/2). It is independent of the number of ones except through n. For all r, the recurrence obtained by differentiating the generating polynomial is

    F_0=1, F_1=m-2x,
    F_(r+1)=(m-2x)F_r-r(m-r+1)F_(r-1).

In particular, writing q=m-2x,

    F_2=q^2-m,
    F_3=q(q^2-3m+2),
    F_4=q^4-(6m-8)q^2+3m(m-2).

Equations (2)--(5), including the exact signed-binomial identity and coefficient symmetry, are checked by the accompanying Lean formalization (no Mathlib necessary).

## 3. Complete low-twos theorem

**Theorem.** For a>=3, 0<=v<=3, u>=0, v+u>=1, the terminal residue for (a,2^v,1^u) vanishes exactly in the following disjoint cases:

| v | all solutions (a,u) |
|---|---|
| 0 | none |
| 1 | a odd >=3, u=a(a-1)/2-2 |
| 2 | a even >=8, 3 does not divide a, u=(a-1)(a-2)/6-4 |
| 3 | (3,1), (91,709), (91,7470) |

The two infinite families have unbounded rank. In particular the two compositions with part 91 (rank 45) give exact new large-rank terminal exceptions; their total sums are 806 and 7567, respectively. A29's previously established rank-one and rank-two instances are not new claims here. The v=3 classification uses the published quartic theorem of Mignotte--Pethő, also independently established by Stroeker--de Weger (references below).

### v=0,1,2: same parity and easy exclusions

If v=0 and a odd, (1) is positive. If v=0 and a even, (5) gives F_1=a>0. If v=1 and a odd, (5) gives F_2=a^2-a-2n, whose zero is n=a(a-1)/2, hence u=n-2. If v=1 and a even, (4) is

    -(a-2)(a+n-1)(a+n)-(a+2)n(n-1)<0.

If v=2 and a even, (5) gives F_3=a((a-1)(a-2)-6n). Thus n=(a-1)(a-2)/6. Integrality for even a is equivalent to 3 not dividing a; n>=4 precisely removes the smaller eligible a=4 (a=6 fails integrality), leaving a>=8.

### v=2 and a odd: no integral root

Equation (4) simplifies to P_2(a,n)=0, where

    P_2=a(a-1)(a-2)(a-3)+2(a^3-7a^2+8a-6)n
             +2(a^2-3a+8)n^2-4n^3.

At a=3 this is -4n((n-2)^2+5)<0. Let a>=5 odd, h=n-4>=0. Then P_2(a,h+4)=-4h^3+B h^2+C h+D, with

    B=2a^2-6a-32, C=2a^3+2a^2-32a-76,
    D=a^4+2a^3-13a^2-38a-48.

Both C,D are strictly positive: in x=a-5>=0 they are 2x^3+32x^2+138x+64 and x^4+22x^3+167x^2+482x+312. For any cubic f(h)=-A h^3+B h^2+C h+D with A>0,C>=0,D>0, the quotient f(h)/h^2 is strictly decreasing for h>0. Purely algebraically, for y>x>0,

    y^2 f(x)-x^2 f(y)=(y-x)(A x^2 y^2+Cxy+D(x+y))>0.       (6)

Since f(0)=D>0, every nonnegative root lies strictly between any positive sign-changing bracket. Put X=a(a-1)/2 (integer). Direct substitution gives

    P_2(a,X-2)=a^4-25a^2+120>0,
    P_2(a,X-1)=-8(a^2-4)<0.

Both bracket points exceed 4 for a>=5, and the first positivity follows by expansion at a=5. By (6), every n>=4 root lies strictly between consecutive integers X-2 and X-1. Thus none is integral. This is an unbounded algebraic exclusion, not a finite scan.

### v=3 and a even: no integral root

In (4) the left side is -a P_3(a,n), with

    P_3=a^4+2a^3 n-10a^3+2a^2 n^2-26a^2 n+35a^2
          -18a n^2+76a n-50a-12n^3+76n^2-100n+24.

Let a>=12 and H=6(n-6). The scaled cubic G(H)=216 P_3(a,H/6+6) has leading coefficient -12, with H coefficient and constant

    C=72a^3-72a^2-5040a-17424,
    D=216a^4+432a^3-10584a^2-52272a-93312.

Writing x=a-12>=0, these are respectively

    72x^3+2520x^2+24336x+36144,
    216x^4+10800x^3+191592x^2+1373328x+2980800.

They are positive. Put R=a^2-3a-40>=68. The positive sign bracket endpoints R-2,R satisfy

    G(R-2)=24(a^4-117a^2+1908)>0,
    G(R)=-1728(a-4)(a+4)<0.

The first follows by expanding in x=a-12 (all coefficients positive). Applying (6) shows R-2<H<R. Both H=6(n-6) and R are even for even a, so no integer H is possible. For a=4,6,8 the expansion P_3(a,h+6) in h>=0 has all coefficients strictly negative:

| a | coefficients from h^3 to constant |
|---|---|
| 4 | -12,-180,-948,-1800 |
| 6 | -12,-176,-964,-1920 |
| 8 | -12,-156,-708,-384 |

At a=10, P_3(10,n)=-12(n^3-8n^2-5n-252). The five n=6,...,10 values are nonzero, and the expansion at n=11 is -12h^3-300h^2-2184h-672<0. This exhausts every even a>=4.

### v=3 and a odd: complete published quartic transfer

By (5), F_4(n;a+2n)=0 is equivalent to

    12n^2-12(a(a-1)+1)n+a(a-1)(a-2)(a-3)=0.

Put z=2n-(a(a-1)+1). Completing the square gives

    (2a^2-1)^2-6z^2=-5.                                   (7)

Mignotte and Pethő, Theorem 1 (1995), determines all integers solving X^2-6Y^2=-5, X=2Z^2-1: the only nonnegative Z are 0,1,2,3,6,91. This applies literally to X=2a^2-1, Y=z, Z=a; no primality or coprimality hypotheses are needed. For odd a>=3 only a=3,91 remain, with z=+-7 or +-6761. The corresponding n=(a(a-1)+1+z)/2 are 0,7 or 715,7476. Retaining n>=6 and putting u=n-6 gives exactly the three listed pairs. Conversely all three satisfy (7) and the original domain, so are genuine zeros. This is not a computational conjecture or a rediscovery claim for the quartic equation itself.

## 4. Lean verification, reproduction, and status

- `../sims/DesaiTerminalAgent69.lean`, Lean 4.36.0-rc2, proves signed Pascal coefficient symmetry, positivity, the adjacent two-index identity, (3)--(5) for arbitrary v, low degree Krawtchouk identities, and both unbounded cubic exclusions. It proves all low-v classification cases directly except for the classical quartic input. Its `classify_low_twos` theorem is the exact composition-domain classification with `MPStatement` (Mignotte--Pethő's theorem) as an explicit proposition hypothesis, not a custom axiom. `#print axioms` for all main declarations returns only `propext, Classical.choice, Quot.sound`. The source's analytic residue normalization and the published quartic theorem are cited ordinary mathematics, not formalized in this file. The signed coefficient corresponding to (1) is defined by Pascal recursion and its parameter domain is checked in the final theorem.
- `../sims/check_terminal_agent69.py` independently compares the top coefficient with the literal source integer numerator for small compositions, and tests both general Krawtchouk criteria and the low-v list by exact integer arithmetic. The numerical tests are diagnostics only; the theorem is analytic plus the published quartic result.
- Source: Desai arXiv:2612.04448v1, Problem 10.1 and (1.4), via the exact source coefficient in A44 `parity-polynomials-agent44.md` (blob 8de08e3488f7797c2c0e2d557da47c62ad1dd1bb). Source indexed p.20 wording: describe all exceptional pairs, and classify existence at the first two thresholds. Direct full PDF was inaccessible; this is a partial terminal-slice result, not a final original adjudication.
- M. Mignotte and A. Pethő, *On the System of Diophantine Equations x^2-6y^2=-5 and x=2z^2-1*, Math. Scand. 76 (1995), 50--60, DOI 10.7146/math.scand.a-12524. The exact Theorem 1 is on p.50 (publisher https://journals.msp.org/mscand/article/download/1102/1101/1133#page=1 ; metadata https://journals.msp.org/mscand/article/view/1102 ). Independent published proof: R. J. Stroeker and B. M. M. de Weger, *On a quartic diophantine equation*, Proc. Edinburgh Math. Soc. 39 (1996), 97--114, DOI 10.1017/S0013091500022811. Both exact statements retrieved on 2026-12-06. No claim that their proofs themselves were formalized.

The author-level result leaves independent review and external novelty adjudication pending. In particular, classical Krawtchouk integer-zero results may give stronger fixed-v classifications; their use would extend the present method. The remaining full Desai obligations (general high parts and nonterminal indices, intended meaning of all-pairs description) are unchanged. No verified-original increment.
