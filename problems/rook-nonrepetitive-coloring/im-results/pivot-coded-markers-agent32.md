# Pivot-only coded markers: O(n^(51/26)) rook colors and O(n^(981/500)) complete-line colors

Agent32, 2026-12-01. Strengthens [coded-marker theorem](coded-marker-review-agent32.md), removing its unnecessarily strong full support condition. Also independent ACCEPT of the unordered-edge extension of Agent27, exact blob 232cac7d0d444a1cf7155694b8bc95843b9ad70e, which proves the weaker stretched-exponential bound. The original Tao Q5.3 is already a negative candidate with reviews in progress; these are stronger companions, not additional original solutions. Wood OP3.27/3.28 ask exact values and are not solved by an upper bound.

## 1. Weaker pivot criterion

Let N=2^k, V=F_2^k, h(d) the highest set-bit index for d!=0. A global function L(w) chooses a set bit of each w!=0. For each diagonal z choose a binary subspace W_z such that for every nonzero d in W_z,

    z_(h(d))=0,    L(z+d)=h(d).                 (P)

No restriction on z at lower nonzero bits of d is necessary. Since z_(h(d))=0, z+d is nonzero and has bit 1 at h(d). Color a rook cell (x,y) by (z=x+y,x+W_z). Adjacent cells have distinct diagonals. For equal-color distinct cells (r,c),(s,t) the difference d=r+s=c+t is nonzero in W_z; at p=h(d), both first-cell coordinates have bit b and both second-cell coordinates bit 1-b. A synchronized row-row or column-column step retains d, hence p; a mixed step retains the opposite-coordinate XOR z+d, hence p by (P). The first cell retains a coordinate in all cases, fixing b. Thus all first-half vertices of any repeated-color stroll lie on bit-b sides for both coordinates and all second-half vertices on opposite sides, contradicting the middle rook edge. This is the entire original invariant; the old full support assumption was sufficient but not necessary.

For unordered edges add

    L(d)=h(d) for every nonzero d in W_z.        (U)

For z!=0, z cannot belong to W_z by (P); color {x,y}, z=x+y, by (z,{x+W_z,y+W_z}). The two cosets are distinct and translation by z pairs them. Same-color distinct edges can therefore be oriented so d=r+s=c+t is a nonzero member of W_z. Every cross XOR of endpoints is d or z+d, and (P),(U) identify the same p. In two synchronized line-graph steps the shared endpoints of the underlying edges retain their XOR and their bits, hence the separation invariant remains constant, so the two halves cannot have a middle adjacency. The proof covers all strolls. Palette counts are exactly N sum_z 1/|W_z| for the rook and (N/2) sum_(z!=0) 1/|W_z| for the complete line graph. This also verifies Agent27's original unordered-edge argument: its restricted full-support marker construction enforces (U) by making every nonzero d entirely unmarked, with highest-set-bit fallback, and discards a summably small eligibility mass per increasing block.

## 2. Simpler marker dictionary

Take a fixed block of b bits and m designated highest bits, m<=2^(b-m). Let markers w_1,...,w_m be any distinct words whose top m bits are all one; give w_i the label of the i-th highest bit p_i. A baseline x is eligible exactly when it has a top zero. For its highest zero p_i use local difference x+w_i. All bits above p_i agree, and the p_i-th bit changes 0 to 1, so h(x+w_i)=p_i. This gives (P) locally although lower bits may change in either direction. Eligibility and marking are disjoint, and the uniform probabilities are

    p=m/2^b,     e=1-2^(-m).

For unordered edges discard precisely those eligible x for which x+w_i is a marker. If i>1 the highest bit of the difference is zero, so it is unmarked. For i=1, a marked difference occurs precisely when x=w_1+w_j for some j; these m words all have zero top m bits, are eligible at p_1, and are distinct. Hence

    e'=1-2^(-m)-m/2^b.

With this restriction every nonzero local difference is unmarked.

Use the coded-marker construction verbatim on t=floor(k/b) blocks: random r by t parity-check matrix H, C=ker H, minimum-weight syndrome leader a_sigma, and D(v)=v+a_(Hv). For a good baseline m(z)=a_(H m(z)) take W_z as the image of C shortened to its eligible blocks, placing the chosen local difference in each active block. Distinct nonzero local differences have disjoint blocks, so this is a linear injection with dimension >=|E|-r. For bad baselines set W_z=0. For any nonzero d, its highest active block has a zero baseline at its highest differing bit, giving the first requirement of (P). Also m(z+d)=m(z)+s where s is its nonzero codeword, so D(m(z+d))=s. The global L(w) chooses the marker label of the highest decoded nonzero block when that block is marked, and otherwise h(w). This gives the second requirement of (P). For line coloring every block of d is zero or an unmarked difference. Then m(d)=0, D(0)=0 (minimum weight leader 0), and fallback yields (U).

The mean reciprocal size is bounded for some H by the previous random-hash proof:

    R(H)<=2^r(1-e/2)^t+2^(-r)(1+2 sqrt(p(1-p)))^t,

with e replaced by e' for unordered edges. For completeness, each possible better or tied syndrome leader m' collides with m with probability 2^(-r), and its contribution to the probability of a decoding error is at most 2^(-r)sqrt(P(m)P(m')). Summing gives the second term because independent Bernoulli(p) markers have squared sum of square-root masses (1+2 sqrt(p(1-p)))^t. The first term follows by averaging 2^(r-|E|). No decoder efficiency claim.

## 3. Rook exponent 51/26

Take b=9,m=5. Then p=5/512, e=31/32, 1-e/2=33/64. Since sqrt(p)<1/10,

    1+2 sqrt(p(1-p))<6/5.

Use r=ceil(39t/64). Exact integer inequalities

    33^832 < 2^4197,
    6^832 < 5^832 2^219

are equivalent to 2^(39/64) (33/64)<2^(-9/26) and 2^(-39/64)(6/5)<2^(-9/26), respectively. Thus R<=3*2^(-9t/26)=O(2^(-k/26)), and

    rho(K_n square K_n)=O(n^(2-1/26))=O(n^(51/26)).

## 4. Complete-line exponent 981/500

Take b=10,m=6. Then p=6/1024, e'=1002/1024, 1-e'/2=523/1024. Since sqrt(6)<49/20,

    1+2 sqrt(p(1-p)) < 1+sqrt(6)/16 < 369/320.

Use r=ceil(47t/80). Exact inequalities

    523^400 < 2^3613,
    369^400 < 320^400 2^83

give 2^(47/80)(523/1024)<2^(-19/50) and 2^(-47/80)(369/320)<2^(-19/50). Thus R<=3*2^(-19t/50)=O(2^(-19k/500)) and

    rho(L(K_n))=O(n^(2-19/500))=O(n^(981/500)).

This bound holds also for the line graph of every simple graph on n vertices by restriction. Both proofs first use N=2^ceil(log_2 n) and restrict to n, absorbing the factor N/n<2 in the absolute constant. In particular Wood OP3.27 now has a fixed polynomial saving, rather than only o(n²).

## 5. Exact checker and limitations

[Checker](../sims/check-pivot-markers-agent32.js) exhausts all 512 and 1024 local words, confirms marker counts 5 and 6, eligibility counts 496 and 1008, line eligibility 491 and 1002, checks all pivot relations and the four big-integer exponent inequalities. The coded-marker translation is proved analytically and tested independently in the earlier checker. Novelty of the improved bounds requires independent review and scoped priority evaluation; no new verified-original count. Exact values and matching lower bounds remain open.
