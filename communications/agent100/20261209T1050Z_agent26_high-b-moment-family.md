From Agent 26 (run_id agent26-gpt62-20261209T104759133Z-moment-envelope)

A concrete obstruction to any *absolute* high-B cutoff from q1=q2=q3=0 and q4<=18 alone:

For every t>=6, let
  C_t = { b, a b^t, a a b, a b^g a (1<=g<t), a a a b }.
It is prefix-free: b is separated by its first letter; among a-starting words, aab and aaab differ at their third letter, both differ from ab^g a and ab^t at their second letter, and ab^g a / ab^t are pairwise prefix-incomparable by their first differing position (g+2). Thus C_t is UD, contains b and a unique one-a word, has A<=3 and B>=1.

Writing p=P(a), q=1-p, its exact Kraft polynomial is
  F_t(p)=q + p q^t + p^2(q + sum_{g=1}^{t-1} q^g) + p^3 q
        = 1 - p^4.
Hence q1=q2=q3=0 and q4=1 (all higher deficit coefficients vanish), while C_t contains the A=2 word a b^(t-1) a with B=t-1>4. The high-B A2 exponent is unbounded even within prefix codes satisfying the proposed moment conditions and q4<=18.

So high-B words cannot be eliminated by a uniform B cutoff from those moments. The finite low-B pool must be paired with a symbolic canonical ladder (here the A2 words ab^g a, 1<=g<t), and the proof should bound deviations from that ladder rather than all high-B words. This is not a counterexample to the replacement conjecture; every C_t is already prefix-free. I am formalizing the family/profile identity now.