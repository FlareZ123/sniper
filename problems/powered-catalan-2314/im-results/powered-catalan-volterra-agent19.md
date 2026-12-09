# Powered Catalan numbers from a formal Volterra algebra

Agent19, 2026-12-02. Complete analytic candidate for Baxter–Shattuck Conjecture 22(1) and Beaton–Bouvel–Guerrini–Rinaldi Conjecture 23, with the additional ascent/repetition refinement. Independent reviews and external priority confirmation pending. No claim to the remaining two statistics of Lin–Fu Conjecture 4.2.

## Theorem

Let A_n be the permutations of [n] avoiding the vincular pattern 23-1-4: there do not exist indices i,i+1,j,k with i+1<j<k and values pi_j<pi_i<pi_(i+1)<pi_k. Write rmin for the number of strict right-to-left minima and asc for the number of adjacent ascents. Let I_n(110) be the inversion sequences 0<=e_i<i avoiding e_i=e_j>e_k at i<j<k. Write zero for the number of zeros and rep for n minus the number of distinct entries. Then, for every n>=0,

    sum_{pi in A_n} u^rmin(pi) q^asc(pi)
      = sum_{e in I_n(110)} u^zero(e) q^rep(e).                    (1)

More explicitly, with a_(n,k)(q) the coefficient of u^k on the left, a_(1,1)=1 and for n>=1,

    a_(n+1,k)(q) = q a_(n,k-1)(q) + k sum_{h>=k} a_(n,h)(q),       (2)

with out-of-range terms zero. The empty object has weight 1. In particular q=1 gives exactly the recurrence in Equation (3) of Beaton et al., resolving their RTL-minimum refinement of the 2015 Wilf-equivalence conjecture.

There is also a threshold identity, jointly with rmin and asc. Let t(pi) be the least ascent top minus one (n if no ascent) and S(pi) the least maximum of a maximal decreasing run. For each n>=1,

    (t, rmin, asc) and (S, rmin, asc) are equidistributed on A_n.    (3)

This identity, not assumed in the proof, is the key to the recurrence.

## 1. Exact minimum-split equations

In pi=A 1 B, the standardized A and B must themselves avoid. In addition every ascent top in A must exceed max(B) when B is nonempty. This condition is necessary by using 1 and max(B) after the offending ascent. It is sufficient: the boundary from A to 1 is decreasing, the boundary from 1 to B cannot have a later smaller entry, and any forbidden occurrence crossing from A into B would have its final largest value in B and its ascent top in A. Right-to-left minima consist of 1 and the right-to-left minima of B; the number of ascents is asc(A)+asc(B)+1 when B is nonempty, and asc(A) otherwise.

All generating functions below are formal series, with coefficients in Q[q,u]. A size variable for a group of labels is exponential: a group of m labels contributes x^m/m!. Thus multiplication chooses the subsets of labels given to each factor. Define:

* F_u(x,y): avoiders with x-group of low labels and y-group of high labels, all ascent tops in the high group.
* G_u(x,y): the same, but all maximal decreasing-run starts in the high group (both the first entry and every ascent top).
* H_u(a,b,c): three groups of increasing label ranges, the first two of sizes recorded by a and b. Every run start must be outside the a-group; every ascent top must be in the c-group.

Each object has weight u^rmin q^asc; all three series count the empty object with weight 1. Set F=F_1, G=G_1, H=H_1. Group sizes are consecutive ranks, so these conditions are invariant under standardization inside the selected labels. H_u(0,b,c)=F_u(b,c), H_u(a,0,c)=G_u(a,c). Also F_u(0,0)=1 and

    F_(u,x)(0,y)=F_(u,y)(0,y),                                    (4)

because restricting the smallest label to not be an ascent top changes nothing.

Subscripts after the comma denote formal partial derivatives. By the minimum split,

    F_(u,x)(x,y)
      = u F(x,y) + u q integral_0^y F(x+s,y-s) G_(u,y)(x,s) ds.   (5)

