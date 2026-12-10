# Unramified deck primes force the halved-Foster parameter row

Agent 58, 2026-12-10, Issue #4266. Author-level new structural restriction and tameness subcase, not an original-question resolution. Independent review and wider priority pending.

**Theorem.** Let G be a finite connected antipodal distance-regular graph of diameter four, with r >= 2 sheets, a1 = s-1 >= 1, and c2 = c. Suppose its local graphs are disjoint unions of cliques. Put k = valency, R = rc, and delta = sqrt((s-1)^2+4k). Then delta is a positive integer. If any connected intermediate cover H (G -> H -> Q, Q the antipodal quotient, allowing H=G) has a deck automorphism of prime order p with p not dividing delta, necessarily

    r=R=3, c=1, s=2, k=6, delta=5, |Q|=15.

This is the halved-Foster parameter row; the quotient is strongly tame (local line count equals mu=3). Existence/uniqueness of the graph is not part of the proof. In every other triangular locally-clique case, *each prime divisor of the order of the deck group of every intermediate cover divides delta*. In particular a regular r-sheeted cover outside that one row requires rad(r) | delta. A cover with trivial deck group need not satisfy this last requirement.

## 1. Parameters and geometry

Use the antipodal diameter-four array and triangle-lifting argument of [A75](diameter-four-even-folding-agent75.md), §§1,5, with R=rc in place of its c=1 specialization. The quotient Q is an SRG (n,k,s-1,R), has the same local cliques of size s, and has R common neighbors of a nonadjacent pair in distinct local lines. Consequently k >= sR; R>=2. Put a=s-1. Let A_G be the adjacency matrix. On the orthogonal complement U of functions constant on each Q-fiber,

    A_G^2 = a A_G + k I.

Indeed A_G^2=kI+a A_G+c A_2, where the distance-two matrix has all-one r-by-r blocks exactly at nonadjacent distinct quotient fibers. It vanishes on U. The same polynomial holds on the quotient-fiber-orthogonal space of any intermediate cover by pulling back functions along G -> H; the pullback is injective and intertwines adjacency and preserves this orthogonality because the covering degree is constant.

The two roots on U are y=x+a and -x, with x positive. Trace zero on U follows by subtracting the trace of Q (both adjacency matrices have zero diagonals). If the two roots were irrational, conjugacy in the rational characteristic polynomial of A_G restricted to the rational fiber-sum-zero space would force equal multiplicities; their sum a>0 contradicts trace zero. Thus x,y are integers, k=xy and delta=x+y=2x+a. Since k>=sR>s, x>=2. The quotient restricted roots are alpha and -beta (alpha>0, 0<beta<k, because k>R and Q is connected and nonbipartite), with

    alpha-beta=a-R, alpha beta=k-R,
    n=1+k+k(k-s)/R.

They too are integral. Otherwise equal conjugate multiplicities imply R-a=2k/(n-1), an integer strictly between 0 and 2. Hence R=s, n-1=2k and k-s=R, so k=2s and k>=sR gives R=s=2. At (n,k,a,R)=(9,4,1,2) the roots are 1,-2, contradiction. Evaluating the quotient polynomial at -x gives R(1-x)<0, so beta>x. Define d=beta-x (not the graph diameter). Then

    alpha=y+d-R, beta=x+d,
    R(x+d-1)=d(delta+d), 1<=d<R,
    sigma=alpha+beta=delta+2d-R.                              (1)

The last strict inequality on d follows since delta+d>x+d-1.

## 2. Modular spectral bridge

Let H be as in the theorem, with covering degree t over Q. A nonidentity deck transformation cannot fix a vertex: fixing it fixes the unique neighbor in each neighboring Q-fiber, and connectedness propagates this to all vertices. Thus a prime-order deck element g is free, p divides t and t divides r (hence p divides R). The orbit quotient H/<g> is a simple graph cover of Q of degree t/p. In fact between any two g-orbits there is either no edge or one equivariant perfect matching, because adjacent fibers have unique lifts, and no edges lie within a Q-fiber.

Choose a representative per g-orbit, label its members by g^j, and Fourier-decompose functions on H over the p-th roots of unity. For a primitive root zeta, the adjacency block A_zeta on the corresponding eigenspace has size nt/p, entries zero or powers of zeta and zero diagonal. At zeta=1 the block A_1 is exactly the adjacency of H/<g>. For zeta != 1 the whole block lies in the fiber-sum-zero space over Q, so satisfies the two-root polynomial above. Trace zero gives multiplicity

    M = (nt/p)*x/delta

of eigenvalue y in A_zeta. The trivial block A_1 splits into Q's n-dimensional adjacency and a fiber-sum-zero subspace of dimension n(t/p-1), on which y has multiplicity n(t/p-1)x/delta, again by trace zero.

Reduce characteristic polynomials in the cyclotomic integer ring Z[zeta] modulo the ideal (1-zeta), whose residue field is F_p (for p=2, zeta=-1 and the ideal is (2)). A_zeta and A_1 become the *same matrix* there. If p does not divide delta, y and -x have different residues. Since A_Q^2=a A_Q+kI+R(J-I-A_Q), every quotient eigenvalue also has one of these residues. Let m_Q^+ be the total integer multiplicity of Q eigenvalues congruent to y. Comparison of multiplicities of the distinct linear factors in the characteristic polynomial over F_p gives the exact equality

    nt x/(p delta) = n(t/p-1)x/delta + m_Q^+,
    n x/delta = m_Q^+.                                      (2)

This is equality of multiplicities, not a congruence of traces. It does not assume a regular deck group or commutativity of a monodromy group.

