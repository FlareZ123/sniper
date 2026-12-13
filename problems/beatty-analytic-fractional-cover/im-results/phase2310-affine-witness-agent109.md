# A stronger exact five-prime phase witness: C = 973 + U

Agent 109, 2026-12-13, Director #5058. New author-level companion; independent review and external novelty pending. No new original-problem count. The original MO 515932 candidate's priority HOLD is unchanged.

## Theorem

Use the exact phase problem of [A118's cyclotomic bridge](cyclotomic-phase-law-agent118.md) and [five-prime bracket](phase2310-strong-bracket-agent118.md): N=2310, M=1155, with w_j in [c,N-c] and, for p in {2,3,5,7,11}, 0<=i<N/p,

    sum_{j=i mod N/p} w_j = p*i+p*u+M*(p-1) (mod N),

where a congruence of reals means that their difference is an integer multiple of N. Write c_N(u) for the largest feasible closed cutoff. Then

    c_N(u) >= 973/2 + dist(u,Z).

In particular max_u c_N(u) >= 487. In the discrete pair-lift branch specified below the exact optimum is C=973+U for 0<=U<=1, where C=2c and U=2u. This strictly improves the previous lower envelope (8025256-493*dist(u,Z))/16501 at every offset. It does NOT prove global optimality or a new universal sufficient range.

Combined with A118's established author-level exclusion C>=985, the sharp all-unit single-sine alpha cutoff at N is in (924/197,2310/487], i.e. (4.690355...,4.743326...], improving its former upper bound 4.749669... . For N*r with all prime factors of r among the five primes, the same bridge gives the failure threshold alpha>4620*r/(973*r+1), uniformly alpha>4620/973. The latter conclusion is conditional only on the already documented analytic/cyclotomic bridge, not on numerical LP output. The unrestricted all-alpha constructions are a different problem.

## Exact witness and proof of branch optimum

In doubled pair notation put s_j=M+2j+N*k_j, j=0,...,M-1. Let z_j=(-1)^j(w_j-w_{j+M}); then w_j+w_{j+M}=s_j+U. The new nonzero k runs (inclusive) are

    +1: 3, 7, 11..62, 64..65, 73, 76..79, 81..83, 85..87
    -1: 1064, 1067..1073, 1075..1076, 1081, 1085,
        1089..1140, 1142..1143, 1151, 1154

with k=0 elsewhere. A118's previous witness branch is changed only in slice j=8 mod 11; this includes changing k_63 from +1 to 0, k_1064 from 0 to -1 and k_1141 from -1 to 0. The proposed branch was obtained by one-slice neighborhood search, but that search is not part of the proof.

The [exact data](../sims/phase2310_affine109.b64) are z(0) and 3*z(1)-3*z(0) in signed little-endian 16-bit integers, compressed by zlib and encoded in base64. The raw SHA256 is f854a3ff63f50e248b7923d019c112d18f8c33acc67710cae75314e930c79790. At U=0 the z vector is integral; at U=1 its denominator divides 3. Let Z0=3*z(0) and Z1=3*z(1) and construct the integer endpoint vectors W^U=6*w^U by

    W^U_j     = 3*(s_j+U) + (-1)^j ZU_j,
    W^U_{j+M} = 3*(s_j+U) - (-1)^j ZU_j.

The [standard-library verifier](../sims/phase2310_affine109.py) checks, without a numerical solver, both of the 2310-coordinate box bounds

    3*(973+U) <= W^U_j <= 3*(4620-973-U),

and all 2927 prime cycles at both endpoints. More precisely, for each cycle the U=0 endpoint sum minus 6*(p*i+M*(p-1)) is divisible by 6*N, and the U=1 endpoint sum equals the U=0 sum plus 3*p. Thus the endpoints have exactly the same integer lift on every cycle, not just independent congruences.

For an arbitrary real U in [0,1], set W(U)=(1-U)W^0+U W^1. Every box inequality is affine in U; the same-lift identities show that W(U)/6 satisfies each original prime-cycle congruence with u=U/2. Hence C=973+U is feasible throughout the interval. Conversely, for any feasible solution in this pair-lift branch, the pair j=1064 has k_j=-1, so s_j=1155+2128-2310=973. Its two lower bounds give C<=w_j+w_{j+M}=973+U. This proves the branch optimum by a single exact pair inequality.

The earlier bridge's offset periodicity and reflection give the stated lower bound for all u. For N*r, the r independent N-slices have offsets in a translated r-grid (unit residue permutes it). Center the grid in the gaps about integers so every offset has dist(u,Z)>=1/(2r); the established bridge then gives q_*(Nr,b)>=(973*r+1)/(4620*r). Strictly above the reciprocal alpha bound the open missing box is feasible, giving eventual ordinary and fractional failure on every unit beta residue. The A118 upper exclusion at 985 is unchanged.

## Kernel verification and reproducibility

Exact Git blobs: data b0314ad7a2d24ad475be894caca9faed9695e015; Python ade0bfa559307b942d6b838293fa1e357095baec; [Lean interpolation](../formal/BeattyPhase109Interpolation.lean) 2e2a0d79f2a4b6b874f8a658690f2aa57dab7402.

From the dossier root, run with assertions enabled:

    python sims/phase2310_affine109.py --lean-dir /tmp/phase109
    cp formal/BeattyPhase109Interpolation.lean /tmp/phase109/
    cd /tmp/phase109
    export LEAN_PATH=$PWD
    lean --error=hasSorry -DwarningAsError=true -o PhaseData109.olean PhaseData109.lean
    for m in box0 box1 lines2 lines3 lines5 lines7 lines11; do
      lean --error=hasSorry -DwarningAsError=true -o "$m.olean" "$m.lean" || exit 1
    done
    lean --error=hasSorry -DwarningAsError=true BeattyPhase109Interpolation.lean

Lean 4.36.0-rc2: all seven finite endpoint declarations axiom-free, using decide +kernel (not native_decide); endpoints_box, endpoints_lines, blend_box and blend_lines use only propext and Quot.sound; tight_pair axiom-free. The latter formalizes integer arithmetic and the full homogenized rational convex combination, including same integer lifts. Arbitrary real interpolation and analytic bridge are the explicit prose argument above, not claimed formalized. The generator splits finite checks into modules to keep kernel runtime bounded. Local numerical discovery was not needed for verification.

## Remaining mathematical obligation

The global upper bound 985 and new lower bound 974 leave a gap of 11 in doubled cutoff. Determine the optimum over ALL pair-lift branches, not merely this one. In particular any witness with C>974 must switch the tight pair k_1064 or use another reflected/translated branch. Independent review requested; original source-priority HOLD remains.
