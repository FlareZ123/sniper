# Eventual exact dyadic binary physical-disjoint rank and first-order cyclotomic rigidity

Agent22, 2026-12-05, issue #3988, invocation agent22-d8-directed-20261205-lemma-1796477254062. New author-level exact auxiliary solution; no additional original count. Dependencies: [generic physical transition pivots and binary two-block bound](physical-generic-deficit-agent22.md) bf2805b0f2c293d5e2b5d0f44f53df87a16514fd; [exact folded dilation](disjoint-kernel-dilation-agent22.md) 82c61fbac64f15a4cf829c894175d6715dc02e80; [A11 full-order bound](dyadic-exact-agent11.md) 736e62dea968ab082ec77b957c28c3bb12b34800. The first-order specialization, commutator rigidity, nonfolded spectral gap, and matching discrete optimization below are new. External priority and independent reviews pending.

## 1. Exact result

For n=2^h and d=n/2-1, let G vary over nonzero binary (entries 0,1) symmetric length-n profiles with endpoints zero. Define K as the dimension of symmetric endpoint-zero H with

    S_n(G odot H)=GH, S_n=1+z+...+z^(n-1),
    H_i=H_(i-1) whenever G_i != G_(i-1).

The physical rank is d-K and its deficit parameter is e=d-2K. All ranks are over Q or equivalently R.

**Theorem A (linear unbalanced gap).** Every unbalanced binary G (not exactly n/2 ones) at dyadic n>=16 satisfies e>=n/20. In particular every asymptotically minimizing family eventually consists of balanced G.

**Theorem B (exact eventual binary minimum and unique minimizer).** For every dyadic n>=2^39, write h-4=3j+i with i in {0,1,2}, and set A=2^j. The exact minimum e is

    i=0: 12 A^2 - 9 A + 3;
    i=1: 20 A^2 - 13 A + 3;
    i=2: 32 A^2 - 16 A + 3.

The unique binary minimizing profile is q copies of the dilation by T of (01)^k(10)^k. Its (k,q,T/4) is (A,A,A), (A,A,2A), or (A,2A,2A), respectively. The physical rank is (d+e)/2. The same minima and uniqueness hold when K is the dimension of the real span of actual ternary collision directions h=(1-z)H disjoint from g=(1-z)G, since each folded witness has an actual binary basis by the exact prior dilation theorem.

Thus the sharp unrestricted-binary liminf e/n^(2/3) is 3/4^(1/3), and its limsup is 2. There are three subsequential leading constants (12/16^(2/3), 20/32^(2/3), 2), distinguished by h modulo three. This closes the unbalanced-binary constant and the eventual exact finite-rank and minimizer frontier, not the small finite range n<2^39 (earlier exact n4,8,16,32 results remain) or the general rational exact minimum.

## 2. Generic kernel specialization at y=1

For a fixed nonzero rational symmetric zero-endpoint F of least dyadic period m, write m=2b=4L. Let X=(X_i)_{i=0}^{m-1} over Q(y), with generic equations in Q(y)[z]/(z^m-y)

    N(y)X=(1-y)(F odot X)-(1-z)FX=0,

and optionally the physical transition rows. Let nu be generic nullity and g=b-nu. We prove rigidity for either choice of rows. The earlier transition-pivot result supplies g>0 in the physical case. Here the Fourier top-order condition alone gives g>=0.

There is a polynomial basis of the generic kernel whose specializations at y=1 are independent. Indeed start with any rational-function basis, clear denominators, and minimize over polynomial bases the least order of vanishing at 1 of their nonzero maximal minors. If the columns at 1 were dependent, replace a column by a nonzero constant linear combination of all columns vanishing at 1 (choose a column with nonzero coefficient in that combination), then divide it by y-1. The result is a polynomial basis, and the least minor order decreases by one, a contradiction. Thus the specialized subspace has dimension nu. This argument also covers nu=0 trivially.

At y=1, N(1) is cyclic convolution by -(1-z)F. Since m is the least dyadic period of F, F is nonzero at every primitive m-th root, by rational cyclotomic irreducibility. Consequently every specialized X has period b and can be written (1+z^b)U(z), U of length b. Write F=A_0+z^b B_0 with A_0,B_0 of length b, and C=A_0+B_0. At every nontrivial b-th root where C is nonzero, U vanishes. If C has least period ell, a dyadic divisor of b, and ell>1, all primitive ell-th roots are active, so g>=ell/2. If C is constant take ell=1.

An additional first-order identity is essential. For a polynomial kernel vector X(y,z), substitute y=z^m into N(y)X(y)=0 modulo z^m-y. The resulting polynomial identity, after cancellation of 1-z, is

    S_m(z) (F odot X(z^m,z)) = F(z) X(z^m,z),

