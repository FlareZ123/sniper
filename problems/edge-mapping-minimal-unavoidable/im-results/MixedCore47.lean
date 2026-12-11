import Std

/- Mixed-size densest cores, fresh-pair block order, and a single-cycle
   avoiding map on an arbitrary finite enumerated edge type. -/
namespace MixedCore47

section Density

-- p/q > 1 is the common density, with no equal-size assumption.
theorem mixedOverlap (p q e1 v1 e2 v2 ei vi : Int)
    (h1 : q * (e1 - 1) = p * (v1 - 2))
    (h2 : q * (e2 - 1) = p * (v2 - 2))
    (hi : q * (ei - 1) < p * (vi - 2)) :
    q * (e1 + e2 - ei - 1) > p * (v1 + v2 - vi - 2) := by
  grind

def es : List (Int × Int) → Int
  | [] => 0
  | (e,_) :: cs => e - 1 + es cs

def vs : List (Int × Int) → Int
  | [] => 0
  | (_,v) :: cs => v - 2 + vs cs

theorem commonDensitySum (p q : Int) (cs : List (Int × Int))
    (h : ∀ c ∈ cs, q * (c.1 - 1) = p * (c.2 - 2)) :
    q * es cs = p * vs cs := by
  induction cs with
  | nil => simp [es, vs]
  | cons c cs ih =>
    obtain ⟨e,v⟩ := c
    have hc := h (e,v) (by simp)
    have ht := ih (fun d hd => h d (by simp [hd]))
    simp [es, vs]
    grind

theorem mixedCycle (p q eU vU : Int) (cs : List (Int × Int))
    (hp : 0 < p) (_hpq : q < p)
    (h : ∀ c ∈ cs, q * (c.1 - 1) = p * (c.2 - 2))
    (he : eU = es cs) (hv : vU ≤ vs cs + 1) :
    q * (eU - 1) - p * (vU - 2) ≥ p - q := by
  have hs := commonDensitySum p q cs h
  have hm := Int.mul_le_mul_of_nonneg_left hv (by omega : 0 ≤ p)
  grind

end Density

section Order
variable {α : Type} [BEq α] [LawfulBEq α]

def Adj (xs : List α) (a b : α) : Prop :=
  ∃ pre post : List α, xs = pre ++ a :: b :: post

-- Read the forest attachment order backwards: the head has two fresh
-- edges outside every earlier copy (the tail).
def FreshOrder : List (List α) → Prop
  | [] => True
  | c :: cs => (∃ a b, a ∈ c ∧ b ∈ c ∧ a ≠ b ∧
      a ∉ cs.flatten ∧ b ∉ cs.flatten) ∧ FreshOrder cs

omit [BEq α] [LawfulBEq α] in
theorem freshBlocks (cs : List (List α)) (h : FreshOrder cs) :
    ∃ xs : List α, xs.Nodup ∧ (∀ a ∈ xs, a ∈ cs.flatten) ∧
      ∀ c ∈ cs, ∃ a b, a ∈ c ∧ b ∈ c ∧ Adj xs a b := by
  induction cs with
  | nil => exact ⟨[], by simp, by simp, by simp⟩
  | cons c cs ih =>
    rcases h with ⟨⟨a,b,ha,hb,hab,han,hbn⟩,ht⟩
    obtain ⟨xs,hn,hs,hc⟩ := ih ht
    have ha' : a ∉ xs := fun hx => han (hs a hx)
    have hb' : b ∉ xs := fun hx => hbn (hs b hx)
    refine ⟨a :: b :: xs, ?_, ?_, ?_⟩
    · simp [List.nodup_cons, hab, ha', hb', hn]
    · intro d hd
      simp only [List.mem_cons] at hd
      simp only [List.flatten_cons, List.mem_append]
      rcases hd with rfl | rfl | hd
      · exact Or.inl ha
      · exact Or.inl hb
      · exact Or.inr (hs d hd)
    · intro d hd
      rcases List.mem_cons.mp hd with rfl | hd
      · exact ⟨a,b,ha,hb,[],xs,rfl⟩
      · obtain ⟨x,y,hx,hy,pre,post,hp⟩ := hc d hd
        exact ⟨x,y,hx,hy,a::b::pre,post,by simp [hp]⟩

def extendOrder (xs all : List α) : List α :=
  xs ++ all.filter (fun a => !(xs.contains a))

theorem extend_nodup (xs all : List α) (hx : xs.Nodup) (ha : all.Nodup) :
    (extendOrder xs all).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨hx, ?_, ?_⟩
  · exact List.Pairwise.filter _ ha
  · intro a hax b hb hab
    subst b
    have h := (List.mem_filter.mp hb).2
    simp [hax] at h

theorem extend_covers (xs all : List α) (h : ∀ a : α, a ∈ all) :
    ∀ a : α, a ∈ extendOrder xs all := by
  intro a
  by_cases hx : a ∈ xs
  · exact List.mem_append.mpr (Or.inl hx)
  · apply List.mem_append.mpr
    right
    apply List.mem_filter.mpr
    exact ⟨h a, by simp [hx]⟩

