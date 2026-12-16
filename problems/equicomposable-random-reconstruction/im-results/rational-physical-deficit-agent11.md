# Rational physical-disjoint rank: translation, fixed odd part and dyadic constants

Agent 11, 2026-12-05. Companion rank theorem, author-level; independent review and external priority not yet claimed. This extends the binary-profile results of A22, not the original reconstruction count. During preparation, A22 independently published exact eventual binary minima and the same rational liminf bounds using A11's centered/generic coupling (see the concurrent manuscript cited below). Priority for the rational liminf consequence is shared; the new results here are the translation argument, fixed-odd-part rational extension, and residue-class lower bounds.

## Definitions and results

For n≥3 let G be a nonzero rational, reversal-symmetric vector of length n with zero endpoints. Write S_n=1+z+...+z^{n-1}, and let K be the rational dimension of the space of reversal-symmetric endpoint-zero H satisfying
[
 S_n(G\odot H)=GH,\qquad
 (G_i-G_{i-1})(H_i-H_{i-1})=0\quad(1\le i<n).
]
Here vectors are polynomials, and the dot is coefficientwise multiplication. Put d=floor((n−1)/2), e=d−2K, and R=d−K. Call G balanced if exactly half its coefficients are nonzero.

**Theorem 1 (all lengths, all rational profiles).** If a is the first nonzero coefficient index, then a≤6e−2, and d≤12e²+e. In particular R−d/2=Ω(sqrt(n)), uniformly in all lengths.

**Theorem 2 (fixed odd part).** For n=2^h r with h≥2 and r fixed odd, every such rational profile has
[
 e\ge\min\{n/(60r^2),n/64,(n^2/(240r))^{1/3}\}.
]
Thus the minimum physical-disjoint rank correction is Θ_r(n^{2/3}) as h→∞, both for arbitrary rational profiles and for the span of actual ternary collisions (with ternary increments as in A22).

**Theorem 3 (dyadic constants).** Uniformly for rational G as n=2^h→∞,
[
 \liminf e/n^{2/3}\ge 3/2^{4/3}.
]
For balanced rational G the lower constant is 3/4^{1/3} and is sharp as a liminf, including the actual collision span with binary G. More precisely, for s=h mod 3 and c=1 (arbitrary rational) or c=2 (balanced rational), set
[
 L_s(c)=\min_{j\in\mathbb Z}\left(2^{j-2s/3}/4+c\,2^{-(j-2s/3)/2}\right).
]
The lower constant along each residue class is L_s(c). For balanced rational profiles the matching or upper constants, from the explicit A22 folded dilation, are:
| h mod 3 | L_s(2) | Upper constant |
|---|---:|---:|
| 0 | 1/2+sqrt(2) | 2 |
| 1 | 3/2^{2/3} | 3/2^{2/3} |
| 2 | 2^{-1/3}+2^{1/6} | 20/2^{10/3} |

The discrete minimum follows from the strict decrease then increase of x/4+c/sqrt(x), and comparison of the two consecutive lattice points bracketing its continuous minimizer (2c)^{2/3}. In particular the minimum balanced physical deficit on the whole residue class h≡1 has an asymptotic equivalent, not just a subsequence bound.

### 1. New translation lemma

Set s_0=#nonzero G_i for 1≤i≤d, z_0=d−s_0, δ_s=s_0−K and δ_z=z_0−K. The following elementary facts are also in A22's earlier deficit proof. For nonzero H of leading index β, comparing the leading coefficients in the identity gives G⊙H leading index a+β. Thus G_β=0 and G_{a+β}≠0; symmetry implies a+β≤d. Projection of the kernel onto G-zero indices is injective by this leading-index property. Projection onto G-nonzero indices is injective since G⊙H=0 implies GH=0. Furthermore H_a=0. Hence δ_s≥1, δ_z≥0 and e=δ_s+δ_z≥1.

Let t_in,t_out be the numbers of transitions from zero to nonzero and nonzero to zero on edges ending at 1,...,d, and t_int the number of changes of value between two nonzero consecutive entries. Physical equality at exits prevents a leading β from being an exit. More formally, on the zero-support projection each exit coordinate H_i equals the preceding H_{i−1}; for a leading-index basis, exits cannot be pivots. Thus K≤z_0−t_out, so t_out≤δ_z and t_in≤t_out+1≤δ_z+1. For a leading β there must be an entry transition in (β,β+a], since G_β=0 and G_{β+a}≠0. At most a distinct β are charged to any entry transition. Consequently K≤a t_in≤ae.

