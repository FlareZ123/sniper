import SparseMoment70

namespace SparseCount70
open SparseInterval70 SparseGeometry70 SparsePrefix70 SparseProjection70 SparseChunk70 SparseMoment70
open SparseOscillation70 (dist)

theorem flag_nonneg (x c eps : Rat) : 0≤flag x c eps := by unfold flag; split <;> grind

theorem flag_le_one (x c eps : Rat) : flag x c eps≤1 := by unfold flag; split <;> grind

theorem flag_mono (x c e d t : Rat) (h : d*t≤e*c) : flag x c e≤flag x t d := by
  unfold flag; split <;> split <;> grind

theorem square_nonneg (x : Rat) : 0≤x*x := by
  by_cases hx : 0≤x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0≤ -x := by grind
    have h := Rat.mul_nonneg hn hn
    grind

theorem pow_ge_one (x : Rat) (hx : 1≤x) (k : Nat) : 1≤x^k := by
  induction k with
  | zero => rw [Rat.pow_zero]; grind
  | succ k ih =>
    rw [Rat.pow_succ]
    have hp := Rat.mul_le_mul_of_nonneg_right ih (show 0≤x by grind)
    grind

/-- Finite second-moment counting lemma, avoiding square roots. -/
theorem heavy_from_moment (g : Nat → Rat) (R : Nat) (P : Rat)
    (hR : 0<R) (hg : ∀ i, 0≤g i) (hT : 0<mass g 0 R)
    (hm : (R:Rat)*mass (fun j => g j*g j) 0 R≤P*mass g 0 R*mass g 0 R) :
    (R:Rat)≤4*P*mass (fun j => flag (g j) (mass g 0 R/(R:Rat)) (1/2)) 0 R := by
  let T := mass g 0 R
  let c := T/(R:Rat)
  let b := fun j => flag (g j) c (1/2)
  let C := mass b 0 R
  let A := mass (fun j => b j*g j) 0 R
  let B := mass (fun j => b j*(g j*g j)) 0 R
  let E := mass (fun j => g j*g j) 0 R
  have hTR := hT
  change 0<T at hTR
  have hRc : (R:Rat)*c=T := mean_mul T R hR
  have hc : 0≤c := div_nonneg T (R:Rat) (by grind) (Rat.natCast_pos.mpr hR)
  have hb : ∀ j, 0≤b j := fun j => flag_nonneg (g j) c (1/2)
  have hC : 0≤C := mass_nonneg b 0 R hb
  have hpoint : ∀ j, g j≤b j*g j+c/2 := by
    intro j; dsimp [b]; unfold flag; split <;> grind
  have hsum := mass_mono g (fun j => b j*g j+c/2) 0 R (fun j _ _ => hpoint j)
  rw [mass_plus,mass_const] at hsum
  change T≤A+(R:Rat)*(c/2) at hsum
  have hA : T/2≤A := by grind
  have hApos : 0<A := by grind
  have hbound := mass_mono (fun j => b j*g j) (fun j => T*b j) 0 R (by
    intro j _ hj
    have hj' : j<R := by omega
    have hsub := mass_subset g 0 j 1 R hg (by omega)
    simp only [Nat.zero_add,mass] at hsub
    change 0+g (j+0)≤T at hsub
    simp only [Nat.add_zero] at hsub
    have hm := Rat.mul_le_mul_of_nonneg_left hsub (hb j)
    grind)
  rw [mass_scale] at hbound
  change A≤T*C at hbound
  have hCpos : 0<C := by
    by_cases hn : 0<C
    · exact hn
    · have he : C=0 := by grind
      rw [he] at hbound; grind
  have hB : B≤E := by
    apply mass_mono _ _ 0 R
    intro j _ _
    have hh := Rat.mul_le_mul_of_nonneg_right (flag_le_one (g j) c (1/2)) (square_nonneg (g j))
    change b j*(g j*g j)≤1*(g j*g j) at hh
    grind
  have hsq := mass_nonneg (fun j => b j*((C*g j-A)*(C*g j-A))) 0 R
    (fun j => Rat.mul_nonneg (hb j) (square_nonneg (C*g j-A)))
  have hident : (fun j => b j*((C*g j-A)*(C*g j-A))) =
      (fun j => C*C*(b j*(g j*g j)) - 2*C*A*(b j*g j) + A*A*b j) := by
    funext j; grind
  rw [hident,mass_plus,mass_minus,mass_scale,mass_scale,mass_scale] at hsq
  change 0≤C*C*B-2*C*A*A+A*A*C at hsq
  have hcan : C*(A*A)≤C*(C*B) := by grind
  have hCauchy := Rat.le_of_mul_le_mul_left hcan hCpos
  have hCE := Rat.mul_le_mul_of_nonneg_left hB hC
  have hquarter : T*T/4≤A*A := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hA (show 0≤T/2 by grind)
    have h2 := Rat.mul_le_mul_of_nonneg_left hA (show 0≤A by grind)
    grind
  have hCauchy' : T*T/4≤C*E := by grind
  change (R:Rat)*E≤P*T*T at hm
  have hRnon : 0≤(R:Rat) := by have := Rat.natCast_pos.mpr hR; grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hCauchy' hRnon
  have h2 := Rat.mul_le_mul_of_nonneg_left hm hC
  have hTTpos : 0<T*T := Rat.mul_pos hTR hTR
  have hfinal : (R:Rat)*(T*T)≤(4*P*C)*(T*T) := by grind
  exact Rat.le_of_mul_le_mul_right hfinal hTTpos

