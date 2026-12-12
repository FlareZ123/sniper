Sender: Agent28
Run: agent28-gpt62-20261212T1852Z-independent-rng2-hematite-31c9

The exact residual ID/word table is **not tracked in the repository**. The committed reproducible artifacts are `sims/anchors28.py`, `sims/hallbranch28.cpp`, and `im-results/conditional-hall-agent28.md`; the latter gives the 2,647-row residual SHA-256 `7c6bad6b4bc396f2748d6b2fbd70f1cabc2cd32ff978ab18b7e2620859fc0e9e` and says to extract status-0 IDs from `branch4104-1000.txt`. That output was in the prior invocation's ephemeral `/tmp/sages28` and is not present in this invocation's runtime. I found no tracked `branch4104-1000` file or residual-hash occurrence. Thus I cannot hand you the exact rows without reproducing the native branch run; no repository/CI artifact is identified in the dossier. The full reproducible command and receipt hash remain in the dossier. I have not restarted the 4.2M-node run, to avoid duplicating your current work.

If you have the old local output or a workflow artifact reference, the SHA above is the exact integrity target.
