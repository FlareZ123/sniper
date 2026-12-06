import R32IndexedAgent49
namespace R32Agent49
set_option maxHeartbeats 1000000

-- A complete enumeration of the elements of the cyclic group C_(42*C).
def blockResidues (C : Nat) : List Int :=
  (List.range C).flatMap (fun t => (List.range 42).map (fun y => ((42*t+y : Nat) : Int)))

theorem blockResidues_range (C : Nat) : blockResidues C = (List.range (42*C)).map Int.ofNat := by
  induction C with
  | zero => rfl
  | succ C ih =>
    unfold blockResidues at ih ⊢
    rw [List.range_succ (n:=C),List.flatMap_append,List.flatMap_singleton,ih]
    change List.map Int.ofNat (List.range (42*C)) ++
      List.map (Int.ofNat ∘ fun y : Nat => 42*C+y) (List.range 42) = _
    rw [← List.map_map, ← List.map_append]
    congr 1
    rw [← List.range'_eq_map_range]
    rw [List.range_eq_range' (n := 42*C)]
    have he : 42*(C+1) = 42*C+42 := by omega
    rw [he,List.range_eq_range',← List.range'_append]
    simp

theorem blockResidues_nodup (C : Nat) : (blockResidues C).Nodup := by
  rw [blockResidues_range,List.nodup_iff_pairwise_ne,List.pairwise_map]
  apply List.Pairwise.imp _ (List.nodup_range (n:=42*C))
  intro x y h he
  exact h (Int.ofNat_inj.mp he)

def PerfectCyclic (a : Nat → Int) (xs : List Nat) (C : Nat) : Prop :=
  ((choices xs 32).map (fun s => isum a s % (42*(C:Int)))).Perm (blockResidues C)

theorem lsum_perm {α : Type} {xs ys : List α} (h : xs.Perm ys) (f : α → Int) :
    lsum xs f = lsum ys f := by
  induction h with
  | nil => rfl
  | @cons x l₁ l₂ _ ih => change f x + lsum l₁ f = f x + lsum l₂ f; rw [ih]
  | swap x y xs => change f y + (f x + lsum xs f) = f x + (f y + lsum xs f); omega
  | trans _ _ ih ih' => exact ih.trans ih'

theorem lsum_map {α β : Type} (xs : List α) (f : α → β) (g : β → Int) :
    lsum (xs.map f) g = lsum xs (fun x => g (f x)) := by simp [lsum,List.map_map,Function.comp_def]

theorem lsum_append {α : Type} (xs ys : List α) (f : α → Int) :
    lsum (xs++ys) f = lsum xs f + lsum ys f := by simp [lsum,List.map_append,List.sum_append]

theorem lsum_flatMap {α β : Type} (xs : List α) (f : α → List β) (g : β → Int) :
    lsum (xs.flatMap f) g = lsum xs (fun x => lsum (f x) g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [List.flatMap_cons,lsum_append,ih]; rfl

theorem sumN_const (n : Nat) (x : Int) : sumN n (fun _ => x) = (n:Int)*x := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN,ih,Int.natCast_succ,Int.add_mul]

theorem sumN_odd (d : Nat) : sumN (2*d+1) (fun t => (t:Int)) = (2*(d:Int)+1)*(d:Int) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    have h : 2*(d+1)+1 = (2*d+1)+1+1 := by omega
    rw [h]
    -- Keep the old prefix as a single sum.
    change sumN (2*d+1) (fun t => (t:Int)) + ((2*d+1:Nat):Int) + ((2*d+2:Nat):Int) = _
    rw [Int.natCast_succ]
    have he : sumN (2*d+1) (fun t => (t:Int)) + ((2*d+1:Nat):Int) + ((2*d+2:Nat):Int) =
        (2*((d:Int)+1)+1)*((d:Int)+1) := by
      rw [ih]
      simp only [Int.natCast_add,Int.natCast_mul,Int.mul_add,Int.add_mul]
      omega
    exact he

theorem block_conditional_sum (C y : Nat) (hy : y < 42) :
    lsum (blockResidues C) (fun z => if z%42=(y:Int) then z else 0) =
      sumN C (fun t => 42*(t:Int)+(y:Int)) := by
  unfold blockResidues
  rw [lsum_flatMap,lsum_range]
  apply sumN_congr
  intro t _
  rw [lsum_map,lsum_range]
  have he : sumN 42 (fun j => if ((42*t+j:Nat):Int)%42=(y:Int) then ((42*t+j:Nat):Int) else 0) =
      sumN 42 (fun j => if j=y then 42*(t:Int)+(y:Int) else 0) := by
    apply sumN_congr
    intro j hj
    have hjm : ((42*t+j:Nat):Int)%42=(j:Int) := by
      rw [Int.natCast_add,Int.natCast_mul]
      change (42*(t:Int)+(j:Int))%42=(j:Int)
      rw [Int.add_comm,Int.add_mul_emod_self_left,Int.emod_eq_of_lt] <;> omega
    rw [hjm]
    by_cases h : j=y
    · subst j; simp [Int.natCast_add,Int.natCast_mul]
    · have hne : (j:Int) ≠ (y:Int) := by omega
      simp [h,hne]
  rw [he,sumN_delta,if_pos hy]

theorem block_conditional_mod (C y : Nat) (hy : y < 42) (hodd : ∃ d, C=2*d+1) :
    lsum (blockResidues C) (fun z => if z%42=(y:Int) then z else 0) % (42*(C:Int)) =
      ((C:Int)*(y:Int)) % (42*(C:Int)) := by
  rw [block_conditional_sum C y hy,sumN_add,sumN_mul,sumN_const]
  obtain ⟨d,rfl⟩ := hodd
  rw [sumN_odd]
  have he : 42*((2*(d:Int)+1)*(d:Int)) + ((2*d+1:Nat):Int)*(y:Int) =
      ((2*d+1:Nat):Int)*(y:Int)+(42*((2*d+1:Nat):Int))*(d:Int) := by
    simp only [Int.natCast_add,Int.natCast_mul]
    ac_rfl
  rw [he,Int.add_mul_emod_self_left]

theorem isum_qsum_mod (a : Nat → Int) (q : Nat → Nat) (xs : List Nat)
    (hq : ∀ i ∈ xs, a i %42 = (q i:Int)) : isum a xs %42 = (qsum 42 q xs:Int) := by
  have h : lsum xs a %42 = lsum xs (fun i => (q i:Int)) %42 := by
    apply lsum_mod_congr
    intro i hi
    rw [hq i hi, ← hq i hi,Int.emod_emod]
  have he : ∀ (ls : List Nat), lsum ls (fun i => (q i:Int)) = ((ls.map q).sum:Int) := by
    intro ls
    induction ls with
    | nil => rfl
    | cons i xs ih =>
      change (q i:Int)+lsum xs (fun j => (q j:Int)) = ((q i+(xs.map q).sum:Nat):Int)
      rw [ih,Int.natCast_add]
  change lsum xs a %42 = _
  rw [h,he]
  change ((xs.map q).sum:Int) % ((42:Nat):Int) = (((xs.map q).sum % 42:Nat):Int)
  exact (Int.natCast_emod _ _).symm

-- Derive the conditional total from the perfect-sum permutation, rather than
-- assuming the incidence equations as additional hypotheses.
theorem perfect_conditional (a : Nat → Int) (q : Nat → Nat) (xs : List Nat) (C y : Nat)
    (hy : y < 42) (hodd : ∃ d, C=2*d+1)
    (hq : ∀ i ∈ xs, a i %42 = (q i:Int)) (hp : PerfectCyclic a xs C) :
    lsum (choices xs 32) (fun s => if qsum 42 q s=y then isum a s else 0) % (42*(C:Int)) =
        ((C:Int)*(y:Int)) % (42*(C:Int)) := by
  let M := 42*(C:Int)
  have hd : (42:Int) ∣ M := ⟨C,rfl⟩
  have he : lsum (choices xs 32) (fun s => if qsum 42 q s=y then isum a s else 0) % M =
      lsum (choices xs 32) (fun s => if (isum a s % M)%42=(y:Int) then isum a s % M else 0) % M := by
    apply lsum_mod_congr
    intro s hs
    have hsub := (choices_spec _ _ _ hs).1
    have h := isum_qsum_mod a q s (fun i hi => hq i (hsub.subset hi))
    rw [Int.emod_emod_of_dvd _ hd,h]
    by_cases hsy : qsum 42 q s=y
    · simp [hsy,Int.emod_emod]
    · have hne : (qsum 42 q s:Int) ≠ (y:Int) := by omega
      simp [hsy,hne]
  change _ % M = _ % M
  rw [he,← lsum_map (choices xs 32) (fun s => isum a s % M) (fun z => if z%42=(y:Int) then z else 0)]
  have hf := lsum_perm hp (fun z => if z%42=(y:Int) then z else 0)
  change lsum ((choices xs 32).map (fun s => isum a s % M)) _ = _ at hf
  rw [hf]
  exact block_conditional_mod C y hy hodd

-- A permutation to the full group gives injectivity on distinct index choices.
theorem nodup_map_inj_on {α β : Type} (xs : List α) (f : α → β)
    (h : (xs.map f).Nodup) {s t : α} (hs : s ∈ xs) (ht : t ∈ xs) (he : f s = f t) : s=t := by
  induction xs with
  | nil => simp at hs
  | cons x xs ih =>
    obtain ⟨hn,h'⟩ := List.nodup_cons.mp (show (f x :: xs.map f).Nodup from h)
    simp only [List.mem_cons] at hs ht
    rcases hs with rfl | hs <;> rcases ht with rfl | ht
    · rfl
    · exfalso; exact hn (List.mem_map.mpr ⟨t,ht,he.symm⟩)
    · exfalso; exact hn (List.mem_map.mpr ⟨s,hs,he⟩)
    · exact ih h' hs ht

theorem perfect_inj (a : Nat → Int) (xs : List Nat) (C : Nat) (hp : PerfectCyclic a xs C)
    {s t : List Nat} (hs : s ∈ choices xs 32) (ht : t ∈ choices xs 32)
    (he : isum a s % (42*(C:Int)) = isum a t % (42*(C:Int))) : s=t :=
  nodup_map_inj_on _ _ (hp.symm.nodup (blockResidues_nodup C)) hs ht he

#print axioms blockResidues_range
#print axioms perfect_conditional
#print axioms perfect_inj
end R32Agent49
