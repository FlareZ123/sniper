import R32OrdinaryUniformAgent49
namespace R32Agent49
set_option maxHeartbeats 1000000

def ordKN : Nat := 2077805148460987
def ordC (cyc : Bool) : Nat := if cyc then 42*ordKN else 14*ordKN
def ordD (cyc : Bool) : Nat := if cyc then 1 else 3
def ordF (cyc : Bool) : Int := if cyc then 3*largeK else largeK
def ordL (cyc : Bool) : Int := 3*ordF cyc
def ordM (cyc : Bool) : Int := 21*(ordC cyc:Int)

def ordProofRows : List (List Int × List Int) := [([0,0,3383854098922179,0,0,2849561346460782,0,0,0,267146376230698,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0]),([0,4031632055584026,2201783389798935,5966269069152263,1182070709123244,2201783389798935,0,4031632055584026,2201783389798935,0,647777956661847,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,-1,0,0,0,0,0]),([0,2849561346460782,0,0,0,0,267146376230698,0,2849561346460782,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,1,0,0,-1,0,0,0,0,0,0,0,0]),([0,1622828394871725,4343440674280538,2849561346460782,5006682493793904,1761025704050454,0,1622828394871725,4610587050511236,2849561346460782,1355682018641027,0,0,0,0,0,0,0,0,0,0],[0,-1,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,1]),([0,1622828394871725,4610587050511236,2849561346460782,5006682493793904,4610587050511236,0,4739536117563205,4610587050511236,0,1355682018641027,0,0,0,0,0,0,0,0,0,0],[0,-1,0,0,0,0,0,1,0,0,0,0,0,0,-1,0,0,0,0,0,1]),([0,1622828394871725,1761025704050454,2849561346460782,5006682493793904,4343440674280538,0,1622828394871725,4610587050511236,3383854098922179,1355682018641027,0,0,0,0,0,0,0,0,0,0],[0,-1,0,0,0,0,0,0,0,0,1,-1,0,0,0,0,0,0,0,0,1]),([0,5654460450455751,578954994927210,5699122692921564,3072045480225667,578954994927210,0,5654460450455751,578954994927210,0,2003459975302874,0,0,0,0,0,0,0,0,0,0],[0,-1,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,0,0,0,0,1]),([0,4472389741332507,4610587050511236,2849561346460782,5006682493793904,4610587050511236,3383854098922179,1622828394871725,4343440674280538,0,1355682018641027,0,0,0,0,0,0,0,0,0,0],[0,-1,0,0,0,-1,0,0,0,0,0,0,0,0,0,0,1,0,0,0,1]),([0,1889974771102423,4610587050511236,2849561346460782,5006682493793904,4610587050511236,2849561346460782,1622828394871725,1761025704050454,0,1355682018641027,0,0,0,0,0,0,0,0,0,0],[0,-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1])]

def ordRowTest : Bool :=
  let D := incMat ordinaryN
  ordProofRows.all (fun (w,v) => (w.length==21) && checkRow D w v (3*largeK) &&
      (sumN 21 (fun y => w.getD y 0*(14*largeK*(y:Int))) % (3*largeK)==0))

def ordProfileTest : Bool :=
  (ordinaryN.length==21) && ((List.range 64).map (qlabel ordinaryN)==labels ordinaryN) &&
  (List.range 64).all (fun j => qlabel ordinaryN j < 21 && ordinaryN.getD (qlabel ordinaryN j) 0 != 0) &&
  (List.range 21).all (fun i => (labels ordinaryN).count i == ordinaryN.getD i 0 && base ordinaryN i %3==0)

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem ord_profile_certificate : ordProfileTest = true := by decide +kernel

theorem ord_mod_params (cyc : Bool) : ordL cyc ∣ ordM cyc ∧ (0:Int)<ordL cyc ∧ ordM cyc = 98*ordL cyc ∧
    ordF cyc ∣ 3*largeK ∧ (ordD cyc:Int) ∣ 3*largeK ∧ 0 < ordD cyc := by
  cases cyc <;> decide

