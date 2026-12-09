import Std

/-! Independent normalized-cover certificate, separator {1,3,6}.
    Tree edges: 16,36,26,67,01,04,08,45.
    A chords: 12,27,37. B chords: 03,14,38,58,56.
    Permutations indexed in lexicographic order, 0=identity. -/
namespace RobustSeparator35

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def perm (p a : Nat) : Nat :=
  match p, a with
  | 0, x => x
  | 1, 0 => 0 | 1, 1 => 2 | 1, _ => 1
  | 2, 0 => 1 | 2, 1 => 0 | 2, _ => 2
  | 3, 0 => 1 | 3, 1 => 2 | 3, _ => 0
  | 4, 0 => 2 | 4, 1 => 0 | 4, _ => 1
  | _, 0 => 2 | _, 1 => 1 | _, _ => 0

def other (c j : Nat) : Nat := (c + j + 1) % 3

def b6 (b : Fin 12) : Nat := b.val / 4
def b1 (b : Fin 12) : Nat := other (b6 b) (b.val / 2 % 2)
def b3 (b : Fin 12) : Nat := other (b6 b) (b.val % 2)

def a2 (b : Fin 12) (d : Fin 4) : Nat := other (b6 b) (d.val / 2)
def a7 (b : Fin 12) (d : Fin 4) : Nat := other (b6 b) (d.val % 2)

def aOK (a : Fin 216) (b : Fin 12) (d : Fin 4) : Bool :=
  (perm (a.val % 6) (b1 b) != a2 b d) &&
  (perm (a.val / 6 % 6) (a2 b d) != a7 b d) &&
  (perm (a.val / 36) (b3 b) != a7 b d)

def b0 (b : Fin 12) (d : Fin 16) : Nat := other (b1 b) (d.val / 8)
def b4 (b : Fin 12) (d : Fin 16) : Nat := other (b0 b d) (d.val / 4 % 2)
def b8 (b : Fin 12) (d : Fin 16) : Nat := other (b0 b d) (d.val / 2 % 2)
def b5 (b : Fin 12) (d : Fin 16) : Nat := other (b4 b d) (d.val % 2)

def bOK (p : Fin 7776) (b : Fin 12) (d : Fin 16) : Bool :=
  (perm (p.val % 6) (b0 b d) != b3 b) &&
  (perm (p.val / 6 % 6) (b1 b) != b4 b d) &&
  (perm (p.val / 36 % 6) (b3 b) != b8 b d) &&
  (perm (p.val / 216 % 6) (b5 b d) != b8 b d) &&
  (perm (p.val / 1296) (b5 b d) != b6 b)

def aGood (a : Fin 216) (b : Fin 12) : Bool := (List.finRange 4).any (aOK a b)
def bGood (p : Fin 7776) (b : Fin 12) : Bool := (List.finRange 16).any (bOK p b)
def aCount (a : Fin 216) : Nat := (List.finRange 12).countP (aGood a)
def bCount (p : Fin 7776) : Nat := (List.finRange 12).countP (bGood p)

-- Local finite checks, using two much smaller independent transfer tables.
theorem a_bound (a : Fin 216) : aCount a >= (if a.val = 0 then 6 else 8) := by
  have h : (List.finRange 216).all (fun a => decide (aCount a >= (if a.val = 0 then 6 else 8))) = true := by native_decide
  exact of_decide_eq_true ((List.all_eq_true.mp h) a (List.mem_finRange a))

theorem b_bound (p : Fin 7776) : bCount p >= (if p.val = 0 then 6 else 8) := by
  have h : (List.finRange 7776).all (fun p => decide (bCount p >= (if p.val = 0 then 6 else 8))) = true := by native_decide
  exact of_decide_eq_true ((List.all_eq_true.mp h) p (List.mem_finRange p))

-- General pigeonhole lemma, independent of finite calculation.
theorem count_overlap {α : Type} (l : List α) (f g : α → Bool)
    (h : l.length < l.countP f + l.countP g) : ∃ x ∈ l, f x = true ∧ g x = true := by
  induction l with
  | nil => simp at h
  | cons a l ih =>
    by_cases hf : f a = true
    · by_cases hg : g a = true
      · exact ⟨a, by simp, hf, hg⟩
      · rw [List.countP_cons, List.countP_cons] at h
        simp [hf,hg] at h
        have hl : l.length < l.countP f + l.countP g := by omega
        obtain ⟨x,hx,h1,h2⟩ := ih hl
        exact ⟨x, by simp [hx], h1,h2⟩
    · rw [List.countP_cons, List.countP_cons] at h
      by_cases hg : g a = true
      · simp [hf,hg] at h
        have hl : l.length < l.countP f + l.countP g := by omega
        obtain ⟨x,hx,h1,h2⟩ := ih hl
        exact ⟨x, by simp [hx], h1,h2⟩
      · simp [hf,hg] at h
        have hl : l.length < l.countP f + l.countP g := by omega
        obtain ⟨x,hx,h1,h2⟩ := ih hl
        exact ⟨x, by simp [hx], h1,h2⟩

