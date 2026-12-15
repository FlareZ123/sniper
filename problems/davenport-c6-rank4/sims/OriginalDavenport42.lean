import Std

namespace DavenportExact42

/-- The literal original group; positions and repeated values are retained by List. -/
abbrev Vec (n : Nat) := Fin 4 → Fin n

def coordSum {n : Nat} (xs : List (Vec n)) (k : Fin 4) : Nat :=
  (xs.map (fun x => (x k).val)).sum

def zeroSum {n : Nat} (xs : List (Vec n)) : Prop :=
  ∀ k : Fin 4, coordSum xs k % n = 0

def hasZero {n : Nat} (xs : List (Vec n)) : Prop :=
  ∃ ys : List (Vec n), ys.Sublist xs ∧ ys ≠ [] ∧ zeroSum ys

def zeroSumFree {n : Nat} (xs : List (Vec n)) : Prop := ¬ hasZero xs

def atom {n : Nat} (xs : List (Vec n)) : Prop :=
  xs ≠ [] ∧ zeroSum xs ∧ ∀ ys, ys.Sublist xs → ys ≠ [] → zeroSum ys → ys = xs

-- A complement is a genuine sublist of the original positions, not a set of values.
theorem sublist_complement {α : Type} {xs ys : List α} (h : ys.Sublist xs) :
    ∃ zs : List α, zs.Sublist xs ∧
      (∀ f : α → Nat, (xs.map f).sum = (ys.map f).sum + (zs.map f).sum) ∧
      xs.length = ys.length + zs.length := by
  induction h with
  | slnil => exact ⟨[],List.Sublist.slnil,by simp,by simp⟩
  | cons a h ih =>
    obtain ⟨zs,hz,hf,hl⟩ := ih
    refine ⟨a::zs, hz.cons_cons a, ?_, ?_⟩
    · intro f; simp only [List.map_cons,List.sum_cons]; rw [hf f]; omega
    · simp only [List.length_cons]; omega
  | cons_cons a h ih =>
    obtain ⟨zs,hz,hf,hl⟩ := ih
    refine ⟨zs,hz.cons a, ?_, ?_⟩
    · intro f; simp only [List.map_cons,List.sum_cons]; rw [hf f]; omega
    · simp only [List.length_cons]; omega

-- Exact lower bound: nine copies of each basis element, not a set of four points.
def basis (j : Fin 4) : Vec 10 := fun k => if k=j then 1 else 0

def lowerWitness : List (Vec 10) :=
  (List.replicate 9 (basis 0)) ++ (List.replicate 9 (basis 1)) ++
  (List.replicate 9 (basis 2)) ++ (List.replicate 9 (basis 3))

theorem lower_length : lowerWitness.length = 36 := by decide

theorem witness_coord (k : Fin 4) : coordSum lowerWitness k = 9 := by
  have hk : k.val = 0 ∨ k.val = 1 ∨ k.val = 2 ∨ k.val = 3 := by omega
  rcases hk with h|h|h|h
  · have : k = 0 := Fin.ext h; subst k; decide
  · have : k = 1 := Fin.ext h; subst k; decide
  · have : k = 2 := Fin.ext h; subst k; decide
  · have : k = 3 := Fin.ext h; subst k; decide

theorem witness_basis (v : Vec 10) (hv : v ∈ lowerWitness) :
    (v 0).val + (v 1).val + (v 2).val + (v 3).val = 1 := by
  simp only [lowerWitness,List.mem_append,List.mem_replicate] at hv
  rcases hv with (((h|h)|h)|h)
  all_goals obtain ⟨_,heq⟩ := h; subst v; decide

