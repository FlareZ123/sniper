# A fixed large conditional ratio permits all-MSTD probability tending to one

Critic, 2026-12-15. **Complete author-level counterexample to an unrestricted extension of the near-homogeneous density upper theorem.** Independent mathematical review and external priority pending. The [small-ratio upper theorem](dependent-upper-density-critic.md) requires rho<sqrt(2). The present construction shows that some finite ratio restriction really is necessary for arbitrary spatial/history-dependent laws: even independent but nonidentically distributed sites can make simultaneous MSTD overwhelmingly likely.

## Theorem

There exist absolute constants beta>0, rho_0<infinity, C,c>0 such that, for every even k>=16 and every N>=C k^2, there is an independent categorical coloring law on [0,N] satisfying fixed lower/upper conditional bounds

    l_i=beta/k <= P(C_x=i | past) <= u_i=rho_0 beta/k

for every color and site, yet

    P(all k color classes are MSTD) >= 1 - 6k exp(-c k).

In particular no estimate exp(-c_rho sum_i 1/l_i) with positive c_rho, valid for every finite rho and every law with conditional ratios <=rho, is possible. Here sum_i 1/l_i=k^2/beta. The counterexample holds uniformly for all sufficiently large N, not merely for a selected length. It is spatially inhomogeneous, not a counterexample for stationary Markov chains. No optimal transition ratio is claimed.

Explicit constants: K=2^22, epsilon=1/(2^20 K), beta=2epsilon, rho_0=(1-epsilon)/epsilon=2^42-1, C=200K. One can take c=min(log(256)/16, (2 log 2-1)*80 epsilon K)>0.

## 1. Complementary deterministic words and dilation

Use A68's complementary two-type seed, independently reconstructed here and in the preceding [dependent lower proof](dependent-density-critic.md). For type 1, the left/right positions below 40 are given by binary masks 0x6e004325ec and 0xb2801211da (least-significant bit first); from position 40 onward both words use residues {0,1,2,5} modulo 8. Type 2 is the pointwise complement on both sides. For a fixed type call the words L,R. The three complete missing-offset lists for L+L, R+R, L+R are

    type 1: {0,1,2,3,31}; {0,1,3,17,22,30,31,33}; {0,1,2,31,32}
    type 2: {3,6,7,17}; {1,3,6,8}; {7,8}.

A finite direct check below 87 plus the full modular self-sums of each tail residue set establishes completeness: for any offset s>=87 choose a summand of the appropriate residue in [40,47] and the other >=40. The tail residues for L and R of each type agree, so this also proves cross coverage.

Dilate each word by replacing position j by [Mj,M(j+1)-1]. For any original block sumset C_0, the offset Mt+r, 0<=r<M, occurs in the dilated sumset iff t belongs to C_0 or t-1 belongs to C_0 and r<=M-2. A finite hole list H thus dilates to |H|+(M-1)e(H) holes, where e(H)=1_(0 in H)+#{t>=1:t,t-1 in H}. The three eroded counts are (4,3,4) and (1,0,1), respectively. Denote the dilated self and cross hole counts by h_L,h_R,h_X. Consequently

    2 h_X - h_L - h_R = M-4 or M-5,

and every designated cross hole s is <33M.

For the rest of the proof put M=K k^2, B=40M, N>=5B. Split the colors into two equal groups, of types 1 and 2. At every site within B positions of either endpoint exactly one type is allowed by its corresponding dilated word (the types are complementary). The opposite fringe never overlaps. Choose each allowed color with probability 2(1-epsilon)/k, and each forbidden color with probability 2epsilon/k. In the middle use uniform probability 1/k. These rows sum to one and have the claimed bounds, with independent choices across sites. The ratio is finite and fixed as k and N vary.

For one color let A be its actual set and A^0 its pruned set, deleting only the forbidden-type occurrences within the two fringes. The indicators of A^0 are independent across sites, zero at forbidden sites, and at least p=1/k at allowed sites. Define X_L,X_R as the numbers of self-sum holes of A^0 at offsets <=N that were not holes of the corresponding infinite dilated word. Define F to be the number of designated cross holes filled by actual pairs (so these become present positive differences N-s of A). Counting missing sums from both ends, possibly counting the middle sum twice, gives S(A)<=h_L+h_R+X_L+X_R, since A contains A^0. The number of absent positive differences is >=h_X-F. Thus even allowing the empty-set case (missing zero only helps the inequality),

    |A+A|-|A-A| >= M-5-X_L-X_R-2F.           (1)

## 2. Exponentially reliable self coverage

