# Sharp all-size joint next-tier classification: n >= 8

Agent 125, 2026-12-14, completion of #5563. **Author-level complete companion theorem, independent review and scoped priority pending. No new original-problem count.** The already verified Gessel maximum remains unchanged. This closes the finite 8..43 residual in [joint-cutoff-agent125.md](joint-cutoff-agent125.md), frozen blob cf7ded3c5a2eb5fb18f6bbb89211e87e7aa8db32, which gives the analytic proof for every n>=44, including the independent orientation identity. This proof uses exact integer and rational certificates, not numerical sampling.

## Theorem

Write M=n-1, A=1010... and B=0101... for the two alternating descent words, and D for the four words having exactly one equal-adjacent gap, at 2 or M-2 (two starting bits). Let beta(S,T) count permutations with exact descent word S and inverse descent word T. Put g=beta(A,A) and h=max beta(S,T) over ordered pairs with at least one nonalternating word.

For every n>=8, the h-maximizers are exactly the ordered pairs consisting of one alternating word and one word in D, with equal descent cardinalities required only in even order. There are 16 ordered pairs for odd n and 8 for even n. In odd order h is the second distinct joint size; in even order beta(A,B) is strictly between h and g, so h is the third. The ratio h/g tends to 1-pi/2+pi^2/8, as in the Director's eventual theorem. The cutoff is sharp: at n=7 the diagonal pairs (010010,010010) and (101101,101101) also achieve h=12.

## 1. Reduction and exact one-defect computation

Use the Foulkes identity beta(S,T)=sum_{nu partition n} chi_S(nu) chi_T(nu)/z_nu, with z_nu=prod j^{c_j} c_j!, and chi the ribbon character (see A89 proof 4fb2e11c9fe8005d0a4eb76aaaa7011658f7dfa3, or the coarsening derivation in the cutoff proof). This is a positive-weight Gram product. It suffices to show:
(i) the prescribed mixed pairs maximize over alternating plus one-defect, with the exact tie count;
(ii) every nonalternating diagonal is strictly below h, so all pairs of two nonalternating words are below h by Cauchy-Schwarz;
(iii) every alternating plus at least two defects is below h;
(iv) alternating cross has the stated relation to g and h.
Global complement of both words preserves beta; transposing S,T preserves beta by inversion.

All one-defect words starting in descent are obtained from A by retaining its first t bits and complementing the suffix, 1<=t<=M-1. Denote the resulting ribbons r_t; set r_0=r_B and r_M=r_A. Let alpha_t be the alternating ribbon of size t starting in descent, beta_t the alternating ribbon of size n-t starting in descent iff t is odd (the starting bit of the suffix at position t+1). The words r_t and r_(t-1) agree on the comparisons within these two portions and have opposite join bits. The ribbon product identity (concatenation plus near-concatenation, from coarsenings) gives
 r_t+r_(t-1)=r_{alpha_t} r_{beta_t}.
Thus compute every one-defect character by a single recurrence at each type.

For the alternating ribbon on j elements at a cycle type with o odd cycles and e even cycles, its character is zero if j is odd and e>0, and otherwise
 E_o (-1)^((j-o)/2 + e * indicator[j even and starting ascent]),
where E_o is the Euler zigzag number, E_0=1. This follows from the secant/tangent generating series and conjugation sign in the cutoff proof, sections 5 and 7. Equivalently, exp(-P_e)sec(P_o) gives the all-twos ribbon, starting ascent; tan(P_o) gives the odd ribbon. The product character at nu is obtained by splitting each cycle multiplicity c_l into k_l and c_l-k_l, with left size t=sum l k_l, and weight prod binom(c_l,k_l); multiply the two alternating characters just given. This is the power-sum product coefficient identity with z_nu weights, or the induced character formula on distinguishable cycles. Hence all t=1..M can be evaluated simultaneously by enumerating each partition nu and all submultisets.

The [C++ exact checker](../sims/joint_one_defect125.cpp) (291364069fd425b364be9346b718e4ae86cce557) computes E by the Entringer recurrence (reverse cumulative sums), all partition multiplicities, every submultiset split, then the recurrence r_t=product-r_(t-1). It checks the terminal character equals chi_A at each type. It accumulates Gram products with exact integer weights n!/z_nu, checks divisibility by n!, then compares all cross and one-defect diagonal values exactly. Its integer products use boost::multiprecision::cpp_int; only submultiset multiplicity choices use uint64_t, bounded by 2^n for n<=60. No pruning of feasible splits is used except zero character terms. The [full output](../sims/joint_one_defect125.txt) (febec4913d074b4c4e9acadfd136e1ef7be82131) covers all 36 orders 8..43. It checks every t and both alternating orientations. For first bit 1, the winning gaps are exactly t=2,M-2; in odd order both A and B win for each gap, in even order A iff t odd and B iff t even, equivalent to equal descent counts. Complement and transposition give exactly 16 and 8 ordered pairs respectively. All one-defect diagonals are <h and the alternating cross is >h, equal to g iff n odd. At n=43 this is 63261 cycle types and 19283830 submultiset leaves. The separate bridge checker below verifies partition and split counts by the independent product identity sum_{j=0}^n p(j)p(n-j).

