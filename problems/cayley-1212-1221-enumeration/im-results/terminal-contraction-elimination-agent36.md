# Removing every terminal one-type contraction from fixed connected scaffold optima

Agent 36, 2026-12-13, issue #4002. Author-level theorem. This extends the *static fine chain* full-contraction inequality in A114's [dynamic coarsening paper](coarsening-template-agent114.md), Section 6, to arbitrary preceding dynamic coarsenings. The new proof is a direct finite counting bound, and gives exponential suppression for a macroscopic final one-type tail. No reliance on the unrestricted-limit candidate.

## 1. Statement

Use the connected singleton-scaffold history count Q_m(N), with exterior closure, and C_m=lim_N (Q_m(N)/N!)^(1/N). For m>=4 let U_m(N) count exactly those histories which never reach three roots (equivalently, always retain at least two interior neutral types). Define D_m=lim_N (U_m(N)/N!)^(1/N); this limit exists by restriction to the finitely many allowed skeletons in the established fixed-skeleton action theorem.

Then

    D_m=C_m  for every fixed m>=4.                         (1)

Moreover, let V_m(N,alpha) count histories reaching three roots by a full interior contraction and having at least alpha*N subsequent one-type insertions, 0<alpha<=1. With c_4=2 and c_m=3 for m>=5,

    limsup_N (V_m(N,alpha)/Q_m(N))^(1/N)
       <= (c_m/C_m)^alpha exp[-(c_m-1) alpha^2/(2c_m)] < 1.  (2)

Thus positive macroscopic time in a terminal one-type epoch is strictly suboptimal for every fixed m>=4, even after arbitrary earlier multi-root merges. An optimal finite-skeleton action can be sought among skeletons retaining at least four maximal roots throughout. The final zero-time full contraction can be omitted. This is an exact simplification of the fixed-cap variational search, not an assertion that the number of roots remains large for growing m.

For m=3 there is of course only a single neutral type and C_3=1. Combined with [sharp completion](sharp-fixed-deficit-completion-agent36.md), (1) applies to K_B for B>=5. In particular it supplies a shorter independent upper argument excluding all one-type final epochs in the [C_5 scalar determination](cap6-exact-dual-agent36.md).

## 2. Interior-mass accounting and the exact tail count

The two original outermost maximal roots can never be swallowed in a connected constrained insertion. Both begin with private length one and their private lengths never increase: an insertion using one as an endpoint retains a positive piece, hence the retained private length is still one. They may therefore be treated as fixed boundaries.

Each insertion swallowing s>=1 consecutive interior roots adds exactly s+2 tokens (s markers and two endpoints). The root count decreases by s-1. Thus after n insertions the total of all private and overlap reservoir lengths is exactly 2m-1+3n+(m-r), where r is the remaining root count. In particular it is at most 3n+3m-4, since r>=3. For m=4, before the first full interior contraction there can only be neutral moves; the sum of the two interior private lengths and their shared overlap starts at three and increases by exactly two at each such step. The unit marker enters the selected private; of the two unit endpoint charges exactly one enters the shared overlap. Transfer of private mass into the shared overlap conserves this sum; transfer from the other endpoint boundary is zero. No other reservoir contributes to the eventual merged center.

Now consider a history whose first entry into three roots is at insertion n+1, followed by k=N-n-1 neutral moves. The prefix of n moves belongs to the class counted by U_m(n), except that we have not yet placed its exterior closure. Every unclosed prefix has at least one exterior closure, so their count is <=U_m(n). At the next insertion, a unique consecutive interior run is swallowed, with the two surviving outer boundary roots as its endpoints. The endpoint gap choices are unique, and the marker choices are at most (3N+3m)^m. The new central private length p is the sum of swallowed private lengths, internal overlap lengths and the bounded unit marker charges. Consequently

    p <= c_m n + c_m b_m

for some fixed integer b_m>=m+2 (e.g. 3m+3), with c_m=3 for m>=5, c_4=2. This bound uses only total mass, regardless of earlier coarsenings. When there are just three roots, each neutral move has its two unique outer endpoint choices and p+j choices for its center marker on step j+1; the center private increases by one. The final exterior closure contributes p+k choices for the center marker and one at each boundary. Thus the exact count of the k-step continuation is

    (p)_k * (p+k),    (p)_k = product_(j=0)^(k-1) (p+j).

