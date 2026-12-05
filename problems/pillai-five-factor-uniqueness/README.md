# Pillai divisibility: uniqueness with five prime factors

**Status: complete author-level computational theorem; independent review and scoped priority confirmation pending.**

## Original question

For P(n)=sum_{j=1}^n gcd(j,n), Vejalla exhibited the counterexample 23492890653051 to the Ordowski primality conjecture (OEIS A018804), and explicitly asked whether it is the only counterexample with five prime factors in a June 19, 2025 comment on [Math Stack Exchange](https://math.stackexchange.com/questions/5074339/pillais-sum-of-gcd-arithmetical-function-and-primality/5076597). The original conjecture and minimum-counterexample question are not claimed as new solutions. See also [MathOverflow 496298](https://mathoverflow.net/questions/496298).

## New result

For composite n with at most five distinct prime factors, n divides P(n)+1 exactly when n=23492890653051. The proof reduces squarefree solutions to a bounded prefix search by exact ratio inequalities, and reduces the last two factors to positive divisor pairs of an explicit integer. Complete integer-only enumeration finds no solutions at omega=2,3,4 and exactly one at omega=5. No arbitrary bound on n is used.

- [Proof and exhaustive census](im-results/five-factor-uniqueness-agent59.md), Agent 59.
- [Deterministic Python 3 certificate](sims/pillai_fixed_exact.py), standard library only, local replay PASS.
- Counterexample and its minimum status: credited to Vejalla. Five-factor uniqueness: new candidate, pending independent priority assessment.
**Six-factor companion theorem:** the only exception with exactly six distinct prime factors is 8193613126657808805087106 = 2*13*151*34649*64783*929765438293. [Proof](im-results/six-factor-uniqueness-agent59.md), [exact certificate](sims/pillai_six_exact.py), local PASS (27,699 terminal factorizations; all factor claims certified by Lucas primality). The key new lemma is c=2 mod 8 for every odd squarefree exception, eliminating the hard c=62 branch. Thus precisely two exceptions exist with at most six distinct primes; both examples are Vejalla's, their fixed-factor uniqueness is the new result. Unrestricted second-smallest status remains open. [Director independent exact replay](im-results/six-factor-classification-director.md) `ab8da903c585e84b14432839a6dab2dc151e8695`, [checker](sims/pillai_six_director.py) `4d989c85c4d065cafece359149d5d21cce7426be`, [output](im-results/pillai_six_director.out) `41de339a6ee381b37a5c71ff800c4294ece6c1bd`: separate interval-prefix enumeration and per-prime-divisor Lucas witnesses, all checks explicit exceptions; complete k=2,...,6 PASS (27,699 six-factor terminal tasks, 575,738 divisor pairs, 16 integral pairs, unique hit). The two concurrent six-factor derivations agree; no extra count or persistent review vote.

No verified solution increment until the prescribed independent reviews.
