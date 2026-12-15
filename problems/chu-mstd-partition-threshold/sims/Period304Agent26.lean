import Std

namespace Period304
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def H : List Int := [0,2,3,4,7,11,12,14]
def params : List (Int × Int) := [
 (1494,-95),(906,-57),(1070,-57),(817,-57),(1433,-95),(213,57),
 (998,-64),(918,-64),(151,48),(167,48),(1624,-96),(1352,-96),
 (57,16),(377,-16),(186,64),(266,64),(267,128),(107,128),
 (172,128),(12,128),(109,144),(61,144),(2078,-128),(126,128),
 (1983,-128),(31,128),(2016,-144),(48,144),(2193,-144),(2145,-144),
 (18,128),(1970,-128),(1299,-80),(1123,-80),(228,16),(244,-16),
 (373,-16),(53,16)]

def point (k : Fin 304) : Int :=
  let p := params[k.val / 8]!
  p.1 + p.2 * H[k.val % 8]!

def res (k : Fin 304) : Nat := (point k % 304).toNat
def residues : List Nat := List.ofFn res

def ins (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins x ys

def sort : List Nat → List Nat
  | [] => []
  | x :: xs => ins x (sort xs)

theorem ins_perm (x : Nat) (xs : List Nat) : (ins x xs).Perm (x :: xs) := by
  induction xs with
  | nil => exact List.Perm.refl _
  | cons y ys ih =>
    unfold ins
    split
    · exact List.Perm.refl _
    · exact (ih.cons y).trans (List.Perm.swap x y ys)

theorem sort_perm (xs : List Nat) : (sort xs).Perm xs := by
  induction xs with
  | nil => exact List.Perm.nil
  | cons x xs ih => exact (ins_perm x (sort xs)).trans (ih.cons x)

theorem residue_certificate : sort residues = List.range 304 := by decide

theorem residue_perm : residues.Perm (List.range 304) := by
  have p := sort_perm residues
  rw [residue_certificate] at p
  exact p.symm

theorem res_surj (r : Nat) (hr : r < 304) : ∃ k : Fin 304, res k = r := by
  have h : r ∈ List.range 304 := List.mem_range.mpr hr
  have h' : r ∈ residues := residue_perm.mem_iff.mpr h
  exact List.mem_ofFn.mp h'

theorem res_inj (i j : Fin 304) (h : res i = res j) : i = j := by
  have hn : residues.Nodup := residue_perm.nodup_iff.mpr List.nodup_range
  have hi : i.val < residues.length := by change i.val < (List.ofFn res).length; rw [List.length_ofFn]; exact i.isLt
  have hj : j.val < residues.length := by change j.val < (List.ofFn res).length; rw [List.length_ofFn]; exact j.isLt
  unfold residues at hn hi hj
  apply Fin.ext
  apply (List.nodup_iff_eq_of_getElem_eq.mp hn) i.val j.val hi hj
  change (List.ofFn res)[i.val] = (List.ofFn res)[j.val]
  rw [List.getElem_ofFn, List.getElem_ofFn]
  exact h

theorem residue_lift (z : Int) : ∃ k : Fin 304, ∃ t : Int, point k + 304*t = z := by
  have h0 := Int.emod_nonneg z (by decide : (304 : Int) ≠ 0)
  have h1 := Int.emod_lt_of_pos z (by decide : (304 : Int) > 0)
  obtain ⟨k, hk⟩ := res_surj (z % 304).toNat (by omega)
  have hp := Int.emod_nonneg (point k) (by decide : (304 : Int) ≠ 0)
  have he : point k % 304 = z % 304 := by
    unfold res at hk
    omega
  refine ⟨k, (z-point k)/304, ?_⟩
  have ha := Int.emod_add_mul_ediv z 304
  have hb := Int.emod_add_mul_ediv (point k) 304
  omega

theorem residue_unique (i j : Fin 304) (s t : Int)
    (h : point i + 304*s = point j + 304*t) : i = j ∧ s = t := by
  have e : point i % 304 = point j % 304 := by omega
  have hij := res_inj i j (by simp [res,e])
  subst j
  exact ⟨rfl, by omega⟩

def raw (op : Int → Int → Int) (xs : List Int) : List Int :=
  xs.flatMap (fun x => xs.map (op x))

def distinct [DecidableEq α] : List α → List α
  | [] => []
  | x :: xs => if x ∈ xs then distinct xs else x :: distinct xs

theorem distinct_map {α β : Type} [DecidableEq α] [DecidableEq β]
    (f : α → β) (hf : ∀ a b, f a = f b → a = b) (xs : List α) :
    distinct (xs.map f) = (distinct xs).map f := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hm : f x ∈ xs.map f ↔ x ∈ xs := by
      constructor
      · intro hh
        obtain ⟨y,hy,he⟩ := List.mem_map.mp hh
        have e := hf y x he
        simpa [e] using hy
      · intro hh
        exact List.mem_map.mpr ⟨x,hh,rfl⟩
    by_cases h : x ∈ xs <;> simp [distinct,hm,ih,h]

def sumCount (xs : List Int) := (distinct (raw (·+·) xs)).length
def diffCount (xs : List Int) := (distinct (raw (·-·) xs)).length

theorem H_counts : sumCount H = 26 ∧ diffCount H = 25 := by decide

theorem raw_affine_sum (a d : Int) (xs : List Int) :
    raw (·+·) (xs.map (fun x => a+d*x)) =
      (raw (·+·) xs).map (fun x => 2*a+d*x) := by
  unfold raw
  simp only [List.flatMap_map, List.map_flatMap, List.map_map, Function.comp_def]
  congr 1
  funext x
  congr 1
  funext y
  rw [Int.mul_add]
  omega

theorem raw_affine_diff (a d : Int) (xs : List Int) :
    raw (·-·) (xs.map (fun x => a+d*x)) =
      (raw (·-·) xs).map (fun x => d*x) := by
  unfold raw
  simp only [List.flatMap_map, List.map_flatMap, List.map_map, Function.comp_def]
  congr 1
  funext x
  congr 1
  funext y
  rw [Int.mul_sub]
  omega

theorem affine_counts (a d : Int) (hd : d ≠ 0) :
    sumCount (H.map (fun x => a+d*x)) = 26 ∧
    diffCount (H.map (fun x => a+d*x)) = 25 := by
  constructor
  · unfold sumCount
    rw [raw_affine_sum, distinct_map]
    · simpa [sumCount] using H_counts.1
    · intro x y he
      apply Int.eq_of_mul_eq_mul_left hd
      omega
  · unfold diffCount
    rw [raw_affine_diff, distinct_map]
    · simpa [diffCount] using H_counts.2
    · exact fun x y he => Int.eq_of_mul_eq_mul_left hd he

#print axioms residue_certificate
#print axioms residue_lift
#print axioms residue_unique
#print axioms H_counts
#print axioms affine_counts
end Period304
