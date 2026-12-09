import RationalPacking39Agent58
open R32Agent49 Packed39Agent58 RationalPacking39Agent58
namespace Transport39Agent58
set_option maxHeartbeats 1000000
set_option maxRecDepth 100000

def idx : List Nat := List.range 78
def q (i : Nat) : Nat := RationalPacking39Agent58.labels.getD i 0

theorem idx_labels : idx.map q = RationalPacking39Agent58.labels := by decide +kernel
theorem q_range_check : idx.all (fun i => q i < 44) = true := by decide +kernel
theorem q_range (i : Nat) (hi : i ∈ idx) : q i < 44 := by
  exact of_decide_eq_true (List.all_eq_true.mp q_range_check i hi)

def D (y i : Nat) : Int := Int.ofNat ((column i).getD y 0)

theorem actualColumn (y j : Nat) (hy:y<44) (hj:j∈idx) :
    (incCount 44 q idx 39 y j : Int) = D y (q j) := by
  rw [incCount_succ 44 q idx 38 y j (by decide) hy (by exact List.nodup_range) hj]
  unfold D column
  rw [packedColumn_correct _ _ _ _ _ (by decide) hy (by decide)]
  congr 1
  have h := (List.perm_cons_erase hj).map q
  rw [idx_labels,List.map_cons] at h
  have hm : q j ∈ RationalPacking39Agent58.labels := by
    rw [← idx_labels]; exact List.mem_map.mpr ⟨j,hj,rfl⟩
  have he := List.perm_cons_erase hm
  have hp := List.Perm.cons_inv (h.symm.trans he)
  exact countCoeff_perm _ (by decide) hp _ _ (shift_lt _ _ _ (by decide))

theorem conditional_incidence (a : Nat → Int) (y : Nat) (hy:y<44) :
    lsum (choices idx 39) (fun s => if qsum 44 q s = y then isum a s else 0) =
      sumN 44 (fun i => D y i * fibreSum idx q a i) := by
  rw [weighted_incidence 44 q a idx 39 y (by exact List.nodup_range)]
  calc
    _ = lsum idx (fun j => D y (q j)*a j) := by
      apply lsum_congr; intro j hj; rw [actualColumn y j hy hj]
    _ = _ := lsum_group idx 44 q a (D y) q_range

def K : Int := 154642129938630863725

theorem bezout : 396 * (32412365618450408306 : Int) - 83*K = 1 := by decide +kernel

theorem cancel396 (p z : Int) (hp : p ∣ K) (hz : (396*z)%p = 0) : z%p=0 := by
  have h1 : p ∣ 396*z := Int.dvd_of_emod_eq_zero hz
  have h2 : p ∣ (396*z)*32412365618450408306 := Int.dvd_trans h1 (Int.dvd_mul_right _ _)
  have h3 : p ∣ K*(83*z) := Int.dvd_trans hp (Int.dvd_mul_right _ _)
  apply Int.emod_eq_zero_of_dvd
  have h4 := Int.dvd_sub h2 h3
  have he : (396*z)*32412365618450408306 - K*(83*z) = z := by
    unfold K; omega
  rwa [he] at h4

theorem row_implies (p : Int) (a : Nat → Int) (j : Nat) (hj:j<4) (hp:p∣K)
    (hzero : ∀ y<44, lsum (choices idx 39) (fun s => if qsum 44 q s = y then isum a s else 0)%p=0) :
    sumN 44 (fun i => v j i * fibreSum idx q a i)%p=0 := by
  have h := incidence_row 44 44 p D (fun y => (ws.getD j []).getD y 0) (fun i => 396*v j i)
      (fibreSum idx q a) (fun _ => 0) (by intro i hi; rw [← allRows i j hi hj]; rfl)
      (by intro y hy; rw [← conditional_incidence a y hy]; simpa using hzero y hy)
  have he : sumN 44 (fun i => (396*v j i)*fibreSum idx q a i) =
      396*sumN 44 (fun i => v j i*fibreSum idx q a i) := by
    rw [← sumN_mul]; apply sumN_congr; intro i _; ac_rfl
  rw [he] at h
  have hz : sumN 44 (fun y => (ws.getD j []).getD y 0 * 0) = 0 := by
    rw [show (fun y => (ws.getD j []).getD y 0 * (0:Int)) = (fun _ => 0) from by funext y; simp]
    exact sumN_zero_local 44
  rw [hz] at h
  exact cancel396 p _ hp (by simpa using h)
