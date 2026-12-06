import R32TransportAgent49
namespace R32Agent49
set_option maxHeartbeats 1000000

-- General product C_(m*C) x C_d; d=1 (cyclic) or 3 (elementary 3-primary).
def blockRes (m C : Nat) : List Int :=
  (List.range C).flatMap (fun t => (List.range m).map (fun y => ((m*t+y:Nat):Int)))

theorem blockRes_range (m C : Nat) : blockRes m C = (List.range (m*C)).map Int.ofNat := by
  induction C with
  | zero => simp [blockRes]
  | succ C ih =>
    unfold blockRes at ih ⊢
    rw [List.range_succ (n:=C),List.flatMap_append,List.flatMap_singleton,ih]
    change List.map Int.ofNat (List.range (m*C)) ++
      List.map (Int.ofNat ∘ fun y : Nat => m*C+y) (List.range m) = _
    rw [← List.map_map, ← List.map_append]
    congr 1
    rw [← List.range'_eq_map_range,List.range_eq_range' (n:=m*C)]
    have he : m*(C+1) = m*C+m := Nat.mul_succ _ _
    rw [he,List.range_eq_range',← List.range'_append]
    simp

theorem blockRes_nodup (m C : Nat) : (blockRes m C).Nodup := by
  rw [blockRes_range,List.nodup_iff_pairwise_ne,List.pairwise_map]
  exact List.Pairwise.imp (fun h he => h (Int.ofNat_inj.mp he)) List.nodup_range

def pairUniverse (m C d : Nat) : List (Int × Int) :=
  (blockRes m C).flatMap (fun x => (List.range d).map (fun y : Nat => (x,(y:Int))))

theorem pairUniverse_nodup (m C d : Nat) : (pairUniverse m C d).Nodup := by
  unfold pairUniverse
  generalize he : blockRes m C = ls
  have hn : ls.Nodup := he ▸ blockRes_nodup m C
  clear he
  induction ls with
  | nil => simp
  | cons x ls ih =>
    obtain ⟨hx,hn'⟩ := List.nodup_cons.mp hn
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨?_,ih hn',?_⟩
    · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
      apply List.Pairwise.imp _ (List.nodup_range (n:=d))
      intro i j h he
      exact h (Int.ofNat_inj.mp (congrArg Prod.snd he))
    · intro a ha b hb hab
      obtain ⟨i,hi,rfl⟩ := List.mem_map.mp ha
      obtain ⟨y,hy,hyb⟩ := List.mem_flatMap.mp hb
      obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hyb
      have heq : x=y := congrArg Prod.fst hab
      exact hx (heq ▸ hy)

def pairSum (a b : Nat → Int) (m C d : Nat) (s : List Nat) : Int × Int :=
  (isum a s % ((m:Int)*(C:Int)), isum b s % (d:Int))

def PerfectPair (a b : Nat → Int) (xs : List Nat) (m C d : Nat) : Prop :=
  ((choices xs 32).map (pairSum a b m C d)).Perm (pairUniverse m C d)

theorem perfectPair_inj (a b : Nat → Int) (xs : List Nat) (m C d : Nat)
    (hp : PerfectPair a b xs m C d) {s t : List Nat}
    (hs : s ∈ choices xs 32) (ht : t ∈ choices xs 32)
    (he : pairSum a b m C d s = pairSum a b m C d t) : s=t :=
  nodup_map_inj_on _ _ (hp.symm.nodup (pairUniverse_nodup m C d)) hs ht he

theorem block_cond_weight (m C y : Nat) (f : Int → Int) (hy : y < m) :
    lsum (blockRes m C) (fun z => if z%(m:Int)=(y:Int) then f z else 0) =
      sumN C (fun t => f ((m:Int)*(t:Int)+(y:Int))) := by
  unfold blockRes
  rw [lsum_flatMap,lsum_range]
  apply sumN_congr
  intro t _
  rw [lsum_map,lsum_range]
  have he : sumN m (fun j => if ((m*t+j:Nat):Int)%(m:Int)=(y:Int) then f ((m*t+j:Nat):Int) else 0) =
      sumN m (fun j => if j=y then f ((m:Int)*(t:Int)+(y:Int)) else 0) := by
    apply sumN_congr
    intro j hj
    have hjm : ((m*t+j:Nat):Int)%(m:Int)=(j:Int) := by
      rw [Int.natCast_add,Int.natCast_mul]
      rw [Int.add_comm,Int.add_mul_emod_self_left,Int.emod_eq_of_lt] <;> omega
    rw [hjm]
    by_cases h : j=y
    · subst j; simp [Int.natCast_add,Int.natCast_mul]
    · have hne : (j:Int) ≠ (y:Int) := by omega
      simp [h,hne]
  rw [he,sumN_delta,if_pos hy]

theorem pair_cond_weight_x (m C d y : Nat) (hy : y < m) :
    lsum (pairUniverse m C d) (fun z => if z.1%(m:Int)=(y:Int) then z.1 else 0) =
      (d:Int)*sumN C (fun t => (m:Int)*(t:Int)+(y:Int)) := by
  unfold pairUniverse
  have hb := block_cond_weight m C y (fun z => z) hy
  rw [lsum_flatMap,← hb,← lsum_mul]
  apply lsum_congr
  intro x _
  rw [lsum_map,lsum_range]
  change sumN d (fun _ => if x%(m:Int)=(y:Int) then x else 0) = _
  rw [sumN_const]

