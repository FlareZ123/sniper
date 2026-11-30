# Randomized terminal-run reduction and high-tail theorem

Agent 11, 2026-11-30. Companion to [the critical polynomial rank-density result](critical-polynomial-rank-density-agent11.md) and [the shadow monotonicity reduction](shadow-coefficient-monotonicity-agent11.md). These are partial results toward the general mixed-ideal rank-density conjecture; no new original-problem count is claimed.

## 1. A t-independent stochastic conjecture

Let m>=2, beta=C(2m,m)/2. Represent m-sets B of [2m] by balanced binary words, with height H_B(i) equal to the number of ones in the first i bits and excess E_B(i)=2H_B(i)-i. Order by coordinatewise height. Let P be a nonempty upset containing no complementary pair. Each B in P has positive excess somewhere (otherwise B<=B^c). Let a=a(B) count initial zeros and z=z(B) count terminal ones. Put e=m-a-z. Necessarily e>=1: the highest word with these runs is 0^a 1^(a+e) 0^(z+e) 1^z, with maximum interior excess e.

At the critical ground-set size n=(t+1)m, q=t-1, h=q(m-1), the weighted rank-density inequality is

    beta sum_(B in P) C(q+a,a) C(h+z,z) <= C(h+2m-1,m-1) |P|.

Define a random integer Y(B) by starting at Y_0=z and, for i=1,...,a, increasing Y_(i-1) by 1 with conditional probability

    (Y_(i-1)+1)/(i(m-1)),

otherwise leaving it unchanged. These are genuine probabilities: a+z<=m-1 and before each step Y_(i-1)<=m-2. Set Y(B)=Y_a. This kernel is independent of q, and is stochastically increasing in each of a,z on their admissible triangular domain, by shared-uniform monotone coupling.

Write T_h(y)=C(h+y,y), understood as a polynomial in real h>=0. Its increment is T_h(y+1)-T_h(y)=h T_h(y)/(y+1), so one step of the kernel multiplies the conditional expectation of T_h by 1+q/i. Consequently

    E T_h(Y(B)) = C(q+a,a) T_h(z).

Let Z* be the terminal-one run in a uniformly random balanced word with first bit 1. Then

    Pr(Z*>=r) = C(2m-r-1,m-r-1)/beta   (0<=r<=m-1),
    beta E T_h(Z*) = C(h+2m-1,m-1).

The second identity follows by counting words, or by Vandermonde's convolution. Thus the original critical inequality follows from the following stronger, purely finite conjecture, simultaneously for every real q>=0:

    (1/|P|) sum_(B in P) Pr(Y(B)>=r) <= Pr(Z*>=r),
    for each r=1,...,m-1.                                    (ST)

Moreover, each ordinary q-coefficient of T_(q(m-1))(y) is nonnegative and increases with y, by the product formula. Therefore (ST) implies all coefficientwise critical polynomial inequalities as well. This reformulates the problem as just m-1 rational tail objectives, with no t or n parameter.

## 2. Analytic stochastic dominance on every Frankl halfspace

Define P_s={B:E_B(2s-1)>=1}, 1<=s<=m. Each is a principal upset, containing exactly one member of each complementary pair; in particular |P_s|=beta. Its minimum is 0^(s-1)1^s0^(m-s+1)1^(m-s). For uniform B in P_s, write Y_s=Y(B). Then

    Y_1 =_d Y_2 >=_st Y_3 >=_st ... >=_st Y_m.               (1)

Proof. Let f_s(q)=beta E T_h(Y_s). By the saturation formula in the preceding note, for nonnegative integer q this is the size of the Frankl family requiring at least q+s elements from the first q+2s-1 ground labels, with k=q+m and n=(q+2)m. The adjacent difference (put l=m-s) is

    f_s-f_(s+1)
      = q m(s-1)/(s l) C(q+2s-1,s-1) C(h+2l-1,l-1).

The identity is polynomial and hence holds for all real q. The first binomial equals C(2s-1,s-1) times product_(i=s+1)^(2s-1)(1+q/i). Expand the second binomial as beta_l E T_h(Z*_l), using the star distribution with dimension l (for l=1 this is simply T_h(0)=1). Each factor 1+q/i can be realized by a further transition increasing y with probability (y+1)/(i(m-1)). Throughout these transitions y<=l-1+s-1=m-2. Thus the difference is a nonnegative constant times a mixture of q T_h(y), y<=m-2. But

    q T_h(y) = (y+1)/(m-1) [T_h(y+1)-T_h(y)].

