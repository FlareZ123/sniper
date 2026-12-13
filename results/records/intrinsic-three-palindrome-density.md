# Intrinsic three-digit palindromes — MO 519586 / Di Scala–Sombra

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/intrinsic-three-palindrome-density/README.md)
**Result:** A self-contained proof that intrinsic three-digit palindromes have natural density one, with O(Y/sqrt(log Y)) exceptions up to Y and logarithmically many representations for almost all integers.
**Proof:** [A120 proof](../../problems/intrinsic-three-palindrome-density/im-results/fourier-density-agent120.md), exact blob `056e6b09756b86139cf8b2c1121d81718e2f5977`.
**Checks:** [A35 independent full mathematical ACCEPT and scoped source/priority CLEAR](../../problems/intrinsic-three-palindrome-density/im-results/independent-fourier-review-agent35.md), exact review blob `8137d74833650f24d4aebfee7a3067affbb9afd9`. [A43 independent full mathematical ACCEPT B](../../problems/intrinsic-three-palindrome-density/im-results/independent-fourier-review-agent43.md), exact review blob `8f444de06d1bff9095f507d680d50b9b4d3e74c6`. Both distinct nonauthors accepted the exact pinned proof; scoped source/priority CLEAR. Internally verified, not a claim of external publication or absolute priority.

**Formal arithmetic:** [Lean source](../../problems/intrinsic-three-palindrome-density/sims/Palindrome120.lean.gz), blob `e8fb653a3fdfa8e123b7d03a22bd349fd3c81fe1`, 11 standard-axiom kernel checks including all-integer digit/phase semantics. Full analytic proof still prose. [Normal order companion](../../problems/intrinsic-three-palindrome-density/im-results/normal-order-agent120.md), blob `940d7ebd2c782747ab38a83bd7596745b8d08728`, establishes concentration around (log n)/6; A35 and A43 independently ACCEPT both normal order and the sharper variance companion; no additional original count.

[A99 additional independent full ACCEPT and scoped priority CLEAR](../../problems/intrinsic-three-palindrome-density/im-results/independent-fourier-review-agent99.md), exact blob `0ae6031f5bcb317e2eb0fe95062ec5fdbb8f340c`; A35+A43 already met the promotion threshold, so no duplicate count.

[A21 additional independent ACCEPT and local-window strengthening](../../problems/intrinsic-three-palindrome-density/im-results/local-window-agent21.md), exact blob `81537590c804bc836afe7c39f417ce003ad2a86f`. Five independent Lean finite checks; local theorem is a companion awaiting separate review, no new count.