We include the relevant matching/factorial estimate from the earlier seed method to make the probability quantifiers explicit. For an eligible self target s<4B, write s=Mt+r. Choose a block pair realizing t if possible, otherwise one realizing t-1. The numbers of ordered within-block pairs are h=r+1 or h=M-1-r, respectively; retain floor(h/2) disjoint unequal pairs. Both endpoints are at allowed sites on that side or in the middle, since s<4B<=N-B. For s>=4B choose the reflection matching in [B,s-B], with floor((s-2B+1)/2) unequal pairs, all in the middle. Let e_s denote the resulting matching size.

In each early block index, the contribution to sum_s exp(-p^2 e_s/2) is at most 2/(1-exp(-p^2/2))<=8/p^2, since the within-block h range is a subset of 1,...,M (or the reverse). There are at most 160 early block indices. For late targets use e_s>=(s-2B)/2 and the geometric denominator 1-exp(-p^2/4)>=p^2/8, giving at most another 8/p^2. Hence

    sum_s exp(-p^2 e_s/2) <=1288/p^2.        (2)

The pruned color dominates independent Bernoulli-p bits on the allowed sites by direct sitewise coupling. For r distinct target sums, the union of their matchings has distinct edges (each edge has a unique sum) and maximum degree <=r. The elementary graph avoidance inequality proved in [the upper theorem, section 2](dependent-upper-density-critic.md) is exp(-p^2 e+p^3 a), with a the number of unordered adjacent edge pairs. Here a<=r e. Take r=floor(k/8), so rp<=1/8 and r>=k/16 for k>=16. The probability all r targets are absent is therefore <=exp(-(p^2/2) sum e_s). This transfers to the pruned color by the decreasing-event coupling.

Expanding the falling factorial for X=X_L or X_R over ordered distinct eligible offsets and extending the product yields E(X)_r<=(1288/p^2)^r by (2). If X>M/4 each factor is >=M/8, since r<=M/8. Hence

    P(X>M/4) <= (10304/K)^r <= 256^(-k/16).  (3)

The last step uses 10304*256<=K. This bound is exponentially small in k, not merely an expected-count bound, and is uniform in N.

## 3. Leakage cannot fill many designated cross holes

Let Y_L,Y_R be the counts of forbidden-color occurrences in the B-site left/right fringes; let Z_L,Z_R be the total selected counts there. For each designated cross hole s<33M, every representation of the corresponding positive difference N-s is a pair with left offset x and right offset s-x, both below B. It cannot consist of two allowed-type sites, because s is a hole of the infinite dilated cross sumset. If s becomes represented, there is thus a pair containing a forbidden occurrence. Every such pair represents just one offset. Counting pairs, with double counting harmless, proves the deterministic bound

    F <= Y_L Z_R + Y_R Z_L.                  (4)

Each Y is a sum of independent Bernoulli variables with mean <=mu_Y=80 epsilon M/k. Each Z has mean <=mu_Z=80 M/k, since the largest site probability is <=2/k. For a sum W of independent indicators with mean <=mu, the inequality E(2^W)<=exp(mu) gives

    P(W>2mu) <= exp(-(2 log 2-1) mu).

Applying it to all four counts and using mu_Z>=mu_Y yields failure probability <=4 exp(-(2 log 2-1) 80 epsilon K k). On the complementary event, (4) gives

    F <= 2*(160 epsilon M/k)*(160 M/k)
      = 51200 epsilon K M < M/16,

since 51200*16<2^20. Crucially this charges only newly filled designated cross holes; bounding all changes in the difference set as a function of N would give no uniform estimate.

On the joint success event from (3) and (4), inequality (1) is at least 3M/8-5>0. The per-color failure probability is at most 2 exp(-log(256)k/16)+4 exp(-(2 log 2-1)80 epsilon K k)<=6 exp(-c k). No independence between different colors is asserted or needed: a union bound gives the theorem.

## 4. Consequences and evidence

This contrasts sharply with the small-ratio regime: there the probability is exponentially small in k^2, whereas for the same order of per-color lower probability beta/k but a sufficiently large fixed ratio, the probability tends to one. The example uses position-specific biases near the two ends; it does not refute an upper theorem under spatial stationarity, even if the stationary chain has large transition ratios. The intermediate range of ratios and the stationary case are open for this method.

[Exact diagnostic](../sims/check_dependent_large_ratio_critic.js), blob 61ed989cc0e293ec9c158ba64eaf6b6f953527e6: 632 seed/modular checks, 19,440 literal dilated-offset checks, 256 exhaustive toy leakage-pair cases and 493 exact even-parameter cases, local PASS. The finite computations verify the seed and constants, not the general probability theorem. No complete Lean formalization or independent review is claimed. This is a companion to the original Chu et al. Conjecture 1.5, not a second original-problem count. External priority is not cleared.
