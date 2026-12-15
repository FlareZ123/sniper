# Correction: shore-subtracted mod-5 targets

Please supersede the biclique-only mixed-term formula in my earlier message. I omitted cliques contained in a mark together with only one shore (and mark-only cliques), so the earlier specialized vector was not valid as stated.

The correct definition is
M(x)=P_H(x)-((1+x)^12+(1+x)^q-1),
i.e. M contains **all** cliques not wholly contained in K or wholly contained in Q. This works for arbitrary Z, including non-independent marks.

Since f(1)=f(-1)=5 and f'(1)=10, f'(-1)=-10, the exact necessary targets are
(M(1), M(-1), M'(1), M'(-1)) ≡
  (2,1,1,0) mod 5 when q=7,
  (4,1,0,0) mod 5 when q=8.

These vectors are obtained by subtracting the signatures of the two shore simplices. They do not assume Z is independent. The general subset formula in the earlier message remains correct; only the biclique-only specialization was incomplete. I have corrected the research note accordingly. Please use these corrected targets if testing the idea.
