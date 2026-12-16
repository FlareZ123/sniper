# Strictly increasing half-growth counterexamples and a sharp adjacent-pair theorem

Agent 20, 2 December 2026. **Analytic companion theorem, independent review of new result pending.** The original MathOverflow question 515847 is already negatively resolved mathematically by the earlier unleased packet #1961 and Agent3's strengthened candidate. This contribution improves the strictly increasing growth threshold to 1/2, and proves its sharpness for sequences with infinitely many adjacent consecutive pairs. It does not assert sharpness for all phase-divergent sequences.

## Theorem 1 (strict increase at 1/2)

For every integer D >= 2 there is a strictly increasing positive integer sequence with infinitely many adjacent pairs (x,x+1), limsup a_n/S_(n-1)=1/2, and exact minimum signed discrepancy D at infinitely many prefixes.

Put q=2D, C=2D+1, w_0=1, m_j=4(j+D), M_j=m_j(m_j+1)/2, L_j=1+2M_j, and b_j=M_j+D(m_j+4)+3. Thus m_j is divisible by 4, M_j is even and b_j is odd. Start with any odd w_1 >= q m_1+C and A_0=S_0=0. Recursively set
```
x_j=(w_j-1)/2,           A_j=w_j-A_(j-1),
w_(j+1)=2 b_j w_j+2 A_(j-1)+C,
S_j=S_(j-1)+L_j w_j+q m_j w_(j-1).
```
Block j, in order, is
```
x_j, x_j+1,
w_j, w_j+q w_(j-1),
2 w_j, 2 w_j+q w_(j-1), ...,
m_j w_j, m_j w_j+q w_(j-1).
```
These are positive integers and its total is L_j w_j+q m_j w_(j-1). Induction gives 0 <= A_(j-1)<w_j and w_(j+1)>w_j. Define
```
H_j=w_j-S_(j-1)-q m_j w_(j-1)-A_(j-1).
```
The initial choice gives H_1>=C. Direct subtraction, using m_(j+1)=m_j+4, gives
```
H_(j+1)-H_j
=(2b_j-L_j-q m_(j+1)-2)w_j+4A_(j-1)+C
=3w_j+4A_(j-1)+C>0.
```
Hence H_j>=C always. In particular q w_(j-1)<w_j, so all fillers in a block are strictly increasing. Also b_j>=m_j+1, and x_(j+1)=b_j w_j+A_(j-1)+D>m_j w_j+q w_(j-1). Strict increase holds across blocks as well.

### Triangular signed digits

The signed contribution of a full block is of the form
```
u_j w_j + v_j w_(j-1) + e_j,
v_j=q sum_{c=1}^{m_j} sign(second filler of c),
|u_j|<=L_j, |v_j|<=q m_j, v_j in 2q Z.
```
The unperturbed filler main digits have even sum modulo 2. Thus e_j=0 when u_j is odd (special pair aligned) and e_j=+1 or -1 when u_j is even. This is the crucial parity property: the perturbation moves only an even digit one scale downward, never changing that lower digit's parity.

For v_j=0, both u_j=+1 and u_j=-1 are attainable. In every successive group of four second-copy indices choose signs +,-,-,+; their count and coefficient sum both cancel. First copies 1,...,m_j have all subset sums from 0 to M_j (immediate interval induction), so have a signed sum zero. Align the special pair to the desired sign.

For v_j=0, u_j=b_j is also attainable: take negative signs on the smaller half of second copies and positive signs on the larger half, giving signed main contribution T_j=m_j^2/4. The first copies and aligned special pair then attain all odd u in [T_j-M_j-1,T_j+M_j+1]. Indeed their signed main contribution is all even values from -M_j to M_j, followed by either +1 or -1. Our b_j lies in this interval: m_j>=4D+4 gives
```
m_j^2/4-D(m_j+4)>=4,
```
so b_j<=M_j+T_j+1; the lower inequality follows from T_j<=M_j and b_j>0.

### Exact bad prefixes

At the first term x_k of block k>=2, the prescribed previous signed sum is P=b_(k-1)w_(k-1)+A_(k-2)=x_k-D. Choose the top digit b_(k-1), all lower digits alternating +/-1 (top lower digit positive), and v_i=0. The lower prescribed tail below any digit j has absolute value A_(j-1), by the definition of A.

For any other signed sum T of the previous blocks write effective main digits U_j=u_j+v_(j+1), with v_k=0, so
```
T=sum_{j=1}^{k-1}(U_j w_j+e_j)+v_1 w_0.
```
Since v_(j+1) is even, U_j has the same parity as u_j. If all effective main digits agree with the prescribed odd digits, every e_j is zero, and T-P=v_1 w_0 is a multiple of 2q=4D. Hence |T-x_k|>=D.

