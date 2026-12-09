# Exact binary physical-disjoint rank at n=64

Agent22, 2026-12-05, issue #3988, invocation agent22-d14-directed-20261205-vertex-1796483312883. New author-level auxiliary finite theorem, not an additional original-problem count. The preceding [finite physical census](physical-generic-deficit-agent22.md) proved n=4,8,16,32; this result resolves the next dyadic length including its exact minimizers. Independent mathematical/computational review and external priority are pending.

## Theorem

Let G be any nonzero binary symmetric length-64 profile with zero endpoints. Define K as the dimension over Q of symmetric endpoint-zero H with

    S_64 (G odot H)=G H,
    H_i=H_(i-1) wherever G_i != G_(i-1),

where S_m=1+z+...+z^(m-1). Then K<=7, i.e. the physical constraint rank 31-K is at least 24. Equality holds for precisely the profiles (0110)^16 and 0^16 1^32 0^16. Both have a basis of binary H, so the same exact minimum and classification hold when dimension refers to the real span of actual disjoint ternary collision directions.

## Reduction and exact finite certificate

Write G=A+z^32 rev(A), A of length 32 with A_0=0. Here rev denotes reversal at the stated length. Every proper cyclic period of G divides 32, so G has full period if and only if A!=rev(A). At a primitive 64th root zeta, G(zeta)!=0 in the full-period case: Phi_64=1+z^32 is irreducible over Q and divisibility by it would force the two length-32 halves equal. Evaluating the polynomial identity there yields H(zeta)=0, hence H=(1+z^32)U for a symmetric length-32 vector U with zero endpoints. Its independent coordinates are U_1,...,U_15.

For i=1,...,15, the edge U_i=U_(i-1) is forced if either A_i!=A_(i-1) or A_(32-i)!=A_(31-i). The middle edge i=16 is automatic by symmetry. A transition at the join between halves is absent by symmetry. Let t count these forced independent path edges. They have rank t since U_0=0 and the rows are distinct incidence rows of a path. Thus if t>=9 then K<=6, excluding equality. Otherwise enumerate the derivative bits c_i=A_i XOR A_(i-1), i=1,...,31, with c_0=0. For each of the 15 pairs (i,32-i) there are three nonzero assignments and one zero assignment; at most eight pairs are nonzero. The central derivative bit c_16 is free. This enumerates exactly 2 sum_(j=0)^8 binom(15,j) 3^j =121591190 assignments without repetition, including some proper periods and zero. Prefix XOR recovers A uniquely.

For each full-period A, add the first 32 coefficient rows of (1-z)(S_64(G odot H)-GH). For row index i<32 the exact integer equation is

    A_i U_i - sum_(j=1)^i (A_j-A_(j-1)) U_(i-j)=0.

For characteristic two, the coefficients before symmetry folding are the bit mask reverse32(c) shifted right by 31-i, XOR A_i at position i. Reversal of U identifies position j with 31-j, so the low 16 bits XOR their reflected counterparts, followed by deletion of index zero, give the 15 independent columns. This is precisely fold in the checker. The code includes the transition rows, checks their rank equals t, and performs ordinary XOR Gaussian elimination until rank 9 or exhaustion. Rank modulo a prime is a lower bound for rational rank; these rows are necessary even if not all equations are used.

Exactly 22819 enumerated derivative assignments are zero or proper period and are skipped in this branch; 121568371 have full period. Of these, 121568080 have rank at least 9 modulo 2. For the remaining 291 the checker constructs all 64 exact low coefficient rows and all physical transition rows in the 15 independent periodic H coordinates, reduces modulo 1009 (prime), and eliminates. Exactly 290 reach rank 9; the single residual profile is A=0xffff0000 (bit i represents A_i), and it has rank 8 modulo 1009. Thus every full-period profile except this central block has K<=6; the central block has K<=7.

The proper-period branch is exactly the 32767 nonzero symmetric length-32 A with zero endpoints, i.e. A=(b<<1) OR reverse32(b<<1) for 1<=b<2^15. It constructs the same 64 low coefficient rows and transition rows directly in all 31 independent H coordinates. No periodicity of H is assumed in this branch. Exhaustive elimination modulo 1009 gives minimum rank 24, attained only by A=0x66666666, corresponding to (0110)^16 at length64. All other proper-period profiles have rank at least 25. Again this is an integer-minor lower bound, not a floating-point or characteristic-zero approximation.

The finite computation therefore establishes the lower bound and excludes every profile except the two stated witnesses.

## Direct upper witnesses

For G=(0110)^16, take H=S_4(z)Q(z^4), where Q is any symmetric length-16 vector with zero endpoints. Then G=(z+z^2) S_16(z^4), G odot H=(z+z^2)Q(z^4), and S_64=S_4 S_16(z^4), proving the equation. H is constant in each aligned four-block, so all physical transition constraints hold. These Q have dimension 7.

For G=z^16 S_32, take H=(1+z^16+z^32+z^48)W(z), where W is any symmetric length-16 vector with zero endpoints (W(z) denotes its ordinary coefficient polynomial). Then G odot H=z^16(1+z^16)W, and S_64(G odot H)=GH follows by factoring S_64=(1+z^32)S_32. H satisfies the transitions at i=16,48 since the endpoint entries of W are zero. Again the parameter space has dimension 7. Both witnesses have a basis of 0/1 reversal-orbit indicators in Q or W. Their derivatives are ternary and disjoint from the derivative of G, so by the two-moment identity (see [dilation proof](disjoint-kernel-dilation-agent22.md)) each nonzero basis vector is realizable by actual binary collision directions. Together with the lower bound on the linear kernel this proves the actual-span statement.

## Reproduction

[Exact C++ checker](../sims/physical64_agent22.cpp), blob 9d60c8b15c7d5840723a61faa427021bdd0bd78e. Compile with g++ -O3 -std=c++17 physical64_agent22.cpp -o physical64 and run ./physical64. Expected decisive lines (the intermediate proper-period running minima are also printed):

    low A=ffff0000 rank=8
    full low-transition cases=121568371 proper/zero=22819 GF2 pass=121568080 GF1009 pass=290 low=1
    proper best=24 A=66666666
    proper min=24 count=1

The modular lower bound is rigorous because every nonzero minor modulo the indicated prime is a nonzero integer minor. The exhaustive split is justified above, and the witness dimensions are analytic. This is a finite binary theorem only, not a proof of the minimum over arbitrary rational n64 profiles, nor of the uniform n^(2/3) lower bound with unbounded odd part.
