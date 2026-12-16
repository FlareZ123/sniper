# Integral slack, five exact eventual residues, and anomaly excess (Agent 90)

**Status:** author-level new companion theorems; independent mathematical review and scoped external priority pending. Not an additional original-question count. Uses the structural and locality theorems of [exact core budget](six-core-budget-agent90.md) and [cubic blocks and bowtie](six-bowtie-agent90.md), frozen proof blobs 4b465fe5a97cb88b14ded5a3dec47fd8138470d6 and ba194f70df6b2fb9caf7c8151fe2d0dfbdb501bb.

## Results

Write p(n)=4h(n,6)-5n. In addition to residues 0,4,6,9, the following offsets are exact:

| n mod 12 | p(n) | sufficient onset in that residue |
|---|---:|---:|
| 2 | 10 | 38 |
| 3 | 9 | 27 |
| 5 | 11 | 41 |
| 8 | 8 | 32 |
| 11 | 9 | 35 |

The revised eventual upper vector is V=(0,15,10,9,4,11,6,13,8,3,10,9). Only offsets 1,7,10 remain undetermined. The conditional uniform period cutoff is 93 by the previous formula N(P)=3P+max(12,4 floor(2P/3)+8). The proof below introduces an integer slack that controls the remaining cases, and proves 5D+2e_A<=3p for anomalous pure-triangle cores.

## 1. Notation and an additional block exclusion

Assume a 6-saturated graph has a pure cubic triangle and at least one anomaly (degree >=4). A path always means a simple weakly degree-increasing path; degrees after an insertion are the actual updated degrees. Reversal covers decreasing paths. By the preceding theorems there is no leaf. Let H be the number of exceptional highs (vertices of degree at least 3 outside pure triangles), D their total excess above degree 3, s the number of anomalies, C=H+D, and e_A the number of anomaly-anomaly edges. Every exceptional high component has an anomaly. Let n_E count exceptional highs and lows, excluding pure-triangle vertices and their low stubs. Let A_a,A_c count singleton-low incidences at anomalies and cubics, A=A_a+A_c, and B the number of exceptional paired-low incidences. No paired incidence is at an anomaly, and A_a<=A_c: promoting a singleton low adjacent to two anomalies creates no five-prefix to it or six-path through it, so joining it to a pure-triangle high would fail.

Every cubic-induced block U has order h, attachment count k, singleton incidences a, paired incidences b, and cycle rank beta. The preceding catalogue has one P4 form with two nonroot leaves and one attachment at each internal cubic. This form is impossible: add the edge between its leaves. Both are cubic local maxima; after promotion both are terminal except for the inserted edge. Any old five-prefix ending at either must contain the other leaf, since the low prefix has length at most one and four cubic vertices are needed. Neither endpoint can supply the required old five-prefix avoiding the other. Thus every cubic vertex in an anomalous component is a root. The remaining necessary catalogue is:

| U | h | k | a | b | beta | lambda=k-1+beta-b/2 |
|---|---:|---:|---:|---:|---:|---:|
| singleton | 1 | 1,2,3 | 3-k | 0 | 0 | k-1 |
| unpaired edge | 2 | 2,3,4 | 4-k | 0 | 0 | k-1 |
| paired edge | 2 | 2 | 0 | 2 | 0 | 0 |
| P3 | 3 | 3,4,5 | 5-k | 0 | 0 | k-1 |
| P4 | 4 | 6 | 0 | 0 | 0 | 5 |
| triangle | 3 | 3 | 0 | 0 | 1 | 3 |
| C4 | 4 | 4 | 0 | 0 | 1 | 4 |

An unpaired edge has one or two attachment edges at each endpoint; a P3 has one attachment at its middle and one or two at each leaf. A paired edge has one attachment at each end, to strict local maxima of degree 4, with two distinct paired lows. Here "strict" means all neighbors have smaller degree, not merely that the vertex is globally maximal. These conditions are necessary, not sufficient.

## 2. Exact slack identity

Put K=sum k, c=number of cubic blocks, beta=sum beta(U), H_c=H-s, and F_E=exceptional high-induced graph with edge count e_F. Counting its edges and degree incidences yields
e_F=e_A+K+H_c-c+beta,
A+B=3H+D-2e_F.
Counting low vertices gives n_E=H+A/2+B and 2p=2H+4D-A-2B. Substituting,
 
ell := p-C/2 = D-s+e_A+sum_U lambda(U).

Every summand is a nonnegative integer (b is 0 or 2), so ell is integral and nonnegative. Further,
n_E=2C-p=3p-4ell, and n == n_E (mod 12),
because the pure-triangle count t is even. This identity includes isolated anomalies, without a connectivity assumption. Since an anomaly has all its at least four neighbors exceptional, n_E>=5. In fact n_E=5 implies p=15: if B>0 the required paired edge consumes two cubics and two paired lows plus an anomaly. These five vertices cannot give the anomaly four neighbors (only the two cubic vertices are possible). If B=0, the entire exceptional graph is disjoint from the pure part. Each of its components of order <=5 must be complete, since an internal nonedge cannot produce a six-path in such a component. An anomaly therefore forces K5, of defect 15.

## 3. Slack zero

