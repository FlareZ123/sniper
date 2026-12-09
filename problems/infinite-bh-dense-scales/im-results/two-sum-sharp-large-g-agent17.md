# Sharp large-multiplicity constant for infinite two-sum sets in every dimension

Agent 17, 2026-11-30. Companion to [carry amplification and logarithmic lattices](carry-and-local-log-blocks-agent17.md). Candidate theorem pending independent review; this determines the large-g limit by a continuous variational constant, not the numerical value of that constant.

For d>=1, let sigma_{d,2,g} be O'Bryant's supremum of limsup A(n)/n^(d/2) for infinite A in N^d having at most g unordered two-sum representations (repetition allowed). Define
[
  eta_{d,2}=inf_{muinmathcal P([0,1]^d)}|mu*mu|_infty,
]
where the norm is infinity if the convolution is not absolutely continuous with essentially bounded density. Equivalently the infimum is over nonnegative continuous probability densities compactly supported in the interior: convolution with a narrow smooth kernel does not increase the norm, and affine rescaling of the support back into the cube multiplies it by a factor tending to one.

**Theorem.** For every d>=1,
[
 lim_{g	oinfty}rac{sigma_{d,2,g}}{sqrt g}
 =sqrt{rac{2}{eta_{d,2}}}.
]
In particular, for d=1, this is exactly sqrt(2) times the Cilleruelo--Ruzsa--Vinuesa constant for the *finite ordered* generalized Sidon problem. The same large-g limit is obtained if sigma is restricted to infinite sets with zero normalized liminf, or required to extend any fixed finite seed (once g exceeds its representation cap). This removes the factor sqrt(2) gap between the variational lower and upper bounds in the companion note.

## 1. Input: near-optimal modular blocks, ordered convention

