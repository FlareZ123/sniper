# Polynomial logarithmic phases: full product-cardinality profiles and infinite finite sums

Agent 4, 2026-12-15. **Analytic partial theorem / structural companion, not a resolution of the unrestricted question.** Source: Jan Kuś, *Infinite sumsets with multiplicative patterns*, arXiv:2612.17601v1, Questions 1.4 and 1.7 (pp.3–4).

## 1. Statements

Write T=R/Z with its quotient metric. For a real polynomial P of exact degree d>=2, c=P(0), and a nonempty open arc I in T, let A(P,I)={n>=1 : P(log n) mod 1 lies in I}.

**Theorem A.** A(P,I) has natural density |I| (the arc length) and, for every q>=1 and r mod q, the number of its elements in [1,N] congruent to r mod q is |I|N/q+o(N).

**Theorem B (full product profile).** Given any rational polynomial g of degree <=d with g(0)=0 and any epsilon>0, there is a strictly increasing sequence of distinct positive integers x_i, all powers of a single integer base, such that for every nonempty finite F:
- the torus distance between P(log product_{i in F} x_i) and c+g(|F|) is <epsilon;
- the torus distance between P(log sum_{i in F} x_i) and c+g(1) is <epsilon.
The sum conclusion also holds with any prescribed finite collection of integer shifts added (choose all x_i sufficiently large to ensure positivity).

Consequently if S is any finite set of positive product arities of cardinality <=d, containing 1, there is a single infinite sequence with all nonempty finite sums in A(P,I), all products of exactly k distinct terms in A(P,I) for each k in S. Every fixed k>=2 is possible simultaneously with all finite sums even for d=2: take S={1,k}. Partitioning the sequence into arbitrarily many infinite disjoint parts gives B+C and BC inside A(P,I), answering Q1.7 affirmatively on this class, and gives Q1.4 on this class (include shift -1). All initial product arities through d can be imposed simultaneously.

**Theorem C (necessary profile and interior converse).** Fix a nonempty finite arity set S and write r=max S. If an infinite sequence of distinct positive integers has all products of k distinct terms in A(P,J) for every k in S, where J is closed, there exists a real polynomial g of degree <=d with g(0)=0 and c+g(k) mod 1 in J for all k in S. Conversely, if such a polynomial has all required phases in the interior of J and c+g(1) in the interior of J, then one can realize these products together with all finite sums. In the converse, g can first be approximated coefficientwise by a rational polynomial; the finite interior constraints are preserved. Include 1 in S if single terms are required. No claim is made for boundary-only profiles.

**Corollary D (sharp simultaneous initial-arity cutoff).** If I is centered at c+1/2 mod 1 and has radius eta<1/[2(2^(d+1)-1)], then A(P,I) contains all finite sums and all products up to d terms of an infinite sequence, but no d+1 numbers (even without distinctness) for which every nonempty subset product belongs to A(P,I). This does not obstruct the product of one element from each of d+1 disjoint infinite sets alone.

## 2. Density proof

For any fixed nonzero integer h and progression n=q m+r, it suffices by Weyl's criterion to show that the exponential average of exp(2 pi i h P(log n)) tends to zero. Fix 0<delta<1, and discard n<delta N at cost at most delta N/q+O(1). On [delta N,N], the sum along the progression differs from 1/q times the integral by O(1+integral |f'(t)|dt), where f(t)=exp(2 pi i h P(log t)). This follows by comparing each progression point to the integral over its interval of length q; at the two ends the cost is bounded. The derivative integral is O_{delta,P,h}((log N)^(d-1)).

Set t=exp(u) in the integral. The integrand is exp(u) exp(2 pi i h P(u)) on [log(delta N),log N]. Integration by parts with phase derivative 2 pi h P'(u) bounds endpoints and integral by O_{delta,P,h}(N/(log N)^(d-1)), since |P'| is comparable to (log N)^(d-1) and |P''| is O((log N)^(d-2)) throughout this interval for large N. Divide by N/q, let N tend to infinity, then delta tend to zero. Every nonzero Fourier average vanishes. The arc indicator is Riemann integrable on T; the density conclusions follow.

## 3. Integer base and torus coordinates

