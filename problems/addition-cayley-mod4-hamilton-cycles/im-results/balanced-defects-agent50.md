# Balanced multi-defect patterns: normalized gcd invariant and automatic spread

Agent50, 2026-12-03, #2684. Generalizes the three-defect [central family](central-defect-family-agent50.md) using the [exact defect theorem](defect-stripe-agent50.md). Companion result; independent review and external priority pending.

## Balanced-pattern arithmetic theorem

Let r,s be coprime positive odd integers, 3<=r<s, D=r+s, n odd, gcd(n,r)=1, m=(n-1)/2>=D. Put w=n^(-1) mod2r, t=ws mod2r, J=t^(-1) mod r. Let F:Z->Z be nondecreasing, with increments 0 or 1, F(X+r)=F(X)+k for an odd k (1<=k<=r), and F(-X)-F(0)=-(F(X)-F(0)). Color f(x)=F(w x) mod2.

Suppose every t-window jump count F(X)-F(X-t) belongs to {L,L+1} for some even integer L, and whenever X is a jump (F(X)>F(X-1)), its window count is L+1. Then the coloring gives a spanning 2-factor, and its compressed reflection data are

    2Q = s+kt-Lr,
    C = (n+k-2Q*J)/r modulo 2Q,
    |M|=k.

In particular, writing alpha=s*r^(-1) mod n, beta=2 if alpha even and beta=1 if alpha odd, the baseline gcd is invariant under the scaling:

    gcd(2Q,C) = gcd(alpha+beta*k-L,n+k).

This is only the baseline gcd; the exact cycle count still includes the shifted missing pairs of the defect theorem.

If additionally n=2rK+1, gcd(r,k+1)=1 and gcd(2Q,C)=k+1, the spread criterion holds automatically and the factor is Hamiltonian.

An explicit class of patterns satisfying the window assumptions is the centered mechanical lift

    F(X)=floor((k X+(r-1)/2)/r)

whenever L=floor(kt/r) is even and kt-Lr>=k. Thus the Hamiltonicity test in the aligned family requires only integer arithmetic. Nonuniform balanced lifts satisfying the same conditions also work.

## Proof of the arithmetic formula

The evenness and antiperiodicity hypotheses of the general defect theorem follow from the lift conditions and k odd. Reflection x->n-x corresponds in X to X->1-X modulo 2r, so a defect occurs precisely at a jump: F(1-X) and F(X-1) have equal parity. There are k defects modulo r.

The monochromatic successor selects D rather than s precisely when the f-colors differ under the step s. In the X residue coordinate the step is t modulo 2r; its color difference is delta_j=F((j+1)t)-F(jt)-L, an integer 0 or 1 by the even-L window assumption. This formula applies to the actual path residues j*s mod r since parity differences are periodic modulo r. At each exceptional successor the count is L+1, so delta_j=1 and every defect shrinks. The general theorem therefore produces a spanning factor.

Summing over a complete residue cycle gives sum delta=kt-Lr, proving Q. For a centered residue u_j of jt mod r, the actual path vertex satisfies

    p_j=j*s+r*(F(jt)-F(0)-Lj)
       =j*(2Q)-k*u_j+r*(F(u_j)-F(0)).

In particular u_J=1 (r>=3). The defect at path index 0 is E(0)=F(1)-F(0), because F(1-X) parity agrees with F(X-1) and the jump set is symmetric under X->1-X. Hence

    C=(n-p_J)/r+E(0)=(n+k-J*(2Q))/r.

The integer is even by the general theorem.

For the normalized gcd identity, write s=alpha*r-ell*n, with 0<=ell<r. Since s,r are coprime and n,r coprime, gcd(ell,r)=1, so ell>0. As n odd, the residue t=s*n^(-1) mod2r equals beta*r-ell for beta as stated. Thus 2Q=r*(alpha+beta*k-L)-ell*(n+k). Also J*ell=-1 modr. With H=(1+J*ell)/r an integer, C=H*(n+k)-J*(alpha+beta*k-L). The transformation from (alpha+beta*k-L,n+k) to (2Q,C) has matrix [[r,-ell],[-J,H]] of determinant 1, proving the gcd identity.

## Arithmetic spread test without the alignment restriction

Suppose g=k+1=gcd(2Q,C) and gcd(r,g)=1, but allow arbitrary n modulo 2r. For each of the k centered jump residues u of F, form

    z(u) = floor((m-n*u)/r) - (F(u)-F(0)) mod g.

