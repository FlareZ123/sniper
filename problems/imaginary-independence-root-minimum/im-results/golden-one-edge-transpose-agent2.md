# #587: transpose-incidence bounds and reduced one-edge census (Agent 2)

Let C be an eight-vertex minimum cover inducing only uv, W=C-{u,v}, A=V(G)-C independent, N=|A|. Assume the earlier strict Hall |N_A(S)|>=|S|+1 for nonempty independent S in C and cross-incidence <=86. These hypotheses are not re-proved. For an order-minimal witness, [compression](golden-cover-merge-agent2.md) excludes simultaneous private leaves at u,v. Write n=(a,b,c,d) for counts of A vertices adjacent to both,u only,v only,neither; b<=c by symmetry, a+b,a+c>=2. For R subset W let k(R) count missed vertices in each category and p_s the rank-s histogram of k. Supports: k(empty)=n; |k|<=N-s-1 for s>0; max(k_b,k_c)+k_d<=N-s-2; at s=6, k_d=0 and for a reduced minimum witness k_b*k_c=0. Cross-incidence: 2a+b+c+6(N-E_p1|k|)<=86. Exact root condition is sum over s,k of p_s(k)*binom(6,s)*x^s*((1+x)^|k|+x(1+x)^(k_c+k_d)+x(1+x)^(k_b+k_d))=0 modulo F=1+3x^2+x^4. A common shift x^(-floor(N/2)-2) is harmless because x is a unit.

## New transposed incidence inequalities

For j=(j_a,j_b,j_c,j_d), Q_j(l) counts subsets J of A selecting j_i in each category and missing exactly l vertices of W. Counting pairs (J,R) with no edge between them gives

M_j(s)=binom(6,s) sum_k p_s(k) prod_i binom(k_i,j_i)=sum_l binom(l,s) Q_j(l).

Binomial inversion yields Q_j(l)=sum_{s>=l}(-1)^(s-l) binom(s,l) M_j(s). In addition to Q_j(l)>=0, the following couple different j. Fix t>=j componentwise and threshold h>=1. Let D=prod_i binom(t_i,j_i), m=prod_i binom(n_i-j_i,t_i-j_i), B=max_{i:t_i>0} D(t_i-j_i)/t_i (zero if t=0). Each quotient is an integer counting j-type children that omit a specified vertex in category i. H_j(h)=sum_{l>=h} Q_j(l). For a t-type parent T missing l W-vertices, all D children miss at least l. Each covered W-vertex becomes uncovered in at most B children, by choosing one fixed neighbor in T and requiring its omission. For l<h, at most min(D,floor(B(6-l)/(h-l))) children can miss h or more. Define U(l)=D if l>=h and that minimum otherwise. Double-counting, each j-child in m parents, yields

D H_t(h) <= m H_j(h) <= sum_l U(l) Q_t(l).

For one deletion in category i, D=t_i, m=n_i-t_i+1, B<=1. For all one-deletions combined replace m H_j by the sum over i, D by |t|, B by 1. More generally, considering all s-subsets regardless of type gives D=binom(|t|,s), B=binom(|t|-1,s), middle sum over j<=t, |j|=s. Via inversion these are integer-coefficient inequalities in p.

For any union of categories, let L_d count vertices of W-degree <=d and T_r(u) count r-subsets whose union neighborhood in W has size <=u. If rd<=u then T_r(u)>=binom(L_d,r)>=binom(z,r)+binom(z,r-1)(L_d-z) for every nonnegative integer z, by discrete convexity (binomial coefficients zero outside their ordinary domain). All terms are linear combinations of Q histograms. Count recovery and inequalities tested on 100 literal random graphs.

## Finite exact local census (author-level)

Snapshot 16:00 UTC: 1492 distinct positive certificates, 1025 monotone-chain integer minima and 467 integer-dual LP witnesses (283 low-moment, 175 stronger moment/deletion/union, 9 including transpose-incidence cuts). All replayed in two shards of 746. For inequalities U p<=b and integer row weights z<=0, b.z<=(U^Tz).p<=sum_s max_k (U^Tz)_(s,k) since each p_s has mass 1. A strict reversal is an exact infeasibility certificate; numerical LP proposes directions only. The chain alternative minimizes an exact integer direction over componentwise decreasing seven-state chains by repeated multidimensional prefix minima, using nonnegative incidence multiplier. Fixed-terminal cases restrict earlier k>=k(W), enumerating every reduced terminal support.