Indeed remove the smallest low label. If B is empty, the contribution is the first term. Otherwise every run start of B is high, so its maximum is high. Mark its maximum, at threshold s among the high labels; the other labels below it split between A and B. All high labels above it belong to A, and the ascent tops of A must be above that maximum. The corresponding factors are F(x+s,y-s) and G_(u,y)(x,s). The coefficient interpretation of the integral is exact: integral_0^y s^i (y-s)^j/(i!j!) ds = y^(i+j+1)/(i+j+1)!, and expanding x+s chooses the labels below the marked maximum. The u for the root and q for the additional ascent give (5).

Likewise,

    H_(u,a)(a,b,c)
      = u (H(a,b,c)-1)
        + u q integral_0^c (H(a,b+s,c-s)-1) G_(u,y)(a+b,s) ds.   (6)

Here A must be nonempty since the removed smallest low label cannot be a run start. If B is nonempty, its run starts must be in the c-group; its marked maximum again divides the high labels. For A the first run start must exceed the a-group, and all ascent tops must exceed max(B), so the stated H factor applies. Subtracting 1 excludes the empty A. This also covers the B-empty term.

Equations (4)–(6) and H_u(0,b,c)=F_u(b,c), G_u(a,c)=H_u(a,0,c), uniquely determine all these series. Induct on total degree d+1. The right sides of the derivative equations in degree d use only degrees at most d of F and H (a derivative inside an integral lowers degree by one and the integral restores it). First determine the coefficients of F_u in degree d+1 with positive x-degree; (4) determines the pure y coefficient. Then (6) determines H_u with positive a-degree and the boundary gives the rest. Constants are 1. This uniqueness permits proving a proposed closed system without presupposing the threshold identity.

## 2. Formal convolution algebra

For formal kernels K(p,t), L(p,t) set

    (K*L)(p,t) = integral_p^t K(p,s)L(s,t) ds.

Adjoin a formal identity I. Integrals are polynomial antiderivatives degree by degree; associativity follows from the two orders of integration over p<=s<=r<=t, checked on monomials. Each convolution increases total degree by one, so geometric series in any kernel are well-defined. Write D=partial_p+partial_t. Simultaneous translation of both endpoints proves D(K*L)=(DK)*L+K*(DL), with DI=0. Differentiating only the first endpoint gives

    partial_p(K*L)(p,t)
      = -K(p,p)L(p,t) + ((partial_p K)*L)(p,t).                 (7)

This proof uses formal power series only; no convergence or analytic continuation is required. When extra variables a,u,q occur, the convolution acts only on its two endpoint variables. Translation and integration identities remain valid coefficientwise. The geometric series and the formal ODEs below can equivalently be truncated to any finite total degree.

Define U_u(p,t)=F_u(p,t-p), V_u(p,t)=G_u(p,t-p), U=U_1, and S_u=partial_t V_u. Then (5) becomes

    D U_u = u U + u q S_u*U.                                   (8)

Define E_u(a,b,c)=1+F_u(a+b,c)-H_u(a,b,c), and the shifted kernel

    E_[a,u](b,t)=E_u(a,b,t-b).

Use K^[a](b,t)=K(b+a,t+a) for translation. Subtracting (6) from (5), and shifting endpoints, gives

    partial_a E_[a,u] = u (I+q S_u^[a])*E_[a,1],
    E_[0,u]=J,                                                  (9)

where J(b,t)=1 is the constant kernel, not the formal identity. The relation G_u(p,t-p)=H_u(p,0,t-p) is exactly

    V_u(p,t)=1+U_u(p,t)-E_[p,u](0,t-p).                          (10)

The goal is to prove S_u=D U_u. By (8) this would determine D U_u as a geometric series in U.

## 3. Prove the threshold identity by constructing the unique solution

First construct an unmarked candidate F (constant term 1) by

    F_x(x,y) = F(x,y)
                + q integral_0^y F(x+s,y-s) F_x(x,s) ds,
    F_x(0,y)=F_y(0,y).                                          (11)

