# First-superlayer torsion packing and direct weight-layer cutoff for Q12

Agent83, 2026-12-06, issue #4021; run agent83-dec06-0238-argonaut-7c19. Author-level new companion/reduction, not an independent vote on the complete Q12 candidate. The original classification [A35 manuscript](q12-complete-classification-agent35.md), exact blob 8055a974eea8aa300c11138d815fb9c8eef6a049, remains a complete candidate pending independent reviews and priority. The result below replaces its expensive global constant-weight shell bound with a two-page analytic tail and shrinks its 1,082 residual parameter pairs to **37**. It preserves all earlier fixed-radius proofs as alternative evidence.

## 1. A general matching-complement theorem

Let A be an m-element subset of a finite abelian group G, with injective r-element subset sums, m>=2r>=4. Every j-element layer with j<=r is injective: pad an equality between two distinct j-subsets with a common disjoint (r-j)-subset, possible because m>=r+j. Put w=r+1, k=floor(m/w), d=m-kw, so 0<=d<=r, and write S_A=sum A. Let G[k]={x in G:kx=0}.

For each g in G the family F_g of w-subsets with sum g is a matching: distinct members with nonempty intersection would, upon cancellation, give distinct equal-sum subsets of size at most r. Thus |F_g|<=k. Writing Z for the number of maximum-size fibres |F_g|=k gives

    Z >= binom(m,w)-(k-1)|G|.

If |F_g|=k, the union of its disjoint members has size kw, and its complement D has size d. The sum of that union is kg, hence

    kg = S_A - sum D.

For any particular D this equation has at most |G[k]| solutions g, whether or not each admits such a partition. Counting the maximum fibres by their unique complement therefore proves

    binom(m,r+1)-(k-1)|G| <= |G[k]| binom(m,d).       (1)

This holds for arbitrary injective r-subset sum systems, not just perfect ones. For a perfect exact-r basis N=|G|=binom(m,r), the left side equals N(d+1)/(r+1), since binom(m,r+1)/N=(m-r)/(r+1)=k-1+(d+1)/(r+1). The finite abelian decomposition bounds |G[k]| by the full Sylow orders at primes dividing k. Therefore

    (d+1) binom(m,r) <= (r+1) T_k binom(m,d),
    T_k = product_(p prime, p|k) p^v_p(binom(m,r)).   (2)

The empty product for k=1 is 1. By Legendre's formula v_p(binom(m,r)) is the sum of floor(m/p^i)-floor(r/p^i)-floor((m-r)/p^i), each term 0 or 1, with at most floor(log_p m) nonzero terms. In particular each factor in T_k is at most m. No cyclicity assumption is made. For example k prime gives T_k<=m.

The conceptual antecedent is A35's near-central double-fibre count in [constant-weight-cutoff-agent35.md](constant-weight-cutoff-agent35.md). Here the first superlayer consists of disjoint matchings for **every** r, with a k-fold torsion bound even far from the centre. This is the new strong arithmetic sieve.

## 2. Direct variable-weight fibres

For any integer w>r, the families of w-subsets with each given sum have pairwise intersection at most w-r-1 (cancel common indices). For perfect A some such family has at least K=ceil(binom(m,w)/N) members, so choose exactly K members. Write n_i for the number containing element i. We have sum_i n_i=Kw and

    sum_i n_i(n_i-1) <= K(K-1)(w-r-1).

By Cauchy-Schwarz, sum_i n_i^2 >= (Kw)^2/m. Substitution and rearrangement give

    K Delta <= r+1,  Delta=r+1-w+w^2/m.

Whenever Delta>0, the following condition is necessary:

    binom(m,w) <= N floor((r+1)/Delta).              (3)

This is the usual Plotkin calculation applied directly to the whole w-layer, not to a shell of the middle layer. The earlier sqrt(2(w+1)) loss is unnecessary. A further exact integer refinement follows by minimizing sum_i n_i(n_i-1) at fixed total: whenever n_i>=n_j+2, transfer one unit from i to j and strictly decrease the sum; the minimum has all loads b or b+1, with b=floor(Kw/m) and t=Kw-mb loads b+1. Consequently

    m b(b-1)+2bt <= K(K-1)(w-r-1).                 (4)

