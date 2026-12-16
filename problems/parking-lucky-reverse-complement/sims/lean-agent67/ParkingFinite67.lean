import ParkingLiteral67

namespace Parking67
set_option maxHeartbeats 3000000

/-- The actual finite AFM line, with the first space blocked. -/
def realSpaces (m : Nat) := List.range' 2 (m-1)
def freeReal (m : Nat) (occ : List Nat) := (realSpaces m).filter (fun x => !occ.contains x)

theorem mem_realSpaces {m x : Nat} : x∈realSpaces m ↔ 2≤x ∧ x≤m := by
  rw [realSpaces,List.mem_range']
  constructor
  · rintro ⟨i,hi,he⟩; omega
  · intro h; exact ⟨x-2,by omega,by omega⟩

theorem mem_freeReal {m x : Nat} {occ : List Nat} : x∈freeReal m occ ↔ 2≤x ∧ x≤m ∧ x∉occ := by
  simp [freeReal,mem_realSpaces, and_assoc]

theorem freeReal_sorted (m : Nat) (occ : List Nat) : (freeReal m occ).Pairwise (· < ·) :=
  (range'_sorted 2 (m-1)).sublist List.filter_sublist

theorem step_remove {fs : List Nat} (hs : fs.Pairwise (· < ·)) {p s : Nat}
    (hm : s∈fs) (hp : p≤s) (hmin : ∀ t∈fs, p≤t → s≤t) :
    step p fs = fs.filter (fun t => t != s) := by
  induction fs with
  | nil => simp at hm
  | cons a as ih =>
    have hsort := List.pairwise_cons.mp hs
    by_cases ha : a=s
    · subst a
      have ht : ∀ t∈as, (t != s) = true := by
        intro t ht
        have hst := hsort.1 t ht
        simp; omega
      have hf : as.filter (fun t => t != s) = as := List.filter_eq_self.mpr ht
      simp [step,hp,hf]
    · have hsm : s∈as := by simpa [Ne.symm ha] using hm
      have hlt : a<s := hsort.1 s hsm
      have hpa : ¬p≤a := by intro h; have := hmin a (by simp) h; omega
      have hf := ih hsort.2 hsm (fun t ht hpt => hmin t (by simp [ht]) hpt)
      simp [step,hpa,ha,hf]

theorem freeReal_cons (m s : Nat) (occ : List Nat) :
    freeReal m (s::occ) = (freeReal m occ).filter (fun t => t != s) := by
  simp only [freeReal,List.filter_filter,List.contains_cons]
  congr 1
  funext t
  by_cases h : s=t
  · subst t; simp
  · have hne : t ≠ s := Ne.symm h
    have hb : (t == s) = false := by simpa using hne
    have hb' : (t != s) = true := bne_iff_ne.mpr hne
    simp [hb,hb']

theorem step_freeReal (m p : Nat) (occ : List Nat) :
    step p (freeReal m occ) = freeReal m (nextSlot occ p :: occ) := by
  let s := nextSlot occ p
  have hg : Greedy occ p s := nextSlot_spec occ p
  have hmin : ∀ t∈freeReal m occ, p≤t → s≤t := by
    intro t ht hpt
    have hb := mem_freeReal.mp ht
    by_cases hlt : t<s
    · rcases hg.2.2.2 t hpt hlt with h | h
      · omega
      · exact (hb.2.2 h).elim
    · omega
  change step p (freeReal m occ) = freeReal m (s::occ)
  rw [freeReal_cons]
  by_cases hs : s≤m
  · have hm := mem_freeReal.mpr ⟨hg.2.1,hs,hg.2.2.1⟩
    exact step_remove (freeReal_sorted m occ) hm hg.1 hmin
  · have hlt : ∀ t∈freeReal m occ, t<p := by
      intro t ht
      have htm := (mem_freeReal.mp ht).2.1
      by_cases hpt : p≤t
      · have := hmin t ht hpt; omega
      · omega
    rw [step_of_all_lt hlt]
    symm
    apply List.filter_eq_self.mpr
    intro t ht
    have := (mem_freeReal.mp ht).2.1
    simp; omega

theorem run_freeReal (m : Nat) (ps : List Nat) :
    run (realSpaces m) ps.reverse = freeReal m (outcomes ps) := by
  induction ps with
  | nil => rw [List.reverse_nil,run_nil,outcomes,freeReal]; symm; exact List.filter_eq_self.mpr (by simp)
  | cons p ps ih =>
    rw [List.reverse_cons,run_append,ih,run_cons,run_nil,step_freeReal]
    rfl

theorem ypf_bounded {u : Nat → Nat} {n : Nat} {ps : List Nat} (h : YPF u n ps) :
    ∀ p∈ps, 1≤p ∧ p≤u n := by
  intro p hp
  refine ⟨h.2.1 p hp,?_⟩
  have hn : 1≤n := by have := List.length_pos_of_mem hp; have := h.1; omega
  have hl := h.2.2 n hn (Nat.le_refl n)
  have he : low (u n) ps = ps.length := by
    have hlen := h.1
    have := List.countP_le_length (p:=fun x : Nat => decide (x≤u n)) (l:=ps)
    unfold low at *
    omega
  have hh := List.countP_eq_length.mp he p hp
  simpa using hh

/-- Latest-first mask and requests, using only the actual finite AFM parking rule. -/
def FiniteAFMRequired (m : Nat) : List Bool → List Nat → Prop
  | [],[] => True
  | b::bs,p::ps => (b=true → p∉run (realSpaces m) ps.reverse) ∧ FiniteAFMRequired m bs ps
  | _,_ => False

theorem finite_afm_iff {m : Nat} {mask : List Bool} {ps : List Nat}
    (hp : ∀ p∈ps, 1≤p ∧ p≤m) : FiniteAFMRequired m mask ps ↔ AFMRequired mask ps := by
  induction mask generalizing ps with
  | nil => cases ps <;> simp [FiniteAFMRequired,AFMRequired]
  | cons b bs ih =>
    cases ps with
    | nil => simp [FiniteAFMRequired,AFMRequired]
    | cons p ps =>
      have hb := hp p (by simp)
      have ht : ∀ x∈ps, 1≤x ∧ x≤m := fun x hx => hp x (by simp [hx])
      have hn : p∉run (realSpaces m) ps.reverse ↔ p=1 ∨ p∈outcomes ps := by
        rw [run_freeReal,mem_freeReal]
        by_cases h : p∈outcomes ps <;> simp [h] <;> omega
      simp only [FiniteAFMRequired,AFMRequired,hn,ih ht]

def FiniteAFMState (u : Nat → Nat) (n : Nat) (mask : List Bool) :=
  {ps : List Nat // YPF u n ps ∧ FiniteAFMRequired (u n) mask ps}

def finite_afm_iso (u : Nat → Nat) (n : Nat) (mask : List Bool) :
    Iso (AFMState u n mask) (FiniteAFMState u n mask) :=
  ⟨fun s => ⟨s.val,s.property.1,(finite_afm_iff (ypf_bounded s.property.1)).mpr s.property.2⟩,
   fun s => ⟨s.val,s.property.1,(finite_afm_iff (ypf_bounded s.property.1)).mp s.property.2⟩,
   by intro s; rfl,by intro s; rfl⟩

/-- Actual finite protocols: equality of constrained subsets, with reverse indexing on AFM. -/
noncomputable def literal_subset_bijection {u : Nat → Nat} (hu : Grows u) (n : Nat) (mask : List Bool) :
    Iso (FHMSState u n mask) (FiniteAFMState u n mask) :=
  (fhms_iso hu n mask).symm.trans ((classical_iso n (BlockF u) mask).trans ((afm_iso hu n mask).trans (finite_afm_iso u n mask)))

#print axioms literal_subset_bijection
end Parking67