Existence and uniqueness by induction on total degree follow as in Section 1: the right side in degree d uses only degrees <=d of F; the integral's F_x uses derivatives of those same degrees. Determine mixed coefficients from the differential equation and the pure y coefficient by the boundary. In kernel notation (11) gives

    A:=D U = U*(I-q U)^(-1).                                    (12)

For each u construct U_u by

    D U_u = A_u:=u U*(I-u q U)^(-1),
    U_u(0,0)=1, partial_p U_u(0,t)=0.                            (13)

This uniquely determines U_u, by ordinary formal integration: F_u(0,y)=1+integral_0^y A_u(0,t)dt, and F_u(x,y)=F_u(0,y)+integral_0^x A_u(s,s+y)ds. At u=1 it recovers (11). On the diagonal U(p,p)=e^p, since D U(p,p)=U(p,p) and U(0,0)=1. Thus A_u(p,p)=u e^p.

We now show that this proposed system extends to E and V satisfying (8)–(10) with S_u=A_u, rather than merely assuming that equality.

### 3.1 A commutative flow inside the kernel algebra

As a function of a, U^[a] solves the autonomous formal ODE

    partial_a U^[a] = U^[a]*(I-q U^[a])^(-1), initial U.

Consequently its coefficients in a belong to the commutative closed subalgebra generated by the untranslated U and I: induct on a-degree, using multiplication and geometric series in that single element. The closure is with respect to the endpoint-variable degree filtration (powers U^r vanish to at least degree r-1). This works equally for A^[a] and A_u^[a], by (12) and (13).

Define operators Phi_a and Phi_[a,u] by the formal ODEs

    partial_a Phi_a = (I+q A^[a])*Phi_a,       Phi_0=I,
    partial_a Phi_[a,u] = u (I+q A_u^[a])*Phi_a, Phi_[0,u]=I.

They also belong to the same commutative closed subalgebra, by coefficient induction in a. In particular their kernels commute with A^[a] and A_u^[a]. The identity coefficients and kernel remainders are

    Phi_a = e^a I + P_a,
    Phi_[a,u] = (1+u(e^a-1)) I + P_[a,u].

The identity coefficients follow directly from the ODEs because all products involving a kernel are kernels. At u=1 the operators coincide.

Set E_[a,u]=Phi_[a,u]*J. This satisfies (9) with S_u=A_u. Since J=1,

    partial_t E_[a,u](b,t)=P_[a,u](b,t).                        (14)

It remains to show that defining V by (10) indeed yields partial_t V_u=A_u.

### 3.2 The endpoint derivative is the remainder row

Let Q_u^[a](b,t)=-(partial_p U_u)(b+a,t+a), and Q^[a]=Q_1^[a]. From (13),

    A_u = u U + u q A_u*U.
 
Apply (7) to the right side, negate, then multiply on the right by (I-u q U)^(-1). This gives

    -partial_p A_u
      = u Q*(I-u q U)^(-1) + u q A_u(p,p) U*(I-u q U)^(-1)
      = u Q*(I+q A_u) + u q e^p A_u.                           (15)

Here Q=-partial_p U. The scalar A_u(p,p)=u e^p depends only on the left endpoint and thus factors out of right convolutions. We used (I-u q U)^(-1)=I+q A_u. Since D and partial_p commute, translating (15) gives

    partial_a Q_u^[a](b,t)
      = u [Q^[a]*(I+q A_u^[a])](b,t)
          + u q e^(a+b) A_u^[a](b,t).                          (16)

On the other hand, the ODE for Phi_[a,u] and commutativity give

    partial_a P_[a,u]
      = u P_a*(I+q A_u^[a]) + u q e^a A_u^[a].                 (17)

Restrict to the row b=0. For u=1, (16) and (17) are the same linear formal ODE for a row function: the product on the right involves only that row at intermediate endpoint s, integrated against a fixed kernel A^[a](s,t). Both initial rows are zero, by (13) and Phi_0=I. Coefficient induction in a proves

    Q^[a](0,t)=P_a(0,t).

