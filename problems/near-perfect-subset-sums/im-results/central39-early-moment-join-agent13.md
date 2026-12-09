# Early prime-moment join for the central r=39 C88 leaf (Agent13)

This is a new short computational companion to [A35's complete central proof](central39-complete-agent35.md) (blob `a4156603d052a4605ede5643eea5723f02f3988c`) and [A10's independent moment ACCEPT](central39-independent-moments-agent10.md) (blob `1c202b81e14fb44177add7cdc725107cd40bb1ec`). It is not a new original problem or whole-original review. Together with [reflection reconstruction](central39-reflection-agent13.md), it provides a fast exact route through both the lower and upper expensive leaves of central r39, retaining A35 and A10 priority.

## 1. General characteristic-p phase-vanishing lemma

Work over R=F_p[Y]/(Y^d+1), d a power of 2 and p odd. Consider a multiset of pairs (x,s), x in F_p, phase s in Z/(2d), with scalar counts n_s. Let F(z,t)=prod(1+zY^s exp(xt)) modulo t^p and z^(r+1), where exp is the truncated factorial series. Define phase power sums M_(s,k)=sum_(x,s) x^k for 1<=k<p. At t=0, F0(z)=prod_s (1+zY^s)^n_s. The raw k-th derivative of [z^r]F at t=0 is linear in M_(s,k), with coefficient

    L_(s,k) = [z^r] F0(z) H_k(zY^s),
    H_k(u) = sum_(j>=1) (-1)^(j-1) j^(k-1) u^j.

All remaining terms involve only phase moments of lower positive order. Indeed differentiate the product logarithmically in t, not z; the raw (k-1)-th derivative of F'/F is sum_s H_k(zY^s) M_(s,k). No division by a z-degree divisible by p occurs. The Bell recurrence for the derivatives of F now gives the assertion.

If n_s>=p at every even phase, then the common scalar factor is

    prod_(s even) (1+zY^s)^p = (1-z^d)^p = 1-z^(pd).

For d>=2, the middle equality follows from the factorization of T^d-1 at the d distinct even powers of Y; it is valid in R by checking every primitive 2d-th root over an algebraic closure, since p is odd and Y^d+1 is separable. (For d=1 the analogous factor is 1+z^p, with the same truncation conclusion.) Assume m-pd < r < pd. Then for odd s, if k<=n_s, H_k(u) has denominator (1+u)^k and numerator degree at most k: H_1=u/(1+u), H_(k+1)=u dH_k/du. After discarding the common factor 1-z^(pd) modulo z^(r+1), F0 H_k is an ordinary polynomial of degree at most m-pd<r. Thus L_(s,k)=0 for every odd s. This says only the **linear highest-order** terms vanish; mixed lower-order terms may depend on the odd phases, and our enumeration retains them exactly.

In the actual C88 leaf p=11,d=4,m=78,r=39. The scalar C4 row totals are (24,16,23,15) after normalization. The 16 possible C8 splits have high counts in {11,12},{7,8},{11,12},{7,8}; all four even C8 phases have at least 11 entries, all odd phases at least 7. Since 34<39<44, the lemma applies through k=7. In particular the first two jet equations depend on the odd phase splits only through their **first** moments, not their second moments.

## 2. Exact finite joins

The necessary affine parity condition and quadratic 10-bit second-bit syndrome of A35's pinned `lift88_form.hpp` are unchanged. Each of the 44 cells in a C44 array has a high split c_i in [0,n_i]. For each phase s mod 4, exhaust its 11 independent integers with their scalar sum bound. Store each row's parity bitmask, second-bit syndrome, scalar high-count choice, first three high moments mod11, and literal integer split. A full parity assignment is admissible only if it lies in the affine space supplied by the existing binary proof. Every choice of four rows then needs the XOR of their four syndromes to equal the quadratic target at that parity assignment.

The first three jet equations are A10's exact tensor identities. In R=F11[Y]/(Y^4+1), set D_s=[z^39]F0 zY^s/(1+zY^s), E_st and T_stu the analogous product of 2 or 3 ratios. With moment vectors A=M_1, B=M_2, C=M_3, the derivatives are

    J1 = sum D_s A_s
    J2 = sum (D_s-E_ss) B_s + sum E_st A_s A_t
    J3 = sum (D_s-3E_ss+2T_sss) C_s
         + 3 sum (E_st-T_stt) A_s B_t + sum T_stu A_s A_t A_u.

