import Std
import EuclidPreserve72
import Euclid72

namespace EuclidSource72
open EuclidKernel72 EuclidAllocation72 EuclidPreserve72
set_option maxHeartbeats 0
set_option maxRecDepth 20000

-- Convolution and the exact binomial coefficient identity for substitution.
def conv (a b : Nat→Rat) (r : Nat) : Rat := RS (r+1) (fun u=>a u*b (r-u))
def KC (u v : Nat) (r : Int) : Rat := RS (r.toNat+1) (fun i=>kr u (i:Int)*kr v (r-(i:Int)))

theorem KC_negative (u v : Nat) (r : Int) (hr : r<0) : KC u v r=0 := by
  unfold KC
  rw [RS_congr _ _ (fun _=>0)]
  · exact RS_zero _
  · intro i hi
    rw [kr_zero v _ (Or.inl (by omega))]
    grind

theorem KC_extend (u v : Nat) (r z : Int) (hz : z≤r) :
    RS (r.toNat+1) (fun i=>kr u (i:Int)*kr v (z-(i:Int)))=KC u v z := by
  unfold KC
  apply RS_trunc
  · omega
  · intro j hj
    rw [kr_zero v _ (Or.inl (by omega))]
    grind

theorem kr0 (r : Int) : kr 0 r=if r=0 then 1 else 0 := by
  unfold kr
  by_cases h : r=0
  · rw [ite_eq_left h,h]
    decide +kernel
  · rw [ite_eq_right h,K_zero 0 r (by omega)]
    rfl

theorem KC_kernel (u v : Nat) (r : Int) : KC u v r=kr (u+v) r := by
  induction v generalizing r with
  | zero =>
    by_cases hr : r<0
    · rw [KC_negative u 0 r hr,kr_zero (u+0) r (Or.inl (by omega))]
    · unfold KC
      rw [RS_single (r.toNat+1) r.toNat _ (by omega)]
      · rw [show (r.toNat:Int)=r by omega,show r-r=0 by omega,kr0,ite_eq_left rfl]
        simp only [Nat.add_zero,Rat.mul_one]
      · intro t ht hn
        rw [kr0,ite_eq_right (by omega)]
        grind
  | succ v ih =>
    unfold KC
    have H : RS (r.toNat+1) (fun i=>kr u (i:Int)*kr (v+1) (r-(i:Int)))=RS (r.toNat+1) (fun i=>kr u (i:Int)*kr v ((r-1)-(i:Int))+kr u (i:Int)*kr v ((r-2)-(i:Int))) := by
      apply RS_congr
      intro i hi
      rw [kr_step v,show r-(i:Int)-1=r-1-(i:Int) by omega,show r-(i:Int)-2=r-2-(i:Int) by omega]
      grind
    rw [H,RS_add,KC_extend u v r (r-1) (by omega),KC_extend u v r (r-2) (by omega),ih,ih]
    rw [show u+(v+1)=u+v+1 by omega,kr_step]

theorem RS_comm (m k : Nat) (f : Nat→Nat→Rat) :
    RS m (fun u=>RS k (f u))=RS k (fun v=>RS m (fun u=>f u v)) := by
  induction m with
  | zero =>
    change 0=RS k (fun _=>0)
    rw [RS_zero]
  | succ m ih =>
    change RS m (fun u=>RS k (f u))+RS k (f m)=RS k (fun v=>RS m (fun u=>f u v)+f m v)
    rw [ih,RS_add]

theorem subst_add (a b : Nat→Rat) : substF (fun r=>a r+b r)=fun r=>substF a r+substF b r := by
  funext r
  unfold substF
  rw [← RS_add]
  apply RS_congr
  intro u hu
  grind

theorem subst_fixed (a : Nat→Rat) (r M : Nat) (hM : r≤M) :
    substF a r=RS (M+1) (fun u=>a u*kr u (r:Int)) := by
  unfold substF
  rw [RS_trunc (M+1) (r+1) _ (by omega) (by
    intro j hj
    rw [kr_zero j (r:Int) (Or.inl (by omega))]
    grind)]