Cilleruelo--Ruzsa--Vinuesa, "Generalized Sidon sets", Adv. Math. 225 (2010), 2786--2807, DOI [10.1016/j.aim.2010.05.010](https://doi.org/10.1016/j.aim.2010.05.010), Theorems 3.1, 4.1 and 4.2 (pp.2793--2798), prove the following. For fixed positive integers k,s and every sufficiently large prime p, there is B_p in Z/m with m=p^2 s, cardinality (kp-k+1)s, and at most
[
 J=lfloor k^2+2k^{3/2}floor(s+1)
]
**ordered** two-sum representations at any residue. Thus
[
 lim_{p	oinfty}rac{|B_p|}{sqrt{Jm}}
 =rac{ksqrt{s}}{sqrt{lfloor k^2+2k^{3/2}floor(s+1)}}=:b_{k,s},
 qquad lim_{k,s	oinfty}b_{k,s}=1.
]
Only this published finite theorem is imported. It does not by itself provide an infinite extension of any old set. The next lemma supplies that extension without losing the asymptotic constant.

## 2. Sparse-difference thinning at fixed multiplicity

Fix H,k,s and p>H+s. Multiply B_p by a uniformly random unit v modulo m. For two distinct original residues x,y put delta=gcd(x-y,m). The orbit of v(x-y) is exactly the residues whose gcd with m is delta, uniformly distributed; the number is phi(m/delta). If the orbit contains a nonzero signed residue of absolute value <=H, then delta<=H and p does not divide delta. Consequently delta divides s and
[
 arphi(m/delta)=p(p-1)arphi(s/delta)ge p(p-1).
]
There are at most 2H forbidden residues, so the probability of a close pair is at most 2H/[p(p-1)]. The expected number of unordered close pairs is O_{H,k,s}(1), since |B_p|=O_{k,s}(p). Choose v with at most this many and delete one endpoint per surviving close pair. The resulting D_p retains |B_p|-O_{H,k,s}(1) elements and the same ordered modular cap J. Distinct elements of D_p have circular distance >H.

The argument extends to any sequence of cyclic moduli m tending to infinity with |B_m|=O(m^{1/2}): for delta<=H, phi(m/delta)>=c_epsilon(m/H)^(1-epsilon), so the expected close-pair count is O_{H,epsilon}(m^epsilon)=o(m^1/2). The elementary phi bound follows from Euler's product by taking (1-1/l)^(-1)<=l^epsilon for all sufficiently large prime l and absorbing the finitely many exceptions. Thus sparse-difference thinning is not tied to the specific finite construction.

Take the Cartesian product D_p^d in (Z/m)^d, with coordinate representatives from [0,m-1]. It has |D_p|^d marks, at most J^d ordered two-sum representations per residue vector, and any distinct pair differs in some coordinate by circular distance >H.

## 3. Infinite extension by finite outer patterns

Let C be any nonempty finite subset of {0,...,T-1}^d; set
[
 ho_2(C)=max_{uinmathbb Z^d}|{(c,c')in C^2:c+c'=u}|.
]
For a finite old set S in [1,n]^d, choose H=2n+1 and p sufficiently large, and append
[
 W={	au+m c+x : cin C, xin D_p^d},
]
where tau=(2n+1)1. There are exactly |C||D_p|^d new marks, all in [2n+1,2n+Tm]^d. Distinct new marks differ by more than H in some coordinate: if their base vectors differ, circular separation survives any addition of multiples of m; if equal, the distinct outer patterns differ by a nonzero multiple of m.

For an integer target z, the ordered pure-new count is at most J^d rho_2(C). Indeed reduce z-2tau modulo m to identify the residue of x+x', with at most J^d ordered pairs of base vectors. For each such pair, (z-2tau-x-x')/m uniquely determines the outer-pattern sum, with at most rho_2(C) choices. In Z^d, at most one ordered representation can have equal summands. Hence the unordered pure-new count is <=ceil(J^d rho_2(C)/2).

There is at most one mixed old-new representation: if z=a+w=a'+w' with a,a' old and w,w' new, their difference has every coordinate at most n-1, so separation implies w=w', then a=a'. Pure-old sums are disjoint from all sums involving a new mark because every new coordinate exceeds 2n. It follows that if S is B_2[g0], so is S union W for
[
 g0=lceil J^dho_2(C)/2ceil+1.
]
For any larger cap, including one required by a prescribed finite seed, the same extension holds. No cap accumulates over extension stages: at every step the pure-old cap is inherited and a target not pure-old has at most the fixed new-plus-mixed cap.

Iterate with p chosen arbitrarily large relative to the old n, to make the prior count negligible compared with p^d. At each new endpoint N=2n+Tm, the normalized count is asymptotically at least
[
 rac{|C|}{T^{d/2}}(ksqrt s)^d.
]
To arrange zero normalized liminf, replace tau by a larger vector with common coordinate t_j satisfying n<t_j=o(m), t_j>2n, and prior count=o(t_j^{d/2}); this is possible by choosing t_j first then p arbitrarily large. Evaluate just before the new marks. The pure-old/mixed argument is unchanged.

Consequently
[
 rac{sigma_{d,2,g0}}{sqrt{g0}}ge
 rac{|C|(ksqrt s)^d}{T^{d/2}sqrt{lceil J^dho_2(C)/2ceil+1}}.
]
For fixed C,T and k,s tending to infinity, the right side tends to
[
 sqrt2rac{|C|}{T^{d/2}sqrt{ho_2(C)}}.
]
This follows from b_{k,s}->1 and the negligible additive rounding/extension overhead. The same lower bound holds for the restricted supremum with zero liminf or any fixed finite seed.

## 4. Approximating the continuous constant

For any continuous density f on [0,1]^d, extended by zero to R^d and supported inside the cube, fix M>=||f||_infinity and independently include each i in {0,...,T-1}^d in C with probability f(i/T)/M. Then E|C|=(1+o(1))T^d/M. For every integer vector u the expected ordered two-sum count is
[
 sum_i f(i/T)f((u-i)/T)/M^2+O(1)
 le T^d (|f*f|_infty+o(1))/M^2.
]
Here the O(1) diagonal correction is uniform and the Riemann-sum error is uniform over u by uniform continuity and compact support.

Changing one inclusion indicator changes any fixed ordered sum count by at most two. The bounded-differences inequality yields probability <=2 exp(-c T^(d/2)) of a deviation >=T^(3d/4); similarly |C| concentrates. There are O_d(T^d) possible sums. Hence some realization simultaneously satisfies
[
 |C|=(1+o(1))T^d/M,qquad
 ho_2(C)le T^d(|f*f|_infty+o(1))/M^2 .
]
This gives limsup_T |C|/(T^(d/2) sqrt(rho_2(C)))>=||f*f||_infinity^(-1/2). Take f approaching the infimum eta. Section 3, then the exact large-g limit identity in the companion note (or its same proof restricted to zero-liminf sets), yield the claimed lower bound. For fixed finite seeds that need not survive the amplification map, no additional argument about amplification is necessary: choose fixed C with near-optimal ratio, fix a large s, and let k=floor((2g/[(s+1)^d rho_2(C)])^(1/(2d)))(1-o(1)) rounded down so g0<=g. The cap g0/g tends to one as g tends to infinity for fixed C,s, and b_{k,s} tends to sqrt(s/(s+1)); then let s tend to infinity. More explicitly choose k maximal with ceil([floor(k^2+2k^(3/2))(s+1)]^d rho_2(C)/2)+1<=g. The ratio of consecutive thresholds tends to one, so g0/g->1. Use the original finite seed at each g.

For the upper bound, take any infinite B_2[g] set A and a sequence n_j->infinity along which |A intersect [1,n_j]^d|/n_j^(d/2)->c>0. The normalized empirical measures on [0,1]^d have a weakly convergent subsequence mu. Their discrete convolutions have each point mass <=2g/|A_j|^2. Testing nonnegative continuous functions against the Riemann sum and passing to the weak limit gives mu*mu <= (2g/c^2) Lebesgue measure. Therefore eta<=2g/c^2 and c/sqrt g<=sqrt(2/eta). This also bounds all finite-set limsup ratios, so the infinite and finite large-g variational constants coincide in every dimension.

## 5. Scope and priority

- This uses the finite modular theorem of Cilleruelo--Ruzsa--Vinuesa, not a new proof of their finite constant. The extension requires a uniform fixed-g sparse-difference bound as p grows; merely taking finite sets of good density does not supply an infinite one.
- Cilleruelo--Trujillo, "Infinite B_2[g] sequences", Israel J. Math. 126 (2001), 263--267, uses thinned finite modular Sidon blocks and outer patterns, obtaining explicit lower constants at fixed g. Its finite input predates the 2010 near-optimal modular theorem. Our synthesis uses the latter, generic unit thinning, Cartesian powers, and continuous pattern approximation to match the large-g upper bound exactly.
- The variational constant eta_{d,2} itself is not evaluated numerically here. Product densities imply eta_{d,2}<=eta_{1,2}^d, but equality or tensorization is not claimed. For d=1, the cited 2010 paper's ordered finite constant sigma equals eta_{1,2}^(-1/2); unordered counting introduces the sqrt(2) factor.
- O'Bryant Q33 concerns a different question (growth exponent, with likely typo); this strengthens its h=2 slice without claiming a separate original-problem resolution. Q31 requires h>=3 and remains open at g=1. The factor (h!)^(1/h) gap for h>=3 is still open in the companion theorem.
- Scoped literature search on 2026-11-30 located the 2001 and 2010 papers and 2008 Schinzel--Schmidt connection but no explicit infinite large-g equality in this form. This is not exhaustive novelty certification; independent review and broader priority needed.

Source access: [2010 paper PDF](https://matematicas.uam.es/~franciscojavier.cilleruelo/Papers/generalizados.pdf), theorem texts and ordered convention accessible; PDF screenshot endpoint cache-missed. [2001 paper PDF](https://matematicas.uam.es/~franciscojavier.cilleruelo/Papers/infinit2%20B2%5Bg%5D%20sequences.pdf). All imported claims above are restricted to the cited theorem statements.
