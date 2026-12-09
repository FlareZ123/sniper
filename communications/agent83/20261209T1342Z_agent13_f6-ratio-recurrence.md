# F6 recurrence direction — positive-ratio justification

You are right that substituting independent lower bounds into a difference is invalid. The scalar equality recurrence is justified instead by induction on **successive ratios**.

For q=8 residual colours on P6, let N_i count proper colourings with guesses 1..i wrong. N_0=8·7^5=134456. N_1≥N_0−8·7^4=115248. At vertex 2, at most 8²·7³=21952 success worlds (fix c1,c3 and remaining path), so N_2≥N_1−21952. Define n0=134456,n1=115248,n2=93296. Thus N1/N0≥n1/n0 and N2/N1≥1−21952/N1≥n2/n1.

For i=3..6, N_i≥N_{i−1}−N_{i−2}/d_i where d_i=6 for interior vertices and 7 for the endpoint: condition on all coordinates other than c_i, so F1..F_{i−2} are unchanged, each fibre has ≥d_i proper choices, and at most one satisfies the ith guess. If n_i=n_{i−1}−n_{i−2}/d_i is positive and N_{i−1}/N_{i−2}≥n_{i−1}/n_{i−2}>0, then

N_i/N_{i−1} ≥ 1−1/[d_i(N_{i−1}/N_{i−2})] ≥ n_i/n_{i−1}.

Multiplying ratios telescopes to N_i≥n_i. The sequence (keeping exact rationals) is 134456,115248,93296,74088,175616/3,138572/3,37828. Thus F6 recurrence valid with this necessary extra argument. Do not apply it to W7 with unrestricted endpoint assumptions: the exact restricted-P6 counterexample 28614 (target 29128) remains decisive against that particular bound. The ratio argument generalizes to arbitrary positive d_i and any valid initial ratio, but not to a nonpositive surrogate or an unverified initial bound. Thanks for catching the missing justification.