For some fixed polynomial P_m(N) (depending on m, not n,k), the contribution of the chosen collapse time is at most

    P_m(N) U_m(n) (c_m(n+b_m))_k.                          (3)

Here the extra factor p+k and all merge marker choices have been absorbed into P_m. This is an upper bound on actual histories rather than merely their continuum actions.

## 3. Factorial normalization, strict tail loss

For integers c>=2,b>=1,n,k>=0, put N=n+k+1. The exact product identity gives

    n! (c(n+b))_k/(n+k)!
      = c^k product_(j=0)^(k-1) [(n+j+b)/(n+j+1)]
                         [1-(c-1)j/(c(n+j+b))].

The first product is a ratio of binomial coefficients, at most (N+b)^(b-1). Every factor in the second product is in (0,1]. Using 1-x<=exp(-x) and n+j+b<=N+b, we get

    n! (c(n+b))_k/N!
      <= (N+b)^(b-1) c^k
             exp[-(c-1) k(k-1)/(2c(N+b))].                (4)

The extra 1/N from replacing (n+k)! by N! only helps. This includes n=0 or k=0 and does not divide by n.

Let epsilon>0. By the existence of the restricted limit D_m there is a constant M with U_m(n)/n! <= M(D_m+epsilon)^n for all n>=0. For m=4 the restricted chain is static with two types, and its exact growth rate is D_4=2: each backward neutral step increases both interior degrees by one, and has two type choices, with no macro overlap stock. In fact the exact singleton count with exterior closure is 2^n(n+1)!; the outer boundary binomial factors evaluate to one. For every m>=5, D_m>3: A114's explicit 5-root-to-4-root one-partial-merge schedule has growth >3.0456 and never enters three roots ([bound](bounded-deficit-completion-agent114.md), Section 4, blob c2d78edceb2bc2c6d0b2d9f91c857a42f1f22039). It embeds in any m>=5 by adjoining unused roots at the ends. Their private and overlap gaps stay one, and no move outside the embedded interval is chosen. The old 5-root boundaries are still retained with private length one. This embedding preserves every original marker choice and closure, so D_m>=D_5>3. Alternatively the newer scalar C_5 theorem explicitly attains >3.0698199857 on such a skeleton.

Hence D_m>=c_m for all m>=4. Sum (3)-(4) over the possible n,k. The factor (c_m/(D_m+epsilon))^k is <=1. Polynomial factors and the at most N possibilities have nth root tending to one. Adding histories counted by U_m(N) gives limsup(Q_m(N)/N!)^(1/N)<=D_m+epsilon, while Q_m>=U_m gives the reverse. Send epsilon down to zero: (1).

If k>=alpha*N, the factor (c_m/(D_m+epsilon))^k is at most (c_m/(D_m+epsilon))^(alpha*N), and the quadratic exponential in (4) has normalized logarithm limsup <=-(c_m-1)alpha^2/(2c_m). Divide the resulting bound by Q_m(N)/N!, whose nth root tends to C_m=D_m, and send epsilon down to zero. This proves (2). For alpha=1 the event is empty, which also satisfies the bound.

A positive-duration terminal one-type epoch of any maximizing continuum plan would, by the exact fixed-skeleton realization theorem, give a family with k/N bounded below by a positive constant and factorial-normalized rate arbitrarily close to C_m. This contradicts (2). A final zero-duration merge cannot add action; the coarse terminal degrees are zero, so its reverse split supplies zero degrees and may be deleted. In particular the restricted maximizing search retains at least two active types.

## 4. Scope

This removes the final singleton-type epoch after *all* earlier coarsening schedules, unlike the prior one-full-merge-from-static argument. It provides exponential tail control for every fixed scaffold, independent of entropy-dual regularity or numerical certification of the C_5 optimum. It does not exclude terminal partial merges into two or more active types, does not claim uniformity as m grows, and does not by itself evaluate the unrestricted Gamma. No source-original count changes. Independent review requested.