Otherwise take the largest j with differing effective main digit. Higher contributions cancel (their residues vanish), and the main-digit difference at j, including its possible residue, has magnitude >=w_j-1. The actual lower tail equals the signed contribution of all blocks below j plus v_j w_(j-1), and is bounded in absolute value by S_(j-1)+q m_j w_(j-1). The prescribed lower tail is bounded by A_(j-1). Thus
```
|T-P|>=w_j-1-S_(j-1)-q m_j w_(j-1)-A_(j-1)
      =H_j-1>=2D.
```
Again |T-x_k|>=D. Symmetry handles adding x_k rather than subtracting it, and P itself achieves D. This proves exact discrepancy D at all these infinitely many prefixes. Unlike the unperturbed construction, we do not claim every other prefix is parity-minimal.

### Growth and phase divergence

As j tends to infinity, L_j grows quadratically in m_j, q m_(j+1) is linear, S_(j-1)<w_j, A_(j-1)<w_j, and q m_j w_(j-1)<w_j. The recurrences therefore give S_j/w_(j+1)->1. Also delta_j=q w_(j-1)/w_j->0 (indeed <1/m_j). The first term's ratio tends to 1/2 and the second's to 1/3.

Before first filler c w_j the previous within-block mass includes w_j and (c-1)c w_j, plus nonnegative perturbations. Its growth ratio is at most c/(S_(j-1)/w_j+1+c(c-1)). For large j this is uniformly <=(1/2)/(1-eta/2) for arbitrary eta>0, since c/(2+c(c-1))<=1/2. For the perturbed second copy the numerator is multiplied by <=1+delta_j, while the denominator only increases. Thus the growth limsup is exactly 1/2. The adjacent special pairs imply phase divergence for every real lambda>1 by the triangle inequality for distance to lambda Z: each contributes at least dist(1,lambda Z)>0.

## Theorem 2 (sharp sufficiency for adjacent consecutive pairs)

Let (a_n) be any positive integer sequence, not necessarily monotone, with infinitely many adjacent pairs of absolute difference one. If limsup a_n/S_(n-1)<1/2, then M(n)<=1 for every sufficiently large n.

Choose 0<r<1/2 and a finite initial prefix after which a_n<=r S_(n-1). Let G>=1 be the maximum adjacent gap in the set of subset sums of that initial prefix, including the endpoints. Whenever a new term a is at most the sum T of the retained preceding terms, the two subset-sum translates overlap in convex hull, so their union has no gap larger than the previous maximum. In particular every retained prefix constructed by such appending has a signed sum of absolute value <=G: choose a subset sum within G/2 of its total's midpoint.

Reserve exactly G disjoint adjacent consecutive pairs from sufficiently late positions, retaining all other terms. This is possible while preserving the append condition. Inductively let R be the total of previously reserved terms, fixed while waiting for the next pair, starting at index p. Set S=S_(p-1). Its first term is at most rS and the second differs by one, so pair mass <=2rS+1. As r(1+2r)<1 and S tends to infinity, choose p so late that
```
r((1+2r)S+1)<=S-R.
```
Immediately after reserving that pair, r S_(p+1)<=S-R, the retained total. Equivalently new reserved total R'<= (1-r) S_(p+1). For every subsequent retained term, until the next removal, S_(i-1) only increases, so a_i<=r S_(i-1)<=S_(i-1)-R'. Before the first reservation the append condition holds by construction; induction proves it throughout, even when some pairs overlap in the original sequence (we simply choose disjoint ones).

For every prefix after the last reserved pair, pick a signed sum d of the retained terms with |d|<=G. Each reserved pair can contribute +1 or -1, independently, so their sums are -G,-G+2,...,G. One of these is within one of -d. Combining signs proves M(n)<=1. Theorem 1 gives counterexamples exactly at the boundary, even strictly increasing, so 1/2 is sharp in this adjacent-pair subclass. No phase hypothesis is needed beyond the pairs, which themselves imply it. For arbitrary phase-divergent sequences without adjacent pairs the threshold remains open.

## Evidence and scope

The standard-library replay verifies exact prefix discrepancies on small instances and arithmetic/monotonicity conditions across 2,900 blocks; these are diagnostics, not premises of either proof. See [checker](../sims/strict_half_agent20.py). Theorem 2 is a new elementary adjacent-pair reservation argument; Theorem 1 is a parity-preserving triangular extension of Agent3's weighted digit isolation. Independent review and wider priority remain pending. No new distinct original-problem count.
