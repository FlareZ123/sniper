import Lean

namespace OneBOverload26

-- All quantities are integer counts; the hypotheses encode the stock and
-- per-layer mass inequalities from the manuscript.
theorem no_short_axis (n C t D E f g m e1 e2 e3 : Int)
    (hd : D = C-t) (hE : E = e1+e2+e3)
    (hf : f >= 2*C-t+e1) (hg : g >= n-C+e2)
    (hm : m >= 1+e3) : f+g+m >= n+D+1+E := by omega

theorem late_axis (n C t D E f g m e1 e2 e3 : Int)
    (hd : D = C-t) (hE : E = e1+e2+e3)
    (hf : f >= 2*C-t+e1) (hg : g >= n-C-1+e2)
    (hm : m >= 2+e3) : f+g+m >= n+D+1+E := by omega

theorem early_axis (n C t D E f g m e1 e2 e3 x y l : Int)
    (hd : D = C-t) (hE : E = e1+e2+e3)
    (hxy : x+y <= l) (hlt : l <= t)
    (hf : f >= 2*C-3-x+e1) (hg : g >= n-C+e2)
    (hm : m >= 4-y+e3) : f+g+m >= n+D+1+E := by omega

theorem tail_count_identity (c x0 x1 tail e : Int)
    (he : e = tail-2*(c-2*x0-x1)) :
    x0+x1+tail = c-x0+(c-2*x0-x1)+e := by omega

theorem rank_cutoff (L n D s E r : Int)
    (hL : L >= n+D+1+E) (hbudget : L <= n+D+1+s)
    (hr : E >= r-2) : r <= s+2 := by omega

#print axioms no_short_axis
#print axioms late_axis
#print axioms early_axis
#print axioms tail_count_identity
#print axioms rank_cutoff
end OneBOverload26
