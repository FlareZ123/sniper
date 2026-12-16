import Std
open Lean.Grind
namespace Geodesic29
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Three-step induction for the integer-break estimate.
theorem part_cube (a : Nat) : a^3 <= 3^a := by
  induction a using Nat.strongRecOn with
  | ind a ih =>
    by_cases h : a < 4
    · have hh : a=0 ∨ a=1 ∨ a=2 ∨ a=3 := by omega
      rcases hh with h|h|h|h <;> subst a <;> decide
    · have h' : (a-3)^3 <= 3^(a-3) := ih (a-3) (by omega)
      by_cases hsmall : a < 5
      · have : a=4 := by omega
        subst a
        decide
      · have hlin : a <= 3*(a-3) := by omega
        have hpow := Nat.pow_le_pow_left hlin 3
        have he : a-3+3=a := by omega
        calc
          a^3 <= (3*(a-3))^3 := hpow
          _ = 27*(a-3)^3 := by rw [Nat.mul_pow]
          _ <= 27*3^(a-3) := Nat.mul_le_mul_left 27 h'
          _ = 3^a := by rw [<-he,Nat.pow_add]; grind

-- Rational lower approximation to four times 3^(m/3), scaled by 100.
def cap (m : Nat) : Nat :=
  ([400,576,830][m%3]?.getD 0) * 3^(m/3)

@[simp] theorem cap_add3 (m : Nat) : cap (m+3) = 3*cap m := by
  unfold cap
  have hm : (m+3)%3=m%3 := by omega
  have hd : (m+3)/3=m/3+1 := by omega
  rw [hm,hd,Nat.pow_succ]
  grind

theorem cap_bound_cube (m : Nat) : cap m ^ 3 <= 400^3 * 3^m := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases h : m<3
    · have hh : m=0 ∨ m=1 ∨ m=2 := by omega
      rcases hh with h|h|h <;> subst m <;> decide
    · have he : m-3+3=m := by omega
      have hh := ih (m-3) (by omega)
      calc
        cap m ^ 3 = 27 * cap (m-3)^3 := by
          have hcap : cap m = 3*cap (m-3) := by
            simpa only [he] using cap_add3 (m-3)
          rw [hcap,Nat.mul_pow]
        _ <= 27*(400^3*3^(m-3)) := Nat.mul_le_mul_left 27 hh
        _ = 400^3*3^m := by
          have hpow : 3^m=3^(m-3)*27 := by
            simpa only [he] using (Nat.pow_add 3 (m-3) 3)
          rw [hpow]
          grind


-- If the multiplicative inequality holds on the three residue representatives,
-- it holds for every budget t.
theorem cap_residue (a : Nat) (h : ∀ t, t<3 → a*cap t <= cap (t+a)) :
    ∀ t, a*cap t <= cap (t+a) := by
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases ht : t<3
    · exact h t ht
    · have h1 : t-3+3=t := by omega
      have h2 : t-3+a+3=t+a := by omega
      have h3 : cap t=3*cap (t-3) := by simpa only [h1] using cap_add3 (t-3)
      have h4 : cap (t+a)=3*cap (t-3+a) := by simpa only [h2] using cap_add3 (t-3+a)
      have hh := Nat.mul_le_mul_left 3 (ih (t-3) (by omega))
      rw [h3,h4]
      grind

theorem cap_mul (a : Nat) (ha : 3<=a) (t : Nat) : a*cap t <= cap (t+a) := by
  induction a using Nat.strongRecOn with
  | ind a ih =>
    by_cases h : a<6
    · have hh : a=3 ∨ a=4 ∨ a=5 := by omega
      rcases hh with h|h|h <;> subst a <;> apply cap_residue <;> intro t ht <;>
        have ht' : t=0 ∨ t=1 ∨ t=2 := by omega
      all_goals rcases ht' with h|h|h <;> subst t <;> decide
    · have hlin : a<=3*(a-3) := by omega
      have hh := ih (a-3) (by omega) (by omega)
      have he : t+(a-3)+3=t+a := by omega
      have hcap : cap (t+a)=3*cap (t+(a-3)) := by simpa only [he] using cap_add3 (t+(a-3))
      rw [hcap]
      calc
        a*cap t <= (3*(a-3))*cap t := Nat.mul_le_mul_right _ hlin
        _ = 3*((a-3)*cap t) := by grind
        _ <= 3*cap (t+(a-3)) := Nat.mul_le_mul_left _ hh