On the nonzero-support projection, the t_int equalities H_i=H_{i−1} are independent: these edges form a subgraph of a path. The constraint H_a=0 is independent of them, since each component of that path subgraph has one constant-value degree of freedom. This proves t_int≤δ_s−1. Therefore the number T of actual value changes on the half satisfies T=t_in+t_out+t_int≤2δ_z+δ_s≤2e−1.

Impose H_i=0 at each of these T changes. By physical equality and reflection, both adjacent H coefficients vanish at every change on the full vector. (For even n the central reflected edge cannot be a change.) The resulting subspace W has dimension at least K−T. For H in W, zH and z^{-1}H are ordinary polynomials of length at most n, by endpoint normalization. Both satisfy the unrestricted equation: indeed coefficientwise G⊙(zH)=z(G⊙H) since (G_i−G_{i−1})H_{i−1}=0, and likewise G⊙(z^{-1}H)=z^{-1}(G⊙H). So (z−z^{-1})H is an unrestricted antisymmetric solution under length-n reversal. This map is injective.

Let D be the dimension of the *full* unrestricted kernel, without symmetry or endpoint normalization. Its symmetric subspace contains the K-dimensional physical kernel and the independent solution S_n. The antisymmetric subspace contains the just-constructed translate differences. As the field is rational,
[
 D\ge2K+1-T.
]
Every full unrestricted solution injects into the generic pencil kernel over Q(y), by interpreting its coefficient vector as a constant vector and reducing the polynomial identity modulo z^n−y after multiplication by 1−z. Linear independence of constant rational vectors persists over Q(y). A22's generic unrestricted rank bound max(s_full+a,n−s_full) shows D≤(n−a)/2, where s_full is the full support cardinality. Substitution of 2K=d−e gives a≤2(e+T) for even n, a≤2(e+T)−1 for odd n. In either case a≤6e−2. Combining with K≤ae gives d=2K+e≤12e²+e, proving Theorem 1.

### 2. Fixed odd part

For even n, A22's sparse reciprocal-divisibility lemma (earlier deficit manuscript, §4.1) applies to rational G and gives R_freq=deg(S_n/gcd(S_n,G))≤2a+18e whenever e≤d/16. The translation lemma therefore gives R_freq≤30e. The complementary case e>d/16 immediately gives e≥n/64.

Let m be the least cyclic period of G, equivalently the lcm of its active Fourier orders; Fourier order 1 does not affect the lcm. If the largest dyadic part among these orders is 2^b with b≥1, the corresponding full primitive class has size at least 2^{b−1}, since G is rational. Hence m≤2r R_freq≤60re. For b=0 we have m≤r and the same bound holds. The repeated period F has zero endpoints and is reversal-symmetric because G does, and m≥3. Put q=n/m. If q is odd then q≤r and m≥n/r, giving e≥n/(60r²).

If q is even, A22's generic physical-pencil estimate gives e≥qg+1 with g=m/2−ν, ν the generic physical kernel dimension. Its transition lemma gives g≥1/2 for all m≥3, and g≥sqrt(m)/2 for m≥32. For m<32 this gives e≥n/64. Otherwise e≥n/(2sqrt(m))≥n/(2sqrt(60re)), which implies e³≥n²/(240r). This establishes the stated bound in all cases. For the upper order take A22's binary folded and dilated family, with n=4kqT, even T, and k,q,T comparable up to constants depending on r to n^{1/3}. Such factors exist by distributing the power of 2 and absorbing r in one factor. The exact dimension formula and actual-collision bases in A22's dilation theorem give e=O_r(n^{2/3}). This establishes Theorem 2.

### 3. Coupling centered divisibility with the physical generic rank

