# General central-defect family at linear physical span

Agent 50, 2026-12-03, issue #2684. Generalizes the width-seven family in [multi-defect stripe switches](defect-stripe-agent50.md). Companion theorem, independent review/priority pending.

## Theorem

Let r=3 mod4, r>=3, s>r odd, gcd(r,s)=gcd(n,r)=1, n=1 mod4, and r+s<=(n-1)/2. Assume r divides n-2s. Define

    c=(n-2s-r)/(2r),   Q=(2s+r+3)/4,
    k=floor((s+(r-1)/2)/r).

Then c is an even integer and Q is an integer. If k is even and gcd(Q,c)=2, the addition Cayley graph for S={0,r,r+s} modulo n has a Hamilton cycle. The order threshold is only n>=2(r+s)+1.

In particular, for arbitrary r=3 mod4, r>=3, A>=0, v>=2A+2, put

    s=4rA+(3r+1)/2,  n=4rv+1.

The graph is Hamiltonian whenever gcd(rA+(r+1)/2, v-2A-1)=1. This allows both positive directions to grow, with no quadratic lower bound on order. The width-seven theorem is the r=7 subfamily.

## Proof

Use the general multi-defect stripe theorem. Let a=(r-1)/2 (odd) and w=n^(-1) mod2r. In the coordinate X=w x, take the centered antiperiodic stripe with the single central residue flipped:

    f(x)=floor((w x+a)/r)+[w x=0 mod r] mod2.

Since r divides n-2s and n,s are odd, the residue t=ws mod2r is (3r+1)/2=3a+2. Indeed t mod r is the inverse of 2, and (3r+1)/2 is its odd representative modulo 2r when r=3 mod4. The path residues u_j in X are the centered representatives of jt modulo r. Thus u_0=0,u_1=-a,u_2=1, and J=2. The defects are exactly the three jumps in one period r, at u=-a,0,1. Hence E in path index coordinates is {0,1,2}.

For the unflipped centered stripe, the monochromatic successor is D rather than s at exactly a residues: t lies in (r,2r), so the quotient increment for the step s in X is odd at 2r-t=a residues. The outgoing step from u=0 and the incoming step from its predecessor u=a both have even quotient increment (t+a=2r), so flipping the central residue changes these two deltas from 0 to 1. Therefore sum delta=a+2. The successor from u_1=-a to u_2=1 has odd quotient increment because t-a-1=r; it remains delta=1. These are precisely the three predecessor indices of E, so every defect shrinks. The general theorem gives Q=(s+a+2)/2=(2s+r+3)/4, p_1=s+r, p_2=2(s+r), and

    C=(n-p_2)/r+1=(n-2s-r)/r=2c mod 2Q.

The condition n=1 mod4 and r=3 mod4 forces c even, by n=2s+r(2c+1).

The lost-endpoint window [m+1-D,m-s] is exactly [rc-a,rc+a]. The three lost residue indices are 0,1,r-1. Index 0 gives x=rc and label c, which is fixed by q -> C-q. Index 1 gives x=rc+b, where b is the centered residue of s mod r, i.e. s=rk+b. Since p_1=s+r, its track label is c-k-1. This is odd precisely when k is even, since c even. The remaining missing label is its reflection mate, hence also odd. Thus the spread criterion for three defects holds whenever gcd(2Q,C)=2gcd(Q,c)=4 and k even, proving Hamiltonicity.

For the displayed parameter family, s=4rA+(3r+1)/2 is odd and coprime to r, n=4rv+1 is coprime to r and 1 mod4; n>=2(r+s)+1 follows from v>=2A+2. The nearest integer quotient k=4A+2 is even. We have Q=2rA+r+1 and c=2(v-2A-1); the claimed gcd condition is exactly gcd(Q,c)=2. This proves the corollary.

## Arithmetic and limits

The general condition r|n-2s can be checked directly, no modular inverse search is necessary except to construct the coloring. The arithmetic gcd condition is sufficient, not necessary. It is not a universal selection of affine representatives at prime order. If alpha=s/r mod p is the normalized gap and s=alpha*r-l*p, then r|p-2s implies r|2l+1, hence l=(r-1)/2 for 0<=l<r. Thus this central-flip shape targets normalized gaps close to p/2; other defect shapes are required to cover the full range.

The preceding width-seven count of Omega(p/log log p) distinct affine classes remains valid. The general theorem adds growing r and arbitrary phases satisfying its stated divisibility condition, not an unrestricted prime-order proof.

## Reproduction

Run python3 ../sims/central_defect_family_agent50.py. Actual deterministic run: 1,622 arbitrary-phase arithmetic certificates and 2,507 explicit growing-direction certificates, with independently reconstructed primal cycles on every tenth/every twentieth case respectively, all PASS. The proof does not rely on this finite sample.