where
  sumN_zero_local (n : Nat) : sumN n (fun _ => 0) = 0 := by
    induction n with
    | zero => rfl
    | succ n ih => simp [sumN,ih]

#print axioms row_implies

-- A necessary uniform marginal statement of an actual perfect group sum map.
-- Each distinct 39-subset is an indexed choice, not a multiset of residues.
def condValues (a : Nat → Int) (e y : Nat) : List Int :=
  ((choices idx 39).filter (fun s => qsum 44 q s == y)).map (fun s => isum a s % (e:Int))
def repeatedResidues (e k : Nat) : List Int := (List.range e).flatMap (fun (t : Nat) => List.replicate k (Int.ofNat t))
def UniformAt (a : Nat → Int) (e : Nat) : Prop :=
  ∀ y<44, ∃ k : Nat, (condValues a e y).Perm (repeatedResidues e k)

-- Small general list lemmas following A49's uniformity proof.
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

theorem sumN_odd (d : Nat) : sumN (2*d+1) (fun t => (t:Int)) = (2*(d:Int)+1)*(d:Int) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    have h : 2*(d+1)+1 = (2*d+1)+1+1 := by omega
    rw [h]
    change sumN (2*d+1) (fun t => (t:Int)) + ((2*d+1:Nat):Int) + ((2*d+2:Nat):Int) = _
    rw [Int.natCast_succ]
    have he : sumN (2*d+1) (fun t => (t:Int)) + ((2*d+1:Nat):Int) + ((2*d+2:Nat):Int) =
        (2*((d:Int)+1)+1)*((d:Int)+1) := by
      rw [ih]
      simp only [Int.natCast_add,Int.natCast_mul,Int.mul_add,Int.add_mul]
      omega
    exact he

theorem lsum_filter {α : Type} (xs : List α) (b : α → Bool) (f : α → Int) :
    lsum (xs.filter b) f = lsum xs (fun x => if b x then f x else 0) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    unfold lsum at ih ⊢
    cases h:b x <;> simp [h,ih]

theorem lsum_replicate (k : Nat) (x : Int) : lsum (List.replicate k x) id = (k:Int)*x := by
  induction k with
  | zero => simp [lsum]
  | succ k ih =>
    change x + lsum (List.replicate k x) id = ((k+1:Nat):Int)*x
    rw [ih]; simp only [Int.natCast_succ,Int.add_mul,Int.one_mul]; omega

theorem repeated_sum (d k : Nat) :
    lsum (repeatedResidues (2*d+1) k) id = (k:Int)*(2*(d:Int)+1)*(d:Int) := by
  unfold repeatedResidues
  rw [lsum_flatMap]
  have he : lsum (List.range (2*d+1)) (fun (t : Nat) => lsum (List.replicate k (Int.ofNat t)) id) =
      lsum (List.range (2*d+1)) (fun t => (k:Int)*(t:Int)) := by
    apply lsum_congr; intro t _; exact lsum_replicate _ _
  rw [he,lsum_mul,lsum_range,sumN_odd,Int.mul_assoc]

theorem uniform_zero (a : Nat → Int) (e : Nat) (he : ∃ d,e=2*d+1)
    (hu : UniformAt a e) (y : Nat) (hy:y<44) :
    lsum (choices idx 39) (fun s => if qsum 44 q s = y then isum a s else 0)%(e:Int)=0 := by
  obtain ⟨d,rfl⟩ := he
  obtain ⟨k,hp⟩ := hu y hy
  have hm := lsum_perm hp id
  unfold condValues at hm
  rw [lsum_map,lsum_filter,repeated_sum] at hm
  have hmod : lsum (choices idx 39) (fun s => if qsum 44 q s = y then isum a s else 0)%((2*d+1:Nat):Int) =
      lsum (choices idx 39) (fun s => if qsum 44 q s == y then id (isum a s%((2*d+1:Nat):Int)) else 0)%((2*d+1:Nat):Int) := by
    apply lsum_mod_congr; intro s _
    by_cases h : qsum 44 q s=y <;> simp [h,Int.emod_emod]
  rw [hmod,hm]
  apply Int.emod_eq_zero_of_dvd
  refine ⟨(k:Int)*(d:Int),?_⟩
  simp only [Int.natCast_add,Int.natCast_mul]; ac_rfl

#print axioms uniform_zero

