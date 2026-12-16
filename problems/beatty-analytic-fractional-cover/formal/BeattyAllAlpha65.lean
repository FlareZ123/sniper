import Std

namespace BeattyAllAlpha65

-- Twice the Riemann-Hurwitz index sum, using t_r+t_s=n-2.
theorem rh_index (n d tr ts : Int) (h : tr+ts=n-2) :
  (d-2*ts) + 2*(d-n) + (d-2*tr-2) + 2*(2*n-3) = 4*d-4 := by omega

theorem odd_reflection_sum (k : Int) : k+k = (2*k+1)-1 := by omega

theorem even_reflection_sum (k : Int) : (k-1)+k = 2*k-1 := by omega

theorem transposition_moved (n : Int) : n*(n-1)-(n-2)*(n-3)=2*(2*n-3) := by grind

abbrev Edge := Nat × Nat

def edges (n : Nat) : List Edge := (List.range n).flatMap fun i => ((List.range n).filter (· != i)).map fun j => (i,j)

def reflectR (n i : Nat) : Nat := if i < n-1 then (n-1-i)%(n-1) else i
def reflectS (n i : Nat) : Nat := if i < n-1 then (n-i)%(n-1) else i
def cycle (n i : Nat) : Nat := if i < n-1 then (i+1)%(n-1) else i
def swapStar (n i : Nat) : Nat := if i == 0 then n-1 else if i == n-1 then 0 else i

def act (p : Nat → Nat) (rev : Bool) (e : Edge) : Edge := if rev then (p e.2,p e.1) else (p e.1,p e.2)
def c1 (n : Nat) := act (reflectS n) true
def c2 (n : Nat) := act (reflectR n) true
def c3 (n : Nat) := act (swapStar n) false
def g2 (n : Nat) (e : Edge) := c1 n (c2 n e)
def g3 (n : Nat) (e : Edge) := c2 n (c3 n e)
def fixed (f : Edge → Edge) (es : List Edge) : Nat := (es.filter fun e => f e == e).length

def iter (f : Edge → Edge) : Nat → Edge → Edge
 | 0,e => e
 | k+1,e => f (iter f k e)

def check (n : Nat) : Bool :=
 let es := edges n
 let m := n-1
 let tr := ((List.range m).filter fun i => reflectR n i != i).length / 2
 let ts := ((List.range m).filter fun i => reflectS n i != i).length / 2
 es.length == n*m && tr+ts == n-2 &&
 fixed (c1 n) es == 2*ts && fixed (g3 n) es == 2*(tr+1) &&
 fixed (c3 n) es == (n-2)*(n-3) &&
 es.all (fun e => c1 n (c1 n e) == e && c2 n (c2 n e) == e && c3 n (c3 n e) == e &&
    g3 n (g3 n e) == e && g2 n e == act (cycle n) false e &&
    iter (g2 n) m e == e && ((List.range m).drop 1).all (fun k => iter (g2 n) k e != e))

theorem finite_covers : ([4,5,6,7,8,9,10] : List Nat).all check = true := by decide

def outgoing (n : Nat) (e : Edge) : Bool := e.1 == n-1 && e.2 < n-1
def incoming (n : Nat) (e : Edge) : Bool := e.2 == n-1 && e.1 < n-1

theorem finite_cut_exchange : ([4,5,6,7,8,9,10] : List Nat).all (fun n =>
  (edges n).all (fun e => outgoing n e == incoming n (c1 n e) &&
      outgoing n e == outgoing n (g2 n e) && incoming n e == incoming n (g2 n e))) = true := by decide

-- Incidence cut rows annihilate every reversed pair and directed triangle.
def indicator (a b : Nat) : Int := if a=b then 1 else 0
def cut (v i j : Nat) : Int := indicator v i - indicator v j

theorem pair_cut (v i j : Nat) : cut v i j + cut v j i = 0 := by
  unfold cut
  omega

theorem triangle_cut (v i j k : Nat) : cut v i j + cut v j k + cut v k i = 0 := by
  unfold cut
  omega

