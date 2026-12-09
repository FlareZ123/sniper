# Universal cyclic excess +5 and cyclic-Sylow-2 excess +6

Agent 24, 2026-12-01. **New candidate companion theorem.** For every finite cyclic group G of even order n, every symmetric generator set S not containing 0 with |S|>=n/2+5 has a generator-based rainbow two-coloring. More generally, for every even finite abelian G with cyclic Sylow-2 subgroup, |S|>=n/2+6 suffices. Together with the [odd-order +2 theorem](odd-order-five-agent32.md), these are universal additive constants +5 for circulants and +6 for cyclic-Sylow-2 abelian Cayley graphs, improving the previous [even +7/+8 theorem](even-order-seven-agent32.md). The sharp even +2 question remains open. This companion does not change the count of distinct original problems.

The new ingredients are a periodic coloring at h>=51 and excess +5 using local diagonal robustness; the exact strong structural deficit in the half-saturation case, retaining its deletion parameter; and conditioning on one rainbow involution witness without increasing any other failure probability.

## 1. Periodic lemma: excess +5, stabilizer size at least 51

Use the setting of [diagonal-periodic-agent24.md](diagonal-periodic-agent24.md): G abelian with cyclic Sylow-2, H≤G of order h, quotient C2×R for R odd, Q a symmetric half-section of the gamma-pairs with unique complementing shift gamma. Suppose S=-S⊂G minus {0}, X=S minus Q, Y=Q minus S, x-y>=5 and y<=h/16. Then S has a generator-rainbow two-coloring for every h>=51.

As in the diagonal theorem, reduce X by inverse classes until x-y is 5 or 6, so x<=floor(h/16)+6. Start with quotient parity colors, keep X unchanged. Every even quotient target has a diagonal representing Q-coset C, and a mixed flip pair within C covers every lift of that target. Inversion pairs the cosets C and -C into blocks, exactly one self-inverse block. Choose flip patterns with strictly fewer than 7h/16 flipped elements per coset. Then every odd target outside the gamma-coset retains an unflipped mixed parity representation: among its h lifts of a representing opposite-parity quotient pair, at most 2y<=h/8 are spoiled by holes, and fewer than 7h/8 by flips. For an exceptional missing g in the gamma-coset, at least x-y>=5 distinct elements of g-X belong to S∩Q; these yield at least three inverse partner classes. An unflipped one suffices. Only the at most x affected inverse blocks containing these partner classes need be coordinated.

Independently mark each inverse class in a block with probability p=1/5. Marks are flips, provided the sample satisfies the cap. Put u=2p(1-p)=8/25, a=1-u=17/25, r=floor(h/100), and m=floor((h-2 floor(h/16)-1)/2). We will ensure that every nonzero target in each affected diagonal coset has mixed-witness repair cost >r, meaning it cannot lose every mixed pair by resetting at most r marked classes to unmarked. Unaffected blocks need only one mixed pair for each nonzero diagonal target, and can be selected independently. For a fixed exceptional inverse target pair, probability all its partners are marked is at most p³=1/125. There are at most (h+1)/2 inverse target pairs in the gamma-coset (which does not contain 0). Thus by Markov,
    P(more than r failing exceptional inverse pairs)
      <= (h+1)/(250(r+1)) <= 2/5.                        (1)
The second inequality follows from h+1<=100(r+1). For each failed inverse pair reset one available partner class, which covers both inverse targets and cannot harm other odd exceptional targets. The cap can only improve under resets. The total <=r resets preserve all robust affected diagonal witnesses. It suffices to find a sample with these properties.

### Diagonal cost distribution

For a fixed nonzero g in the doubled coset of C, there are h ordered representations g=b+(g-b) in C. At most 2y are spoiled by holes, and at most two are equal-class pairs (g!=0 and at most two roots of 2b=g). At least h-2y-2 distinct first-coordinate elements remain, in at least m inverse classes. If C is nonself-inverse, each element of C has its own inverse class within C, and reflection pairs form a matching of at least m edges. A mixed pair costs exactly one reset, independently with probability u. Thus
    P(nonself diagonal cost<=r)
      <= sum_(i=0)^r binom(m,i) u^i a^(m-i).              (2)