theorem ord_cond_arith_x (cyc : Bool) (y : Nat) :
  ((ordD cyc:Int)*sumN (ordC cyc) (fun t => 21*(t:Int)+(y:Int))) % ordL cyc =
    (3*(14*largeK*(y:Int))) % ordL cyc := by
  rw [sumN_add,sumN_mul,sumN_const]
  cases cyc with
  | false =>
    change (3*(21*sumN (2*14544636039226909) (fun t => (t:Int)) + ((14*ordKN:Nat):Int)*(y:Int))) % (3*largeK) = _
    rw [sumN_even]
    change (3*(21*((14544636039226909:Int)*(2*14544636039226909-1))+((14*ordKN:Nat):Int)*(y:Int))) % 6233415445382961 = (3*(14*largeK*(y:Int))) % 6233415445382961
    have he : 3*(21*((14544636039226909:Int)*(2*14544636039226909-1))+((14*ordKN:Nat):Int)*(y:Int)) =
        3*(14*largeK*(y:Int))+6233415445382961*4276122995532711099 := by
      simp only [Int.mul_add,← Int.mul_assoc,largeK,ordKN]; omega
    rw [he,Int.add_mul_emod_self_left]
  | true =>
    change (1*(21*sumN (2*43633908117680727) (fun t => (t:Int)) + ((42*ordKN:Nat):Int)*(y:Int))) % (3*(3*largeK)) = _
    rw [sumN_even]
    change (1*(21*((43633908117680727:Int)*(2*43633908117680727-1))+((42*ordKN:Nat):Int)*(y:Int))) % 18700246336148883 = (3*(14*largeK*(y:Int))) % 18700246336148883
    have he : 1*(21*((43633908117680727:Int)*(2*43633908117680727-1))+((42*ordKN:Nat):Int)*(y:Int)) =
        3*(14*largeK*(y:Int))+18700246336148883*4276122995532711197 := by
      simp only [Int.mul_add,← Int.mul_assoc,largeK,ordKN]; omega
    rw [he,Int.add_mul_emod_self_left]

theorem ord_cond_arith_y (cyc : Bool) :
    ((ordC cyc:Int)*sumN (ordD cyc) (fun t => (t:Int))) % (ordD cyc:Int) = 0 := by
  cases cyc <;> decide

theorem fibreSum_mod (n xs : List Nat) (q : Nat → Nat) (a : Nat → Int) (i : Nat) (p : Int)
    (hq : ∀ j ∈ xs, a j %p = (q j:Int)%p)
    (hc : (xs.map q).count i = n.getD i 0) :
    fibreSum xs q a i %p = base n i %p := by
  unfold fibreSum
  have he : lsum xs (fun j => if q j=i then a j else 0) %p =
      lsum xs (fun j => (i:Int)*(if q j==i then 1 else 0)) %p := by
    apply lsum_mod_congr
    intro j hj
    by_cases h : q j=i
    · simp [h,hq j hj]
    · simp [h]
  rw [he,lsum_mul,lsum_indicator,countP_map_eq_count,hc,base,Int.mul_comm]

theorem reduce_mod_eq (a b p q : Int) (hdiv : p ∣ q) (h : a%q=b%q) : a%p=b%p := by
  have he := congrArg (fun x : Int => x%p) h
  rw [Int.emod_emod_of_dvd _ hdiv,Int.emod_emod_of_dvd _ hdiv] at he
  exact he

theorem ord_row_rel (p : Int) (T rhs : Nat → Int) (w v : List Int)
    (hdiv : p ∣ 3*largeK) (hrow : (w,v) ∈ ordProofRows) (hc : ordRowTest = true)
    (heq : ∀ y < 21, sumN 21 (fun i => entry (incMat ordinaryN) y i*T i) %p = rhs y%p)
    (hzero : sumN 21 (fun y => w.getD y 0*rhs y)%p=0) :
    sumN 21 (fun i => v.getD i 0*T i)%p=0 := by
  unfold ordRowTest at hc
  have h := List.all_eq_true.mp hc (w,v) hrow
  simp only [Bool.and_eq_true,beq_iff_eq] at h
  obtain ⟨⟨hw,hr⟩,_⟩ := h
  have hmat := checkRow_correct _ _ _ _ hr
  have hl : (incMat ordinaryN).length=21 := by rw [incMat_length]; decide
  rw [hw,hl] at hmat
  have h := incidence_row 21 21 p (entry (incMat ordinaryN)) (fun y => w.getD y 0)
    (fun i => v.getD i 0) T rhs (fun i hi => reduce_mod_eq _ _ _ _ hdiv (hmat i hi)) heq
  exact h.trans hzero

theorem ord_row_rhs_zero (cyc : Bool) (w v : List Int) (hrow : (w,v)∈ordProofRows) (hc : ordRowTest=true) :
    sumN 21 (fun y => w.getD y 0*(14*largeK*(y:Int))) % ordF cyc=0 := by
  unfold ordRowTest at hc
  have h := List.all_eq_true.mp hc (w,v) hrow
  simp only [Bool.and_eq_true,beq_iff_eq] at h
  have he := reduce_mod_eq _ 0 _ _ (ord_mod_params cyc).2.2.2.1 (by simpa using h.2)
  simpa using he

def OrdReflection (p : Int) (S : Nat → Int) : Prop :=
  ∀ (w v : List Int), (w,v) ∈ ordProofRows → sumN 21 (fun i => v.getD i 0*S i)%p=0