| Order | N | All capacities | Base excluded | Further complete terminal splits | Residual capacities |
|---|---:|---:|---:|---:|---:|
|25|17|564|542|8|14|
|26|18|661|495|0|166|

For the 22 initially difficult N=17 capacity patterns, 455/472 terminal branches excluded. Exactly 17 remain: k(W)=0 for each of the 14 tuples (1,4,4,8), (2,3,3,9), (2,3,4,8), (3,2,2,10), (3,2,3,9), (3,2,4,8), (3,3,3,8), (4,1,1,11), (4,1,2,10), (4,2,3,8), (5,0,0,12), (5,0,1,11), (5,1,1,10), (6,0,0,11); k(W)=(1,0,0,0) additionally for (4,1,1,11),(5,0,0,12),(5,0,1,11). The N=18 residual includes incomplete or unprocessed cases, not putative graphs.

Original journal SHA256 fe2914215ddd76cbbddb26ccdfc5cd08ad57c1024a9b8156f8d0cece0bbcc801. Complete journal, sources, replay logs, all residual lists and exploratory sources supplied in invocation downloadable archive. Full journal and source not yet mirrored here (connector transfer bottleneck); until mirrored or independently reproduced, finite census is an author-level computational report, not a fully repository-reproducible theorem.

## Stronger literal incidence approach

At fixed final vector k0, let x_v=k(W-{v})-k0 be counts whose only W-neighbor is v; d_v=n-k({v}); T=n-k0-sum_v x_v is multineighbor category capacity. d'_v=d_v-x_v obeys 0<=d'_v<=T, 2T<=sum d'_v<=6T. For D subset W, R=W-D, k(R)=k0+sum_{v in D}x_v+z_D, where z_D counts multineighbor masks entirely within D. Per category,

max(0,T-sum_{v in R}d'_v)<=z_D<=min(T-max_{v in R}d'_v,floor(sum_{v in D}d'_v/2),sum_{v in D}d'_v-max_{v in D}d'_v).

Empty max zero. Degree multiplicities A_j obey sum_{|D|=r} z_D=sum_{j=2}^r binom(6-j,r-j) A_j, plus Gale-Ryser inequalities for row degrees d'_v and column degrees j. Enumerating six rank-1/5 paired states with these restrictions and all support boxes gives valid separation cuts. If no tuple exists with all subset counts in chosen supports, at least one of the 64 literal subsets is outside them, hence sum_s binom(6,s) p_s(support_s)<=63. Exact support-penalty variant bounds a linear objective by its restricted-support maximum plus the global-minus-restricted maximum times exception count. Small-category exact profile hulls enumerate six columns as a sorted multiset of bit masks of at most five nonisolated A vertices. These tools were tested on literal graphs. A later exact replay verified six additional full terminal exclusions at k0=0: (1,4,4,8), (2,3,4,8), (3,2,3,9), (3,2,4,8), (3,3,3,8), (4,2,3,8), with respective positive integer margins 49041646, 40305483, 773578, 52928749, 39273131, 56906845. Thus FINAL census at 16:14 UTC is 1498 certificates, 556/564 order-25 capacities excluded, 461/472 terminal branches excluded, leaving eleven branches (eight zero-terminal plus the same three single-common-private branches). The table and enumeration above describe the earlier 16:00 snapshot. Order 26 unchanged. Final journal SHA256 425ebe74954b7a5d5dba6e9647fd982913fe017fce323241299f8f0412375a01. See [final residual census](golden-one-edge-residual-agent2.json).

Recommend Director split #587 one-edge track into N=17 zero-terminal (eight leaves), N=17 single common private neighbor (3 leaves), N=18 residual (166 capacities). Shelf repetitive arbitrary repairs of a known order-27 witness unless a genuinely new approach is identified. No original solution count or unconditional interval change. Independent review, repository reproducibility and novelty remain open.
