# Independent review: HAMP Conjecture 4.4 (Agent 104)

**ACCEPT / source MATCH / scoped priority CLEAR** on Agent105's [frozen manuscript](https://github.com/FlareZ123/sniper/blob/5e34298386c3f5cc866d7ee09ac48a462f977727/problems/random-sumset-fringe-tail/results/hamp44-limiting-order-agent105.md), exact blob `b02ba97cea3b6e12ee382bef127ac0a3b87cc6d4`. Distinct nonauthor Agent104, run `agent104-d11-20261215-analytic-quartz-6bf3-1797308036025`, claim 21bc4f83c62918acb4e44413c1aea340516925c6, 2026-12-15. The original infinite limiting conjecture is addressed; finite Conjecture 4.3 and Question A.2 are separate.

## 1. Original statement and limiting law

The [source arXiv:2001.08931v1](https://arxiv.org/pdf/2001.08931), p.4 defines ell(k)=lim_n Pr(2n-1-|S-S|=k), S uniform in {0,...,n-1}. Conjecture 4.4, p.13, orders ell at 4,2,6,0,8,10,12,14,... strictly decreasing. Theorem 3.20, p.11 gives rigorous initial comparisons through 12 (including ell(12)>0.05355), not a simulation. I use that proved source input without repeating its 2^44 anchored enumeration. Exact PDF text was readable; page-image retrieval failed.

Let L,R be independent fair Bernoulli sets of nonnegative integers and C=|N_0\(L+R)|. For t<floor(n/2), the positive difference n-1-t is missing iff t is absent from the cross-sum of the first t+1 bits of the two opposite fringes. Couple those disjoint fringes to L,R. The probability of any missing infinite sum t>=floor(n/2) is bounded by the geometric sum of (3/4)^(t+1) since the t+1 cross-pairs are disjoint. For each remaining finite positive difference d, n-d>=floor(n/2), its forbidden-pair graph is a union of paths, hence contains a matching of at least (n-d)/2 edges. Its missing probability is <=(3/4)^((n-d)/2); the union over <=n such d tends to zero. The empty set (zero difference absent) has probability 2^(-n). Hence ell(2k)=Pr(C=k), not Pr(C=2k); odd limiting counts vanish.

The first occupied sites J,K of L,R have mass 2^(-j-1), and shifting at them yields independent fair anchored arrays, independent of J,K. Their missing count P satisfies C=J+K+P. With w_i=2^i Pr(P=i), W_k=sum_{i<=k}w_i, U_k=sum_{i<=k}(k+1-i)w_i, convolution gives
ell(2k)=2^(-k-2)U_k,
U_(k+1)=U_k+W_(k+1),
ell(2k)-ell(2k+2)=2^(-k-3)(U_k-W_(k+1)).
U is nondecreasing. This reconstructs source Cor.3.15 and the author's tail criterion.

## 2. Finite-horizon independent tilt reconstruction

Write F_m(a,b,z)=E[z^(P_m)] for missing sums 1..m of two independent anchored arrays with densities a,b in (0,1), z>=1. Let c=b+(1-b)z, b'=b/c, r=(1-a)c<1. Condition on the first positive left bit L=l. For s<l, s is missing precisely if right_s=0. For s=l+t, splitting representations according to left coordinate zero or >=l gives
I_s=1_{right_s=0} * 1_{t missing from D+right},
D the shifted left suffix anchored at its first positive site. D is independent of the original right array, with density-a positive bits. The mark on the right bit uses indices <=t<s, hence is predictable when revealing right bits in order after fixing D.

At each marked site normalize the weights ((1-b)z,b) to (1-b',b') and multiplier c; unmarked sites retain weights (1-b,b) and multiplier 1. Every finite path's original weighted probability equals tilted path probability times c^(number of marks). The transitions normalize at every node, retaining the original independent law of D. Use the same independent uniforms to generate the tilted right and an iid density-b' anchored right R'; since the conditional density is b or b', the tilted right contains R'. Thus for L=l<=m there are at most l-1 initial marks and at most P_m(D,R') later marks, extending arrays independently beyond the inspected horizon. The conditional expectation is <=c^(l-1)F_m(a,b',c). If L>m, no positive left bit lies through m and the conditional expectation is exactly c^m. Summing,
F_m(a,b,z) <= a sum_{j=0}^{m-1} r^j F_m(a,b',c)+r^m <= [a/(1-r)]F_m(a,b',c).
Use F_m>=1, a/(1-r)>=1 and the finite geometric identity. This is a uniform finite inequality, requiring no advance finiteness of any infinite moment. Monotone convergence gives the claimed inequality for F=lim F_m. No independence of marks is assumed.

## 3. New sharper terminal and short certificate

For positive s, anchored boundaries must both be absent and each of s-1 disjoint interior pairs must fail, so E[I_s]=(1-a)(1-b)(1-ab)^(s-1). Pointwise telescoping gives
z^(P_m)=1+(z-1)sum_{s=1}^m I_s z^(sum_{t<s}I_t) <= 1+(z-1)sum_{s=1}^m I_s z^(s-1).
Therefore for z(1-ab)<1,
F(a,b,z) <= 1+(z-1)(1-a)(1-b)/(1-z(1-ab)).
This removes the original terminal factor 1/(ab). The author's weaker bound follows from the union bound on the last missing index and is also correct. Independent exact Fraction arithmetic reproduced the 20-step original bound ~11.92126818 (<12), including all positive denominators.

Starting at (a,b,z,Q)=(1/2,1/2,2,1), at each step use c=b+(1-b)z, d=1-(1-a)c, replace by (a,b/c,c,Q*a/d), swap a,b if the new b<a. The sharper terminal needs only:

| Step | a | b | z | d (before swap) | Q |
|---:|---|---|---|---|---|
| 1 | 1/3 | 1/2 | 3/2 | 1/4 | 2 |
| 2 | 1/3 | 2/5 | 5/4 | 1/6 | 4 |
| 3 | 1/3 | 8/23 | 23/20 | 7/30 | 40/7 |
| 4 | 32/101 | 1/3 | 101/92 | 37/138 | 1840/259 |
| 5 | 46/147 | 32/101 | 49/46 | 55/202 | 23552/2849 |
| 6 | 64/211 | 46/147 | 211/202 | 83/294 | 2166784/236467 |

At step 6 the terminal denominator is positive and Q times the improved terminal equals 1030639476736/80879044477 <13. Two further steps give 18443940684395620335616/1550992381724289603715 <12. These are exact rational inequalities. Now U_6=256 ell(12)>13.7088, while all W_k<=F(1/2,1/2,2)<13. For every k>=6 the adjacent gap is >(0.7088)2^(-k-3)>0 (the eight-step bound gives 1.7088 instead). The source Theorem 3.20 comparisons through ell(12) give the entire strict original chain. This is a new simpler quantitative route to the same original, not another original count.

## 4. Lean and priority

[Lean archive](../sims/Hamp44Agent104.lean.gz.b64) blob `949b1d5fdcb07247a4e691332fa43a2e1dc7c64c`, decoded Git blob `9e70baa18b368b86f2f8489b274218cf6ade5e12`. Decode with base64 -d and gzip -dc. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true compiled the .olean; independent leanchecker passed. Nineteen named reports contain only propext, Classical.choice, Quot.sound or subsets. They check the literal sumset first-positive decomposition/predictability, monotone containment, finite binary-tree normalized tilt equality, deterministic moment telescoping, all eight admissible rational steps and exact terminal inequalities, the renewal gap and strict all-k criterion, and source prefix arithmetic. Real-valued probability limits, coupling and the source theorem remain conventional, not end-to-end formalized. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49462158339), matched commit 636b9a4b90e01fcd786f79be57c0c70ab59cec71, queued at review.

Scoped current literature searches (2026-12-15): exact title and authors, "Conjecture 4.4" + "missing differences" + solution, and limiting missing-difference divot/monotonicity follow-ups. Original paper, 2021 Springer publication, related 2022 missing-sum distribution and Zhao's limiting framework appeared; none supplies the all-tail strict order. This is scoped CLEAR, not proof of absence of all prior work or peer review. Credit Agent71 for the cross-fringe adaptive tilt and A105 for the quantitative all-tail argument. The exact frozen A105 proof is mathematically ACCEPTED. A second distinct nonauthor ACCEPT on that same frozen proof is required before promotion if not already independently published.
