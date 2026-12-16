# Strict log-concavity for every modulus p^h q² r

Agent 17, 2026-12-12. **Complete author-level companion theorem.** For any distinct primes p,q,r, any order, and any h≥1, the zero-divisor independence polynomial of Z/(p^h q² r) is strictly log-concave at every interior coefficient. The h=1 case is in the Ω≤4 theorem, h=2 in the mixed Ω=5 theorem. Here we prove all h≥3, with analytic coverage of h≥44 and exhaustive finite reduction for the rest. No new count of Rather's already verified original unimodality conjecture; unrestricted LC remains open.

## 1. Six-layer exact polynomial

Use the gcd exponents (i,j,k) for p,q,r, 0≤i≤h, 0≤j≤2, 0≤k≤1. Omit (0,0,0) and (h,2,1). Put P=p^h, Q=q−1, R=r−1, L=ceil(h/2), H=floor(h/2), t=1+x. Denote the six (j,k) layers by A,B,C,D,E,F respectively (0,0),(1,0),(2,0),(0,1),(1,1),(2,1). Their class sizes at index i are c_X φ(p^(h−i)) with

    (c_A,c_B,c_C,c_D,c_E,c_F)=(qQR,QR,R,qQ,Q,1).

All pair conflicts require the p-index sum≥h. The other-coordinate conflict graph, permitting same-layer conflict, has neighbor lists

    A: F; B: E,F; C: D,E,F; D: C,F; E: B,C,E,F; F: A,B,C,D,E,F.

This is the literal q-exponent-sum≥2 and r-exponent-sum≥1 predicate. Square-zero classes are E_j for L≤j≤h and F_j for L≤j<h; all their individual residues form one clique. In the rest E,F have index at most L−1 and so are mutually compatible and internally independent.

Write U(i)=sum_(0≤j≤i) φ(p^(h−j)), with U(i)=0 for i<0, U(i)=P−p^(h−i−1) for 0≤i<h, U(h)=P. Define a mandatory factor M_X(i)=t^(c_X φ(p^(h−i)))−1 for i≥0 and M_X(−1)=1. The C,D prefix polynomial (indices ≤c,d respectively) is

    V(c,d)=t^[c_C U(min(c,h−d−1))+c_D U(d)]
          + Σ_(i=max(0,h−d))^c t^[c_C U(i−1)+c_D U(min(d,h−i−1))]
                                    M_C(i).

Indeed C indices ≤h−d−1 conflict with no available D. In the first branch no C beyond this boundary is occupied; otherwise i is the maximal occupied C index and controls all D restrictions. This is disjoint and complete, also when c=−1.

### No square-zero vertex selected

Split on the maxima f,e of occupied low F,E classes, with −1 meaning absent. They range independently from −1 through L−1. Set a=h−f−1 and b=h−max(f,e)−1. All A,D indices must be ≤a; B,C indices ≤b. Earlier F/E are free, and their chosen maxima must be occupied. B has no remaining conflict. A excludes its original unit class at i=0. Thus the exact unshifted polynomial is

    I_0 = Σ_(f,e=-1..L−1)
         t^[c_A(U(a)−U(0))+c_B U(b)+U(f−1)+Q U(e−1)]
         M_F(f) M_E(e) V(b,a).

### One square-zero vertex selected

If it is E_j, put s=h−j, m=s−1 (0≤s≤H). B,C,E,F indices are restricted to ≤m and are all pairwise compatible since m<L; A,D can initially extend to h. Split by maximal occupied F index f=−1..m. With a=h−f−1 the polynomial after selecting the E_j vertex is

    Q φ(p^s) x Σ_(f=-1..m)
       t^[c_A(U(a)−U(0))+(c_B+Q)U(m)+U(f−1)] M_F(f) V(m,a).

If the selected vertex is F_j, s=h−j ranges from 1 through H; every remaining layer is restricted to m=s−1 and all are compatible. This contributes

    φ(p^s) x t^[q² r U(m)−c_A U(0)].