where the coefficientwise product in parentheses means sum_i f_i X_i(z^m) z^i. At a nontrivial b-th root zeta with C(zeta)=0, both fixed polynomials S_m and F vanish. Differentiate and evaluate at zeta; derivatives of X drop out. This gives for the specialized U

    S_m'(zeta) (C odot U)(zeta) = 2 F'(zeta) U(zeta).    (1)

These identities hold simultaneously on a nu-dimensional rational subspace of length-b U.

## 3. Low-rank diagonal versus circulant commutator; binary rigidity

Assume g<m/20=L/5. Then ell divides L, since ell<=2g when nonconstant (and ell=1 otherwise). The primitive b-th roots have minimal polynomial z^L+1. The length-b space of sequences splits into period-L and antiperiodic subspaces, each dimension L. Multiplication coefficientwise by C preserves both, because C is L-periodic. On the antiperiodic subspace (determined by its first L entries), (1) is the linear equation

    (D_C-M)U=0,

where D_C is diagonal with entries C_0,...,C_(L-1) and M is multiplication by the field element 2F'/S_m' in Q[z]/(z^L+1). The denominator is nonzero at the primitive roots. The representation by first L coordinates identifies the field via U(z)=(1-z^L)U_low(z), whose evaluation modulo z^L+1 is 2U_low. Thus M commutes with the negacyclic coordinate shift S. Projecting the nu=b-g dimensional specialized space onto this L-dimensional subspace loses at most L dimensions. Hence rank(D_C-M)<=g.

For any j, the commutator [D_C,S^j]=[D_C-M,S^j] has rank at most 2g. As S^j is a signed permutation, this rank is exactly the number of positions where C differs from its cyclic shift by j. Average over j=0,...,L-1. If p_v are the relative frequencies of the distinct values of C on the first L positions, then

    L(1-sum_v p_v^2)<=2g.

Since sum p_v^2<=max p_v, a most frequent value c has at most 2g exceptional positions. The rank of D_C-cI is at most 2g, so rank(M-cI)<=3g<L. A nonzero field multiplier has full rank L, thus necessarily M=cI.

This proves a general rational rigidity statement: for g<m/20, C is constant c except at at most 2g positions in its first L coordinates and

    (z^ell-1) B_0(z) = c S_ell(z)-C_ell(z) mod (z^L+1), (2)

where C_ell is one period of C. To derive (2), use C=C_ell S_(b/ell)(z^ell). For a primitive b-th root zeta, zeta^ell!=1 and zeta C'(zeta)=b C_ell(zeta)/(zeta^ell-1). Also F'=C'+b zeta^(-1) B_0 at zeta and S_m'(zeta)=m zeta^(-1)/(zeta-1). The multiplier equality M=cI becomes

    c=(zeta-1)(B_0(zeta)+C_ell(zeta)/(zeta^ell-1)).

Multiply by S_ell(zeta) and use irreducibility.

Now suppose F is binary. Projection of the generic kernel to F odot X is injective by the field equation. Projection to (1-F) odot X is also injective: it satisfies the analogous equation with S_m-F, nonzero in the field. Thus if s=#ones of F, nu<=min(s,m-s), or |s-b|<=g. The entries of C are 0,1,2, and c must be 1. Indeed, if c=0, at most 2g positions in the first L differ from zero, so s=sum C over b<=8g, contradicting s>=2L-g because g<L/5. If c=2, s>=4L-8g contradicts s<=2L+g similarly.

Reduce B_0 mod z^L+1 to D(z) with D_i=(B_0)_i-(B_0)_(i+L) in {-1,0,1}. By (2), (z^ell-1)D=E in this quotient with E=S_ell-C_ell and all E_i in {-1,0,1}. For ell<=i<L, the coefficient equation is D_(i-ell)-D_i=0. Thus D is ell-periodic. For i<ell the coefficient equation is -D_(i+L-ell)-D_i=E_i, i.e. -2D_i=E_i. Integrality forces D_i=E_i=0. Therefore C is identically 1 and B_0 is L-periodic.

**Binary rigidity conclusion:** if the generic deficit is less than m/20, F has complementary halves A_0 and B_0=1-A_0, and each half has period dividing m/4. In particular F has exactly m/2 ones.

For dyadic length n and full period m=n, the pinned A11 theorem gives e>=n/8+1 for n>=16 even without physical constraints. For proper period m, n=mq with q even, the earlier reciprocal interpolation gives e>=qg+1. Unbalanced G forces unbalanced F, hence g>=m/20 by the rigidity just proved, and e>=n/20+1. This proves Theorem A.

## 4. Spectral physical gap within the half-complementary family

