import R32UniformAgent49
namespace R32Agent49
set_option maxHeartbeats 1000000

-- All final exceptional cyclic primary types are cyclic of order 42*C.
def cofactor : Nat := 43633908117680727

def qlabel (n : List Nat) (i : Nat) : Nat := (labels n).getD i 0

def positiveLabel (i : Nat) : Bool := i==8 || i==16
def negativeLabel (i : Nat) : Bool := i==2 || i==22

def padding (n : List Nat) : List Nat :=
  ((List.range 64).filter (fun j => !(positiveLabel (qlabel n j) || negativeLabel (qlabel n j)))).take 26

def positiveChoice (n : List Nat) : List Nat :=
  (List.range 64).filter (fun j => positiveLabel (qlabel n j) || (padding n).contains j)
def negativeChoice (n : List Nat) : List Nat :=
  (List.range 64).filter (fun j => negativeLabel (qlabel n j) || (padding n).contains j)

def indicator (s : List Nat) (j : Nat) : Int := if s.contains j then 1 else 0

def profileTest (n : List Nat) : Bool :=
  (n.length==42) && ((List.range 64).map (qlabel n) == labels n) &&
  (List.range 64).all (fun j => qlabel n j < 42 && n.getD (qlabel n j) 0 != 0) &&
  (List.range 42).all (fun i => (labels n).count i == n.getD i 0) &&
  ((positiveChoice n).length==32) && ((negativeChoice n).length==32) && (positiveChoice n != negativeChoice n) &&
  (List.range 64).all (fun j => indicator (positiveChoice n) j - indicator (negativeChoice n) j == finalV.getD (qlabel n j) 0)

def base (n : List Nat) (i : Nat) : Int := (n.getD i 0 : Int)*(i:Int)
def combinedNumer (D : List (List Nat)) (n : List Nat) (C : Int) (y : Nat) : Int :=
    (C*(y:Int) - sumN 42 (fun i => entry D y i * base n i)) % (42*C)

def combinedTest (n : List Nat) (w : List Int) : Bool :=
  let D := incMat n
  (w.length==42) && checkRow D w finalV (cofactor:Int) &&
  ((sumN 42 (fun i => finalV.getD i 0 * base n i) + 42*sumN 42 (fun y => w.getD y 0 * (combinedNumer D n cofactor y / 42))) % (42*(cofactor:Int)) == 0)

theorem countP_map_eq_count (xs : List Nat) (q : Nat → Nat) (i : Nat) :
  xs.countP (fun j => q j == i) = (xs.map q).count i := by
  simp [List.countP_eq_length_filter,List.count_eq_length_filter,List.filter_map,Function.comp_def]

theorem fibreSum_base_mod (n xs : List Nat) (q : Nat → Nat) (a : Nat → Int) (i : Nat)
    (hq : ∀ j ∈ xs, a j %42 = (q j:Int))
    (hc : (xs.map q).count i = n.getD i 0) :
    fibreSum xs q a i %42 = base n i %42 := by
  unfold fibreSum
  have he : lsum xs (fun j => if q j=i then a j else 0) %42 =
      lsum xs (fun j => (i:Int)*(if q j==i then 1 else 0)) %42 := by
    apply lsum_mod_congr
    intro j hj
    by_cases h : q j=i
    · simp [h,hq j hj]
      rw [← h,← hq j hj,Int.emod_emod]
    · simp [h]
  rw [he,lsum_mul,lsum_indicator,countP_map_eq_count,hc,base,Int.mul_comm]

theorem fibreSum_lift (n xs : List Nat) (q : Nat → Nat) (a : Nat → Int) (i : Nat)
    (hq : ∀ j ∈ xs, a j %42 = (q j:Int))
    (hc : (xs.map q).count i = n.getD i 0) :
    fibreSum xs q a i = base n i+42*((fibreSum xs q a i-base n i)/42) := by
  have h := fibreSum_base_mod n xs q a i hq hc
  omega

theorem sumN_split_lift (n : List Nat) (S T f : Nat → Int)
    (h : ∀ i < 42, S i = base n i+42*T i) :
    sumN 42 (fun i => f i*S i) = sumN 42 (fun i => f i*base n i) + 42*sumN 42 (fun i => f i*T i) := by
  calc
    _ = sumN 42 (fun i => f i*base n i + 42*(f i*T i)) := by
      apply sumN_congr
      intro i hi
      rw [h i hi,Int.mul_add]
      congr 1; ac_rfl
    _ = _ := by rw [sumN_add,sumN_mul]

