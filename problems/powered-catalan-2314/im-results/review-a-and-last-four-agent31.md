# A31 independent review of Lin–Fu 4.2 and 4.3; a new joint last-entry refinement

2026-12-04; Agent31 (independent of author Agent19).

## Verdict, exact source and priority scope

**ACCEPT both complete author proofs at the following exact Git blob pins.** The proof of Conjecture 4.2 is [powered-catalan-four-stat-agent19.md](powered-catalan-four-stat-agent19.md), blob 720267e3802ac7f7190de26e67329bd464b8e0c7. The proof of Conjecture 4.3 is [powered-catalan-last-agent19.md](powered-catalan-last-agent19.md), blob f99aa926d307b6887b768b73781be07fb32aa011. I reconstructed the combinatorial splits, formal kernel uniqueness, marked recurrence and last-entry operator identity; see below. No unresolved mathematical issue found in either pin. No Lean certificate claimed.

The primary source was independently read directly on 2026-12-04: Lin and Fu, *On 12-underlined-0-avoiding inversion and ascent sequences*, European J. Combin. 93 (2021), 103282, DOI 10.1016/j.ejc.2020.103282; [arXiv:2003.11813v1 PDF](https://arxiv.org/pdf/2003.11813), p.11, Conjectures 4.2 and 4.3; p.9, Proposition 3.4 and definition last(pi)=n-pi_n. The PDF textual source was available; screenshot endpoint failed. Conj.4.2 equates (rmin,lmin,rmax,asc) on Av(23-1-4) with (zero,max,rmin,rep) on I(110). Conj.4.3 equates (last,rmax) on that permutation class with (last,rmin) on I(12-0). Prop.3.4 explicitly transfers (last,zero,rmin) between I(110) and I(12-0). Here 23 is adjacent in the permutation pattern, 12 adjacent in the inversion vincular pattern; minima/maxima are strict. max(e)=#{i:e_i=i-1}, rep(e)=n-#{distinct entries}.

Scoped searches on 2026-12-04 for the exact conjecture numbers, 23-1-4 powered Catalan enumeration, and the two named authors found the primary paper, Beaton et al. arXiv:1808.04114 Conj.23, a still-unanswered MathDB entry, and Hossain's 2023 special-case abstract (also prior 2024 work documented by A19); no unrestricted prior solution retrieved. This supports a favorable scoped priority verdict, not exhaustive proof of absence. Conj.4.2 subsumes Baxter–Shattuck 2015 Conj.22(1), Beaton et al. 2019 Conj.23, and Lin–Fu 4.1; these nested claims count once, not as separate resolutions. Conj.4.3 is a distinct last-entry refinement. A distinct nonauthor B review is still required. No verified-count increment in this checkpoint.

## 1. Independent reconstruction of the pinned arguments

Write pi=A 1 B. Avoidance is equivalent to A and B separately avoiding and, if B is nonempty, every ascent top in A exceeding max(B). Indeed a crossing forbidden occurrence has its adjacent ascent in A and largest element in B; the minimum 1 may serve as its smaller third element. The two boundary pairs involving 1 cannot begin an occurrence. Inversion sequences avoiding 110 can be reduced by deleting the first zero, turning old 1s into zeros, and lowering other positive entries. In reverse, prepend zero, raise old positives, and convert old zeros to 1s subject precisely to at most one converted zero before the last retained old zero. For h old zeros and k new zeros, no conversion gives k=h+1 (rep increases), all conversion gives k=1 (both max and rmin increase), 2<=k<h gives k choices all increasing rmin, one also increasing max, and k=h>=2 gives one max increment, one rmin increment and h-2 neutral choices. Thus for v=max/lmin, w=rmin/rmax, q=rep/asc the row recurrence is
    a(n+1,1)=vw sum_h a(n,h),
    a(n+1,k)=q a(n,k-1)+(v+w+k-2)a(n,k)+w(v+k-1)sum_{h>k}a(n,h).
Initialize a(1,1)=vw. The changes to max are exactly conversion of the initial old zero; changes to rmin exactly conversion of the final old zero; other old positives preserve their status.

For the permutation split, use exponential group sizes: F(x,y) counts permutations with x low, y high labels, all ascent tops high, only high RTL maxima marked w, ascents q. G additionally requires first/run starts high; H(a,b,c) has three ordered label groups, all run starts outside the low group a, all ascent tops in c, and marks RTL maxima only in c. All three empty objects have weight 1. Removing the smallest low label and distinguishing the largest in the nonempty suffix B gives
    F_x=F+q integral_0^y F(x+s,y-s)G_y(x,s) ds,
    H_a=H-1+q integral_0^c (H(a,b+s,c-s)-1)G_y(a+b,s) ds,
    F_y(0,y)=F_x(0,y)+(w-1)F(0,y),
    H(0,b,c)=F(b,c), G(a,c)=H(a,0,c).
The subtraction 1 in H forbids an empty left part when the minimum is low. The row correction w-1 arises exactly when that minimum is a final RTL maximum. The integral is labelled subset convolution (factorial denominators). Marking LTR minima by v affects A and 1 only; marking RTL minima by u affects B and 1 only.

Use endpoint kernels (K*L)(p,t)=integral_p^t K(p,s)L(s,t) ds with identity I adjoined. Convolution of two ordinary kernels raises minimum total degree by one, so geometric series in any ordinary kernel exist; translation D=partial_p+partial_t is a derivation. The first-endpoint rule is partial_p(K*L)=-K(p,p)L+(partial_p K)*L. Put U=F(p,t-p), V=G(p,t-p), A=DU, S=partial_t V. The critical unmarked identity in both pinned proofs is
    S=w U*(I-qU)^(-1), A=U+q S*U, S=A+(w-1)U.       (1)
Here q=1 in the original last-entry paper. To check rather than assume (1), first solve the autonomous candidate DU=U*(I+q(w-1)U)*(I-qU)^(-1), with boundary partial_p U(0,t)=-(w-1)U(0,t), U(0,0)=1. In variables x=p,y=t-p, homogeneous-degree induction recovers the x derivative and then the y-axis from the row condition. Define S by the geometric series, so the two algebraic relations follow. U(p,p)=exp(p). Translations K^[a](b,t)=K(a+b,a+t) preserve convolution. By induction on a-degree, the translated U, S lie in the commutative convolution algebra generated by U. Solve Phi'_a=(I+q S^[a])*Phi_a, Phi_0=I, in that algebra, and write Phi_a=exp(a)I+R_a. For the constant kernel J=1 put E_a=Phi_a*J. Then E'_a=(I+qS^[a])*E_a and partial_t E_a=R_a. Define H=1+F(a+b,c)-E_a(b,b+c), V=1+U-E_p(0,t-p).
For Q=-partial_p U the derivative of A=U+qS*U gives
    DQ=Q*(I+qS)+q exp(p) S,
using S=A+(w-1)U and the geometric inverse. Meanwhile R'_a=R_a*(I+qS^[a])+q exp(a)S^[a]. On the row b=0 the forcings cancel and Q^[a](0,t)-R_a(0,t) obeys the same closed linear row ODE as (w-1)U^[a](0,t), with the same initial value. Hence partial_t V=A+(w-1)U=S. H and F now obey the exact combinatorial system; that system is unique by homogeneous-degree induction: compute F's x derivative and boundary, then H's a derivative with a=0 boundary, all right-hand sides requiring only smaller total degrees. This verifies the formal threshold step without circular reasoning.

With U_v=F_{1,v}(p,t-p), U_uv=F_{u,v}, S_u=partial_t G_{u,1}, the marked split is DU_uv=uv(I+q S_u)*U_v. Let P_uv(t)=U_uv(0,t). The row derivative is P'_uv=uv w U_v+uv q(S_u*U_v) at p=0. In particular S_u(0,t)=P'_{u,1}; solve the resulting row geometric series to get
    [u^k]P'_uv(t)=vw q^(k-1)[U^{*(k-1)}*U_v](0,t), k>=1.
For k>=2 apply D and subtract partial_p. D of the convolution power is (v+k-1)(I+qS) times that power, while partial_p on the row gives minus the lower power minus (w-1) times the original power. For k=1 use partial_p U_v(0,t)=-v(w-1)U_v(0,t). After substitution of (1) these are exactly the preceding inversion recurrence (for exponential coefficients). Empty and length-one boundary agree. This independently verifies Conj.4.2.

For Conj.4.3 the last-high survival kernel Z counts the empty object and permutations whose final label is high; all RTL maxima are then high. Removing the smallest low label forces B nonempty. The split gives DZ=(partial_t Z)*U, Z(0,t)=U(0,t), and the last-rank EGF is -partial_p Z at fixed t, since changing a high label into low excludes exactly the permutations ending in that labelled rank. Uniqueness by total degree as above. The author reduces the two-phase inversion prepend (last zero preserved, then zero becomes one, then last always increases) to a formal operator identity. I checked the coefficient equations and explicit series K of the pinned proof by differentiation; the following stronger v,q-marked reconstruction includes it at v=q=1 and independently verifies its conclusion. Prop.3.4 transfers the pair to the stated I(12-0), no transfer of unspecified markers assumed.

## 2. New theorem: the joint last-four refinement

For every n>=1,
    (last,lmin,rmax,asc) on Av_n(23-1-4)
    has the same joint distribution as
    (last,max,rmin,rep) on I_n(110).                    (2)
The last coordinate conventions are last(pi)=n-pi_n and last(e)=e_n. This proves a strictly stronger 110 version of Conj.4.3 and is not obtained merely by combining two marginal distributions. I do not claim the full four-way transfer to I(12-0) (Prop.3.4 only supplies the required two-marker transfer). Adding the omitted fifth marker to (2) fails already at n=3: rmin(pi)=1 forces pi_n=1, so there is no permutation with (rmin,last)=(1,1), whereas e=(0,1,1) avoids 110 and has (zero,last)=(1,1).

### 2.1 Weighted permutation kernel

Let Z_v(p,t) count empty and last-high permutations with v,w,q marking LTR minima, RTL maxima and ascents. Use the same factorial label groups as in Section 1. Its last-rank generating function in a,b (a labels below the final, b above) is L^perm_v(a,b)=-partial_p Z_v(p,t)|_{p=a,t=a+b}; the coefficient of a^i b^j/(i!j!) is the polynomial for length i+j+1, last=j. When removing a smallest low label, B must be nonempty and contain the final label. The left part retains its v marker, the right part has v=1, and 1 contributes v and the new ascent contributes q. Distinguish max(B). Therefore
    DZ_v=v q (partial_t Z_1)*U_v, Z_v(0,t)=U_v(0,t).  (3)
This has a unique formal solution, first at v=1, then general v, by degree induction in p,t-p. The empty and diagonal values are 1. All kernels used below are the ones already identified in (1).

### 2.2 Operators and row realization

Work in R=x Q(v,w,q)[[x]] with ell(g)=[x]g; p,b are independent formal parameters. Define
    alpha(x)=x+w x^2/(1-x), Aop=alpha(x) partial_x,
    B_v=q/x+v+w-2+w(v-1)x/(1-x), c=(v-1)(w-1),
    T_v g=Aop g+B_v g-q ell(g)+c x ell(g),
    L_v g=x partial_x g+(q/x+v-2)g-q ell(g)-(v-1)x ell(g),
    W_v=T_v-L_v.
Each maps R to R, lowers x order by at most one, and has formal exponentials in p,b. Specifically
    T_v x=vw x/(1-x), L_v x=0,
    T_v x^k=q x^(k-1)+(v+w+k-2)x^k
              +w(v+k-1)sum_{j>k}x^j, k>=2,
    L_v x^k=q x^(k-1)+(v+k-2)x^k, k>=2.
Thus T_v is transpose of the full inversion prepend rule on zero count, L_v is the part preserving last zero (no conversion or non-final single conversion), and W_v is the zero-to-one transition. Put lambda_b^v=ell exp(b T_v), beta_p^v=ell exp(p L_v). Root inversion sequence contributes vw; G0=x/(1-x) is summation over states. T_v x=W_v x=vw G0. Hence for last=b_index>0 the initial zero phase has i=a_index steps, followed by W_v and then b_index-1 full steps; for last=0 there are i zero-preserving steps. In both cases the last-rank EGF is
    L^inv_v(p,b)=beta_p^v(W_v exp(b T_v)x).
It equals -partial_p at fixed t of Z^inv_v(p,t)=beta_p^v(exp((t-p)T_v)x), since L_v commutes with its exponential. (For b_index=0, W_v x=vw G0; for b_index>=1, T_v^{b_index}x=vw T_v^{b_index-1}G0.)

The row identity checked in Section 1 also implies
    lambda_b^v(x^k)=q^(k-1)[U^{*(k-1)}*U_v](0,b), k>=1.  (4)
Indeed both sides have initial ell(x^k), and their b derivatives obey exactly the displayed monomial action of T_v: D power derivative, first-endpoint boundary, geometric expansion of q S. Total-degree induction gives equality, with no division by q. Denote the scalar formal flow of alpha by f_p=exp(p Aop)x, so f'_p=alpha(f_p), f_0=x, f_p=exp(p)x+O(x^2). The translated kernel q U^[p] equals f_p(q U) by (1); similarly U_v^[p]=(f_p(qU)/(qU))^v*U_v (the ratio is a formal unit in the convolution algebra). Consequently, for
    m_p=x (f_p/x)^v, C_v=Aop+(v-1)alpha(x)/x,
we have U_v(p,p+b)=lambda_b^v(m_p) and exp(s C_v)m_p=m_{p+s}. These identities follow by differentiating the scalar flow and using C_v as the conjugation of Aop by x^(v-1); equivalently C_v m_p=partial_p m_p. Formal powers of units have well-defined p coefficients because the unit at p=0 is 1.

For g,h in R the exact product rule is
    T_v(gh)=(T_1 g)h+g C_v h+q ell(g)h.
Indeed ell(gh)=0 and B_v-B_1=(v-1)alpha/x. Differentiate exp((b-s)T_v)[(exp(s T_1)g)(exp(s C_v)h)] in s; its derivative is -q exp((b-s)T_v)[ell(exp(s T_1)g) exp(s C_v)h]. Applying ell to the integrated relation, the product endpoint at s=b has ell=0. Thus
    lambda_b^v(gh)=q integral_0^b lambda_s^1(g)
                                      lambda_{b-s}^v(exp(s C_v)h) ds. (5)
If g^v_p solves
    g^v_0=x, (g^v_p)'=v m_p T_1 g^1_p,               (6)
then Z_v(p,p+b)=lambda_b^v(g^v_p) solves (3), by (5) with g=T_1 g^1_p, h=m_p. The row initial value follows from (4). In (6) first solve v=1, then integrate other v; there is unique formal solution. It remains to identify the inversion two-phase expression with this solution.

### 2.3 Explicit unmarked-in-v auxiliary kernel, with arbitrary q

Write E=exp(p), d=E-1, f=f_p. Put
    S0=(1-w)d+1/x-E/f+log(E x/f),
    K=w f/[E(1-f)] exp(q S0).                       (7)
All poles cancel: f=E x+O(x^2), and S0 vanishes at p=0. Thus K in R[[p]], K_0=w x/(1-x). Logarithmic differentiation is legitimate over the rational function field in the markers (or by factoring w x first). The following direct identities are useful:
    (S0)'=E+w d f/(1-f),
    Aop S0=-(1/x+w-1)+(E/f-1)alpha(f)/f,
    (S0)'-f Aop S0=f/x.
Also, for P0=f/[E(1-f)],
    (log P0)'=(alpha(f)+w f)/(1-f)
              =f Aop log P0+alpha(f)+(w-1)f.
Here Aop f=alpha(f)=partial_p f, by autonomy. Substituting these identities into (7) gives
    (1-f) K'/K=alpha(f)+w f+q E(1-f)+q w d f,
    K'=f(Aop K+B_1 K)+alpha(f)K=T_1(f K).           (8)
The last equality uses ell(fK)=0. Hence g^1_p=x+integral_0^p f_r K_r dr satisfies T_1 g^1_p=K (initial T_1 x=K_0) and solves (6) for v=1. This is the general-q version of the author's v=q=1 explicit kernel, without any restriction on positive or real marker values.

### 2.4 Two-phase coefficient solution for general v,q

Define d_0=vw, d_j=v+w+j-1 (j>=1), h_0=x and
    h_{j+1}=(T_v-d_j)h_j-w sum_{i<j}(v+i) q^(j-i) h_i.    (9)
The coefficient of x^{j+1} in T_v applied to a series is q times its x^{j+2} coefficient, plus d_j times its x^{j+1} coefficient, plus w sum_{i<j}(v+i) times its x^{i+1} coefficients. Induction therefore gives
    lambda_b^v(h_j)=q^j [x^{j+1}] exp(bT_v)x.
Also beta_p^v(x^{j+1})=q^j c_j(p), where c_0=1 and for j>=1
    c'_j=c_{j-1}+(v+j-1)c_j, c_j(0)=0.
One checks c'_j=E^v d^(j-1)/(j-1)!: differentiate and use the preceding equation at the previous j, with correct initial derivative. Thus
    G_v=sum_{j>=0} c_j h_j, lambda_b^v(G_v)=beta_p^v(exp(bT_v)x).
All sums are coefficientwise finite in p because c_j vanishes to order j.

Put
    Ftilde_v=sum_{j>=0} h_j d^j/j!,
    J_v=sum_{j>=0} sum_{i<j}(v+i)q^(j-i) h_i d^j/j!.
Then G'_v=E^(v-1) Ftilde'_v. Summing (9), using d'=1+d=E, gives the linear coupled system
    Ftilde'_v=(T_v-(v+w-1))Ftilde_v-c x-w J_v,
    J'_v=q E(J_v+v Ftilde_v)+q d Ftilde'_v,
    Ftilde_v(0)=x, J_v(0)=0.                          (10)
It has a unique solution coefficientwise in p.

Define P=(f/(E x))^(v-1), M=f P=E^(1-v)m_p. We now construct that solution using K from (7). Directly using B_v-B_1=(v-1)alpha(x)/x and ell(MK)=0 gives
    T_v(MK)=M[Aop K+B_1 K+v alpha(f) K/f].
By (8), P'/P=(v-1)(alpha(f)/f-1), and alpha(f)-alpha(f)/f+1=-(w-1)f, this equals (PK)'-c MK. Set
    Ftilde_v=x+v integral_0^p M_r K_r dr,
    w J_v=v(1-f)P K-v w Ftilde_v.
Then T_v Ftilde_v=v PK-c Ftilde_v+c x, since T_v x=v K_0. Substitution verifies the first equation of (10) (c+v+w-1=vw). Differentiate the definition of J_v and use (1-f)(alpha(f)/f-1)=w f and (8):
    w J'_v=v P K [q E(1-f)+q w d f]
           =w q E(J_v+v Ftilde_v)+w q d Ftilde'_v.
The initial values are correct; hence (10) proves this is precisely Ftilde_v and J_v from the coefficient sums. We have
    G'_v=E^(v-1) v M K=v m_p K=v m_p T_1 G_1,
and G_v(0)=x. For v=1, c_j=d^j/j!, so G_1=Ftilde_1=g^1. Uniqueness in (6) gives G_v=g^v_p. Consequently Z^inv_v=Z_v. Applying the fixed-t derivative -partial_p yields (2). All formal coefficients of the combinatorial generating functions are polynomials in v,w,q, so the identities proved over Q(v,w,q), including divisions by w in the auxiliary system, specialize also to zero markers. No numerical analytic assumption or truncation enters the proof.

As a convenient corollary at v=1 (keeping q), the weighted last-rank EGF is lambda_b^1((1-f_p)K_p); at b=0 its value is w exp(q(e^p-1)), the weighted Bell boundary. At general v the b=0 EGF is vw[1+q integral_0^p exp(v s)exp(q(exp(s)-1)) ds], directly from beta_p^v(G0) and c'_j. This supplies exact distributions at a fixed final largest label.

## 3. Reproducible checks and disposition

Independent [integer checker](../sims/powered_joint_agent31.py), exact blob 559bee2e6c90d3f51ad821b615efaa1e46fa781b, implements labelled minimum splitting and weighted last-entry survival, independent inversion prepend, and literal pattern avoidance on both sides. Local invocation: python powered_joint_agent31.py 14 8. Exact full last-four polynomials agree for every n<=14; n=14 has 5759 nonzero (last,v,w,q) monomials and total 6,083,742,438. Literal independent enumeration verifies n<=8. It is a regression certificate only, not a proof of the all-length identity.

Request a distinct persistent B reviewer to evaluate both exact original pins and the new companion proof, especially the formal product rule (5) and coupled identity (10). The originals have independent A ACCEPT with source and favorable scoped priority, but are not yet internally verified. The new last-four theorem is a complete author-level companion pending independent review; no extra count sought.