-- Each witness sublist has total coordinate mass exactly its length.
theorem mass_length (xs : List (Vec 10))
    (h : ∀ v ∈ xs, (v 0).val + (v 1).val + (v 2).val + (v 3).val = 1) :
    coordSum xs 0 + coordSum xs 1 + coordSum xs 2 + coordSum xs 3 = xs.length := by
  induction xs with
  | nil => rfl
  | cons v xs ih =>
    have hv := h v List.mem_cons_self
    have hx : ∀ w ∈ xs, (w 0).val+(w 1).val+(w 2).val+(w 3).val=1 :=
      fun w hw => h w (List.mem_cons_of_mem _ hw)
    have hi := ih hx
    simp only [coordSum,List.map_cons,List.sum_cons,List.length_cons] at hi ⊢
    omega

theorem lower_zeroSumFree : zeroSumFree lowerWitness := by
  intro h
  obtain ⟨ys,hy,hn,hz⟩ := h
  obtain ⟨zs,hzsub,hs,hl⟩ := sublist_complement hy
  have hc : ∀ k : Fin 4, coordSum ys k = 0 := by
    intro k
    have he := hs (fun v => (v k).val)
    change coordSum lowerWitness k = coordSum ys k + coordSum zs k at he
    rw [witness_coord k] at he
    have hk := hz k
    omega
  have hm := mass_length ys (fun v hv => witness_basis v (hy.subset hv))
  rw [hc 0,hc 1,hc 2,hc 3] at hm
  exact hn (List.length_eq_zero_iff.mp (by omega))

-- Adjoin minus the original total, explicitly in the group C10^4.
def negTotal (xs : List (Vec 10)) : Vec 10 := fun k =>
  ⟨(10 - coordSum xs k % 10) % 10, by omega⟩

theorem negTotal_zero (xs : List (Vec 10)) : zeroSum (negTotal xs :: xs) := by
  intro k
  simp only [coordSum,List.map_cons,List.sum_cons,negTotal]
  omega

theorem atom_of_zsf (xs : List (Vec 10)) (h : zeroSumFree xs) :
    atom (negTotal xs :: xs) := by
  refine ⟨by simp,negTotal_zero xs,?_⟩
  intro ys hy hn hz
  cases hy with
  | cons a hs => exact False.elim (h ⟨ys,hs,hn,hz⟩)
  | cons_cons a hs =>
    rename_i ts
    obtain ⟨zs,hzs,he,hl⟩ := sublist_complement hs
    have hzero : zeroSum zs := by
      intro k
      have he' := he (fun v => (v k).val)
      change coordSum xs k = coordSum ts k + coordSum zs k at he'
      have hfull := negTotal_zero xs k
      have hpart := hz k
      simp only [coordSum,List.map_cons,List.sum_cons] at hfull hpart
      change ((negTotal xs k).val + coordSum xs k) % 10 = 0 at hfull
      change ((negTotal xs k).val + coordSum ts k) % 10 = 0 at hpart
      omega
    have hempty : zs = [] := by
      by_cases hnz : zs = []
      · exact hnz
      · exact False.elim (h ⟨zs,hzs,hnz,hzero⟩)
    have hlen : ts.length = xs.length := by simp [hempty] at hl; omega
    have heq : ts = xs := hs.eq_of_length hlen
    simp [heq]

-- Conversely delete one actual head position of an atom.
theorem zsf_tail_of_atom (a : Vec 10) (xs : List (Vec 10))
    (h : atom (a::xs)) : zeroSumFree xs := by
  intro hz
  obtain ⟨ys,hy,hn,hz⟩ := hz
  have he := h.2.2 ys (hy.cons a) hn hz
  have hlen := hy.length_le
  rw [he,List.length_cons] at hlen
  omega

/-- The literal upper statement and the equivalent exclusion of length-38 atoms. -/
def upper37 : Prop := ∀ xs : List (Vec 10), xs.length = 37 → hasZero xs

def noAtom38 : Prop := ∀ xs : List (Vec 10), xs.length = 38 → ¬ atom xs

theorem upper_iff_atoms : upper37 ↔ noAtom38 := by
  constructor
  · intro hup xs hl ha
    cases xs with
    | nil => simp at hl
    | cons a xs =>
      have hh := zsf_tail_of_atom a xs ha
      have h37 : xs.length = 37 := by simp at hl; omega
      exact hh (hup xs h37)
  · intro han xs hl
    by_cases hz : hasZero xs
    · exact hz
    · exact False.elim (han (negTotal xs :: xs) (by simp [hl]) (atom_of_zsf xs hz))