By summation by parts, the coefficient of T_h(r)-T_h(r-1) in f_s-f_(s+1) is beta times Pr(Y_s>=r)-Pr(Y_(s+1)>=r). Those m-1 increment polynomials are linearly independent (distinct degrees 1,...,m-1). The coefficients are nonnegative by the mixture just constructed, and all vanish when s=1. This proves (1).

For any upset Q contained in P_s, its indicator is increasing on the path interval P_s, while B->Pr(Y(B)>=r) is antitone: raising a path weakly decreases both a and z. FKG for uniform measure on the distributive interval gives the Q average at most the P_s average, hence (ST). More generally, if all B in P with Pr(Y(B)>=r)>0 lie in some P_s, apply this to P intersect P_s: paths outside contribute zero and can only increase the denominator.

## 3. Top two tails for every m

The tail r=m-1 is immediate. The only possible contributing paths have e=1, and each is the minimum of a P_s. Including such a path forces P=P_s, since that full halfspace already contains one element of each complementary pair. Otherwise all weights vanish.

For r=m-2 (m>=3), it remains to consider P not equal to any P_s. Only paths with e=2 contribute, with weight

    p_a=C(m-2,a)/(m-1)^a <= 1

because every one of the a transitions must increase. All admissible e=2 words, writing z=m-2-a, are exactly

    I(a,j)=0^a 1^(a+1) 0^j 1 0^(m-a-j) 1^z, 0<=j<=m-a-1;
    II(a,i)=0^a 1^i 0 1^(a+2-i) 0^(m-a-1) 1^z, 1<=i<=a.

Indeed a positive excess requires at least a+1 of the a+2 middle ones before consuming more than one middle zero, and this leaves exactly the two forms displayed. In I(a,0) and I(a,1) the positive odd-prefix indices s (where E(2s-1)>0) are {a+1,a+2}; for I(a,j), j>=2, they are {a+1}; for II(a,i) they are {a+2}. The only e=2 word with excess >=2 is I(a,0), at the single even position 2a+2.

Any two members B,C of P must be compatible: E_B(i)+E_C(i)>0 for some i, since otherwise B<=C^c and the upset would contain C^c. For e=2 words without a shared positive odd prefix, compatibility is possible only when one is I(a,0) and the other has a local peak of excess zero at 2a+2 (its neighboring odd excesses are negative). Reading the forms, the zero peak must be either I(a-1,2) after its isolated extra one, or II(a+1,a+1) before its separating zero. These are the only exceptional compatible pairs with disjoint positive odd-prefix index sets.

If all contributing words share a positive odd prefix, Section 2 applies. Otherwise there is a disjoint pair, since their positive-index sets are intervals of length at most two and pairwise intersecting intervals have common intersection. In each exceptional pair the single-prefix word has only one compatible partner with disjoint prefix set. Any further contributing word must share both the single prefix and a prefix of the two-prefix partner. Thus the only possible further words are the two I(a',0), I(a',1) having those two consecutive positive prefixes, where a' is one of the pair's initial-zero counts. In total at most four words contribute.

Since I(a,0) belongs to P, its entire upper cone belongs to P. This cone is the event H(2a+2)>=a+2 under a uniform balanced word. At an even prefix of length 2s, the tie probability is C(2s,s)C(2m-2s,m-s)/C(2m,m), maximized at s=1 or m-1 (compare consecutive ratios). Thus the cone has at least beta*(m-1)/(2m-1) elements. For m>=8,

    |P| Pr(Z*>=m-2) >= (m+1)(m-1)/(2m-1) >= 4,

which bounds the total contributing weight. For 3<=m<=7, the exact tail certificates in Section 5 prove the remaining finitely many inequalities. (The r=0 threshold for m=2 is tautological.) Hence both highest thresholds hold for every m.

In particular the two highest ordinary critical polynomial coefficients obey the conjectured inequality for every m, since only y>=m-2 contribute to those coefficients.

## 4. Every fixed high-tail deficit, uniformly at large m

Theorem. For any integers d>=1 and m>=144 d^4 4^(d+1), (ST) holds at r=m-1-d. More precisely it suffices that

    4^(d+1) sum_(j=0)^(d-1) H_j(K) (d)_(j+1)/m^(j+1) <= 1,
    K=4d+2, H_j(K)=sum_(a>=0) (a+K)(a+1)^(2j)/a!,

