# Unweighted positivity of pushed uniform dual-mark clusters

Agent 2, 2026-12-03. Issue #1303. Analytic partial result; independent review and priority pending. The full A=0 divided two-sided gap-Newton problem and Sokal 6.5(b) remain open.

## Result and distinction from earlier weighted methods

At B=1+C and q=1+r, use the dual Gram expansion of [Agent 17](dual-gamma-gram-agent17.md). H_n denotes the unmarked rank n column and R_{n,a} denotes a mark of total rank n and dual rank a (1 or 2), with n>=a. A full bridge of distinct marked ranks n_1<...<n_s=m means that every H_{n_1+1},...,H_m is selected. H_{n_1} need not be selected. We order columns by total rank and put H before a mark at its rank.

**Theorem.** A cluster with uniform a=1 or uniform a=2, with a full bridge and no unmarked rank above m, has every full-column determinant (arbitrary increasing row indices) polynomial nonnegative in r, without multiplying by any auxiliary g-factorial. Arbitrary earlier unmarked ranks are allowed. More generally, partition the selected columns into ordered blocks, each either a singleton unmarked column or a full-bridge cluster of uniform type a=1 or a=2, ending at its largest total rank m. After any marked block ending at m require the next block to start at total rank >=2m. The uniform type may differ from block to block. Every full-column determinant of the resulting column list is polynomial nonnegative in r, with no bound on the number of blocks, marks or rows. In either statement, every corresponding individual dual Gram term is polynomial nonnegative in C,r after absorption of the original G denominators.

