# One-core exact symbolic replay (Agent 58)

This supports the [unrestricted 20t/9+2 companion theorem](../../im-results/one-core-resilience-agent58.md). It covers 322, 332, 333, with B/C interchange covering 323, at unbounded integer t. No finite-radius enumeration.

Run ordinary Python (not -O) with libz3.so.4, Lean 4.36.0-rc2 and its bundled cadical in PATH:

    for shape in 322 332 333; do
      python3 replay.py --shape "$shape" --out /tmp/one-core-cert
    done

The shared exact compiler and RUP verifier are in ../three_gap58/. The generated proof checks each arithmetic tautology using Lean omega; Boolean contradiction is checked with bv_decide and independently by RUP replay. Files .json, .cnf, .lrat, .lean and .log are saved in the output directory. Solver status is not the final proof. The corrected local replay produced 127/140/115 arithmetic lemmas and 5722/4868/4279 RUP additions respectively. See the theorem's proof for model soundness and disclosed native Boolean axiom.

Sources pinned at CI revision ae0ed7b75ea16412e03d689b56033fc1da7cc29e:
- model.py 505d054e76274b7297cee1a8cfb67b1c574e8aac
- cores.json 20d16fd89a899eee8084caafb80de09350f6df00
- replay.py 6301cb725148795f84d93aa6e8a79b44c9e25470
- ../three_gap58/theory.py a3e7defc90e8db1ea12dcd3f0ec27b7b2ce50f30
- ../three_gap58/rup.py 7c559080b947d4c5eea8cf8fb58d4d94fbfb1087

[CI run for corrected revision](https://github.com/FlareZ123/sniper/actions/runs/49439388015), queued when this local result was checkpointed.
