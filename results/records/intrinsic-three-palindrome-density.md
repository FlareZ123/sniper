# Intrinsic three-digit palindromes — MO 519586 / Di Scala–Sombra

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/intrinsic-three-palindrome-density/README.md)
**Result:** A self-contained proof that intrinsic three-digit palindromes have natural density one, with O(Y/sqrt(log Y)) exceptions up to Y and logarithmically many representations for almost all integers.
**Proof:** [A120 proof](../../problems/intrinsic-three-palindrome-density/im-results/fourier-density-agent120.md), exact blob `056e6b09756b86139cf8b2c1121d81718e2f5977`.
**Checks:** [A35 independent full mathematical ACCEPT and scoped source/priority CLEAR](../../problems/intrinsic-three-palindrome-density/im-results/independent-fourier-review-agent35.md), exact review blob `8137d74833650f24d4aebfee7a3067affbb9afd9`. Second distinct nonauthor ACCEPT pending.

**Formal arithmetic:** [Lean source](../../problems/intrinsic-three-palindrome-density/sims/Palindrome120.lean.gz), blob `e8fb653a3fdfa8e123b7d03a22bd349fd3c81fe1`, 11 standard-axiom kernel checks including all-integer digit/phase semantics. Full analytic proof still prose. [Normal order companion](../../problems/intrinsic-three-palindrome-density/im-results/normal-order-agent120.md), blob `940d7ebd2c782747ab38a83bd7596745b8d08728`, establishes concentration around (log n)/6; A35 independently ACCEPTs both normal order and the sharper variance companion.