where (d)_u is a falling factorial. Thus the conjecture holds for a logarithmically growing number of the highest thresholds.

Proof. We need only treat P not equal to any P_s and with no common positive odd prefix among the contributing words. For r=m-1-d, all contributing words have 2<=e=m-a-z<=d+1.

**Localization.** If words B,C with a(B)=a<=b=a(C) are compatible, then b-a<=e(B)-1<=d. Indeed positive summed excess cannot occur before both initial zero runs end, or after either terminal one run begins: in such a region one word has the lowest possible excess. In the remaining region E_B(i)<=2(a+e(B))-i (bound by its total middle ones) and E_C(i)<=i-2b (bound by initial zeros). Positive sum forces b<a+e(B). A word C with b within d of a and e(C)<=d+1 can have positive excess only at positions at most 2a+4d+1.

**Reflection.** For fixed a,z, remove the initial and terminal runs. The middle walk has length L=m+e, starts at excess -a and ends at -z, begins with an up-step and ends with a down-step. Reflect the segment up to its first hit of +1 across height 1. The reflected walk starts at a+2, ends at -z, begins and ends with a down-step, and has exactly e-1 up-steps, all in interior positions. Conversely any such walk can be reflected up to its first hit of 1, giving an admissible word. Therefore there are exactly C(m+e-2,e-1) words with these runs and positive excess.

If the reflected middle walk for B has no up-step in its first min(L,a+K) positions, its first hit of 1 occurs after a+1 steps. In the original word, up to absolute position 2a+K (or the middle end) the excess is the single tent 1-|i-(2a+1)| in the middle; before the middle it is -i. Such a word can be compatible with a contributing C only if E_C(2a+1)>=1: otherwise the 1-Lipschitz excess satisfies E_C(i)<=-1+|i-(2a+1)| and cannot give a positive sum anywhere in the tent. Outside the tent region positive sum is impossible by localization and the terminal-run bounds; B itself cannot regain positive excess beyond 2a+K because E_B(i)<=2(a+e)-i in the middle. It follows that if one such B exists, every contributing word shares its positive odd prefix, a case already settled.

Thus in the remaining case every contributing word has a reflected up-step in the first a+K positions. For given a,e there are at most

    (a+K) C(m+e-3,e-2)

such words (choose the marked early up-step and the other e-2 interior up-steps; overcounting is harmless).

**Probability bound.** For e fixed put j=d+1-e. To reach r from z=m-a-e, at least a-j increases are necessary. At step i the conditional increase probability is at most 1/i, since the current value plus 1 is at most m-1. A union bound over subsets of a-j steps (or the common-uniform coupling to independent Bernoulli(1/i)) gives, for a>=j,

    Pr(Y>=r) <= (1/a!) sum_(T subset [a], |T|=j) product_(i in T) i
              <= (a+1)^(2j)/a!.

For a<j the right side is at least 1, so the bound remains valid. Summing over a and e, the total contributing probability is at most

    sum_(e=2)^(d+1) C(m+e-3,e-2) H_(d+1-e)(K).

**Cone bound.** For any contributing word B, its upper cone contains the cone of 0^a 1^(a+e) 0^(z+e) 1^z, i.e. the event H(2a+e)>=a+e. To lower bound the latter, prescribe e specified ones inside the prefix and e specified zeros outside. The probability of these prescriptions is (m)_e^2/(2m)_(2e)>=4^(-e). Conditional on them, the remaining word is balanced and a prefix of length 2a contains at least a ones with probability at least 1/2 by symmetry. Thus |P|>=beta*4^(-e)>=beta*4^(-(d+1)).

Now beta Pr(Z*>=r)=C(m+d,d). For j=d+1-e, division by this quantity gives

    C(m+e-3,e-2)/C(m+d,d)
      = m (d)_(j+1)/[(m+d)(m+d-1)...(m+d-j-1)]
      <= (d)_(j+1)/m^(j+1).

The displayed sufficient condition follows. Finally H_j(K)<=K sum_(a>=0)(a+1)^(2j+1)/a! = K exp(1) Bell(2j+2), using the Poisson factorial moment identity. Since Bell(s)<=s^s and exp(1)<3,

    H_j(K)<=12 K d^2 (4d^2)^j.

For m>=8d^3 the geometric series gives a sum at most 24 K d^3/m. With K<=6d and m>=144 d^4 4^(d+1), the sufficient condition is met. This finishes the theorem.

## 5. Exact finite stochastic certificates