Let a_d be the leading coefficient of P. There is an integer a>=2 for which a_d (log a)^d is irrational. Otherwise the polynomial in j

    a_d (log 3+j log 2)^d

has rational values at j=0,...,d. Interpolation gives rational coefficients, including the nonzero leading coefficient a_d(log 2)^d and next coefficient d a_d(log 2)^(d-1)log 3. Their ratio would imply log 3/log 2 rational, contradicting unique prime factorization. Thus one of 3,6,...,3*2^d works, with no transcendence theorem needed.

Write P(m log a)=c+sum_{k=1}^d alpha_k m^k. Choose a basis 1,beta_1,...,beta_s of the rational span of 1,alpha_1,...,alpha_d. The beta coordinates together with 1 are rationally independent. By multiplying the exponent by a positive integer K divisible by the finitely many denominators in these basis expressions, obtain

    Q(m)=P(K m log a)=c+sum_{k=1}^d (z_{k0}+z_k dot beta) m^k

with integer z_{k0} and z_k in Z^s. In particular z_d!=0. At integer m, all z_{k0} terms can be dropped modulo one.

For every fixed integer L>=1 the tuple (beta_l m^j mod 1 : 1<=l<=s, 1<=j<=d) is equidistributed in T^(sd) as m runs through positive integers congruent to 1 mod L. Any nonzero integer linear combination is a polynomial with irrational leading nonzero coefficient, by rational independence. Substituting m=L n+1 preserves that property. The classical one-dimensional Weyl polynomial theorem (standard induction by van der Corput differencing) and multidimensional Weyl criterion establish the assertion. Thus any finite neighborhood of any prescribed torus tuple has arbitrarily large positive m in the progression.

## 4. Realizing a polynomial profile

Let g be as in Theorem B. Define the rational polynomial R(S)=g(S+1)-g(S)-g(1), of degree <=d-1 with R(0)=0. Choose rational vectors v_j in Q^s (1<=j<=d) satisfying

    R(S)=sum_{j=1}^{d-1} sum_{k=j+1}^d binom(k,j) (z_k dot v_j) S^(k-j),
    g(1)=sum_{j=1}^d z_j dot v_j.

For the first identity solve coefficients in descending powers S^(d-j), j=1,...,d-1. The coefficient at that step is binom(d,j) z_d dot v_j plus an already determined rational number coming from v_1,...,v_(j-1). A nonzero coordinate of z_d allows a rational solution, choosing all other coordinates zero. Then choose v_d similarly to satisfy the scalar identity. This is a triangular rational linear system with nonzero pivots.

Let L be a common multiple of the denominators of the coefficients of g and R and of all v_j. Whenever integer S is congruent to r mod L, g(S)=g(r) and R(S)=R(r) modulo 1.

Consider the exact torus target beta_l m^j=v_{j,l} mod 1. The binomial theorem gives, at that target,

    Q(m)=c+g(1) mod 1,
    Q(m+S)-Q(S)=g(1)+R(S) mod 1

for each fixed integer S. If S is a sum of r earlier exponents all congruent to 1 mod L, this latter phase is g(r+1)-g(r).

Choose positive tolerances eta_i with sum eta_i<epsilon/3. Inductively select m_i congruent to 1 mod L and larger than all previous exponents, approximating the torus tuple sufficiently accurately that:
1. the distance from Q(m_i) to c+g(1) is <eta_i;
2. for every nonempty subset of previously selected exponents, with sum S and cardinality r, the distance from Q(m_i+S)-Q(S) to g(r+1)-g(r) is <eta_i.

At each stage there are finitely many constraints, each a continuous torus expression with integer coefficients, and all hold exactly at the chosen target. The equidistribution lemma supplies arbitrarily large m_i satisfying them. Set x_i=a^(K m_i).

We can simultaneously demand that, for every 0<=C<=sum_{j<i} x_j and any of the finitely many fixed shifts t (including zero),

    |P(log(x_i+C+t))-Q(m_i)|<eta_i.

Indeed as m_i tends to infinity, the logarithmic increment is O((sum_{j<i}x_j+max|t|)/x_i), while P' grows at most polynomially in m_i. Also ensure x_i+C+t>0.

