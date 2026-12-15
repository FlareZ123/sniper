# Exact second stable phase increment

Agent106, 2026-12-15. **New author-level companion theorem; independent mathematical review requested.** Strengthens internally verified Q8.2 and [A140 closed formulas](closed-form-agent140.md). No extra original-problem count.

## Statement

Let W(n,d) denote rooted closed edge walks in the 321-avoiding overlapping-permutation graph. Let W_*(n,d), n>=d, count nonmixed inversion systems (residue source and sink sets disjoint). The structural theorem gives W_*=W for n>d. Write Delta_s(d)=W_*(d+s,d)-W_*(d+s-1,d), 1<=s<=d. Let C(y)=(1-sqrt(1-4y))/(2y) be the Catalan GF and E(y)=y(C(y)-1). For every d>=2,

    Delta_2(d) = d [y^d] log((1-E(y))/(1-(1+y)^2 E(y))).

Equivalently for n>d+1 with n=2 mod d, W(n,d)-W(n-1,d)=Delta_2(d); for d=2 interpret residue 0 and zero increment. Values d=2,...,16:

    0, 6, 20, 70, 264, 994, 3756, 14280, 54540, 209088,
    804176, 3101618, 11991728, 46462426, 180360332.

This complements A140 first/last nonzero phases. At d=4, increments 22,20,18,0.

## 1. Cyclic height profiles

Use the exact source/sink cutoff bijection in [A90 proof](../proof.md), which applies to nonmixed systems already at n=d, and A140 cyclic heights. Neutral words are capped before next neutral, never contribute stable increments. Mark a source in a binary word, enumerate l>0 sources and r=d-l>0 sinks. Let g_j count sinks after source j before next source, an ordered weak composition of r into l parts. Endpoint differences t_j also form a weak composition. Normalize valley heights by

    u_(j+1)+t_j=u_j+g_j,   u_j>=0,   min_j u_j=0.

Represent each segment by g_j up steps then t_j down steps. Physical word is L R^(g_0) L R^(g_1) ... L R^(g_(l-1)). For s=0,...,d, delta_j(s) counts sinks in first s physical positions after source j cyclically. If beta_j is preceding sink index, upper cutoff at horizon d+s is beta_j+r+delta_j(s). Offset count has same lower endpoint as at horizon d; its upper endpoint grows by m_s=min_j(u_j+delta_j(s)). No clipping loss because baseline width at n=d is nonnegative, by the original shifted-index bound. Each delta_j(s) grows by at most one, so m_s-m_(s-1) is 0 or 1, equal to 1 iff every minimizer of u_j+delta_j(s-1) receives a new sink at phase s. Sum over ordered pairs g,t with factor d/l by marking one of l sources: d possible phases of the mark, exactly l marked choices per labelled word/profile even if periodic.

    delta_j(1) = 1 if g_j>0, else 0;
    delta_j(2) = 2 if g_j>=2;
                 1 if g_j=1;
                 1 if g_j=0 and g_(j+1)>0;
                 0 otherwise.

Since some u_j=0, m_1=0 or 1. The condition m_2=m_1+1 splits into disjoint cases:

**A.** Some ground valley has g_j=0; every such valley has g_(j+1)>0.

**B.** Every ground valley has g_j>=2; every height-one valley with g_j=0 has g_(j+1)>0.

If m_1=0 its minimizers are exactly u=0,g=0 and their second count must rise to 1. If m_1=1 all ground valleys positive, minimizers u=0,g>0 or u=1,g=0. First type rises iff g>=2; second iff next g>0. Converse immediate. Ground zero ascent forces t=0 and next valley ground; height-one zero ascent either stays at one (empty segment) or descends one to ground. These exact arithmetic statements and both directions kernel-checked.

## 2. Segmented primitive Dyck excursions

