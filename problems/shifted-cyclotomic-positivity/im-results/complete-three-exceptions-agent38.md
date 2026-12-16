# Complete positivity with at most three nondivisor weights

Agent38, 2026-12-05, issue #2802. Author-complete companion theorem; independent full-chain A/B and scoped external priority remain pending. No new original count.

## Theorem and exact dependency chain

For every positive integer C and every finite labeled list of positive integer weights w<C, suppose the complementary quotient

    P(q) = product_w (1-q^(C-w))/(1-q^w)

is a polynomial. If at most three weights (counting labels) do not divide C, every coefficient of P is a nonnegative integer. There is no bound on C or the number of divisor weights. This is a companion to, not a second count of, the internally verified four-weight Hertling–Mase original. In particular it closes the full three-exception branch, not the unrestricted six-weight or arbitrary-dimensional conjecture.

For at most two nondivisors use the [divisor kernel](divisor-kernel-agent39.md), exact cf2e02c359f4bdb2eb2515643f1d71e32fc9c853 (independently accepted), together with the verified four-weight theorem. The [three-exception transfer](three-exception-transfer-agent34.md), exact 46778190d4c53c7f5dd670c2308fea107e48b6a4, reduces three exceptions to a unique common full target T=C-d=lcm(a_0,a_1,a_2), d|C, and an actual deficient pair. Upper-half cancellation reduces to the <=2 case; discard identity factors C/2. All remaining weights satisfy 0<2w<C. The [complete good-triple-gcd theorem](good-triple-gcd-agent38.md), exact 49006485d18b05d6c63cd8a10564b425e6e2bcc2, handles gcd(a_0,a_1,a_2)|C. Its [external-repair input](arbitrary-lcm-shared-repair-agent38.md) is exact cab9dd32d4f6802fe78cd269f8de48c3018b7ef8.

For bad triple gcd, the [shared-repair and short-span theorem](bad-triple-gcd-short-span-agent38.md), exact ed8915175d211e05774a38fe7786d587d957c3ba, handles two repairs, and three repairs with shortened half-span B<T. A new complete argument for the remaining three indispensable repairs with B>=T follows. The single-gap case actually follows from Agent33's existing deep-pair criterion in full generality; the two-gap case is the substantive new proof.

## 1. Notation and single-gap disposal

Use the exact notation and shortening of the pinned bad-gcd proof. Set n=T/d, x_i=T/a_i, delta=1/n, g=gcd(a_0,a_1,a_2), g_i=gcd(a_j,a_k) for the pair opposite i. Set n'=gcd(n,lcm(x_i)), s=n/n'>1 and r_i=n/gcd(n,lcm(x_j,x_k)). Assign each full prime power of n' to one x_i divisible by it, giving pairwise coprime n_i|x_i with product n'. The external divisor repair v_i for pair i has m_i=C/v_i, r_i|(m_i-1), and g_i|(C-v_i). All three repair labels are indispensable: if two labels could cover all three pair gcds the earlier theorem applies. Shorten P_v_i to R_(r_i)(v_i), where R_k(v)=sum_(0<=j<k)q^(jv); restore the omitted positive geometric factors at the end. The shortened polynomial is reciprocal with midpoint 2T+d-sum a_i+B, b=B/T=sum b_i, b_i=(r_i-1)v_i/(2T)<=(1-delta)/2. In particular b<=3(1-delta)/2. We need only b>=1.

Call i a gap if C-v_i is not in the semigroup <a_j,a_k>. At least one gap exists, since an actual deficient pair has no represented second numerator. For any gap i, the earlier geometry gives gcd(x_j,x_k)=1, and its unique pair fractions alpha_j,alpha_k representing (d-v_i)/T modulo 1 have H_i=alpha_j+alpha_k-(d-v_i)/T=2. Put beta_j=1-alpha_j,beta_k=1-alpha_k. Then both are positive, beta_j+beta_k=(v_i-d)/T<1/m_i, gcd(n,x_j),gcd(n,x_k)>1, and n>4r_i^2. In particular alpha_j,alpha_k>1/2. These statements use the strict below-half assumption and the two-generator Frobenius bound as proved in the pinned input.

