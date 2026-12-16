import Std

namespace SubcubicMetric27

-- The directed height increments of every core walk are +1 or -1.
theorem step_bound (xs : List Int)
    (ok : ∀ x ∈ xs, x = 1 ∨ x = -1) : xs.sum ≤ (xs.length : Int) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := ok x (by simp)
    have ht : ∀ y ∈ xs, y = 1 ∨ y = -1 := by
      intro y hy
      exact ok y (by simp [hy])
    have hb := ih ht
    simp only [List.sum_cons, List.length_cons]
    omega

theorem monotone_height_equality (xs : List Int)
    (ok : ∀ x ∈ xs, x = 1 ∨ x = -1)
    (eq : xs.sum = (xs.length : Int)) : ∀ x ∈ xs, x = 1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := ok x (by simp)
    have ht : ∀ y ∈ xs, y = 1 ∨ y = -1 := by
      intro y hy
      exact ok y (by simp [hy])
    have hb := step_bound xs ht
    simp only [List.sum_cons, List.length_cons] at eq
    have hx1 : x = 1 := by omega
    have he : xs.sum = (xs.length : Int) := by omega
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with h | h
    · omega
    · exact ih ht he y h

theorem step_parity (xs : List Int)
    (ok : ∀ x ∈ xs, x = 1 ∨ x = -1) : xs.sum % 2 = (xs.length : Int) % 2 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := ok x (by simp)
    have ht : ∀ y ∈ xs, y = 1 ∨ y = -1 := by
      intro y hy
      exact ok y (by simp [hy])
    have he := ih ht
    simp only [List.sum_cons, List.length_cons]
    omega

-- Exact inequalities for the construction's common cutoffs.
theorem constants (R W a T U Hs K H0 L M A : Int)
    (hr : R ≥ 1) (hw : W ≥ 2)
    (ha : a=R+1) (ht : T=a+1) (hu : U=T+W+1) (hs : Hs=a+W+1)
    (hk : K=a+2*W+4) (hh : H0=K+R+1) (hl : L=2*(W+1))
    (hm : M=H0+U+L+2) (hb : A=M-K) :
    U < K ∧ K < H0 ∧ H0 < M ∧ U < A ∧ R+1 < A ∧
    Hs+W < K ∧ 2*(A-U)>L ∧ 2*(M-H0-U)>L := by omega

theorem low_base_route (h A M K lam : Int)
    (ha : A=M-K) (hh : h≤K) (hl : lam≥0) :
    h+A-2*lam ≤ 2*M-h-A := by omega

theorem low_root_route (h R A M K lam : Int)
    (ha : A=M-K) (hh : h≤K) (hr : A>R) (hl : lam≥0) :
    h+R-2*lam < 2*M-h-R := by omega

theorem different_color_exit (h H0 B L M Mstar : Int)
    (hh : h≤H0) (hm : M=H0+B+L+2) (hl : L≥0) :
    Mstar+h+L < 2*M+Mstar-h-2*B := by omega

theorem upper_component_exit (h A B L Mstar : Int)
    (hh : h≥Mstar) (ha : 2*(A-B)>L) :
    L+Mstar-A < h+A-2*B := by omega

theorem high_arm_lower_entry (h A M K R H0 : Int)
    (ha : A=M-K) (hc : H0=K+R+1) (hh : h>H0) :
    2*M-A-h+2 < h+A-2*R := by omega

theorem high_arm_wrong_port (h b B M A : Int)
    (hb : b≤B) (hh : h>B+1) :
    2*M-A-h+2 < h-b+M-b+M-A := by omega

theorem high_port_lower_entry (M A R : Int) (ha : A>R+1) :
    M-A+2 < M+A-2*R := by omega

theorem hair_confinement (a W K p q : Int)
    (hk : K=a+2*W+4) (hp : p≤a+W+1) (hq : q≤p+W) : q<K := by omega

theorem sign_equal_height (a h w : Int) (hh : h>a) (hw : w>0) :
    max h (a-w) > max a (h-w) := by omega

theorem sign_bad_shadow (a Hs u : Int) (hu : u>0) (hh : Hs>a) :
    max a (Hs+u) = max (Hs+u) (a+u) := by omega

theorem sign_no_higher (a Hs w q : Int) (hw : w>0) (hh : Hs>a+w) (hq : q>Hs) :
    max a (Hs-w) ≠ max q (a-w) ∧ max a (Hs-w) ≠ max a (q-w) := by omega

theorem pair_shadow (a T d wi wj q : Int)
    (ht : T>a) (hd : d>0) :
    (max a (q-wi)=T+d ∧ max a (q-wj)=T) ↔
    (d=wj-wi ∧ q=T+wj) := by omega

theorem pair_shadow_bounds (a T U W wi wj d q : Int)
    (ht : T=a+1) (hu : U=T+W+1) (hw : 0<wi ∧ wi≤W ∧ 0<wj ∧ wj≤W)
    (hd : d=wj-wi ∧ d>0) (hq : q=T+wj) :
    a<q ∧ q<U ∧ q-(T+d)=wi ∧ 0<q-(T+d) ∧ q-(T+d)≤W := by omega

theorem pair_arm_exclusion (a T U W wj h : Int)
    (hu : U=T+W+1) (hw : wj≤W) (hh : h≥U) :
    max a (U-wj)>T ∧ max a (h-wj)>T := by omega

theorem selector_copy_separation (L z w : Int)
    (hz : 0<z ∧ z<L) (hw : 0<w ∧ w<L) :
    max (z-w) (w-z) < min (z+w) (2*L-z-w) := by omega

theorem cycle_count (k m real lowerMerge selectors : Int)
    (hr : real=2*k+4*(k+m)) (hm : lowerMerge=2*real-2*(k+1))
    (hs : selectors=2*(k+1)) :
    lowerMerge+selectors=12*k+8*m := by omega

theorem forced_budget (B k f s extra : Nat)
    (hf : B≤f) (hs : k≤s) (hb : f+s+extra≤B+k) :
    f=B ∧ s=k ∧ extra=0 := by omega

#print axioms step_bound
#print axioms monotone_height_equality
#print axioms step_parity
#print axioms constants
#print axioms low_base_route
#print axioms low_root_route
#print axioms different_color_exit
#print axioms upper_component_exit
#print axioms high_arm_lower_entry
#print axioms high_arm_wrong_port
#print axioms high_port_lower_entry
#print axioms hair_confinement
#print axioms sign_equal_height
#print axioms sign_bad_shadow
#print axioms sign_no_higher
#print axioms pair_shadow
#print axioms pair_shadow_bounds
#print axioms pair_arm_exclusion
#print axioms selector_copy_separation
#print axioms cycle_count
#print axioms forced_budget
end SubcubicMetric27