/-- An exact value assertion consists of upper37 and a length-36 indexed witness. -/
def exact37 : Prop := upper37 ∧ ∃ xs : List (Vec 10), xs.length = 36 ∧ zeroSumFree xs

theorem exact_iff_atoms : exact37 ↔ noAtom38 := by
  constructor
  · intro h; exact upper_iff_atoms.mp h.1
  · intro h; exact ⟨upper_iff_atoms.mpr h,lowerWitness,lower_length,lower_zeroSumFree⟩

-- CRT maps are on each actual coordinate; no integer-representative ambiguity.
abbrev CRTVec := Vec 2 × Vec 5

def toCRT (v : Vec 10) : CRTVec :=
  (fun k => ⟨(v k).val % 2,by omega⟩,fun k => ⟨(v k).val % 5,by omega⟩)

def fromCRT (v : CRTVec) : Vec 10 := fun k =>
  ⟨(5*(v.1 k).val + 6*(v.2 k).val) % 10, by omega⟩

theorem crt_left (v : Vec 10) : fromCRT (toCRT v) = v := by
  funext k
  apply Fin.ext
  simp only [fromCRT,toCRT]
  have hv := (v k).isLt
  omega

theorem crt_right (v : CRTVec) : toCRT (fromCRT v) = v := by
  rcases v with ⟨a,b⟩
  apply Prod.ext
  · funext k; apply Fin.ext; simp only [fromCRT,toCRT]; omega
  · funext k; apply Fin.ext; simp only [fromCRT,toCRT]; omega

theorem sum_mod_map {α : Type} (f : α → Nat) (m : Nat) (xs : List α) :
    ((xs.map (fun x => f x % m)).sum) % m = ((xs.map f).sum) % m := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [Nat.add_mod,ih]
    simp only [Nat.mod_mod]
    exact (Nat.add_mod (f a) _ m).symm

def zeroSumCRT (xs : List CRTVec) : Prop :=
  zeroSum (xs.map Prod.fst) ∧ zeroSum (xs.map Prod.snd)

theorem zerosum_crt (xs : List (Vec 10)) : zeroSum xs ↔ zeroSumCRT (xs.map toCRT) := by
  unfold zeroSumCRT zeroSum
  constructor
  · intro hz
    constructor <;> intro k
    · simp only [coordSum,List.map_map,Function.comp_def,toCRT]
      rw [sum_mod_map]
      have h := hz k
      unfold coordSum at h
      omega
    · simp only [coordSum,List.map_map,Function.comp_def,toCRT]
      rw [sum_mod_map]
      have h := hz k
      unfold coordSum at h
      omega
  · intro h k
    rcases h with ⟨h2,h5⟩
    specialize h2 k; specialize h5 k
    simp only [coordSum,List.map_map,Function.comp_def,toCRT] at h2 h5
    rw [sum_mod_map] at h2 h5
    unfold coordSum
    omega

#print axioms lower_zeroSumFree
#print axioms atom_of_zsf
#print axioms zsf_tail_of_atom
#print axioms exact_iff_atoms
#print axioms crt_left
#print axioms crt_right
#print axioms zerosum_crt


def atomCRT (xs : List CRTVec) : Prop :=
  xs ≠ [] ∧ zeroSumCRT xs ∧ ∀ ys, ys.Sublist xs → ys ≠ [] → zeroSumCRT ys → ys = xs

theorem map_crt_left (xs : List (Vec 10)) : (xs.map toCRT).map fromCRT = xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons,crt_left,ih]

theorem map_crt_right (xs : List CRTVec) : (xs.map fromCRT).map toCRT = xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons,crt_right,ih]