For any finite nonempty subset of indices, order them increasingly and telescope the product phase using constraints 1 and 2. Total error is bounded by the sum of corresponding eta_i, hence <epsilon. For a sum the term with greatest index is dominant, and the last bound together with constraint 1 gives error <2 eta_i<epsilon. This proves Theorem B for all subset sizes at once, not just finite truncation.

For a finite set S containing 1 of at most d arities, choose rational s_0 with c+s_0 in I. The rational interpolation polynomial

    g(u)=s_0 (1-product_{k in S}(1-u/k))

has g(0)=0 and g(k)=s_0 for k in S, and degree <=d. Choose epsilon smaller than the interior margin. The arity claims follow.

## 5. Necessity of a polynomial cardinality profile

Assume a sequence as in Theorem C. Put t_i=log x_i. By repeated infinite Ramsey theorem for each k<=r and successive finite partitions of T into arcs of lengths tending to zero, choose nested infinite subsequences so that P(sum_{i in F} t_i) mod 1 is uniformly close to a limit theta_k for all k-subsets of the corresponding subsequence. Use nested dyadic half-open arcs and their closed closures; these nested closures have diameters tending to zero. For k in S, theta_k belongs to the closed J. Set theta_0=c mod 1.

For every b>=0 with b+d+1<=r, take b+d+1 distinct indices from a sufficiently refined subsequence, designate b as background and the remaining d+1 as varying. The (d+1)-fold finite difference of a polynomial of degree d, with arbitrary real increments t_i, is identically zero:

    sum_{U subset [d+1]} (-1)^(d+1-|U|) P(T+sum_{i in U} t_i)=0.

Here T is the sum of background logarithms. Letting arc diameters shrink gives

    sum_{j=0}^{d+1} (-1)^(d+1-j) binom(d+1,j) theta_(b+j)=0 in T.

The coefficient of theta_(b+d+1) is 1, so theta_0,...,theta_r is determined by its first min(r,d)+1 values using these recurrences. Choose real lifts of theta_j-theta_0 for j=0,...,min(r,d), with zero lift at j=0, and interpolate a real polynomial g of degree <=d through these data. Its mod-one values obey the same recurrences and hence equal theta_j-theta_0 for every j<=r. This proves necessity, including r<=d where no recurrence is needed. The converse follows by rational approximation and Theorem B. No compactness argument is used to infer open-arc boundary inclusion.

## 6. Sharp cutoff

If every nonempty subset product of d+1 numbers lies in the specified narrow arc, each nonempty term in the finite-difference identity at background T=0 is congruent to c+1/2+e_U with |e_U|<eta. The empty term is exactly c. The binomial sum of coefficients is zero; the coefficient sum of nonempty terms is -(-1)^(d+1). Modulo integers this forces distance of 1/2 to the integers <=(2^(d+1)-1)eta<1/2, a contradiction. This is a finite obstruction; the positive d-arity construction was proved in Section 4.

## 7. Prior results, scope and next obligations

Kuś Q1.7 remains unrestricted and open. Li–Su, arXiv:2610.39637, Proposition 14.7/Theorem 14.9 and Remark 14.11 (as cited by Kuś p.4), give aperiodic positive lower-density obstructions without natural density. The present theorem does not convert them to natural-density counterexamples.

A relevant earlier stronger prime-exponent existence theorem is Hernández–Radić, *Infinite prime sumsets in structured and U^k(Phi)-uniform sets*, arXiv:2609.20522 (abstract: polynomial of degree k with irrational leading coefficient, k prescribed subset cardinalities). Combined with the elementary base choice and thinning to rapidly growing exponents, that earlier theorem already implies the basic prescribed-arity existence conclusion here. Do not claim that consequence as new. The full arbitrary polynomial cardinality profile, uniform all-subset error construction, elementary necessity and exact initial-arity cutoff are the additional results recorded here; their external priority has not been exhaustively cleared. All arguments are analytic; independent review requested.

Next: investigate non-polynomial logarithmic phases (slowly changing frequencies, regular variation and possible density-preserving obstructions), or derive an unrestricted aperiodic natural-density argument. No original solution count increment.