-- The actual index lists, not just quotient residue labels.
def ts : List (List Nat) := [[2,45,73],[12,45,63],[19,37,63],[19,45,56],[26,37,56]]
def t (j : Nat) : List Nat := ts.getD j []
def pad : List Nat := [0,1,3,4,5,6,7,8,9,10,11,13,14,15,16,17,18,20,21,22,23,24,25,27,28,29,30,31,32,33,34,35,36,38,39,40]
def s (j : Nat) : List Nat := idx.filter (fun i => pad.contains i || (t j).contains i)

def indicator (u : List Nat) (i : Nat) : Int := if u.contains i then 1 else 0

theorem masks : (List.range 4).all (fun j => idx.all (fun i =>
  v j (q i) == indicator (t (j+1)) i - indicator (t 0) i)) = true := by decide +kernel

theorem triplesShape : ∀ j : Fin 5, (t j.val).Sublist idx ∧ (t j.val).length=3 := by decide +kernel

theorem paddedShape : ∀ j : Fin 5, (s j.val).Sublist idx ∧ (s j.val).length=39 ∧ (s j.val).Perm (pad ++ t j.val) := by decide +kernel

theorem paddedDistinct : ∀ i j : Fin 5, i ≠ j → s i.val ≠ s j.val := by decide +kernel

theorem paddedResidue : ∀ j : Fin 5, qsum 44 q (s j.val)=qsum 44 q (s 0) := by decide +kernel

theorem lsum_sub {α : Type} (xs : List α) (f g : α → Int) :
    lsum xs (fun x => f x - g x) = lsum xs f - lsum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [lsum,List.map_cons,List.sum_cons] at ih ⊢; omega

theorem row_difference (a : Nat → Int) (j : Nat) (hj:j<4) :
    sumN 44 (fun i => v j i*fibreSum idx q a i) = isum a (t (j+1)) - isum a (t 0) := by
  rw [← lsum_group idx 44 q a (v j) q_range]
  calc
    _ = lsum idx (fun i => (if i ∈ t (j+1) then a i else 0) - (if i ∈ t 0 then a i else 0)) := by
      apply lsum_congr; intro i hi
      have h := List.all_eq_true.mp (List.all_eq_true.mp masks j (List.mem_range.mpr hj)) i hi
      rw [of_decide_eq_true h]
      unfold indicator
      by_cases h1 : i ∈ t (j+1) <;> by_cases h2 : i ∈ t 0 <;> simp [h1,h2] <;> omega
    _ = _ := by
      rw [lsum_sub, ← isum_sublist a (triplesShape ⟨j+1,by omega⟩).1 (by exact List.nodup_range),
        ← isum_sublist a (triplesShape ⟨0,by decide⟩).1 (by exact List.nodup_range)]

theorem padded_choice (j : Nat) (hj:j<5) : s j ∈ choices idx 39 := by
  have h := paddedShape ⟨j,hj⟩
  have he := choices_complete h.1
  rwa [h.2.1] at he

theorem padded_sum (a : Nat → Int) (j : Nat) (hj:j<5) : isum a (s j) = isum a pad + isum a (t j) := by
  exact (lsum_perm (paddedShape ⟨j,hj⟩).2.2 a).trans (lsum_append pad (t j) a)