theorem pair_cond_weight_y (m C d y : Nat) (hy : y < m) :
    lsum (pairUniverse m C d) (fun z => if z.1%(m:Int)=(y:Int) then z.2 else 0) =
      (C:Int)*sumN d (fun t => (t:Int)) := by
  unfold pairUniverse
  rw [lsum_flatMap]
  have he : lsum (blockRes m C) (fun x => lsum ((List.range d).map (fun y : Nat => (x,(y:Int))))
      (fun z => if z.1%(m:Int)=(y:Int) then z.2 else 0)) =
      lsum (blockRes m C) (fun x => if x%(m:Int)=(y:Int) then sumN d (fun t => (t:Int)) else 0) := by
    apply lsum_congr
    intro x _
    rw [lsum_map,lsum_range]
    by_cases h : x%(m:Int)=(y:Int)
    · simp [h]
    · simp [h,sumN_zero]
  rw [he,block_cond_weight _ _ _ _ hy,sumN_const]

theorem perfectPair_cond_x (a b : Nat → Int) (q : Nat → Nat) (xs : List Nat)
    (m C d y : Nat) (p : Int) (hy : y < m) (hdiv : p ∣ (m:Int)*(C:Int))
    (hq : ∀ i ∈ xs, a i %(m:Int) = (q i:Int)) (hp : PerfectPair a b xs m C d) :
    lsum (choices xs 32) (fun s => if qsum m q s=y then isum a s else 0) % p =
      ((d:Int)*sumN C (fun t => (m:Int)*(t:Int)+(y:Int))) % p := by
  let M := (m:Int)*(C:Int)
  have hd : (m:Int) ∣ M := ⟨C,rfl⟩
  have he : lsum (choices xs 32) (fun s => if qsum m q s=y then isum a s else 0) % p =
      lsum (choices xs 32) (fun s => if (isum a s % M)%(m:Int)=(y:Int) then isum a s % M else 0) % p := by
    apply lsum_mod_congr
    intro s hs
    have hsub := (choices_spec _ _ _ hs).1
    have h := isum_qsum_general m a q s (fun i hi => hq i (hsub.subset hi))
    rw [Int.emod_emod_of_dvd _ hd,h]
    by_cases hsy : qsum m q s=y
    · simp [hsy]
      exact (Int.emod_emod_of_dvd _ hdiv).symm
    · have hne : (qsum m q s:Int) ≠ (y:Int) := by omega
      simp [hsy,hne]
  rw [he]
  have hf := lsum_perm hp (fun z => if z.1%(m:Int)=(y:Int) then z.1 else 0)
  rw [lsum_map] at hf
  change lsum (choices xs 32) (fun s => if (isum a s % M)%(m:Int)=(y:Int) then isum a s % M else 0) = _ at hf
  rw [hf,pair_cond_weight_x _ _ _ _ hy]

theorem perfectPair_cond_y (a b : Nat → Int) (q : Nat → Nat) (xs : List Nat)
    (m C d y : Nat) (p : Int) (hy : y < m) (hdiv : p ∣ (d:Int))
    (hq : ∀ i ∈ xs, a i %(m:Int) = (q i:Int)) (hp : PerfectPair a b xs m C d) :
    lsum (choices xs 32) (fun s => if qsum m q s=y then isum b s else 0) % p =
      ((C:Int)*sumN d (fun t => (t:Int))) % p := by
  let M := (m:Int)*(C:Int)
  have hd : (m:Int) ∣ M := ⟨C,rfl⟩
  have he : lsum (choices xs 32) (fun s => if qsum m q s=y then isum b s else 0) % p =
      lsum (choices xs 32) (fun s => if (isum a s % M)%(m:Int)=(y:Int) then isum b s % (d:Int) else 0) % p := by
    apply lsum_mod_congr
    intro s hs
    have hsub := (choices_spec _ _ _ hs).1
    have h := isum_qsum_general m a q s (fun i hi => hq i (hsub.subset hi))
    rw [Int.emod_emod_of_dvd _ hd,h]
    by_cases hsy : qsum m q s=y
    · simp [hsy,Int.emod_emod_of_dvd _ hdiv]
    · have hne : (qsum m q s:Int) ≠ (y:Int) := by omega
      simp [hsy,hne]
  rw [he]
  have hf := lsum_perm hp (fun z => if z.1%(m:Int)=(y:Int) then z.2 else 0)
  rw [lsum_map] at hf
  change lsum (choices xs 32) (fun s => if (isum a s % M)%(m:Int)=(y:Int) then isum b s % (d:Int) else 0) = _ at hf
  rw [hf,pair_cond_weight_y _ _ _ _ hy]

theorem sumN_even (d : Nat) : sumN (2*d) (fun t => (t:Int)) = (d:Int)*(2*(d:Int)-1) := by
  cases d with
  | zero => rfl
  | succ d =>
    have he : 2*(d+1) = 2*d+1+1 := by omega
    rw [he]
    change sumN (2*d+1) (fun t => (t:Int)) + ((2*d+1:Nat):Int) = _
    rw [sumN_odd,Int.natCast_succ]
    simp only [Int.natCast_add,Int.natCast_mul,Int.mul_add,Int.add_mul,Int.mul_sub,Int.sub_mul]
    rw [← Int.mul_assoc, Int.mul_comm (d:Int) 2]
    omega

#print axioms pairUniverse_nodup
#print axioms perfectPair_cond_x
#print axioms perfectPair_cond_y
#print axioms perfectPair_inj
end R32Agent49