theorem adj_extend {xs all : List α} {a b : α} (h : Adj xs a b) :
    Adj (extendOrder xs all) a b := by
  rcases h with ⟨pre,post,rfl⟩
  refine ⟨pre, post ++ all.filter (fun x => !((pre ++ a :: b :: post).contains x)), ?_⟩
  simp [extendOrder, List.append_assoc]

-- Coordinates for a complete enumeration, with forward and backward
-- wrapped successors. This is a single cyclic permutation, not a
-- relaxed relation or merely a possibly noninjective function.
def succIndex (n : Nat) (i : Fin n) : Fin n :=
  if h : i.val + 1 < n then ⟨i.val + 1,h⟩ else ⟨0, by omega⟩

def predIndex (n : Nat) (i : Fin n) : Fin n :=
  if h : i.val = 0 then ⟨n-1, by omega⟩ else ⟨i.val-1, by omega⟩

set_option linter.unusedSimpArgs false in
theorem succ_pred (n : Nat) (i : Fin n) : succIndex n (predIndex n i) = i := by
  unfold succIndex predIndex
  split <;> rename_i h <;> simp only [Fin.val_mk] <;> split <;> apply Fin.ext <;> simp_all <;> omega

set_option linter.unusedSimpArgs false in
theorem pred_succ (n : Nat) (i : Fin n) : predIndex n (succIndex n i) = i := by
  unfold predIndex succIndex
  split <;> rename_i h <;> simp only [Fin.val_mk] <;> split <;> apply Fin.ext <;> simp_all <;> omega

theorem succ_ne (n : Nat) (hn : 2 ≤ n) (i : Fin n) : succIndex n i ≠ i := by
  intro h
  have hh := congrArg Fin.val h
  unfold succIndex at hh
  split at hh <;> simp_all <;> omega

theorem succIndex_mod (n : Nat) (i : Fin n) :
    (succIndex n i).val = (i.val + 1) % n := by
  unfold succIndex
  split
  · rename_i h
    exact (Nat.mod_eq_of_lt h).symm
  · have hh : i.val + 1 = n := by omega
    simp [hh]

def steps (n : Nat) (k : Nat) (i : Fin n) : Fin n :=
  match k with
  | 0 => i
  | k+1 => succIndex n (steps n k i)

theorem steps_val (n k : Nat) (i : Fin n) :
    (steps n k i).val = (i.val+k) % n := by
  induction k with
  | zero => simp [steps, Nat.mod_eq_of_lt i.isLt]
  | succ k ih =>
    simp only [steps, succIndex_mod, ih, Nat.mod_add_mod, Nat.add_assoc]

theorem one_orbit (n : Nat) (i j : Fin n) : ∃ k < n, steps n k i = j := by
  by_cases h : i.val ≤ j.val
  · refine ⟨j.val-i.val, by omega, Fin.ext ?_⟩
    rw [steps_val]
    have he : i.val + (j.val-i.val) = j.val := by omega
    simp [he, Nat.mod_eq_of_lt j.isLt]
  · refine ⟨n-i.val+j.val, by omega, Fin.ext ?_⟩
    rw [steps_val]
    have he : i.val + (n-i.val+j.val) = n+j.val := by omega
    simp [he, Nat.add_mod_left, Nat.mod_eq_of_lt j.isLt]

def position (xs : List α) (h : ∀ a : α, a ∈ xs) (a : α) : Fin xs.length :=
  ⟨xs.idxOf a, List.idxOf_lt_length_iff.mpr (h a)⟩

theorem get_position (xs : List α) (h : ∀ a : α, a ∈ xs) (a : α) :
    xs[position xs h a] = a := List.getElem_idxOf _

theorem position_get (xs : List α) (h : ∀ a : α, a ∈ xs) (hn : xs.Nodup)
    (i : Fin xs.length) : position xs h (xs.get i) = i := by
  apply Fin.ext
  exact (List.Nodup.getElem_inj hn).mp (get_position xs h xs[i])

def cycleMap (xs : List α) (h : ∀ a : α, a ∈ xs) (a : α) : α :=
  xs[succIndex xs.length (position xs h a)]

def cycleInv (xs : List α) (h : ∀ a : α, a ∈ xs) (a : α) : α :=
  xs[predIndex xs.length (position xs h a)]

theorem cycle_left_inverse (xs : List α) (h : ∀ a : α, a ∈ xs) (hn : xs.Nodup)
    (a : α) : cycleInv xs h (cycleMap xs h a) = a := by
  change xs.get (predIndex xs.length (position xs h (xs.get (succIndex xs.length (position xs h a))))) = a
  rw [position_get xs h hn, pred_succ]
  exact get_position xs h a

theorem cycle_right_inverse (xs : List α) (h : ∀ a : α, a ∈ xs) (hn : xs.Nodup)
    (a : α) : cycleMap xs h (cycleInv xs h a) = a := by
  change xs.get (succIndex xs.length (position xs h (xs.get (predIndex xs.length (position xs h a))))) = a
  rw [position_get xs h hn, succ_pred]
  exact get_position xs h a