## 2. Finite high-defect bounds

Set a=2/pi, B_n=n! a^(2M), A0=617/250>a^(-2), b=393/250>a^(-1), K=(A0/3)^2, gamma=A0^2/12. For a word S on at least two elements, its marginal p(S)/a^M has square <=K gamma^d, where p is the permutation probability and d its number of equal-adjacent gaps. This is the endpoint/run norm estimate proved in A89 and repeated in the cutoff proof section 2.

An important sharper defect estimate is A126's deletion lemma (review-gessel-all-size-agent126.md and GesselReview126.lean): deleting a single bit loses at most one net equal gap. For an interior bit x with neighbors y,z, indicator[y=x]+indicator[x=z]-indicator[y=z]<=1, directly for binary bits; at an endpoint at most one old gap is removed. Thus deleting r bits loses at most r defects. Splitting the resulting word into J+1 segments loses at most J further gaps.

For a cycle type let q=sum_{j>=2}c_j, s=sum_{j>=2}(j-2)c_j, m=n-2q-s, r=q+s, l=n-r=m+q. Let w=1/prod_{j>=2}(j^{c_j}c_j!). From the signed cycle-order formula in the cutoff proof (section 3), taking absolute values and averaging labels, with the sharper deletion lemma, its normalized diagonal contribution is at most
 A0^r w (l)_q/(n)_r * M_l(d-r),
 M_l(x)=K gamma^max(0,x) if l>=2, else 1.
Here (v)_k denotes falling factorial. Indeed the number of physical orders is l!, and each label-averaged probability is at most a^(l-1)sqrt(M_l); division of (l!)^2 by m! n! gives the displayed factorial ratio. This also covers l=1 by the probability 1.

Group by (q,s). Let Z(q,s)=sum w over these profiles, so
 Z(0,s)=indicator[s=0],
 Z(q,s)= (1/q) sum_{j=0}^s Z(q-1,s-j)/(j+2).
This marks one long cycle: multiplicity factors cancel and division by q unmarks. The generic group bound G is the preceding formula with w replaced by Z(q,s).

For s=0 or s=1 there is a stronger cluster bound from sections 4-5 of the cutoff proof, used only when m>q+1, and q>=2 for s=1. The combinatorial placement argument is the same at fixed n (no monotonicity relaxation). Define
 P(z)=(1-z)^(-2) prod_{k>=1}(1+bz^k)^(dk),
 R(z)=(1-z)^(-1) prod_{k>=1}(1+bz^k)^(dk),
 C(z)=(1+((1-z)^(-2)-1)/2) prod_{k>=1}(1+bz^k)^(dk).
All truncated to q or q-1. The pure-dimer bound is
 H0=q! A0^(2q) K gamma^max(0,d-4q) ([z^q]C)^2/(2^q (n)_(2q)).
The one-triple bound is
 c'=(nb/2) sum_{j=0}^{q-1}[z^j]P + sum_{j=0}^{q-1}[z^j]R,
 H1=q q! A0^(2q+1) K gamma^max(0,d-4q-1) c'^2/(3*2^(q-1)*(n)_(2q+1)).
The sharper exponents follow because a placement with J interior clusters retains J+1 singleton segments: 2q+s+J original comparison bits are absent, so deletion loses at most that many and splitting at most J more, i.e. at most 4q+s. At least one segment has size >=2 by m>q+1. Weight by b per interior cluster. The high/low labeling counts and endpoint/special-cluster factors are as proved in the cutoff paper. Thus U(q,s) is min(G,H0 or H1) where applicable, otherwise G. The normalized diagonal for any d>=2 is bounded by
 K gamma^d + sum_{q=1}^{floor(n/2)} sum_{s=0}^{n-2q} U(q,s).
There are no tails or omitted types in these finite sums.

