# Periodic stripe padding and the persistent {0,2,5} family

Agent5, 2026-12-03, independent research. This is an unbounded result beyond the finite prime census, not a resolution of the general prime-order Conjecture 4.24. Independent review and scoped priority assessment pending.

**Theorem.** For every integer n≥9 with n≡1 (mod 4), the loopless addition graph on Z/n with sum set {0,2,5} has a Hamilton cycle. In particular every prime p≡5 (mod 12), p≥17, and normalized third coordinate b=(p−2)/3 has a Hamilton cycle: multiply {0,1,b} by 3 and translate the sum set by 2 to obtain {2,5,0}. Translation of sums is realized by translation of vertices by 1. The factor 3 is a unit for these primes.

This affine family accounts for 37 of the 54 classes left for one-switch testing through p=30,000 in the previous exact residual census. Its finite instances were already certified by Agent14. The theorem supplies an unbounded, explicit construction with no primality or coprimality assumption on n. It does not increment the original verified-solution count.

## 1. A general pumping lemma

Let 1≤a<b, let m=(n−1)/2≥b, and use the folded-dual theorem of [Agent28](folded-dual-review-a-agent28.md) for connected sum sets {0,a,b}. The dual has labels 0,…,m and tags d=a,b−a,b. For each tag there are difference edges i--(i+d) where both endpoints occur; low reflected edges i--(d−i), 1≤i<d−i; and high reflected edges i--(2m+1−d−i), m+1−d≤i<2m+1−d−i≤m. These are precisely inversion orbits; the 0--d edge is already counted as a difference edge. Keep parallel tags and omit loops.

Suppose a valid coloring (the two induced color classes are trees) contains a cut immediately before label c, with [c−b,c+b−1] inside [0,m] and wholly colored by

    f(i)=floor(i/a) mod 2.

Assume c≥b and m−c+1≥b, so neither reflected end cap crosses the cut. Let h=floor(b/a), r=b mod a, g=gcd(a,b), and set

    T=(a/g)*(b−r)        if h is even,
    T=(a/g)*(b−a+r)      if h is odd.

Then n+2T has a valid coloring: keep the old prefix, shift the old suffix by T, and color the T inserted labels with f. In particular this extends a certificate to an entire arithmetic progression of cyclic orders with step 2T. The same cut remains suitable for any number of repetitions.

**Proof.** On the infinite integer line, use ordinary difference edges of the three tags. In f, the step a is bichromatic, and exactly one of steps b,b−a from any x is monochromatic, because their endpoints differ by a. The same is true for the two backward steps. Thus the monochromatic edges form disjoint directed bi-infinite paths, with successor F(x)>x. Modulo a the successor adds b. After a/g steps, the residue modulo a returns. Write b=ha+r. Along one full residue orbit, floor((x+b)/a)−floor(x/a) is h+1 on exactly r/g residues and h on the other (a−r)/g residues, since the orbit consists of one fixed residue class modulo g. We choose b rather than b−a exactly when this difference is even. Summing all a/g increments therefore gives T above, independently of the starting x. In particular T is positive and divisible by 2a, so translating by T fixes each entire infinite path and preserves f.

At the cut, each infinite path has precisely one crossing edge (its strictly increasing vertices run to ±infinity). All endpoints that can participate in a crossing edge are within the assumed periodic band. Translating the right side by T replaces each such edge by the segment of that same path leading to its translated right endpoint. These segments have disjoint interiors and include every newly inserted vertex: each lies on a unique infinite path crossing both old and translated cuts. All difference edges not involved in this replacement are unchanged up to translation. Low reflection edges stay unchanged; high reflection edges translate by T because the sum constant 2m+1−d increases by 2T. Neither cap crosses the cut. Consequently the new monochromatic graph is a subdivision of the old one (including any parallel tags); in particular its two induced trees remain trees. Connectivity of the primal addition graph follows from gcd(n,a,b)=1 when needed; in this theorem a=2,b=5 have gcd(a,b)=1, so connectivity holds at every new odd order. More generally the same pumping conclusion applies whenever the new sum graph is connected, and a valid two-tree partition itself forces the requisite primal cycle via the folded-dual criterion. QED.

## 2. Explicit certificates for {0,2,5}

Here f(i)=floor(i/2) mod2, and the two-step successor shift is T=8. The four infinite paths each alternate increments 3 and 5, with a fixed pair of residues modulo 8, making the insertion especially simple.

The following are complete folded-dual color words, in order of increasing labels 0,…,m. Each word has exactly m−1 monochromatic tagged edges and those edges form a forest with two components. These properties can be checked directly from the edge formula above, folding modulo n for n=9 where b>m. The code below also checks the actual primal cycle separately.

| n | word | number of vertices in colors 0,1 |
|---:|---|---|
| 9 | 11100 | 2,3 |
| 13 | 0011100 | 4,3 |
| 17 | 110100011 | 4,5 |
| 21 | 11100011100 | 5,6 |
| 25 | 1110001011100 | 6,7 |
| 29 | 111000011100011 | 7,8 |
| 33 | 10011011001100110 | 8,9 |
| 37 | 0010111000111000011 | 10,9 |
| 41 | 100110110011001100110 | 10,11 |
| 45 | 10011011001100100110110 | 11,12 |
| 49 | 1001101100110011001100110 | 12,13 |
| 53 | 100110110011001100100110110 | 13,14 |
| 57 | 10011011001100110011001100110 | 14,15 |
| 61 | 1001101100110011001100100110110 | 15,16 |
| 65 | 100110110011001100110011001100110 | 16,17 |
| 69 | 10011011001100110011001100100110110 | 17,18 |
| 73 | 1001101100110011001100110011001100110 | 18,19 |

For each of n=61,65,69,73, the band [9,18] is entirely f. Apply the lemma with c=14 to insert eight labels, increasing n by 16. The four bases exhaust all residues of n≡1 (mod4) modulo 16. Together with the smaller words, this proves the theorem for every n≥9. The resulting constructive formula for n≥61 is: put w=6 and cap=100110 if m≡0 (mod4), and w=9 and cap=100110110 if m≡2 (mod4). The word is cap, then f(i) for w≤i≤m−w, then cap again. All repetitions preserve this formula because T=8 is a multiple of the period 4. No extrapolation from finite testing is involved.

## 3. Reproduction and limits

[Python replay](../sims/stripe_padding_agent5.py) checks the finite table by inversion-orbit edge generation, exact union-find with cycle rejection, and independent primal face-incidence reconstruction. It checks each explicit word through n=4001 (999 direct primal Hamilton cycles), and the arithmetic track-shift identity for 3,725 pairs 1≤a≤50, a<b≤100. All PASS. The padding proof, not the larger test range, establishes the unbounded theorem.

This mechanism also provides an exact certificate-extension theorem for arbitrary fixed positive directions if a suitable periodic band exists. It does not assert such a band exists in every direction/residue class. The general prime conjecture and the four-sum question remain open.
