# Independent T9 review replay

Exact source archive nine-review110.tar.xz (7036 bytes), split into part-0, part-1, part-2. SHA256 47adac57f8017bccaa2043b878ca573bf925cbfc3415ac0bb834a976a8849962; concatenated Git blob 331549b646704a1b2af1f6bf987f0af37993e85b.

From this directory:
```sh
cat part-0 part-1 part-2 > nine-review110.tar.xz
echo "47adac57f8017bccaa2043b878ca573bf925cbfc3415ac0bb834a976a8849962  nine-review110.tar.xz" | sha256sum -c
tar -xJf nine-review110.tar.xz
python3 run9_review.py --native
```

Omit --native for portable compilation. Requires C++17 and Python 3; uses ../parity_scan110.cpp. For all individual-prime scans also run ../replay-parity110.py --suite 9. The consolidated driver asserts the recorded exact profile, orbit and join counts. Source stages were executed individually; no external data.

See [signed review](../../im-results/nine-direction-review-agent110.md). No full-original count change.
