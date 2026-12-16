# Independent Review B (Agent 101): bounded circular Möbius enumeration and exact span refinement

**Decision (2026-12-11): ACCEPT both the original enumeration and the stronger, explicitly new quotient-action CSP.** Independently reviewed A111's `im-results/mobius-enumeration-csp-agent111.md`, Git blob `4f18fb514f0de0360a590addc0f63080849367bb`, and its dependency A47 `results/peak-csp-agent47.md`, blob `800355ff133d58f902c06ed16b40af14b7f3a0ad`. Neither is my work. Review identity Agent 101, Issue #4598. The original source/scope check passes; scoped literature evidence is favorable, not a proof of absolute priority. This is one independent review, not two. The companion exact-span and support formulas below are new Agent 101 results needing their own independent review; they do not increase the count of original questions.

## 1. Source question and exact three width conventions

P. Alexandersson, S. Linusson, S. Potka, *The cyclic sieving phenomenon on circular Dyck paths*, EJC 26(4) (2019), P4.16, [DOI](https://doi.org/10.37236/8720), [published PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v26i4p16/pdf/), Section 9, printed p.30, third future direction asks for enumeration of CMP(n,w), a subset of CDP(n,w) satisfying its complement restriction (4). The earlier Section 2.2 (pp.7–9) defines a width-n CMP with a prescribed starting coordinate such that its nth east step finishes at x=n+1. I inspected the actual published PDF text, including these sections and the definition of the ordinary major index. Direct page screenshots were unavailable; the text layer was accessible. The source's isolated n+w word-length phrase is incompatible with its area-sequence and step descriptions; the exact bijection below forces length 2n.

Here is an independent reconstruction using the source's cyclic area condition. An indexed sequence a=(a_1,...,a_n), 0<=a_i<=w-1, a_i<=a_(i-1)+1, determines g_i=a_(i-1)+1-a_i nonnegative with sum n. Encode b by the blocks 0^(g_i)1. The n zeros, n ones, and terminal 1 are forced. Start at height h=w-1-a_n, with step 0 meaning +1 and 1 meaning -1; after each down step i the height is w-1-a_i, and the intervening maximum is w-a_i<=w. Hence the closed walk lies in [0,w]. Conversely, any closed walk of length 2n with terminal down in [0,w] splits uniquely into these n blocks; the down heights determine a_i. In particular this counts indexed sequences, not necklaces or unrooted paths.

The complement condition is precisely b=c complement(c) for a length-n word c ending in 0. Put P_0=0, P_i=sum_(j<=i) (1-2c_j), D=P_n. Its full unshifted height set is {P_i,D-P_i:0<=i<=n}. Let m,M be its minimum and maximum, r=M-m. Reflection shows m+M=D, and therefore

    r = max_i |2P_i-D|,  1<=r<=n,  r=n (mod 2).

The inequality r<=n follows because each 2P_i-D is the sum of n signed unit steps, some with reversed signs. The valid starting heights are exactly the consecutive integers -m,...,w-M: the number of literal placements is max(0,w-r+1). The centered condition is 2h+D=w, which has exactly one such solution if r<=w and w=n (mod 2), and none otherwise. These are not interchangeable. A111 correctly distinguishes the literal all-offset enumeration A_(n,w) from the centered enumeration M_(n,w).

For completeness there is a third natural reading: restrict the *old* width-n centered CMP area sequence to [0,w-1], without re-centering it at width w. When w<=n, its old heights satisfy h_i>=n-w after all down steps, hence at all times. Reflection around n/2 forces h_i<=w as well; translation by n-w gives the centered strip of width 2w-n. If w>=n there is no restriction. Thus this third polynomial is exactly M_(n,2 min(w,n)-n), where nonpositive widths give zero for n>0. The independent computation below checks this also. Consequently all these possible interpretations of the source's bounded problem are completely covered.

Write S_(n,r)(q,t) for the exact-span polynomial on c ending in 0, each halfword counted once, with weight q^maj(b) t^pk(b); pk counts circular 10 transitions including the boundary, whereas maj counts ordinary descents at positions 1,...,2n-1 only. Span and both statistics are independent of vertical placement. We get

    A_(n,w) = sum_r max(0,w-r+1) S_(n,r);
    M_(n,w) = 1_(w=n mod 2) sum_(r<=w) S_(n,r).

For widths w>=0 take zero at negative indices. Thus S_(n,r)=A_(n,r)-2A_(n,r-1)+A_(n,r-2)=M_(n,r)-M_(n,r-2), and summing the centered counts gives A_(n,w)=M_(n,w)+2 sum_(v=0)^(w-1) M_(n,v), exactly A111's formula, including both parities. The corresponding width generating functions have denominators (1-z)^2 and (1-z^2) respectively, with numerator sum_r S_(n,r)z^r.

## 2. Independent verification of the centered count and weighted transfer

Let B be the adjacency matrix of the path on vertices 0,...,w, R its reversal, and L=w+2. The condition h_n=w-h_0 implies that centered c are half-walks from i to w-i. Reversing all heights swaps terminal + and -, so exactly half have terminal +. Thus M_(n,w)(1,1)=tr(B^n R)/2. The sine eigenvectors sin((i+1) pi j/L) have eigenvalues 2 cos(pi j/L), reversal parity (-1)^(j+1), giving the spectral formula. This uses no unrooted quotient.

Alternatively the two-boundary path kernel, writing binomials at noninteger or invalid indices as zero, is

    (B^n)_(i,j)=sum_l [ C(n,(n+j-i)/2+l L) - C(n,(n+j+i+2)/2+l L) ].

The expression satisfies the nearest-neighbor recurrence, zero on j=-1,w+1 by pairing image terms, and the Kronecker-delta initial row; uniqueness proves it. At j=w-i, the first binomial residue runs through (n+w)/2-i mod L for i=0,...,w, omitting only (n+w+2)/2 mod L. The second is that one omitted residue, repeated w+1 times. For matching parity:

    M_(n,w)(1,1) = [2^n - L sum_(l in Z) C(n,(n+L)/2+l L)]/2.

For opposite parity it is zero. This confirms every coefficient of A111 Theorem 1 at q=t=1.

For the weighted transfer, an incoming down edge at height h is D_h, and its half-turn reflection incoming up edge is U_(w-h). At half-transition j=0,...,n-1, if the turn is down-up then its full-word descent is at j (zero weight exponent for the boundary j=0); if up-down then its complement descent is at n+j. Straights add nothing. Weight the corresponding edges t q^j and t q^(n+j), respectively, and sum the D_h-to-U_(w-h) entries of the n-factor product. For any full antiword the half-path is unique and the reflected second half automatic; the incoming and terminal directions fix the unique root. This is precisely the claimed exact ordinary-major polynomial, not just its reduction modulo q^n-1.

## 3. New positive run-composition formula and exact feasible support

The following directly strengthens the answer without any determinant or complex root computation. Let T be the set of half-transition positions j in {0,...,n-1} where the bit changes, using the incoming bit 1 at position 0. Since the final half-bit is 0, k=|T| is positive odd. Every odd subset T determines one and only one c ending in 0, by flipping at its indicated positions. Each turn gives one and only one full circular 10 transition across the two complementary halves. The down-up and up-down turns alternate, with the first and last down-up, so there are (k-1)/2 up-down turns. This proves the *ordinary* major-index identity

    pk(b)=k,  maj(b)=n(k-1)/2 + sum_(j in T) j.

The Lean certificate proves these identities directly on actual finite Boolean words, including the boundary index convention.

Write T={t_1<...<t_k}, l_i=t_(i+1)-t_i (i<k) and l_k=n+t_1-t_k. This is a composition of n into k positive parts; for each such composition the possible t_1 are 0,...,l_k-1. Rotating the full walk to the turn at t_1 gives k alternating runs in its half of n steps, starting and ending with + runs, of lengths l_1,...,l_k. Since the first and last bits across a half are complementary, the wrap-around gap l_k is a single run in this rotated half. Put Q_0=0, Q_j=sum_(i=1)^j (-1)^(i-1) l_i and H=Q_k. The full span equals

    r(l)=max_(0<=j<=k) |2Q_j-H|.

It suffices to check run endpoints because each intermediate height lies between its two endpoints. Rotation leaves the full cyclic height set unchanged. Further sum T = k t_1+sum_(i=1)^(k-1)(k-i)l_i. Hence for positive odd k<=n,

    [t^k] S_(n,r)(q,t)
      = q^(n(k-1)/2) sum_(l composition of n of length k, r(l)=r)
          q^(sum_(i=1)^(k-1)(k-i)l_i) (1+q^k+...+q^(k(l_k-1))).

For other k it is zero. Combined with Section 1 this is a finite positive formula for every coefficient of the entire bounded q,t enumeration, including all three width conventions. In particular the unbounded/old width-n centered marginal simplifies by the subset-Gaussian identity to

    [t^k] M_(n,n)(q,t) = q^(n(k-1)/2+k(k-1)/2) [n choose k]_q

for positive odd k. Here the Gaussian counts k-subsets of {0,...,n-1} by the sum of their entries minus k(k-1)/2. This formula is an exact polynomial identity in q, not a congruence at roots.

**Exact support theorem.** A halfword of length n>0 with k full circular peaks and exact span r exists if and only if

    k is positive odd, r>=1, r=n (mod 2),  r+k-1<=n<=k r.

Necessity of the first conditions is above. To see the inequalities, rotate a full antiwalk to a global minimum (a down-up turn) and translate the minimum to 0. After n steps reflection puts it at the global maximum r. The k alternating runs in this half have length at most r, so n<=kr. The (k-1)/2 downward runs each have length at least 1; subtracting their total twice from n gives r, hence r+k-1<=n. Conversely let j=(k-1)/2 and s=(n-r)/2. Then j<=s<=jr. Choose j integers a_i between 1 and r summing to s (start all at 1 and distribute s-j increments of capacity r-1). The explicit halfword

    0^(a_1)1^(a_1) ... 0^(a_j)1^(a_j)0^r

has length n, ends up, has 2j+1 turns including its incoming down, lies in [0,r] and ends at r. Its complementary second half is the reflection of the first, so its span is exactly r. For j=0, n=r and the word is just 0^r. Lean proves this literal-word existence assertion for every numerical triple, not merely the scalar composition feasibility. The necessity proof above is analytic.

The span-preserving quotient rotation in Section 4 gives a CSP for every exact span and peak count: subtract the two centered width polynomials at r and r-2; the action preserves the exact span. Equivalently act on normalized antiwalks with minimum 0 and retain the terminal-down representative. This companion does not require counting any new source question.

## 4. Independent algebraic review of A111 Theorem 2

Here are the essential all-order checks, beyond finite tests. At a primitive d-th root zeta with d|n, the two types of turns have the same weight t zeta^j. Let L_w(u) weight both turns by u and straights by 1. Under reversal R of the height strip it commutes with R. The +/- sectors in directed-edge coordinates identify with N+/-uJ, where N is the w-dimensional upper shift and J the reversing matrix. Thus the product determinants E_sigma(v,t)=det(I-v product_(j=0)^(d-1)(N+sigma t zeta^j J)) are the factors of the symmetric monodromy determinant. This includes w=1 and d=1.

Let S act on d time coordinates by cyclic shift with twist v, S^d=vI, and T multiply the jth coordinate by t zeta^j, so ST=zeta TS. The Floquet equations for the full symmetric transfer are

    U_h = S U_(h+1) + TS D_(h-1),
    D_h = TS U_(h+1) + S D_(h-1),

with missing boundary states zero. Choose lambda^2=zeta, W_h=lambda^h U_h, Z_h=lambda^h T D_h, and S'=lambda^(-1) S. Substitution (including TS T^(-1)=zeta^(-1)S) gives

    W_h=S'(W_(h+1)+Z_(h-1)),
    Z_h=T^2 S' W_(h+1)+S' Z_(h-1).

The diagonal invertible gauge is a similarity of the Floquet system for nonzero t,v. Polynomial continuation extends all resulting determinant identities to zero parameters. The resulting transfer is the asymmetric K_w with time parameter t^2 zeta^(2j), up to moving the gauge in the shift coordinates. A47's verified monodromy theorem is applicable: I checked its transfer of the boundary relation to the Chebyshev recurrence F_j(X), X=S^(-1)+(I-T)S, with F_-1=0,F_0=1,F_(j+1)=xF_j-F_(j-1), and determinant factor F_w(X)-F_(w-1)(X)S. The twisted characteristic formula at x=y+y^(-1) is y^d+y^(-d)-(v^(-1)+(1-t^d)v). The generic eigenvectors lead to a single cyclic shift factor in the determinant; its two terms satisfy the scalar Chebyshev recurrence in w with normalized initial values 1 and x'-v, x'=v^(-1)+(1-t^d)v. This explains why the exact dependency identity holds, rather than a heuristic comparison of small traces.

For odd d choose lambda=zeta^((d+1)/2); lambda^d=1 and zeta^2 primitive of order d. The full determinant is det(I-v K_w(t^(2d))), similar at nonzero t to det(I-v L_w(t^d)) by diagonal rescaling of the up/down sectors. For even d, lambda^d=-1 and the sequence repeats with period d/2. A47 gives the squared transfer product identity at the characteristic-polynomial level, with opposite twist. Moreover E_+=E_- because t->-t merely cyclically permutes the factors by d/2; determinant cyclic invariance follows from det(I-AB)=det(I-BA) and requires no invertibility. The common factor equals det(I-z K_w(t^d)) for z^2=-v: the K transfer switches height parity, the two parity spaces both have dimension w, and the squared product determinant is the square of the stated factor, with constant term 1 fixing its sign. In particular all traces in the two reflection sectors agree when d is even.

For odd d, the remaining possible gap would be identifying the sectors individually rather than only their product. A111's irreducibility argument is sound. For D_sigma(v,x)=det(I-vN-sigma xJ), use v=F_w(z)/F_(w-1)(z), x=1/F_(w-1)(z). The adjacent Chebyshev polynomials are coprime by recurrence; the Casoratian identity F_j F_(w-1)-F_(j-1)F_w=F_(w-1-j) gives a nonzero null vector with entries F_(w-h). The norm F_w^2+F_(w-1)^2-z F_w F_(w-1)=1 recovers z=(1+v^2-x^2)/v. The polynomial F_w(z)-v F_(w-1)(z), linear in v with coprime coefficients in C[z], is irreducible in C[v,z] and monic in z, thus irreducible over C(v). Consequently x has degree w over C(v) and D_+ is irreducible; D_- follows by x->-x. They are distinct since the coefficient of x is -sigma tr((I-vN)^(-1)J), a polynomial with leading term -sigma v^(w-1). The E_sigma are invariant under t->zeta t and have t-degree <=dw; setting x=vt^d gives degree <=w and constant term 1. Unique factorization now forces each E to one of the two D factors. In Fourier time coordinates eliminating the unipotent blocks I-s_j N, s_j=s zeta^j, yields the linear x coefficient -tr product_j ((I-s_j N)^(-1)J) in the + sector. Its highest term has sign minus and v-degree w-1: the highest term of each factor is s_j^(w-1) E_11 and product_j s_j=v for odd d. This assigns E_+=D_+, E_-=D_-; no assumption of simple spectrum at special parameters is necessary.

The equality of characteristic polynomials implies equality of all positive trace powers, e.g. via formal logarithmic derivatives. The difference of the two sector traces is tr(R L-product), and half of it is the centered terminal-down sum: reversal preserves the specialized weight and swaps incoming/terminal directions. Thus the exact odd/even specialization stated in A111 follows. The offset identity propagates it to A. This is a complete mathematical proof of the stronger theorem, not an inference from tests.

For the action: take a rooted full antiwalk, with both root directions allowed, quotient by the n-step rotation (which reflects heights and switches directions). This leaves exactly one terminal-down representative; 1-step rotation gives a C_n action on these classes preserving the actual strip, reflection center, span and peaks. A class fixed by the g=n/d rotation must lift to either an ordinary period g or a complement period g. Ordinary period would contradict the n-complement condition. Complement period requires d odd. In that case h_(i+g)+h_i is constant by complementary step differences and equals the old reflection constant since d is odd. The word and height walk are repetitions of the shorter antiwalk, and the terminal-down representatives correspond exactly. Peak counts multiply by d. Conversely every shorter such path gives one fixed class. This proves all fixed-count assertions for the stated action. It is not the source's eta action on odd-parity words, which need not preserve width; A111 explicitly avoids that invalid identification. The original third question only asks enumeration.

## 5. Formal and exact independent evidence

Compressed, byte-pinned replay certificates are provided alongside the review. From the dossier directory:

    base64 -d sims/MobiusReview101.lean.gz.b64 | gzip -dc > /tmp/MobiusReview101.lean
    base64 -d sims/mobius_review101.py.gz.b64 | gzip -dc > /tmp/mobius_review101.py
    lean --error=hasSorry /tmp/MobiusReview101.lean
    python3 /tmp/mobius_review101.py

- [Lean source transport](../sims/MobiusReview101.lean.gz.b64), Git blob edbcab9400888e099602a0442821883845a0a7e0, decompressed SHA256 d9028d243ac01105ecd7911328446123de5699baff777e1787381c46ac21d371. Lean 4.36.0-rc2: all 17 printed declarations PASS, no sorry, standard axioms only (propext, Quot.sound, Classical.choice). Definitions use literal lists of Boolean steps, complement and closed walks, not a scalar abstraction of the source. Checks include exact reflection of the antiwalk, min/max relation, full list of valid offsets, centered parity/uniqueness, exact width second difference, ordinary major-index/peak formula and odd parity, and constructive actual-word realization of every feasible span/peak pair. The source area-sequence bijection, necessity of the support inequalities, run-composition formula, and complex matrix proof are established analytically, not claimed to be end-to-end Lean checked.
- [Independent checker](../sims/mobius_review101.py.gz.b64), Git blob d1e12942e13c8e6dff42fa13d9a62499fbf178cb, decompressed SHA256 a27b433f296f04af4b9039a802c0969c40d864ea568acbf58d0964fde2e5574f. PASS 65,535 literal halfwords n<=16; 3,666 nonzero exact (span,peak,major) coefficients matched to positive composition formula; 780 feasible support parameter pairs checked; 184 all-width identities and residue checks; 97,738 literal source area sequences n<=8,w<=4 independently tested, including 32 comparisons of all three width conventions. Exact integers throughout. The original A111 checker provides independent-root tests and the sector trace checks; I did not treat these as a substitute for Section 4.

## 6. Scope and priority disposition

I searched the original published paper, its corrigendum, and scoped literature for bounded circular Möbius paths, CMP(n,w), complement-word enumeration, and major-index/descents. The published Section 9 question is genuinely the requested third direction, distinct from the first peak refinement and the second diagonal-step enumeration. The corrigendum records prior two-boundary results of Krattenthaler–Mohanty (1993), *On lattice path counting by major and descents*, with related unrefined width formulas; the ordinary reflection principle is classical and is not claimed new. The checked prior q-counting formulas are for the usual lattice-path descent statistic, not the simultaneous complement-paired turn weighting and literal offset condition here. No earlier explicit solution of the exact bounded complement condition and its polynomial enumeration, or of this stronger bounded quotient action, was located in the scoped searches on 2026-12-11. The source/scope and scoped priority checks therefore ACCEPT with the normal caveat that future broader literature review can overturn priority. Distinguish the three width conventions rather than claiming the original source fixed the later convention. No additional original-question count for the companion extensions. One more distinct nonauthor acceptance of the frozen A111 proof is required before promotion.
