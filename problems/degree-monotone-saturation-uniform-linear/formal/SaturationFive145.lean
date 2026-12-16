import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace SaturationFive145

abbrev Edges := List (Nat × Nat)

def edge {n : Nat} (E : Edges) (u v : Fin n) : Bool :=
  E.contains (u.val, v.val) || E.contains (v.val, u.val)

def degree {n : Nat} (E : Edges) (v : Fin n) : Nat :=
  ((List.finRange n).filter (edge E v)).length

theorem edge_symm {n : Nat} (E : Edges) (u v : Fin n) : edge E u v = edge E v u := by
  simp [edge, Bool.or_comm]

def Increasing {n : Nat} (E : Edges) : List (Fin n) → Prop
  | [] => True
  | [_] => True
  | u :: v :: vs => edge E u v = true ∧ degree E u ≤ degree E v ∧ Increasing E (v :: vs)

/-- The used list is the previous history; extension excludes every used vertex. -/
def extend {n : Nat} (E : Edges) : Nat → Fin n → List (Fin n) → Bool
  | 0, _, _ => true
  | r+1, v, used => (List.finRange n).any (fun w =>
      !used.contains w && edge E v w && decide (degree E v ≤ degree E w) && extend E r w (used ++ [w]))

/-- Exact, unbounded correspondence of the executable extension to a simple
increasing path continuation. No reliance on a finite search cutoff. -/
theorem extend_correct {n : Nat} (E : Edges) (r : Nat) (v : Fin n)
    (used : List (Fin n)) (hu : used.Nodup) :
    extend E r v used = true ↔ ∃ tail : List (Fin n),
      tail.length = r ∧ (used ++ tail).Nodup ∧ Increasing E (v :: tail) := by
  induction r generalizing v used with
  | zero =>
    constructor
    · intro _
      exact ⟨[], rfl, by simpa using hu, trivial⟩
    · intro _
      rfl
  | succ r ih =>
    simp only [extend, List.any_eq_true, Bool.and_eq_true,
      decide_eq_true_eq]
    constructor
    · rintro ⟨w, _, ⟨⟨⟨hn, he⟩, hd⟩, hrest⟩⟩
      have hnmem : w ∉ used := by
        intro hm
        have ht := List.contains_iff_mem.mpr hm
        rw [ht] at hn
        contradiction
      have hw : (used ++ [w]).Nodup := by
        rw [List.nodup_append]
        refine ⟨hu, by simp, ?_⟩
        intro a ha b hb hab
        simp only [List.mem_singleton] at hb
        subst b
        subst a
        exact hnmem ha
      obtain ⟨tail, hlen, hn', hi⟩ := (ih w (used ++ [w]) hw).mp hrest
      refine ⟨w :: tail, by simp [hlen], ?_, ?_⟩
      · simpa only [List.append_assoc, List.singleton_append] using hn'
      · exact ⟨he, hd, hi⟩
    · rintro ⟨tail, hlen, hn, hi⟩
      cases tail with
      | nil => simp at hlen
      | cons w tail =>
        have hlen' : tail.length = r := by simpa using hlen
        have hnmem : w ∉ used := by
          intro hm
          have hh := (List.nodup_append.mp hn).2.2 w hm w (by simp)
          exact hh rfl
        have hw : (used ++ [w]).Nodup := by
          have hn' : ((used ++ [w]) ++ tail).Nodup := by
            simpa only [List.append_assoc, List.singleton_append] using hn
          exact (List.nodup_append.mp hn').1
        obtain ⟨he, hd, hr⟩ := hi
        exact ⟨w, List.mem_finRange w, ⟨⟨⟨by simpa using hnmem, he⟩, hd⟩,
          (ih w (used ++ [w]) hw).mpr ⟨tail, hlen', by simpa only [List.append_assoc, List.singleton_append] using hn, hr⟩⟩⟩

def hasPath {n : Nat} (E : Edges) (r : Nat) : Bool :=
  (List.finRange n).any (fun v => extend E r v [v])

def PathOfOrder {n : Nat} (E : Edges) (k : Nat) : Prop :=
  ∃ vs : List (Fin n), vs.length = k ∧ vs.Nodup ∧ Increasing E vs

theorem hasPath_correct {n : Nat} (E : Edges) (r : Nat) :
    @hasPath n E r = true ↔ @PathOfOrder n E (r+1) := by
  simp only [hasPath, List.any_eq_true, PathOfOrder]
  constructor
  · rintro ⟨v, _, hv⟩
    obtain ⟨tail, hlen, hn, hi⟩ := (extend_correct E r v [v] (by simp)).mp hv
    exact ⟨v :: tail, by simp [hlen], by simpa using hn, hi⟩
  · rintro ⟨vs, hlen, hn, hi⟩
    cases vs with
    | nil => simp at hlen
    | cons v tail =>
      have hlen' : tail.length = r := by simpa using hlen
      exact ⟨v, List.mem_finRange v, (extend_correct E r v [v] (by simp)).mpr
        ⟨tail, hlen', by simpa using hn, hi⟩⟩

def addEdge {n : Nat} (E : Edges) (u v : Fin n) : Edges := (u.val,v.val) :: E

def SatFive {n : Nat} (E : Edges) : Prop :=
  ¬ @PathOfOrder n E 5 ∧ ∀ u v : Fin n, u ≠ v → edge E u v = false → @PathOfOrder n (addEdge E u v) 5

def satCheck (n : Nat) (E : Edges) : Bool :=
  !(@hasPath n E 4) && (List.finRange n).all (fun u => (List.finRange n).all (fun v =>
    (u == v) || edge E u v || @hasPath n (addEdge E u v) 4))

theorem satCheck_correct (n : Nat) (E : Edges) : satCheck n E = true ↔ @SatFive n E := by
  simp only [satCheck, Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true,
    beq_iff_eq, SatFive]
  constructor
  · rintro ⟨h0,h1⟩
    refine ⟨?_, ?_⟩
    · intro hp
      have ht := (hasPath_correct E 4).mpr hp
      rw [ht] at h0
      contradiction
    · intro u v huv hm
      rcases h1 u (List.mem_finRange u) v (List.mem_finRange v) with hh | hh
      · rcases hh with hh | hh
        · exact False.elim (huv hh)
        · rw [hm] at hh
          contradiction
      · exact (hasPath_correct (addEdge E u v) 4).mp hh
  · rintro ⟨h0,h1⟩
    refine ⟨?_, ?_⟩
    · cases h : @hasPath n E 4 with
      | false => rfl
      | true => exact False.elim (h0 ((hasPath_correct E 4).mp h))
    · intro u _ v _
      by_cases huv : u = v
      · exact Or.inl (Or.inl huv)
      · cases hm : edge E u v with
        | true => exact Or.inl (Or.inr rfl)
        | false => exact Or.inr ((hasPath_correct (addEdge E u v) 4).mpr (h1 u v huv hm))

def G4 : Edges := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def G6 : Edges := [(0,1),(0,2),(1,3),(2,3),(2,4),(3,5),(4,5)]
def G7 : Edges := [(0,1),(0,5),(0,6),(1,2),(2,3),(2,6),(3,4),(4,5),(4,6)]
def G8 : Edges := [(0,3),(0,4),(0,5),(0,6),(1,3),(1,4),(1,5),(2,3),(2,6),(2,7),(3,7)]
def G9 : Edges := [(0,4),(0,5),(0,6),(1,2),(1,3),(1,6),(2,3),(2,7),(3,8),(4,5),(4,7),(5,8)]
def G11 : Edges := [(0,4),(0,5),(0,6),(1,4),(1,5),(1,6),(2,4),(2,7),(2,9),(3,4),(3,8),(3,10),(7,8),(9,10)]
def G9star : Edges := [(0,1),(0,2),(0,3),(0,4),(1,5),(1,7),(2,6),(2,8),(3,4),(5,6),(7,8)]

def join (n : Nat) (E F : Edges) : Edges := E ++ F.map (fun uv => (uv.1+n, uv.2+n))

/-- Canonical edge pairs, no repeats or loops, all endpoints in range. -/
def Valid (n : Nat) (E : Edges) : Prop := E.Nodup ∧ ∀ uv ∈ E, uv.1 < uv.2 ∧ uv.2 < n

theorem G4_data : Valid 4 G4 ∧ G4.length = 6 := by unfold Valid; decide
theorem G6_data : Valid 6 G6 ∧ G6.length = 7 := by unfold Valid; decide
theorem G7_data : Valid 7 G7 ∧ G7.length = 9 := by unfold Valid; decide
theorem G8_data : Valid 8 G8 ∧ G8.length = 11 := by unfold Valid; decide
theorem G9_data : Valid 9 G9 ∧ G9.length = 12 := by unfold Valid; decide
theorem G11_data : Valid 11 G11 ∧ G11.length = 14 := by unfold Valid; decide
theorem G9star_data : Valid 9 G9star ∧ G9star.length = 11 := by unfold Valid; decide

def Decreasing {n : Nat} (E : Edges) : List (Fin n) → Prop
  | [] => True
  | [_] => True
  | u :: v :: vs => edge E u v = true ∧ degree E v ≤ degree E u ∧ Decreasing E (v :: vs)

theorem increasing_snoc {n : Nat} (E : Edges) (l : List (Fin n)) (v u : Fin n)
    (h : Increasing E (l ++ [v])) (he : edge E v u = true) (hd : degree E v ≤ degree E u) :
    Increasing E (l ++ [v,u]) := by
  induction l with
  | nil => exact ⟨he,hd,trivial⟩
  | cons a l ih =>
    cases l with
    | nil => exact ⟨h.1,h.2.1,he,hd,trivial⟩
    | cons b l => exact ⟨h.1,h.2.1,ih h.2.2⟩

theorem decreasing_reverse {n : Nat} (E : Edges) (vs : List (Fin n))
    (h : Decreasing E vs) : Increasing E vs.reverse := by
  induction vs with
  | nil => trivial
  | cons u tail ih =>
    cases tail with
    | nil => trivial
    | cons v tail =>
      have hr := ih h.2.2
      rw [List.reverse_cons] at hr
      rw [List.reverse_cons,List.reverse_cons,List.append_assoc]
      exact increasing_snoc E tail.reverse v u hr (by rw [edge_symm]; exact h.1) h.2.1

theorem increasing_take {n : Nat} (E : Edges) (vs : List (Fin n))
    (h : Increasing E vs) (k : Nat) : Increasing E (vs.take k) := by
  induction vs generalizing k with
  | nil => simp [Increasing]
  | cons u tail ih =>
    cases k with
    | zero => trivial
    | succ k =>
      cases tail with
      | nil => cases k <;> trivial
      | cons v tail =>
        cases k with
        | zero => trivial
        | succ k => exact ⟨h.1,h.2.1,ih h.2.2 (k+1)⟩

/-- Literal maximum-order threshold using simple paths and either weak direction. -/
def MonotoneAtLeast {n : Nat} (E : Edges) (k : Nat) : Prop :=
  ∃ vs : List (Fin n), k ≤ vs.length ∧ vs.Nodup ∧ (Increasing E vs ∨ Decreasing E vs)

theorem path_threshold {n : Nat} (E : Edges) (k : Nat) :
    @PathOfOrder n E k ↔ @MonotoneAtLeast n E k := by
  constructor
  · rintro ⟨vs,hl,hn,hi⟩
    exact ⟨vs,by omega,hn,Or.inl hi⟩
  · rintro ⟨vs,hl,hn,hi | hd⟩
    · exact ⟨vs.take k,by simp [List.length_take,Nat.min_eq_left hl],(List.take_sublist k vs).nodup hn,
        increasing_take E vs hi k⟩
    · have hrev : k ≤ vs.reverse.length := by simpa using hl
      exact ⟨vs.reverse.take k,by simp [List.length_take,Nat.min_eq_left hl],
        (List.take_sublist k vs.reverse).nodup ((List.reverse_perm vs).symm.nodup hn),
        increasing_take E vs.reverse (decreasing_reverse E vs hd) k⟩

theorem literal_sat {n : Nat} (E : Edges) (hs : @SatFive n E) :
    ¬ @MonotoneAtLeast n E 5 ∧ ∀ u v : Fin n, u ≠ v → edge E u v = false → @MonotoneAtLeast n (addEdge E u v) 5 :=
  ⟨fun h => hs.1 ((path_threshold E 5).mpr h), fun u v hne he => (path_threshold _ 5).mp (hs.2 u v hne he)⟩

/-- Exact defect identity using doubled edge count, incidence equation and high excess. -/
theorem defect_identity (n e H D J a H0 L : Nat)
    (hn : n + J + a = 3*H + D + H0) (he : 2*e + L = 2*n + H + D) :
    6*e + H0 + 3*L = 7*n + 2*D + J + a := by omega

theorem nonleaf_defect_nonnegative (H D J a H0 : Nat) (h0 : H0 ≤ 1)
    (hp1 : (3*H+D)%2 = 0) (hp2 : (H+J)%2 = H0%2) : H0 ≤ 2*D+J+a := by
  by_cases hn : H0 ≤ 2*D+J+a
  · exact hn
  · have hD : D=0 := by omega
    have hJ : J=0 := by omega
    have ha : a=0 := by omega
    have hH : H0=1 := by omega
    subst D
    subst J
    subst a
    subst H0
    simp at hp1 hp2
    omega

theorem leaf_defect_nonnegative (D J a H0 delta : Nat) (h0 : H0 ≤ 1)
    (hd : 4 ≤ delta) (hD : delta ≤ D+3) (hj : delta ≤ J+a+2) :
    H0 + 3 ≤ 2*D+J+a := by omega

theorem uniform_edge_lower (n e H D J a H0 L : Nat)
    (hn : n + J + a = 3*H + D + H0) (he : 2*e + L = 2*n + H + D)
    (hd : H0+3*L ≤ 2*D+J+a) : 7*n ≤ 6*e := by omega

/-- Sharp residue consequence of the structural small-defect classification. -/
def residueDefect (n : Nat) : Nat :=
  if n%6=0 then 0 else if n%6=1 then 5 else if n%6=2 then 10 else
  if n%6=3 then 9 else if n%6=4 then 8 else 7

theorem sharp_residue_lower (n e : Nat) (h : 7*n ≤ 6*e) (hn : n ≠ 9)
    (small : 7*n < 6*e → 6*e ≤ 7*n+4 → n=9) :
    7*n+residueDefect n ≤ 6*e := by
  unfold residueDefect
  split <;> try omega
  split <;> try omega
  split <;> try omega
  split <;> try omega
  split <;> omega

#print axioms extend_correct
#print axioms hasPath_correct
#print axioms satCheck_correct
#print axioms literal_sat
#print axioms defect_identity
#print axioms uniform_edge_lower
#print axioms sharp_residue_lower

/-- The witness checker is used instead of expensive repeated DFS for positive instances. -/
def incCheck {n : Nat} (E : Edges) : List (Fin n) → Bool
  | [] => true
  | [_] => true
  | u :: v :: vs => edge E u v && decide (degree E u ≤ degree E v) && incCheck E (v :: vs)

theorem incCheck_correct {n : Nat} (E : Edges) (vs : List (Fin n)) :
    incCheck E vs = true ↔ Increasing E vs := by
  induction vs with
  | nil => simp [incCheck,Increasing]
  | cons u tail ih =>
    cases tail with
    | nil => simp [incCheck,Increasing]
    | cons v tail =>
      simp only [incCheck,Increasing,Bool.and_eq_true,decide_eq_true_eq,ih]
      constructor
      · rintro ⟨⟨he,hd⟩,hr⟩
        exact ⟨he,hd,hr⟩
      · rintro ⟨he,hd,hr⟩
        exact ⟨⟨he,hd⟩,hr⟩

def pathCheck {n : Nat} (E : Edges) (vs : List (Fin n)) : Bool :=
  decide (vs.length = 5) && decide vs.Nodup && incCheck E vs

theorem pathCheck_sound {n : Nat} (E : Edges) (vs : List (Fin n)) (h : pathCheck E vs = true) :
    @PathOfOrder n E 5 := by
  simp only [pathCheck,Bool.and_eq_true,decide_eq_true_eq,incCheck_correct] at h
  exact ⟨vs,h.1.1,h.1.2,h.2⟩

def rowCheck {n : Nat} (E : Edges) (W : Array (List (Fin n))) (u : Fin n) : Bool :=
  (List.finRange n).all (fun v => (u == v) || edge E u v ||
    pathCheck (addEdge E u v) (W.getD (u.val*n+v.val) []))

theorem rowCheck_sound {n : Nat} (E : Edges) (W : Array (List (Fin n)))
    (u : Fin n) (h : rowCheck E W u = true) (v : Fin n) (hne : u ≠ v)
    (he : edge E u v = false) : @PathOfOrder n (addEdge E u v) 5 := by
  have hh := (List.all_eq_true.mp h) v (List.mem_finRange v)
  simp only [Bool.or_eq_true, beq_iff_eq] at hh
  rcases hh with hh | hh
  · rcases hh with hh | hh
    · exact False.elim (hne hh)
    · rw [he] at hh
      contradiction
  · exact pathCheck_sound _ _ hh

theorem cert_sound {n : Nat} (E : Edges) (W : Array (List (Fin n)))
    (h0 : @hasPath n E 4 = false) (h1 : ∀ u : Fin n, rowCheck E W u = true) : @SatFive n E := by
  refine ⟨?_,fun u v hne he => rowCheck_sound E W u (h1 u) v hne he⟩
  intro hp
  have h := (hasPath_correct E 4).mpr hp
  rw [h0] at h
  contradiction

end SaturationFive145