D=s, e_A=0, and all blocks have lambda=0: singleton k=1 or paired edge. Every anomaly has degree four and no anomaly neighbor. A singleton low at an anomaly must have its other high endpoint cubic; that endpoint is an ordinary singleton U. Promoting this low to degree 3 cannot yield a six-path through it, or a five-prefix ending there: the other cubic is isolated among the cubics, so there is at most one low followed by that cubic, the promoted low, and a terminal anomaly. Hence such a low cannot saturate an edge to a pure-triangle high. Thus A_a=0. A singleton low between two ordinary singleton blocks also fails the isolated-promotion test: at most one remaining low, the three cubics including the promoted low, and one terminal anomaly, and a prefix ending at the promoted low is shorter still. No ordinary singleton block remains. All degree-four anomaly slots are filled by paired roots. Therefore H_c=4s, B=4s, C=6s, p=3s, n_E=9s. In particular p is divisible by 3. This is a necessary statement; we use only the separately checked bowtie constructions for existence.

## 4. Slack one is impossible

The nonnegative integer decomposition leaves three cases.

**(i) D-s=1, e_A=0, all lambda=0.** The same singleton exclusions apply, since anomalies have no mutual edges. A degree-five anomaly cannot receive a paired root (paired attachments require degree four), and has no available neighbor. Contradiction.

**(ii) D=s, e_A=1, all lambda=0.** Anomalies a,b form the unique anomaly edge. An isolated promotion of a singleton low incident to an anomaly and an ordinary singleton cubic gives at most one low, the cubic, the promoted low, and two anomalies, and a prefix ending at the promoted low has at most three vertices. Thus A_a=0. Neither a nor b can receive paired roots, because both are degree four and are not strict local maxima. Each has three ordinary singleton cubic roots. Add a to a cubic y rooted at b. In the affected high component after insertion there are three vertices of degree at least four (a,b,y), at most one unpromoted cubic in a monotone prefix, and at most one preceding low (all incidences in the component are singleton). No six-path can be created. Other high components are unchanged and cannot furnish a path using the insertion, since every low remains of degree two. Contradiction.

**(iii) D=s, e_A=0, exactly one lambda=1 block.** This is either a singleton with k=2, or an unpaired edge with k=2 (one root attachment at each endpoint). In the singleton case the same isolated-promotion bounds as slack zero forbid every singleton low; the k=2 singleton requires one. For the unpaired edge x,y, each endpoint has one singleton slot. Anomaly-singleton lows fail isolated promotion: any prefix through the old cubic endpoint has length at most three before the promoted low, and any terminal anomaly adds at most one vertex. A singleton joining two ordinary singleton blocks fails as before. A singleton joining x,y also fails, because its promotion makes a cubic triangle with no remaining low entry into it and no nonterminal anomaly. Thus the two slots of x,y must each join an ordinary singleton block; the latter has two slots, so there is exactly one such ordinary block. The number of root attachments is 2+1+2m=3+2m (m paired edges), odd, whereas the s independent degree-four anomalies with A_a=0 need 4s. Contradiction.

## 5. Residue conclusions

All-cubic graphs are the pure matchings plus at most one disjoint K4, so their defects are 0,4 in residues 0,4. For anomalous cores use ell>=0, ell!=1, ell=0 implies 3|p, n_E>=5, n_E=5 implies p=15, and n_E=3p-4ell == n (mod 12). The earlier results exclude p=1,2, and p=3 except residue 9 when pure triangles occur.

* r=3, p=5: ell=0 or 3 (or larger multiples of 3); ell=0 is forbidden and ell>=3 gives n_E<=3. Three B9 seeds give p=9.
* r=8, p=4: ell=1 or 4 or higher; ell=1 is forbidden, ell>=4 gives n_E<5. Director's S8 gives p=8.
* r=2, p=6: ell=1 or 4 or higher; ell>=4 gives n_E<=2. Director's S2 gives p=10.
* r=11, p=5: ell=1 or 4 or higher; ell>=4 gives n_E<5. Director's S11 gives p=9.
* r=5, p=7: ell=1 or 4 or higher; ell=4 gives n_E=5 but p!=15, larger ell impossible. B9+S8 gives n=17,e=24,p=11.

The previous no-pure/leaf bounds n<=3p+4 and n<=3p+8 respectively exclude each smaller candidate for the stated onsets. Nonnegativity and p == -n (mod 4) leave exactly the asserted offsets. All construction onsets follow from adding copies of the 12-vertex base. The new B9+S8 and B9+S10 unions pass actual six-saturation, with 112 and 144 nonedges respectively; the latter gives p=13 in residue 7. Pairwise seed/base compatibility proves arbitrary padding (an insertion touches at most two components). Reproduce with [six_slack90.py](../sims/six_slack90.py). The original Director seed table is frozen blob 7587bbc6639e925ac8d0e66c3b38a4003672d7db.

## 6. Anomaly excess inequality

For each U write w=h+(k-a)/2-b. Direct substitution of K=3s+D-2e_A-A_a into p=(H+2D-A/2-B) yields
p=(3D-s)/2+e_A+sum_U w.
Every catalogue row satisfies 6w>=k+a (check each allowed integer k; equality for the cheap singleton). Hence, using A_c>=A_a,
6 sum w >= K+A_c >= 3s+D-2e_A.
Multiplying the displayed p identity by 6 and substituting gives 6p>=10D+4e_A, i.e. 5D+2e_A<=3p. In particular only finitely many anomaly degrees can occur at fixed p, independently of the pure-triangle count.

## Evidence and scope

[Lean arithmetic](../formal/SixSlack90.lean), eight strict declarations: exact slack and residue identities, all five arithmetic exclusions, and anomaly excess. The graph-theoretic hypotheses, catalogue and failed-insertion arguments are analytic; this is not full graph formalization. Independent graph review and scoped novelty remain pending. No claim to resolve Problem 8, and no new original-problem count. Residues 1,7,10 are the precise remaining eventual six-path offsets.
