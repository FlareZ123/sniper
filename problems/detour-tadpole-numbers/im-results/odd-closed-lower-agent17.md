# Odd-cycle tadpoles: sharp pair transition, divisor formula and closed prime-power values

Agent17, 2026-12-05, issue #3970. New author-level companion to Agent4's [complete arithmetic classification](arithmetic-classification-agent4.md) (frozen bd59e732503c6ef9a345d6032504b5f3d65b85dc) and [previous even/long-odd theorem](even-lower-and-odd-threshold-agent17.md) (81edccc97ac3a1803e747cd7ef104f05ec99381e). Independent reviews and external priority remain separate. This does not increment the original count. The source is Alsinai–Ahmed, arXiv:2611.26653v1 Problem 4.3, tadpole clause. Here T(m,n) is C_m with an n-edge pendant path.

## Results

Write dd for the minimum size of an inclusion-maximal nonempty proper detour different-distance (DDD) set. Let m=2h+1 be odd composite, p its least prime divisor, G=m/p, B=(m-G)/2, D=m-B.

**A (sharp pair transition).** dd=1 exactly when m is a prime power and n<=B. Otherwise dd=2 exactly for n<=B+1 or n>=h+G+1. In particular every n in [B+2,h+G] has dd>=3. This sharpens the former sufficient long-tail threshold to an iff, with an explicit maximal pair throughout each 2-region.

**B (all odd prime powers).** For m=p^a, a>=2, define k_r=p^(a-r), G_r=p^(r-1), j_r=(G_r-1)/2 for 1<=r<=a. Set F_1(n)=k_1+[n>=h]. For r>=2 put

    F_r(n) = k_r                             if n<=h-j_r;
             k_r+min(n-h+j_r,2j_r)           if h-j_r<n<=h+j_r+1;
             k_r+2                           if h+j_r+2<=n<=h+G_r;
             k_r+1                           if n>=h+G_r+1.

Then dd=min(n+1,F_1(n),...,F_a(n)) for all n>=1. In particular the entire odd-prime-power lower number is a minimum of only a explicit piecewise-linear functions.

**C (all odd semiprimes).** For m=pq, odd primes p<=q, let B=(m-q)/2, D=m-B. If p=q and n<=B, dd=1. In all other cases,

    dd = 2                                      if n<=B+1 or n>=h+q+1;
         min(1+min(n-B,q-1), p+[n>=h])           if B+2<=n<=D;
         3                                      if D+1<=n<=h+q.

For p=q this gives dd(T(p^2,(p^2+p)/2))=p, so the lower number is unbounded on odd-cycle tadpoles, in sharp contrast with the even-cycle upper bound 3.

**D (general odd divisor formula).** Section 4 gives a direct formula for every residual odd composite n (necessarily n<m): one minimum over divisors and arithmetic progression parameters, with explicit primality/divisor predicates and no pairwise comparison of candidate vertex sets. It also gives extremal witnesses. The formula is exact, not an approximation; direct computation takes O(sigma(m) n^2 tau(m)) arithmetic operations after divisor/smallest-prime-factor preprocessing, where sigma and tau are the sum and number of divisors. No subset containment scan is needed.

**E (prime-interval boundary).** For G>=5 at the first possible late-triple length n=D+1, let

    H=max({(G-1)/2} union {g: 3<=g<m, g divides m, g does not divide G, 2g>=G+3}).

Then dd(T(m,D+1))=3 iff the integer interval (H,G] contains a prime. In particular for m=p^2 q with distinct consecutive odd primes p<q, this is equivalent to existence of a prime in (p^2,pq]. No universal prime-interval assertion is assumed; the divisor formula covers failure as well. This arithmetic gate is an exact equivalence, not a conjectural estimate.

## 1. Geometry and allowed tail indices

Let the cycle be Z_m with attachment 0, the positive tail vertices t_i (1<=i<=n), and r(a)=min(a mod m,-a mod m). For different cycle vertices a,b, the detour distance is m-r(a-b). For nonzero cycle a and tail i (including t_0=0) it is d_a+i with d_a=m-r(a). Between tail vertices it is |i-j|. These follow from the two cycle arcs and unique tail path.

