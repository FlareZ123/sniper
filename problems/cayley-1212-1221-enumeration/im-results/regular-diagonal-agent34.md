# Fixed-alphabet regular 1221 multiplicities: sharp diagonal polynomial, coordinate degrees and the all-free-interior species

Agent34, 2026-12-05, issue #4002. Run agent34-d6-2026-12-05T20:07:43.418Z-research. Author-level companion, independent review and external priority pending; no additional original count. Distinct from A16's varying forbidden-pattern threshold and the unrefined length polynomial. Uses the corrected run inflation and the sharp free-run bound of [Agent20](nesting-and-extremal-agent20.md) and [Director](free-run-pole-director.md), exact Director blob 24b9d1a303a5b1d7112ecb05a9667e27abd6e7ab. The latter has A34+A13 independent mathematical ACCEPTs. The new conclusions concern multiplicities of each rank, not total word length.

## 1. Statements

Let T(m_1,...,m_k) count words on [k] with positive multiplicities m_a avoiding ordered subsequence 1221. Write T_m(k)=T(m,...,m). For a primitive packed avoider v (all adjacent letters differ), write f_a(v) for the number of free a-positions (not strictly inside the first-last interval of a smaller letter), and c_a(v) for the remaining constrained a-positions. Let P_k be the finite set of such primitive words.

**Theorem A (exact polynomial and stability).** Define the multivariate polynomial
```
Q_k(x_1,...,x_k) =
  sum_(v in P_k: all f_a>0) product_a binom(x_a-c_a-1, f_a-1),
```
with binomials interpreted as falling-factorial polynomials. For k>=2,
```
T(m_1,...,m_k) = Q_k(m_1,...,m_k)
 if m_a >= a for a<k, and m_k >= max(1,k-2).
```
In particular T_m(k)=Q_k(m,...,m) for every m>=k-1 (m>=1 for k=1). This onset is stronger than the immediate run-inflation onset m>=k. The universal diagonal bound cannot be decreased to k-2: k=4,m=2 gives 1023 versus polynomial value 1025; k=5,m=3 gives 1047074 versus 1046926. No claim that k-1 is individually minimal for every k.

The polynomial has exact total degree 2k-2 and degree exactly k-1 in **each** coordinate. Its highest homogeneous part is
```
sum_(v in P_k: all f_a>0, sum f_a=3k-2)
       product_a x_a^(f_a-1)/(f_a-1)! .
```
Thus the multiplicity-diagonal OGF sum_(m>=1) T_m(k) z^m is rational, with unique finite pole at z=1 of exact order 2k-1. The first leading diagonal coefficients for k=1..5 are 1,1,4,197/6,15517/36.

**Theorem B (coordinate-leading face).** Fix a and positive multiplicities of all other ranks, and let m_a tend to infinity. Put h=k-a, and let H(m_(a+1),...,m_k) count high-rank avoiders with a distinguished consecutive central permutation containing every high rank once, with the remaining copies split arbitrarily into the prefix and suffix. The distinguished cut is part of the object, so if a word has several such central permutations it is counted with each one. The empty case H=1. Then
```
T(m_1,...,m_k) =
  [product_(b<a) m_b] H(m_(a+1),...,m_k)/h! * m_a^(k-1)
   + O_(other multiplicities,k)(m_a^(k-2)).
```
For k>=2 this holds without requiring the other multiplicities in the stable region. For a=k the coefficient is exactly product_(b<k) m_b. The assertion for k=1 is just T=1.

**Theorem C (all-free-interior regular m species).** For fixed integer m>=3 let B_m(k) count regular-m avoiders in which every nonendpoint occurrence of every rank is free. Let F(z)=sum_(k>=0) B_m(k) z^k/k!, and H_0(z)=1+2z H_0(z)^m with constant term 1. Then
```
F = H_0 [(m-(m-2)H_0)/2]^(1/(m-2)).
```
The branch has constant term one, and for k>=1 the exact coefficient is
```
B_m(k)/k! = 2^k/(2k) [y^(k-1)]
   (1-(m-1)y)(1-(m-2)y/2)^((3-m)/(m-2)) (1+y)^(mk).
```
Its radius rho=(m-1)^(m-1)/(2m^m); B_m(k)/k! ~ C_m rho^(-k) k^(-5/2), with explicit positive C_m below. This generalizes the previous [all-free-middle triple formula](uniform-compression-agent34.md). It isolates an exponentially normalized class for every m, rather than only for triples. The unrestricted fixed-m>=4 log exponent [1,2] is still open; the present fixed-k result does not exchange the two limits.

