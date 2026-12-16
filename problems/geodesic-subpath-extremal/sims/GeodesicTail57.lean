import Std

/-! Exact composition gap and integer tail comparisons for the improved
    P15 induction. All arithmetic is kernel-checked; the spectral norm and
    graph-counting steps are supplied by the accompanying analytic proof. -/
namespace Geo57Tail
set_option maxHeartbeats 2000000

def f : List Nat → Nat
  | [] => 1
  | a::w => 1+a*f w

def H (w : List Nat) : Nat := 18*f w+9

def C (m : Nat) : Nat :=
  (if m%3=0 then 33 else if m%3=1 then 47 else 69)*3^(m/3)

theorem C_add3 (m : Nat) : C (m+3)=3*C m := by
  have hd : (m+3)/3=m/3+1 := by omega
  have hm : (m+3)%3=m%3 := by omega
  simp [C,hd,hm,Nat.pow_succ,Nat.mul_assoc,Nat.mul_comm]

theorem C_pos (m : Nat) : 0<C m := by
  unfold C
  split <;> (try split) <;> apply Nat.mul_pos <;> (first | decide | exact Nat.pow_pos (by decide))

theorem H_rec (a : Nat) (w : List Nat) : H (a::w)+9*a=a*H w+27 := by
  simp [H,f,Nat.mul_add,Nat.add_mul,Nat.mul_assoc,Nat.mul_comm,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
  omega

theorem first1_gap (t : Nat) (ht : 7≤t) : 72*(C t+18)≤71*C (t+1) := by
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases h : t<10
    · have h' : t=7 ∨ t=8 ∨ t=9 := by omega
      rcases h' with rfl|rfl|rfl <;> decide
    · have e : t=(t-3)+3 := by omega
      have e' : t+1=(t-3+1)+3 := by omega
      have q := ih (t-3) (by omega) (by omega)
      have c1 : C t=3*C (t-3) := by calc
        C t = C ((t-3)+3) := congrArg C e
        _ = _ := C_add3 _
      have c2 : C (t+1)=3*C (t-3+1) := by calc
        C (t+1) = C ((t-3+1)+3) := congrArg C e'
        _ = _ := C_add3 _
      rw [c1,c2]
      omega

theorem first2_gap (t : Nat) (ht : 6≤t) : 72*(2*C t+9)≤71*C (t+2) := by
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases h : t<9
    · have h' : t=6 ∨ t=7 ∨ t=8 := by omega
      rcases h' with rfl|rfl|rfl <;> decide
    · have e : t=(t-3)+3 := by omega
      have e' : t+2=(t-3+2)+3 := by omega
      have q := ih (t-3) (by omega) (by omega)
      have c1 : C t=3*C (t-3) := by calc
        C t = C ((t-3)+3) := congrArg C e
        _ = _ := C_add3 _
      have c2 : C (t+2)=3*C (t-3+2) := by calc
        C (t+2) = C ((t-3+2)+3) := congrArg C e'
        _ = _ := C_add3 _
      rw [c1,c2]
      omega

theorem first1_strong (t : Nat) (ht : 10≤t) : 16*(C t+18)≤15*C (t+1) := by
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases h : t<13
    · have h' : t=10 ∨ t=11 ∨ t=12 := by omega
      rcases h' with rfl|rfl|rfl <;> decide
    · have e : t=(t-3)+3 := by omega
      have e' : t+1=(t-3+1)+3 := by omega
      have q := ih (t-3) (by omega) (by omega)
      have c1 : C t=3*C (t-3) := by calc
        C t = C ((t-3)+3) := congrArg C e
        _ = _ := C_add3 _
      have c2 : C (t+1)=3*C (t-3+1) := by calc
        C (t+1) = C ((t-3+1)+3) := congrArg C e'
        _ = _ := C_add3 _
      rw [c1,c2]
      omega

theorem wide_base (a t : Nat) (ha : 4≤a ∧ a≤6) : 16*a*C t≤15*C (t+a) := by
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases h : t<3
    · have x : a=4 ∨ a=5 ∨ a=6 := by omega
      have y : t=0 ∨ t=1 ∨ t=2 := by omega
      rcases x with rfl|rfl|rfl <;> rcases y with rfl|rfl|rfl <;> decide
    · have e : t=(t-3)+3 := by omega
      have e' : t+a=(t-3+a)+3 := by omega
      have q := ih (t-3) (by omega)
      have c1 : C t=3*C (t-3) := by calc
        C t = C ((t-3)+3) := congrArg C e
        _ = _ := C_add3 _
      have c2 : C (t+a)=3*C (t-3+a) := by calc
        C (t+a) = C ((t-3+a)+3) := congrArg C e'
        _ = _ := C_add3 _
      rw [c1,c2]
      simp only [Nat.mul_assoc,Nat.mul_comm 3 (C (t-3))]
      -- factor the same positive 3 on both sides
      have q' := Nat.mul_le_mul_right 3 q
      simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using q'

theorem wide_gap (a t : Nat) (ha : 4≤a) : 16*a*C t≤15*C (t+a) := by
  induction a using Nat.strongRecOn with
  | ind a ih =>
    by_cases h : a≤6
    · exact wide_base a t ⟨ha,h⟩
    · have q := ih (a-3) (by omega) (by omega)
      have e : t+a=(t+(a-3))+3 := by omega
      rw [e,C_add3]
      have x : a≤3*(a-3) := by omega
      have x' := Nat.mul_le_mul_right (C t) (Nat.mul_le_mul_left 16 x)
      have q' := Nat.mul_le_mul_left 3 q
      calc
        16*a*C t ≤ 16*(3*(a-3))*C t := x'
        _ = 3*(16*(a-3)*C t) := by ac_rfl
        _ ≤ 3*(15*C (t+(a-3))) := q'
        _ = 15*(3*C (t+(a-3))) := by ac_rfl

-- Complete enumerator for small positive compositions. Fuel decreases even
-- for malformed calls; the coverage lemma uses sum ≤ fuel.
def comps : Nat → Nat → List (List Nat)
  | 0,m => if m=0 then [[]] else []
  | fuel+1,m => if m=0 then [[]] else
      (List.range m).flatMap fun i => (comps fuel (m-(i+1))).map (fun w => (i+1)::w)

theorem comps_cover (w : List Nat) (fuel : Nat)
    (pos : ∀ a ∈ w, 0<a) (hf : w.sum≤fuel) : w ∈ comps fuel w.sum := by
  induction w generalizing fuel with
  | nil => cases fuel <;> simp [comps]
  | cons a w ih =>
    have hp := pos a (by simp)
    have htail : ∀ b ∈ w, 0<b := by intro b hb; exact pos b (by simp [hb])
    cases fuel with
    | zero => simp [List.sum_cons] at hf; omega
    | succ k =>
      have hsum : (a::w).sum=a+w.sum := by simp
      have hne : a+w.sum≠0 := by omega
      have hle : w.sum≤k := by simp [List.sum_cons] at hf; omega
      have q := ih k htail hle
      rw [hsum]
      simp only [comps,hne,ite_false,List.mem_flatMap,List.mem_range,List.mem_map]
      refine ⟨a-1, by omega, w, ?_, ?_⟩
      · have e : a+w.sum-((a-1)+1)=w.sum := by omega
        rwa [e]
      · have e : a-1+1=a := by omega
        rw [e]

def baseOpt (m : Nat) : List Nat :=
  if m=5 then [2,2,1] else if m=6 then [3,2,1] else if m=7 then [2,2,2,1] else []

def smallProp (m : Nat) (w : List Nat) : Prop :=
  H w≤C m ∧ (H w=C m ∨ 72*H w≤71*C m) ∧ (5≤m → H w=C m → w=baseOpt m)

instance (m : Nat) (w : List Nat) : Decidable (smallProp m w) := by
  unfold smallProp; infer_instance

theorem small_table : (List.range 8).all (fun m => (comps 7 m).all (fun w => decide (smallProp m w))) = true := by decide

theorem small_bound (w : List Nat) (pos : ∀ a ∈ w, 0<a) (hm : w.sum≤7) : smallProp w.sum w := by
  have h := List.all_eq_true.mp small_table w.sum (List.mem_range.mpr (by omega))
  have q := List.all_eq_true.mp h w (comps_cover w 7 pos hm)
  exact of_decide_eq_true q

theorem prefix_gap (w : List Nat) (pos : ∀ a ∈ w, 0<a) :
    H w≤C w.sum ∧ (H w=C w.sum ∨ 72*H w≤71*C w.sum) := by
  induction w with
  | nil => decide
  | cons a w ih =>
    by_cases hm : (a::w).sum≤7
    · exact ⟨(small_bound (a::w) pos hm).1,(small_bound (a::w) pos hm).2.1⟩
    · have ha := pos a (by simp)
      have hpos : ∀ b ∈ w, 0<b := by intro b hb; exact pos b (by simp [hb])
      have q := ih hpos
      have hrec := H_rec a w
      have hc := C_pos (a::w).sum
      have hs : (a::w).sum=w.sum+a := by simp [Nat.add_comm]
      rw [hs] at hm hc ⊢
      by_cases a1 : a=1
      · subst a
        have g := first1_gap w.sum (by omega)
        constructor <;> (first | omega | right; omega)
      · by_cases a2 : a=2
        · subst a
          have g := first2_gap w.sum (by omega)
          constructor <;> (first | omega | right; omega)
        · by_cases a3 : a=3
          · subst a
            rw [C_add3]
            rcases q.2 with he | hg
            · constructor <;> (first | omega | left; omega)
            · constructor <;> (first | omega | right; omega)
          · have aa : 4≤a := by omega
            have e : H (a::w)≤a*H w := by omega
            have z := Nat.mul_le_mul_left a q.1
            have g := wide_gap a w.sum aa
            have z' := Nat.mul_le_mul_left 16 (Nat.le_trans e z)
            rw [← Nat.mul_assoc] at z'
            constructor <;> (first | omega | right; omega)

-- A boundary width outside 2 or 3 has a stronger deficit.
theorem boundary_gap (a : Nat) (w : List Nat) (pos : ∀ b ∈ a::w, 0<b)
    (hm : 11≤(a::w).sum) (bad : a≠2 ∧ a≠3) :
    16*H (a::w)≤15*C (a::w).sum := by
  have ha := pos a (by simp)
  have ht : ∀ b ∈ w, 0<b := by intro b hb; exact pos b (by simp [hb])
  have q := (prefix_gap w ht).1
  have hrec := H_rec a w
  have hs : (a::w).sum=w.sum+a := by simp [Nat.add_comm]
  rw [hs] at hm ⊢
  by_cases a1 : a=1
  · subst a
    have g := first1_strong w.sum (by omega)
    omega
  · have aa : 4≤a := by omega
    have e : H (a::w)≤a*H w := by omega
    have z := Nat.mul_le_mul_left a q
    have g := wide_gap a w.sum aa
    have z' := Nat.mul_le_mul_left 16 (Nat.le_trans e z)
    rw [← Nat.mul_assoc] at z'
    exact Nat.le_trans z' g

-- Every equality list of mass ≥5 has exactly the tapered shape.
def tapered (w : List Nat) : Prop :=
  ∃ k h : Nat, 1≤h ∧ h≤3 ∧ w=List.replicate k 3 ++ List.replicate h 2 ++ [1]

theorem equality_taper (w : List Nat) (pos : ∀ a ∈ w, 0<a)
    (hm : 5≤w.sum) (he : H w=C w.sum) : tapered w := by
  induction w with
  | nil => simp at hm
  | cons a w ih =>
    by_cases hsmall : (a::w).sum≤7
    · have q := (small_bound (a::w) pos hsmall).2.2 hm he
      have hcases : (a::w).sum=5 ∨ (a::w).sum=6 ∨ (a::w).sum=7 := by omega
      rcases hcases with h|h|h
      · rw [h] at q; exact ⟨0,2,by decide,by decide,by simpa [baseOpt] using q⟩
      · rw [h] at q; exact ⟨1,1,by decide,by decide,by simpa [baseOpt] using q⟩
      · rw [h] at q; exact ⟨0,3,by decide,by decide,by simpa [baseOpt] using q⟩
    · have ha := pos a (by simp)
      have hpos : ∀ b ∈ w, 0<b := by intro b hb; exact pos b (by simp [hb])
      have q := (prefix_gap w hpos).1
      have hrec := H_rec a w
      have hs : (a::w).sum=w.sum+a := by simp [Nat.add_comm]
      have hc := C_pos (a::w).sum
      rw [hs] at he hsmall hc
      have a3 : a=3 := by
        by_cases a1 : a=1
        · subst a; have g := first1_gap w.sum (by omega); omega
        · by_cases a2 : a=2
          · subst a; have g := first2_gap w.sum (by omega); omega
          · by_cases hn : a=3
            · exact hn
            exfalso
            have aa : 4≤a := by omega
            have e : H (a::w)≤a*H w := by omega
            have z := Nat.mul_le_mul_left a q
            have g := wide_gap a w.sum aa
            have z' := Nat.mul_le_mul_left 16 (Nat.le_trans e z)
            rw [← Nat.mul_assoc] at z'
            omega
      subst a
      rw [C_add3] at he
      have he' : H w=C w.sum := by omega
      obtain ⟨k,h,h₁,h₂,hw⟩ := ih hpos (by omega) he'
      refine ⟨k+1,h,h₁,h₂,?_⟩
      rw [hw,List.replicate_succ]
      rfl

-- Exact integer threshold corresponding to the cubed spectral root bound.
def tailIneq (n : Nat) : Prop :=
  (21*n)^3*343^(n-32) < 34^3*375^(n-32)

theorem cube_compare (A B : Nat) (h : A*100 ≤ B*101) :
    A^3*343 ≤ B^3*375 := by
  have h3 := Nat.pow_le_pow_left h 3
  rw [Nat.mul_pow, Nat.mul_pow] at h3
  have c : 101^3*343 ≤ 100^3*375 := by decide
  have x := Nat.mul_le_mul_right 343 h3
  have y := Nat.mul_le_mul_left (B^3) c
  have z : (A^3*343)*100^3 ≤ (B^3*375)*100^3 := by
    calc
      _ = (A^3*100^3)*343 := by ac_rfl
      _ ≤ (B^3*101^3)*343 := x
      _ = B^3*(101^3*343) := by ac_rfl
      _ ≤ B^3*(100^3*375) := y
      _ = _ := by ac_rfl
  exact Nat.le_of_mul_le_mul_right z (by decide)

theorem ratio_step (n : Nat) (hn : 100≤n) :
    (21*(n+1))^3*343 ≤ (21*n)^3*375 :=
  cube_compare _ _ (by omega)

theorem tail_threshold (n : Nat) (hn : 193≤n) : tailIneq n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n=193
    · subst n; unfold tailIneq; decide
    · have hprev : 193≤n-1 := by omega
      have q := ih (n-1) (by omega) hprev
      have r := ratio_step (n-1) (by omega)
      have e : n=(n-1)+1 := by omega
      have e' : n-32=(n-1-32)+1 := by omega
      unfold tailIneq at q ⊢
      rw [e',Nat.pow_succ 343 (n-1-32),Nat.pow_succ 375 (n-1-32)]
      have r' : (21*n)^3*343≤(21*(n-1))^3*375 := by simpa only [← e] using r
      calc
        (21*n)^3*(343^(n-1-32)*343) = ((21*n)^3*343)*343^(n-1-32) := by ac_rfl
        _ ≤ ((21*(n-1))^3*375)*343^(n-1-32) := Nat.mul_le_mul_right _ r'
        _ = ((21*(n-1))^3*343^(n-1-32))*375 := by ac_rfl
        _ < (34^3*375^(n-1-32))*375 := Nat.mul_lt_mul_of_pos_right q (by decide)
        _ = 34^3*(375^(n-1-32)*375) := by ac_rfl

-- Cross-multiplied rational bounds used in the sharper good-cut margin.
theorem wide_side_error : 8*25*24 < 5*27*36 := by decide

theorem narrow_side_error :
    108*(607*25*(3^13*36)+4*25*(338*27*36)) < 5*(338*27*36)*(3^13*36) := by decide

theorem arm_lower_coeff : 16*72*26 < 9*71*47 := by decide

theorem full_join_losing_13 (k : Nat) (hk : 1≤k) :
    517*3^k+66*k+43 < 529*3^k+66*k+31 := by
  have h := Nat.pow_le_pow_right (n:=3) (by decide) hk
  omega

theorem full_join_losing_23 (k : Nat) :
    1081*3^k+66*k+63 < 1089*3^k+66*k+123 := by omega

theorem full_join_losing_33 (k : Nat) :
    2209*3^k+66*k+95 < 2277*3^k+66*k+143 := by omega

#print axioms C_add3
#print axioms wide_gap
#print axioms comps_cover
#print axioms small_table
#print axioms prefix_gap
#print axioms boundary_gap
#print axioms equality_taper
#print axioms ratio_step
#print axioms tail_threshold
#print axioms wide_side_error
#print axioms narrow_side_error
#print axioms arm_lower_coeff
#print axioms full_join_losing_13
#print axioms full_join_losing_23
#print axioms full_join_losing_33
end Geo57Tail