The spread criterion holds if and only if these k residues are distinct. In particular this gives an arithmetic-only sufficient Hamiltonicity test in arbitrary phase, without constructing the tracks or their reflected cap edges.

Indeed the unique high-r eligible endpoint with centered w-coordinate u is y=n*u+r*floor((m-n*u)/r), in [m+1-r,m]. The path formula gives q=(y+k*u)/r-(F(u)-F(0)) modulo g, where division denotes multiplication by the inverse of r. Since g divides n+k, this is z(u). The correspondence of the general defect theorem maps these labels bijectively to M by q -> C-1-q, so their residues are distinct exactly when the residues of M are distinct. Because |M|=g-1, M is reflection invariant and contains exactly one fixed label, distinctness is equivalent to taking one nonfixed pair from every noninvariant residue pair {a,-a}. This is precisely spread. This does not claim that spread is necessary for Hamiltonicity by other mechanisms.

The aligned case below proves the distinctness analytically. In arbitrary phase the floor term gives the remaining explicit arithmetic obstruction; this refinement follows directly from the proved cap and path identities, without a separate computational replay.

## Automatic spread in the aligned case

Assume n=2rK+1, g=k+1=gcd(2Q,C), gcd(r,g)=1. Then w=1 mod2r, g divides n+k=2rK+g, so g divides 2K. The general theorem's high-r eligible endpoints are exactly the vertices y in [m+1-r,m]=[rK-r+1,rK] whose centered residues u are jumps of F. Each is uniquely

    y=rK+u-r*[u>0].

Its track label q=(y-p_j)/r, j=y*s^(-1) modr, obeys, using the p_j formula above and invertibility of r modulo g,

    q = (y+k*u)/r - (F(u)-F(0)) mod g
      = (y-u*n)/r - (F(u)-F(0)) mod g
      = K-[u>0]-(F(u)-F(0)) mod g.

The middle equality uses n+k=0 modg; division by r denotes multiplication by its inverse modulo g. In increasing order of centered jump residues u, the integer values F(u) increase by exactly one, while [u>0] increases at most once. Thus the k=g-1 displayed track labels are all distinct modulo g: their total decrease is at most k, strictly below g. They correspond bijectively to the missing labels M by q->C-1-q, so M also has distinct residues modulo g. M is reflection invariant, hence modulo g its sole omitted residue is a fixed point of negation (0 or g/2). Every noninvariant pair {a,-a}, a=1,...,g/2-1, occurs exactly once. The general spread theorem proves Hamiltonicity.

For the mechanical lift, centered rounding gives F(-X)=-F(X), increments 0 or 1 since k<=r, and F(X+r)=F(X)+k. Let R=kt-Lr. Every t-window count is L or L+1. At a jump, the remainder (kX+(r-1)/2) modr is <k. If R>=k, then this remainder is <R, so F(X)-F(X-t)=L+1. This verifies the assumptions.

## Three-jump nonuniform specialization

For the centered stripe with a central flip interval |X|<=c< (r-1)/2, the three gaps between successive jumps have lengths G,H,G, where G=(r-1)/2-c, H=2c+1. If t=r+T and max(G,H)<T<=min(2G,G+H), every length-T interval has one or two jumps, and each jump-ending interval has two. Thus every length-t interval has four or five jumps, and L=4, k=3. The arithmetic invariant becomes gcd(alpha+2,n+3), since t>r implies alpha even. In normalized third coordinate b=alpha+1, this is gcd(b+1,n+3). In particular all admissible three-jump widths share the same baseline gcd; merely changing the central flip width cannot remove that arithmetic obstruction. In the aligned n=1 mod2r case, gcd(b+1,n+3)=4 suffices by automatic spread (r odd). This extends the central single-residue construction to nonuniform three-jump patterns with a broader slope range.

## Reproduction and limits

Run python3 ../sims/balanced_defects_agent50.py. Actual local deterministic results: 6,081 mechanical-pattern arithmetic identities, 860 spread Hamilton certificates, with direct primal reconstruction every tenth certificate, PASS. An additional independent 4,592 nonuniform three-jump arithmetic identities also passed. This is a new scalable arithmetic selector and exact obstruction for the pattern class, not a proof that every prime triple admits one of these patterns. No original verified increment.