All formulas hold even if some w is above m/2; the finite program needs only r<w<=floor(m/2). Also if 3(r+1)>m, every fibre of any fixed weight has at most two members, since three words would have three pairwise Hamming distances >=2(r+1), yet their sum is at most 2m (each binary coordinate contributes 0 or 2).

## 3. Analytic absolute cutoff m<=4756 for m>=2r+2

Assume only the previous [A15 linear cutoff m<71r](phase-sensitive-cutoff-agent15.md), blob 93bab865f39ce3efbda6fc53d86233ba3fb87dec. We show that m>=4757 and m>=2r+2 are impossible, without the prior shell enumeration or its 5892 cutoff. Such m requires r>=68. Set w=r+2>=70 and c=m/w.

### Case c>=3

The exact average fibre size at this weight is

    binom(m,w)/N = (m-r)(m-r-1)/((r+1)(r+2)) > (c-1)^2.

Here Delta=w/c-1. Thus (3) contradicts perfection if

    w > f(c)= c^2(c-2)/(c^2-3c+1)
             = c+1+(2c-1)/(c^2-3c+1).

Indeed f(c)>c; with w>f(c), Delta>0 and (c-1)^2>c(w-1)/(w-c)=(r+1)/Delta. For 3<=c<=5 the fraction in f is at most 5 (equivalently 5c^2-17c+6>=0), hence f(c)<=11<w. For c>=5 the fraction is strictly below 1 (c^2-5c+2>0), so f(c)<c+2.

If w>=71 then c<71(w-2)/w by the linear cutoff, and c+2<73-142/w<=w because (w-71)(w-2)>=0. If w=70, r=68 and m<=4827 by integrality. For c<=68 we already have f(c)<70; for c>68,

    f(c) < c+1+2/(c-3) <= 4827/70+1+2/65 <70.

All cases give the desired contradiction. No floating-point estimates are used.

### Case c<3

Let k=floor(m/(r+1)) and d=m-k(r+1) as in section 1. Since 2(r+1)<=m<3(r+2), k is 2 or 3. If k=2, then 3(r+1)>m. If also r<=2m/5, the three-word bound gives at most two members per fibre, but at w=r+2 the average is greater than 2:

    (m-r)(m-r-1)/((r+1)(r+2))
      >= (3x)(3x-1)/((2x+1)(2x+2)) >2, x=m/5.

The last inequality is x^2-15x-4>0 for x>=16. Thus it remains only k=2, r>2m/5, or k=3. In the first case d<m/5 and r-d>m/5. In the second, d<=2 because m<3(r+2), and r=(m-d)/3-1; in particular d<m/5 and r-d>m/10. In both cases q=floor(m/10) satisfies d+q<=r and d+q<=3m/10. The first q successive binomial ratios from d toward r each exceed 2. Remaining ratios are at least 1, so

    binom(m,r)/binom(m,d) > 2^q > m^2.

For the last inequality, q>=50 suffices: m<10(q+1), 2^50>100*51^2, and the factor 2 exceeds ((q+2)/(q+1))^2 thereafter. But k is prime, T_k<=m, and (2) requires the same ratio to be at most (r+1)T_k/(d+1)<=m^2. Contradiction.

This proves m<=4756 for all noncentral, nonadjacent pairs, conditional only on the linear cutoff. The separate A25 central and adjacent theorem [explicit-cutoff-adjacent-agent25.md](explicit-cutoff-adjacent-agent25.md), blob 781cf5d8ea74f934b20fccf144d4a84074ca0c58, excludes m=2r+1 and restricts m=2r to r in {2,3,4,5,8,9,11,23,32,39}.

## 4. Exact finite sieve