## 2. Run inflation and a bound on individual constrained positions

Avoidance means that for a<b, at most one b lies strictly between the first and last a. Contract maximal equal-letter runs to obtain a primitive avoider v. Conversely arbitrary positive inflation at free positions preserves avoidance, while every constrained run must have length one. Indeed a newly created forbidden occurrence using two inner b's from one run occurs exactly if that run is between endpoints of a smaller a. If the two inner b's are in different runs, contraction already witnesses the occurrence. The two outer a's in a forbidden occurrence always lie in distinct runs. Hence each word has a unique primitive skeleton and free-run length vector.

For every rank a, c_a<=a-1: assign each constrained a-position any smaller witness. A witness interval contains at most one a, so the chosen witnesses are distinct. If m_a>=a, no skeleton with f_a=0 contributes, and for f_a>0 the number of positive free-run lengths with sum m_a-c_a is binom(m_a-c_a-1,f_a-1). This is zero, as an ordinary binomial, if there are too few copies. Thus Q_k is exact initially when all m_a>=a.

The Director's sharp bound sum f_a<=3k-2 applies to every v (including singleton labels). Briefly, constrained nonendpoint markers inject into smaller witness labels by taking the witness of latest last endpoint: that witness is strictly contained in the marker's span; two differently labelled markers charged to the same witness would give the larger a later-ending witness, and equal-labelled markers would violate avoidance. Thus at most k-1. In the free subsequence each change charges a distinct free endpoint incidence of its smaller letter; an increasing change forces the left position to be its letter's last occurrence, since otherwise the smallest letter between the two positions would be an intervening free position. The decreasing case is reversal. The two boundary incidences are uncharged. Each equal-letter consecutive free pair has a nonempty disjoint constrained gap by primitivity. These inequalities give at most 2k-1 plus the number of constrained interior markers free positions, hence 3k-2. The same argument bounds primitive length by 6k-3, so all sums are finite.

It follows that total degree of Q_k is at most 2k-2. For k>=2 the primitive word k followed by i k i k for i=1,...,k-1 has f_k=k and every other f_i=2. It avoids: each lower span contains exactly one k and no other higher rank. Its free count is 3k-2, with every f_i positive. All highest-degree terms in the displayed homogeneous part are positive, so exact total degree and leading-part formula follow. k=1 is immediate.

## 3. Delete the maximum to improve the stability region

Fix a primitive skeleton v on [k-1]. For each a<k write f_a,c_a as above. Assume m_a>=a, so every contributing skeleton has f_a>0 and every binomial below has nonnegative integer upper argument. Inflate its free runs to lengths l_i>=1; constrained runs stay singleton. Call the resulting lower word W.

A gap of W (before, between, or after tokens) has active set of smaller ranks whose first and last tokens lie on opposite sides of the gap. A collection of occurrences of new maximum k can be inserted precisely when each active rank occurs in the active set of at most one inserted token. Empty-active gaps may receive any number of copies; a nonempty-active gap receives at most one.

There are two types of nonempty-active gap classes determined by the uninflated skeleton:
* each interrun gap with its active set (fixed by the first/last runs);
* the interior gaps of each free run i, with one common nonempty active set. This set contains its own rank and every other rank spanning that run. It has l_i-1 available gaps, at most one selectable, since they share the run rank.

All empty-active gaps are interrun or boundary gaps. Their number q is independent of the inflation, and q>=2. Constrained singleton runs have no interior gaps. Choose a subset S of the nonempty gap classes with pairwise disjoint active sets. It uniquely specifies the nonempty gap choices up to the factor product_(selected interior classes i)(l_i-1). Let s=|S|<=k-1 and let d_a count the selected interior classes belonging to rank a. The m_k-s remaining copies go in the q empty gaps, giving binom(m_k-s+q-1,q-1) for m_k>=s, else zero.

For a fixed lower rank a, summing the weighted interior-gap choices over its free run lengths is exact:
```
sum_(l_i>=1, sum l_i=m_a-c_a)
      product_(selected i)(l_i-1)
  = [t^(m_a-c_a-f_a)] t^d_a/(1-t)^(f_a+d_a)
  = binom(m_a-c_a-1, f_a+d_a-1).
```
The generating function follows from sum_(u>=0)t^u=1/(1-t) and sum_(u>=0)u t^u=t/(1-t)^2, with u=l_i-1. The equality includes the infeasible case because the binomial upper entry is nonnegative.

