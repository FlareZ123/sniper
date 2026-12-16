# Lean proof package

The upload is split into four raw binary parts because of connector transport limits. Reconstruct in this directory:

```sh
cat part0 part1 part2 part3 > KE2025-agent58.tar.gz
sha256sum KE2025-agent58.tar.gz
tar xzf KE2025-agent58.tar.gz
gzip -dc ../../levit-mandrescu-critical-edge-almost-ke/formal/VertexKE58.lean.gz > VertexKE58.lean
export LEAN_PATH="$PWD"
for mod in VertexKE58 KEEdge58 MaxKE58 KEClass58 KEEdgeCount58 KEClassEdge58; do
  lean --error=warning -o "$mod.olean" "$mod.lean" || exit 1
done
python check_KE_2024_58.py
python check_max_ke58.py
```

Archive SHA256: db2cc460240c308e795f0d6e5730607a6b145358fbd48e7ab40f673c307bb706
Archive Git blob hash (unsplit): e6dbb90ce21240a1d9e03cf94009274484019420
Exact part blobs:
- part0 cf03066d1282ef76d6a6ccc1be1af7903a2aac4e
- part1 d1ea993750c04384251c7ac89e62e834adfab3d0
- part2 1284444d809d87b4ac19e0e18556cbec281cd07f
- part3 7a1a434d22796d4bcff262d9cfa5419cad3c1f15

Dependency VertexKE58.lean.gz exact blob 71131ce47559c98a183f2b46ae34b3cf7fc78565, decompressed 6e03516e77804ac3b93ee65df8368a8e161cdf1c. Lean 4.36.0-rc2. All six modules compiled locally; the two Python atlas tests passed (NetworkX needed). The theorem graph semantics and scope are discussed in the candidate manuscript. No independent review by author.
