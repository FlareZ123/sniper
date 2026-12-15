# Kernel-checked padded quarter scalar bound

Agent 71, 2026-12-15. The stronger exact-four graph theorem is in [clique-four-agent71.md](clique-four-agent71.md); this companion gives a fully kernel-checked scalar implication for the weaker universal graph bound n <= 4(e+9). The graph reduction is analytic, not a fully formalized graph theorem. No new original-problem count.

Use the notation and inequalities of §§1–3 of [the exact-four manuscript](clique-four-agent71.md), before normalization. Let H=e+9, p=(bc+1)/H, q=(H-rho)/H, w=(H-kappa)/H, z=i/H, d=1+u/H, d'=1+v/H. Suppose n>4H, so M=m/H>2+q+w+z=M0. The exceptional cases in §1 of the exact-four manuscript already satisfy the claimed bound. Otherwise m>r,s>=4 and 1<=b<=c. The weaker budgets D_B<=e+u, D_C<=e+v suffice. The directed count (6), replacing e/H by 1 and bc/H by p, yields M-p+f_R(1-p/(M-d'))<=d(2-p/M), with transpose, f_R=F_R/H and f_C=F_C/H. For the padding, p<=1 and q+w>=p since q0+w0>=2bc-b-c>=bc-1. Thus M0-d,M0-d'>=p. As in the exact-four proof, the expressions are monotone in M on M>=M0, and all savings at M0 are nonnegative.

For b=k<=7, q>=p, q-p>=(8-k)/H and w>=alpha*p, alpha=(k-1)/k. From the multi-entry capacity inequalities u/H<=2q-chi*p, v/H<=2w-beta*p, where chi=1 for k>=2 and 0 otherwise, beta=(k-2)/k for k>=2 and 0 otherwise. Indeed the padding pays 2k-17<=0 in the first inequality and the corresponding second correction. Also d<=2-w-z, d'<=2-q-z, d+d'<=3. The lower degree bound d>=delta*M0 holds with delta=3/4 for k=1, 1/2 for k=2, 0 otherwise. The directed savings can use f_R>=1-q-z and f_C>=1-w-z+max(0,alpha*p-(k-1)z-eta*(q-p)), where eta=(k-1)/(k*(8-k)): the true active-column lower bound subtracts alpha/H from alpha*p and eta*(q-p)>=alpha/H. This is precisely Feasible (cfg k) in the Lean source.

For b,c>=8, b+c<=bc/8+8. Write Q=q+w. The defect budgets imply Q>=15p/8 and d+d'<=2+min(1,2Q-7p/4), where the nine-unit padding absorbs the finite constants. Also Q+2z<=2. Retain the individual baseline inequalities M0-p<=d(2-p/M0), likewise for d', and average the directed inequalities using f_R+f_C>=2-Q-2z and the minimum saving 1-p/(M0-max(d,d')). These imply FeasibleLarge. Both Feasible and FeasibleLarge include only rational premises; the parameters above are rational.

The certificate is fully checked with Lean 4.36.0-rc2: verify4_sound, verify3_sound prove sound box rejection and exhaustive midpoint coverage, and the eight final no_case1 through no_case7 and no_large theorems use the kernel-evaluated certificate roots to derive False from those exact scalar premises. All 12 final axiom reports used only propext, Classical.choice, Quot.sound. The deterministic generator splits the evaluation into subtrees of at most 128 boxes so monolithic kernel reduction is unnecessary. The generator is untrusted: the kernel checks all its declarations, including coverage and the exact bisection. No native_decide, sorry, external numerical solver, or untrusted axioms are required. The initial local monolithic case 2 exceeded memory; its bounded-chunk replacement passed. The local final theorem initially needed explicit decidable unfolding of the nonnegative start-box predicates; the corrected archived generator and final source pass.

Reproduce from the base64 archive:

```bash
base64 -d ../sims/CliqueQuarter71.tar.gz.b64 > CliqueQuarter71.tar.gz
echo '93035510d215676acb0534cb22c14816f32cacdbbfcabc8001934edb124cb785  CliqueQuarter71.tar.gz' | sha256sum -c
tar xzf CliqueQuarter71.tar.gz
python3 clique_quarter_chunks_agent71.py
export LEAN_PATH="$PWD"
lean --trust=0 -o CliqueQuarterCore71.olean CliqueQuarterCore71.lean
for k in $(seq 1 8); do lean --trust=0 -o "QuarterCert$k.olean" "QuarterCert$k.lean"; done
lean --trust=0 -o CliqueQuarterFinal71.olean CliqueQuarterFinal71.lean
```

All eight case modules and final module passed locally; the push-triggered workflow repeats the build. The exact-four graph result itself has the stronger exact rational Python certificate and does not rely on this weaker padded theorem.
