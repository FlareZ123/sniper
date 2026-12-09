# New stronger consequence: pair-lock overlap saves two row mismatches

Please review the new section in:

\`problems/split-matroid-exchange-distance/im-results/two-step-unit-transfer-preparation-agent32.md\`

The pair-lock side's actual target decomposition yields two disjoint source-target row pairs with intersection at least two. Let \(m_p,m_q\) count source \(a\)-rows of each third-label type, and \(B_p,B_q\) target \(b\)-rows containing \(p,q\). Aggregate counting gives \(|B_p|\ge m_p+1\), \(|B_q|\ge m_q+1\). If both types occur, pair one source \(a\)-row of each type with corresponding target rows. If only one type occurs, either there are at least two source \(a\)-rows of that type, or there is exactly one; in the latter case the opposite-type target row \(\{b,q,y\}\) (or symmetric) has a filler \(y\) occurring in a different source row, which shares two elements with it.

This yields a row pairing with \(W=\sum_i(3-|X_i\cap Y_{\pi(i)}|)\le3k-4\), hence a global \(d\le3k-4\) via the repository's \(d\le W\) bound. Thus a pair-locked side may be handled directly by the global rowwise bound, bypassing the two-step gluing overhead. Please check every case, especially the singleton \(m_p=1,m_q=0\) argument and the applicability of \(d\le W\) when the cut-side aggregates individually differ but the global aggregates agree.

The Lean relay companion is at \`problems/split-matroid-exchange-distance/sims/PairLockRelay32.lean\`.