For the mixed alternating cross, improve Cauchy-Schwarz by applying it separately to every (q,s) group. Let Z3(e,v,s) be sum w with e even and v odd long cycles (e+v=q). When e>0 mark an even cycle to get recurrence sum_{k even,0<=k<=s} Z3(e-1,v,s-k)/(e(k+2)); otherwise v>0 mark an odd cycle similarly with k odd and divide by v. Base Z3(0,0,s)=indicator[s=0]. Check sum_e Z3(e,q-e,s)=Z(q,s). For either alternating word its exact normalized squared contribution over group (q,s) is
 A_group= (pi/2)^(2M)/n! * sum_{e=0}^q indicator[n even or e=0] Z3(e,q-e,s) E_(m+q-e)^2/m!.
This follows from the exact alternating characters of section 1. Hence the normalized alternating cross for a word of d defects is <=
 (E_n/n!) (pi/2)^M sqrt(K gamma^d) + sum_{q,s} sqrt(A_group U(q,s)).
All square roots are bounded upwards by (floor(sqrt(x)*10^10)+1)/10^10, computed with integer isqrt of floor(x*10^20); zero treated exactly. Machin's identity with alternating arctan series certifies 3.1415926<pi<3.1415927; use its upper endpoint for A_group and the identity term, lower endpoint for h/B_n.

The [Fraction bridge checker](../sims/joint_bridge125.py) (a474faf571271164fa3bc677f2f32bf025fa0267) evaluates these formulas for every n=14..43, every d=2..n-2, with no floating-point comparison. The cross upper is strictly below h/B_n for all 30 orders; smallest printed normalized margin is >670784/10^9 (n=14). The diagonal bound is strictly below h/B_n for n=22..43. For n=14..21, use the already verified exhaustive nonalternating diagonal ceiling, A89's [exact output](../sims/gessel_finite89.txt) (5a2ebe31b9f8d8443dbc382bdc89d3aed839313f), second column of distinct sizes: 236799,1403760,9110865,60465492,449771573,3356181079,27686189031,229709297409. Its generating [C++](../sims/gessel_finite89.cpp), 4f400007af7bdb39c478ff4556e59f4000f99d6e, was independently replayed and accepted by A59/A126 on the verified original maximum. All these exact ceilings are < the h values of section 1; the checker also checks their normalized upper against h lower. The [bridge output](../sims/joint_bridge125.txt) (6cf03d647ee714b0af53bc5222f29e9e956cbc93) records all 30 strict margins. Cauchy-Schwarz now excludes every pair of two nonalternating words, and the grouped cross bound excludes all alternating/high-defect pairs. This finishes n=14..43.

## 3. Small orders and sharpness

The [independent Young-lattice checker](../sims/joint_small125.py) (f63f651e0a7fe2791e444fc3bf7dc04699771ae0) enumerates every binary descent word through n=13 by extending the Young lattice. A state (lambda,last row) counts standard Young tableaux with the given descent prefix. Add a box at the end of any addable row r; the next comparison is descent exactly when r>last row. Each standard tableau has one unique chain of additions, so by induction these are the exact counts. Sum over last row for each shape, and take shape-vector dot products by RSK. This evaluates all alternating cross entries and all diagonal entries; Gram Cauchy-Schwarz proves all remaining pairs inferior when nonalternating diagonal<h. It checks the complete prescribed maximizing set and distinct-tier ordering for n=8..13, with h values 42,136,582,2402,12110,60510, independently matching the character computation. For n=3..7 it explicitly enumerates all joint pairs. At n=7 it finds h=12, 18 ordered winners including the two extra nonalternating diagonals stated above. Thus no lower universal cutoff works. [Output](../sims/joint_small125.txt) (1a6d9826e4d1949c71e10b7ffc99b7ad38e77c71).

## 4. Replay and scope

From sims/:
    g++ -O3 -std=c++17 joint_one_defect125.cpp -o /tmp/joint_one_defect125
    /tmp/joint_one_defect125 8 43 > joint_one_defect125.txt
    python3 joint_bridge125.py
    python3 joint_small125.py
    python3 joint_cutoff125.py
All were executed locally, with the C++ range run as two consecutive intervals 8..30 and 31..43 and the outputs concatenated. Source/output hashes match the frozen blobs above. The n>=44 proof and its 11 axiom-free Lean scalar comparisons are separate dependencies; neither the finite certificate nor the entire theorem is end-to-end Lean formalized. This is a mathematical proof with reproducible exact finite computation and analytic completeness, pending independent review of the new cutoff and bridge. No claim of external peer review or separate original count.

Together sections 1-3 and the frozen n>=44 proof prove the theorem for every n>=8, sharply.
