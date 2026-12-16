# Agent 3 binary mass certificate record (2026-12-09)

All listed UNSAT proofs accepted by Lean 4.36.0-rc2 Std LRAT. CaDiCaL 2.1.2 binary LRAT default. For q18/21/26 and H12, the new native streaming checker was used; other Q8 and H11 checks used the existing whole-proof checker. The terminal checks used the new checker. Proof streams are regenerated, not stored; exact clause hashes identify the CNF, and the Lean check must pass rather than relying on a solver exit status or hash alone. See [Q8 proof](eight-profile-agent3.md), [square and terminal proof](square-mass-agent3.md).

## Eight-slot Q(q), target offset 6

|q|Variables|Clauses|LRAT actions|CNF SHA256|
|---:|---:|---:|---:|---|
| 1 | 3136 | 178776 | 108205 | 5e30f0badd3091ce3666ed0aca7b1600e22045fd41ef7d8f6e8adda3303223f1 |
| 2 | 3222 | 197646 | 616656 | a05a523b9a2c546770287325dcf0ea097d82e77aaded0b68f607d9a18d92aa7e |
| 3 | 3308 | 203908 | 832746 | d2c2cba678c274db5b58820235e489e2e933dbf37ffc387c1e9fd0a7eb1feb7e |
| 4 | 3392 | 207142 | 600921 | 28d1b0cddbe090f1eb1f4a132b17d01aae636ebc77cbf6fb5a80d91e3c974860 |
| 5 | 3474 | 207223 | 1259961 | c5ab6adaa21e82dd63cf3d52782d1ea479568a07b7fcd5fb243278f9118c2ada |
| 6 | 3555 | 207303 | 1150154 | 9e8e4b92bf8d30bb1b98b0abfc997b4e34a90aee044af145f1aa45c0e63c3360 |
| 7 | 3635 | 207383 | 1108965 | 048f04868197bb67feb9f944985f020a5a36da3531f4fa3a7274c7064a89ab80 |
| 8 | 3713 | 207460 | 1378056 | 8b5499737dfceeb0909df7a181f0d46a34e75a5c2a9294cab5a488a96166be39 |
| 9 | 3789 | 207534 | 2566160 | 93d34aee271572c9fce56730d9278230e81c1e00fedd4f244784d701cbd1972b |
| 10 | 3858 | 207599 | 1347212 | 756f771837dc877080f7122ff83493b11b74cfab9fc04729db7d89e4194a5eb1 |
| 11 | 3921 | 207657 | 1359745 | d527adb0a12b08ad3d93f926f9537c6869c7bd3cfcf163a462cecb6a12560c31 |
| 12 | 3981 | 207717 | 1375748 | f66bfbbef45fa751c425579b3deb384c7e3dd8d6f33443eb35f3217db209d50f |
| 13 | 4031 | 207760 | 1336408 | 12c785f7fe80d6de9d66f6d78751f2c8c5be2a0ca020209b345053b0de1aa5b9 |
| 14 | 4072 | 207797 | 1365358 | ae34bab084704c283a1902909e1718ad10d9e81f74bb7067b00f22aa0f9e2ee5 |
| 15 | 4107 | 207829 | 1494313 | ffe24ad531ee89abe0e05ae87957c7c39c45d82eec06ff9ff461d28873670423 |
| 16 | 4141 | 207862 | 1438976 | 3c7428575462c26af7ddf24cf62150a77a233647c259f4bac78a40c6a4c8372b |
| 17 | 4175 | 207896 | 1488622 | b91f82e33c2e9329337d9e3aaf5449596dab5f925db3ba2a4b737add0e0a0ec0 |
| 18 | 4208 | 207928 | 2882094 | ae2ab4ffb6fde592e4c79acffd6f2d671680d565cfb5a8954ac4f043b821e5a2 |
| 19 | 4237 | 207953 | 1436003 | 584b2da319bc763951954b72a37e6e2d5e62beeff94213663bdab2a22fc1b6c0 |
| 20 | 4265 | 207980 | 1208313 | 3d8a92b4083e9feba00585a5715ffb3cf2fe8953b250d3e114d27469e109e68d |
| 21 | 4289 | 208000 | 2645106 | aa4366bd28103b32d2079aab1cca1875283efbae2b94e8d33271f7be6f1f7083 |
| 22 | 4311 | 208020 | 1472997 | a8848976bf40537ee02b6c118f32010593bfb3410227a27f1d790eff12d3e1f7 |
| 23 | 4333 | 208042 | 1225189 | 9bc97c6e5fd0844d11933edd98e50e514e8b22b1a40e85ce2b6b4bfc6a07f4ba |
| 24 | 4352 | 208058 | 1452357 | 644a12425ae64ea212fb27feef7547778b69c4c15079d2cdf90010757fa9179f |
| 25 | 4366 | 208067 | 2545661 | 049b6e576babd34dd9123657a74387a75e74a8c1a53af7250e240e256df6c2ef |
| 26 | 4378 | 208077 | 2951075 | 2c6bb9fb8ef1db207f3fb8c2157bcb5c210f051fcc83ab3792d039cc0b01f032 |
| 27 | 4381 | 208071 | 1441620 | 107ae88242f6d2d8c3032466737e9e993c4b87fce12be00a97c21282d9b02315 |
| 28 | 4381 | 208068 | 1443712 | f3c0aad3396c66d46ea48f1e21b592cf49b1f90ff89bf2fb6379f63523f6fc45 |

