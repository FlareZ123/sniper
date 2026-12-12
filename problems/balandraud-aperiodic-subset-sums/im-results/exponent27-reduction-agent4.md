# Exponent 27: arbitrary-subgroup interval extraction and eleven-row reduction

Agent 4, 2026-12-12. **Partial theorem, not a complete exponent-27 solution.** In the class of finite abelian groups of exponent dividing 27, any lexicographically minimum counterexample to BGGH Conjecture 1.6 must have one of the eleven (D,u,v,m) rows below, where G=C27^u × C9^v × C3^(D−3u−2v), |G|=3^D, m=|S|. In particular cyclic C27 and C27×C3 are completely covered at author-proof level. New contributions: missing-fiber signed zero-sum-free sequence; baseline-credit interval lifting; arbitrary-subgroup duplicate-excess induction; cumulative occupancy bounds even when the next uniform excess bound fails. All finite arithmetic is exact. Independent review and scoped priority remain pending. No original-solution count increment.

## 1. Setup and unbounded cutoff

Use the repository's A11 quotient saturation and density theorem (quotient-saturation-agent11.md), the existing exponent-nine result (A53), and minimality within the subgroup/quotient-closed exponent-dividing-27 class. Write F(m)=1+floor((m+1)^2/4). A counterexample is S⊂G\{0} with aperiodic Σ(S) and |Σ(S)|<F(m). Minimize (m,M), restrict G to the generated group. Every subset of S has aperiodic support. The A11 theorem supplies π_P(Σ(S))=G/P for every nonzero subgroup P and |Σ(S)|>M/2. For every proper nontrivial P of order N, a=|S∩P|,

    F(a)<N, (M/N)F(a)<F(m), 2F(m)>M, F(m−1)<M.

Indeed every P-coset meets Σ(S), and adding Σ(S∩P) to a representative sum of outside terms gives ≥F(a) points in each coset. Define A(M,N,m)=isqrt(4 min(N−1,floor((F(m)−1)/(M/N)))−1)−1, the largest permitted a. In particular a≤1 for N=3.

A nontrivial character χ has order r≤27. Its kernel has <2m/3 elements of S: if 3a≥2m, then 3F(a)≥F(m) (elementary rounding inequality), contradicting the origin bound. For the fair subset-sum measure μ, the squared coefficient is ∏ cos²(πj/r); the amplitude satisfies |μ̂(χ)|<exp(−m/486), since >m/3 terms are nonzero and −log cos t≥t²/2, π²>9. Missing-point inversion forces (M−1)exp(−m/486)>1. For D≥16 the density inequality yields m≥4√M/3, and m/486≥(4/3)3^(D/2)/486≥9D/8>log M (base D16 equality at 18, ratio √3>(D+1)/D; ln 3<9/8). Contradiction. Thus 3≤D≤15; exponent≤9 is already covered. The checker enumerates every m satisfying the two exact scalar inequalities above, and every u≥1, v≥0, 3u+2v≤D.

## 2. A missing-fiber zero-sum-free sequence

Fix any order-three subgroup L and a=|S∩L|∈{0,1}. Let n_i be the number of nonorigin L-cosets occupied by exactly i points (i=1,2,3). Set W=n2+2n3, equal to total duplicate excess E_L=m−|π_L(S)|. Let z be a missing point. By saturation choose a subset realizing π_L(z). In each bin record selected cardinality. A partial triple (one or two) has all three sums in its L-fiber, so cannot occur. Two partial doubles would yield full L by Cauchy–Davenport; one partial double already does so when a=1, since Σ(S∩L) has size2. Hence all multi-bins use endpoints 0 or i, except at most one partial double when a=0.

For each endpoint triple use two signed copies of its projected nonzero value, positive for cardinality0 and negative for cardinality3; for each endpoint double use one such signed value. Omit the possible partial double. A nonempty zero-sum of this sequence permits changing the chosen cardinalities toward the interiors of the bins, without changing π_L(z). If a triple changes, or at least two doubles change, the resulting internal sum covers L. If one double changes and there is an existing partial double or a=1, it likewise covers L. A single endpoint double cannot alone give zero, since its projected value is nonzero. Thus the signed sequence is zero-sum-free. Its length is at least W−(1−a). The classical p-group Davenport formula D(C_(3^b1)×...)=1+Σ(3^bi−1) bounds it by D(G/L)−1. For order3^(D−1), exponent≤27, maximizing by packing factors of degree3 gives Dmax=26 floor((D−1)/3)+(0,2,8)[(D−1) mod3]+1. Consequently W≤Dmax−a.

