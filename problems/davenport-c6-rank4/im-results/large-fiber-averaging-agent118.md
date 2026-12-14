# Large constant fiber: parity-slice averaging excludes the near-critical mass

Agent 118, 2026-12-14. Author-level uniform partial theorem, not an original solution count.

## Statement

Use the family-B notation of [A112](interior-coset-four-exterior-agent112.md): p>=5 is prime, an atom of length 8p-2 in F2^4 x Fp^4 has twelve binary types g=4,...,15 with odd actual multiplicities n_g=2m_g+1, total pair mass 4p-7. Let H be a hyperplane containing all actual labels outside a nonempty marked set E of types. Put m=sum_E m_g. If m<=2p-5 and some g in E has mass m_g in {p-1,p}, then its projections modulo H cannot be constant nonzero.

In particular, at mass p in a bad cross-row or two-plus-one triple, the two-active mass pattern (p-1,1,0) is impossible: the full-profile saturation in A112 forces constant nonzero projection on the large active type, even if the mass-one type is not constant. Together with [the earlier one-active exclusion and fourth-layer reduction](one-active-triple-and-blocks-agent118.md), this leaves only the two-active mass-p patterns with both masses >=2, and the all-active critical two-plus-one ratio branch. This removes one of the explicit previously open boundary cases.

## 1. Balanced interior character and degree budgets

Let I be the actual interior positions (types outside E), and let A be the binary matrix of those positions. Choose a subset S consisting of m_i actual positions from each interior type i, so its weight is L=4p-7-m. For h in H, let

    F_b(h)=|ker A|^(-1) sum_{z:Az=b} (-1)^(S.z) product_{j=1}^3 [1-(h_j+sum_i z_i h_{ij})^(p-1)].

Define this for every b in F2^4, with an empty sum giving zero. As in A112, F_0(0)=c=1/|ker A|!=0. A nonempty proper marked selection with quotient sum zero, binary sum b and H-sum h has F_b(h)=0; the full marked selection, with binary sum b_full and H-sum h_full, has F_{b_full}(h_full)=(-1)^L c.

For each binary functional w, let W_w denote its actual interior rowword and let G_w=# of interior *types* supported by w. Because all interior multiplicities are odd and S is balanced, |S xor W_w|=L+G_w. Expansion of the zero-sum indicator in Boolean Fourier characters, and expansion of the binary coset indicator by orthogonality over all sixteen w, therefore gives

    F_b(h)=sum_w (-1)^(w.b) P_w(h),    deg P_w <= d-G_w,
    d=3(p-1)-L=m-p+4.

If d-G_w<0 then P_w=0. This representation works even without assuming A has full rank: inserting the sixteen-character formula for 1_{Az=b} into the displayed sum produces a common nonzero factor 2^(rank A-4), absorbed in P_w. The degree bound comes from total degree <=3(p-1) in h and the Boolean variables before multilinearization. Since F_0(0)!=0, d>=0; the hypothesis gives d<=p-1.

## 2. Average over a pool of 2p-1 positions

Suppose all projections of type g are the same nonzero value. Scale the quotient coordinate to make this value 1. Choose a fixed pool of n=2p-1 of its actual positions, possible since m_g>=p-1. Let the leftover variables z_j index **all actual positions of the other marked types**, but not any extra positions of g. Write their projections t_j and H components h_j. Let a be one further Boolean variable representing the parity of the number of chosen pool positions.

For every (a,z), there is exactly one k in [0,2p-1] of parity a such that k=-sum_j t_j z_j mod p. Average F_b(h) over all k-subsets of the pool, where b=a g+sum_j z_j g_j in F2^4 and h is the H-sum of the chosen pool and leftover positions. This average exists over Fp: binom(2p-1,k) is never divisible by p, as follows directly from (1+T)^(2p-1)=(1+T^p)(1+T)^(p-1) in Fp[T].

Crucially, averaging a polynomial of degree D<=d<p in h gives a polynomial in the leftover z variables of degree at most D, independent of a. To see this, expand in the Boolean pool selection indicators x_i. After multilinearization, the coefficient of a monomial in j distinct x_i has degree <=D-j in z. Its average is

    binom(k,j)/binom(n,j) = (k)_j/(n)_j,

