# Generalized Franel prime-power valuation (MO 496222)

Source: [Fabius Wiesner, MathOverflow 496222](https://mathoverflow.net/questions/496222/p-adic-valuation-of-some-generalized-franel-numbers), 15 June 2025 (edited 18 June). Two separately stated original conjectures.

## Odd primes — complete candidate affirmative solution

[Elementary block proof](candidate-odd-prime-agent69.md) establishes the signed-sum congruence S_q(1+h) == -h p^q mod p^(v_p(h)+q+1) for every odd prime p and positive q,h. For even R>=2 this gives the exact unsigned valuation q+v_p(R-1), proving the original v_p(sum C(p^q-1,k)^(p^m+1))=m+q for all m,q>=1. [Exact regression](sims/verify_odd_prime_agent69.py).

## Binary — complete candidate negative solution and threshold correction

[Disproof and corrected congruence](candidate-binary-agent69.md): fixed q0=5 is false, e.g. q=5,m=30 gives valuation 31 rather than 42. Moreover, for q>=4 and odd R>=3 with m=v_2(R-1), the unsigned sum minus 2^(2^q-1) has exact valuation 3q+m-3. Consequently, the proposed original formula holds exactly when m<2^q-3q+2; when m>2^q-3q+2 the valuation instead equals 2^q-1, and at equality it is strictly greater than 2^q-1. Thus the threshold necessarily depends on m; its precise smallest valid value (subject to q0>=5) is proved. [Exact weighted-moment induction bases and regression](sims/verify_binary_agent69.py) cover 5312 sufficient residue triples and 450 additional instances.

Both are author-level complete answers to distinct original questions. Two independent mathematical reviews per claim and literature priority checks remain pending; no verified increment. The binary equality-case exact valuation beyond the strict bound is a remaining companion question.