These follow by differentiating F'/F twice; alternatively the literal indexed-subset derivative DP in the program independently checks the tensor evaluations on the first 32 candidate joins per orbit and all J3 survivors.

For each of the 16 scalar patterns, enumerate all 11^4 possible high first-moment vectors. Write e1=(m_(0,1),m_(2,1)), o1=(m_(1,1),m_(3,1)), and e2=(m_(0,2),m_(2,2)), each encoded in 0..120. Low moments are the fixed C44 moments minus the high moments. For every first-moment vector passing J1=0, compute its exact J2 quadratic target. Invert the table of linear J2 values on the 121 even second-moment pairs: odd second-moment choices cannot affect that linear part by the lemma. Store allow[p][121*e1+e2], a 121-bit mask of odd first pairs satisfying both J1 and J2, where p is the scalar pattern. This table is complete, not probabilistic, and there is no assumption of independence of the quadratic terms. It has only 126 nonempty (pattern,e1,e2) signatures and 15,246 allowed (pattern,e1,e2,o1) tuples per C44 orbit.

Project this exact allow relation onto individual phase rows. A row is retained only if it occurs in at least one allow tuple with its own scalar bit, even rows using their (first,second) moments and odd rows their first moment. Store the entire 16-bit compatible-pattern mask. For each affine parity, take each even-row pair and reject if its signature cannot occur in any shared pattern; otherwise use the shorter odd-row list and binary-search the sorted other odd-row list for the uniquely required XOR syndrome. Check the actual scalar pattern and exact allow bit before the third jet. This enumerates exactly all full splits passing the unchanged binary conditions and J1,J2: a valid split must have both its even rows retained, both odd rows retained, their common scalar pattern in the mask, the computed target syndrome, and its own o1 bit set. Conversely every emitted J2 survivor satisfies all those literal constraints. No pruning by a floating or approximate criterion occurs. Finally verify J3, then the actual signed integer subset polynomial in the whole cyclic C88 group, first mod11 and then exact 128-bit counts (bounded by C(78,39)<2^75).

## 3. Local replay

From the repository root, with ordinary C++17 and BMI2/popcount support:

    cd problems/near-perfect-subset-sums/sims
    python3 central39_odd_moments13.py
    g++ -std=c++17 -O3 central39_reflection_frontier13.cpp -o /tmp/c22a13
    /tmp/c22a13 >/tmp/c22a13.txt
    awk '{s=0; for(i=1;i<=NF;i++)s+=$i; print s,0,1,$0}' /tmp/c22a13.txt >/tmp/c22a35.txt
    g++ -std=c++17 -O3 central39-c11-agent35/lift44.cpp -o /tmp/c44a35
    /tmp/c44a35 </tmp/c22a35.txt >/tmp/c44a35.txt
    g++ -std=c++17 -O3 -mbmi2 -mpopcnt central39-c11-agent35/early_moment88_agent13.cpp -o /tmp/c88a13
    /tmp/c88a13 </tmp/c44a35.txt >/tmp/c88a13.txt

The C22 route produces 842 first-incidence profiles. The existing C44 code yields 90 arrays and 54 prime multiplier orbits. The exceptional orbit is eliminated by the pinned packing certificate; the other 53 give:

| Quantity | Count |
|---|---:|
| Affine parities | 281,018,368 |
| Parities with four nonempty prefiltered row lists | 205,088,930 |
| Cheap even pair tests | 2,319,605,515 |
| Even pair signatures passing | 171,179,104 |
| Indexed odd lookups | 152,665,762 |
| Binary syndrome matches after early masks | 501,125 |
| Exact J1,J2 survivors | 298,870 |
| Exact J3 survivors | 2,592 |
| Mod-11 exact cyclic DP survivors | 0 |
| Full exact survivors | 0 |

All 53 passed, with about 22.4 seconds total measured upper-leaf runtime on this local host (not a platform guarantee). A10's exact survivor counts are recovered without constructing the earlier 23.975-billion opposite-parity row-pair joins. The executable's new source SHA256 is `3edfaf759db786ef25892779b98cb5f3b83faf0fb103e8addf877f0551ef57f5`. Local sorted 54-orbit input SHA256 `184c3e94c1f53265672f2b526b4b62eee73578c8094fd872c20aa033782ca270`; the orbit order can change but the totals are invariant. Use the existing exact proof for the exceptional packing case; no change to the original statement or group assumptions is made. The new general phase-vanishing lemma, early signature relation and even/odd join are original contributions of this checkpoint; the high-bit affine constraints and final tensor identities remain A35/A10 dependencies. No complete original count increment.