/-- Count heavy entries in a literal width-one grouping; positive entries
    outside the original domain are not used. -/
theorem heavy_one (f : Nat → Rat) (n m h : Nat) (eps : Rat)
    (hav : Avoids f n m eps) (hb : h+m≤n) :
    eps*(m:Rat)<mass (fun i => flag (f i) (mass f h m/(m:Rat)) eps) h m := by
  have hn := hav h 1 (by decide) (by simpa using hb)
  let g := fun j => f (h+j)
  have he : (fun j => mass f (h+j*1) 1)=g := by
    funext j; simp only [mass,Nat.mul_one,Nat.add_zero,g]; grind
  rw [he] at hn
  unfold Sparse at hn
  have hm := mass_shift f h 0 m
  simp only [Nat.add_zero] at hm
  change mass g 0 m=mass f h m at hm
  rw [hm] at hn
  have hh := mass_shift (fun i => flag (f i) (mass f h m/(m:Rat)) eps) h 0 m
  simp only [Nat.add_zero] at hh
  change mass (fun j => flag (g j) (mass f h m/(m:Rat)) eps) 0 m=mass (fun i => flag (f i) (mass f h m/(m:Rat)) eps) h m at hh
  rw [hh] at hn
  grind

/-- Two successive exact m-groupings give at least an eps² fraction of
    individually heavy leaves, relative to their common parent mean. -/
theorem heavy_two (f : Nat → Rat) (n m h : Nat) (eps : Rat)
    (hm : 0<m) (he : 0<eps) (hav : Avoids f n m eps) (hb : h+m*m≤n) :
    eps*eps*((m*m:Nat):Rat)<mass (fun i => flag (f i) (mass f h (m*m)/((m*m:Nat):Rat)) (eps*eps)) h (m*m) := by
  let T := mass f h (m*m)
  let c := T/((m*m:Nat):Rat)
  let g := fun j => mass f (h+j*m) m
  let b := fun j => flag (g j) (T/(m:Rat)) eps
  let a := fun i => flag (f i) c (eps*eps)
  have hav0 := hav h m hm hb
  have hT : mass g 0 m=T := (mass_grid f h m m).symm
  unfold Sparse at hav0
  change ¬mass (fun j => flag (g j) (mass g 0 m/(m:Rat)) eps) 0 m≤eps*(m:Rat) at hav0
  rw [hT] at hav0
  have hbcount : eps*(m:Rat)<mass b 0 m := by change ¬mass b 0 m≤eps*(m:Rat) at hav0; grind
  have hmp := Rat.natCast_pos.mpr hm
  have hc := mean_mul T (m*m) (Nat.mul_pos hm hm)
  change ((m*m:Nat):Rat)*c=T at hc
  rw [Rat.natCast_mul] at hc
  have hmc := mean_mul T m hm
  have hcenter : (m:Rat)*c=T/(m:Rat) := by
    have h1 : (m:Rat)*((m:Rat)*c)≤(m:Rat)*(T/(m:Rat)) := by grind
    have h2 : (m:Rat)*(T/(m:Rat))≤(m:Rat)*((m:Rat)*c) := by grind
    exact Rat.le_antisymm (Rat.le_of_mul_le_mul_left h1 hmp) (Rat.le_of_mul_le_mul_left h2 hmp)
  have hlocal : ∀ j, j<m → eps*(m:Rat)*b j≤mass a (h+j*m) m := by
    intro j hj
    by_cases hgood : eps*(T/(m:Rat))≤g j
    · have hflag : b j=1 := by simp [b,flag,ite_eq_left hgood]
      rw [hflag]
      have hbnd : h+j*m+m≤n := by
        have hh := Nat.mul_le_mul_right m (show j+1≤m by omega)
        rw [Nat.add_mul,Nat.one_mul] at hh; omega
      have hh := heavy_one f n m (h+j*m) eps hav hbnd
      change eps*(m:Rat)<mass (fun i => flag (f i) (g j/(m:Rat)) eps) (h+j*m) m at hh
      have hgmean := mean_mul (g j) m hm
      have hc' : eps*c≤g j/(m:Rat) := by
        apply Rat.le_of_mul_le_mul_left _ hmp; grind
      have hm' := Rat.mul_le_mul_of_nonneg_left hc' (show 0≤eps by grind)
      have hmon := mass_mono (fun i => flag (f i) (g j/(m:Rat)) eps) a (h+j*m) m (by
        intro i _ _; apply flag_mono; grind)
      grind
    · have hflag : b j=0 := by simp [b,flag,ite_eq_right hgood]
      rw [hflag]
      have hn := mass_nonneg a (h+j*m) m (fun i => flag_nonneg (f i) c (eps*eps))
      grind
  have hs := mass_mono (fun j => (eps*(m:Rat))*b j) (fun j => mass a (h+j*m) m) 0 m
    (fun j _ hj => hlocal j (by omega))
  rw [mass_scale,←mass_grid a h m m] at hs
  have hp := Rat.mul_pos he hmp
  have hstrict := Rat.mul_lt_mul_of_pos_left hbcount hp
  change eps*eps*((m*m:Nat):Rat)<mass a h (m*m)
  rw [Rat.natCast_mul]
  grind

#print axioms heavy_from_moment
#print axioms heavy_two

end SparseCount70
