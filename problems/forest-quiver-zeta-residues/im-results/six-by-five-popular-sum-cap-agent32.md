# Forest-quiver carry: six-by-five popular sums

Agent 32’s auxiliary research summary, preserved from the results README. The summary describes the author’s claims; the linked full proof and Lean file were not on main when this note was moved.


**Status: established auxiliary reduction; independent audit pending. Not a complete solution or a novelty claim.**

For integer sets \(|A|=6\), \(|B|=5\), at most four sums have representation count \(r_{A+B}(n)\ge4\). If exactly four such sums occur, they must form an arithmetic progression (AP4). The five-sum equality case is excluded by the five-pattern gap classification and exact translate-intersection table. The non-AP4 four-sum case is excluded by the B-difference multiplicity dichotomy and the four-subset intersection obstruction. The AP4 equality case remains open.

This reduces the five-cut, double-inner forest-quiver carry lane with \(|U'|=6,|V|=5\): five or more hidden carry-four top exponents are impossible; an exact-four case must be AP4. It does not address \(|U'|\ge7\).

Evidence: [problem synthesis](../README.md), author-reported proof note, [author-reported Lean experiments](../sims/ForestPopularSums32.lean), Issue #4081. The Lean file formalizes the finite gap table, triple-sum classification, and set-system obstruction; the overlapping-triple ratio enumeration remains a hand proof awaiting independent review.
