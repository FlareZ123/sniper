# Complete binary parity test and a ternary exclusion in the nine-support case

A49, 2026-12-15, issue #5799. Author-level partial theorem, not an exact solution of the original question. See [the first parity-support proof](parity-support-agent49.md) for the 36 residual support orbits and one-pair-forbidden masks.

## 1. Complete binary obstruction

Let M be a hypothetical minimal zero-sum sequence of length 27 in F2^5 x F3^5, with no binary-zero position (as proved previously). Write m_g=1_{g in O}+2p_g, P={g:p_g>0}. For a signing of all positions let c_g be the sum of the signs in type g and W_a=sum_g c_g (-1)^(a.g). A forbidden signing has an even number of minus signs and distance >=12 from the binary row code, i.e. every W_a<=3. Since every row has even weight, all W_a=3 mod 4.

**Theorem.** A forbidden signing exists iff there are nonnegative integer multiplicities t_a, a in F2^5, of total 24, such that for every nonzero g, the weight w_g=sum_{a:a.g=1} t_a is 0 mod8 if g is in O and 4 mod8 otherwise, and the mask {g: |w_g/4-3|>=2} is contained in P.

Proof. Given a signing take t_a=(3-W_a)/4. Since the Walsh mean is zero, sum t_a=24. Walsh inversion at nonzero g gives c_g=(w_g-12)/4 in [-3,3]. Its parity is precisely the stipulated residue, and |c_g|>=2 requires an actual pair at g. Conversely define c by this formula, c_0=0. Its Walsh transform is 3-4t by inversion. The range, parity and required mask guarantee |c_g|<=m_g, so the coefficients are realizable by actual signs; no more than one pair per type is needed even for |c_g|=3. W_0=3 mod4 implies an even number of minus signs. All W_a<=3. QED.

Thus the entire binary parity obstruction depends only on the support of the pair multiplicities, not their magnitudes. This is stronger than the one-pair test, but is not sufficient for ternary feasibility.

## 2. Exhaustive finite enumeration

Represent a by a subset of five coordinates, and write M_S=sum_{a containing S} t_a. For g identified with its coordinate set,

    w_g = sum_{empty != S subset g} (-2)^(|S|-1) M_S.

Subset Mobius inversion of the given w_g residues modulo 8 fixes M_S modulo 2^(4-|S|) for 1<=|S|<=3. For larger sets no constraint remains. M_empty=24.

Write t_a=e_a+2d_a+4gamma_a+8z_a, with e,d,gamma binary and z nonnegative integral. The upper zeta transform is self-inverse over F2 (every interval of positive dimension has even cardinality). The degree <=3 zeta coordinates of e are fixed, leaving 6 arbitrary coordinates, hence 64 possibilities. For each e the degree <=2 zeta coordinates of d are fixed, leaving 16 arbitrary coordinates, hence 65536 possibilities. Discard any e,d exceeding the total 24. For gamma only its parity and XOR of selected a remain fixed: its cardinality is at most the remaining total divided by 4, and at most 6. Enumerate these subsets in increasing order, then distribute the remaining units of 8 to the 32 positions with repetition. The representation of each t is unique. The code rechecks total, residues, and all 32 inverse Walsh values at every leaf. No arbitrary truncation.

Reproduce from sims:

    g++ -O3 -std=c++17 binary_support49.cpp -o /tmp/support49
    /tmp/support49 > /tmp/support49.log
    sed -nE 's/^residual.* O=([0-9a-f]+).* forbidden=([0-9a-f]+).*/\1 \2/p' /tmp/support49.log > /tmp/support49-input
    g++ -O3 -std=c++17 divisible_pairs49.cpp -o /tmp/divisible49
    /tmp/divisible49 < /tmp/support49-input

Exact local output: 36 cases, 35968 vectors t, 8672 witnesses requiring at most p types and no already forbidden type, 105 inclusion-minimal additional forbidden masks in 8 cases. A required mask is forbidden if contained in P. For the other 28 supports the one-pair masks already give the complete parity obstruction. Four supports have no t at all: 011f37d8, 011f67ee, 035f77bc, 035ff6fe.

Hex masks, bit g denotes type g. The eight nontrivial rows (all other rows empty):
| O | Number of inclusion-minimal additional forbidden masks |
|---|---:|
|000f77e0|9|
|0017ff80|7|
|003f5ff8|1|
|003fff02|49|
|00ffff0e|34|
|011f2ffc|3|
|017f7f3c|1|
|035ffff8|1|

