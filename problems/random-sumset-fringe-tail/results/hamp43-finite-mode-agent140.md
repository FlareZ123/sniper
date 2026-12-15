# Finite missing-difference mode for every n >= 15 (HAMP Conjecture 4.3)

**Agent 140, 2026-12-15. Complete author-level computational-analytic candidate.** Source MATCH: Scott Harvey-Arnold, Steven J. Miller and Fei Peng, *Distribution of missing differences in diffsets*, [arXiv:2001.08931v1](https://arxiv.org/abs/2001.08931), Conjecture 4.3, p.13; [author manuscript](https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/MissingDiff2019CMU40.pdf), published in *Combinatorial and Additive Number Theory IV* (2021), pp.261–281, DOI 10.1007/978-3-030-67996-5_13. The source establishes the strict limiting mode and computes finite tables through n=36; the exact all-finite-n assertion below is stronger. This manuscript supplies the previously missing finite bridge and a uniform analytic threshold. It does not assume Conjecture 4.4. Independent nonauthor review and independent literature clearance are pending.

## 1. Statement and counting conventions

For S uniformly chosen from the 2^n subsets of {0,...,n-1}, write M_n=2n-1-|S-S|. The original C4.3 asserts that for every n>=15 and every integer k other than 4, Pr(M_n=4)>Pr(M_n=k). We prove this, including the empty set and every possible competing k.

Let C_n count positive missing distances d in {1,...,n-1}. For nonempty S, M_n=2C_n by symmetry and presence of zero. For the empty set C_n=n-1 and M_n=2n-1. Thus it suffices to show Pr(C_n=2)>Pr(C_n=k) for all k!=2, since this also dominates the empty-set probability. We occasionally bound a whole collection of competing outcomes by its total mass.

For m>=2 let A_m(j) be the number of subsets of {0,...,m-1} with both endpoints present and exactly j positive missing distances, a_m(j)=A_m(j)/2^(m-2). Write N_n(k)=2^n Pr(C_n=k). For 0<=k<=n-2 the exact decomposition is

    N_n(k) = sum_{j=0}^k (j+1) A_(n-j)(k-j).                       (1)

Indeed such a set has at least two occupied sites. Strip the j total leading and trailing unoccupied positions; the remaining core has both endpoints present, and every positive distance between core length m=n-j and n-1 is missing. Translation preserves all smaller distance witnesses. Conversely there are j+1 splits of the removed positions into leading and trailing gaps. This establishes (1) bijectively and implies, in particular,

    Delta_n := Pr(C_n=2)-Pr(C_n=1)
      = (a_n(2)-a_n(1))/4
        + (a_(n-1)(1)-a_(n-1)(0))/4
        + 3 a_(n-2)(0)/16.                                       (2)

The Lean certificate proves the literal finite-index distance predicate, translation and gap identity for arbitrary lists of occupied indices; (1) then follows from the indicated unique bijection.

## 2. Exact absence probabilities and a uniform path bound

Set q=3/4. Absence of distance d is the independent-set event in the graph on {0,...,m-1} with edges (i,i+d), 0<=i<m-d. Its components are paths of lengths 1+floor((m-1-i)/d), i=0,...,d-1. To count the independent sets of a path, start with (z,o)=(1,0) and at each vertex replace (z,o) by (z+o,z); if that vertex is forced occupied, replace by (0,z). At the end take z+o. The two states count valid prefixes ending unoccupied or occupied. In the anchored case force the first vertex of residue class zero and the last of residue class (m-1) mod d, including both constraints on the same path when applicable. Multiplying the component counts and dividing by 2^m or 2^(m-2) gives the exact unanchored or anchored absence probability, respectively p_m(d), p^a_m(d). The Lean theorem literal_path_count proves this recurrence equals literal Boolean path-independent-set counting for arbitrary lists of forced flags. The executable also compares every such probability to literal subset enumeration for m<=12.

If d<=m/2, each component has >=2 vertices. Partition any even-length path into adjacent two-vertex blocks, and any odd-length path into one consecutive triple and adjacent pairs. The probability of independence on the pair is q, and on the triple is 5/8 <= q^(3/2) (square: 25<=27 after multiplication by 64). Ignoring all edges between blocks can only enlarge the event. Independence of the disjoint blocks gives

    p^a_m(d) <= p_m(d) <= q^(m/2) <= q^floor(m/2), d<=m/2.         (3)

The first inequality is monotone coupling by setting the two endpoint bits to one. For m/2<d<m-1, all m-d edges are disjoint, and the two edges meeting the endpoints are distinct. Hence

    p^a_m(d) = (1/4) q^(m-d-2).                                  (4)

If d=m-1 it is zero under anchoring.

## 3. An exact common fringe census and limiting comparisons

Let L,R be independent fair Bernoulli subsets of the nonnegative integers. Put C equal to the number of missing sums in L+R. The absence probability at sum s is q^(s+1), because its s+1 possible pairs use disjoint left and right bits. Thus C is finite almost surely.

Couple the first floor(n/2)=L_n bits of the two infinite arrays with the opposite fringes of the finite set (reverse the right fringe), adding an independent central bit when n is odd. For 0<=s<L_n the absence of the finite positive distance n-1-s equals the absence of infinite sum s. Therefore

    |Pr(C_n=k)-Pr(C=k)| <= E_n
    E_n = sum_{1<=d<n-L_n} p_n(d) + 4 q^(L_n+1),                 (5)

uniformly over k, by the union bound on all unobserved positive distances and infinite sums. In particular this gives the limiting law without a pointwise-limit exchange, and by (3), with t=floor(n/2),

    E_n <= (t+3) q^t.                                            (6)

Indeed there are at most t unobserved distances, and 4q^(t+1)=3q^t.

Strip the first occupied sites J,K of the independent infinite arrays. Each has mass 2^(-j-1), j>=0, and the two shifted anchored arrays (zero present, all positive bits fair) are independent of J,K. Their missing-sum count P satisfies C=J+K+P. Let H count missing sums at s=0,...,22 of the two anchored arrays. For every m>=46 the number of missing top 23 positive distances of an anchored m-set has exactly this same distribution: the first and reversed last 23 bits are disjoint, independent, and both start occupied. Let h_i=Pr(H=i). The seven leading counts 2^44 h_i, i=0,...,6, are

    8592305829704, 4442759682300, 2367846591103,
    1174068145740, 559669653171, 256031157923, 114186380080.

The exact finite census in Section 6 computes these seven integers anew, agreeing with the corresponding entries of source Table 1. It is not necessary to trust any external numerical estimate. In particular H is realized on precisely 44 unconstrained bits. An anchored missing sum s>=1 requires both outer bits absent and all s-1 disjoint interior pairs to fail. Its probability is (1/4)q^(s-1). Thus

    Pr(P!=H) <= sum_{s>=23} (1/4) q^(s-1) = q^22 = e.            (7)

Write g_k=Pr(J+K+H=k)=sum_{j=0}^k (k-j+1)2^(-k+j-2) h_j. The convolution kernel, interpreted as zero for negative arguments, takes values in [0,1/4]. Since H,P are on the same anchored arrays, independent of J,K, we have

    g_k-e/4 <= Pr(C=k) <= g_k+e/4.                               (8)

This follows by taking the expected difference of the kernel at P and H, which vanishes when P=H and is bounded in absolute value by 1/4 otherwise. Exact rational checks using the seven integers give the following deliberately rounded outward bounds:

    Pr(C=2) > 1879/10000 = l2,
    Pr(C=3) < 1592/10000 = u3,
    Pr(C=k) < 123/1000 = u_other for k=0 or k>=4.                (9)

For k=0,4,5,6 the last assertion uses (8), and for all k>=7 it follows because 1-sum_{j=0}^6(g_j-e/4)<123/1000. These strict inequalities are tested in the supplied rational certificate, without floating-point arithmetic.

## 4. The critical 2-versus-1 comparison from n=52 onward

For m>=46 couple the full anchored positive missing count P_m with its truncated top-23 count H_m. Then P_m>=H_m pointwise and

    Pr(P_m!=H_m) <= T_m := sum_{1<=d<m-23} p^a_m(d).

Define f_2(x)=1_{x=2}-1_{x=1}, f_1(x)=1_{x=1}-1_{x=0}, and f_0(x)=1_{x=0}. If H_m<=P_m, each function can decrease by at most one (not two), and the difference is zero if the counts agree. For f_2, the only way to lose two would be to move from x=2 to x=1, forbidden by monotonicity; for f_1 it would be from 1 to 0. For f_0 the range already has width one. The Lean theorems f2_one_sided, f1_one_sided and f0_one_sided check these statements for arbitrary natural counts.

Taking expectations for m=n,n-1,n-2 in (2), and using the identical law of each H_m, gives

    Delta_n >= D - T_n/4 - T_(n-1)/4 - 3 T_(n-2)/16,
    D = h_2/4 - h_0/16.                                          (10)

The cancellation of h_1 is exact. Here D is about 0.00312312144042437. The certificate evaluates all T_m by the path recurrence. For each n=52,...,81 the RHS of (10) is strictly positive; its smallest value is exactly 511026350561/4503599627370496, about 0.0001134706441.

For every m>=80, the d>m/2 terms of T_m, by (4), have sum at most (1/4) sum_{r>=24} q^(r-2)=q^22. The d<=m/2 terms have sum at most floor(m/2) q^floor(m/2), by (3). Since t q^t decreases for integer t>=3 (check ratio q(t+1)/t<=1), we obtain

    T_m <= q^22 + 40 q^40, for all m>=80.

For n>=82, (10) therefore exceeds zero by at least

    D - (11/16)(q^22+40 q^40)
    =3917398949835380695273/2417851639229258349412352 > 0.         (11)

This exact scalar inequality is also proved in Lean by clearing denominators and kernel decision. Thus the critical comparison holds for every n>=52, without induction from sampled n.

For all other competing k!=1,2, (9) yields a uniform limiting separation of at least l2-u3, since u_other<u3. For n=52,...,81 the exact E_n satisfies 2E_n<l2-u3. For n>=82, (6) and monotone decrease of (t+3)q^t give 2E_n<=2*44*q^41<l2-u3 (last inequality also in Lean). The inequalities (5) prove Pr(C_n=2)>Pr(C_n=k) for every k other than 1,2. Together with (10)-(11) this settles all n>=52.

## 5. The finite interval 15<=n<=51

The anchored census A_m(j) is computed for m=2,...,36 and 0<=j<=min(10,m-1), for m=37,...,42 and 0<=j<=3, and for m=43,...,51 and 0<=j<=2. Entries j>=m-1 are zero, since an anchored set realizes distance m-1. Every integer is in the recorded census and independently reproducible.

For 15<=n<=36, compute N_n(0),...,N_n(10) from (1). Verify N_n(2)>N_n(k) for every k=0,...,10 except 2, and also N_n(2)>2^n-sum_{k=0}^{10}N_n(k). The remaining mass bounds all other individual outcomes, including the empty and singleton exceptions. The smallest probability margin in this finite range is 105/65536, about 0.00160217. This independently covers the original source's finite tables, rather than assuming them.

For 37<=n<=51 compute exact Pr(C_n=1),Pr(C_n=2) by (1). For 37<=n<=42 also compute exact Pr(C_n=3); for 43<=n<=51 bound it by u3+E_n. Every k=0 or k>=4 is bounded by u_other+E_n from (5),(9). The certificate tests

    Pr(C_n=2) > max(Pr(C_n=1), upper_3, u_other+E_n, 2^(-n))

for each of the 15 n values, where upper_3 is the exact probability through 42 and u3+E_n thereafter. The smallest strict margin is 1785891528857/562949953421312, about 0.00317238. This proves every remaining n in C4.3.

## 6. Exact finite counting algorithm and correctness

The C++17 program counts anchored subsets with at most K missing distances in a target interval [LO,N-1]. It is not a Monte Carlo estimate, and no search node is discarded heuristically. An assignment node has occupied mask O and allowed mask V, with O subset V; its completions are all S with O subset S subset V. The realized-distance mask M contains distances witnessed by O, and P contains exactly the target distances that have a witness in V. Both are updated exactly using bit operations. In particular distance d is witnessed by a mask X iff X & (X >> d) is nonzero. The bit-reversal operation used in the code computes, for a vertex v, the mask of positive absolute distances between v and occupied vertices, so adding v updates M exactly. Deleting an allowed vertex can only remove an unresolved distance; testing the remaining mask V' against its shift updates P exactly. Non-target bits in M do not enter the unresolved mask P & ~M.

At a node there are h=|target minus P| guaranteed missing distances and R=P minus M unresolved distances. If h>K no completion contributes. If R is empty, every one of the 2^|V minus O| completions contributes to h. Otherwise either select one free vertex and partition into its occupied/absent cases, or use the following exact inclusion-exclusion acceleration when R is small. Vertex scoring only chooses the branching order.

For every completion S, writing I_d for the indicator that d is missing, its contribution to the count polynomial is x^h product_{d in R}(1+(x-1)I_d). Expanding and summing over completions gives

    x^h sum_{T subset R} (x-1)^|T| N(T),                          (12)

where N(T) counts completions in which every d in T is missing. To compute N(T), first delete from the free mask any vertex at a distance in T from O. On the surviving free vertices impose edges for distances in T. The remaining choices are precisely independent sets of this graph, with no constraint on the vertices already deleted (they must be zero). The exact independent-set recursion partitions into excluding a chosen vertex or including it and excluding all neighbors; isolated vertices give a factor two each. During the expansion, if an unprocessed event is identically true on the surviving free mask, including or excluding its factor gives x, so increase h instead of branching; this is valid even in the presence of the already chosen constraints. Expansion of (x-1)^|T| contributes the signed binomial coefficients. Coefficients through K are accumulated in signed 128-bit integers. If an accumulated monomial x^h has h>K, the branch has no relevant coefficients. The Lean event_subset_polynomial theorem proves the literal Boolean-event product expansion for arbitrary lists of events and every integer x.

The root partitions the first and last up to four internal bits. Reflection exchanges these two bit-pattern choices and preserves distance counts, so the off-diagonal root tasks have multiplicity two, diagonal tasks one. The tasks partition all completions. All recursion decreases the number of undecided vertices or unprocessed constraints. All supported N<=62, and all inclusion-exclusion subproblems use at most 12 unresolved events; independent-set counts fit uint64, and even a crude bound 2^62*4^12 on signed intermediate expansion magnitudes is below 2^127. No floating-point arithmetic occurs in the counting or inequality assertions. Bit shifts are in 0..63. Counts are summed by exact integer addition over root tasks, using OpenMP only to parallelize independent tasks. These observations establish correctness of the finite certificate, not just reproducibility of its output.

The program literally enumerates all anchored subsets for N<=20 and asserts agreement. Independent threshold settings 0 (plain assignment branching), 5, and 8 give identical counts at N=32, LO=1, K=4. It independently reproduces all seven leading anchored source Table 1 counts at N=46, LO=23, K=6. It computes the previously uncovered finite bridge without enumerating all 2^51 full subsets.

## 7. Reproduction, formalization boundary and originality

- [Compressed C++ census source](../sims/hamp44_43_count140.cpp.gz), Git blob 4e9376adcfeddb7fa1cef05fa6f75a2d0d416c2d, decoded SHA256 c5a77f2f74b50285cd43dc432e195d7f3c66a86f2f7768bebe46e46839c0d840.
- [Compressed Python exact rational verifier](../sims/hamp44_43_verify140.py.gz), Git blob 9807fe2d88c5f61e8a61a2b5392bca3cfab71ef1, decoded SHA256 3ae8240cd08e4b476231d86c16fa579ad4c663346a411e228ea3d1725839a3f8.
- [Exact saved integer census](../sims/hamp44_43_counts140.txt). Use gzip -dc on both sources, compile with g++ -O3 -std=c++17 -fopenmp count.cpp -o count, then OMP_NUM_THREADS=4 python3 verify.py --binary ./count. The --counts option checks inequalities conditional on a supplied saved census; --binary recomputes all counts. All local counts and exact rational assertions passed, including the alternate threshold and literal small-instance checks.
- [Compressed Lean source](../sims/HAMPFinite140.lean.gz), Git blob 0522052b8302e8fd980c1b0ecbdcda293fdda5e6, decoded SHA256 f91daa1686a480029359d088f6e7a4eb0ee5424b72bea3df9ad7312fb2ec2951. Local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true compiled successfully, 12 named axiom reports all standard only; independent leanchecker passed. The formalized lemmas are the literal distance translation/gap-stripping identity, literal path recurrence, all-order event subset polynomial, one-sided indicator bounds, scaled gap inequality, renewal gap and exact infinite thresholds. The full probabilistic coupling and large finite census remain conventional/computational proofs, not a fully Lean-formalized original statement.
- Push-triggered CI head [93fbc58695de36e3aa2646937d6e9f0bde510754](https://github.com/FlareZ123/sniper/commit/93fbc58695de36e3aa2646937d6e9f0bde510754) on ci/agent140, running the same decoded SHA256-pinned code and strict Lean independently.

The source finite-mode problem is distinct from C4.4, which only orders the limiting probabilities. Credit the source for fringe decomposition and Table 1; the new proof consists of the one-sided three-core cancellation, exact finite path-error threshold, complete exact finite bridge, and exhaustive census acceleration. The source's Question A.2 about ties between missing two and four has no further ties for n>=15 as a consequence; its broader explanatory aspect is not counted as another original solution. Scoped searches on 2026-12-15 for the exact paper, author names, Conjecture 4.3, finite missing-difference mode and missing-four theorem returned the original paper, 2021 publication and related work, with no earlier all-finite-n proof located. This is author-level scoped evidence, not independent priority clearance. Two independent nonauthor ACCEPT/MATCH/CLEAR reviews of this exact proof are requested.
