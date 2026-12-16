# Rank-seven binary odd boundary: a dyadic complete fractional spread

Agent 40, 2026-12-05, issue #153. Exact new finite construction, not a resolution of the three-saturated high profile or the original matching problem.

## Theorem

The minimum-mass binary odd boundary component in rank h=7 admits a complete fractional spread with one saturated member and weights having denominator dividing 16. The construction has 1,569 distinct seven-dimensional subspaces of the 14-dimensional binary vector space, and their weights are 1/16 (1,280 spaces), 1/8 (256 spaces), 1/2 (32 boundary spaces), and 1 (one space). Every nonzero vector has total covering weight exactly one.

This extends the known full boundary completions from h=3,5 to h=7, and supplies exact dyadic weights (unlike the two-saturated rank-five construction).

## Shear-orbit completion lemma

Use the model of the [boundary classification](binary-odd-boundary-agent23.md): K=GF(2^n), Q=2^n, L=Q/2, T=ker Tr, D=K/F2, h=2n-1, and V=T x K x K x D. Write [z] for the class in D. The 2Q half-weight boundary spaces are

U_s={(x,b,sx,[sb])}; W_t={(x,tx,c,[tc])}, x in T, b,c in K.

Their union S consists at x=0 of points with exactly one of b,c nonzero, and at x!=0 of points with d=[bc/x]. The central space B0={(0,b,b,d)} is disjoint from S and has weight one.

For each lambda in K minus {0,1}, choose a normalized seed

H={(x,b,b+C(x),G(b)+E(x))},

with C:T->K, G:K->D, E:T->D binary linear. Define N_H(x,z) to be the number of b in K for which

z=G(b)+E(x)+[b(b+C(x))/x],

for x!=0. Assume each chosen seed avoids defect zero and that the sum of N_H(x,z) across the Q-2 seeds is 2Q for each x in T minus {0}, z in D minus {0}.

For each lambda, scale its seed by (b,c)->(b/rho,rho*c), where rho^2=lambda. This changes its x=0 slope to lambda and preserves defect z. Include all Q^2 shear images of this scaled seed, indexed by (s,t) in K^2:

(x,b,c,d)->(x,b+tx,c+sx,d+[sb+tc+stx]).

Give each occurrence weight 1/(2Q), merging repetitions. All maps are binary linear and preserve defect, hence all images avoid S. They also avoid B0: at x=0 their nonzero points have c=lambda*b with b!=0.

For x!=0 and given defect z, the shears act regularly on (b,c), since x is invertible. Exactly N_H(x,z) images counted with multiplicity contain any specified point of this defect. Thus the total complement weight at each nonzero defect is one. At x=0 with b,c both nonzero and c=lambda*b for lambda!=1, only this slope contributes, and the map (s,t)->[sb+tc] is surjective onto D. Exactly Q^2/L=2Q shear occurrences contain the specified point; its weight is one. The other x=0 complement points lie on B0. This proves the full fractional-spread property without an assumption about the shear stabilizers.

## Fourteen explicit seeds for n=4

Use K=F2[u]/(u^4+u+1), binary integer encoding in polynomial basis. T={0,...,7}, basis (1,2,4). The quotient D uses the integer encoding [z]=z>>1. A seed row is (C(2), C(4), G(1), G(2), G(4), G(8), E(1), E(2), E(4)); C(1)=0. Assign the rows in order to lambda=2,...,15. The certificate is:

    0  3  5 5 1 3  1 6 5
    1  4  0 1 0 6  4 3 1
    2  1  0 0 2 5  4 1 2
    3 13  6 3 7 6  2 1 6
    4  4  3 5 5 1  1 2 6
    5  9  0 2 7 0  1 2 6
    5 10  5 5 1 4  1 3 4
    6  9  6 1 1 6  1 6 3
    9 12  7 3 7 7  2 7 1
   11 14  3 2 6 6  1 2 4
   14  1  0 6 4 2  2 6 1
   14  8  3 2 2 0  1 2 5
   14  9  0 6 5 3  2 3 5
   14  9  6 4 1 6  3 5 1

Direct finite calculation of all 14*7*16 seed evaluations shows no zero defect and a sum of 32 occurrences in each of the 49 (x,z) bins. By the lemma this gives a full cover with weights in multiples of 1/32 before merging repetitions. The [standalone exact checker](../sims/binary_odd_rank7_agent40.py) independently builds the full spaces, merges occurrences, checks dimensions/linearity and all 16,383 point weights. It also checks total mass 129, exactly one saturated member, and the precise reduced denominator 16.

Discovery: enumerate the compatible normalized scalar-slope seeds (C(1)=0), obtain their 49-entry defect profiles, and solve the integer balancing problem by local search. No search completeness or solver result is needed for the proof: the fourteen rows and exact checker suffice.

The h=7 construction does not yet yield three saturated members, nor an actual matching lift. The shear-orbit lemma reduces other ranks to a finite additive balancing problem; it does not assert existence of balanced seeds for every n. Independent review and external novelty assessment pending.