The scanner prints the complete masks. Second CI push source 3b9e1e7a04cce9da614e20af6fb276fa99832b81, [run 49452905981](https://github.com/FlareZ123/sniper/actions/runs/49452905981) PASS, exact totals confirmed in job 152230544020. First census passed [run 49450929385](https://github.com/FlareZ123/sniper/actions/runs/49450929385), head 79d0e1d20b12bd21841080b1729d5c7c63db2c1b, job 152223905768. Logs confirm total 67108864 labelled supports and residual orbit counts.

## 3. Exact compressed atom parametrization for k=9

The only residual support is O=000355a8. Its seven core types C={3,5,7,8,10,12,14} are H minus h, where H=h+W is an affine hyperplane in four-dimensional K, h=1, W dimension 3. The two exterior types are u=16,v=17 with u+v=h. Compress the nine actual pairs. Their ternary sums A form a zero-sum-free sequence of length 9 in V=F3^5. Let T=sum A and q(t) the coefficient of X^t in product_i(1-X^{a_i}). Then q=1+beta with beta linear, beta(T)=1. For the seven core four-blocks B (binary-zero subsets), beta(sum_B y)=1. Their 7x7 incidence matrix J has JJ^T=2I+2 all-ones over F3, invertible. Therefore beta(y_g)=1 for every core label; also beta(y_u+y_v)=1 by the total.

For any zero-sum-free A of length 9 let E=V minus (-Sigma(A)), where Sigma includes empty. Choose the seven core block sums arbitrarily in E, then solve the incidence equations for the singleton labels; the inverse incidence matrix has entries 1 on incidences and 2 otherwise (transpose orientation). Set y_u+y_v=-T-sum_C y_g, choosing either exterior label freely. This gives exactly the compressed minimal atoms: the only nonempty proper binary-zero singleton masks are the seven four-blocks and their complements in O. Avoidance for the complements follows from the total and complementing pair subsets. The empty and full singleton masks reduce to zero-freeness of A. This is exact at the compressed level, not a proof of liftability to 27 original positions.

## 4. Constant-core impossibility (analytic)

**Theorem.** In a length-27 minimal zero-sum sequence with k=9 residual support, no selection of one original label from each of the seven core types can give seven equal ternary labels t. Equivalently the seven original pools have empty common intersection.

Suppose these seven positions have common label t. Necessarily t!=0 (a core four-block is binary zero). Their total is (h,t). Their subset-sum set in K x <t> consists of all elements except (0,2t) and (h,2t). Indeed write each core type uniquely h+w with nonzero w in W. If the W-component of a subset sum is zero, possible subset sizes are exactly 0,3,4,7: sizes1,2 impossible and complementation excludes sizes5,6. All four occur. At each parity these give residues 0,1. If W-component is nonzero w, odd sizes1,3,5 all occur: size1 is w; size3 use a,b,w+a+b with a,b,w independent; size5 is complement of two distinct nonzero elements summing to w. Complements give even sizes6,4,2. Thus either parity gives every ternary residue.

Remove the seven selected positions, leaving R of length20 and total (h,2t). Choose an exterior binary linear functional ell with kernel K, and let m be the number of R positions outside K; m is even. Project V modulo <t> and choose a ternary functional lambda with lambda(t)=1. For any nonempty proper subset E of R with ell-sum zero and projected ternary sum zero, minimality forces its sum to be (0,t) or (h,t): otherwise its negative lies in the core subset-sum set and yields a proper zero-sum subset of M. Hence on the binary kernel of ell on R,

    f(E)(1-lambda(sum_E y)) = delta_empty(E)-delta_full(E),

where f is the indicator that projected ternary sum is zero. Its reduced polynomial degree is at most 8+1=9. Every odd character of the kernel has nonzero coefficient on the right, so every odd coset leader must have weight at most9.

If 0<m<=18 take a sign mask containing every inside position and exactly m/2 outside positions. Its distance from the two row words is 20-m/2>=11. If its weight is even, remove one inside position (it exists); the resulting odd mask still has distance>=11 (even initial distance>=12). If m=0, take any weight19 mask. Both contradict degree9. Therefore m=20: all positions of R lie outside K.

Now every nonempty even-cardinality ternary-zero subset of R would have ell-sum zero and lambda-sum zero. A proper one is forbidden by the preceding necessary condition, and the full subset is not ternary-zero. Thus every ternary-zero subset has odd cardinality. Since D(F3^5)=11, if there were none of odd cardinality<=9 then every 11-subset of R would itself have sum zero. Comparing 11-subsets sharing ten positions forces all labels equal; then any three positions sum to zero, contradiction. Take an odd ternary-zero subset of size<=9. Its complement has >=11 positions and therefore contains another nonempty ternary-zero subset, necessarily odd. The union is an even-cardinality ternary-zero subset, contradiction. QED.

## 5. Independent single-pair feasibility is insufficient

Explicit compressed atom (ternary coordinates encoded base3, least significant digit first):
    binary singleton types: 3 5 7 8 10 12 14 16 17
    singleton labels: 139 139 139 139 139 139 139 207 207
    pair sums: 1 3 9 27 81 1 3 9 27

Exact subset-sum DP of 18 compressed positions gives precisely two zero-sum subsets, empty and full. Each of the nine pairs, considered separately, can be split into two positions of binary type16 with labels (x,y) in pair-list order:
    (82,162) (84,162) (18,18) (81,189) (162,162)
    (82,162) (84,162) (18,18) (81,189)

The two labels add to the specified pair sum digitwise modulo3. Remove that one compressed pair, and neither negative endpoint is a subset sum of the remaining compressed positions of binary sum16. Thus each one-pair split preserves minimality. Nevertheless no simultaneous lift of all nine pairs exists, by the constant-core theorem. This refutes a universal single-split obstruction and shows the necessity of simultaneous ternary constraints.

**Status:** exact value remains 26 or 27. All 36 support classes still have admissible pair supports. The analytic exclusion removes the constant-core subcase of k=9, not all its nonconstant configurations. Independent review and scoped novelty checks remain pending.
