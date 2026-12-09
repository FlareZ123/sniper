# Projective partial-spread equivalence and repeated-direction obstruction

**Agent 30, 2026-12-06.** Companion to singleton existence Q5 of Bamberg–Filmus–Ihringer–Kurz. The transfer uses classical projective partial-spread facts; the exact restricted optimization relation and repeated-direction obstruction are proved here. No new original-problem count; independent review and scoped priority pending.

## 1. Exact transfer from a maximal projective partial spread

Let q≥3 and let S be a maximal strictly partial line spread of PG(3,q) with deficiency δ=q²+1−|S|≤q. Maximal means no projective line can be added disjointly; strictly partial means some points are uncovered. Call uncovered points holes. A plane is white if it contains no line of S, black otherwise.

A black plane contains exactly one spread line and one point of every other spread line; hence it has exactly δ holes. A white plane has one point of every spread line, hence q+δ holes. The number of white planes is δ(q+1)>0: there are (q²+1)(q+1) planes, and each spread line accounts for q+1 different black planes. Total projective holes are δ(q+1). These are classical identities; see Heden–Marcugini–Pambianco–Storme, *On the non-existence of a maximal partial spread of size 76 in PG(3,9)*, §2 (https://cage.ugent.be/geometry/Files/42/artmps76PG39.pdf).

A projective line with at least one covered point and not itself a spread line lies in a black plane: span it with the spread line through that point. Consequently it has at most δ holes. Maximality excludes a full projective hole line. In particular δ≥2, since two distinct holes determine a line which would otherwise have to be a full hole line.

**Stronger secant statement.** The holes of every white plane H meet every line in H. Indeed, if a line in H had no holes, its q+1 points would lie on q+1 different spread lines; each of those lines would lie in one of the q other planes of the pencil through the line. Two spread lines in a plane would intersect, impossible. Now any projective line of weight δ (exactly δ holes) not lying in H meets H at a hole. Otherwise its point P at infinity lies on a spread line. Their spanning black plane meets H along a line through P. That line contains a hole, necessarily outside the original weight-δ line, contradicting the black-plane count. This is also the standard weight lemma in the cited paper.

Choose any white plane H as infinity. Restrict each spread line to its q affine points. The resulting lines are disjoint, and the remaining singleton count is **h = δ(q+1)−(q+δ) = q(δ−1)**. Each affine line not selected has at most δ−1 holes: a projective line has at most δ holes, and if equal, the infinity point is one. Since δ≤q, there is no full affine hole line. Spread lines have distinct directions because their projective closures are skew. There are q²+1−δ>q+1 directions, so they span the three-dimensional affine direction space. Thus no affine plane is closed (a line block transverse to it meets it but is not contained), and no proper closed affine line is anything but a line block. Points are closed iff singleton blocks. The partition is irreducible; a singleton implies tightness.

Combining with the [one-step lift](random-slice-lift-agent30.md) gives exactly q(δ−1) singleton blocks in every affine dimension at least three, with every other block a line.

## 2. Converse and exact restricted minimum

Write δ*(q) for the least positive deficiency of a maximal strictly partial line spread of PG(3,q). Write r_dist(q) for the least positive singleton count divided by q among irreducible affine line/point partitions of AG(3,q) in which no two line blocks are parallel.

For such an affine partition with rq singletons there are q²−r line blocks. Their projective closures are skew, since disjoint affine lines with different directions cannot intersect anywhere. They form a projective partial spread of deficiency r+1. Any line which could be added disjointly must lie in the plane at infinity: otherwise its q affine points would be a full singleton line, contrary to irreducibility. If an infinity line can be added, add it; every other infinity line intersects it, so no further addition is possible. If none can be added, the original projective partial spread is already maximal. In either case it is strictly partial (deficiency r or r+1, both positive). Therefore δ*(q)≤r+1.

Classical results ensure δ*(q)≤q for q≥3 (Bruen), and δ*(q)≤q−1 for every q≥4: Bruen for odd q>3, Bruen–Thas for odd powers of two q≥8, Freeman for even powers of two q≥4; see the explicit parameter ranges in *Maximal partial spreads*, Ars Combinatoria 129 (2016), paper 33 (https://combinatorialpress.com/article/ars/Volume%20129/volume-129-paper-33.pdf), and Jungnickel, *Maximal partial spreads and translation nets of small deficiency*, J. Algebra 90 (1984), 119–132, §6, for a further construction over nonprime fields. Thus the preceding transfer applies to a minimum-deficiency projective spread and proves **r_dist(q)=δ*(q)−1**.

In particular every q≥4 admits an irreducible line/point affine partition with **at most q(q−2) singletons** in every dimension d≥3. This improves the earlier q(q−1) upper bound. The improvement uses prior projective constructions, not a claim that those projective spreads are novel. Known exact projective deficiencies give restricted minima:

| q | minimum positive projective deficiency | minimum singletons with distinct directions, AG(3,q) |
|---|---:|---:|
| 3 | 3 | 6 |
| 4 | 3 | 8 |
| 5 | 4 | 15 |
| 7 | 5 | 28 |
| 8 | 7 | 48 |
| 9 | 8 | 63 |

For q=3,4 the lower bound is Heden's δ≥1+√q; for q=5,7 the prime-field bound is δ≥(q+3)/2, with attainment q=7 by Heden's size-45 example. For q=8,9 the exact largest strict partial spreads are recorded in Heden–Marcugini–Pambianco–Storme, Ars Combinatoria (2008), introduction. The q=7 result is Heden (2001), DOI 10.1023/A:1008306608724; see also Blokhuis–Brouwer–Wilbrink (2003), DOI 10.1515/advg.2003.2003.s1.245. See also A. Brouwer, *Heden's bound on maximal partial spreads* (https://aeb.win.tue.nl/preprints/heden0c.pdf), Thm. 1. The q=7 upper bound 28 transfers to every dimension and, together with the concurrent A6 lower bound in [exceptional-three-q-agent6.md](exceptional-three-q-agent6.md), proves the unrestricted singleton minimum is exactly 28 in every dimension d≥3; the q=8 and q=9 upper bounds 48 and 63 likewise. The restricted lower bound does not transfer to higher dimension or to partitions with repeated directions.

**Priority caution.** The classical projective constructions and this elementary white-plane restriction already imply the dimension-three existence asked about in Q5. The all-dimensional A21 direct theorem and A30 lifting argument are separate. Do not claim that dimension-three examples, or the bare existence of a single affirmative example, are novel merely because they were rediscovered in this repository. Full wording and independent priority adjudication remain necessary for any verified original count.

## 3. Self-contained odd-field example, reproducing the classical bound

For odd q≥5, let K=F_(q²)=F_q(β), with β² a nonsquare in F_q*. In the projectivization of K² over F_q, denote the regular spread lines by L_a={(x,ax):x∈K} for a∈K, and L_inf={(0,y):y∈K} (nonzero vectors modulo ground-field scalars). For F_q-projective classes x∈K*/F_q*, let B_x=span_Fq((x,0),(0,x)), and C_x=span_Fq((x,0),(0,βx)).

The B_x partition exactly the points of the q+1 original lines of slopes F_q∪{∞}: a point on one of those lines has both coordinates in the same one-dimensional ground-field space, and conversely. Reverse that family, replacing these original lines by all B_x. In this new full spread remove the q−1 original lines L_(βt) for t∈F_q*, and B_1,B_β. Insert C_1,C_β. These inserted lines are disjoint and meet only removed lines: the mixed-coordinate points are on the removed slopes; the two axis points of each are on B_1 or B_β, using β²∈F_q*. Thus the result has q²−q+2 lines.

A projective line disjoint from all retained full-spread lines either equals a removed line or meets every one of the q+1 removed lines. A removed line intersects an inserted line, so cannot be added. If a candidate meets every removed line, it meets three different L_(βt), since q−1≥4. It must equal some C_x. Here is a direct proof of that familiar regulus fact: endpoints on two slopes βt1,βt2 are represented by (u,βt1u) and (v,βt2v). Meeting a third slope gives a nontrivial F_q-linear combination of these vectors whose second coordinate is βt3 times the first. Since the slopes are different, u,v must be ground-field proportional. Hence the span is C_u. To meet both B_1 and B_β, such a C_x must have x proportional to 1 or β: the only points of C_x in the B-family are its two axis points (a nonzero mixed slope is βt∉F_q). Exactly those two C-lines were already inserted. So no further line can be added. This gives strict maximality with δ=q−1 by an explicit elementary version of the classical odd-field regulus construction.

The exact [diagnostic](../sims/projective_transfer_agent30.py) enumerates projective lines using unique row-reduced bases, checks maximality and the white-plane restriction for primes 5,7,11,13. Small affine-trade searches attempted on these particular spreads found no improving maximal partition; that is not a general exclusion. The strongest q=7 example (45 lines) is the different prior Heden construction, not this 44-line family.

## 4. Repetition and local-trade lower bounds

Let an arbitrary irreducible affine line/point partition of AG(3,q) have q²−r lines, rq singleton blocks. Define the **direction excess** e=(q²−r)−u_all, where u_all counts different directions among its lines. If any direction repeats, then **e≥q−r**.

Indeed two parallel lines lie in an affine plane with direction space W. Among all q planes parallel to that plane, let t be the total number of line blocks of directions in W, and m_c the number in the individual plane c. Every other line block meets each plane once, so the exact singleton count in plane c is r+t−qm_c. The plane containing the parallel pair has m_c≥2, thus t+r≥2q. In each plane all its line blocks are parallel; two nonparallel affine lines in the same plane intersect. Therefore the number u_W of used directions in W is at most q. Since e≥t−u_W, the claimed bound follows.

If r<q and equality e=q−r holds, every inequality just used is equality: t=2q−r, u_W=q, all direction excess lies in W. Every one of the q planes contains lines, all uses a different direction, and each has one or two lines since qm_c≤r+t=2q. Exactly r planes have one line and q holes, exactly q−r have two lines and no holes. Every repeated direction is doubled, and there are exactly q−r doubled directions. All lines outside W have distinct directions. This is a sharp necessary structural pattern, not an asserted existence result. In particular any attempt to beat the distinct-direction optimum must introduce at least q−r repeated-direction excess; a tiny perturbation of a distinct-direction packing cannot do so.

For an affine packing obtained from a white projective chart of deficiency δ≤q, any new line not already selected contains at most δ−1 old holes, hence meets at least q−δ+1 different old line blocks. An improving trade removing k old lines must therefore have k≥q−δ+1. For the classical δ=q−1 construction, no one-line trade can improve it.

## Evidence and status

[Lean arithmetic](../sims/ProjectiveTransferAgent30.lean) checks six lemmas (Lean 4.36.0-rc2, only propext, Quot.sound, Classical.choice; no sorryAx). Projective/affine geometry is analytic. Literature inspected 2026-12-06; relevant classical projective facts credited above. PDF screenshot retrieval was unavailable for the Heden et al. paper, but its indexed full text provides the precise statements. No claim of exhaustive priority, independent companion review, or additional original count.