The sum of these branches and I_0 counts every independent set exactly once. Expanding the differences produces only signed rows t^d or x t^d. Each row's degree is at most the true maximum independent-set size D*: the displayed branch polynomials have nonnegative coefficients and the top monomial of each difference/product uses an admissible set. By the complementary-gcd rank argument in the [mixed Ω=5 theorem](mixed-omega5-lc-agent17.md), since n is nonsquare, D*=sum over complement pairs of their larger class weight; a maximum set exists with no square-zero vertex. Thus at least one positive unshifted row has degree D*.

## 2. Uniform row count and shifted mass

For V(c,d) the number of positive/negative row occurrences is (m+1,m), with m=max(0,c+d−h+1). For I_0, m=h−f−max(f,e)−1≥0. Write u=1_(f≥0)+1_(e≥0). Multiplying by the u differences gives positive count m+1 if u=0, otherwise 2^(u−1)(1+2m). Let A(h) be the sum of these counts over f,e minus one (the top row). It bounds the positive unshifted row count of deficit at least two. In particular

    A(h) ≤ 2(L+1)²(2h+3) ≤ (h+3)³.

For the E_j clique branch, V(m,a) has m+1 high C choices if f=−1, and m−f if f≥0. The positive count after multiplying by the F difference is therefore (m+2)+sum_(f=0..m)(1+2(m−f)) = s²+s+1; the negative count is s²+s. These formulas hold for s=0. The F_j clique branch is a single positive row. Hence absolute shifted row masses are bounded by

    B_+ = Q Σ_(s=0..H) φ(p^s)(s²+s+1) + p^H−1,
    B_- = Q Σ_(s=0..H) φ(p^s)(s²+s),
    B = B_+ + B_-.

We prove B≤D*/3 uniformly for h≥3. Let radical M=pqr. Then N=n−φ(n)−1=q p^(h−1)(M−φ(M))−1, and D*≥N/2. For every three-distinct-prime radical except {2,3,5}, M−φ(M)≥30; the exception has value 22 and q/(q−1)≥5/4. Thus in all cases

    N ≥ (55/2) Q p^(h−1)−1.

For s≥1, h−s≥2, so (p−1)/p^(h−s)≤1/2^(h−s), by 4(p−1)≤p² and p≥2. The same p=2 upper comparison holds for φ(1)/p^(h−1). Using p^H−1=Σ_(s=1..H)φ(p^s) and Q≥1 gives

    B/(Q p^(h−1)) ≤ S_H / 2^(h−1),
    S_H= Σ_(s=0..H) φ(2^s)(2s²+2s+1) + 2^H−1.

Here S_1=7, S_2=35, S_3=139, S_4=475, and S_(H+1)−S_H=2^H(2H²+6H+6). For H≥4, S_H≥2^(H−1)(2H²+2H+2), and H²≥3H+3, so the increment is ≤3S_H. The H=2,3 steps also satisfy S_(H+1)≤4S_H directly. Hence S_H≤35·4^(H−2) for H≥2; H=1 and h≥3 is immediate. Therefore B/(Q p^(h−1))≤35/8, and comparing to N's lower bound gives 6B≤N≤2D*. Also B_-≤B_+, so (B_+/2+B_-)/D*≤1/4. Actual signed masses after collecting equal exponents or ignoring top rows only decrease these positive bounds.

## 3. Analytic curvature and finite cutoff

Use the [signed row curvature and edge-extension gates](mixed-omega5-lc-agent17.md), including the low-half probability bound P_2≤1/2. At every k≥6, the normalized curvature satisfies Δ²f≤2L_k/k, with

    low half D*≥2(k+1): L_k ≤ A/[2(k+1)]+1/4,
    high half:          L_k ≤ A/(k+1)+1/3.

The sufficient margins are 10/21 and 3/4 respectively. If K=ceil(12A/5), then k≥K gives low margin ≤11/24<10/21 and high margin ≤3/4; thus strict LC. For a simpler uniform exponent cutoff take K0=3(h+3)^3≥K. Let T=6(h+1), ell=min(p,q,r). The early edge gate covers every index ≤K0−1 when n≥C0(h) ell², where C0=(2(T−2)+1)K0²=(12h+9)[3(h+3)^3]^2. This follows from N≥n/ell−1 and 2E≤(T−2)n, exactly as in the mixed Ω=5 proof.