theorem cap_inc1 (t : Nat) (ht : 1<=t) : cap t+200<=cap (t+1) := by
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases h : t<4
    · have hh : t=1 ∨ t=2 ∨ t=3 := by omega
      rcases hh with h|h|h <;> subst t <;> decide
    · have h1 : t-3+3=t := by omega
      have h2 : t-3+1+3=t+1 := by omega
      have h3 : cap t=3*cap (t-3) := by simpa only [h1] using cap_add3 (t-3)
      have h4 : cap (t+1)=3*cap (t-3+1) := by simpa only [h2] using cap_add3 (t-3+1)
      have hh := ih (t-3) (by omega) (by omega)
      rw [h3,h4]
      omega

theorem cap_inc2 (t : Nat) (ht : 4<=t) : 2*cap t+100<=cap (t+2) := by
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases h : t<7
    · have hh : t=4 ∨ t=5 ∨ t=6 := by omega
      rcases hh with h|h|h <;> subst t <;> decide
    · have h1 : t-3+3=t := by omega
      have h2 : t-3+2+3=t+2 := by omega
      have h3 : cap t=3*cap (t-3) := by simpa only [h1] using cap_add3 (t-3)
      have h4 : cap (t+2)=3*cap (t-3+2) := by simpa only [h2] using cap_add3 (t-3+2)
      have hh := ih (t-3) (by omega) (by omega)
      rw [h3,h4]
      omega

def capS (t : Nat) : Nat :=
  if t=0 then 300 else if t=1 then 500 else if t=2 then 700 else if t=3 then 1100 else cap t

theorem capS_le (t : Nat) : capS t<=cap t := by
  unfold capS
  split <;> rename_i h
  · subst t; decide
  · split <;> rename_i h
    · subst t; decide
    · split <;> rename_i h
      · subst t; decide
      · split <;> rename_i h
        · subst t; decide
        · exact Nat.le_refl _

theorem capS_large (t : Nat) (h : 4<=t) : capS t=cap t := by
  simp [capS,show t≠0 by omega,show t≠1 by omega,show t≠2 by omega,show t≠3 by omega]

theorem capS_inc1 (t : Nat) : capS t+200<=capS (t+1) := by
  by_cases h : t<4
  · have hh : t=0 ∨ t=1 ∨ t=2 ∨ t=3 := by omega
    rcases hh with h|h|h|h <;> subst t <;> decide
  · rw [capS_large t (by omega),capS_large (t+1) (by omega)]
    exact cap_inc1 t (by omega)

theorem capS_inc2 (t : Nat) : 2*capS t+100<=capS (t+2) := by
  by_cases h : t<4
  · have hh : t=0 ∨ t=1 ∨ t=2 ∨ t=3 := by omega
    rcases hh with h|h|h|h <;> subst t <;> decide
  · rw [capS_large t (by omega),capS_large (t+2) (by omega)]
    exact cap_inc2 t (by omega)

theorem capS_mul (a t : Nat) (ha : 3<=a) : a*capS t<=capS (t+a) := by
  by_cases h : t+a<4
  · have ht : t=0 := by omega
    have ha' : a=3 := by omega
    subst t;subst a;decide
  · rw [capS_large (t+a) (by omega)]
    exact Nat.le_trans (Nat.mul_le_mul_left _ (capS_le t)) (cap_mul a ha t)

-- 1 plus the sum of the successive prefix products of a layer sequence.
def pref : List Nat → Nat
  | [] => 1
  | a::xs => 1+a*pref xs

theorem pref_cap (xs : List Nat) (h : ∀ a ∈ xs, 0<a) :
    200*pref xs+100<=capS xs.sum := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    have ha := h a (by simp)
    have htail := ih (fun b hb => h b (by simp [hb]))
    simp only [pref,List.sum_cons]
    rw [Nat.add_comm a xs.sum]
    by_cases h1 : a=1
    · subst a
      have hh := capS_inc1 xs.sum
      omega
    · by_cases h2 : a=2
      · subst a
        have hh := capS_inc2 xs.sum
        omega
      · have hh := capS_mul a xs.sum (by omega)
        have hmul := Nat.mul_le_mul_left a htail
        have he : 200*(1+a*pref xs)+100 <= a*(200*pref xs+100) := by
          have h3 : 300<=100*a := by omega
          grind
        exact Nat.le_trans he (Nat.le_trans hmul hh)