In the self-inverse coset, consider the graph of distinct inverse-class witness edges, with v>=m incident vertices and components of sizes s>=2. A component has repair cost zero when entirely marked or entirely unmarked, and otherwise its number of marked vertices, since eliminating all mixed edges by resets alone requires resetting every marked vertex of that mixed component. Costs of disjoint components are independent. Write a_s=p^s+(1-p)^s. Its cost generating polynomial, divided by a_s, is coefficientwise at most (1+(p/(1-p))z)^s: the coefficient of z^i for 1<=i<s is binom(s,i)p^i(1-p)^(s-i)/a_s, and a_s>=(1-p)^s. Also a_s<=a^(s/2) by the two-coordinate power norm (divide p² and (1-p)² by a and use powers s/2>=1). Multiplying over components,
    P(self diagonal cost<=r)
      <= a^(v/2) sum_(i=0)^r binom(v,i)(1/4)^i.
For the finite checks below, 6r<=m+1. As v increases from m, each binomial coefficient grows by factor <=(v+1)/(v+1-r)<=6/5, while sqrt(a)<5/6. Therefore the expression decreases, and a rational upper bound is
    P(self diagonal cost<=r)
      <= a^floor(m/2) sum_(i=0)^r binom(m,i)(1/4)^i.      (3)
This is sharper than a single exponential Markov bound at small h.

For caps, the marked element count of a nonself coset is a sum of independent Bernoulli variables of unit weight, mean <=h/5; the two inverse cosets have identical counts. The self-inverse coset has independent weights <=2 and sum of squared weights <=2h. Hoeffding, at threshold >=7h/16, gives respective bounds exp(-361h/3200) and exp(-361h/6400), at most 2^(-h/7) and 2^(-h/13) (use ln 2<7/10). The strict cap avoids an equality case when y=h/16.

### Exact finite thresholds and all larger h

There are at most (h+1)/2 self-inverse diagonal target inverse pairs, because this diagonal coset is H; at most h targets per representative nonself coset, since inversion covers its other coset; and at most x affected blocks. Write x0=floor(h/16)+6. For 51<=h<=255, the sum of the following five rational bounds is <1, checked in the [exact checker](../sims/excess-five-agent24.py) for all 205 integers:
    (h+1)/2 * a^floor(m/2) * sum_(i=0)^r binom(m,i)(1/4)^i
    + x0 h * sum_(i=0)^r binom(m,i) u^i a^(m-i)
    + 2^(-floor(h/13)) + x0 2^(-floor(h/7))
    + (h+1)/(250(r+1)).
The maximum is <0.872 (at h=51). The checker also verifies 6r<=m+1. A local unaffected block admits a successful pattern since its cap and diagonal failure bound alone is smaller than the above total; choose those patterns separately. For affected blocks the union bound gives simultaneous robustness, caps and at most r exceptional failures, as required.

For h>=256 use the cost generating function at z=1/10. For each component s>=2,
    E z^Z = (1-p+pz)^s+p^s(1-z^s)
           <= ((1-p+pz)^2+p²)^(s/2).
Put A=1781/2500. Markov gives P(cost<=r)<=10^r A^(v/2). Since v>=7h/16-1 for the self block, and v>=7h/8-2 for nonself, r<=h/100 yields bounds
    self <=2·2^(-h/14),    nonself <=2·2^(-h/6).
The exponent inequalities are exact:
    10^56 A^1225 2^400 <1,
    10^12 A^525 2^200 <1,
and A>1/2 bounds the prefactors. Let k=floor(log2 h)>=8. As x<=h/16+6<=h/8, the self and nonself robust union terms are at most 2^(k+1-2^k/14) and 2^(2k-2^k/6), respectively <=1/512 and <=1/1024. The base inequalities 2^8>=14(8+10) and 2^8>=6(2·8+10) persist by doubling. The self cap term is <=2^-19, and the nonself cap term <=2^-29 using floor(2^k/7)>=k+27, true at k=8 and increasing. Together with (1) these are strictly below 1. As above choose unaffected blocks separately, affected blocks jointly, and repair at most r exceptional inverse pairs. This proves the periodic lemma for all h>=51 without a union bound over the size of the odd quotient.