theorem cycle_fpf (xs : List α) (h : ∀ a : α, a ∈ xs) (hn : xs.Nodup)
    (hl : 2 ≤ xs.length) (a : α) : cycleMap xs h a ≠ a := by
  intro he
  have hh : xs[succIndex xs.length (position xs h a)] = xs[position xs h a] := by
    rw [get_position]; exact he
  exact succ_ne xs.length hl (position xs h a) (Fin.ext ((List.Nodup.getElem_inj hn).mp hh))

theorem cycle_hits_adj (xs : List α) (h : ∀ a : α, a ∈ xs) (hn : xs.Nodup)
    {a b : α} (ha : Adj xs a b) : cycleMap xs h a = b := by
  rcases ha with ⟨pre,post,hx⟩
  subst xs
  let ys := pre ++ a :: b :: post
  have hlen : pre.length + 1 < ys.length := by simp [ys]
  let i : Fin ys.length := ⟨pre.length, by omega⟩
  let j : Fin ys.length := ⟨pre.length+1, hlen⟩
  have hi : ys[i] = a := by
    change (pre ++ a :: b :: post)[pre.length] = a
    rw [List.getElem_append_right (by omega)]
    simp
  have hj : ys[j] = b := by
    change (pre ++ a :: b :: post)[pre.length+1] = b
    rw [List.getElem_append_right (by omega)]
    have he : pre.length + 1 - pre.length = 1 := by omega
    simp [he]
  have hp : position ys h a = i := by
    change ys.get i = a at hi
    rw [← hi, position_get ys h hn]
  have hnext : succIndex ys.length i = j := by
    unfold succIndex
    simp [i,j,hlen]
  change ys.get (succIndex ys.length (position ys h a)) = b
  rw [hp,hnext]
  exact hj

-- Main finite construction. The universe is represented by a complete
-- duplicate-free list. The conclusion supplies a full cyclic ordering,
-- not merely a hitting assignment, and checks all copies simultaneously.
theorem forestSingleCycle (all : List α) (ha : all.Nodup)
    (hc : ∀ a : α, a ∈ all) (hl : 2 ≤ all.length)
    (cs : List (List α)) (hf : FreshOrder cs) :
    ∃ xs : List α, ∃ h : ∀ a : α, a ∈ xs,
      xs.Nodup ∧ (∀ a, cycleMap xs h a ≠ a) ∧
      (∀ a, cycleInv xs h (cycleMap xs h a) = a) ∧
      (∀ a, cycleMap xs h (cycleInv xs h a) = a) ∧
      ∀ c ∈ cs, ∃ a ∈ c, cycleMap xs h a ∈ c := by
  obtain ⟨bs,hn,_,hh⟩ := freshBlocks cs hf
  let xs := extendOrder bs all
  have hx : xs.Nodup := extend_nodup bs all hn ha
  have h : ∀ a : α, a ∈ xs := extend_covers bs all hc
  have hlen : 2 ≤ xs.length := by
    have hsub : all ⊆ xs := fun a _ => h a
    have hle := List.Nodup.length_le_of_subset ha hsub
    omega
  refine ⟨xs,h,hx,cycle_fpf xs h hx hlen, cycle_left_inverse xs h hx, cycle_right_inverse xs h hx, ?_⟩
  intro c hc'
  obtain ⟨a,b,ha',hb',hab⟩ := hh c hc'
  exact ⟨a,ha',by rw [cycle_hits_adj xs h hx (adj_extend (all:=all) hab)]; exact hb'⟩

theorem forestAllTargets (all : List α) (ha : all.Nodup)
    (hc : ∀ a : α, a ∈ all) (hl : 2 ≤ all.length)
    (cs : List (List α)) (hf : FreshOrder cs)
    (targets : List (List α))
    (hcore : ∀ t ∈ targets, ∃ c ∈ cs, c ⊆ t) :
    ∃ xs : List α, ∃ h : ∀ a : α, a ∈ xs,
      xs.Nodup ∧ (∀ a, cycleMap xs h a ≠ a) ∧
      (∀ a, cycleInv xs h (cycleMap xs h a) = a) ∧
      (∀ a, cycleMap xs h (cycleInv xs h a) = a) ∧
      ∀ t ∈ targets, ∃ a ∈ t, cycleMap xs h a ∈ t := by
  obtain ⟨xs,h,hn,hfp,hlf,hrf,hh⟩ := forestSingleCycle all ha hc hl cs hf
  refine ⟨xs,h,hn,hfp,hlf,hrf,?_⟩
  intro t ht
  obtain ⟨c,hc',hsub⟩ := hcore t ht
  obtain ⟨a,ha',hf'⟩ := hh c hc'
  exact ⟨a,hsub ha',hsub hf'⟩

end Order

#print axioms mixedOverlap
#print axioms commonDensitySum
#print axioms mixedCycle
#print axioms freshBlocks
#print axioms extend_nodup
#print axioms succ_pred
#print axioms pred_succ
#print axioms cycle_fpf
#print axioms cycle_hits_adj
#print axioms forestSingleCycle
#print axioms one_orbit
#print axioms forestAllTargets
end MixedCore47
