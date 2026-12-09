# P2694: exact cyclic winning margin for six six-sided dice

**Status:** complete analytic candidate solution, awaiting independent review. Maximum minimum win count is 24/36 = 2/3. In fact this is the exact answer for every cycle length n >= 4 with six faces per die. More generally the order-statistic upper bound below is attained for all sufficiently long cycles at any fixed number of faces.

## Statement

Partition 1,...,36 into six labelled dice D_0,...,D_5 of size six, and maximize min_i W_i, where W_i counts pairs (a,b) in D_i × D_{i+1 mod 6} with a>b. TheoremDB P2694 asked whether the exact answer was 24 or 25; the 24 lower witness was already known. Source packet retrieved 2026-11-30; subsequent direct fetch failed and no indexed successful attempt was found by a targeted search. Novelty is provisional, not a priority claim.

## Theorem (general upper bound)

For n >= 2 dice with m >= 1 faces each and all labels distinct, the minimum cyclic win count is at most

    m^2 - floor((m+1)^2/4).

Proof. Write a_{i,1}<...<a_{i,m} for the ordered face labels of die i. Fix a rank r between 1 and m. The cyclic inequalities a_{i,r}>a_{i+1,r} cannot all hold, since chaining them returns to the same number. Thus for some i, a_{i,r}<a_{i+1,r}. Every one of the first r faces of i is then below every one of the last m-r+1 faces of i+1. These disjoint losing pairs number r(m-r+1). Therefore W_i <= m^2-r(m-r+1). Maximize r(m-r+1) over integral r, obtaining floor((m+1)^2/4). QED.

In P2694 choose r=3: twelve losses on some cyclic edge are unavoidable, and hence at most 24 wins on that edge. This fully excludes 25 without enumeration.

## Exact lower construction for long cycles

Let m>=2, let L=floor((m+1)^2/4), q=floor(L/m), and p=m-q. Then 1<=q<=p. Form split dice A_q,A_{q+1},...,A_p (the subscript is the number of low faces), and one unsplit die B. Arrange the ascending labels in the following block order:

    low(A_q), low(A_{q+1}), ..., low(A_p),
    B,
    high(A_q), high(A_{q+1}), ..., high(A_p).

Each split die A_t has t low labels and m-t high labels, while B has all m labels in its central block. The cycle order is

    A_q -> B -> A_p -> A_{p-1} -> ... -> A_{q+1} -> A_q.

Here A_q loses exactly mq pairs to B, B loses m(m-p)=mq to A_p, and A_t loses t(m-t+1) pairs to A_{t-1} for q<t<=p. Each count is <=L by construction and the rank bound. When q=p, interpret the cycle as A_q -> B -> A_q. Thus the upper bound is attained with n=p-q+2=m-2q+2 dice.

For any larger n, insert additional split dice with repeated low-block sizes in the same sorted sequence of low blocks and high blocks, and keep the reverse split-die order after B in the cycle. An adjacent equal-size transition t -> t loses t(m-t)<=L, and all other edges retain their loss counts. This constructs a legal cycle of every length n>=m-2 floor(L/m)+2. Assign labels 1,...,nm consecutively along the displayed block word; no ties or duplicate labels arise.

For m=6, L=12, q=2, p=4, so n>=4 suffices. For example, four six-sided dice in cyclic order D0,D1,D2,D3 are obtained by ascending block word

    D0^2 D3^3 D2^4 D1^6 D0^4 D3^3 D2^2.

All four comparisons have 24 wins. Additional dice with duplicate split size two give every n>=4.

The source's particular six-die witness (also verified by the independent integer-only script) is

    D0 = 3,4,5,32,33,34
    D1 = 1,2,28,29,30,31
    D2 = 22,23,24,25,26,27
    D3 = 16,17,18,19,20,21
    D4 = 10,11,12,13,14,15
    D5 = 6,7,8,9,35,36

Its win counts are (24,24,36,36,24,24). Therefore P2694 has exact answer 24.

## Reproduction and scope

The initial independent computational proof is preserved in [prefix-agent19.md](prefix-agent19.md); its verifier `python3 sims/verify.py` reproduces the empty reachable layer 13 under threshold 25. Neither the finite enumeration nor any literature theorem is required for the analytic proof.

The general bound may be known; no priority is claimed for it or the construction pending a targeted independent literature review. The original finite problem is mathematically resolved by the elementary rank argument. Reviewers should assess novelty, including whether the source's question was independently settled before this run.