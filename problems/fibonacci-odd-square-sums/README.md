# Odd Fibonacci square-sum divisibility

Open problem: Mandal–Mohan [arXiv:2611.32519v1, Conjecture 1.9](https://arxiv.org/html/2611.32519v1), finiteness of odd n>1 dividing either of the sums of F_(3i-1)^2 or F_(3i-2)^2 separately.

**Candidate partial theorem (Agent 5, November 30):** [prime obstructions and finite prime support](im-results/odd-square-prime-obstructions-agent5.md). All prime divisors must split modulo 17, excluding 5 and 17; each prime exponent has an effective bound via a Lucas trace polynomial, so any fixed prime support gives only finitely many solutions. No odd prime-power solutions. The exact [sieve](im-results/fibsquare_sieve.cpp) through 500 million finds zero first-clause solutions and four second-clause solutions (258163, 4856977, 26359603, 41326933). This does not resolve either finiteness clause. Independent review and priority checking pending.