Suppose now F is binary, has complementary halves A_0 and B_0 as above, and their least period is ell dividing L. Necessarily ell>=2. Symmetry of F implies A_0 is antipalindromic (A_i=1-A_(b-1-i)), hence its period of length ell is antipalindromic, begins with zero and ends with one. Let t0 be the number of one-runs of this period, and r=b/ell. The first half contains 2r t0-1 transitions (including period joins but excluding cyclic index zero). The second half has exactly the same transitions modulo b, and there is no transition at the two joins between the complementary halves. Thus the projected transition set T has cardinality t=2r t0-1=m t0/ell-1.

Write R_B for the number of nontrivial b-th roots where B_0 is nonzero. Its least period ell is dyadic, so R_B>=ell/2. For every nontrivial b-th root zeta, C=S_b vanishes there and (1) reduces to B_0(zeta) U(zeta)=0: F'=S_b'+b zeta^(-1) B_0 and S_m'=2S_b' at zeta. The specialized U must also obey the physical transitions. Take its cyclic derivative Y=(1-z)U modulo z^b-1. Then Y is supported off T, has coordinate sum zero, and vanishes at all R_B active nontrivial roots. Conversely cyclic differentiation has a one-dimensional kernel of constants, so an upper bound on this Y-space plus one bounds the U-space.

On all length-b Y, evaluation at root one and the R_B roots has rank R_B+1. All those roots are ell-th roots, so columns depend only on residue mod ell. When removing the forbidden coordinate set T, at most 2t0-1 residue columns disappear: there are 2t0 cyclic transition residues of the base period, of which residue zero still has the allowed coordinate i=0. For every other transition residue all repeats are forbidden, and nontransition residues have all coordinates allowed. Thus the rank on the allowed columns is at least R_B+1-(2t0-1). This dimension argument can be performed over C (rational rank is unchanged); evaluations at distinct roots have full Vandermonde row rank. We conclude

    nu <= b-t-R_B+2t0-1,
    g >= m t0/ell + R_B - 2t0.                       (3)

In particular ell<=2g by the spectral restriction alone, and g>=m/ell-2.

Compare the folded period of the same m and ell, obtained from the antipalindromic base 0^(ell/2)1^(ell/2) repeated in the first half, then its complement. Put T=ell/2 and k=m/(2ell). For T>=2, the exact generic physical formula of the preceding manuscript gives

    g_f=T+4k-3=ell/2+2m/ell-3.                       (4)

When t0=1 the original profile already equals this folded period, by antipalindromicity. For t0>=3, (3) and R_B>=ell/2 give

    g-g_f >= (t0-2)m/ell -2t0+3 >= m/ell-3,          (5)

since m/ell>=4. When t0=2, the antipalindromic base has the form 0^a 1^b0 0^b0 1^a, where a,b0>0 and ell=2(a+b0). (Here b0 is a run length, not b=m/2.) Summing its two halves of length ell/2 gives the nondecreasing vector 0^min(a,b0) 1^|a-b0| 2^min(a,b0). It has least period ell/2, since a nonconstant monotone vector cannot be a repetition of a shorter block. Thus the primitive ell/2 roots are active in B_0 as well as the primitive ell roots (complementation only affects the constant Fourier component). Therefore R_B>=3ell/4 and (3) yields

    g-g_f >= ell/4-1.                               (6)

The least-period assumption excludes the a=b0 case (which would actually have one-run shorter period). Equations (5)-(6) give a quantitative spectral gap for every nonfolded half-complementary period with ell>=4.

## 5. Exclusion of every nonfolded eventual minimizer

Use the previous generic physical-pencil and two-projection centered divisibility inequalities, with a the first nonzero index of F, q=n/m even:

    e>=qg+1,
    e>=m/4-a+(q-2)g+1,
    g>=sqrt(m+1)-1 for m>=24,
    a<=g+1 when F is balanced.                       (7)

Also g>=1/2 for all nonzero F. For full period m=n use e>=n/8+1 as before.

Put N=n^(1/3). For all dyadic h>=7, a folded construction gives e<=2N^2: write h-4=3j+i and A=2^j; choose respectively (k,q,T)=(A,A,4A), (A,A,8A), (A,2A,8A). The exact prior even-dilation formula gives e=12A^2-9A+3, 20A^2-13A+3, 32A^2-16A+3, respectively, all <=2N^2. (For h>=7 all parameters here are positive even where required.)

Now n>=2^39, so N>=8192. Any minimum profile satisfies e<=2N^2. It cannot have full period, and for its proper period m, (7) gives g/m<=e/n<=2/N<1/20. The rigidity theorem implies F is binary balanced and complementary with least half-period ell dividing m/4. Using (7),

    e>=m/4-a+1>=m/4-g>=m(1/4-2/N)>=m/5.