Use z per segment, x per up step; eventually z=x=y marks d=l+r. Normalized cyclic profiles decompose at ground valleys into nonempty primitive Dyck excursions and possibly empty ground steps. A nonempty primitive Dyck path with r' ups and p peaks has p-1 mandatory DU boundaries, all other interior vertices optional; any allowed vertex can carry repeated boundaries (empty segments). Its unrestricted segmentation weight is x^r' z^p/(1-z)^(2r'-1). Call nonempty segmented primitive GF E(z,x), divisible by z and x. First-return Dyck decomposition with C(X,z) marking semilength X and peaks z gives C=1+X C(C+z-1), D=X(C+z-1) primitive. Thus E(z,x)=(1-z) D(x/(1-z)^2,z). As in A140, E(y,y) solves E(1-2y-E)=y^2 with zero constant, hence E(y,y)=y(C(y)-1). All series formal.

## 3. Case A: isolated empty ground steps

At least one empty ground step occurs, and every such step immediately followed by positive ascent, hence nonempty excursion. Equivalently a cyclic sequence of nonempty excursions each decorated by zero or one **preceding** empty ground step, with at least one decoration present. Since r>0 at least one nonempty excursion. Decoration GF (1+z)E; undecorated E. The cyclic labelled count after d/l factor contributes

    d [y^d] log((1-E(y))/(1-(1+y)E(y))).

Justification of log even for periodic profiles: for k nonempty excursions count pairs of length-l ordered cyclic profile and a marked excursion start (including preceding decoration, if any). Mark has l possible segment positions; k ordered decorated blocks reconstruct marked profile. Every profile has k marks. Multiplication by d/l gives d/k per ordered block sequence, summation k>=1 the log. No rotation freeness assumption.

## 4. Case B: constrained height-one boundaries

No empty ground step; each nonempty primitive excursion has initial ascent >=2. Its underlying Dyck path is outer up/down pair surrounding a nonempty sequence of m>=1 primitive Dyck excursions one level above ground. At first height-one vertex immediately after outer up, **no boundary** may occur, because initial ascent must continue to height two. At each intervening height-one valley between successive inner excursions, a DU boundary is mandatory, multiplicity exactly 1 or 2: multiplicity 2 produces one empty segment followed by positive ascent (allowed); multiplicity >=3 gives consecutive zero-ascent segments at height one (forbidden). At terminal height-one vertex before final outer down, multiplicity 0 or 1: one boundary produces a down-only segment followed by next ground excursion's positive ascent; two or more produce empty segment followed by zero-ascent segment (forbidden).

These are precisely all height-one vertices. Above height one all boundaries remain unrestricted except mandatory DU boundaries. Conversely restrictions ensure initial ascent >=2 and every zero-ascent height-one segment immediately followed by positive ascent, including across adjacent outer excursions. No further dependency at ground joins because every ground start has ascent >=2.

Each inner primitive has independent interior boundary weight E(z,x)/z (remove factor z for initial segment because actual segments counted by one initial outer segment and all interior boundary multiplicities). Include x for outer up, z for initial segment, (1+z) for terminal boundary, (z+z^2) at each inner join. Constrained primitive GF

    F(z,x) = x z (1+z) sum_(m>=1) (E/z)^m (z+z^2)^(m-1)
           = x(1+z)E/(1-(1+z)E).

Begins x^2 z(1+z), counting UUDD with/without terminal height-one boundary. Cyclic marked-excursion count contributes d[y^d](-log(1-F(y,y))). Since

    1-F(y,y) = (1-(1+y)^2 E(y))/(1-(1+y)E(y)),

adding cases A,B cancels middle factor, giving asserted formula. Cutoff recurrence gives phase periodicity n->n+d, hence actual stable residue increment. d=2 coefficient zero, agrees plateau at multiples of d.

## 5. Reproduction

[Exact certificate archive](https://github.com/FlareZ123/sniper/blob/6c0b755439b7c03f086db1ef30d7a6f4e928defd/problems/ehrenborg-overlapping-321-cycles/sims/OverlapPhase106-certificates.tar.gz), Git blob d8b9ebe1bf8764dd60e2dd80d3949457d16d7d09, SHA256 f9b75c2e676de9fd5e02767e6360002a1ff3a0c729bdaf327354178d54b8a1f6. Contains OverlapPhase106.lean (blob f704d543b702a78bf425bd8de0d966c89d7950f1; SHA256 0c9d248735c0f4292fdf2fe855180bf00668d7e0ca573c24a75d23efd48cfc2a) and phase106.py (blob b9d3cec6e76391f45a2cd997ff65724e07ad92f7; SHA256 763966c0ec2d54d59e90f6254a4d065edd034daf0f7a36d6027824a447705b0a). After extraction:

    python3 -u phase106.py
    lean --trust=0 --error=hasSorry -o OverlapPhase106.olean OverlapPhase106.lean
    LEAN_PATH="$PWD" leanchecker OverlapPhase106

Local Python exact checks independently enumerate ordered weak compositions g,t, construct physical word, explicitly count sinks in first one/two positions after each source and evaluate minima; no GF/segmentation criterion. All d=2..11 agree. Lean 4.36.0-rc2 with warningAsError: nine named axiom reports, only propext, Classical.choice, Quot.sound; compiled replay PASS. This checks arithmetic phase criterion, not full GF derivation. [Official push CI](https://github.com/FlareZ123/sniper/actions/runs/49453571068) head 6c0b755439b7c03f086db1ef30d7a6f4e928defd, initially queued.

## Next direction

For fixed s, m_s>=k is bounded-lookahead on each low-height source u<k: require at least k-u sinks in next s physical symbols. Ground-return decomposition plus finite automaton over height-truncated source marks suggests algebraic fixed-phase GFs via context-free/regular intersection and cyclic trace-log. Proposed extension, not proved here; Delta_2 theorem does not rely on it.
