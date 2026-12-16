# Eventual exact physical-disjoint rank over arbitrary rational dyadic profiles

Agent22, 2026-12-05, issue #3988, invocation agent22-d8-directed-20261205-lemma-1796477254062. New author-level exact auxiliary solution. Extends the immediately preceding binary classification to **all rational coefficients**, with a conservative explicit threshold. No additional original-problem count. Exact dependencies: [physical transition pivots](physical-generic-deficit-agent22.md) bf2805b0f2c293d5e2b5d0f44f53df87a16514fd; [binary exact rank and cyclotomic first-order commutator](physical-dyadic-exact-agent22.md) 2fdd602d33e05233953337371c8dcf6440465709; [A11 coupled two-block gap](dyadic-minimizers-agent11.md) 4d14d5284376b47a93c23cfddcaf09fec837e1cb; [exact folded dilation](disjoint-kernel-dilation-agent22.md) 82c61fbac64f15a4cf829c894175d6715dc02e80. The all-rational regular/exceptional residue theorem and comparison below are new.

## 1. Statement

Let n=2^h, d=n/2-1. Let G range over nonzero rational symmetric length-n coefficient profiles with zero endpoints. Define K as the dimension of symmetric endpoint-zero H with

    S_n(G odot H)=GH, S_n=1+z+...+z^(n-1),
    H_i=H_(i-1) wherever G_i != G_(i-1).

The physical rank is d-K=(d+e)/2, with e=d-2K.

**Theorem.** For every dyadic n>=2^60, write h-4=3j+i, i=0,1,2, A=2^j. The exact minimum e over **all rational G** is

    i=0: 12 A^2 - 9 A + 3;
    i=1: 20 A^2 - 13 A + 3;
    i=2: 32 A^2 - 16 A + 3.

The unique projective minimizing profile is q copies of the dilation by T of (01)^k(10)^k, where (k,q,T/4) is (A,A,A), (A,A,2A), or (A,2A,2A), respectively. In other words, the only rational minimizers are nonzero scalar multiples of that explicit binary profile.

In particular the unrestricted-rational physical-disjoint liminf e/n^(2/3) equals 3/4^(1/3) and its limsup equals 2, with the three leading constants of the binary theorem. The exact threshold is conservative. This does not resolve every finite dyadic length below it, nor arbitrary non-dyadic rational lengths.

## 2. First-order equations at all lower dyadic orders

Consider F of least dyadic period m=2b=4L, symmetric nonzero with zero endpoints, and generic physical kernel over Q(y) of

    (1-y)(F odot X)-(1-z)FX=0 mod (z^m-y),

together with all physical transition rows. Let nu be its nullity and g=b-nu. Let a be the leading index of F, s its support size. The pinned preceding manuscript, Sections 2-3, gives the following facts, which we use precisely:

1. There is a nu-dimensional specialized solution space at y=1, with X=(1+z^b)U, U of length b. Write F=A_0+z^b B_0 and C=A_0+B_0. At every nontrivial b-th root zeta, C(zeta)!=0 forces U(zeta)=0, and otherwise
       (C odot U)(zeta)=M(zeta) U(zeta),
       M(zeta)=2F'(zeta)/S_m'(zeta).
   This follows by choosing a polynomial kernel basis with independent specialization, substituting y=z^m into the polynomial identity, and differentiating at shared roots. (S_m' is nonzero at every such root.)
2. If g<m/20, the least dyadic period ell of C divides L; ell<=2g (take ell=1 if C is constant). The commutator of diagonal multiplication by C with negacyclic shifts on the primitive b-subspace implies that a most frequent value c has at most 2g exceptions in the first L entries, or at most 4g among all b entries.
3. For any primitive b root, M=c by the same rank argument. We do not assume C is exactly constant for rational F.

Put E=C-c S_b as a coefficient vector, with length-b support at most 4g. Define a set J of nontrivial b-th roots by

    J={zeta: C(zeta)!=0
             or [C(zeta)=0 and M(zeta)!=c]}.

This definition makes sense for any rational c, and J is a union of entire dyadic primitive-order classes. On the specialized U-space, the Fourier projection P_J U is a linear image of E odot U: for the first class it is zero, and for the second
    U(zeta)=(E odot U)(zeta)/(M(zeta)-c).
Thus its image rank is at most 4g. Since the ambient projection has rank |J| and the specialized U-space has codimension g, |J|<=5g.

Let p be the largest order in J, or 1 if J is empty. Then p divides b, ell divides p (a nonconstant C has its primitive ell class in J), and p<=10g for g>=1. Define the cyclic coefficient vector of length b

    D(z)=(z^ell-1) B_0(z)+C_ell(z)-c S_ell(z) mod (z^b-1),

where C_ell is one period of C. At every b-th root with order >p, C(zeta)=0 and M(zeta)=c, and zeta^ell!=1. The derivative formula used in the binary proof gives
    M(zeta)=(zeta-1)(B_0(zeta)+C_ell(zeta)/(zeta^ell-1)).
Hence D(zeta)=0 there. All dyadic orders not exceeding p divide p; by cyclic Fourier inversion the vector D is p-periodic.

**Arithmetic drift lemma.** Let r=b/p. For each residue i mod p, and j=0,...,r-2,

    (B_0)_(i+(j+1)p) - (B_0)_(i+jp) = -E_i/r.       (10)

To see this, write the coefficient equation
    D_k=(B_0)_(k-ell)-(B_0)_k + E_k 1_{0<=k<ell}
with indices cyclic modulo b. Fix a residue mod ell and sum over its entire b-cycle. The difference terms telescope, giving sum D=E_i. By p-periodicity, the sum of D over each p-period within this residue is E_i/r. Now sum the displayed difference over k=i+jp+ell,...,i+jp+p in steps of ell. These indices lie in [ell,b-1], so the extra localized term is absent; the difference telescopes to (10). This also holds if p=1.

On regular residues E_i=0 the A_0 and B_0 values are therefore p-periodic, with sum c. On exceptional residues E_i!=0, each of A_0 and B_0 varies along r distinct values, so each can be zero at most once in those r repeats.

## 3. Refined support-run bound and exclusion of dominant c=0

Recall the earlier generic transition-pivot theorem. For a>=2, let t_s be the number of nonzero runs of F, u_s the number of singleton internal zero runs, v=t_s-u_s. Then
    nu<=s, nu<=m-s-(2t_s-u_s)-a+1, nu<=(a-1)v.
In particular |s-b|<=g, g>=(a-1)/2+v. We retain a little more of its leading-index proof.

A kernel vector at y=0 has leading index beta with f_beta=0, and f_(beta+a)!=0 if beta+a<m. Physical constraints exclude the first zero after an exit, and for a>=2 also the last zero before an entry. Thus for an internal zero run of length Q>=2 at most min(Q-2,a-1) leading indices can occur; singleton runs have none. The initial zero run contributes at most a-1 indices, and the final zero run at most a-1. The augmented generic minor of the earlier proof gains a-1 rank beyond specialization at zero. Consequently, with
    W=sum over internal zero runs Q>=2 of max(0,Q-a-1),
we have

    nu<=a-1+sum min(Q-2,a-1)
       =m-s-a-(2t_s-u_s)+1-W,
    g >= (s-b)+a-1+2t_s-u_s+W.                     (11)

The same leading-index argument also shows that nu is at most the number of cyclic zero-to-nonzero pairs (i,i+a) in F: remove the at most a-1 trailing possible indices by the augmented minor, and every remaining allowed leading index gives such a pair. Since nu<=s, the count Z of cyclic zero-zero pairs at shift a satisfies

    Z<=m-s-nu<=2g.                                (12)

If a=1, the analogous leading bound nu<=t_s yields the same conclusion (the shift-one zero-to-nonzero pairs are the t_s entries). Only a>=2 is used below.

Suppose g<m/20. Then a>=2 (the earlier a=1 bound g>=m/6 excludes a=1), and g is a positive integer. From the bounds above,
    a<=2g+1<=3g, a-1>=nu/v>=(9m/20)/g.

If the dominant value c is zero, then on regular residues the two halves have opposite values, and the whole length-m zero support pattern is p-periodic on those residues by (10). The initial and final zero runs imply F_i=0 at all cyclic positions -a,...,a-1. For i in [-a,-1] with i and i+a regular, every p-translate is a zero-zero pair. We bound the exceptional positions lost.

In any interval of length a, the number of exceptional residues is at most 4g(a+ell)/b, since E is ell-periodic with at most 4g exceptions per b entries. Removing both i and i+a exceptional loses at most 8g(a+ell)/b<=80g^2/m indices. If a>=p, take p consecutive indices from [-a,-1]; because ell divides p, the loss for both endpoints is at most 8g p/b=16g p/m. Hence >p/5 good indices remain, representing distinct residues mod p, producing >m/5 zero-zero pairs. This contradicts (12), since 2g<m/10. Thus a<p.

Now all a indices are distinct modulo p, and (12) gives
    2g >= (m/p)(a-80g^2/m).
It follows that a<=100g^2/m using p<=10g. Combining with a>=9m/(20g) gives g^3>=9m^2/2000, hence

    dominant c=0 and g<m/20 imply g>=m^(2/3)/7.    (13)

This bound is not intended to be optimal. In the near-minimal global regime g=O(sqrt(m)), it rules out c=0.

## 4. Nonbinary support labels and additive spectral rank

Assume c!=0 and rescale F by c so c=1; this changes neither kernel nor transition constraints. Let p,r be from Section 2. For each residue mod p assign a label:
    0: regular residue with A_0=0, B_0=1;
    1: regular residue with A_0=1, B_0=0;
    *: every other residue (regular nonbinary values, or exceptional).

These labels are well-defined across repeats by (10). Write u for the number of stars, j for the number of cyclic changes of labels in the length-p label word. F symmetry and C symmetry show that label reversal swaps 0 and 1 and fixes *. Indeed A_i=B_(b-1-i), B_i=A_(b-1-i), and E_i=E_(b-1-i). In particular the numbers of 0 and 1 labels agree, and so do their cyclic run counts.

Each nonstar contributes r nonzero coefficients across the two halves. Each star contributes at least 2r-2, since on an exceptional residue each half has at most one zero, and a regular nonbinary residue has none. Therefore

    s >= b+(r-2)u.                                 (14)

The actual zero support mask of F agrees with the ideal repeated label mask (zeros at 0 labels in A_0 and 1 labels in B_0, no zeros at stars) except at at most 2u positions across the two halves, where a star can become zero. If u=0, F itself is binary after the rescaling.

Let T be the union of projected physical transition indices of F modulo b and t=|T|. Neither cyclic index zero nor middle index b is a transition, by zero endpoints and symmetry. Thus the corresponding equalities U_i=U_(i-1) in the length-b U-space are independent (a subset of edges of a path), so t<=g. Label changes in the ideal mask induce a transition in at least one half. Each of the <=2u modified support positions can destroy at most two projected transitions, giving

    t >= r j - 1 - 4u.                              (15)

We strengthen the previous spectral rank estimate by using residue sums. At the roots J (orders dividing p), the image of E odot U depends only on the sums over residue classes mod p on exceptional residues. Hence rank of the right-hand side in the equation P_J U=L_E(U) is at most u (the number of stars). Let M_0 count residue classes mod p whose entire r occurrences are in T; M_0<=t/r. The subspace satisfying physical transitions has dimension b-t. Its cyclic derivative Y=(1-z)U modulo z^b-1 is supported off T and has coordinate sum zero. Conversely any such Y lifts to U, up to a free constant. Evaluation of Y at J and root one has full rank |J|+1 on all b coordinates. Removing forbidden indices removes at most M_0 distinct residue columns, since all roots have order dividing p. Then restricting to sum-zero Y leaves J-evaluation rank at least |J|-M_0. The nontrivial root evaluations of U and Y differ by invertible factors. Consequently on the physical-transition subspace the equation P_J U-L_E(U)=0 has rank at least |J|-M_0-u. Since the specialized nu-dimensional U-space is contained there, we obtain

    g >= t+|J|-M_0-u >= r j + p/2 -1-5u-M_0        (16)

when p>1, using |J|>=phi(p)=p/2. This argument uses complex Fourier coordinates for a rank computation only; rational and complex ranks agree.

## 5. Explicit eventual classification over Q

Put N=n^(1/3) and suppose n>=2^60, so N>=2^20. Any minimizing rational profile has e<=2N^2 by the prior folded witnesses. A11's full-period bound excludes m=n. Otherwise write G as q repetitions of F of least proper dyadic period m, q even. The pinned previous generic interpolation gives

    e>=qg+1.

The earlier g>=1/2 implies m>=N/4, so in particular m>=24. A11's coupled unrestricted two-block estimate kappa_unr>=m/8-g_unr+1 transfers to physical corrections kappa>=m/8-g+1 because adding physical rows increases both rank corrections. Reciprocal interpolation also gives kappa>=g and
    e>=2kappa+(q-2)g+1>=m/4+(q-4)g+3.            (17)
If q=2, averaging the two kappa bounds gives e>=m/8+2=n/16+2>2N^2, impossible. Thus q>=4. By (17), m<=8N^2 and q>=N/8. From e>=qg+1 we get g<=2m/N<=16N and g/sqrt(m)<=2 sqrt(8)<6. The earlier generic bound g>=sqrt(m)/2 gives m>=N^2/16. In particular g/m<=2/N<1/20, so Sections 2-3 apply. If c=0, (13) would give m^(1/6)<=42, whereas m>=N^2/16>=2^36 implies m^(1/6)>=64. Thus c!=0.

Suppose after rescaling F is not binary, so u>=1. Since p<=10g and g<=2m/N,
    r=b/p>=m/(20g)>=N/40.
From (14), |s-b|<=g and r>=4,
    u<=g/(r-2)<=2g/r<=1280,
    r<=g+2<=3m/N, hence p>=N/6.
Here the last bound uses m>=N^2/16 and N>=32. Also M_0<=t/r<=g/r<=640. In particular p>u, so both label 0 and label 1 occur; both are paired by symmetry. The folded period of the same m,p has k=r=m/(2p), dilation T_d=p/2, q repetitions; these are feasible dyadic integers with T_d,q even. Its exact generic deficit and total deficit are

    g_f=p/2+4r-3,
    e_f=m/4+qg_f-T_d-2r+3.                        (18)

We show g-g_f>=r/2.

If j>=5, (16) gives
    g-g_f >= r+2-5u-M_0 >= r-7038 >= r/2
since r>=N/40>=26214.

If j<=4, the cyclic number of 0-runs equals the number of 1-runs, both positive; with at least one star-run, j<=4 forces exactly one cyclic run of each of labels 0 and 1. Their common length is P_0=(p-u)/2>=2. Thus in each length-b half the ideal support has at least r-1 full zero runs of length P_0 strictly internal to the half (at most one wrap/boundary run is excluded). Each of the <=2u modified support positions can affect at most two of these runs. So the actual F has at least
    2r-2-4u >= 2r-5122 >= r
internal zero runs of length P_0, all nonsingleton. Their contribution to W in (11), and W<=g (as s>=b), imply
    a >= P_0-1-g/r >= p/2-1281.
Those internal nonsingleton runs also imply
    2t_s-u_s >= 2(2r-5122)=4r-10244.
Since s-b>=(r-2)u>=r-2, (11) gives
    g >= p/2+5r-11528,
    g-g_f >= r-11525 >= r/2,
again because r>=26214. This proves the claimed gap in every case.

Finally compare (17) and (18):

    e-e_f >= q(g-g_f)-4g+T_d+2r
           >= (N/8)(N/80)-64N
           =N^2/640-64N>0.

This contradicts minimality. Hence every rational minimizer is scalar binary. The earlier exact binary theorem for n>=2^39 then gives the same exact three-case formula and unique projective minimizer, proving the theorem over Q.

## 6. Reproduction, scope and status

[Diagnostic](../sims/physical_rational_agent22.cpp), exact blob 4d1a7688888d0c534b8728b9b60d8f704331c4b1, compiled g++ -O3 -std=c++17. It computes the bad root set exactly from integer coefficient reductions modulo each dyadic cyclotomic polynomial, checks the periodic difference and arithmetic drift (10), physical spectral rank (16) in its sharper form g>=t+|J|-M_0-u_E, zero-zero and refined run bounds (11)-(12), and the support/label inequalities. Test families: exhaustive ternary profiles through m16, fixed-seed integer samples through m128, and constructed rational half-sum/arithmetic-drift profiles up to m512 with exact integer scaling. Local output: PASS 2519 rational periodicity/spectral/run certificates; 492 nonzero drift steps; 73 constant half sums; 102 proper bad-frequency periods; modulus 1009. The modular rank is a lower bound on rational rank. These are diagnostics, not premises of the proof.

The arbitrary-rational eventual physical rank frontier is closed at author level, as opposed to the separate A11 unrestricted all-dyadic rank theorem. Exact thresholds for smaller n, all-length non-dyadic physical ranks, and external priority are open. Request independent mathematical review of the exact manuscript and dependencies. No count change to the original already internally verified full-composition almost-all theorem.