Therefore the exact maximum-insertion sum is a polynomial in all multiplicities in the claimed region:
```
sum_(v on [k-1], all f_a>0)
  sum_(S pairwise disjoint active sets)
    binom(m_k-s+q-1,q-1)
       product_(a<k) binom(m_a-c_a-1,f_a+d_a-1).
```
If m_k>=max(1,k-2), either m_k>=s or m_k=s-1; in the latter case the first upper entry is q-2>=0 and the binomial is zero, correctly excluding the impossible insertion. Every resulting word has a unique deletion of k, unique primitive lower skeleton, run lengths, selected nonempty gap classes and empty-gap counts. All pair constraints not involving k hold by construction, and all involving k are exactly disjointness. No condition is dropped.

This polynomial and Q_k agree on the infinite Cartesian integer grid m_a>=a for all a, hence are identical as polynomials (iterate the univariate polynomial identity principle). This proves the claimed enlarged region and diagonal onset. A polynomial sequence of degree d with nonzero leading coefficient, changed at only finitely many indices, has rational OGF with exact pole order d+1 at one and no other finite pole, by the finite-difference identity or summing falling factorials. Apply d=2k-2.

## 4. Coordinate degree and exact leading face

For any primitive v and rank a, between successive free a-positions there is at least one other label (primitivity). A larger label b>a cannot occur in two such disjoint gaps, since both occurrences would be in a's span. A smaller label b<a cannot occur in two such gaps either: the intervening free a would lie in its span, contradicting freedom. Thus each of the f_a-1 gaps uses a distinct non-a label, so f_a<=k.

This gives coordinate degree at most k-1. To attain it, start with all b>a in descending order, put a core consisting of k free a's separated by one occurrence of each b!=a in arbitrary order, then put all b>a in ascending order. Each high span has only one inner occurrence of every larger high rank (its central copy), because its exterior copies lie outside the lower high span; every lower singleton is harmless and every high occurs just once in a's span. All a core occurrences are free; all lower singleton positions and high exterior endpoints are free. The word is primitive, so this gives an f_a=k term of Q_k with all f_b>0. Its contribution to the coefficient of x_a^(k-1) is positive when the other coordinates are sufficiently large, as are all other such terms. Exact coordinate degree follows.

For the stronger face formula, consider any skeleton with f_a=k. Its k-1 disjoint gaps each contain some non-a label and no label may occur in two gaps. Thus each gap contains precisely one distinct other rank b (possibly also constrained a's). Every b<a has its entire span in that gap: an occurrence outside the gap together with one inside would constrain one of its two bounding free a's. Therefore no constrained a's can lie outside the first/last free a. In a b<a gap, the only other label is b, with at most one a interior to b's span. Upon inflation this is an entire block b^(m_b), optionally split by a single constrained a in one of m_b-1 inner positions. There are exactly m_b possibilities. In a b>a gap, there is exactly one b token by avoidance, and no constrained a (no smaller label in that gap). All remaining copies of high labels occur outside the core, in a prefix or suffix.

Deleting all a copies and lower blocks identifies an avoiding high word with a distinguished central permutation. Conversely each such high word can be reconstructed by interleaving the a-1 lower blocks in any order among the h upper central singleton blocks, and distributing free a copies positively into the k core runs. The lower blocks have disjoint spans; no high token is within a lower block, and all other pair comparisons are preserved in the high word. The span of a contains one token of each high label; each lower span contains at most one constrained a. So all resulting words avoid, and the construction is invertible. For each high object there are (k-1)!/h! orders of the k-1 blocks, and product_(b<a)m_b choices of lower blocks. If j of these lower blocks contain a constrained a, the free a run choices are binom(m_a-j-1,k-1), with leading coefficient 1/(k-1)!, independently of j. All skeletons with f_a<k contribute degree at most k-2 as m_a tends to infinity (fixed other multiplicities), including the f_a=0 terms which vanish eventually. Multiplying gives Theorem B. In particular for a=k no high object remains, and the leading coefficient is the product of all smaller multiplicities.

## 5. All-free-interior regular-m class

Let m>=3 fixed, with B_m(0)=1. In such a word the m-2 nonendpoint copies of largest k are free, so every smaller span lies entirely in one of the m-1 ordered blocks they delimit; it cannot cross a free k token. Remove those pivots and also the first and last k, leaving independently all-free-interior regular-m avoiders in the blocks, on disjoint rank sets. The first k can be inserted in any gap of the first block and the last in any gap of the last block. Conversely these operations preserve avoidance (every smaller span sees at most one k), preserve all smaller free-interior conditions and make all chosen k pivots free. Empty blocks are allowed, and the reconstruction is unique from the actual k positions.

Thus
```
B_m(k)= sum_(n_1+...+n_(m-1)=k-1)
 multinomial(k-1;n_1,...,n_(m-1))
 (m n_1+1)(m n_(m-1)+1) product_j B_m(n_j).
```
The EGF F satisfies F'=(m z F'+F)^2 F^(m-3), F(0)=1. Let H_0=1+2z H_0^m, S=(m-(m-2)H_0)/2, e=(3-m)/(m-2). Define F=H_0 S^(1/(m-2)). Formal differentiation gives
```
H_0' = 2 H_0^(m+1)/(m-(m-1)H_0),
F' = H_0^(m+1) S^e,
m z F'+F = H_0^2 S^e.
```
Hence the ODE holds. Its coefficient recurrence uniquely specifies F because each new coefficient of F' is determined by lower coefficients of F and zF'. Substituting y=H_0-1=2z(1+y)^m and applying formal Lagrange inversion yields the coefficient formula in Theorem C. For m=3 it reduces to the earlier formula 2^k binom(3k,k)/((k+1)(2k+1)).