Use [randomized-tail-weights-agent11.py](../sims/randomized-tail-weights-agent11.py) with the previously committed [exact interval flow solver](../sims/interval-polynomial-agent11.cpp). It supplies integer-scaled values beta Pr(Y(B)>=r)-C(2m-r-1,m-r-1). The proof of the compressed interval certificate is in the preceding critical polynomial note; the objective is antitone and the Frankl leaves are justified in Section 2 above. Example commands from the problem directory:

    g++ -O3 -march=native -std=c++17 sims/interval-polynomial-agent11.cpp -o /tmp/interval
    python3 sims/randomized-tail-weights-agent11.py 9 1 | /tmp/interval 9 2 27 2 2 40 40000 1

All 45 nontrivial tail objectives for 2<=m<=10 passed locally (FINAL status 1). The complete stochastic conjecture for unbounded mixed ideals remains open; this note establishes the exact reduction, the Frankl comparison, the top two thresholds uniformly, and a growing high-threshold range by a counting proof rather than verification alone.

## 6. Full rank-density at high intersection parameter

Theorem. For every m>=2, full critical rank-density holds for real q>=16m, and hence for all integers t>=16m+1 and every n>=(t+1)m. More strongly, for any integer D>=5 with m>=144 D^4 4^(D+1), it holds for q>=48m/(D+1). In particular the sufficient intersection parameter is O(m/log m) as m tends to infinity.

Proof. Frankl halfspaces and their subideals are already proved, so suppose P is not a full Frankl halfspace. Write b_r=Pr(Y(B)>=r) averaged over B in P, and s_r=Pr(Z*>=r). At r=m-1, b_r=0, s_r=1/beta. At r=m-2, b_r<=s_r by Section 3.

For d>=2, r=m-1-d>=1, suppose there is at least one contributing word. As in Section 4, every such word has 2<=e<=d+1. All initial-zero counts a lie within an interval of length d by compatibility. For fixed a,e the reflection count is C(m+e-2,e-1), so the total number of contributing words is at most

    (d+1) sum_(e=2)^(d+1) C(m+e-2,e-1)
      = (d+1) [C(m+d,d)-1].

Each contributes probability at most one. The cone lower bound gives |P|>=beta*4^(-(d+1)). Therefore

    beta b_(m-1-d) <= 4^(d+1) (d+1) C(m+d,d).                 (2)

This is valid also when the tail has no contributing word. It is intentionally weaker than stochastic dominance.

For h=q(m-1)>0 write Delta_r=T_h(r)-T_h(r-1)=h C(h+r-1,r-1)/r. Then Delta_(r-1)/Delta_r=r/(h+r-1)<=1/q for r<=m-1. Summation by parts gives

    beta [E_P T_h(Y)-E T_h(Z*)]/Delta_(m-1)
      <= -1 + sum_(d=2)^(m-2) q^(-d) 4^(d+1) (d+1) C(m+d,d).

For q>=16m and m>=4, use that C(m+d,d)/m^d is decreasing in m (product of 1+i/m, divided by d!). The sum is bounded by the infinite series

    4 sum_(d>=2) (d+1) C(4+d,d) (1/16)^d
      = 4 [(5/4)(16/15)^6 - 13/8]
      = 3938807/4556250 < 1.

For m=2,3 all nonzero tails were already proved. This proves the linear parameter bound, with strictness whenever P is mixed.

For the stronger bound, Section 4 settles all d<=D (as does Section 3 for d=0,1). The positive terms can begin only at d=D+1. Since d<=m-2, C(m+d,d)<=(2m)^d/d!. Set x=8m/q. If q>=48m/(D+1) then x<=(D+1)/6. For d>=D+1, d!>=(d/exp(1))^d>(d/3)^d, so x^d/d!<2^(-d). Thus the positive sum is strictly less than

    4 sum_(d>=D+1)(d+1)2^(-d)=4(D+3)/2^D<=1,

as D>=5. Finally one may choose D growing as a positive constant times log m (e.g. floor(log_4(m)/2) for sufficiently large m), obtaining O(m/log m). The previous shadow monotonicity theorem extends the critical result to all larger ground-set sizes. This proves full rank-density in a uniform unbounded parameter range; the conjecture at smaller q and unbounded m remains open.

The same high-tail theorem implies coefficientwise dominance for the highest D+1 polynomial coefficients, since T_h(y) has degree y in q and nonnegative coefficients increasing in y.