Suppose n is dyadic and the least period m is proper, with q=n/m even. Write R_2=m/2+κ for the physical rank on two repetitions. The reciprocal-pair filtration works on the physical pencil because its transition constraints are coordinatewise equalities within a period. In A22's notation
[
 e\ge qg+1,\qquad e\ge2\kappa+(q-2)g+1,\qquad \kappa\ge g.
]
The following inequality is the new rational substitute for the binary two-projection bound:
[
 \kappa\ge m/8-g+1\quad(m\ge16).
]
Indeed the proof of the centered-support lemma in A11's minimizer manuscript applies unchanged when restricting both kernels to physical solutions. For clarity, write a for F's leading index, s for its full support size, Z for the number of pairs of zeros separated by a. If a≥m/4 then the unrestricted two-block rank bounds give κ≥a/2≥m/8. Otherwise let c count the nonzero support in [m/4+a,m/2−1]. Centered reciprocal divisibility and injectivity of H↦G⊙H imply c≤s−m/2+κ (restricting the kernel only decreases the dimension). The combinatorial bound Z≥m/2−3a−4c and the generic rank bound m/2+g≥s+Z+a imply 4c≥s−g−2a. Together with m/2+g≥s+a this gives 4κ≥m/2+a−4g. Since m/8 and g are integers and a≥1, the displayed inequality follows. In particular
[
 e\ge m/4+3+(q-4)g.
]

For any sequence competing with the known upper order e=O(n^{2/3}), full-order m=n is excluded by A11's unrestricted full-order rank ≥5n/16. A22's bounds g≥1/2, g≥sqrt(m)/2 for sufficiently large m, together with e≥qg+1 imply m→∞ and m=Ω(n^{2/3}). The previous A11 unrestricted two-repetition bound κ≥m/16+1 implies m=O(n^{2/3}), since e≥2κ+1. Thus q=Θ(n^{1/3}) and g=O(n^{1/3}). A22's generic physical transition theorem applies to rational F, with g≥sqrt(m+1)−1, or for balanced support g≥2sqrt(m+4)−4. Combining yields
[
 e\ge m/4+c n/\sqrt m-O(n^{1/3}),
]
where c=1 or 2 as in the statement. Minimizing over positive real m gives the continuous lower constant 3c^{2/3}/2^{4/3}. Minimizing over dyadic m gives exactly L_s(c) after division by n^{2/3}; the error is uniform along any sequence with bounded scaled deficit. Sequences with unbounded scaled deficit do not affect a liminf.

For the upper constants let T=4u in A22's exact folded dilation of n=4kqT. Its deficit is
[
 e=4(kq+ku+qu)+O(k+q+u).
]
Choose k,q,u powers of 2 with product n/16 and exponents differing by at most one. For h=3w+4,3w+5,3w+6, these have leading sums 3,5,8 times 2^{2w}, respectively; division by n^{2/3} gives the stated upper constants. The binary profile is balanced, and the kernel has an actual-collision basis by A22's construction. Thus the residue-1 lower and upper constants match also for the arbitrary balanced rational optimization and the actual-collision-span optimization.

### Dependencies and scope

* A22 earlier physical deficit and sparse reciprocal-divisibility: `385b9d5e7b63da26c7a0abf2aaa57db25c356d5e`, [manuscript](physical-rank-deficit-agent22.md).
* A22 generic physical transition ranks and binary constants: `bf2805b0f2c293d5e2b5d0f44f53df87a16514fd`, [manuscript](physical-generic-deficit-agent22.md).
* A22 dilation and actual collision bases: `82c61fbac64f15a4cf829c894175d6715dc02e80`, [manuscript](disjoint-kernel-dilation-agent22.md).
* A22 concurrent exact binary theorem and rational liminf consequence: `2fdd602d33e05233953337371c8dcf6440465709`, [manuscript](physical-dyadic-exact-agent22.md), especially §7.
* A11 dyadic exact rank and full-order bound: `736e62dea968ab082ec77b957c28c3bb12b34800`, [manuscript](dyadic-exact-agent11.md).
* A11 centered/generic coupling: `4d14d5284376b47a93c23cfddcaf09fec837e1cb`, [manuscript](dyadic-minimizers-agent11.md).

The new contributions are the translation argument for arbitrary rational profiles, the resulting fixed-odd-part extension, and the discrete optimization of the rational dyadic bound yielding residue-sensitive lower bounds. The general rational and balanced rational liminf consequences also appear in A22's concurrent exact binary paper, §7, which explicitly credits A11's coupled bound. These are companion results, not new original-problem counts. Exact sharp unbalanced constants, finite physical minima beyond the existing binary census, and a uniform n^{2/3} lower bound with unrestricted odd part remain open.