-- Every nonidentity normalized cover has consistent local extensions.
theorem noncanonical_colorable (a : Fin 216) (p : Fin 7776)
    (h : a.val ≠ 0 ∨ p.val ≠ 0) :
    ∃ b : Fin 12, ∃ d : Fin 4, ∃ e : Fin 16,
      aOK a b d = true ∧ bOK p b e = true := by
  have ha := a_bound a
  have hp := b_bound p
  have hab : 12 < aCount a + bCount p := by
    rcases h with h | h
    · simp [h] at ha
      by_cases hp0 : p.val = 0
      · simp [hp0] at hp; omega
      · simp [hp0] at hp; omega
    · simp [h] at hp
      by_cases ha0 : a.val = 0
      · simp [ha0] at ha; omega
      · simp [ha0] at ha; omega
  have hh : (List.finRange 12).length < (List.finRange 12).countP (aGood a) + (List.finRange 12).countP (bGood p) := by
    simpa [aCount,bCount] using hab
  obtain ⟨b,_,hA,hB⟩ := count_overlap (List.finRange 12) (aGood a) (bGood p) hh
  obtain ⟨d,_,hd⟩ := List.any_eq_true.mp hA
  obtain ⟨e,_,he⟩ := List.any_eq_true.mp hB
  exact ⟨b,d,e,hd,he⟩

theorem canonical_uncolorable : ∀ b : Fin 12, ∀ d : Fin 4, ∀ e : Fin 16,
    ¬ (aOK 0 b d = true ∧ bOK 0 b e = true) := by native_decide

/-! Marked-edge deletion: replace tree edge 45 by 56; there are four B chords. -/
def port5 (b : Fin 12) (d : Fin 16) : Nat := other (b6 b) (d.val % 2)
def portOK (p : Fin 1296) (b : Fin 12) (d : Fin 16) : Bool :=
  (perm (p.val % 6) (b0 b d) != b3 b) &&
  (perm (p.val / 6 % 6) (b1 b) != b4 b d) &&
  (perm (p.val / 36 % 6) (b3 b) != b8 b d) &&
  (perm (p.val / 216) (port5 b d) != b8 b d)
def portGood (p : Fin 1296) (v : Fin 2) (c : Fin 3) (b : Fin 12) : Bool :=
  (List.finRange 16).any (fun d => portOK p b d &&
    ((if v.val = 0 then b4 b d else port5 b d) == c.val))
def aSet (a : Fin 216) : List (Fin 12) := (List.finRange 12).filter (aGood a)
def portSet (p : Fin 1296) (v : Fin 2) (c : Fin 3) : List (Fin 12) :=
  (List.finRange 12).filter (portGood p v c)
def aSets : List (List (Fin 12)) := ((List.finRange 216).map aSet).eraseDups
def portSets : List (List (Fin 12)) := ((List.finRange 1296).flatMap (fun p =>
  (List.finRange 2).flatMap (fun v => (List.finRange 3).map (portSet p v)))).eraseDups

theorem port_intersection (a : Fin 216) (p : Fin 1296) (v : Fin 2) (c : Fin 3) :
    ∃ b : Fin 12, ∃ d : Fin 4, ∃ e : Fin 16,
      aOK a b d = true ∧ portOK p b e = true ∧
      (if v.val = 0 then b4 b e else port5 b e) = c.val := by
  have h : aSets.all (fun A => portSets.all (fun B => A.any (fun b => B.contains b))) = true := by native_decide
  have ha : aSet a ∈ aSets := by
    apply List.mem_eraseDups.mpr
    exact List.mem_map.mpr ⟨a,List.mem_finRange a,rfl⟩
  have hp : portSet p v c ∈ portSets := by
    apply List.mem_eraseDups.mpr
    apply List.mem_flatMap.mpr
    refine ⟨p,List.mem_finRange p,?_⟩
    apply List.mem_flatMap.mpr
    exact ⟨v,List.mem_finRange v,List.mem_map.mpr ⟨c,List.mem_finRange c,rfl⟩⟩
  have hh := List.all_eq_true.mp (List.all_eq_true.mp h (aSet a) ha) (portSet p v c) hp
  obtain ⟨b,hb,hbp⟩ := List.any_eq_true.mp hh
  have hA := (List.mem_filter.mp hb).2
  have hB := (List.mem_filter.mp (List.contains_iff_mem.mp hbp)).2
  obtain ⟨d,_,hd⟩ := List.any_eq_true.mp hA
  obtain ⟨e,_,he⟩ := List.any_eq_true.mp hB
  simp at he
  exact ⟨b,d,e,hd,he.1,by simpa using he.2⟩

#print axioms port_intersection
#print axioms noncanonical_colorable
#print axioms canonical_uncolorable
end RobustSeparator35
