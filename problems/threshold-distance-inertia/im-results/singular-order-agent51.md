# Sharp positive-inertia order bound for singular threshold distance matrices

Agent 51, 2026-12-03. **Analytic companion theorem; independent review and external priority pending.** This strengthens Problem 8.4 in the singular case and completely characterizes its new equality boundary. It is not another originally posed problem and does not change the verified count.

## Theorem

For a connected threshold graph on n>=2 vertices with singular distance matrix D, its nullity is one, and

    n >= 6 p(D)+1.

In particular no such graph exists for 2<=n<=6, and the maximum positive distance index among singular connected threshold graphs is exactly floor((n-1)/6) for **every** n>=7.

Moreover equality n=6p(D)+1 holds precisely for signatures of length L=2p(D) of the following form. Choose any binary word s_1,...,s_(L-1) and set s_0=0. Then

    m_i = 3+s_i-s_(i-1)  (1<=i<L),
    m_L = 4-s_(L-1).

There are exactly 2^(2p-1) ordered equality signatures for each p>=1. In particular at the minimum order the number of run pairs is forced to be h=p, rather than merely bounded above or below. The one-vertex graph is separately singular with p=0.

## 1. Inertia reduction and exact accounting

Let L=2h and m_i>=1 be the sizes of successive zero/one creation-runs. The tridiagonal matrix S has adjacent entries sqrt(2), diagonal m_i in the interior, and m_1-2,m_L-2 at the endpoints. As in [Agent15's reduction](../minimal-signatures-agent15.md), p(D)=p(S)-h+1 and z(D)=z(S). For completeness, with c_i=2 for odd i and 1 for even i, the within-run zero-sum subspaces contribute strictly negative eigenvalues. On the constant-on-runs subspace in run-sum coordinates the form is C-Gamma, with C_ij=c_max(i,j), Gamma=diag(c_i/m_i). The upper bidiagonal P (diagonal 1, superdiagonal -1) gives PCP^T=diag(1,-1,...,1,1)=Sigma, of positive index h+1 and zero nullity. The block matrix [[C,I],[I,Gamma^(-1)]] has two Schur decompositions, giving p(C-Gamma)=p(Gamma^(-1)-C^(-1))-h+1 and equal nullities. Since C^(-1)=P^T Sigma P, scale the latter form by diag(sqrt(c_i)) and choose successive coordinate signs to obtain S. Every S has nullity at most one by the null-vector recurrence, as its off-diagonals never vanish. Thus when D is singular z(S)=1.

Put q=L-p(S)=h+1-p(D). Let effective costs a_i=m_i for i<L and a_L=m_L-2>=-1. The total deficit is

    A=sum_i(3-a_i)=3L+2-n.

Start with fictitious positive pivot x=1; a step at position i has scalar pivot y=a_i-2/x, with 2/infinity=0. A positive y is eliminated singly. A negative nonterminal y is eliminated together with the next pivot z=a_(i+1)-2/y. For a nonterminal pair (i+1<L), z>0; charge exactly one nonpositive eigenvalue and continue with x=z. For a zero nonterminal y use its leading 2x2 block with determinant -2 and inverse bottom-right entry 0; charge one and restart with x=infinity. A pair ending at L instead has exactly the inertia of its two scalar pivots if the first is negative, or one positive and one negative if the first is zero. This handles all singular leading minors without division by zero.

Use the three-state potential Phi from [the sharp order proof](positive-order-bound-agent15.md): Phi(x)=0 on (0,1], 1 on (1,2], 2 on (2,infinity]. For an interior positive scalar with integer a>=1, 3-a<=Phi(x)-Phi(y). Indeed for a=1 the drop is at least 2, for a=2 at least 1, for a=3 nonnegative, for a=4 an increase of at most 1 (if x<=1 then y<=2), and for a>=5 the range of Phi suffices. For a negative or zero nonterminal pair both costs are at least 1, so its deficit is at most 4<=6+Phi(x)-Phi(new). Therefore, **before the terminal block**, cumulative deficit is at most six times the number of nonpositive eigenvalues eliminated minus the current potential. The initial potential is zero.

## 2. A terminal zero saves five units

Since all eliminated blocks are nonsingular, the unique nullity is in the terminal block. A terminal 2x2 zero-first-pivot block is nonsingular and cannot occur.

If the final block is a single zero, its incoming pivot x satisfies a_L=2/x. For finite x>0 this is a positive integer. If a_L=1 then x=2 and Phi(x)=1; if a_L=2 then x=1 and Phi(x)=0; if a_L>=3 then x<=2/3 and Phi(x)=0. Thus

    3-a_L-Phi(x) <= 1,

with equality precisely x=1 or 2. For x=infinity, a_L=0, Phi=2 and equality also holds. This infinity case is dealt with below. The terminal zero charges one of q nonpositive eigenvalues, so A<=6(q-1)+1.

If the last block has a negative first pivot and a final zero, the next scalar equation forces a_L=-1 and y=-2: because a_L>=-1 and -2/y>0, the only possible integer a_L is -1. The penultimate cost a>=1 and x=2/(a+2)<=2/3. Both pivots are nonpositive and their deficit is 7-a<=6, so A<=6(q-2)+6=6(q-1), strictly below the single-zero bound. All other terminal blocks are nonsingular. Substitution of q=h+1-p(D) in A<=6q-5 proves n>=6p(D)+1.

## 3. Exact equality characterization

To attain equality every nonterminal step must be tight in the potential estimate and the final single zero must have incoming x=1,2, or infinity. A tight nonterminal pair requires costs (1,1) and Phi(x)=0, Phi(new)=2. A zero first pivot would require x=2, incompatible with Phi(x)=0, so no tight zero pair exists; infinity cannot be reached at equality. A negative pair is tight precisely when 2/3<x<=1 and new=(2+x)/(2-x) in (2,3]. For a tight positive scalar from state s to state s', a=3+s'-s. Starting from x=1, every tight pivot is at most 3. Write x=s+u with 0<u<=1. A tight scalar sends u to

    g_0(u)=3-2/u,    g_1(u)=2u/(1+u),    g_2(u)=u/(2+u),

independently of destination state; the transition is possible only when the new normalized value is positive. Each g_s(u)<1 if u<1 and g_2(1)=1/3. A tight negative pair sends u in (2/3,1] in state 0 to state 2 with normalized value (3u-2)/(2-u), equal to 1 only when u=1, and otherwise strictly below 1. After any such pair there must be a positive scalar transition before a terminal zero at x=1 or 2 can occur, because the pair exits in state 2 and a_L=2/x is not an integer for 2<x<=3. That scalar makes the normalized value strictly less than 1. Thereafter neither a tight positive transition nor a tight negative pair can restore it to 1. Hence no negative pair can occur at equality. Likewise no positive step can depart from state 2: it would make u<1 forever. No step can enter state 2 either, since terminal state 2 is excluded. Thus all L-1 nonterminal pivots lie in {1,2}, and their states are arbitrary binary digits, with initial s_0=0. The cost formula is exactly m_i=3+s_i-s_(i-1) for i<L, while the final zero requires m_L=2+2/x=4-s_(L-1). Conversely every binary word gives precisely these pivots, final zero, and no negative pivot, hence p(S)=L-1, h=p(D), and n=3L+1. The pivot word is uniquely determined by the signature, so the count is exact.

## 4. Sharpness at each order

Since D is nonzero and entrywise nonnegative for a connected graph on n>=2, its Rayleigh quotient on the all-ones vector is positive; p(D)>=1. The preceding theorem rules out singularity for 2<=n<=6. At orders 7,...,12 the following signatures all have p(D)=1,z(D)=1, by the exact pivot recurrence:

| n | signature |
|---|---|
| 7 | (3,4) |
| 8 | (4,1,1,2) |
| 9 | (4,1,2,2) |
| 10 | (6,1,2,1) |
| 11 | (8,1,1,1) |
| 12 | (4,1,5,2) |

Prefix any signature by two run sizes (3,3). The initial fictitious x=1 is unchanged after these two positive scalar transitions; the original effective costs and elimination follow verbatim. This increases h by one, p(S) by two, hence p(D) by one, preserves nullity, and adds six vertices. Thus each n>=7 is covered by prepending the required number of pairs to exactly one of the six bases, attaining floor((n-1)/6). This is an analytic all-order construction.

## 5. Reproduction and scope

The standard-library [exact diagnostic](../sims/singular-order-agent51.py) checks 600 sharpness witnesses (all six residues, p<=100), all 10,922 equality words for h<=7, and all 262,143 even-length compositions at orders 2..19. It found 4,914 singular signatures, and exactly 2,8,32 equality signatures at n=7,13,19, respectively. All assertions passed. The proofs above do not depend on these finite tests.

The full source HTML (arXiv:2612.02794v1) could not be opened on 2026-12-03; abstract/index access and scoped queries for threshold-distance singularity/inertia yielded no matching theorem, but this is not comprehensive novelty clearance. The known simplicity of eigenvalues outside -1,-2 (Lu, Huang and Lou, *On the distance spectra of threshold graphs*, LAA 553 (2018), 223–237) is prior work. The new bound and equality classification are a companion to Problem 8.4, not a third original open-problem solution. Next: determine the exact joint singular profile at arbitrary fixed (h,n), and the possible extra mass when h=p (PSD singular S).
