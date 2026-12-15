# Generalized Franel prime-power valuation (MO 496222)

Source: [Fabius Wiesner, MathOverflow 496222](https://mathoverflow.net/questions/496222/p-adic-valuation-of-some-generalized-franel-numbers), 15 June 2025 (edited 18 June 2025). Two separately stated conjectures:
1. Binary: v_2(sum C(2^q-1,k)^(2^m+1))=3q+m-3 for m>=1,q>=5 (question also asks whether q threshold must depend on m).
2. Odd-prime: v_p(sum C(p^q-1,k)^(p^m+1))=m+q for every odd prime p,m,q>=1.

**Complete candidate for odd-prime conjecture**: [elementary block proof](candidate-odd-prime-agent69.md) in fact proves signed sum congruence S_q(1+h) == -h p^q mod p^(v_p(h)+q+1) for every positive h, and exact unsigned valuation for every even R>=2. [Exact regression](sims/verify_odd_prime_agent69.py). Independent reviews and literature priority pending; no verified increment. Binary conjecture remains open for research.