where (u)_j is the falling factorial. All denominators (n)_j are nonzero since n=-1 mod p and j<=p-1. Substituting k=-sum t_j z_j modulo p shows that the average monomial is a degree <=j polynomial in z, independent of the chosen parity representative k. This proves the claimed total-degree bound without a geometry or constant-label assumption on the H-components.

Thus the averaged function on (a,z) has the representation

    T(a,z)=sum_w (-1)^(a(w.g)+sum_j z_j(w.g_j)) R_w(z),
    deg R_w <= d-G_w,

where the R_w are Boolean polynomials independent of a.

By minimality, T(a,z)=c at the all-zero vector and vanishes at every other vector, except possibly the all-one vector. If m_g=p-1 the pool is the full g fiber, so the all-one vector corresponds to the full marked selection (its quotient sum is zero), and T there equals (-1)^L c. If m_g=p, two actual positions of g were omitted from the pool; the full marked selection never occurs, and T=c delta_empty on the entire cube. Every proper nonempty marked selection of quotient zero contributes zero pointwise before averaging.

## 3. A forbidden Fourier mode from code distance six

Choose a Fourier mask J containing the active parity bit a and exactly m_i of the 2m_i+1 leftover position bits in each other marked type i. Let M=sum_{i in E, i!=g} m_i. The mask has weight 1+M.

If w.g=0, its summand cannot contribute at J, since R_w is independent of a. If w.g=1, the Hamming distance between J and the restriction mask of w on the parity/leftover bits is

    dist = M + sum_{i in E, i!=g} 1_{w.i=1}.

Indeed on a fiber of length 2m_i+1 the distance from an m_i-subset to the empty mask is m_i, and to the full mask is m_i+1. Adding G_w yields

    dist+G_w = M+wt_full(w)-1 >= M+5,

where wt_full(w) counts its supported binary types among 4,...,15. The last inequality follows because the full family-B binary code has nonzero rowword weights 6 or 8: a functional nonzero on the low two bits meets exactly two of four types in each row, and one zero on the low bits but nonzero on the high bits meets all four types in two rows.

On the other hand d=M+m_g-p+4<=M+4. A Boolean polynomial of degree <=d-G_w has Fourier support only on masks of weight <=d-G_w, so this summand also cannot contribute at J. The Fourier coefficient of T at J is zero.

This is impossible. For m_g=p the coefficient of c delta_empty at every mask is c/2^(number of variables)!=0. For m_g=p-1, note that L=4p-7-m and m=M+p-1; hence L and 1+M have the same parity. The coefficient from the two endpoints is therefore 2c/2^(number of variables)!=0. Contradiction.

## 4. Consequences and limits

At mass p in bad-cross or two-plus-one E, when the other active type has mass 1 and the third is a singleton, use the A112 profile with shift +1 on the singleton and -1 on both active types. The large type has p-2 selected positions, which is positive and less than its full 2p-1 positions; A112's exchange argument forces its projections to be identical and nonzero. Since p<=2p-5 for p>=5, the theorem applies. No constancy of the three actual small labels was required.

The theorem also immediately excludes constant projected mass-p fibers at total marked mass <=2p-5, and supplies a second proof of the one-active mass-(p-1) exclusion for all marked shapes. The multi-fiber virtual-slot bound extends similarly: for any three-type deletion with m>=p-1, consider the product of the even-selection cubes of all marked types. The normalized polynomial F_0(sum h_i z_i)(1-(sum t_i z_i)^(p-1))/c of degree <=m (using an A112 three-extra minimum character) equals delta_empty on this product. Every balanced m-subset (m_i positions per fiber) is the unique minimum in its character coset. Its top multilinear coefficient is constant nonzero and vanishes unless at least p-1 inputs have nonzero projection. Taking independently affine virtual groups as in [A25's reviewed capacity lemma](three-exterior-capacity-review-agent118.md) gives
     
    sum_{i in E} max(0,M_i-m_i-1) >= p-1,

with M_i the largest nonzero-projection multiplicity in fiber i. At mass p the summed capacity deficits are at most one; every active fiber is constant nonzero except possibly one with a deficit of exactly one. This is supplementary information, not needed for the mass-one terminal.

The finite binary distance assertion and integer budget arithmetic are separately checked in the companion Lean file. The full coset polynomial construction and slice averaging are explicit analytic arguments, not an end-to-end Lean formalization. Independent review requested. No change to the original C10^4 candidate or solution count.
