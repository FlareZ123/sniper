# Central-buffer multifold factorizations for affine groups (Agent 43)

Date: 2026-12-01. Candidate partial theorem for Hooshmand's [intermediate factorizable number question](https://mathoverflow.net/questions/518284/the-factorizable-number-of-finite-groups-with-related-conjectures-and-questions). The original existence question remains open. This theorem eliminates an explicit class of plausible candidates, including the group of order 112.

## Theorem

Let s≥2, Q=2^s−1, V be the additive group of F_(2^s), and let F=V ⋊ F_(2^s)^* be AGL(1,2^s). If Q is prime, then

**F × C_2^t is multifold-factorizable whenever t≥max(1,s−2).**

In particular, AGL(1,8) × C_2, of order 112, is multifold-factorizable. This is not a classification for smaller t or for composite Q. A stronger special-word construction below does not require Q to be prime.

## Proof of the central-buffer construction

Write F × C_2 in coordinates (h,z,x), with h∈Z/Q, z∈F_2, x∈F_(2^s), and choose a primitive field element α. Multiplication is

    (h,z,x)(j,w,y)=(h+j,z+w,x+α^h y).

Fix a nonzero binary linear functional ℓ on V and its hyperplane U=ker ℓ. Let A={(0,0,u): u∈U}, and let C={1,f}, D={1,d}, where f=(1,0,0), d=(0,1,1). We construct B={(h,z_h,x_h): h∈Z/Q} such that A B C D is exact.

For each fixed output scalar exponent h, the choice C=1 uses B_h and C=f uses B_(h−1). In the additive coordinates (z,x), these two blocks are the cosets

    (z_h,x_h)+W_h,  (z_(h−1),x_(h−1))+W_h,
    W_h = {(0,u):u∈U} + span_F2{(1,α^h)}.

Each W_h is a hyperplane of the (s+1)-dimensional binary space, and each coset is represented bijectively by A and D. The two cosets partition the fiber exactly when

    ℓ_h(z_h+z_(h−1), x_h+x_(h−1)) = 1,
    ℓ_h(z,x)=ℓ(x)+zℓ(α^h).

The Q equations in the (s+1)Q binary unknowns are independent. Indeed, a dependence with coefficients c_h∈F_2 would give c_h ℓ_h+c_(h+1)ℓ_(h+1)=0 on each variable block (z_h,x_h). As all ℓ_h are nonzero, adjacent coefficients must agree. Thus a nonzero dependence would require all coefficients one and all ℓ_h equal. This is impossible because the α^h run through the nonzero field elements and ℓ takes both values there for s≥2. Hence the system has full row rank, and has a solution for the all-one right-hand side. Every group element is now represented exactly once.

Splitting A using any binary basis of U gives the ordered factor-size word

    (2, ..., 2, Q, 2, 2)
     [s−1 twos]

in F × C_2. The proof holds even for composite Q as the single middle factor.

## Proof for all ordered words when Q is prime

Any ordered factorization of the group order into integers >1 can be refined into a prime word; exact factorization of that word gives the original one by merging consecutive subsets. It is therefore enough to realize (2^a, Q, 2^b), where the powers now denote *repeated factors of size two*, and a+b=s+t. Reversing the word by taking inverses allows a≥b.

If b≤t, put b of the central binary coordinates on the right, and all s translation-basis coordinates together with the other t−b central coordinates on the left. The middle scalar subgroup realizes Q, yielding the word exactly.

Otherwise b≥t+1≥2. Since t≥s−2, a≥ceil((s+t)/2)≥s−1. Use the special word (2^(s−1),Q,2,2) on F × C_2 as above. The unused t−1 independent central binary factors can be inserted anywhere: a−(s−1) on the left and b−2 on the right, both nonnegative with sum t−1. Direct-product independence preserves exactness. This proves every prime word, hence every ordered factorization.

## Explicit order-112 witness and replay

For s=3 take F_8=F_2[X]/(X^3+X+1), α=X, with field elements encoded as the integers 0,...,7 via their polynomial coefficients. The only word not obtained immediately by the central-coordinate construction (up to reversal) is (2,2,7,2,2). An exact certificate is:

    A1 = [(0,0,0),(0,0,1)]
    A2 = [(0,0,0),(0,0,2)]
    B  = [(4,1,7),(5,1,3),(0,1,3),(6,1,7),(1,0,7),(2,0,3),(3,0,7)]
    C  = [(0,0,0),(1,0,0)]
    D  = [(0,0,0),(0,1,1)]

Direct multiplication produces all 112 distinct triples, checked locally on 2026-12-01. Standalone verifier: [affine-buffer-agent43.py](../sims/affine-buffer-agent43.py). The analytic theorem does not depend on the finite test.

## Scope and next directions

The question author identifies AGL(1,2^s) itself as non-3-factorizable. The central buffer result shows that enough C_2 direct factors repair all prime words when 2^s−1 is prime. It does not settle intermediate k_0, CLT multifold-factorizability, or the even-field PSL2 two-factor problem. The small-order classification in Kabenyuk (arXiv:2103.08353 and 2102.08605) covers some low-order cases; this is a uniform constructive argument. A scoped search on 2026-12-01 did not establish a prior identical theorem, but independent review and external priority confirmation are pending. No verified original-solution count increment.