theorem subst_conv_left (a b : Nat→Rat) (r : Nat) :
    substF (conv a b) r=RS (r+1) (fun u=>RS (r+1) (fun v=>a u*b v*kr (u+v) (r:Int))) := by
  unfold substF conv
  have h : RS (r+1) (fun s=>RS (s+1) (fun u=>a u*b (s-u))*kr s (r:Int))=RS (r+1) (fun s=>RS (s+1) (fun u=>a u*b (s-u)*kr (u+(s-u)) (r:Int))) := by
    apply RS_congr
    intro s hs
    have e : RS (s+1) (fun u=>a u*b (s-u))*kr s (r:Int)=kr s (r:Int)*RS (s+1) (fun u=>a u*b (s-u)) := by grind
    rw [e,← RS_mul]
    apply RS_congr
    intro u hu
    rw [show u+(s-u)=s by omega]
    grind
  rw [h,RS_antidiag r (fun u v=>a u*b v*kr (u+v) (r:Int))]
  apply RS_congr
  intro u hu
  rw [RS_trunc (r+1) (r+1-u) _ (by omega) (by
    intro j hj
    rw [kr_zero (u+j) (r:Int) (Or.inl (by omega))]
    grind)]

theorem subst_conv_right (a b : Nat→Rat) (r : Nat) :
    conv (substF a) (substF b) r=RS (r+1) (fun u=>RS (r+1) (fun v=>a u*b v*kr (u+v) (r:Int))) := by
  unfold conv
  have h : RS (r+1) (fun j=>substF a j*substF b (r-j))=RS (r+1) (fun j=>RS (r+1) (fun u=>RS (r+1) (fun v=>a u*b v*(kr u (j:Int)*kr v ((r-j:Nat):Int))))) := by
    apply RS_congr
    intro j hj
    rw [subst_fixed a j r (by omega),subst_fixed b (r-j) r (by omega)]
    have e : RS (r+1) (fun u=>a u*kr u (j:Int))*RS (r+1) (fun v=>b v*kr v ((r-j:Nat):Int)) = RS (r+1) (fun v=>b v*kr v ((r-j:Nat):Int))*RS (r+1) (fun u=>a u*kr u (j:Int)) := by grind
    rw [e,← RS_mul]
    apply RS_congr
    intro u hu
    have e2 : RS (r+1) (fun v=>b v*kr v ((r-j:Nat):Int))*(a u*kr u (j:Int)) = (a u*kr u (j:Int))*RS (r+1) (fun v=>b v*kr v ((r-j:Nat):Int)) := by grind
    rw [e2,← RS_mul]
    apply RS_congr
    intro v hv
    grind
  rw [h,RS_comm (r+1) (r+1) (fun j u=>RS (r+1) (fun v=>a u*b v*(kr u (j:Int)*kr v ((r-j:Nat):Int))))]
  apply RS_congr
  intro u hu
  rw [RS_comm (r+1) (r+1) (fun j v=>a u*b v*(kr u (j:Int)*kr v ((r-j:Nat):Int)))]
  apply RS_congr
  intro v hv
  rw [RS_mul]
  have he : RS (r+1) (fun j=>kr u (j:Int)*kr v ((r-j:Nat):Int))=KC u v (r:Int) := by
    unfold KC
    rw [show (r:Int).toNat=r by omega]
    apply RS_congr
    intro j hj
    rw [show ((r-j:Nat):Int)=(r:Int)-(j:Int) by omega]
  rw [he,KC_kernel]

theorem subst_conv (a b : Nat→Rat) : substF (conv a b)=conv (substF a) (substF b) := by
  funext r
  rw [subst_conv_left,subst_conv_right]

-- Associativity of iteration identifies the substitution and quadratic recurrences.
theorem init_step : substF initF=fun r=>initF r+conv initF initF r := by
  funext r
  by_cases hr : r=0
  · subst r
    decide +kernel
  · have h1 : substF initF r=kr 1 (r:Int) := by
      unfold substF
      rw [RS_single (r+1) 1 _ (by omega)]
      · unfold initF; rw [ite_eq_left rfl]; grind
      · intro j hj hne
        unfold initF; rw [ite_eq_right hne]; grind
    have h2 : conv initF initF r=initF (r-1) := by
      unfold conv
      rw [RS_single (r+1) 1 _ (by omega)]
      · have h : initF 1=1 := by decide +kernel
        rw [h]; grind
      · intro j hj hne
        have h : initF j=0 := by unfold initF; rw [ite_eq_right hne]
        rw [h]; grind
    rw [h1,h2]
    by_cases h : r≤2
    · have h' : r=1 ∨ r=2 := by omega
      rcases h' with rfl|rfl <;> decide +kernel
    · rw [kr_zero 1 (r:Int) (Or.inr (by omega))]
      unfold initF
      rw [ite_eq_right (by omega),ite_eq_right (by omega)]
      grind

