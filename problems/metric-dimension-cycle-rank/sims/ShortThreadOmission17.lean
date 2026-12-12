import Std.Tactic
set_option warningAsError true
namespace ShortThreadOmission17

theorem vertex_anchor (L i t B : Int)
    (_hi : 1 <= i) (ht : 1 <= t) (hL : L = i + t) (hB : L <= B) :
    min (i + 1) (B + t) = i + 1 ∧ i + 1 < B + t := by omega

theorem edge_anchor (L i t B : Int)
    (_hi : 0 <= i) (ht : 0 <= t) (hL : L = i + t + 1)
    (hB : L + 1 <= B) :
    min (i + 1) (B + t) = i + 1 ∧ i + 1 < B + t := by omega

theorem parity_roundup (L B z : Int) (h : L <= B) (hp : B - L = 2*z+1) :
    L + 1 <= B := by omega

theorem via_root_excluded (rw wv j : Int) (h1 : 1 <= rw) (h2 : 1 <= wv) :
    j+1 < rw + wv + j := by omega

theorem via_mark_vertex_excluded (rw ww B L j t : Int)
    (htri : B <= rw + ww) (hB : L <= B) (hL : L = j + t) (ht : 1 <= t) :
    j+1 < rw + ww + t := by omega

theorem via_mark_edge_excluded (rw ww B L j t : Int)
    (htri : B <= rw + ww) (hB : L+1 <= B) (hL : L = j + t + 1)
    (ht : 0 <= t) : j+1 < rw+ww+t := by omega

theorem equal_anchor_depth (i j A C : Int)
    (hA : 1 <= A) (hC : j+1 < C) (h : min (A+i) C = j+1) :
    i <= j ∧ (i = j → A = 1) := by omega

theorem mutual_depth (i j A B C D : Int)
    (hA : 1 <= A) (hB : 1 <= B)
    (hC : j+1 < C) (hD : i+1 < D)
    (h1 : min (A+i) C = j+1) (h2 : min (B+j) D = i+1) :
    i = j ∧ A = 1 ∧ B = 1 := by omega

theorem same_root_exclusion (L L' i t t' a : Int)
    (hi : 1 <= i) (ht : L = i+t) (ht' : L' = i+t') (ha : 1 <= a)
    (h1 : min (L+i) (a+t') = t)
    (h2 : min (L'+i) (a+t) = t') : False := by omega

theorem count_gate (b h c k ell : Int)
    (_hb : b <= 2*c-2) (hh : h <= 2*k+2*ell)
    (hslack : 2*ell <= 2*c-2-b+3) :
    (b+h)/2 <= c+k := by omega

theorem one_long_gate (b h c k : Int)
    (hb : b <= 2*c-2) (hh : h <= 2*k+2) : (b+h)/2 <= c+k := by omega

theorem chronology_impossible {V : Type} (time : V → Nat) (u v : V)
    (huv : time u < time v) (hvu : time v < time u) : False := by omega

#print axioms vertex_anchor
#print axioms edge_anchor
#print axioms parity_roundup
#print axioms via_root_excluded
#print axioms via_mark_vertex_excluded
#print axioms via_mark_edge_excluded
#print axioms equal_anchor_depth
#print axioms mutual_depth
#print axioms same_root_exclusion
#print axioms count_gate
#print axioms one_long_gate
#print axioms chronology_impossible
end ShortThreadOmission17