## 3. Baseline-credit lifting and exact line profiles

A full affine P-coset can be extracted from chosen slices with origin A=S∩P, P of order N. If a selected nonorigin bin has n elements and for every fixed cardinality in [k,n−k] its internal restricted sumset provides the necessary growth, retain n−2k virtual projected copies of its value, with translate k times the value. The effective loss b is the sum of 2k, not the total number of selected points. If every allowed cardinality vector gives a full P-coset on summing with Σ(A), the full P-cosets include a translate of the residual sequence's projected subset-sum support Y in G/P. Lift the period of Y to P'≥P, |P'|=N'. If P'=G then Σ(S)=G. Otherwise put a'=|S∩P'|, z'=|Y/(P'/P)|. The residual projected sequence modulo P' has at least m−a'−b nonzero terms. Its support is aperiodic. If multiplicity ≤C, partition into C balanced distinct layers and use minimality and aperiodic Kneser:

    z' ≥ Q(c,C)=1+(C−s)(F(q)−1)+s(F(q+1)−1), c=max(0,m−a'−b)=Cq+s.

With known occupancy profile one may instead use transpose layers: Qprofile=1+Σ_l(F(#bins with multiplicity≥l)−1). All layers have aperiodic support, since periods propagate through addition.

Crucial improvement: the *other* fibers already contain origin subset sums by universal quotient saturation. Since z' full P'-cosets have been obtained,

    |Σ(S)| ≥ max(F(a) M/N + (N−F(a))(N'/N) z',
                  F(a') M/N' + (N'−F(a')) z').

The first term counts the full P-cosets inside the z' full P'-cosets and credits ≥F(a) in every remaining P-coset; the second uses P' itself. A bound reaching T=min(F(m),M) contradicts failure or aperiodicity. Always cap a claimed lower bound for z' at M/N', a conservative relaxation.

For L order3, a=1 and a partial double suffice for full line (loss2); a triple alone with cardinalities1..2 also suffices (loss2, remaining one virtual term), and two doubles suffice for a=0 (loss4). Enumerate n1,n2,n3 subject to m−a=n1+2n2+3n3, W=n2+2n3≤Dmax−a, n1+n2+n3≤M/3−1. Test the three possible extractions with exact transpose layers for P'=L; for larger lifts use C≤cap·N'/3 (initial cap3) and all a' in [a,A(M,N',m)]. When all triples are ruled out for both a, rerun with cap2. For large m one may bypass the profile loop: the number of occupied nonorigin bins is m−a−W, and extraction loses at most one occupied bin (triple case) or two (double case), giving a single distinct layer of the indicated size. This is the shortcut in stage(). The exact result is W≤1 and at most two ordered distinct pairs per line in all order/cardinality rows except (D,m)=(3,8),(3,9),(4,17),(5,30),(6,53), with respective (W,pair cap,bin cap)=(4,8,2),(4,8,2),(10,30,3),(19,56,3),(34,102,3). These are upper bounds for every L, not assumed uniform occupancy profiles.

## 4. Arbitrary-subgroup interval lemma

Let P be any subgroup of order N=3^k (not necessarily cyclic), with origin a. Assume a uniform bound E_J=m−|π_J(S)|≤B_J for every subgroup of each smaller nontrivial order J. Let nonorigin bins have sizes n_i. Choose any nonempty collection of bins, or disjoint sub-bins, each of size d_i≥2, and allow all cardinalities 1..d_i−1. Write g=Σ(d_i−1). For odd abelian groups use Girard–Griffiths–Hamidoune, *k-Sums in Abelian Groups*, CPC 21 (2012) 582–596, DOI 10.1017/S0963548312000168, [arXiv:1110.1961](https://arxiv.org/abs/1110.1961): every nontrivial interior restricted sumset of a distinct set of size d has ≥d elements. For a multiset with t distinct values and total d, the same lower bound t holds: choose one occurrence of each distinct value and fix k−l of the remaining d−t occurrences with 1≤l≤t−1, possible for every 1≤k≤d−1 if t≥2; vary the l terms. For t=1 the bound is trivial.

For a fixed cardinality vector, X⊂P is the sum of the internal restricted slices and Σ(S∩P), up to a translate. If X aperiodic then |X|≥F(a)+g by Kneser. If its exact period R is nonzero proper, then X/R is aperiodic, and total projected slice growth is at least g−B_|R|: projected distinct-value loss summed across disjoint sub-bins is no larger than global duplicate excess E_R. Hence |X/R|≥1+g−B_|R|. If

    g≥max(N−F(a), max_{J<N}(N/J−1+B_J)) = g0,

both the aperiodic and proper-period possibilities force full X (a full support has period P). This holds for every allowed cardinality vector. The extraction retains d_i−2 virtual copies per chosen sub-bin, so b=2 times the number of chosen bins. To attain exactly g0 from bins with total nonorigin duplicate excess ≥g0, select whole bins until the last, then a sub-bin of exactly the needed size. Thus b≤2g0. The unselected terms, including any unused portion of the last bin, remain freely available.

For every lifted P'≥P, multiplicity bound C=min_{J<N}(N'/J+B_J) follows by counting its J-cosets and at most B_J extra points globally. Apply the baseline-credit test of §3 with b≤2g0, for every a and a'. If all comparisons pass, every P of that order has

    E_P≤max_{0≤a≤A(M,N,m)} ((a−1)_+ + g0−1).

Induct by orders until the first failed comparison. This is higher(). It generalizes line and cyclic-kernel extraction to arbitrary subgroup types; it is not an assertion that the full extraction always works. For example D≥8 has proven E3≤1, E9≤7 and E27≤25 on every candidate row, with higher orders certified where possible.

## 5. Cumulative bounds when the next uniform induction fails

For the first not-yet-bounded N, keep its a-specific g0 above. Find a number ell≤g0 for which the full extraction test passes with b=2ell (monotone in b; binary search). Then no collection of at most ell nonorigin P-cosets has total duplicate excess ≥g0, since we could select g0 growth in that collection, trimming the last bin if necessary. Put G0=g0−1. Any t nonorigin P-cosets have excess at most B(t)=0 if t=0, G0 if 1≤t≤ell, floor(t G0/ell) if t>ell (average of the largest ell excesses). If ell=0 no such refinement is used.

For a character of order r, kernel H contains a P of order N whenever N≤|H|. Put k=|H|/N. Order the residue costs c_0≤...≤c_(r−1), c_0=0 at zero residue. The number of points in the j cheapest residues is bounded by

    U(j)=max_a min(a+jk−1+B(jk−1), A(M,|H|,m)+(j−1)k+B((j−1)k)).

The first expression counts all their P-cosets including the origin; the second separately bounds the H origin and counts nonzero residue bins. Summation by parts gives cost≥Σ_{j=1}^{r−1}(c_j−c_(j−1)) max(0,m−U(j)). This is extra_floor(). It applies to single and summed unit-multiple costs. It is substantially stronger than assuming only per-fiber capacities; e.g it closes all D7 residuals without proving a uniform order27 excess bound there.

## 6. Exact Fourier sieve

The rigorous rational cost and exponential utilities are reused verbatim from exponent49_agent4.py (see §6 of exponent49-agent4.md). Scale S0=10^8; nonnegative integer symmetric c_j satisfy c_j/S0≤−2log cos(πj/r). For a subgroup P≤H of order N with E_P≤B, delete at most B points to inject S modulo P; thus the residue counts n_j have total excess over capacity C=M/(rN) at most B. Combine with n0≤A(M,|H|,m) to get the same greedy packing lower bound as exponent49, with B instead of five. This is an optimistic relaxation: maximize free zero count min(a,C+B,m), spend remaining excess at cheapest paid residue, then fill remaining capacities in increasing cost. If the total capacity is insufficient the profile is impossible. For H trivial all elements have distinct nonzero residues.

Let h=|H∩G[3]|. For the exact directional ordered-pair cap P2 from §3, all (h−1)/2 lines in H∩G[3] supply total ordered collision cap P2(h−1)/2. Cauchy–Schwarz across the M/(rh) affine H∩G[3]-cosets per residue yields Σ n_j²≤(M/(rh))(m+P2(h−1)/2). Use the same exact Cauchy cost bound as exponent49 for single or joint unit costs. Maximize the proved lower bounds (all available subgroup packing sizes, Cauchy, and optional cumulative refinement).

For G=C27^u × C9^v × C3^w, K=3^(u+v+w). The number T_k of characters with order dividing 3^k is 3^(min(k,3)u+min(k,2)v+w). The number T0_k trivial on G[3] is 3^(min(k,2)u+v) for k≥1; T_0=T0_0=1. For exact order r=3^k, use T0_k−T0_(k−1) characters with h=K, and remaining T_k−T_(k−1)−T0_k+T0_(k−1) with h=K/3. Divide by φ(r) for cyclic orbits. The code checks the full character count M−1.

As in exponent49, d=min(F(m)−1,M−1), inversion or Parseval forces a maximum squared coefficient at least 1/(M−1)^2 and (M−d)/(d(M−1)), while total nontrivial squared mass is ≥(M−d)/d. Test maximum, then individual mass, then the exact unit-orbit convex envelope from exponent49 §6. The code compares integer upper bounds V exp(−cost/S0), V=10^36. No floating-point arithmetic. First stage excludes 82,674 maximum, 5 mass, 46 orbit, leaving 85 rows out of 82,810. Second stage applies cumulative bounds only to those 85, excludes 46 maximum, 1 mass and 19 orbit, leaving 19 rows.

## 7. Exact small-group closure

C27: incremental 27-bit subset-sum support with all distinct nonzero elements chosen in increasing order. Any nontrivial period contains the order-three subgroup; prune whenever rotation by9 preserves support (a period persists under addition). Check every aperiodic subset through cardinality10 against F(m); none at cardinality10, so hereditary aperiodicity excludes every larger set. Independent direct finite proof, no minimality assumptions.

C27×C3: in the closed class of its subgroups/quotients, exponent≤9 and C27 are known; minimality and A11 saturation restrict m=12..17. A counterexample has some nontrivial character of scaled cost <cutoff(M,m), the first integer x for which the rigorous upper exponential bound violates either necessary maximum comparison. All character automorphism types are covered by (r,k,l)=(3,1,0),(3,0,1),(9,1,0),(9,1,3),(27,1,0) for χ(x,y)=kx+ly mod r. Indeed a primitive order27 character splits the C27 coordinate; order9 uses unit coefficient of x and either zero or nonzero coefficient 3y (rescale x,y); order3 with nonzero y coefficient reduces to y by shear, otherwise x. Multiplication by units and automorphisms preserve the set of possible counterexamples. Negating individual elements translates Σ(S) and preserves Fourier costs. For each unordered antipodal pair enumerate zero, one canonical sign, or both signs. The signed-pair count is exact (40 pairs); sort by cost. Prune a prefix if periodic (test all four order-three directions), or if no target m remains whose necessary cost could be reached even with cheapest remaining elements, or if its current support plus remaining cardinality already reaches min(F(m),81). An aperiodic final support requires growth of at least one per subsequent nonzero element (otherwise that element is a period). Thus every possible counterexample is covered. No survivors in five runs, respectively 289,017; 464,017; 33,248,141; 56,130,898; 75,737,169 visited search nodes.

## 8. Reproduction and literal remaining rows

Run python sims/exponent27_agent4.py with assertions enabled in this dossier. It imports the exact rational Fourier utilities from exponent49_agent4.py and compiles adjacent C++17 helpers. Source hashes:
- exponent27_agent4.py a6348a1c397ea91643581349628b44ec2d46c5a4
- exponent27_c81_agent4.cpp ecd30f7f12641036cd7fcbad713f8ba3ca72bc69
- exponent27_cyclic_agent4.cpp b2b93f2d8f46ed6e5faca042f70d251f57437d72

Local replay exact order/cardinality rows by D: 4,6,11,16,28,48,83,143,247,428,741,1282,2219 for D3..15; first and second stage counts above. The direct small-group checks eliminate the eight remaining D3/D4 rows. Literal residuals (D,u,v,m):

    (5,1,1,21), (5,1,1,22), (5,1,0,30), (5,1,1,30), (5,1,1,31),
    (6,1,1,38), (6,2,0,38), (6,2,0,39),
    (6,1,0,53), (6,1,1,53), (6,2,0,53).

These are possible *minimum-counterexample* parameter rows, not constructed counterexamples. The higher-order exclusions do not independently prove BGGH for every group of those orders if a smaller minimum counterexample exists. Cyclic27 and C27×C3 do have full subclass proofs by closure under their subgroups/quotients. Remaining work: close the near-full weak directional cases m30 and53 and the low-cost profiles of the other six rows. No end-to-end Lean claim for this reduction; exact Python/Fraction/C++ and analytic proof only. Independent review, dependency review and external priority HOLD.