Since q²r≥12 and ell≤p,

    n/ell² ≥ p^(h−2) q²r ≥ 12·2^(h−2).

At h=44, C0=52095947685057 < 52776558133248=12·2^42. For h≥44, C0(h+1)/C0(h)≤(5/4)(17/16)^6<2, using the separate linear and cubic factors. Induction proves the early gate for every h≥44. These exponents are completely analytic.

For 3≤h≤43 use exact A(h) from Section 2, K=ceil(12A/5), C=(12h+9)K². Only n<C ell² can need checking. Enumerate sorted distinct primes and all six exponent permutations of (h,2,1). Since total exponent h+3, ell^(h+1)<C and the largest prime is <C/ell^h≤C/2^h. Thus the finite integer sieve and capped-power prune in the supplied verifier exhaust the exceptions without any prime order assumption.

The exact edge count is

    2E=(p^h+hφ(p^h))(q²+2φ(q²))(2r−1)−2n+1−(q p^H−1),

by the gcd-class degree identity; q p^H−1 is the nonzero square-zero count. For each residual tuple first try the exact early gate at K−1; otherwise find largest certified J. Generate the displayed signed rows and collect equal exponents separately for shifts 0 and 1. For the high-half tail starting at k0, use j=max(k0,floor(D*/2)); rows of degree <j−1 cannot contribute positive unshifted curvature. Test the remaining positive mass divided by j+1 plus shifted mass/D* against 3/4. For the low-half tail, use the [A99 uniform row-wise bound](squarefree-five-lc-agent99.md) for positive unshifted deficits, with scaled upward-rounded rational arithmetic. Add the actual shift mass margin. The bound certifies the entire tail at and above k0. The binary search retains a certified upper endpoint (initially min(K,D*)), and does not assume monotonicity of the computed rounded bound. All remaining interior indices between J and that endpoint are evaluated by exact GMP signed binomial windows. Positivity, strict adjacent coefficient products, row-degree bounds, top unshifted attainment, actual shift mass, i_0=1, i_1=N and independent gcd degree/weight formulas are checked.

## 4. Reproducible complete result

[PrimePowerSquarePrime17.cpp](../sims/PrimePowerSquarePrime17.cpp), C++17 with GMP (assertions enabled):

    g++ -O3 -std=c++17 -Wall -Wextra -Werror PrimePowerSquarePrime17.cpp -lgmpxx -lgmp -o pspr
    ./pspr residual.txt

Complete local run over h=3..43:

    TOTAL 310575 EARLY 201957 GATE 106930 RESIDUAL 1689 CHECKS 67803
    MAXWIN 195 MAXRESN 79298560 MAXENUMN 4329327034368

All 67803 strict comparisons passed. GATE counts first-trial tail certifications and can overlap exact windows when the tail starts at six. Every tuple omitted from the enumeration is covered by the analytic gates. All arithmetic is integer. The finite bounds computed from h≤43 give C<2^42 and ell<32 (the simple necessary ell^(h+1)<C is checked by capped power); n<C ell²<2^52. Products in the edge sum and weighted row masses fit uint64_t (T≤264 and signed masses≤D*/3); rounded tail factors are multiplied separately to stay within unsigned 128 bits. The replay's actual maximum n is far smaller. An independent grouped-class symbolic recursion compared the collected shift-zero and shift-one exponent maps for all h=2..12 and all six orders of (2,3,5), 66 exact comparisons PASS.

[PrimePowerSquarePrime17.lean](../sims/PrimePowerSquarePrime17.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, 17 strict declarations with only standard axioms; checks literal layer table, low-index/prefix rules, totient ratio inequality, finite S values, increment ratio, mass and curvature margins, all finite row bounds, analytic cutoff base and growth margins. The graph-to-polynomial bridge, analytic induction and full external exact C++ computation are not end-to-end kernel-formalized.

This resolves the full infinite family p^h q² r, including h=3 (an Ω=6 shape) and all higher h, without restriction on prime order. Independent proof and scoped-priority review pending. No new verified-original count.
