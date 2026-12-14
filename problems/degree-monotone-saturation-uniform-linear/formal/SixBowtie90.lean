import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace SixBowtie90

abbrev Edges := List (Nat × Nat)

def edge {n : Nat} (E : Edges) (u v : Fin n) : Bool :=
  E.contains (u.val, v.val) || E.contains (v.val, u.val)

def degree {n : Nat} (E : Edges) (v : Fin n) : Nat :=
  ((List.finRange n).filter (edge E v)).length

def Increasing {n : Nat} (E : Edges) : List (Fin n) → Prop
  | [] => True
  | [_] => True
  | u :: v :: vs => edge E u v = true ∧ degree E u ≤ degree E v ∧ Increasing E (v :: vs)

-- Same arbitrary-order exact DFS semantics as SaturationFive145.
def extend {n : Nat} (E : Edges) : Nat → Fin n → List (Fin n) → Bool
  | 0, _, _ => true
  | r+1, v, used => (List.finRange n).any (fun w =>
      !used.contains w && edge E v w && decide (degree E v ≤ degree E w) && extend E r w (used ++ [w]))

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

def SatSix {n : Nat} (E : Edges) : Prop :=
  ¬ @PathOfOrder n E 6 ∧ ∀ u v : Fin n, u ≠ v → edge E u v = false → @PathOfOrder n (addEdge E u v) 6

def satCheck (n : Nat) (E : Edges) : Bool :=
  !(@hasPath n E 5) && (List.finRange n).all (fun u => (List.finRange n).all (fun v =>
    (u == v) || edge E u v || @hasPath n (addEdge E u v) 5))

theorem satCheck_correct (n : Nat) (E : Edges) : satCheck n E = true ↔ @SatSix n E := by
  simp only [satCheck, Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true,
    beq_iff_eq, SatSix]
  constructor
  · rintro ⟨h0,h1⟩
    refine ⟨?_, ?_⟩
    · intro hp
      have ht := (hasPath_correct E 5).mpr hp
      rw [ht] at h0
      contradiction
    · intro u v huv hm
      rcases h1 u (List.mem_finRange u) v (List.mem_finRange v) with hh | hh
      · rcases hh with hh | hh
        · exact False.elim (huv hh)
        · rw [hm] at hh
          contradiction
      · exact (hasPath_correct (addEdge E u v) 5).mp hh
  · rintro ⟨h0,h1⟩
    refine ⟨?_, ?_⟩
    · cases h : @hasPath n E 5 with
      | false => rfl
      | true => exact False.elim (h0 ((hasPath_correct E 5).mp h))
    · intro u _ v _
      by_cases huv : u = v
      · exact Or.inl (Or.inl huv)
      · cases hm : edge E u v with
        | true => exact Or.inl (Or.inr rfl)
        | false => exact Or.inr ((hasPath_correct (addEdge E u v) 5).mpr (h1 u v huv hm))

def bowtie : Edges := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,5),(2,6),(3,4),(3,7),(4,8),(5,7),(6,8)]

def Valid (n : Nat) (E : Edges) : Prop := E.Nodup ∧ ∀ uv ∈ E, uv.1 < uv.2 ∧ uv.2 < n

theorem bowtie_data : Valid 9 bowtie ∧ bowtie.length = 12 := by unfold Valid; decide

theorem bowtie_saturated : @SatSix 9 bowtie := (satCheck_correct 9 bowtie).mp (by decide +kernel)

-- Arithmetic consequences of the refined core budget and all-even port count.
theorem even_ports_residue (p C B t n : Int)
    (hp : p=3) (hC : C≤6) (hH : 3≤C)
    (hB : B%2=0) (ht : t%2=B%2) (hn : n=2*C-p+6*t) (hdiv : (5*n+p)%4=0) :
    C=4 ∨ C=6 := by omega

theorem exact_residue_nine (n e : Nat) (hn : n%12=9) (hp : 5*n≤4*e) : 5*n+3≤4*e := by omega

theorem exact_residue_six (n e : Nat) (hn : n%12=6) (hp : 5*n≤4*e) (hx : 4*e≠5*n+2) : 5*n+6≤4*e := by omega

#print axioms extend_correct
#print axioms hasPath_correct
#print axioms satCheck_correct
#print axioms bowtie_data
#print axioms bowtie_saturated
#print axioms even_ports_residue
#print axioms exact_residue_nine
#print axioms exact_residue_six
end SixBowtie90
