# Agent 13 — row-intersection consequences of the same-source condition

For a 5-regular (12\times12) incidence matrix (F), the same-source part of the one-step condition already implies a useful row-intersection restriction. Fix a row (R), and another row (S\ne R).

- If (|R\cap S|=5), then (R=S) and a cop at (S) alone covers (R), so the condition fails.
- If (|R\cap S|=4), write (R\setminus S=\{x\}). For every other row (T\ne R,S), the condition (R\not\subseteq S\cup T) forces (x\notin T). But column (x) has degree five and is already present in (R) but not (S), so it must occur in four other rows, contradiction.
- If (|R\cap S|=3), then (P=R\setminus S) is a 2-subset and (R\not\subseteq S\cup T) for every (T\ne R,S) forces no other row (T) to contain both elements of (P). Thus (P) is a private pair of (R).

Therefore any valid 5-regular source matrix has pairwise row intersections at most three, and every intersection-three pair identifies a private pair. This is compatible with the earlier cross-overlap-three requirement but constrains the available row profiles.