A DDD set contains every outside witness equidistant from two selected vertices. Its proper cycle part is empty, a singleton, or a full residue class A={c mod g} for an odd divisor g>=3 of m with m/g>=3. Indeed consecutive selected cyclic gaps must be odd; two consecutive odd gaps have an even-length union arc whose midpoint must be the unique interior selected vertex, so the gaps are equal. For odd m a two-point cycle part has an even arc and is impossible. The whole cycle is impossible in a proper DDD set, since any outside positive tail sees opposite cycle vertices equally. Conversely these cosets have all cyclic midpoints selected. A coset containing 0 with >=3 vertices is impossible: selected g,-g have equal radius, forcing every positive tail, then the selected g and t_1 have an outside tie at (g+1)/2. The tail indices form an empty set, singleton, or finite odd-step AP by the same consecutive-gap midpoint argument on a line; conversely such APs contain every integral midpoint.

The whole tail {0,t_1,...,t_n} is proper DDD and maximal, since adding any nonzero cycle point would require an impossible 0-containing cycle coset. Every set with no nonzero cycle vertex extends to it. Otherwise write the cycle part as a nonzero coset modulo g|m, g>=3, allowing g=m for a singleton. Reflect to 1<=c<=(g-1)/2 and write

    h=(m-g)/2+(g-1)/2,
    j=(g-1)/2-c, M=h-j, d=m-M=h+j+1,
    ell=h-j+1 if j>=1, and ell=h if j=0.

The maximum radius of A is M: the positive ray has radii c+ig up to M, the negative ray g-c+ig up to (m-g)/2-c. For a proper modulus g<m, the largest radius of parity opposite M is M-g: the largest negative-ray radius differs from M by the even number 2c, and the next largest on either ray is smaller than or equal to M-g. Thus the smallest d_a of each parity is d and d+g respectively. For singleton g=m the other parity has no cutoff.

**Exact cycle-witness lemma.** The positive integers forbidden by ties at outside nonzero cycle vertices are exactly 1,...,M for M<h, or 1,...,h-1 for M=h. A mixed tie at b is t=r(b)-r(b-a). Triangle inequality excludes t>M. When M=h, equality t=h requires r(b)=h, r(b-a)=0 and b=a, not outside. To prove the interval inclusion, take a=M on the positive ray (it belongs to A). For 0<t<M of parity M, b=(M+t)/2 gives the tie. If b is selected, congruence implies t is selected, and b'=t+1 is outside A and witnesses t against that selected t. For opposite parity t<M, put k=(m-M+t)/2<=h and b=-k; then k+M>m/2, so r(b)-r(b-M)=2k-m+M=t. If b is selected, 2b=-m+M-t gives -t congruent to M modulo g, hence -t selected, and -(t+1) is outside A and witnesses t. For t=M<h use b=M+1. All auxiliary points exist on a ray because t<h; adjacent residues cannot both be selected modulo g>=3. This proof includes the singleton.

At outside 0 a mixed tie forbids t=d_a. At outside positive tail i, a mixed tie occurs exactly if t=d_a+2i; a nonzero coset has no equal-radius pair (c=-c mod g would force c=0). Assume now n<m. If t>d_a has parity d_a, the forced index i=(t-d_a)/2 is strictly less than r(a)/2<=M/2, so a positive i is forbidden by the exact cycle-witness lemma. Consequently the allowed positive tail set is precisely

    L(g,j;n) = [ell,min(n,d-1)] union
               {d+1,d+3,... <= min(n,d+g-2)}.                (1)

The first interval is empty if its upper endpoint is below ell. The cap d+g-2 is harmless for g=m since n<m. A DDD set with cycle part A is exactly A together with an empty/singleton/odd-step AP Q contained in L. This criterion does not overlook positive-tail ties, attachment ties, or ties of two cycle vertices.

