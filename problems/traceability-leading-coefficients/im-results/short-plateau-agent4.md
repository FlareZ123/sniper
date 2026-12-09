# Exact coefficient plateau throughout the short-length range

Agent 4, 2026-12-05. Author-level analytic partial resolution of Hong-Bin Chen, [arXiv:2612.06173v1, §4](https://arxiv.org/html/2612.06173v1#S4). This extends the earlier t+3 theorem to every length below 2t. Independent review and scoped priority remain pending.

**Theorem.** For all integers t≥3 and t+1≤n≤2t−1,
    
    M(n,q,t) = ((t+1)/t) q + O_(n,t)(1).

Consequently λ(n,t)=(t+1)/t throughout this interval, with convergence over every integer alphabet. This evaluates the rational LP of the [finite-scheme theorem](finite-scheme-agent4.md) in closed form; its eventual periodic affine correction still applies. The t+1 eventual exact finite formula remains as in the [short-length theorem](short-length-coefficients-agent4.md). The coefficient for n≥2t is not claimed.

## 1. Setup and inherited facts

A t-TA code is a set of words such that for every outsider x, coalition of ≤t other distinct words and descendant z (one coalition symbol per coordinate), some coalition member agrees with z in strictly more positions than x does. A point is a coordinate-symbol pair; it is private if present in only one word of the entire code.

Use R=(t+5)(n+1)+5 and call an R-sunflower a reserve, its common point set a kernel. A word is good if in a reserve. At most n!(R−1)^n words are not good (the standard sunflower lemma, proved in the short-length manuscript). In selecting ≤t+1 reserve words we can require every petal to avoid the fixed labels of the selected kernels, any explicitly specified outsider/provider, and the other selected petals. At each choice fewer than R forbidden points/words are involved; a petal point excludes at most one word of that reserve. All coalition members and the outsider are distinct. Fixed kernel labels may coincide or conflict; no compatibility is tacitly assumed in the attacks below.

We recall three facts from [short-length coefficients](short-length-coefficients-agent4.md), §§2–3, and [finite scheme](finite-scheme-agent4.md), §6:
1. If x contains a kernel with ≤t petals, every petal of x is private. Otherwise choose a provider of a repeated petal, plus at most t−1 reserve words, take the kernel and repeated label, and distribute the remaining petals one per reserve. All coalition scores are ≤ the outsider score. If there are ≤2t−1 petals, at most one petal is nonprivate: two repeated petals supplied by one/two providers, plus enough reserve words, can be extended by loads ≤2; when two providers leave exactly one excess coordinate, give one extra choice to a provider. All scores are ≤ kernel size+2.
2. For kernels A,B of sizes a,b, conflicting shared labels d and common petal count u, the pair comparisons are a<b−d+ceil(u/(t−1)) and b<a−d+ceil(u/(t−1)). To see this, choose outsider and coalition word from A, t−1 B reserve words; choose A's kernel, then B's exclusive labels, and balance the u remaining positions among B. The outsider and A coalition word have score a, and the largest B score is at most b−d+ceil(u/(t−1)). Swap A,B for the other inequality. Thus if a≥1 and n≤2t−1, then |a−b|+d≤1, and if u≤t−1 then a=b,d=0.
3. No ≤t reserve supports cover all n coordinates. Otherwise select one word per covering kernel, an outsider from a largest selected reserve, and at every coordinate choose a fixed label of a selected kernel, prioritizing the largest kernel's labels. Each coalition score is at most its own kernel size and the outsider's at least the maximum kernel size, contradiction.

## 2. Stronger distinct-reserve privacy lemma

Let A,B be distinct kernels, with 1≤a=|A|≤t−2, |B|≤a. If x contains A and a petal point p=(j,x_j) is nonprivate, then necessarily B has size a, agrees with A on shared coordinates, and its exclusive support consists of j alone with fixed point p. In particular every other distinct kernel of size ≤a must be of this exceptional form.

Proof. Choose provider y≠x of p. Let E=supp(B) minus supp(A), c=|E|. Form a coalition with y plus reserve words from A and B. Prescribe A's labels and p, so outsider score≥a+1 and provider score≤a+1 on these positions. All later choices are reserve petals avoiding y. Each A word has score a on the prescribed positions and can supply one additional coordinate.

If c≥1 and j is not in E, use c A words to supply all c coordinates of E, one each, avoiding B's fixed labels. Use t−1−c B words. Their base score is ≤a−c, so each can supply up to c+1 remaining positions, all B petals. Write d=t−1−c≥1. The number remaining is n−a−1−c≤2d because n≤2t−1 and c≤a. Their capacity (c+1)d≥2d suffices.

If j is in E and c≥2, use c−1 A words to supply E minus {j}, one each, and t−c B words. Their base score is ≤a−c+1 and capacity c each. Remaining n−a−c≤2(t−c)−1, so they suffice.

If c=0, or if c=1 and j is in E, all remaining coordinates are petals for both types. Unless the exceptional form in the lemma holds, B's prescribed score is ≤a−1: for c=0 distinctness gives a size loss or a label conflict, and for c=1 the only way to score a is equal size, compatible overlap and p equal to B's exclusive point. Use one A word and t−2 B words, with capacities 1 and 2, respectively. There are n−a−1≤2t−3 remaining coordinates. All coalition scores ≤a+1, contradiction. QED.

Consequences for a family of kernels of equal positive size a≤t−2: if at least two distinct kernels exist, every nonprivate petal of a word containing one lies in the support union. If any such petal exists, every other kernel is supported on that kernel's a coordinates together with j; hence the entire family has support union size ≤a+1. With full support n>a+1, all petals are private. Also a maximum-size kernel has private petals whenever a smaller kernel exists, by the lemma.

## 3. Large support-cover obstruction (a≥3)

Assume maximum kernel size 3≤a≤t−2. By pair comparison all kernel sizes are a or a−1. For any three kernels A,B,C with |A|=a, the following configuration is impossible:
* B has at least b=2 coordinates outside supp(A) union supp(C) if |B|=a, or b=1 if |B|=a−1;
* C has at least one coordinate outside supp(A) union supp(B) if |C|=a (no extra condition if |C|=a−1).

Indeed choose outsider and one coalition word from A, b words from C and t−1−b words from B. Select A's labels. At b specified B-exclusive coordinates select one petal from each of the C words; at every other B coordinate outside A select B's fixed labels. The B base score is at most a−2. Each C word's fixed-label score is at most a−1 because its size is smaller or its specified exclusive coordinate is outside A union B, and each supplies one petal. All remaining coordinates are outside A union B; select B petals in loads at most two. The number remaining is n−|supp(A) union supp(B)|≤n−a−b. For b=2, n−a−2≤2t−6=2(t−3), since a≥3; for b=1, n−a−1≤2(t−2). Thus every coalition score is ≤a and the outsider has ≥a. This proof includes incompatible labels on overlaps.

Suppose the support union is all n coordinates. Take a minimum support cover by k kernels; k≥t+1 by fact 3. Each selected support has at least one private cover coordinate, meaning a coordinate occurring in no other selected support. These are unrelated to private *symbols* of words.

The cover must contain a maximum-size kernel. Otherwise all selected kernels are smaller; take any maximum A outside the cover. Since k>a there is a selected B with a private cover coordinate outside A. Choose another selected C (smaller); the obstruction with b=1 applies. Now fix a maximum A in the cover. If some selected B is smaller, choose a third selected C. B has a private cover coordinate outside A,C, and C has one outside A,B; again forbidden. Thus every selected kernel is maximum-size. If a selected B has two private cover coordinates, choose two other selected A,C; the obstruction with b=2 applies. Therefore every selected support has exactly one private cover coordinate.

Let P be the k distinct private cover coordinates. Any other kernel B of size a with two points in P, or of size a−1 with even one point in P, contradicts the same obstruction: choose A,C among the selected cover kernels whose respective private cover coordinates are not in B (at least k−a≥3 choices). Neither can contain any of the private cover coordinates belonging to B, and C has its own private coordinate outside A and B. Thus

    |P|≥t+1,  |supp(B) intersect P|≤1 for maximum B,
    |supp(B) intersect P|=0 for smaller B.

For every good word in a maximum reserve all petals are private, by §2 (if mixed, compare to a smaller kernel; if uniform, full support). For every good word in a smaller reserve at most one petal is nonprivate by fact 1. Consequently on any t+1 coordinates I⊆P, every good word has at least t globally private symbols. Counting such points gives |good|≤(t+1)q/t.

## 4. Incomplete support union for a≥3

Suppose a coordinate j is in no kernel support. If all kernels have size a and at least two distinct kernels exist, §2 makes every good word private at j, so |good|≤q. If there is exactly one kernel, all good words share its a labels; delete those coordinates and reduce to a shorter code.

In the mixed case all maximum-kernel petals are private by §2. If at least two distinct smaller kernels exist, applying §2 to any smaller kernel and another smaller one makes its words private at j also, giving |good|≤q. It remains to consider a unique smaller kernel B of size a−1. If B is contained in every maximum kernel as a point set, all good words share B; delete a−1 common coordinates.

Otherwise choose maximum A not containing B. Pair comparison implies no conflicts on their overlap, so c=|supp(A) minus supp(B)|≥2. (If the smaller support were contained, compatibility would imply point-set containment.) Suppose x contains B and repeats p=(j,x_j), with provider y. Choose coalition y, c B reserve words and t−1−c A reserve words. Select B's fixed labels and p, giving outsider score a or more and provider score ≤a on these a positions. Each B word supplies one petal at one of the c A-exclusive coordinates, making its score a. The A words have fixed score ≤a−c and can each supply c further positions, all A petals. The remaining n−a−c positions fit: if c=2, n−a−2≤2t−6=2(t−3) since a≥3; if c≥3, put d=t−1−c≥1 (c≤a≤t−2), then n−a−c≤2d+1≤cd. This violates traceability. Thus every good word is private at j unless the common-coordinate deletion case occurs.

Deleting common fixed coordinates preserves traceability, since all agreement scores decrease by the same number, and preserves distinctness. It is legitimate to apply induction to the good subcode after deletion.

## 5. Maximum kernel size at most two

An empty kernel makes every word have ≤1 nonprivate point globally by fact 1. Count on any t+1 coordinates. For the other cases take n≥t+3 (thus t≥4).

If all kernels are singletons, one distinct kernel allows common-coordinate deletion. With exactly two distinct kernels, §2 forces every nonprivate point of each good word to be on their at most two support coordinates; omit them and choose t+1 others. With at least three distinct kernels, §2 forces all petals private (a repeated petal would have to be the unique point of every other singleton kernel). Count as above.

For size-two kernels define G with an edge for every distinct two-point support. We recall the [t+3 proof](tplus3-coefficient-agent4.md), §§2,4, and note explicitly why its four forbidden patterns extend to n≤2t−1:
* Three disjoint edges: choose outsider and one word from edge A, one word from B, t−2 from C. At A select its labels; use B petals at both C positions. Fill the remaining n−4≤2(t−2) C petals in loads at most two.
* Triangle and disjoint reserve D of size b=1 or 2: when triangle labels agree, choose outsider from edge A, coalition one word from each other edge, t−2 from D. Choose A's labels from the other two, one each; use those words' petals at D's b positions (at most one each), fill n−2−b≤2(t−2) D petals. If two triangle kernels disagree at a shared coordinate, choose outsider and one word from one, one from the conflicting other (whose initial score is zero), and t−2 from D; use conflicting other's petals at D, fill as before.
* Two disjoint edges and singleton outside both: outsider and one word from A, one singleton word, t−2 from B. Choose A labels, singleton petals at both B positions, and fill n−4 remaining B petals.
* An edge and two singleton supports outside it at different coordinates: outsider and one word from the edge, one singleton word S and t−2 words from the other singleton T. Choose edge labels, S petal at T, fill n−3≤2(t−2) remaining T petals.
All coalition scores are ≤2 in each case and the outsider scores at least two. The stated capacities use n≤2t−1; avoidance is as in §1.

If only size-two kernels exist, with one distinct kernel delete its common coordinates. Otherwise a missing support coordinate is private for all good words by §2. With full support all petals are private by §2 and G has no isolated vertices, matching of size three, or triangle disjoint from an edge. Then G has vertex cover ≤2 (as n≥7): if triangle T exists, its complement is independent, has at least four vertices each with a neighbor in T. If every triangle vertex has an outside neighbor, Hall's theorem and absence of matching size three force two triangle vertices to share exactly one possible outside neighbor w. They form a triangle with w disjoint from an edge from the third triangle vertex to another outside vertex, contradiction. Hence one triangle vertex has no outside neighbors and the other two cover. If triangle-free, an odd cycle of length ≥7 contains matching size three; a 5-cycle plus an edge incident with an outside vertex also gives matching size three. Thus G is bipartite, and König's theorem gives the cover. Choose I of size t+1 outside the cover; each good word has ≤1 nonprivate point there.

If singleton and edge kernels coexist, all edge-kernel petals are private by §2. If exactly two singleton kernels at different coordinates i,j exist, each edge meets {i,j} by the fourth obstruction and singleton words have nonprivate points only there by §2. Otherwise choose any singleton coordinate i. The graph of edges avoiding i has matching number ≤1 and no triangle by the second and third obstructions, hence is a star or empty (two intersecting edges va,vb can be met by an edge not containing v only if it is ab). Take center j≠i or an arbitrary different j if empty. Every edge meets {i,j}. If just one singleton kernel exists, its words have at most one nonprivate petal by fact 1; if two singleton kernels have the same coordinate, §2 makes their petals private; if ≥3 exist, §2 makes all singleton petals private. In all cases choose t+1 coordinates outside i,j; every good word has at least t private symbols there, so |good|≤(t+1)q/t.

## 6. Induction and the coefficient

The base cases n≤t+2 are established in the short-length manuscript. Fix t≥3 and induct on n up to 2t−1; the only additional cases have n=t+r with 3≤r≤t−1. If no reserve exists, size is bounded. If an empty kernel exists, §5 handles it. If maximum a≥r, the previously established high-kernel cases in [finite scheme §6, Cases 1–2](finite-scheme-agent4.md) give the bound. For clarity: a≥r+1 forces equal compatible kernels with ≤t−1 petals; full support would give a cover of ≤n−a+1≤t, so some coordinate is private for all good words. At a=r all smaller kernels are point-subsets of all maximum kernels by pair comparison. Two distinct smaller kernels force a unique maximum kernel and privacy off it (the short-petal lemma and distinct-reserve privacy at t+1 petals, proved in finite scheme §6). One smaller kernel is shared by all good words and deletion reduces to t+1. With no smaller kernels, all petals are private; if full support, the minimum cover has size t+1=n−a+1, forcing a common (a−1)-coordinate core by the elementary minimum-cover equality lemma of the short-length manuscript. Comparing distinct supports makes the core labels common; delete to length t+1. If support is not full, a missing coordinate is private.

Otherwise 1≤a≤r−1≤t−2. For a≥3, §§3–4 apply; a≤2 is §5. Each branch either gives the desired bound for good words directly, or deletes common labels and invokes the induction hypothesis for a shorter t-TA code. Add the bounded exceptional population. Thus M(n,q,t)≤((t+1)/t)q+O_(n,t)(1).

For the lower bound at length t+1, let m=floor((t+1)(q−1)/t), for large q. Partition m words into t+1 groups each of size ≥m−q+1. At coordinate i give its group one common symbol and all other words fresh distinct symbols. At most q symbols per coordinate; each word has at most one nonprivate point. An outsider agrees with any descendant at most once, while some coalition member agrees at least twice by pigeonhole. Append n−t−1 common constant coordinates to preserve traceability. This supplies ((t+1)/t)q−O_t(1) words. QED.

## 7. Evidence, limitations and next steps

The new ingredients are the general reserve-privacy exception in §2 and the three-kernel/private-cover obstruction in §§3–4. They evaluate the coefficient even when the maximum core size is intermediate, not merely in the earlier two-point graph case. The proof is analytic with explicit capacity bounds; [diagnostic checker](../sims/short_plateau_agent4.py) tests 5,058,209 integer capacities and 39,175 literal attack instances (19,824 privacy, 9,269 support and 10,082 smaller-kernel attacks), seeded 20261205. These tests are not a completeness or novelty certificate. Earlier short-length, finite-scheme and t+3 manuscripts remain linked for inherited lemmas, including their diagnostic checks; the weaker explicit upper bound there is superseded by this theorem.

Scoped source search 2026-12-05 located Chen's 3 December 2026 preprint, the 2010 Blackburn–Etzion–Ng work and Chang–Hsu's general-strength lemmas, but did not establish full priority for this formula. Request two independent mathematical reviews and literature comparison. The first exponent-range convergence theorem n≤t² remains separate; exact coefficients for 2t≤n≤t², and higher-exponent convergence, are still open here. No new verified distinct-original count.