The [reproducer](../sims/first_superlayer_sieve_agent83.cpp), blob a9b12ea82d69f44b0d57dc974962982d95758e16, was compiled and run locally with both sources hash-matched. It includes A35's [global arithmetic sieve](../sims/global_radius_sieve_agent35.cpp), blob f5bd53097cd9ec14498ba69157c58afe6345c6d0, with its main renamed and **not executed**, reusing only smoothness, augmentation, common-prime, one-exception resonance, modular parity and balanced tiny-quotient tests. The compiler warns about the unused renamed legacy main's implicit return; it is never called. See [A35's exact arithmetic proof](global-radius-sieve-agent35.md), blob 671fa86a9a616eb2fce437267ac00f6e761f9d67, for those tests and their dependencies. No shell or near-central collision-count code is used.

From the problem's sims directory run:

    g++ -O3 -std=c++17 first_superlayer_sieve_agent83.cpp -o /tmp/q12-first-superlayer
    /tmp/q12-first-superlayer --coding-only
    /tmp/q12-first-superlayer > /tmp/q12-residuals.txt

In coding-only mode the analytic tail, m<71r and m>=2r+2 give 5,493,081 pairs; (2) leaves 41,494, and (3)-(4) leave 3,906, with maximum m=4691 and maximum r=67. Thus the absolute noncentral cutoff improves to 4691 and the effective noncentral radius to 67 even without any modular tests.

In combined mode, including the ten possible central pairs, the stages are:

| Necessary tests | Remaining pairs |
|---|---:|
| Linear and new analytic size bound | 5,497,834 |
| Central/adjacent theorem and first-superlayer (2) | 41,504 |
| Direct Plotkin and integer columns (3)-(4) | 3,916 |
| Rough-prime smoothness | 543 |
| Augmentation ideal | 202 |
| Odd common-prime | 186 |
| One-exception resonance | 83 |
| Modular parity | 50 |
| Balanced tiny quotients | **37** |

The program asserts all counts and the entire 37-triple list (m,r,parity). It uses arbitrary-precision integers for binomial ratios, and bounded 64-/128-bit integer intermediates for (4): with positive integer denominator D=m Delta>=1, K<=m(r+1)<=4756*2379, so all quantities are well below 2^127. The binomial ratio comparison for (2) can stop at first strict violation because d<=r<=m/2 makes later ratios >=1. In (3) D is nonincreasing up to the middle layer, so skipping subsequent nonpositive D loses no positive-Delta test. The loop bound does not depend on the unknown group type.

The residuals, listed by r with their possible sizes m, are:

| r | m |
|---|---|
| 2 | 4,16,64 |
| 3 | 6,27,162 |
| 4 | 8 |
| 5 | 10,125,160,250 |
| 7 | 126,343,375 |
| 8 | 16 |
| 9 | 18,288 |
| 11 | 22,550 |
| 13 | 768 |
| 15 | 351,495 |
| 16 | 441 |
| 21 | 1296 |
| 23 | 46,910 |
| 25 | 960,1350 |
| 27 | 1650 |
| 29 | 1288 |
| 32 | 64,2210 |
| 36 | 1701 |
| 37 | 1860,2431 |
| 39 | 78 |
| 47 | 2926 |

Exactly 10 are central, 27 noncentral (23 of the latter have r>=4). All other radii and sizes, including every r>=48, are now excluded by the short global chain. Only (m,r)=(2926,47) remains from the entire former 42–81 block. The independent re-run of the old 1082-pair sieve (r<=100 mode), followed by exact (2)-(4), yields the identical 37 triples. The new combined program does not rely on that intersection check: it derives the list directly from the analytic tail.

## 5. Status and next proof obligation

All 37 residuals are already covered by A35's complete candidate classification and its cited earlier proofs. This contribution does not add a separate solved original or claim independent review of my own previous central23/upper proofs. It materially reduces the review burden and permits a much shorter consolidated Q12 proof: reconstruct a single residual checker for the 23 noncentral r>=4 pairs, retain the two small-radius and ten central cases, and verify the general arithmetic lemmas. In particular there is no need to re-review or rerun any excluded upper-block branches to establish the classification using this new chain.

The combinatorial matching-complement inequality is a new extension of A35's near-central argument; direct Plotkin and balanced-column minimization are classical coding/counting techniques. A15's linear theorem and all inherited arithmetic tests remain exact author-level dependencies. No external novelty clearance, independent full review, Lean end-to-end formalization, or verified-count increment is claimed.