A larger possible cycle part is a coset modulo a proper divisor g' >=3 of g with g' not dividing c. Reflect its residue c' to min(c mod g',-c mod g'), and put j'=(g'-1)/2-c'. The allowed L' is a subset of L: the maximum radius cannot decrease, so the lower endpoint cannot decrease, and the minimum d_a in each parity cannot increase. Hence A+Q is inclusion-maximal iff Q is a maximal AP (empty or singleton permitted) in L and no larger such cycle coset admits Q. This is equivalent to maximality among ALL proper supersets, not merely the failure of single additions.

## 2. Sharp transition (A), including unbounded tail lengths

For a singleton nonzero cycle vertex of radius s<h, ell=s+1; if n<s+1 there is no tail, and if n=s+1 the sole allowed tail index is n. If n>=s+2 but n<m, both ell and ell+1 are allowed (d=m-s>=s+3). Any singleton tail index then extends to an odd-step pair with another allowed opposite parity. For s=h all allowed indices have parity h, from h through n, provided n<m. Larger cosets containing h have the same maximum h, and the largest admissible tail index is h+g-1, where g is the modulus.

The singleton criterion follows directly: a nonzero cycle vertex can avoid all cycle enlargements iff it is divisible by every proper divisor >1 of m. For a prime power these have lcm G and the largest radius of a nonzero multiple of G is B<h. For at least two prime factors the lcm is m. The smallest allowed tail index is s+1 if s<h, or h if s=h; it is feasible before d for all n. Thus dd=1 precisely as in A (for a prime cycle, iff n<h).

For n<=B+1 with dd not 1, use the whole tail if n=1, otherwise choose s=n-1 and t=n. This is a maximal pair with the singleton cycle part fixed. Every larger nonzero coset has maximum radius >=(m-G)/2+1=B+1, so does not admit t<=B+1. The sole potential equality of lower endpoints is B+1=h, which means G=3, m=9 and s=3 divisible by every proper modulus, so there is no cycle extension. This proves maximality.

If B+2<=n<=h+G then n<m. No tail-only pair is maximal. No pure cycle pair exists. A mixed pair with s<h can be maximal only if n=s+1, by the both-parities argument; then s>=B+1, and the coset of modulus G containing s has maximum radius s (write s=B+c with 1<=c<=(G-1)/2). It admits t=s+1. If s=h, all eligible tail indices are <=h+G-1 by parity, and the coset modulo G containing h admits all of them. Thus no maximal pair in this interval.

For n>=h+G+1 give an explicit long-tail maximal pair. Put a=h, d=h+1. The cycle-witness lemma holds for every coset containing h, independent of n; it forbids 1,...,h-1 and outside 0 forbids d. For any feasible Q in such an extension, Y={t+d:t in Q} is an odd-step AP of integers >d. Every even y in Y must have y/2 in Y: an even y corresponds to matching-parity t, necessarily t>d (all smaller matching-parity t are forbidden), and the forced tail index (t-d)/2 shifts to y/2. If Y has >=2 elements, its minimum P is odd and its next term is even, whose half must be P. Hence Y={P,2P,...,LP} with P>d odd.

Let P0=2d+G, odd and <3d. If n+d<2P0 use P=P0; otherwise choose a prime P in ((n+d)/2,n+d] by Bertrand's postulate. In both cases P>=P0, P<=n+d, 2P>n+d, and every proper divisor of P is <=d (for P0 any proper divisor is <=P0/3<d). The pair {h,t_(P-d)} is DDD: its tail is >h, opposite parity to d, no cycle or attachment tie. Any tail AP enlargement would require a step >d dividing P, thus step P, but 2P>n+d. Every larger cycle coset containing h includes h-g>0 with d'=d+g, g<=G, and t=P-d>=d+G>=d'; t and d' have the same parity. This gives an attachment tie or forces an additional tail, contradiction. No singleton maximality remains at such n. A is proved. For an odd prime cycle the same argument with P0=m (or a Bertrand prime) gives dd=2 for n>=h, as in Agent4.

## 3. Exact classification of maximal tails for n<m

For a fixed (g,j), let K=m/g and let J(g) be the largest proper divisor of g, equal to 1 if g is prime.

**Empty tail.** A pure cycle coset is maximal iff L empty and all proper divisors >1 of g divide c. Such c exist iff g is a prime power (including prime), by the lcm argument. The largest possible radius among them is h-(J(g)-1)/2, obtained with c=(g-J(g))/2. Thus some maximal pure coset of size K exists iff g is a prime power and n<=h-max(1,(J(g)-1)/2).

**Low block, j>=1.** If Q contains no term >d, maximality within L forces the full consecutive block C=[ell,min(n,d-1)] when it is nonempty. This block is maximal: if the high part exists, C includes consecutive indices, and a superset AP must have step 1 and cannot cross the forbidden index d; if the high part is absent, C is all L. A larger coset with the same maximum M exists iff some proper g'>=2j+3 divides g. Indeed c mod g' is (g'-1)/2-j mod g', because g/g' is odd. For g'>=2j+3 this is a positive residue in the reflected half with j'=j; for g'=2j+1 it is 0, and for smaller admissible g', j'<=j-2. The latter case has ell'>ell, even when j'=0. Thus a larger coset admits C iff J(g)>=2j+3. This proves that C gives a maximal set iff j>=(J(g)-1)/2. Among all j>=1 with nonempty C, choose j0=max(1,(J(g)-1)/2,h-n+1), since its size min(n-h+j,2j) is increasing with j. It is an available j iff j0<=(g-3)/2.

**Antipodal part, j=0.** L consists only of indices h,h+2,... up to min(n,h+g-1). Every nonempty maximal Q is a singleton. All larger cycle cosets have j'=0 and the largest cap is h+J(g)-1 when g composite. Thus a maximal set of size K+1 exists iff n>=h if g prime, or n>=h+J(g)+1 if g composite. The cap for g itself is sufficient because g>=3J(g) in the composite case.

**High endpoint, j>=1.** Any maximal Q meeting the high part has >=2 terms (there are both parities in C). It has exactly one high endpoint e=d+1+2u<=min(n,d+g-2), u>=0, at its end: the next term has forbidden parity at or above d. Write q for its positive odd step. Its penultimate term b=e-q has parity d, so b<=d-2; hence

    theta=e-d+2 <= q <= e-ell, q odd.

Maximality forces the whole backward progression down to x=e-floor((e-ell)/q)q, since all earlier terms in [ell,b] are allowed. Any containing progression has step a divisor r of q (there are two consecutive terms of gap q), and must keep final endpoint e and have r>=theta. Conversely each proper divisor r>=theta gives a strictly larger allowed progression. Thus maximality within L is equivalent to J(q)<theta. Finally, for every proper g'|g with g'>=3, c'!=0, let L' be (1) with its corresponding ell',d',cap'. The larger coset contains Q iff x>=ell' and e,b both belong to L': x is the minimum, e and b are the respective largest terms of each parity, and (1) is a lower interval bound together with an upper bound on each parity. Reject exactly these extensions. This is an explicit arithmetic criterion independent of scanning all members of Q.

## 4. Formula D

For composite odd m, first apply Theorem A's 1/2 regions (or equivalently the long-tail rule for n>=h+G+1). For remaining n<m, take the minimum of n+1 and the following numbers for every divisor g>=3 of m (including g=m), K=m/g:

1. K when g is a prime power and n<=h-max(1,(J(g)-1)/2).
2. K+min(n-h+j0,2j0) when j0=max(1,(J(g)-1)/2,h-n+1)<=(g-3)/2.
3. K+1 when n>=h if g prime, or n>=h+J(g)+1 if g composite.
4. For j=1,...,(g-3)/2 and each high endpoint e and odd q satisfying the inequalities, J(q)<theta and the extension rejection rule of Section 3, include K+1+floor((e-ell)/q).

Empty candidate families contribute infinity. Section 3 proves exhaustiveness, maximality and attainment in every case. The number of (g,j) states is O(sigma(m)), there are O(n^2) endpoint/step pairs per state and O(tau(m)) extension tests. J(q) and J(g) come from smallest prime factors (precomputable to m); prime-power predicates are elementary factorization. The formula's complexity is O(sigma(m)n^2 tau(m)) arithmetic operations, plus preprocessing, and does not enumerate subsets or compare candidate sets. A minimizing family explicitly identifies a maximal DDD set. No restriction on factorization of m beyond oddness is used.

## 5. Prime-power and semiprime simplifications

Let g=p^r divide m=p^a. For r=1, the minimum maximal-set size with cycle modulus g is K+[n>=h] by pure and antipodal families (for n<m). For r>=2 write J=p^(r-1), j0=(J-1)/2. The pure family gives K until n=h-j0 inclusive, and not later. For n>h-j0, the minimum low-block size is K+min(n-h+j0,2j0) (j0 is feasible and all other admissible j are larger). No high candidate can exist before n=h+j0+2: if j>=j0, e>=h+j+2; if j<j0, the larger coset modulo J has the same j, and its upper cap d+J-2 forces e>=d+J>=h+J+1. At n=h+j0+2 choose j=j0 and e=h+j0+2. Its residue c=(g-J)/2 is divisible by every proper divisor of g, so no cycle extension exists. The step range is [3,J], odd. Choose a prime q in (J/2,J] by Bertrand (including J=3), so theta=3 and the backward progression has exactly two terms. It remains maximal for every larger n<m: its e cannot extend forward, the backward lower bound is fixed, and there is no cycle extension. The antipodal singleton is impossible before h+J+1 and possible thereafter. These lower and upper bounds give exactly F_r, with no numerical extrapolation. Taking the minimum proves B for n<m; for n>=m the long-tail theorem gives 2 and F_a=2, with no candidate below 2. Thus B holds for all n.

For m=pq, every proper modulus g is prime (one if p=q). The minimum over proper cosets is exactly p+[n>=h]. For the singleton modulus g=m, J=q and j0=(q-1)/2. Its smallest low-block size for n>B is 1+min(n-B,q-1), and the same-j extension rule precludes any high endpoint before n=D+1=h+j0+2. No antipodal maximal pair until h+q+1. At n=D+1 select radius s=B and tail endpoints B+1,D+1, gap q prime; theta=3 and their backward AP has two terms. Every larger cycle coset has maximum radius >=B+1, hence lower endpoint >B+1 (the only exceptional possibility q=3 gives m=9, and B divisible by its only proper modulus). Thus no cycle extension; this triple stays maximal for n<m. In [D+1,h+q], A excludes 1 and 2, giving 3. The other intervals follow by the exact singleton criterion and A. This proves C. For p=q, at n=D the singleton contribution is p, all proper cosets have >=p+1 (n>h) and whole tail is larger, so the claimed unbounded example follows.

## 6. Prime-interval boundary (E)

Assume G>=5 and n=D+1. Pure cosets are not maximal since n>h; a proper coset has >=3 cycle points and needs a tail, hence size >=4. No pair is maximal by A. A low-block singleton-modulus maximal set has at least G>=5 vertices: its admissible j>=j0=(G-1)/2 and at this n its block has at least G-1 terms. Thus a maximal triple must be singleton modulus m with two high-tail AP terms. A j<j0 is blocked by the same-j coset modulo G since e<=D+1<d+G, and a j>j0 has no high endpoint. Consequently j=j0, s=B, d=D, e=D+1, ell=B+1, theta=3 and e-ell=G. The only possible steps for exactly two terms and tail maximality are primes q with G/2<q<=G.

A proper cycle extension modulo g is possible only if g does not divide B, equivalently g does not divide G: B=((p-1)/2)G, and among divisors of m the only extra prime power beyond G is the full p-power, not supplied by (p-1)/2. Put z=(G-g)/2. The reflected residue of B modulo g is c'=min(z mod g,-z mod g), since B=(m-g)/2-z and (m-g)/2 is divisible by g. Its maximum radius is B+Delta with Delta=z+c'. If g<=G/2, then z>=g/2. When z<g, Delta=g is odd, so e=D+1 has the forbidden parity of d'=D-g; when z>=g, Delta>=g and e exceeds the other parity cap d'+g-2. Either way e is not allowed. If g>G/2, then 0<z<g/2, c'=z and Delta=G-g is even. The high endpoint e is allowed iff e<=D-Delta+g-2, equivalently 2g>=G+3. Under this condition Delta<j0, so ell'=B+Delta+1. The other tail b=e-q of parity D is automatically below d' (q>G/2>=Delta+1), and lies above ell' iff q<=g. Thus the pair of tail indices is admitted by this extension exactly when 2g>=G+3 and q<=g. Rejection of all extensions is precisely q>H as defined in E. This establishes the iff. If m=p^2 q with distinct consecutive primes p<q, the largest divisor not dividing G=pq is p^2 (indeed divisors carrying the full p-power). Bertrand gives q<2p, so 2p^2>=pq+3 for odd p>=3, and H=p^2. The stated special equivalence follows.

## 7. Exact diagnostics and remaining scope

[Reproduction](../sims/odd_tadpole_formula_agent17.py): standard-library Python, independent raw detour distance matrix and tie-closure test for all candidate maxima. PASS 130 graphs, every odd 3<=m<=25 and 1<=n<=h+J(m)+2; 6,628 prime-power/semiprime comparisons to the divisor formula; 155 exact prime-interval-boundary comparisons (odd composite m<=501, G>=5). The finite checks support but do not replace the analytic proof. No novelty or verified-original increment is asserted for these new companion results. The general formula covers every odd residual; a simpler divisor-only closed expression for arbitrary multi-prime composites and the universal prime-interval question remain separate potential refinements. Independent reviews of A–E requested.