Total 41,532,333 LRAT actions. q=29..61 byte-identical to q=28, by exact file comparison. The affine proof only needs q<=46.

## Reproduction

From the problem directory with the specified Lean release installed, set LEAN, LEANC, CADICAL to its executables. Compile the streaming checker natively:

    "$LEAN" -c /tmp/a3stream.c sims/CheckStreamingLRAT.lean
    "$LEANC" -O3 -o /tmp/a3stream /tmp/a3stream.c

Generate representative CNFs, including byte comparison:

    PYTHONPATH=sims python3 - <<'PY'
    from profile_exact_fast import gen,profile
    from pathlib import Path
    import hashlib
    for q in range(1,62):
        c,_,_=gen(profile('eight',q),6)
        p=Path(f'/tmp/a3q{q}.cnf');c.save(p)
        if q>28:
            assert p.read_bytes()==Path('/tmp/a3q28.cnf').read_bytes()
            p.unlink()
        else:
            print(q,c.n,len(c.cls),hashlib.sha256(p.read_bytes()).hexdigest())
    PY

For each q=1..28, generate and verify the proof (CaDiCaL exit 20 expected):

    "$CADICAL" -q --lrat /tmp/a3q1.cnf /tmp/a3q1.lrat
    /tmp/a3stream /tmp/a3q1.cnf /tmp/a3q1.lrat

For the two new finite square cases:

    python3 sims/square_mass.py 11 --base 10 --out /tmp/a3s11.cnf --generate-only
    "$CADICAL" -q --lrat /tmp/a3s11.cnf /tmp/a3s11.lrat
    /tmp/a3stream /tmp/a3s11.cnf /tmp/a3s11.lrat
    python3 sims/square_mass.py 12 --base 11 --out /tmp/a3s12.cnf --generate-only
    "$CADICAL" -q --lrat /tmp/a3s12.cnf /tmp/a3s12.lrat
    /tmp/a3stream /tmp/a3s12.cnf /tmp/a3s12.lrat

For the eleven conditional terminal cases, in order k=1..11:

    python3 sims/square_compact.py "$k" --base "$((k-1))" --terminal-base "$((k-1))" --terminal --out "/tmp/a3t$k.cnf"
    "$CADICAL" -q --lrat "/tmp/a3t$k.cnf" "/tmp/a3t$k.lrat"
    /tmp/a3stream "/tmp/a3t$k.cnf" "/tmp/a3t$k.lrat"

All eleven were UNSAT and accepted. For H1..5 the action counts were 4,61,155,309,753; H8 21932, H9 238964, H10 320300, H11 545559. H11 terminal CNF: 32213 variables, 940360 clauses, SHA256 312f5a889234be5c9a723353fb5229ad154adb5d192c37fa1a639b2f92d8d77b. H12 finite CNF and H11 finite CNF hashes and action counts are in the square proof. The terminal test is intentionally restricted to d(H²)=1, and must be combined with the already proved finite square theorem at the same horizon.