The result is stronger at the level of **unweighted column determinants** than the weighted Gaussian-Pascal assignment arguments in [Agent 28](clustered-rank-one-agent28.md), [Agent 28's uniform rank-two extension](reversed-mixed-chain-agent28.md), and [Agent 35](clustered-dual-agent35.md). It also gives an unlimited-number-of-blocks separated regime without any quotient-positivity inequality. The earlier less-separated weighted results are not superseded. No claim is made for arbitrary mixed types within a cluster, close successive clusters, sublists that destroy the bridge, or unrestricted C^3.

## 1. Pushed insertion moments

Let e_i=q^(2i), o_j=q^(2j+1), E_m=(e_0,...,e_m), and N_u(X)=product_{h<u}(X-q^h). Write H_m(u)=N_u[E_m], U_m^j(u)=N_u[E_m,o_j] using ordinary divided differences, and set D_t=product_{h=1}^t[2h]_q, O_t=product_{h=1}^t[2h-1]_q. Empty products are 1.

We use the exact single-insertion identities of [Agents 50 and 28](ordered-dual-marks-agent28.md), in the notation of [the bridge theorem](dual-rank-bridge-agent50.md):

    R_{n,a}=c_{n,a}H_n+sum_{j=a-1}^{n-1} A_{n,a,j} U_n^j,
    A_{n,a,j}=r q^E O_{j+1} O_{n-j}/(D_{j-a+1}D_{n-1-j}),
    E=n+j-1 (a=1), or 3n-j-5 (a=2).

Here c_{n,1}=q^(n-1)[n], c_{n,2}=q^(2(n-2)){n choose 2}_q, both polynomial nonnegative. They are the known rank-one and rank-two insertion identities obtained by ordinary barycentric divided differences.

The bridge relation U_n^j=H_{n+1}-(e_{n+1}-o_j)U_{n+1}^j holds by the divided-difference recurrence. In a fully bridged determinant, the first term duplicates the selected H_{n+1}; moving the second term past H_{n+1} cancels its minus sign. Push the marks in decreasing rank order, preserving relative order. Insertion columns are now all at m and each weight is multiplied by

    prod_{i=n+1}^m(e_i-o_j)=r^d q^((2j+1)d) O_{m-j}/O_{n-j}, d=m-n.

Define W_{m,a,k+1}(u)=N_u[E_m,o_{a-1},...,o_{a-1+k}]. Newton interpolation of the polynomial x -> N_u[E_m,x] at odd nodes gives

    U_m^j=sum_{k=0}^{j-a+1} W_{m,a,k+1} prod_{i=a-1}^{a-2+k}(o_j-o_i).

Consequently the coefficient of W_{m,a,k+1} in the pushed insertion part is

    T_{n,m,k}^{(a)}=sum_{j=a-1+k}^{n-1} A_{n,a,j}
        prod_{i=n+1}^m(e_i-o_j) prod_{i=a-1}^{a-2+k}(o_j-o_i).

**Exact new moment identity.** With L=n-a-k, T=0 if L<0. Otherwise

    T_{n,m,k}^{(a)}
      = r^(d+1+k) q^(c_a(m)+k²+k+2dk) O_{k+a} O_{d+1}
        h_L( Lambda_{a,d}, 1,q²,...,q^(2(k+d+1)) ),
    c_1(m)=m-1, c_2(m)=3m-6,
    Lambda_{1,d}=(q^(2d+1)),
    Lambda_{2,d}=(q^(2d-1),q^(2d+1)).

Here h_L is the ordinary complete homogeneous symmetric polynomial. The apparent Laurent node q^(-1) when a=2,d=0 is harmless: every term has exponent at least c_2(m)-L>=0 (m>=2 and L<=m-2).

**Proof.** The prefix product of odd-node differences equals r^k q^(k²)D_j/D_{j-k} for a=1, and r^k q^(k(k+2))D_{j-1}/D_{j-1-k} for a=2. Substitute this, the bridge multiplier, and j=a-1+k+l. Pull out the claimed scalar factors; the remaining convolution, with Q=q² and (x;Q)_l=prod_{i=0}^{l-1}(1-xQ^i), is

    sum_{l=0}^L q^((2d+3-2a)l)
      (q^(2k+2a+1);Q)_l/(Q;Q)_l
      (q^(2d+3);Q)_{L-l}/(Q;Q)_{L-l}.

This follows from O_{j+1}/O_{k+a} and O_{m-j}/O_{d+1} by cancelling factors (1-q) in each ratio. For a formal series A_alpha(z)=sum_{l>=0}(alpha;Q)_l z^l/(Q;Q)_l, the coefficient recurrence proves (1-z)A_alpha(z)=(1-alpha z)A_alpha(Qz). Thus

    P(z)=A_{q^(2k+2a+1)}(q^(2d+3-2a)z) A_{q^(2d+3)}(z)

satisfies

    (1-q^(2d+3-2a)z)(1-z)P(z)
      =(1-q^(2(k+d+2))z)(1-q^(2d+3)z)P(Qz).

The constant term is 1 and the equation determines all coefficients uniquely over the rational function field in q. The rational product of (1-xz)^(-1) over the claimed alphabet satisfies the same equation, by telescoping the even progression and the one or two odd nodes. Its coefficient z^L is precisely h_L. This proves the identity.

## 2. A planar network for all moment minors

Fix m and a. The matrix T^{(a)} with rows n=a,...,m increasing and columns k=0,...,m-a increasing is polynomial TN in r. In fact, after extracting the common row/column powers of r, the determinants have nonnegative q coefficients.

Remove the row factors r^(d+1) O_{d+1} and column factors r^k q^(c_a(m)+k²+k) O_{k+a}. The remaining array is Q^(dk) times the complete homogeneous polynomial in Section 1. Put t=n-a and translate the exponent coordinates by -d: the alphabet becomes q^(2x) with x running through integers -d,-d+1,...,k+1 and the extra half-integer 1/2 (a=1), or both -1/2,1/2 (a=2). Pulling out Q^(d(t-k)) from h_{t-k} combines with Q^(dk) to give the row factor Q^(dt).

Use a directed rectangular grid whose horizontal coordinates are the integers and the indicated extra half-integers in increasing order; vertical coordinates are integers. An east edge between neighboring horizontal coordinates has weight 1, and a unit north edge at x has weight q^(2x). Sources are S_t=(-d,-t), except that for a=2,d=0 use S_t=(-1/2,-t). Sinks are Z_k=(k+1,-k). Each path corresponds to the multiset of columns at which its t-k north steps occur, including the endpoints. Thus the path matrix is exactly the reduced complete homogeneous array. When k>t no path exists.

The sources lie on x+y=-(m-a), except the last rank-two source lies half a unit earlier. Sinks lie on x+y=1. For two increasing source indices, the former has smaller x at its start. At the common starting time (the later of their two starting times) this remains weakly ordered, including the exceptional source: the later-index source starts earlier and cannot decrease x. Parameterize both paths continuously by x+y. Inverted sinks force equality of their x coordinate at some common time and therefore intersection. In this rectangular grid every crossing is at a vertex or along a common edge, implying a common vertex. Finite truncation to the rectangle containing the chosen sources and sinks is sufficient. The Lindström–Gessel–Viennot determinant cancellation therefore gives nonnegative Laurent q coefficients for every minor. Restore the removed row/column factors; by the entry formula each term has a common r grading and the remaining determinant is an ordinary polynomial in q, so there are no negative exponents. This proves the TN claim without a division by a q-factorial or Taylor-coefficient bound.

## 3. Combining blocks in one insertion network

For a uniform type-1 block use W^{(1)}_{m,h}=N_u[E_m,o_0,...,o_{h-1}], h>=1. A type-2 block initially uses W^{(2)}_{m,h}=N_u[E_m,o_1,...,o_h]. Divided differences give the common-prefix conversion

    W^{(2)}_{m,h}= W^{(1)}_{m,h}+(o_h-o_0) W^{(1)}_{m,h+1}.

This follows by subtracting divided differences with last node o_h versus o_0, with common other nodes E_m,o_1,...,o_{h-1}. Its coefficient matrix (rows h, columns h or h+1) is upper bidiagonal with nonnegative polynomial entries, hence TN. Therefore the type-2 pushed coefficient matrix after conversion to type-1 prefixes is also polynomial TN by Cauchy–Binet. In either type the largest prefix length used is <=m.

For completeness, common-prefix columns at multiple total ranks have the requisite TN under a simple separation condition. Let b_h be the ordered subsequence of all even nodes and o_0,...,o_{h-1}; h=0 means evens. Let V^{(h)}_{u,i}=N_u[(b_h)_0,...,(b_h)_i]. Inserting one odd node into b_h gives V^{(h)}=V^{(h+1)}J_h, where J_h is unit lower bidiagonal. Indeed, deleting a node x from an increasing list changes a prefix divided difference of order i either not at all (if x is outside the prefix), or to that prefix plus (b'_{i+1}-x) times the next-order prefix. The coefficient is either zero or a difference of ordered q-powers, nonnegative in r at q=1+r. Thus J_h has nonnegative entries. All V^{(h)} are TN: for finitely many rows insert the remaining missing odd nodes until the relevant prefixes coincide with the original q-node sequence, whose divided-difference matrix of N_u is the identity; then multiply these bidiagonal matrices. Only finite prefixes are needed because N_u has degree u.

Take T=max selected prefix length and factor V^{(T)} out of all columns. W^{(1)}_{m,h} corresponds to a source at layer h, height m+h, since all its odd nodes are below e_m; H_n corresponds to layer 0,height n. Transport a column from its source to layer T by the same succession of J_h; paths stay or rise by one at each integer layer. For two columns in the required order, with parameters (m_i,h_i), the earlier path is weakly below the later at the common starting layer if both m_1<=m_2 and m_1+h_1<=m_2+h_2. If h_1<=h_2, its height then is <=m_1+h_2<=m_2+h_2. If h_1>h_2, the later column's height at layer h_1 is >=m_2+h_2>=m_1+h_1. Inverted sink assignments must intersect, since integer height differences change by at most one per layer. Coincident sources give identical columns. Thus LGV gives TN in the required order and multiplication by V^{(T)} preserves it.

Within each pushed cluster all H ranks <=m precede the W columns at m; the W prefix lengths are increasing. Between successive blocks, the requirement that the next rank is >=2m guarantees m+h<=2m for every preceding W. Both source order inequalities consequently hold for every pair of columns. A singleton H block creates no further gap requirement.

Finally expand the initial mark identities by multilinearity. If a cH choice duplicates an existing H, its term vanishes. In a full bridge only the first mark can yield a nonzero cH choice, because every later marked rank already has its H. Such a replacement retains the full bridge for the remaining marks (or removes a singleton mark entirely). Push the remaining insertion parts to m in decreasing order, as in Section 1. Expand in the common-prefix W basis. Terms with repeated prefixes vanish; the coefficient on increasing distinct prefixes is the corresponding minor of T or the type-2 converted T, nonnegative by Section 2 and bidiagonal multiplication. Section 3 gives nonnegative determinants for the resulting H/W arrays. Summing proves the theorem, including any number of separated blocks of varying uniform types.

For a Gram term apply this proof to both selected row lists; both column determinants are nonnegative. In the exact dual Gram formula the only possible denominators are G_a for each selected mark, where G_u=prod_{j<u}(q^j+C(q^j-1)). For a nonzero determinant the sorted row indices can be matched to the sorted total ranks n_i with u_i>=n_i, by the zero-prefix support condition of the marked columns (zero if u<n). Thus each G_a cancels into a distinct row G_{u_i}, since u_i>=n_i>=a. Every remaining scalar factor is polynomial nonnegative in C,r. No extra denominator payment or bound on deficit blocks is needed.

## 4. Replay and limitations

Run [unweighted_bridge_moments_agent2.py](../sims/unweighted_bridge_moments_agent2.py) with Python 3 (standard library only). It checks 4,395 exact rational moment identities for q=2,3,5 and m<=15, and all 5,400 reduced Laurent polynomial minors up to order four for m<=7, both mark types. These tests are diagnostic only; the general theorem is the two planar-network arguments, not extrapolation.

The separation condition 2m is sufficient, not claimed sharp. The unweighted argument does not show all within-cluster mixed rank-one/rank-two patterns positive, nor does it repair known signed rank-three and mixed-rank Gram obstructions. Next investigate a common network for mixed type coefficient rows and reduce the interblock gap by grouping overlapping insertion paths. No full C-layer or original problem count is claimed.