-- A list of strictly positive gap excesses has strictly positive sum.
theorem positive_sum_of_nonempty (l : List Rat) (h : l ≠ []) (hp : ∀ a ∈ l, 0 < a) : 0 < l.sum := by
  induction l with
  | nil => contradiction
  | cons a t ih =>
    have ha : 0 < a := hp a (by simp)
    have ht : ∀ b ∈ t, 0 < b := fun b hb => hp b (by simp [hb])
    by_cases hn : t = []
    · subst t
      simp only [List.sum_cons,List.sum_nil,Rat.add_zero]
      exact ha
    · have hsum := ih hn ht
      simp only [List.sum_cons]
      grind

theorem sum_gap_excess (l : List Rat) (q : Rat) :
  (l.map (fun x => x-q)).sum = l.sum - (l.length : Rat)*q := by
  induction l with
  | nil => simp; grind
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih, Rat.natCast_add]
    grind

theorem small_gap (l : List Rat) (q : Rat) (hn : l ≠ []) (hs : l.sum = 1)
    (hq : 1 ≤ (l.length : Rat)*q) : ∃ a ∈ l, a ≤ q := by
  apply Classical.byContradiction
  intro h
  have hne : l.map (fun x => x-q) ≠ [] := by simpa using hn
  have hp : ∀ a ∈ l.map (fun x => x-q), 0 < a := by
    intro a ha
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
    have hnle : ¬ x ≤ q := fun hh => h ⟨x,hx,hh⟩
    grind
  have hg := positive_sum_of_nonempty _ hne hp
  rw [sum_gap_excess,hs] at hg
  grind

-- The two real preimages of a level of G(t)=(t-4)^2/((t-4)^2+(t-5)^2).
theorem lower_branch_above_three (r t : Rat) (hr : 0 < r) (hr' : 2*r < 1)
    (ht : (1-r)*t = 4-5*r) : 3 < t ∧ t < 4 := by
  have hp : 0 < 1-r := by grind
  constructor
  · apply Classical.byContradiction
    intro h
    have hl : t ≤ 3 := Rat.not_lt.mp h
    have hm := Rat.mul_le_mul_of_nonneg_left hl (Rat.le_of_lt hp)
    grind
  · apply Classical.byContradiction
    intro h
    have hl : 4 ≤ t := Rat.not_lt.mp h
    have hm := Rat.mul_le_mul_of_nonneg_left hl (Rat.le_of_lt hp)
    grind

theorem upper_branch_between_four_five (r t : Rat) (hr : 0 < r)
    (ht : (1+r)*t=4+5*r) : 4 < t ∧ t < 5 := by
  have hp : 0 < 1+r := by grind
  constructor
  · apply Classical.byContradiction
    intro h
    have hl : t ≤ 4 := Rat.not_lt.mp h
    have hm := Rat.mul_le_mul_of_nonneg_left hl (Rat.le_of_lt hp)
    grind
  · apply Classical.byContradiction
    intro h
    have hl : 5 ≤ t := Rat.not_lt.mp h
    have hm := Rat.mul_le_mul_of_nonneg_left hl (Rat.le_of_lt hp)
    grind

end BeattyAllAlpha65

#print axioms BeattyAllAlpha65.rh_index
#print axioms BeattyAllAlpha65.odd_reflection_sum
#print axioms BeattyAllAlpha65.even_reflection_sum
#print axioms BeattyAllAlpha65.transposition_moved
#print axioms BeattyAllAlpha65.finite_covers
#print axioms BeattyAllAlpha65.finite_cut_exchange
#print axioms BeattyAllAlpha65.pair_cut
#print axioms BeattyAllAlpha65.triangle_cut
#print axioms BeattyAllAlpha65.positive_sum_of_nonempty
#print axioms BeattyAllAlpha65.sum_gap_excess
#print axioms BeattyAllAlpha65.small_gap
#print axioms BeattyAllAlpha65.lower_branch_above_three
#print axioms BeattyAllAlpha65.upper_branch_between_four_five