theorem padded_odd_equal (a : Nat → Int) (e : Nat) (he : ∃ d,e=2*d+1) (hd : (e:Int)∣K)
    (hu : UniformAt a e) (j : Nat) (hj:j<5) : isum a (s j)%(e:Int)=isum a (s 0)%(e:Int) := by
  by_cases h:j=0
  · simp [h]
  · have hj' : j-1<4 := by omega
    have H := row_implies (e:Int) a (j-1) hj' hd (fun y hy => uniform_zero a e he hu y hy)
    rw [row_difference a (j-1) hj',show j-1+1=j from by omega] at H
    rw [padded_sum a j hj,padded_sum a 0 (by decide),Int.emod_eq_emod_iff_emod_sub_eq_zero]
    have heq : isum a pad + isum a (t j) - (isum a pad + isum a (t 0)) = isum a (t j) - isum a (t 0) := by omega
    rwa [heq]

-- Reduction of a cyclic coordinate C176 to the known C44 profile.
theorem qsum_reduce (a : Nat → Nat) (u : List Nat) (h : ∀ i∈u,a i%44=q i) :
    qsum 176 a u%44=qsum 44 q u := by
  have he : (u.map a).sum %44 = (u.map q).sum %44 := by
    induction u with
    | nil => rfl
    | cons x xs ih =>
      simp only [List.map_cons,List.sum_cons]
      rw [Nat.add_mod (a x), Nat.add_mod (q x), h x (by simp), ih (fun i hi => h i (by simp [hi]))]
      have hx : q x<44 := by have H := Nat.mod_lt (a x) (by decide : 0<44); rwa [h x (by simp)] at H
      rw [Nat.mod_eq_of_lt hx]
  unfold qsum
  rw [Nat.mod_mod_of_dvd _ (by decide : 44 ∣ 176),he]

theorem pigeon4 : ∀ a b c d e : Fin 4,
    a=b ∨ a=c ∨ a=d ∨ a=e ∨ b=c ∨ b=d ∨ b=e ∨ c=d ∨ c=e ∨ d=e := by decide +kernel

theorem five_into_four (f : Nat → Nat) (hf : ∀ j<5, f j<4) :
    ∃ i j : Nat, i<j ∧ j<5 ∧ f i=f j := by
  have H := pigeon4 ⟨f 0,hf 0 (by decide)⟩ ⟨f 1,hf 1 (by decide)⟩ ⟨f 2,hf 2 (by decide)⟩ ⟨f 3,hf 3 (by decide)⟩ ⟨f 4,hf 4 (by decide)⟩
  rcases H with h|h|h|h|h|h|h|h|h|h
  · exact ⟨0,1,by decide,by decide,congrArg Fin.val h⟩
  · exact ⟨0,2,by decide,by decide,congrArg Fin.val h⟩
  · exact ⟨0,3,by decide,by decide,congrArg Fin.val h⟩
  · exact ⟨0,4,by decide,by decide,congrArg Fin.val h⟩
  · exact ⟨1,2,by decide,by decide,congrArg Fin.val h⟩
  · exact ⟨1,3,by decide,by decide,congrArg Fin.val h⟩
  · exact ⟨1,4,by decide,by decide,congrArg Fin.val h⟩
  · exact ⟨2,3,by decide,by decide,congrArg Fin.val h⟩
  · exact ⟨2,4,by decide,by decide,congrArg Fin.val h⟩
  · exact ⟨3,4,by decide,by decide,congrArg Fin.val h⟩

-- This excludes a weaker condition than perfection: injective indexed sums,
-- the normalized C44 profile, and uniform pair marginals in every odd coordinate.
-- Any actual bijection onto C176 times an abelian odd complement of order K
-- has these properties after splitting the complement into cyclic factors.
theorem noPerfectLift {ι : Type} (a : Nat → Nat) (e : ι → Nat) (b : ι → Nat → Int)
    (hlabel : ∀ i∈idx,a i%44=q i)
    (hodd : ∀ c,∃ d,e c=2*d+1) (hdiv : ∀ c,(e c:Int)∣K)
    (hunif : ∀ c,UniformAt (b c) (e c))
    (hinj : ∀ u v : List Nat, u ∈ choices idx 39 → v ∈ choices idx 39 → qsum 176 a u=qsum 176 a v →
       (∀ c,isum (b c) u%(e c:Int)=isum (b c) v%(e c:Int)) → u=v) : False := by
  let f := fun j => qsum 176 a (s j)/44
  have hf : ∀ j<5,f j<4 := by
    intro j _
    have h := qsum_lt 176 a (s j) (by decide)
    dsimp [f]; omega
  obtain ⟨i,j,hij,hj,hfij⟩ := five_into_four f hf
  have hi : i<5 := by omega
  have hres (k : Nat) (hk:k<5) : qsum 176 a (s k)%44=qsum 44 q (s 0) := by
    rw [qsum_reduce a (s k) (fun l hl => hlabel l ((paddedShape ⟨k,hk⟩).1.subset hl)),paddedResidue ⟨k,hk⟩]
  have ha : qsum 176 a (s i)=qsum 176 a (s j) := by
    have H := (hres i hi).trans (hres j hj).symm
    dsimp [f] at hfij
    omega
  have hb : ∀ c,isum (b c) (s i)%(e c:Int)=isum (b c) (s j)%(e c:Int) := by
    intro c
    exact (padded_odd_equal (b c) (e c) (hodd c) (hdiv c) (hunif c) i hi).trans
      (padded_odd_equal (b c) (e c) (hodd c) (hdiv c) (hunif c) j hj).symm
  have he := hinj (s i) (s j) (padded_choice i hi) (padded_choice j hj) ha hb
  exact paddedDistinct ⟨i,hi⟩ ⟨j,hj⟩ (by intro h; have H:=congrArg Fin.val h; simp at H; omega) he

#print axioms noPerfectLift
end Transport39Agent58