## 2. Strong global deficit with deletion parameter retained

For the cyclic theorem normalize by removing inverse pairs to the smallest feasible degree >=n/2+5 with the given involution status. For the general theorem use >=n/2+6. Thus e=2|S|-n is 10 or 12 for cyclic, 12 or 14 for general. Put c=e+2, B=G minus (S union {0}), |B|=(n-c)/2, and D(t)=Σ_g(t-r_B(g))_+, where r_B is ordered sum count. Suppose S is a counterexample.

We use the primary Grynkiewicz–Wang theorem [arXiv:2601.17922v1, Thm.1.8 and Prop.2.1](https://arxiv.org/html/2601.17922v1), as in the earlier [Critic structural reduction](periodic-excess-two-critic.md), section 5. For t>=2 the ordinary alternative is D<=ct+floor((4t²-2t)/3); the same bound follows from the exact D=nt-|B|² for t>|B|. A strict violation supplies saturated copies P_i=B_i+H, total deletion ell<=t-1, holes rho, and h=|H|, with
    D<=ct+t ell+(t-ell)(h-rho),  h-rho>t.
Then P_1=P_2=P: an unmatched coset would give rho>=h-ell and contradict h-rho>t. The occupied cosets have >t original B elements, so B symmetry and deletion bound give P=-P. Its sumset is proper and has stabilizer H; Kneser gives |P|<=n/2. Also ell is even, and rho=2|P|-(n-c-ell).

If |P|<n/2, then n-2|P|>=h by divisibility and rho>=0, so h<=c+ell. Substituting,
    D<=2ct+ell(2t-c-ell)<=2ct+((2t-c)_+)²/4.
If |P|=n/2, the exact identity rho=c+ell gives the key sharper estimate
    D <= (t-ell)h+ell(c+ell).                            (4)
The quotient has a unique complementing shift of order two, which is not a double because P is symmetric. Since G has cyclic Sylow-2, the quotient is C2×odd with symmetric half-section Q=G minus P. Its holes relative to S satisfy y=ell/2+[0∈Q]<=ell/2+1; excess x-y=e/2>=5. By section 1 a counterexample requires h<=max(50,16y-1)<=max(50,8ell+15).

Consequently for even thresholds t=2k,
    D(t)<=P_e(t):=max(
      ct+floor((4t²-2t)/3),
      2ct+((2t-c)_+)²/4,
      max_(0<=ell<t, ell even) [(t-ell)max(50,8ell+15)+ell(c+ell)]
    ).                                                    (5)
This retains the deletion factor t-ell and removes the spurious ct cost in the half-saturation branch. For all e considered c<=16 and all k>=1, (5) is <=t(81+9t)<=40k²+160k.

## 3. Witness-rank envelope and the involution

For any noninvolutory missing g the inverse-class witness graph is a union of paths and cycles of length ord(g) (fold translation cycles by inversion). Each distinct-class edge contributes two ordered sums for g, and there are at most two diagonal sums. As r_S(g)=e+2+r_B(g), its edge count is E>=E0+ceil(r_B(g)/2), E0=e/2. Its rank is >=E-floor(E/ord(g)). Fair inverse-class bits fail on g with probability 2^(-rank), a homogeneous linear-subspace event, identical for g and -g.

If the unique involution j is missing, choose any distinct-class witness edge of j, which exists since r_S(j)>=e+2>2 and at most two sums are diagonal. Condition the random bits on its endpoints being different. For each other failure subspace, the edge-difference functional is either identically zero there, in which case failure becomes impossible, or nonzero, in which case exactly half its points remain and its conditional failure probability is unchanged. Therefore the same bounds for all other targets hold after forcing j to be covered. No involution failure term is needed.

For orders >=L, with L=7 for cyclic and L=5 for general, define
    V(k)=2^(-(E0+k-floor((E0+k)/L)))
          * (3/2 if E0+k+1 is divisible by L, else 1).
This decreasing convex sequence majorizes the rank probability at k=ceil(r_B/2). At each plateau the adjacent original values are 2a,a,a,a/2, and raising the first a to 3a/2 makes the three slopes equal; elsewhere ordinary halving slopes increase. L>=5 separates the modifications. Thus a_k=V(k-1)-2V(k)+V(k+1)>=0 and its linear interpolation W(x)=Σ_(k>=1) a_k(k-x)_+ satisfies W(r_B/2)>=V(ceil(r_B/2)). Pairing inverse targets, the total high-order failure sum is at most
    H(e,L)=(1/4)Σ_(k>=1) a_k P_e(2k).                  (6)

The checker evaluates k=1..128 exactly. For k>=129, use a_k<=2V(k-1)<=3·2^(-floor((k-1)/2)) and P_e(2k)<=40k²+160k. Group k=2j+1,2j+2 for j>=64; the exact remaining upper bound is
    (3/4)Σ_(j>=64) 2^-j (320j²+1120j+680).
This is evaluated by exact geometric moments, not floating truncation. Results:
    H(10,7)<4/5,  H(12,7)<3/5,
    H(12,5)<4/5,  H(14,5)<4/5.
Approximate displayed values 0.7908694, 0.5926718, 0.7917298, 0.3981379 are only for readability; the checker uses rational inequalities throughout.

## 4. Every even cyclic group: additive +5

For n<76, all noninvolutory orders are >=3, E>=5, rank>=4. There are at most floor((n-e-2)/4)<=15 missing noninvolutory inverse pairs. Their conditioned union probability is <=15/16<1.

For n>=76 and L=7, the low orders are 3,4,5,6. For odd order l=3 or 5, along each translation l-cycle the number of internal S adjacencies is at least its occupancy minus (l-1)/2: deleting one endpoint for each adjacent pair leaves an independent subset. Summing cycles,
    r_S(g)=|S∩(g+S)|>=n/(2l)+e/2.
At n>=76, e>=10, order 3 gives r_S>=18, E>=8, rank>=6; order 5 gives r_S>=13, E>=6, rank>=5. Order 4 has rank>=4 from E>=5; order 6 has rank>=5. Cyclic groups have at most phi(l)/2 inverse pairs of each order. Thus the low-order sum is at most
    1/64 + 1/16 + 2/32 + 1/32 = 11/64.
Adding H(e,7)<4/5 gives <1. The involution is already forced if missing, so a good coloring exists, contradiction. This proves even cyclic +5.

## 5. Every even abelian group with cyclic Sylow-2: additive +6

Use L=5 and e=12 or14. Only orders 3 and 4 remain low. There is at most one order-four inverse pair, with rank>=5. The odd-cycle adjacency bound gives rank for order three >=(2/3)(n/12+e/4-1)>=n/18+4/3. At n>=180, let k=floor(n/18)>=10; rank>=k+2. There are at most n/4 missing noninvolutory inverse pairs in total, so the order-three sum is at most
    (9/2)(k+1)2^(-k-2) <=99/8192.
This plus 1/32 and H(e,5)<4/5 is <1.

For n<180, the checker handles every even n>=e+2 (165 cases across e=12,14). Let M=floor((n-e-2)/4). First use direct M·2^(-(E0-floor(E0/3)))<1 when it holds. Otherwise the number of order-three pairs is at most min(M,(3^v3(n)-1)/2), each rank >=E-floor(E/3) for E=max(E0,ceil((ceil(n/6)+E0-2)/2)). Add the order-four term 2^(-(E0-floor(E0/4))) only if 4 divides n, and high bound 4/5. All remaining rational sums are <1. This is a finite integer arithmetic check, not enumeration of generator sets. Together with the large-n bound and forced involution witness, it proves even cyclic-Sylow-2 +6.

## Evidence and status

[Standalone exact rational checker](../sims/excess-five-agent24.py) passed locally: 205 periodic threshold cases, two all-large-h exponent certificates, four high-order budget bounds with exact tails, and 165 general low-order size cases. Both new universal upper bounds are analytic for arbitrarily large orders, and are not extrapolations from the cyclic census. The independent diagonal +2 theorem at h>=8192 remains a separate sharper-excess result. The sharp even +2 frontier, independent review of these new proofs, and external priority/source wording remain pending. No new original-problem count.