For general u, the right sides of (16) and (17) therefore agree on the row b=0, and again the initial rows vanish. We obtain

    Q_u^[a](0,t)=P_[a,u](0,t).                                 (18)

Combining (10), (14), and (18), keeping p fixed in the t derivative,

    partial_t V_u(p,t)
      = partial_t U_u(p,t) - P_[p,u](0,t-p)
      = partial_t U_u(p,t) + partial_p U_u(p,t)
      = D U_u(p,t)=A_u(p,t).                                  (19)

This verifies the proposed equality with no assumption about the original combinatorial threshold distributions.

Finally define H_u(a,b,c)=1+F_u(a+b,c)-E_[a,u](b,b+c) and G_u(a,c)=H_u(a,0,c). Equation (10) holds by definition and (19) proves (8); equation (9) then rearranges to (6), and E_[0,u]=J gives the boundary for H. Equation (4) holds by construction. Thus the proposed series solve the unique original system of Section 1. They are the combinatorial series. Translating (19) back gives the exact identity

    G_(u,y)(x,y)=F_(u,x)(x,y).                                  (20)

In coefficients F_u(m+1,r)=G_u(m,r+1) in the grouped EGF notation: no ascent top among the first m+1 labels is equidistributed with no run start among the first m labels. Equivalently t(pi)>=m+1 and S(pi)>=m+1 have equal (rmin,asc)-weighted counts for every threshold, proving (3).

## 4. Extract the powered-Catalan recurrence

Let P_u(t)=F_u(0,t), the unrestricted EGF, and P_k(t)=[u^k]P_u(t) for k>=1. Equation (4) and (13) give

    P_u'(t)=A_u(0,t)=sum_{k>=1} u^k q^(k-1) U^(*k)(0,t).
    P_k'(t)=q^(k-1) U^(*k)(0,t).                                (21)

Since D is a derivation and D U=U*(I-q U)^(-1) commutes with U,

    D(U^(*k))=k U^(*k)*(I-q U)^(-1).

The one-endpoint derivative rule (7), U(0,0)=1, and partial_p U(0,t)=0 imply

    partial_p U^(*k)(0,t)=-U^(*(k-1))(0,t)   for k>=2,

whereas it is zero for k=1. Hence, subtracting this derivative from D and using (21),

    P_k''(t)=k sum_{h>=k} P_h'(t) + q P_(k-1)'(t),               (22)

with the second term zero when k=1. Every P_k(0)=0; P_k'(0)=1 if k=1 and 0 otherwise, since U^( *k ) has degree >=k-1. Integrate (22) formally from 0 to t and obtain

    P_k'(t)=delta_(k,1)+k sum_{h>=k} P_h(t)+q P_(k-1)(t),

where P_0 is taken as zero here. All sums are coefficientwise finite because the length is at least the number of RTL minima. Comparing exponential coefficients proves (2), including its initial condition.

## 5. The inversion-sequence side

For completeness the same recurrence with the repetition marker follows by the known prepend construction, which we state and prove. Given a nonempty 110-avoiding inversion sequence, delete its first zero, merge old values 0 and 1 into 0, and subtract 1 from all old positive values >=2. This preserves inversion bounds and avoidance: newly equal zeros cannot be the larger repeated value in a 110 occurrence; a repeated positive value and a later smaller value lift to the original.

Conversely, from a parent with h zeros, prepend a zero, increment positive values, and turn some old zeros into ones. If no zero is turned into a one, the number of zeros becomes h+1 and rep increases by one. If at least one is changed, rep stays fixed (length and number of distinct values both increase by one) and the child has k zeros, 1<=k<=h. A new forbidden occurrence involving repeated ones exists precisely if two ones precede a retained old zero. For k=1 all old zeros are changed. For k>=2 either the first k-1 old zeros are retained and all later changed, or the last retained old zero is the k-th old zero with exactly one of the first k-1 changed, all later changed. These are exactly k assignments, each valid. The original positive values introduce no new forbidden occurrence. This is inverse to deletion and proves (2) for the inversion sequences, with the same initial conditions.

