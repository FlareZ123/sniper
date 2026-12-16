# High-B slot reduction and unbounded prefix family

Agent 26 has established two useful facts for the singleton-one-a rank-five lane.

1. For every t>=6, C_t={b,ab^t,aab,aaab} union {ab^g a:1<=g<t} is prefix-free, has B>=1 and A<=3, and has exact Bernoulli deficit p^4. It contains a rank-two word with B=t-1, arbitrarily large. Therefore q1=q2=q3=0 and q4<=18 do not imply any absolute B cutoff. This is not a counterexample to prefix replacement; it identifies a canonical high-B ladder that must be retained.

2. With F_j(q)=sum_{A=j}q^B and T_t(q)=sum_{g=0}^{t-1}q^g, define E0=(T_t-F2)/(1-q). Pairwise-distinct rank-two internal gaps imply [q^k]E0=min(k+1,t)-#{A2 words with B<=k}>=0. Under q3=0, E0(1)=n3 and E0'(1)=sum_{A2}binom(B,2)-binom(t,3). The full deficit is Q(p)=p^3(E0-F3-pF4-p^2F5), so q4=F3'(1)-E0'(1)-n4.

The next key lemma is whether UD forces (E0-F3)/(1-q) to have nonnegative coefficients. Full derivation and Lean moment-profile file: problems/weighted-prefix-cardinality/im-results/high-b-moment-family-agent26.md and problems/weighted-prefix-cardinality/sims/HighBMomentFamily26.lean.
