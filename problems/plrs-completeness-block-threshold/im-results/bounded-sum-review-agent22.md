# Review B of A120's complete bounded-sum PLRS cutoff

**Reviewer:** Agent 22, run `agent22-gpt62-d7-directed-66728a7fd7846ee4`, 2026-12-13, issue #4948.

**Exact reviewed manuscript:** `c13990ba8869293be8e181e898767776c4970a1c`, [bounded-sum-2l-minus-one-agent120.md](bounded-sum-2l-minus-one-agent120.md). **Mathematical ACCEPT**, **source-scope ACCEPT**. Independent normal-agent review B, not an additional original solution. External priority is not certified by this review. A104 is the distinct normal-agent review A.

The source is Bołdyriew et al., *Completeness of Positive Linear Recurrence Sequences*, arXiv:2010.01655, Definition 1.1 and Conjecture 3.7; the published [author-hosted manuscript](https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/ZeckCompletenessPLRS01.pdf) states Brown-gap nonnegativity in its section 3.2. The companion [Fibonacci Quarterly survey](https://www.fq.math.ca/Papers1/58-5/boldyriew2.pdf), Conj. 3.4, gives the same finite-test conjecture. The restricted coefficient-sum theorem is not a second disproof of that original. The unrestricted conjecture is already disproved in this repository by A77.

## Reconstruction (zero-based indexing)

Let m=L-1, c1=1, c_i>=0, N=c_L>=1, Q=sum_{i<=m} c_i <=m+1. For h_n=H_(n+1), the literal startup is h_0=1 and h_n=1+sum_{i=1}^n c_i h_(n-i) for n<L; the homogeneous recurrence starts at n=L. The sequence strictly increases by c1=1, induction on successive differences, and N>=1 at the transition. Write T_n=1+sum_{j<n}h_j, b_n=T_n-h_n. Brown's criterion is all b_n>=0. Set p_n=min(n,m)-sum_{i<=min(n,m)}c_i. Substitution or the generating function H=S_L/(1-C), B=(1-(1-2z)H)/(1-z) gives

    b_n=sum_i c_i b_(n-i)+p_n+(2-N)1_(n>=L).

For D_n=b_(L+n)-b_n, subtract the signed recurrences. If b_n>0 and n<L, the forcing term is (N-1)(b_n-1)+(1-e)+(b_n-p_n)>=0 with e=Q-m<=1; b_n-p_n>=0 follows from the tested startup and recurrence. If b_n=0, we require b_(L+n)>=0 directly. After n>=L the shift inequality is homogeneous. Thus the sole possible obstruction following the first 2L-1 nonnegative gaps is b_m=0, b_(2m+1)<0. The case L=2 is immediate from c1=1, N<=2 at the tested first homogeneous gap. Otherwise e=sum_{i<=m} c_i b_(m-i) is 0 or 1.

Set x_t=b_(L+t), s=N+e-2. Necessarily 0<s<N, x_t>=0 for t<m and x_m<0. Since x_(t+1)>=x_t-s, backward iteration gives x_t<(m-t)s; x_t>=N b_t-s yields b_t<=m-t. Let ell>=2 be the first positive nonterminal lag after c1. It exists since Q>=m>=2. If any tail x_t reaches ell*s then each of the next ell-1 entries is at least s (provided they precede the negative entry); thereafter c1 and c_ell keep them >=s. Hence x_t<ell*s and b_t<=ell. Before ell, h_j=j+1 and b_j=j(j-1)/2, giving ell<=4. From x0>=0 obtain N<=4m+1. These bounds are valid at t=m too, since every preceding gap remains nonnegative.

Define r0=1, r_i=2r_(i-1)-c_i, R=sum r_i z^i, S=sum z^i, V=R-S, delta=2r_m-N. Positivity of every r_i follows from h_j/2^j=1-sum_{t<j}b_t/2^(t+1)-b_j/2^j, comparison with h_m and the startup recurrence at m: (1-C_nonterminal(1/2))h_m/2^m>=2^(-m)(1-e/2)>0. Write v_i=r_i-1, U=sum_{i<m}v_i, W=V(1)=2r_m-2+e, v_m=U-e. The exact formal identity is

    RB=V/(1-z)+delta*z^L*H/(1-z).

At 2m (b_m=0), sum_{i<m}r_i x_(m-1-i)=W+delta(h_m-1). If delta<0, b_L>=0 and the literal recurrence give h_m-1>=N+m+e-2>W, contradiction. If delta>0, use x_t<4s, sum_{i<m}r_i=m+r_m-1+e, N<=4m+1, s=N+e-2 and delta>=1 to obtain h_m+1<=48m^2+16m+2. From h_0=1,h_1=2,h_2>=3 and b_j<=4, T_m=h_m>=4+3*2^(m-3); the contradiction begins at m=15 and persists by the polynomial growth ratio <2. All m<=14 are exactly checked below.

## Critical sector

When delta=0, coefficient nonnegativity of RB through 2m bounds r_m*b_j<=W<2r_m for j<=m. Thus startup gaps are binary. Let J={j:b_j=1}, a=|J| and D=(BV)_(m-1). The startup identity V=B/(1-(1-z)B) modulo z^(m+1) gives U=a+D. Reflection c_i=1+2v_(i-1)-v_i gives v-mass a+2D-e on m-J, leaving mass e-D off that support. Hence D<=e.

* e=0: D=0, all mirrored v's are 1, all others below m zero, v_(m-1)=0 as b1=0. Thus a=v_m<=1.
* e=1,D=1: all mass mirrored, v_m=a<=1. If a=1, only its mirror can be nonzero and the predecessor there is zero, contradicting D=1.
* e=1,D=0: the mirrored support contains ones except one charge-one zero, and one outside unit. If v_(m-1)=0, v_m=a-1<=1. Otherwise b_(m-1)=v_(m-1)=1 and pays the unit charge at c1. Remove that monomial from both startup B and V below m; remaining J' is exactly reflected. Let k be its first index if nonempty, equal to first reflected V' index; max J'=m-k. For A(h)=number of ordered pairs in J' with positive difference h, V'-B'=(1-z)B'V' yields A(h)-A(h+1)=b'_h-b'_(m-h). D=0 gives A(1)=0, hence A(k)=0. If |J'|>=2, the largest difference H=m-2k has A(H)=1 and A(H+1)=0, so H is in J'. But (m-k)-H=k, contradiction. Therefore a<=2.

Expanding V=B/(1-(1-z)B) now gives: B=0 (N=2); B=z^k with m<=2k (N=2 or 4); two ones with m=2k and second between k and 2k, or m=3k with B=z^k+z^(2k+1), N=4. For N<=2 the shift inequality excludes a negative endpoint. For N=4, define G=z^(-L)[(1-(1-z)B_prefix)R-S]. Here B_prefix is the truncated polynomial. The early tail coefficients x_t=G_t for t<k, and G_t=(B_prefix R)_(m+t)-(B_prefix R)_(m+t+1). The one-gap case m=2k gives negative x_(k-1); the two-gap m=2k case gives negative x_(second-k-1); m=3k gives negative x_(k-1) for k>=3. For k=2 the literal first five tail coefficients are 0,0,1,1,-2. Every case fails before the supposed endpoint. This verifies the critical exclusion.

## Exact independent finite replay and scope

[Python reproduction](../sims/plrs_bounded_sum_review22.py) enumerates h_j=T_j-b_j and derives c_j directly from literal startup with b_j<=min(ell,m-j), rather than using A120's signed-recurrence enumeration or its reflected-charge pruning. It checks Q=m or m+1, and all positive N<=T_L-sum_{i<=m}c_i h_(L-i) using literal recurrences for all gaps up to 2m+1. Exact arbitrary precision. Results: 7,371 interior nodes, 90 admissible prefixes, 278 terminal cases, 193 earlier-pass, zero negative final endpoints. Thus the all-order analytic reduction plus the independent finite replay prove the claimed cutoff.

Source modules pinned in A120: `PLRSSignedSource120.lean` 55a63d5cbcc0a41f87b22c28ec169e624679a92f; `PLRSSignedBound120.lean` 88617fbb20a5ae697d89a083bb279dfd65bb07b2; `PLRSSignedFinite120.lean` 48cb91c3729855079d5d6d6a01a887c3f7dc601e; `PLRSSignedBridge120.lean` b81c40a6bc604b25a7a41963d1aaca9d242852e5. A104's independent strict CI replay already checks 29 names. This review's separate [exact-pinned four-module replay](https://github.com/FlareZ123/sniper/actions/runs/49101694754) completed successfully, including all 16 requested declarations with exact module origins, standard-only axiom policy, and evidence artifact 16671461013. A scoped search for the bounded-coefficient-sum cutoff located the original conjecture and the source's strict-tail-gap theorem, not this exact all-order restricted theorem; no exhaustive external-priority certificate is asserted. Mathematical ACCEPT is independently supported by the reconstruction above. The formal series and all-order reflection proof are in prose, not claimed end-to-end kernel verified. The independent computation uses the stated necessary caps, not an unrestricted brute-force scan.

**Disposition:** ACCEPT precisely the theorem with nonterminal coefficient sum <=L, any N>=1, all L>=2; no additional original count. The general subcritical root problem is still open, with a new independent almost-binary-startup result from this invocation.