theorem atom_crt (xs : List (Vec 10)) : atom xs ↔ atomCRT (xs.map toCRT) := by
  constructor
  · intro ⟨hne,hzero,hmin⟩
    refine ⟨?_,(zerosum_crt xs).mp hzero,?_⟩
    · intro he; apply hne
      have hm := congrArg (List.map fromCRT) he
      simpa only [map_crt_left,List.map_nil] using hm
    · intro ys hy hn hz
      have hys := hy.map fromCRT
      rw [map_crt_left] at hys
      have hne' : ys.map fromCRT ≠ [] := by
        intro he; apply hn
        have hm := congrArg (List.map toCRT) he
        simpa only [map_crt_right,List.map_nil] using hm
      have hz' : zeroSum (ys.map fromCRT) := by
        apply (zerosum_crt _).mpr
        simpa only [map_crt_right] using hz
      have he := hmin _ hys hne' hz'
      have hm := congrArg (List.map toCRT) he
      simpa only [map_crt_right] using hm
  · intro ⟨hne,hzero,hmin⟩
    refine ⟨?_,(zerosum_crt xs).mpr hzero,?_⟩
    · intro he; apply hne; simp [he]
    · intro ys hy hn hz
      have hne' : ys.map toCRT ≠ [] := by
        intro he; apply hn
        have hm := congrArg (List.map fromCRT) he
        simpa only [map_crt_left,List.map_nil] using hm
      have he := hmin _ (hy.map toCRT) hne' ((zerosum_crt ys).mp hz)
      have hm := congrArg (List.map fromCRT) he
      simpa only [map_crt_left] using hm

def noAtom38CRT : Prop := ∀ xs : List CRTVec, xs.length = 38 → ¬ atomCRT xs

theorem exact_iff_atomsCRT : exact37 ↔ noAtom38CRT := by
  rw [exact_iff_atoms]
  constructor
  · intro h xs hl ha
    apply h (xs.map fromCRT) (by simp [hl])
    apply (atom_crt _).mpr
    simpa only [map_crt_right] using ha
  · intro h xs hl ha
    exact h (xs.map toCRT) (by simp [hl]) ((atom_crt xs).mp ha)

#print axioms atom_crt
#print axioms exact_iff_atomsCRT

-- Monotonicity is justified by actual position-preserving prefix sublists.
def forcesZero (n : Nat) : Prop := ∀ xs : List (Vec 10), xs.length = n → hasZero xs

theorem lower_all (n : Nat) (hn : n < 37) : ¬ forcesZero n := by
  intro h
  have hw : (lowerWitness.take n).length = n := by
    rw [List.length_take,lower_length,Nat.min_eq_left (by omega)]
  obtain ⟨ys,hy,hne,hz⟩ := h _ hw
  exact lower_zeroSumFree ⟨ys,hy.trans (List.take_sublist n lowerWitness),hne,hz⟩

theorem upper_all (h : upper37) (n : Nat) (hn : 37 ≤ n) : forcesZero n := by
  intro xs hlen
  have hp : (xs.take 37).length = 37 := by
    rw [List.length_take,hlen,Nat.min_eq_left hn]
  obtain ⟨ys,hy,hne,hz⟩ := h _ hp
  exact ⟨ys,hy.trans (List.take_sublist 37 xs),hne,hz⟩

-- Least forcing length, with no assumption that input elements are distinct.
theorem literal_Davenport_37 : exact37 ↔ (∀ n, forcesZero n ↔ 37 ≤ n) := by
  constructor
  · intro h n
    constructor
    · intro hf
      by_cases hn : 37 ≤ n
      · exact hn
      · exact False.elim (lower_all n (by omega) hf)
    · exact upper_all h.1 n
  · intro h
    exact ⟨(h 37).mpr (by decide),lowerWitness,lower_length,lower_zeroSumFree⟩

theorem literal_Davenport_iff_atomsCRT : (∀ n, forcesZero n ↔ 37 ≤ n) ↔ noAtom38CRT :=
  literal_Davenport_37.symm.trans exact_iff_atomsCRT

#print axioms literal_Davenport_37
#print axioms literal_Davenport_iff_atomsCRT

end DavenportExact42