-- The exact perfect-basis assumption implies both sets of reflection relations
-- in the projected product of size N/98.
theorem ordinary_reflections (cyc : Bool) (a b : Nat → Int) (hc : ordRowTest=true)
    (hlabels : ∀ j < 64, a j%21=(qlabel ordinaryN j:Int))
    (hp : PerfectPair a b (List.range 64) 21 (ordC cyc) (ordD cyc)) :
    OrdReflection (ordL cyc) (fibreSum (List.range 64) (qlabel ordinaryN) a) ∧
    OrdReflection (ordD cyc:Int) (fibreSum (List.range 64) (qlabel ordinaryN) b) := by
  have ht := ord_profile_certificate
  unfold ordProfileTest at ht
  simp only [Bool.and_eq_true,beq_iff_eq] at ht
  obtain ⟨⟨⟨hn,hmap⟩,hocc⟩,hcount⟩ := ht
  let xs := List.range 64
  let q := qlabel ordinaryN
  let S := fibreSum xs q a
  let U := fibreSum xs q b
  let T := fun i => S i/3
  have hq : ∀ j ∈ xs, q j < 21 ∧ ordinaryN.getD (q j) 0 ≠ 0 := by
    intro j hj
    have h := List.all_eq_true.mp hocc j hj
    simpa [q] using h
  have hlabel : ∀ j ∈ xs, a j%21=(q j:Int) := fun j hj => hlabels j (List.mem_range.mp hj)
  have hs : ∀ i < 21, S i=3*T i := by
    intro i hi
    have h := List.all_eq_true.mp hcount i (List.mem_range.mpr hi)
    simp only [Bool.and_eq_true,beq_iff_eq] at h
    have hq3 : ∀ j ∈ xs, a j%3=(q j:Int)%3 := by
      intro j hj
      have he := congrArg (fun z : Int => z%3) (hlabel j hj)
      rw [Int.emod_emod_of_dvd _ (by decide : (3:Int)∣21)] at he
      exact he
    have hmod := fibreSum_mod ordinaryN xs q a i 3 hq3 (by change ((List.range 64).map (qlabel ordinaryN)).count i = _; rw [hmap,h.1])
    rw [h.2] at hmod
    change S i%3=0 at hmod
    change S i=3*(S i/3)
    omega
  have hx : ∀ y < 21, sumN 21 (fun i => entry (incMat ordinaryN) y i*S i) % ordL cyc = (3*(14*largeK*(y:Int)))%ordL cyc := by
    intro y hy
    have h := weighted_profile ordinaryN xs q a y List.nodup_range (by omega)
      (fun j hj => ⟨by rw [hn]; exact (hq j hj).1,(hq j hj).2⟩) (List.Perm.of_eq hmap.symm)
    rw [hn] at h
    rw [← h]
    exact (perfectPair_cond_x a b q xs 21 (ordC cyc) (ordD cyc) y (ordL cyc) hy (ord_mod_params cyc).1 hlabel hp).trans (ord_cond_arith_x cyc y)
  have htx : ∀ y < 21, sumN 21 (fun i => entry (incMat ordinaryN) y i*T i) % ordF cyc = (14*largeK*(y:Int))%ordF cyc := by
    intro y hy
    have h := hx y hy
    have he : sumN 21 (fun i => entry (incMat ordinaryN) y i*S i) = 3*sumN 21 (fun i => entry (incMat ordinaryN) y i*T i) := by
      rw [← sumN_mul]
      apply sumN_congr
      intro i hi
      rw [hs i hi]; ac_rfl
    rw [he,ordL,Int.mul_emod_mul_of_pos _ _ (by decide : (0:Int)<3),Int.mul_emod_mul_of_pos _ _ (by decide : (0:Int)<3)] at h
    omega
  have hu : ∀ y < 21, sumN 21 (fun i => entry (incMat ordinaryN) y i*U i) % (ordD cyc:Int)=0 := by
    intro y hy
    have h := weighted_profile ordinaryN xs q b y List.nodup_range (by omega)
      (fun j hj => ⟨by rw [hn]; exact (hq j hj).1,(hq j hj).2⟩) (List.Perm.of_eq hmap.symm)
    rw [hn] at h
    rw [← h]
    exact (perfectPair_cond_y a b q xs 21 (ordC cyc) (ordD cyc) y (ordD cyc:Int) hy (Int.dvd_refl _) hlabel hp).trans (ord_cond_arith_y cyc)
  constructor
  · intro w v hw
    have hr := ord_row_rel (ordF cyc) T (fun y => 14*largeK*(y:Int)) w v (ord_mod_params cyc).2.2.2.1 hw hc htx (ord_row_rhs_zero cyc w v hw hc)
    have he : sumN 21 (fun i => v.getD i 0*S i) = 3*sumN 21 (fun i => v.getD i 0*T i) := by
      rw [← sumN_mul]
      apply sumN_congr
      intro i hi
      rw [hs i hi]; ac_rfl
    change sumN 21 (fun i => v.getD i 0*S i)%ordL cyc=0
    rw [he,ordL,Int.mul_emod_mul_of_pos _ _ (by decide : (0:Int)<3),hr]; simp
  · intro w v hw
    exact ord_row_rel (ordD cyc:Int) U (fun _ => 0) w v (ord_mod_params cyc).2.2.2.2.1 hw hc
      (fun y hy => by simpa using hu y hy) (by simp [sumN_zero])

#print axioms ordinary_reflections
end R32Agent49
