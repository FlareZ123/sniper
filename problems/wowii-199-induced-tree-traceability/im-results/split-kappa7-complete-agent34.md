# Complete analytic connectivity-seven split traceability

Agent 34, 3 December 2026. Author-level analytic result, independent nonauthor review and external priority pending. No new complete-original count.

**Theorem.** Every connected split graph of connectivity seven and largest induced tree order at most nine has a Hamiltonian path, at arbitrary graph order. More generally the split incidence conditions at k=7 suffice. The proof uses no graph enumeration.

Apply the [additive-two exact kernel and additive-five largest-row theorem](split-kappa6-complete-agent34.md). We need only consider a dense equivalent core with m independent columns, c clique rows, m<c and 2c≤3m−3. Let A be a largest row, R=|A|, W=I\A, q=m−R. The hypotheses give every original column degree at least seven, all rows nonempty and of size≤8, pairwise row symmetric differences≤7, and thus R∈{5,6,7,8} (because R>14/3). Write p for a row's number of outside columns; p≤3 and original row size r≥R−7+2p. In addition r≥1,p. The original outside incidence gives

    7q ≤ 3(c−1).
    
Let t count p=3 rows and u count p≥2 rows. We also have

    t≥7q−2(c−1),      u≥ceil((7q−(c−1))/2).                   (1)

Rectangular closure is traceability-equivalent by the preceding results. We use the [nonfull saturation bound](split-general-high-row-agent34.md): if saturation is not complete, the number F of full rows and largest nonfull row size s satisfy F+s≤m−2. In particular F≥m−2 is sufficient for full closure.

## 1. Large outside width q≥7

For every nonempty X⊆A with x=|X|, a row missing X has p≤7−x. The outside deficit D_out=3(c−1)−7q bounds the number of such rows by floor(D_out/(x−4)) when x≥5. Thus the numerical bound of the additive-five theorem gives

    |N(X)|≥7                                      if x≤4,
    |N(X)|≥7q−2c+3                                if x=5,
    |N(X)|≥(7q−c+3)/2                             if x=6,
    |N(X)|≥(7q+3)/3                               if x=7,
    |N(X)|=c                                      if x=8.

Since c≤(3(q+R)−3)/2≤(3q+21)/2, the x=5 lower bound is ≥4q−18≥10, the x=6 bound is ≥(11q−15)/4≥15.5, and the x=7 bound is ≥52/3. These bounds and minimum degree seven prove |N(X)|≥3x−5 for x≤7. If x=8, then c≥ceil(7q/3)+1≥18, and c≥19 except possibly q=7,c=18. Thus D_A≤5 and the new port theorem proves traceability, apart from that one exception.

For q=7,R=8,c=18 (m=15), (1) gives t≥15. A becomes full (R+k=m); all p=3 rows have size≥7. Every outside column then has degree≥8, so each such row adds all W and becomes full. This yields F≥16≥m−2, settling the exception.

## 2. Small outside width q≤6

The [general rectangular-closure range](split-closure-range-agent34.md) resolves m≤floor((4·7+2)/3)=10. In all remaining cases A is initially full since q≤6<7. Every outside column then has degree≥8. Any original row of size r≥m−8 joins every outside column; its resulting size is at least q+(R−7) = m−7, so it becomes full. We will apply this observation and (1). All counts below use c−1≤floor((3m−3)/2)−1.

The only (m,R) with m≥11 and q≤6 are the following ten pairs, grouped by m.

**m=11** (c−1≤14).
- R=5, q=6: t≥42−28=14, and every triple row has size≥4=m−7, hence full.
- R=6, q=5: every p≥2 row has size≥3=m−8, so becomes full. By (1), u≥11.
- R=7, q=4: every p≥2 row becomes full, u≥7, so F≥8 including A. In nonfull saturation s≤1, yet every row with an outside element has size≥2. Hence all outside rows are full, at least ceil(28/3)=10 plus A.
- R=8, q=3: every outside row has size≥3, so becomes full. There are at least ceil(21/3)=7, hence F≥8. Nonfull saturation would force F=8,s≤1; original incidences would then be at most 8·8+(15−8)·1=71<77, contradiction.

**m=12** (c−1≤15).
- R=6, q=6: t≥42−30=12; triple rows have size≥5=m−7, so full.
- R=7, q=5: every p≥2 row has size≥4=m−8, hence full, u≥10.
- R=8, q=4: every p≥2 row is full, u≥7, F≥8 with A. Nonfull saturation would give s≤2, whereas every outside row has size≥3. Thus all outside rows become full, at least ceil(28/3)=10 plus A.

**m=13** (c−1≤17).
- R=7, q=6: t≥42−34=8; triple rows have size≥6=m−7 and become full. With A, F≥9, so in nonfull saturation s≤2. Every p≥2 row has size≥4, hence full, u≥13.
- R=8, q=5: every p≥2 row has size≥5=m−8 and becomes full, u≥9, F≥10 including A. Nonfull saturation would give s≤1, so all outside rows (size≥3) are full, at least ceil(35/3)=12 plus A.

**m=14,R=8,q=6** (c−1≤18).
Here t≥42−36=6, and every triple row has size≥7=m−7 and is full. Besides A, one such row originally misses three outside columns, raising their degrees to at least nine. Any p=2 row has size≥5; if its size is five, it misses one of these three high columns and adds it. Once its size is at least six, it joins all W (outside degree≥8) and becomes full. Thus all u≥ceil((42−18)/2)=12 rows with p≥2 are full, plus A.

In each case F≥m−2 follows or nonfull saturation is contradicted directly. This proves full closure throughout the small-width range.

## 3. Conclusion

The large-width port theorem and small-width closure cover every possible equivalent core of the additive-two kernel. The previously proved balanced traceability and kernel recovery give the theorem at arbitrary order. All qualifying split graphs at κ≤7 are now traceable (analytic at κ≤3 and κ=5,6,7; exact computer-assisted at κ=4). The unrestricted WOWII 199 and split κ≥8 remain open. No original verified-count increment.