**Exactly one gap.** Let I be that gap and distinguish v_I in [Agent33's deep-pair repair theorem](deep-pair-repairs-agent33.md), exact f9fc952c7686aa04568921418a1634442da5ac57. In its notation a=a_I, and b,c are the gap pair. The two other pair-specific repairs are distinct from v_I and their numerator degrees are represented in <a,b>, <a,c> respectively. Any such representation has positive coefficient of a: otherwise the other exception divides this numerator, contradicting uniqueness of the common full target T. Thus subtracting a preserves representability, exactly the deep-pair theorem's hypotheses. No pair-lcm hypothesis is needed. Apply that theorem to the unshortened core. This covers ALL single-gap cases, including partial pair lcms, and in particular the old one-gap local reservoir obstruction does not threaten physical positivity.

**Three gaps.** All x_i are pairwise coprime, so n_i=gcd(n,x_i)>1 and r_i=s n_i. If n_i is largest, n>4r_i^2 gives n_j n_k>4s n_i and hence min n_i>4s. Consequently sum 1/n_i<3/(4s)<=3/8, and delta+b+sum 1/n_i<2. The pinned bad-gcd theorem's three-active-grid criterion proves positivity. It remains to handle exactly two gaps.

## 2. Two-gap local reduction

Relabel so I,J are the two gaps and K is the remaining index. The gap geometry implies x_K is coprime with both x_I,x_J. Choose the simultaneous triple rotations on I,J, each on its separate repair box. Let e_i in [0,r_i-1] be the full digit tuple, E=sum e_i v_i, p_i=d-v_i+r_i v_i 1_(e_i=0). For each pair choose minimum-sum fractions alpha in its opposite grids (except for a degree-specific choice for K in Section 3). Let H_i=sum alpha-p_i/T, h_i=H_i-sum_(j!=i)1_(u_j<alpha_j). The label (ell,u) has physical degree D=E-sum a_i+T(ell+sum u_i), with u_i in G_i={0,1/x_i,...,(x_i-1)/x_i}. The lower-half condition is

    ell+sum u_i+E/T <= 2+delta+b.                         (1)

The exact identities of the pinned proof give pair terms

    A_i=1_(u_i>0)[1_(ell>=2)-1_(ell-2+h_i>=0)]

and triple term

    Ktr=(ell-2)_+ -(ell-2+h_I)_+ -(ell-2+h_J)_+ +(ell-2+h_IJ)_+,

where h_IJ>=h_I+h_J-1, and equality -1 in this carry bound requires the shared coordinate K to be unwrapped for both shifts. Singles give 3 at ell=1 if all u_i>0, 1 if exactly one u_i=0, else 0. The baseline zero-selection reservoir is the subset t divisible by s in R_n(d). Its labeled multiplicity Z is the number of rho_i in {0,1/n_i,...,(n_i-1)/n_i} with all rho_i != u_i and # {i:u_i<rho_i} - floor(sum rho)=ell. Unused t not divisible by s are positive. All these are exact labeled expansions with possible degree coincidences, not an assumption that all labels have distinct physical degree.

The earlier local arguments at ell<=0 and ell=1 remain valid with the choice of both gaps even if one of I,J is inactive. For clarity: at ell=0 one negative pair forces all u positive, paid by rho=0; two negatives force all u>1/2 and at least two active grids, so rho=0 and the two one-coordinate choices rho_i=1/n_i pay them. At ell=1, Ktr>=-1, and Ktr<0 needs one chosen h=2 and the other<=0. With all u positive, three singles pay every negative (if Ktr<0 at most two negative pairs). With exactly one zero u_j and Ktr>=0, the single plus rho_j=1/n_j pay up to two negatives if j active; if inactive, two negative pairs would require two gaps sharing j, impossible by gap geometry. With Ktr<0 the h=2 index must be j, the other chosen pair cannot be negative, and any remaining negative pair would require a third gap because it has an opposite zero coordinate. There is no third gap. The single alone pays Ktr. With two zeros no negative pair or h=2 is possible. This proves all ell<=1. At ell=3 the proof in Section 4 of the pinned short-span input uses only that one chosen index is a gap: (1) gives sum u+E/T<=delta+b-1<1/2, no h>=1; Ktr<0 would require h_I=h_J=0 and shared coordinate unwrapped for both. In gap I's nonwrap shift h_I=0 means both opposite coordinates wrap. In its wrap shift p_I/T=delta+2b_I>delta+b-1, and h_I=0 with shared coordinate unwrapped forces sum u>=p_I/T (H=0) or shared alpha>p_I/T (H=1), a contradiction. Higher ell do not occur. Thus only ell=2 remains.

At ell=2 no h_i=2, all A_i>=0 and Ktr>=-1. Call a label suspect if Ktr=-1 and A_I=A_J=0. Other labels are already nonnegative without Z or A_K. A suspect has some positive chosen h_i=1, i in {I,J}. Positive h_i cannot be a wrap shift: H_i=1 and no wrap would require sum u>=1+delta+2b_i>delta+b. Hence e_i>=1, H_i=2 and exactly one opposite coordinate wraps. If the other chosen h>=0, negativity of Ktr requires equality -1 in the carry bound, so the shared coordinate K is unwrapped for the positive gap. If the other h<0, its pair A=0 forces its own coordinate u=0, necessarily the wrapped coordinate of the positive gap. Again K is unwrapped. Therefore

    u_K >= alpha_K > 1+delta-v_i/T > 1/2,
    W := u_I+u_J < b-1-(E-v_i)/T <= b-1 < 1/2.            (2)

The final inequalities use E>=v_i. When e_K>=1 we have W<b-1-v_K/T. These bounds, not a finite scan, are the key.

## 3. Complete compensation when the two gap indices overlap

Let L=gcd(x_I,x_J)>1 and Q=lcm(x_I,x_J). Fix a full digit tuple e and physical degree D satisfying (1) for which at least one suspect label exists. Since gcd(x_K,Q)=1, u_K is uniquely determined by the fractional part of (D-E+sum a)/T. Every label at this same e,D has u_K as in (2), and the sum of its I,J coordinates is W+2-ell. Since 0<=W<1/2, only ell=1 or 2 is possible. At ell=1 both I,J coordinates are positive because their sum is W+1>=1, so the three singles pay all negatives including Ktr WITHOUT using any zero-selection monomial. Thus we can devote all zero-selection monomials at this e,D to the ell=2 compensation. For pair K the shifted residue representation can be chosen separately for this e,D: its sum over all labels of that physical degree is invariant by the exact residue reindexing. Triple rotations use I,J only, so they are not changed. All other e,D may keep their original minimum-sum representations.

If e_K=0, p_K/T=delta+2b_K>W since b_I+b_J<=1-delta. If H_K=0 at least one of the opposite coordinates wraps; if H_K=1 both alpha>p_K/T>W and both wrap; for p_K=T choose H_K=-1. In every case A_K=1 at every ell=2 label because u_K>0. Done.

If e_K>=1 choose a pair K representation with H_K=1, i.e. alpha_I+alpha_J=S:=1+delta-v_K/T. If v_K>d, the non-gap condition supplies a representation of C-v_K, giving exactly this sum (<1). If v_K<=d, the p_K/T=delta-v_K/T>=0 residue has L representations modulo 1; their alpha_I values span (L-1)/L>=1/2>p_K/T. They cannot all sum to p_K/T, so some sum to 1+p_K/T. This choice need not be minimum-sum. At the degree in question its use is valid, because all ell=1 labels have all three coordinates positive, singles suffice, and there are no other levels. By (2),

    S-W > 2+delta-b > 1/2.                              (3)

Write all ell=2 I,J grid pairs as

    u_I=a+j/L, u_J=b0+(k-j)/L,  j=0,...,k,
    W=a+b0+k/L, 0<=a,b0<1/L.

This description follows from the intersection subgroup of order L; since W<1/2 every displayed pair lies in the two grids and their interval [0,1). Likewise the representations of S are

    alpha_I=c+m/L, alpha_J=d0+(M-m)/L,
    S=c+d0+M/L, 0<=c,d0<1/L,

with both coordinates below 1. Let eps_I=1_(c<=a), eps_J=1_(d0<=b0), eps=eps_I+eps_J. All k+1 labels are strictly below alpha in both coordinates whenever m>=k+eps_I and M-m>=k+eps_J. These bounds are feasible with each digit <=L-1 if M>=2k+eps, since k<L/2 and some representation of S exists.

In (3), the difference of small-residue sums is strictly less than (2-eps)/L (nonpositive for each epsilon=1). Hence M-k > L/2-2+eps. For even L=2h we have k<=h-1 and M-k>=h-1+eps>=k+eps. So ALL labels are paid by A_K=1. For odd L=2h+1, k<=h and M-k>=h-1+eps. The only possible failure is k=h, M=2k+eps-1. In this case choose m=k+eps_I and M-m=k+eps_J-1; these digits are valid (L>=3) and strictly dominate every I coordinate and all but the largest J coordinate. Thus at least k of the k+1 labels have A_K=1. It suffices to find ONE zero-selection monomial of this physical degree, even if its original label had ell=1, since none of that level's terms need Z. No label-level matching assumption is needed.

Let N=gcd(n,Q). Each of the two gap conditions forces gcd(n,x_I),gcd(n,x_J)>1. If L is odd, N>=3 (N=2 would make both x even). Set rho=1-1/N. The fraction rho-W is in the pair lattice of denominator Q. If 1/N+1/L<=1/2 then rho-W>1/L. Every lattice number strictly above 1/L has a representation as a sum of strictly positive multiples of 1/x_I and 1/x_J: multiply by Q, use the coprime generators Q/x_I,Q/x_J whose product is Q/L, and choose the coefficient of the first generator in [1,Q/x_J] by a modular inverse. The remainder is a strictly positive multiple of the second. Therefore choose positive grid fractions gamma_I,gamma_J with sum rho-W<1; both are below 1. Put w_I=1-gamma_I, w_J=1-gamma_J, w_K=u_K. All w_i are in G_i and strictly between 0 and 1. The zero-selection term at t=n*rho (integer in [0,n-1]) and B_i digits x_i*w_i-1 is valid, and its degree is exactly D because rho+sum w=2+W+u_K. It pays the one possible leftover at this e,D. Different physical degrees or e-tuples cannot reuse this zero monomial.

The inequality 1/N+1/L<=1/2 always holds for odd L>=5: the only numerical exception N=3,L=5 would force 3|L. For L=3 it holds when N>=6; N=4 would force L even and N=5 would force 5|L. The remaining L=N=3 makes r_I=r_J=s, since x_I,x_J both contain the factor 3 and x_K is coprime to both. If both m_I,m_J=s+1, then v_I=v_J and a single label covers both pairs, contrary to indispensability. Hence at least one m>=2s+1, its b_i<(1+delta)/4, and b<5/4-3delta/4. By (2), W<1/4, so the exceptional odd case k=h=1 (requiring W>=1/3) never occurs. This completes ALL overlaps L>1.

## 4. Coprime gap indices, including the missing order-two reservoir

If L=1 all three x_i are pairwise coprime, n_i=gcd(n,x_i) are independent and r_i=s n_i. The two gaps give n_I,n_J,n_K>1. At any suspect label, u_K>0 and W<1/2. If both n_I,n_J>=3, find grid fractions rho_I>u_I, rho_J>u_J with rho_I+rho_J<1. The least strictly larger points exist because u_I,u_J<1/2, and their sum is at most W+1/n_I+1/n_J<1 whenever 1/n_I+1/n_J<=1/2. The only other coprime pairs >=3 are (3,4) and (3,5). For (3,4), if the size-3 coordinate is >=1/3 the size-4 coordinate is <1/6 and use (2/3,1/4); otherwise use 1/3 and the next size-4 point <=1/2. For (3,5) use (2/3,1/5) when the size-3 coordinate is >=1/3, and otherwise 1/3 and the next size-5 point <=3/5. Taking rho_K=0 gives Z>=1 at ell=2. Thus only n_I=2 (rename I,J if necessary), n_J odd>=3 remains.

If u_J<(n_J-1)/(2n_J), take rho_I=1/2, rho_J the next point <=(n_J-1)/(2n_J), rho_K=0. They pay the deficit. Otherwise for any unpaid suspect

    u_J >= 1/2-1/(2n_J) >= 1/3,  0<=u_I<1/(2n_J).      (4)

By (2), b>1+W>=4/3. If any m_i>=2r_i+1 then b_i<(1+delta)/4 and b<5/4-3delta/4, impossible. Therefore ALL m_i=r_i+1. In particular m_J=s*n_J+1. The gap opposite J has positive complement fractions beta_I,beta_K in G_I,G_K with sum (v_J-d)/T<1/m_J. The denominator of beta_I divides both x_I and n*m_J; because gcd(n,x_I)=2, it divides 2*m_J. Thus

    beta_I = 1/(2*m_J).                                 (5)

This is the only positive multiple of 1/(2*m_J) below 1/m_J. Choose k=s+1. Then k*beta_I>1/(2n_J)>u_I, k*beta_I<1, and k*beta_K<k/m_J<1/2<u_K (s>=2,n_J>=3).

We now use a zero-selection term from the **previously unused residue class** t=n-k, which is not divisible by s. Keep the two other repair digits fixed and increase the J digit by k: e'_J=e_J+k. It stays in range. Indeed (1),(2),(4), and the exact m values imply

    E/T < 1/(2n_J) + v_i/T,  i in {I,J},
    e_J < m_J/(2n_J*(1+delta)) + m_J/(2s+1)
        < s/2 + 1/(2n_J) + n_J/2 <= s*n_J-s-1 = r_J-k.

The final elementary inequality holds for s>=2,n_J>=3 (the difference is increasing in each and positive at 2,3). Thus e'_J<r_J. Also 0<t<n because n=s*n_I*n_J*n_K. Put

    w_I=1+u_I-k*beta_I,
    w_J=u_J,
    w_K=u_K-k*beta_K.

They belong to the three grids and are strictly between 0 and 1 by (4),(5) and the bounds above. They correspond to valid B_i digits x_i*w_i-1. The exact degree identity is

    E' + t*d + T*sum w - sum a
     = E + k*v_J + (n-k)*d + T*(1+sum u-k*(beta_I+beta_K)) - sum a
     = E + T*(2+sum u) - sum a = D.

This pays one unit, and is injective over ALL unpaid suspect labels: k is fixed for the system, the e' tuple uniquely recovers e, and the w tuple uniquely recovers u. It never uses a baseline zero monomial because t is not divisible by s. This closes the missing order-two case without any bounded search.

Sections 1–4 exhaust the three-indispensable-repair residual. Restore shortened boxes and other divisor factors, then use reciprocity. Combined with the exact dependency chain, the theorem follows.

## 5. Reproducible evidence and limitations

[Exact Python diagnostic](../sims/complete_three_exceptions_agent38.py) checks 627,880 abstract common-lattice instances (99 odd single-unit cases) and an explicit normalized genuine two-gap local deficit: s=22, n=2388012, x=(53332402,135,18091), m=(45,67,398003), r=(44,66,398002), e=(1,1,1), u=(0,1/3,18090/18091), ell=2. The original truncated reservoir has no term and Ktr=-1, all A_i=0. The new t=2387989 and digit increment k=23 give w=(111/134,1/3,14985/18091), an exact positive monomial of the same degree. Integral T can be taken as any common multiple of n, the x_i, and n*m_i; the normalized equalities are exact rational. The diagnostic is not a premise of the unbounded proof. Full coefficient expansion of this large example is unnecessary.

This is an author-complete dimension-independent companion theorem, using the earlier exact reduction and positivity lemmas and Agent33's C2-based deep repair theorem. No independent review of the new argument or all upstream companion inputs is claimed; novelty against external literature remains to be assessed. The four-weight original count is unchanged; neither general six-weight positivity nor the general four-or-more-nondivisor question is resolved. Suggested next research: independent full-chain review, then four-exception kernel (the exact divisor-kernel bound retains at most seven divisor labels).