-- Cancel a common base in the full group, then divide by the quotient order.
theorem affine_from_uniform (n : List Nat) (D : List (List Nat)) (C : Int) (S T : Nat → Int)
    (hl : ∀ i < 42, S i = base n i+42*T i)
    (heq : ∀ y < 42, sumN 42 (fun i => entry D y i*S i) % (42*C) = (C*(y:Int)) % (42*C)) :
    ∀ y < 42, sumN 42 (fun i => entry D y i*T i) % C = (combinedNumer D n C y / 42) % C := by
  intro y hy
  have h := heq y hy
  rw [sumN_split_lift n S T (entry D y) hl] at h
  let B := sumN 42 (fun i => entry D y i*base n i)
  let U := sumN 42 (fun i => entry D y i*T i)
  change (B+42*U) % (42*C) = (C*(y:Int)) % (42*C) at h
  have he : (42*U) % (42*C) = combinedNumer D n C y := by
    unfold combinedNumer
    change (42*U) % (42*C) = (C*(y:Int)-B) % (42*C)
    calc
      _ = ((B+42*U)-B) % (42*C) := by congr 1; omega
      _ = _ := by rw [Int.sub_emod,h,← Int.sub_emod]
  rw [Int.mul_emod_mul_of_pos _ _ (by decide : (0:Int)<42)] at he
  have hdiv := congrArg (fun x : Int => x/42) he
  change (42*(U%C))/42 = combinedNumer D n C y/42 at hdiv
  rw [Int.mul_ediv_cancel_left _ (by decide : (42:Int)≠0)] at hdiv
  change U%C = (combinedNumer D n C y/42)%C
  rw [← hdiv,Int.emod_emod]

theorem incMat_length (n : List Nat) : (incMat n).length = n.length := by simp [incMat]

theorem combined_collision_from_incidence (n : List Nat) (w : List Int) (S T : Nat → Int)
    (hn : n.length=42) (hc : combinedTest n w = true)
    (hl : ∀ i < 42, S i = base n i+42*T i)
    (heq : ∀ y < 42, sumN 42 (fun i => entry (incMat n) y i*S i) % (42*(cofactor:Int)) =
      ((cofactor:Int)*(y:Int)) % (42*(cofactor:Int))) :
    sumN 42 (fun i => finalV.getD i 0*S i) % (42*(cofactor:Int)) = 0 := by
  let C := (cofactor:Int)
  let D := incMat n
  have hD : D.length = 42 := (incMat_length n).trans hn
  unfold combinedTest at hc
  change ((w.length == 42) && checkRow D w finalV C &&
    ((sumN 42 (fun i => finalV.getD i 0 * base n i) + 42*sumN 42 (fun y => w.getD y 0*(combinedNumer D n C y/42))) % (42*C)==0)) = true at hc
  simp only [Bool.and_eq_true,beq_iff_eq] at hc
  obtain ⟨⟨hw,hrow⟩,hzero⟩ := hc
  have ha := affine_from_uniform n D C S T hl heq
  have hr := checkRow_correct D w finalV C hrow
  rw [hw,hD] at hr
  have ht := incidence_row 42 42 C (entry D) (fun y => w.getD y 0) (fun i => finalV.getD i 0) T
    (fun y => combinedNumer D n C y/42) hr ha
  rw [sumN_split_lift n S T (fun i => finalV.getD i 0) hl]
  change (sumN 42 (fun i => finalV.getD i 0*base n i) + 42*sumN 42 (fun i => finalV.getD i 0*T i)) % (42*C) = 0
  rw [Int.add_emod,Int.mul_emod_mul_of_pos _ _ (by decide : (0:Int)<42),ht,← Int.mul_emod_mul_of_pos _ _ (by decide : (0:Int)<42),← Int.add_emod]
  exact hzero

theorem lsum_neg {α : Type} (xs : List α) (f : α → Int) :
    lsum xs (fun x => -f x) = -lsum xs f := by
  induction xs with
  | nil => rfl
  | cons x xs ih => change -f x+lsum xs (fun x => -f x)=-(f x+lsum xs f); rw [ih]; omega

theorem lsum_sub {α : Type} (xs : List α) (f g : α → Int) :
    lsum xs (fun x => f x-g x) = lsum xs f-lsum xs g := by
  simp only [Int.sub_eq_add_neg,lsum_add,lsum_neg]