theorem prefix_cube (xs : List Nat) (h : ∀ a∈xs,0<a) :
    (pref xs)^3 <= 8*3^xs.sum := by
  have h1 := Nat.le_trans (pref_cap xs h) (capS_le xs.sum)
  have h2 : 200*pref xs <= cap xs.sum := by omega
  have h3 := Nat.pow_le_pow_left h2 3
  rw [Nat.mul_pow] at h3
  have h4 := Nat.le_trans h3 (cap_bound_cube xs.sum)
  simp only [Nat.reducePow] at h4
  omega

#print axioms part_cube
#print axioms prefix_cube

-- Binomial(d,2) <= (5/3)*3^(d/3), in integral cubed form.
theorem pair_cube (d : Nat) : (3*d*(d-1))^3 <= 1000*3^d := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    by_cases h : d<8
    · have hh : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 ∨ d=6 ∨ d=7 := by omega
      rcases hh with h|h|h|h|h|h|h|h <;> subst d <;> decide
    · let t := d-3
      have ht : 5<=t := by omega
      have hd : d=t+3 := by omega
      have hlin : (t+3)*(t+2)<=3*t*(t-1) := by
        have he : t=(t-5)+5 := by omega
        have hf : t-1=(t-5)+4 := by omega
        have hg : (t+3)*(t+2) <= 3*t*(t-1) := by
          rw [hf,he]
          grind
        exact hg
      have hlin' : 3*d*(d-1)<=3*(3*t*(t-1)) := by
        rw [hd]
        have h1 : t+3-1=t+2 := by omega
        rw [h1]
        have hmul := Nat.mul_le_mul_left 3 hlin
        grind
      have hpow := Nat.pow_le_pow_left hlin' 3
      have hrec := ih t (by omega)
      calc
        (3*d*(d-1))^3 <= (3*(3*t*(t-1)))^3 := hpow
        _ = 27*(3*t*(t-1))^3 := by rw [Nat.mul_pow]
        _ <= 27*(1000*3^t) := Nat.mul_le_mul_left 27 hrec
        _ = 1000*3^d := by rw [hd,Nat.pow_add]; grind

-- d^2 <= (81/20)*3^(d/3), in integral cubed form.
theorem deg_cube (d : Nat) : (20*d^2)^3 <= 81^3*3^d := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    by_cases h : d<8
    · have hh : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 ∨ d=6 ∨ d=7 := by omega
      rcases hh with h|h|h|h|h|h|h|h <;> subst d <;> decide
    · let t:=d-3
      have ht : 5<=t := by omega
      have hd : d=t+3 := by omega
      have hlin : (t+3)^2<=3*t^2 := by
        have he : t=(t-5)+5 := by omega
        rw [he]
        grind
      have hlin' : 20*d^2<=3*(20*t^2) := by
        rw [hd]
        have hh := Nat.mul_le_mul_left 20 hlin
        grind
      calc
        (20*d^2)^3 <= (3*(20*t^2))^3 := Nat.pow_le_pow_left hlin' 3
        _ = 27*(20*t^2)^3 := by rw [Nat.mul_pow]
        _ <= 27*(81^3*3^t) := Nat.mul_le_mul_left 27 (ih t (by omega))
        _ = 81^3*3^d := by rw [hd,Nat.pow_add]; grind

-- The literal distance separation underlying the two-arm argument.
-- A vertex at distance k from the root, whose arm runs through a but
-- whose opposite arm runs through b, must satisfy this region predicate.
def Region {V : Type} (dist : V → V → Nat) (v a b x : V) : Prop :=
  dist a x+1=dist v x ∧ dist b x=dist v x+1

theorem regions_disjoint {V : Type} (dist : V→V→Nat) (v a b x : V) :
    ¬(Region dist v a b x ∧ Region dist v b a x) := by
  unfold Region; omega

theorem arm_region {V : Type} (dist : V→V→Nat) (v a b x : V) (k : Nat)
    (hv : dist v x=k) (ha : dist a x+1=k) (hb : dist b x=k+1) : Region dist v a b x := by
  exact ⟨ha.trans hv.symm,hb.trans (congrArg (·+1) hv.symm)⟩

theorem neighbor_unique {V : Type} (dist : V→V→Nat) (v a b x : V)
    (hzero : ∀ p q, dist p q=0 → p=q) (hx : dist v x=1)
    (h : Region dist v a b x) : x=a := by
  have hax : dist a x=0 := by have h1:=h.1; omega
  exact (hzero a x hax).symm

#print axioms pair_cube
#print axioms deg_cube
#print axioms regions_disjoint
#print axioms arm_region
#print axioms neighbor_unique
end Geodesic29