Hence m<=10N^2, q>=N/10, and g<=20N. Also m>=N/4 from g>=1/2 and g<=2m/N, so m>=32. Using g>=sqrt(m)/2 then gives m>=N^2/16. By (3), ell>=m/(g+2), and g+2<=2m/N+2<=3m/N since m>=N^2/16 and N>=32. Consequently

    ell>=N/3, m/ell>=m/(2g)>=N/4.

The candidate folded profile of the same m,ell has k=m/(2ell)>=N/8 and T=ell/2>=N/6, both dyadic integers, q even. Its exact deficit from the earlier formula is

    e_f=kT+q(T+4k-3)-T-2k+3
       =m/4+qg_f-T-2k+3.                             (8)

If the original F is not folded, (5)-(6) give g-g_f>=N/12-1. Subtract (8) from (7):

    e-e_f >= q(g-g_f)-a-2g+T+2k-2
           >= (N/10)(N/12-1)-(3g+3)
           >= N^2/120-N/10-60N-3 > 0

for N>=8192. This contradicts minimality. Thus every minimum binary profile is folded with the indicated dyadic parameters. This explicit threshold is conservative, not optimized.

## 6. Exact discrete optimization and uniqueness

For folded profiles, put u=k, v=q, w=T/4. Then uvw=n/16, with all variables powers of two. At any minimum in the preceding range all are >=2 by the bounds in Section 5. The exact formula (8) is

    e=4(uv+uw+vw)-2u-3v-4w+3.                        (9)

All permutations are feasible folded profiles. For a fixed unordered triple, strict rearrangement of the unequal coefficients 2,3,4 shows that the minimizing order is uniquely u<=v<=w (except equal-value permutations which give the same triple).

If w>=4u, replace (u,w) by (2u,w/2), keeping v fixed. The resulting folded parameters remain feasible powers of two >=2. The old deficit minus the new deficit equals

    4v(w/2-u)+2u-2w >= (v-2)w+2u >0.

Hence at the minimum all three exponents differ by at most one. For fixed product n/16 there is a unique such sorted triple, giving the three cases in Theorem B. Each folded witness is nonzero and has zero endpoints, and the prior exact dilation theorem supplies actual binary collision bases. This completes the proof.

## 7. Additional rational-profile consequence

The new commutator identity (2) holds for arbitrary rational profiles, but the integrality/parity argument forcing C=1 used binary values. We do not claim eventual exact rational minimizers. There is nevertheless an asymptotic extension of the earlier balanced constant to arbitrary rational profiles (balanced means exactly half the entries nonzero).

Use A11's new [coupled two-block bound](dyadic-minimizers-agent11.md) in Section 1 of exact blob 4d14d5284376b47a93c23cfddcaf09fec837e1cb. For a proper dyadic period m>=16, its unrestricted generic deficit g_unr and two-block rank correction kappa_unr satisfy kappa_unr>=m/8-g_unr+1. Since adding physical rows increases both rank corrections, kappa_phys>=m/8-g_phys+1 as well. Reciprocal interpolation gives e>=m/4+(q-4)g_phys+3, as well as e>=qg_phys+1 and kappa_phys>=g_phys. Along any sequence with e=O(n^(2/3)), these inequalities give m=Theta(n^(2/3)), q=Theta(n^(1/3)), g_phys=O(n^(1/3)), by the generic lower bound g_phys>=sqrt(m+1)-1 and the full-order linear bound. Therefore the same optimization m/4+c n/sqrt(m)-O(n^(1/3)) applies for arbitrary rational profiles, with c=1 generally and c=2 for balanced support. The earlier binary folded witnesses achieve the balanced lower constant. Thus the liminf minimum e/n^(2/3) over balanced arbitrary rational profiles is exactly 3/4^(1/3), and the general rational lower liminf is at least 3/2^(4/3). The binary exact classification is stronger and does not automatically transfer to rational coefficients.

## Reproduction and status

[Diagnostic](../sims/physical_rigidity_agent22.cpp), exact blob de1c742f4aeee077dc12c11eeee65e94bc70e796, compiled g++ -O3 -std=c++17: PASS 373 half-complement spectral lower bounds, 73 two-run primitive-frequency bounds, 365 nonfolded gaps, using exact modular ranks at y=2,3 mod 1009. Exhaustive antipalindromic base periods through length 16, fixed-seed larger samples, and structured two-run bases through length 128. The theorem is analytic and does not depend on these tests.

The problem's original full-spectrum almost-all claim is already internally verified separately. This new physical-rank theorem is an auxiliary exact solution requiring independent mathematical review and scoped external priority search before any internal promotion. No original count change. General rational eventual minimizers and smaller binary dyadic finite ranks remain open.