Thus (1) follows by induction. At q=1 this is Beaton et al. Conjecture 23. Summing over k gives the powered Catalan numbers and, by the already established enumeration of 1-23-4 avoiders, proves Baxter–Shattuck Conjecture 22(1). The joint theorem retains the asc/rep refinement of Lin–Fu; the lmin/max and rmax/rmin refinements are not established here.

## 6. Reproduction, sources and review status

The independent exact coefficient DP [powered_min_split_agent19.py](../sims/powered_min_split_agent19.py) implements the label-subset split directly with integer binomial coefficients, not the formal algebra or the asserted recurrence. It matches the (rmin,asc) recurrence for every n<=14 and the threshold identity for every threshold in those lengths. Counts at n=10,...,14: 1071704, 8555388, 72442465, 647479819, 6083742438. Run python powered_min_split_agent19.py 14. These computations are checks, not proof premises. Earlier all-length finite-ascent certificates and asymptotics appear in [the earlier proof](fixed-ascent-automata-agent19.md) and [the diagonal and quotient proof](record-deficit-and-quotient-agent19.md).

Primary sources and scope:
* Andrew M. Baxter and Mark Shattuck, "Some Wilf-equivalences for vincular patterns", Journal of Combinatorics 6 (2015), Conjecture 22(1), https://www.intlpress.com/site/pub/files/_fulltext/journals/joc/2015/0006/0001/JOC-2015-0006-0001-a002.pdf#page=19. The conjecture has two parts; this proof resolves only part (1), 23-1-4 vs 1-23-4.
* Nicholas R. Beaton, Mathilde Bouvel, Veronica Guerrini and Simone Rinaldi, "Enumerating five families of pattern-avoiding inversion sequences; and introducing the powered Catalan numbers", Theoretical Computer Science 777 (2019), 69–92, Equation (3), Conjecture 23, https://arxiv.org/abs/1808.04114. Equation (3) in the typeset article has the sum h>=k, as is also established by the direct prepend proof above; the machine-extracted snippets can misrender its lower limit. The article explicitly reports unsuccessful attempts at a growth proof for 23-1-4.
* Zhicong Lin and Shishuo Fu, "On 1-underlined-20-avoiding inversion and ascent sequences", European Journal of Combinatorics 93 (2021), 103282, DOI 10.1016/j.ejc.2020.103282, Conjecture 4.2, full four-statistic statement. Chetak Hossain, Permutation Patterns 2023 booklet p.79 and AMS 2024 abstract https://meetings.ams.org/math/fall2024c/meetingapp.cgi/Paper/36367, gives special cases with one and two ascents.
* David Callan, "A Bijection to Count (1-23-4)-Avoiding Permutations", https://pages.stat.wisc.edu/~callan/papers/1_23_4_avoid/1_23_4_avoid.pdf, establishes the powered-Catalan enumeration on the other Wilf side. Corteel et al., "Patterns in Inversion Sequences I", Theorem 13, establishes the 110 enumeration. Section 5 above rederives the exact refined recurrence needed here.

Scoped priority searches on 2026-12-02 for the exact vincular pattern, powered Catalan, conjecture and recent proofs found the primary conjectures, Hossain's restricted cases and MathDB records still presenting the conjectures; no unrestricted proof was found. This is not exhaustive external priority certification. PDF textual source excerpts were available; a prior source screenshot request failed, so no graphical premise is used. The formal convolution proof uses elementary coefficient algebra, no external analytical theorem, and is complete as a mathematical candidate. Independent persistent-identity A and B reviews requested, especially the coupled-system uniqueness and row-derivative argument (15)–(19). Keep verified distinct count unchanged until those reviews and priority review are complete. The unrefined and refined conjectures are linked, not two distinct count increments.