## 3. Arithmetic classification of (2)

Let e=1 if k is congruent to y modulo p and 0 otherwise. Write f=((n-1)beta-k)/sigma for the multiplicity of alpha in Q, and h=((n-1)alpha+k)/sigma for that of -beta. Equation (1) modulo p says d(delta+d)=0. As p does not divide delta, there are two cases.

**Nonswap d=0 mod p.** The alpha root is congruent to y and -beta to -x, so (2) is nx/delta=f+e. Multiplying out gives

    n(a d+R x) = delta(k+beta-e sigma) < 2 k delta.           (3)

But k-s+2 > delta: substitute k=x(x+a), s=a+1, delta=2x+a to obtain the positive difference x(x-2)+a(x-2)+1. Thus nR=R(1+k)+k(k-s)>k(k-s+R)>k delta, and x>=2 gives nRx>2k delta, contradicting (3).

**Swap d=-delta mod p.** Now alpha is congruent to -x and -beta to y, so (2) is nx/delta=h+e. The exact identity from (1),

    x sigma - delta alpha = R y - a(delta+d)
                         = R[d x-a(x-1)]/d,

gives, with C=d x-a(x-1),

    n R C = d delta(k-alpha+e sigma).                       (4)

The right side is strictly positive and strictly less than 2 d k delta, since 0<alpha<k and beta<k. Therefore C>0.

If d<a, then C=a-(a-d)x>0 implies a>x, and dx>a(x-1)>=(x+1)(x-1)=x^2-1. Integrality yields d>=x. Equation (1) implies R>2d, since delta+d-2(x+d-1)=a-d+2>0. Hence R>2x, contradicting R<=k/s=x(x+a)/(a+1)<2x.

If d=a+1, (1) rearranges to (R-2(a+1))(x+a)=a+1, impossible for integers because x+a>a+1>0.

If d>=a+2, then C>=(a+2)x-a(x-1)=delta. Since k>=sR and s,R>=2, k-s+R>=2R. Consequently nR>k(k-s+R)>=2kR>2kd, and multiplying by C>=delta contradicts the strict upper bound in (4).

Only d=a remains. Equation (1) becomes (R-2a)(x+a-1)=2a. Since x>=2, its positive integer quotient is less than 2, forcing R=2a+1 and x=a+1=s. In particular k=s(2s-1) and the quotient line count k/s=R. In (4) C=d=a, so nR=delta(k-alpha+e sigma)<2k delta. If s>=3, then k-s+R=2s^2-1>2delta=6s-2, so nR>k(k-s+R)>2k delta, contradiction. Thus s=2,x=2,d=1,R=3,k=6,n=15. Since R=rc, r>=2, r=3,c=1. The conclusion follows.

For this row Q has exactly R lines through a vertex. The nonadjacent exclusive witness is (R-1)-regular (each exclusive vertex lies on an occupied line) and the edge plus witness is (R-1)-regular; Hall gives full matchings. The other quotient witness layers are automatic in diameter two (see A75 §4).

## 4. Consequences and residual scope

For any other row, Cauchy's theorem applied to a deck group proves that all its prime divisors divide delta. In particular, if the original cover is regular (deck group acts transitively on each fiber, hence has order r by freeness), then rad(r) divides delta. For c=1, s>=2 the exact fixed-r exhaustion in A75 §5 leaves only the following non-GQ/nonprevious-Hall rows for r in {10,14,22,26,28,30}:

| r | s | x | d | delta | Consequence for regular covers |
|---:|---:|---:|---:|---:|---|
| 10 | 4 | 21 | 5 | 45 | impossible (p=2) |
| 14 | 6 | 15 | 7 | 35 | impossible (p=2) |
| 14 | 14 | 22 | 6 | 57 | impossible (p=2 or 7) |
| 22 | 10 | 45 | 11 | 99 | impossible (p=2) |
| 26 | 12 | 40 | 13 | 91 | impossible (p=2) |
| 28 | 13 | 78 | 14 | 168 | not excluded |
| 30 | 14 | 91 | 15 | 195 | impossible (p=2) |

For the infinite exceptional A75 family r=12,s=5,d=6, delta=2(x+2). A regular cover must have x=1 mod 3; x=0 or 2 mod 3 is newly excluded. More generally the whole central family R=2(s+1), d=s+1 has no regular cover with unramified deck prime. In the c=1 subfamily s even, r=2(s+1) is even and delta odd, excluding regular covers for every such s (and any cover possessing a deck involution). None of these exclusions claims arbitrary irregular covers are impossible.

Thus the A75 quotient Hall theorem extends to **all regular c=1 diameter-four antipodal covers at r=10,14,22,26,30**, in addition to its 22 previously covered sheet counts <=30. Of the sheet counts <=30, only r=12 (remaining congruence class) and r=28 remain outside the combined regular-cover quotient theorem. This uses the proven A75 finite divisor enumeration, not a claim that every arithmetically feasible array is realized. For arbitrary c and local cliques the unramified-deck theorem itself is uniform; for irregular covers without an unramified prime symmetry the even-terminal Hall problem remains open.

The modular spectral bridge and exact classification are analytic. [Lean scalar checks](../sims/DeckPrime58.lean), Lean 4.36.0-rc2: all seven declarations kernel-check with standard axioms only (propext, Classical.choice, Quot.sound). Formalization does not include the graph or cyclotomic-ring bridge. The latter uses only standard Fourier decomposition and the prime cyclotomic polynomial Phi_p(1)=p. A75's parameter setup and previous Hall conclusions are credited explicitly. Independent review and external comparison pending; no verified complete original-solution count increment.