theorem iter_quadratic (t : Nat) : iterF (t+1)=fun r=>iterF t r+conv (iterF t) (iterF t) r := by
  induction t with
  | zero => exact init_step
  | succ t ih =>
    change substF (iterF (t+1))=fun r=>substF (iterF t) r+conv (substF (iterF t)) (substF (iterF t)) r
    rw [ih,subst_add,subst_conv]

theorem RS_nat_list (m : Nat) (f : Nat→Nat) : RS m (fun t=>(f t:Rat))=(((List.range m).map f).sum:Rat) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [RS,ih,List.range_succ,List.map_append,List.sum_append]
    simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,Nat.add_zero,Rat.natCast_add]

theorem source_coeff_eq (t r : Nat) : (Euclid72.fcoeff t r:Rat)=iterF t r := by
  induction t generalizing r with
  | zero =>
    unfold Euclid72.fcoeff iterF initF
    split <;> rfl
  | succ t ih =>
    rw [Euclid72.fcoeff,iter_quadratic,Rat.natCast_add,ih]
    unfold conv
    rw [← RS_nat_list]
    congr 1
    apply RS_congr
    intro u hu
    rw [Rat.natCast_mul,ih,ih]

theorem iter_one (t : Nat) : iterF t 1=1 := by
  induction t with
  | zero => decide +kernel
  | succ t ih =>
    change substF (iterF t) 1=1
    rw [(subst_first (iterF t) (iter_cone t).2.1).1,ih]

-- Exact literal original coefficient sequence, including the constant one.
theorem all_index_LC_source (t j : Nat) (hj : 1≤j) (hj' : j<2^t) :
    Euclid72.fcoeff t j*Euclid72.fcoeff t (j+2)<Euclid72.fcoeff t (j+1)*Euclid72.fcoeff t (j+1) := by
  have H := iter_strict_LC t j hj hj'
  rw [← source_coeff_eq t j,← source_coeff_eq t (j+1),← source_coeff_eq t (j+2)] at H
  have hpow : ((Euclid72.fcoeff t (j+1):Nat):Rat)^2=((Euclid72.fcoeff t (j+1):Nat):Rat)*((Euclid72.fcoeff t (j+1):Nat):Rat) := by grind
  rw [hpow,← Rat.natCast_mul,← Rat.natCast_mul] at H
  exact Rat.natCast_lt_natCast.mp H

theorem original_unimodality : Euclid72.OriginalConjecture := by
  intro t
  let d := 2^t
  have hd : 1≤d := (iter_cone t).1
  apply Euclid72.bridge (Euclid72.ecoeff t) d 1 d (by omega) (by omega)
  · intro j hj
    by_cases h : j=0
    · subst j; simp [Euclid72.ecoeff]
    · have H := (iter_cone t).2.2.1 j (by omega) hj
      rw [← source_coeff_eq] at H
      unfold Euclid72.ecoeff
      rw [ite_eq_right h]
      exact Rat.natCast_pos.mp H
  · intro j hj
    have he : j=0 := by omega
    subst j
    have H := iter_one t
    rw [← source_coeff_eq] at H
    have h1 : Euclid72.fcoeff t 1=1 := Rat.natCast_inj.mp H
    unfold Euclid72.ecoeff
    simp [h1]
  · intro j hj hj'; omega
  · intro j hj hj'
    have H := all_index_LC_source t (j-1) (by omega) (by omega)
    rw [show j-1+1=j by omega,show j-1+2=j+1 by omega] at H
    unfold Euclid72.ecoeff
    rw [ite_eq_right (by omega),ite_eq_right (by omega),ite_eq_right (by omega)]
    omega

#print axioms KC_kernel
#print axioms subst_conv
#print axioms iter_quadratic
#print axioms source_coeff_eq
#print axioms all_index_LC_source
#print axioms original_unimodality
end EuclidSource72