-- The literal collision is a pair of different 32-index subsets, not merely
-- a numerical relation between projected multiplicities.
theorem combined_profile_impossible (n : List Nat) (w : List Int)
    (hp : profileTest n = true) (hc : combinedTest n w = true) (a : Nat → Int)
    (hlabels : ∀ j < 64, a j %42 = (qlabel n j:Int)) :
    ¬ PerfectCyclic a (List.range 64) cofactor := by
  intro hperfect
  unfold profileTest at hp
  simp only [Bool.and_eq_true,beq_iff_eq,bne_iff_ne] at hp
  obtain ⟨⟨⟨⟨⟨⟨⟨hn,hmap⟩,hocc⟩,hcount⟩,hpos⟩,hneg⟩,hdist⟩,hind⟩ := hp
  let xs := List.range 64
  let q := qlabel n
  let S := fibreSum xs q a
  let T := fun i => (S i-base n i)/42
  have hq : ∀ j ∈ xs, q j < 42 ∧ n.getD (q j) 0 ≠ 0 := by
    intro j hj
    have h := List.all_eq_true.mp hocc j hj
    simpa [q] using h
  have hlabel : ∀ j ∈ xs, a j%42=(q j:Int) := fun j hj => hlabels j (List.mem_range.mp hj)
  have hl : ∀ i < 42, S i=base n i+42*T i := by
    intro i hi
    have h := List.all_eq_true.mp hcount i (List.mem_range.mpr hi)
    simp only [beq_iff_eq] at h
    apply fibreSum_lift n xs q a i hlabel
    change ((List.range 64).map (qlabel n)).count i = _
    rw [hmap,h]
  have heq : ∀ y < 42, sumN 42 (fun i => entry (incMat n) y i*S i) % (42*(cofactor:Int)) =
      ((cofactor:Int)*(y:Int)) % (42*(cofactor:Int)) := by
    intro y hy
    have h := weighted_profile n xs q a y List.nodup_range (by omega)
      (fun j hj => ⟨by rw [hn]; exact (hq j hj).1,(hq j hj).2⟩) (List.Perm.of_eq hmap.symm)
    rw [hn] at h
    rw [← h]
    exact perfect_conditional a q xs cofactor y hy ⟨21816954058840363,by decide⟩ hlabel hperfect
  have hz := combined_collision_from_incidence n w S T hn hc hl heq
  let s := positiveChoice n
  let t := negativeChoice n
  have hs : s.Sublist xs := List.filter_sublist
  have ht : t.Sublist xs := List.filter_sublist
  have hdiff : isum a s-isum a t = sumN 42 (fun i => finalV.getD i 0*S i) := by
    rw [isum_sublist a hs List.nodup_range,isum_sublist a ht List.nodup_range,← lsum_sub]
    calc
      _ = lsum xs (fun j => finalV.getD (q j) 0*a j) := by
        apply lsum_congr
        intro j hj
        have h := List.all_eq_true.mp hind j hj
        simp only [beq_iff_eq] at h
        change (if j ∈ s then a j else 0)-(if j ∈ t then a j else 0)=finalV.getD (q j) 0*a j
        have h' : (if j ∈ s then a j else 0)-(if j ∈ t then a j else 0) = (indicator s j-indicator t j)*a j := by
          by_cases h₁ : j∈s <;> by_cases h₂ : j∈t <;> simp [indicator,h₁,h₂]
        rw [h',h]
      _ = _ := lsum_group xs 42 q a (fun i => finalV.getD i 0) (fun j hj => (hq j hj).1)
  have hmod : isum a s % (42*(cofactor:Int)) = isum a t % (42*(cofactor:Int)) :=
    (Int.emod_eq_emod_iff_emod_sub_eq_zero).mpr (by rw [hdiff]; exact hz)
  have hsmem : s ∈ choices xs 32 := by
    have h := choices_complete hs
    change (positiveChoice n) ∈ choices xs (positiveChoice n).length at h
    rwa [hpos] at h
  have htmem : t ∈ choices xs 32 := by
    have h := choices_complete ht
    change (negativeChoice n) ∈ choices xs (negativeChoice n).length at h
    rwa [hneg] at h
  exact hdist (perfect_inj a xs cofactor hperfect hsmem htmem hmod)

def combinedData : List (List Nat × List Int) := [([4,0,3,1,3,0,1,0,3,1,3,0,1,0,3,2,3,0,1,0,3,3,3,0,1,0,3,1,3,0,2,0,3,1,3,0,1,0,3,2,3,0],[16180015446118095,14772945534409289,38030249991308384,27453892671562632,30737029858956795,11903634544455155,9946600000735134,6061691599565676,2792733062535479,39920723562328554,15748783433654878,0,0,0,0,0,0,0,0,0,0,0,23333882384317750,39210770485599758,41113677227649939,20789245213716454,3003231478623377,8753646335413749,38421722491801866,8967762581801170,34880261782266978,42010907084401332,0,0,0,0,0,0,0,0,0,0]),([3,0,3,1,3,0,1,0,3,1,3,0,1,0,3,1,3,0,1,0,3,4,3,0,1,0,3,1,3,0,2,0,3,1,3,0,2,0,3,2,3,0],[32584220666090808,24741725411790098,27675367970808346,4816272006206958,10947429343472490,24841081092456340,32584220666090808,15616492256536449,38880755879827376,17283102896972880,915587321022490,0,0,0,0,0,0,0,0,0,0,0,7587439116205357,14203663820088291,7650558884558964,29248377669585289,23271366143823258,42216764678504724,37151025471037338,40991557609070467,1417143439176003,20579973355886406,0,0,0,0,0,0,0,0,0,0])]
#print axioms combined_collision_from_incidence
#print axioms combined_profile_impossible
end R32Agent49