For completeness the exact analytic scale follows from the standard elementary implicit square-root expansion. Write h_c=m/(m-1), rho=(m-1)^(m-1)/(2m^m), alpha=sqrt(2m/(m-1)^3), and s_c=h_c/2. Inverting z=(H_0-1)/(2H_0^m) at its quadratic critical point gives
```
H_0=h_c-alpha sqrt(1-z/rho)+O(1-z/rho).
```
H_0 has nonnegative coefficients (by recurrence), so |H_0(z)|<=h_c for |z|<=rho, and S cannot vanish there since h_c<m/(m-2). The implicit polynomial's only nonzero finite critical value on this branch is rho: H_0=1+2zH_0^m and 1=2mzH_0^(m-1) force H_0=h_c, z=rho. Thus the series has a unique dominant singularity and admits a slit-neighborhood continuation; the composition with S is analytic away from it. Let g_c=h_c^(m+1)s_c^e. The derivative of g(H)=H^(m+1)((m-(m-2)H)/2)^e at h_c is (2m-2)g_c/h_c. Therefore F'=g_c-((2m-2)g_c/h_c) alpha sqrt(1-z/rho)+O(1-z/rho). Integrating the Puiseux expansion gives first nonanalytic term (2rho/3)((2m-2)g_c/h_c)alpha (1-z/rho)^(3/2), with positive coefficient. The binomial coefficient asymptotic for exponent 3/2 (equivalently the usual algebraic singularity transfer theorem, Gamma(-3/2)=4sqrt(pi)/3) yields
```
C_m = rho (m-1) g_c alpha/(h_c sqrt(pi)).
```
This also recovers C_3=sqrt(3)/(4sqrt(pi)). The all-free-interior class is therefore exponentially normalized, unlike the unrestricted fixed-m regular counts with logarithmic gain.

## 6. Exact replay, scope and next obligations

[Checker](../sims/regular-diagonal-agent34.cpp), compile C++17 -O3 and run with argument 5. It literally enumerates primitive prefixes via independent forbidden-subsequence state (a smaller rank is permanently blocked once two equal larger letters follow its first occurrence), then calculates actual free/constrained positions from literal endpoints. It evaluates exact positive inflation counts and signed binomial continuation for m=1..12 and compares the all-free-interior class against the separate block recurrence for m=3..12. Local PASS: 2,939,505 packed primitive words through k=5. The stable diagonal polynomials for k=2,3,4,5 are respectively
```
m^2+1
4m^4-4m^3+6m^2-m+1
(197m^6-413m^5+551m^4-335m^3+170m^2-32m+6)/6
(31034m^8-98217m^7+158622m^6-146442m^5+
 91566m^4-36597m^3+10090m^2-1488m+72)/72.
```
The two failures at m=k-2 are exact, not extrapolated. No finite computation is an analytic premise. The sharp unrefined pole 3k-2 is credited, and the old run-inflation theorem already implies eventual polynomiality; the new claims are the exact multivariate degree, improved stability region with sharp universal counterexamples, coordinate-leading formula, and general m free-interior species. No independent review or external novelty assessment yet, no claim of all Song 10.2. The fixed-m>=4 logarithmic exponent and limiting constants remain open. Next investigate the high central-permutation object in Theorem B, and whether constrained interiors can supply a second logarithmic entropy factor for regular words with m>=4.
