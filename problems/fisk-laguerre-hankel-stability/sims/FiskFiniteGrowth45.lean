import Std

/-! Exact rational algebra for the finite Fisk Schur-content growth proof.
No external libraries. The analytic/Schur identification remains in prose. -/
namespace FiskFiniteGrowth45
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def factor (t : Rat) : Rat := 1 - t⁻¹

theorem factor_nonneg (a : Rat) (h : 1 ≤ a) : 0 ≤ factor a := by
  have ha : 0 < a := by grind
  have hi : a⁻¹ * a = 1 := Rat.inv_mul_cancel a (Rat.ne_of_gt ha)
  apply Rat.le_of_mul_le_mul_right (c := a) _ ha
  unfold factor
  have he : (1 - a⁻¹) * a = a - 1 := by
    grind
  rw [he]
  grind

theorem factor_mono (a b : Rat) (ha : 1 ≤ a) (hab : a ≤ b) : factor a ≤ factor b := by
  have ha' : 0 < a := by grind
  have hb' : 0 < b := by grind
  have hi : a⁻¹ * a = 1 := Rat.inv_mul_cancel a (Rat.ne_of_gt ha')
  have hj : b⁻¹ * b = 1 := Rat.inv_mul_cancel b (Rat.ne_of_gt hb')
  have he : factor a * (a*b) = a*b-b := by
    unfold factor
    calc
      (1-a⁻¹)*(a*b) = a*b-(a⁻¹*a)*b := by grind
      _ = a*b-b := by simp [hi]
  have hf : factor b * (a*b) = a*b-a := by
    unfold factor
    calc
      (1-b⁻¹)*(a*b) = a*b-a*(b⁻¹*b) := by grind
      _ = a*b-a := by simp [hj]
  apply Rat.le_of_mul_le_mul_right (c := a*b) _ (Rat.mul_pos ha' hb')
  rw [he,hf]
  grind

def prodFactors (l : List Rat) : Rat := (l.map factor).prod

theorem prodFactors_nonneg (l : List Rat) (h : ∀ a ∈ l, (1:Rat) ≤ a) : 0 ≤ prodFactors l := by
  induction l with
  | nil => decide
  | cons a t ih =>
    simp only [prodFactors,List.map_cons,List.prod_cons]
    apply Rat.mul_nonneg (factor_nonneg a (h a (by simp)))
    exact ih (fun x hx => h x (by simp [hx]))

theorem prodFactors_mono (l : List (Rat × Rat))
    (h : ∀ p ∈ l, 1 ≤ p.1 ∧ p.1 ≤ p.2) :
    prodFactors (l.map Prod.fst) ≤ prodFactors (l.map Prod.snd) := by
  induction l with
  | nil => decide
  | cons p t ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ t, 1 ≤ q.1 ∧ q.1 ≤ q.2 := fun q hq => h q (by simp [hq])
    have h₁ := prodFactors_nonneg (t.map Prod.fst) (by
      intro x hx
      obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx
      exact (ht q hq).1)
    have h₂ := factor_nonneg p.2 (Rat.le_trans hp.1 hp.2)
    simp only [List.map_cons,prodFactors,List.prod_cons]
    change factor p.1 * prodFactors (t.map Prod.fst) ≤ factor p.2 * prodFactors (t.map Prod.snd)
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right (factor_mono p.1 p.2 hp.1 hp.2) h₁)
      (Rat.mul_le_mul_of_nonneg_left (ih ht) h₂)

-- A finite sum of nonnegative weights times growth factors is bounded by the
-- common growth cap times total weight.
def weightSum (l : List (Rat × Rat)) : Rat := (l.map Prod.fst).sum
def grownSum (l : List (Rat × Rat)) : Rat := (l.map (fun p => p.1 * p.2)).sum

theorem weighted_growth_le (l : List (Rat × Rat)) (B : Rat)
    (h : ∀ p ∈ l, 0 ≤ p.1 ∧ p.2 ≤ B) : grownSum l ≤ B * weightSum l := by
  induction l with
  | nil => simp [grownSum,weightSum]
  | cons p t ih =>
    have hp := h p (by simp)
    have h₁ := Rat.mul_le_mul_of_nonneg_left hp.2 hp.1
    have h₂ := ih (fun q hq => h q (by simp [hq]))
    simp only [grownSum,weightSum,List.map_cons,List.sum_cons]
    change p.1*p.2 + grownSum t ≤ B*(p.1 + weightSum t)
    rw [Rat.mul_add, Rat.mul_comm B p.1]
    grind

-- The rational-growth cap uses the partial-fraction product at the empty
-- partition, P0=(D-m)/D, and coordinatewise product monotonicity.
theorem direct_growth_cap (D m n P : Rat) (hD : 0 < D) (hnD : 0 ≤ n+D)
    (hP : (D-m)/D ≤ P) : (n+D)*(1-P)-m ≤ m*n/D := by
  have h₁ : 1-P ≤ 1-(D-m)/D := by grind
  have h₂ := Rat.mul_le_mul_of_nonneg_left h₁ hnD
  have h₃ : (n+D)*(1-(D-m)/D)-m = m*n/D := by
    have hI : D⁻¹ * D = 1 := Rat.inv_mul_cancel D (Rat.ne_of_gt hD)
    rw [Rat.div_def, Rat.div_def]
    calc
      (n+D)*(1-(D-m)*D⁻¹)-m = (n+D)*(1-D⁻¹*D+m*D⁻¹)-m := by grind
      _ = (n+D)*(m*D⁻¹)-m := by rw [hI]; grind
      _ = m*n*D⁻¹+m*(D⁻¹*D)-m := by grind
      _ = m*n*D⁻¹ := by rw [hI]; grind
  grind

-- Reciprocal growth: the first two addable-content moments give this
-- scalar expression. The content bound is c <= n-1 for every box.
theorem reciprocal_growth_cap (m n M k C : Rat) (hC : C ≤ (n-1)*k) :
    m*n*M-(2*n-1)*k+2*C ≤ m*n*M-k := by
  have h := Rat.mul_le_mul_of_nonneg_left hC (show (0:Rat) ≤ 2 by decide)
  grind

-- Conversion from an outgoing-growth bound to a first radial coefficient.
theorem first_radial_nonneg (A a b j : Rat) (h : (j+1)*b ≤ A*a) :
    0 ≤ A*a-(j+1)*b := by grind

theorem first_radial_pos (A a b j : Rat) (h : (j+1)*b < A*a) :
    0 < A*a-(j+1)*b := by grind

-- Two-pole partial fractions: this elementary identity drives the induction
-- proving P(z+1)/P(z)=1+sum_i w_i/(z-l_i), without polynomial interpolation.
theorem two_pole (z a b w : Rat) (hza : z ≠ a) (hzb : z ≠ b) (hab : a ≠ b) :
    w/(z-b)*(1+1/(z-a)) =
      w*(1+1/(b-a))/(z-b) + (w/(a-b))/(z-a) := by
  have h1 : z-a ≠ 0 := by grind
  have h2 : z-b ≠ 0 := by grind
  have h3 : b-a ≠ 0 := by grind
  have h4 : a-b ≠ 0 := by grind
  have i1 := Rat.inv_mul_cancel (z-a) h1
  have i2 := Rat.inv_mul_cancel (z-b) h2
  have i3 := Rat.inv_mul_cancel (b-a) h3
  have i4 := Rat.inv_mul_cancel (a-b) h4
  have hD : ((z-a)*(z-b))*((a-b)*(b-a)) ≠ 0 := by
    simp [Rat.mul_eq_zero,h1,h2,h3,h4]
  have hEq : (w/(z-b)*(1+1/(z-a))) * (((z-a)*(z-b))*((a-b)*(b-a))) =
      (w*(1+1/(b-a))/(z-b) + (w/(a-b))/(z-a)) * (((z-a)*(z-b))*((a-b)*(b-a))) := by
    simp only [Rat.div_def,Rat.one_mul]
    grind
  have hEq2 := congrArg (fun t => t * (((z-a)*(z-b))*((a-b)*(b-a)))⁻¹) hEq
  have hI := Rat.mul_inv_cancel (((z-a)*(z-b))*((a-b)*(b-a))) hD
  grind

-- A concrete recursive representation of residues for P(z+1)/P(z).
def pfProduct (l : List Rat) (z : Rat) : Rat := (l.map (fun a => 1+1/(z-a))).prod
def residues : List Rat → List (Rat × Rat)
  | [] => []
  | a::l => (a,pfProduct l a) :: (residues l).map (fun p => (p.1,p.2*(1+1/(p.1-a))))
def pfSum (l : List (Rat × Rat)) (z : Rat) : Rat := (l.map (fun p => p.2/(z-p.1))).sum

theorem residue_keys (l : List Rat) : (residues l).map Prod.fst = l := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp [residues,List.map_map,Function.comp_def,ih]

theorem residue_key_mem {l : List Rat} {p : Rat × Rat} (h : p ∈ residues l) : p.1 ∈ l := by
  rw [← residue_keys l]
  exact List.mem_map.mpr ⟨p,h,rfl⟩

-- Sum the two-pole identity over a finite list of residues.
theorem pfSum_shift (r : List (Rat × Rat)) (z a : Rat) (hza : z ≠ a)
    (h : ∀ p ∈ r, z ≠ p.1 ∧ a ≠ p.1) :
    pfSum r z * (1+1/(z-a)) =
      pfSum (r.map (fun p => (p.1,p.2*(1+1/(p.1-a))))) z + pfSum r a/(z-a) := by
  induction r with
  | nil => simp [pfSum,Rat.div_def,Rat.add_zero]
  | cons p t ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have hp' := two_pole z a p.1 p.2 hza hp.1 hp.2
    simp only [pfSum,List.map_cons,List.sum_cons]
    change (p.2/(z-p.1)+pfSum t z)*(1+1/(z-a)) =
      p.2*(1+1/(p.1-a))/(z-p.1) + pfSum (t.map (fun p => (p.1,p.2*(1+1/(p.1-a))))) z +
        (p.2/(a-p.1)+pfSum t a)/(z-a)
    rw [Rat.add_mul,hp',ht]
    simp only [Rat.div_def]
    grind

theorem pf_identity (l : List Rat) (h : l.Nodup) (z : Rat) (hz : z ∉ l) :
    pfProduct l z = 1+pfSum (residues l) z := by
  induction l generalizing z with
  | nil => simp [pfProduct,pfSum,residues,Rat.add_zero]
  | cons a t ih =>
    have ha : a ∉ t := (List.nodup_cons.mp h).1
    have ht : t.Nodup := (List.nodup_cons.mp h).2
    have hza : z ≠ a := by intro e; exact hz (by simp [e])
    have hzt : z ∉ t := fun e => hz (by simp [e])
    have hz' := ih ht z hzt
    have ha' := ih ht a ha
    have hs := pfSum_shift (residues t) z a hza (by
      intro p hp
      have hm := residue_key_mem hp
      exact ⟨fun e => hzt (e ▸ hm),fun e => ha (e ▸ hm)⟩)
    simp only [pfProduct,residues,pfSum,List.map_cons,List.prod_cons,List.sum_cons]
    change (1+1/(z-a))*pfProduct t z = 1+(pfProduct t a/(z-a)+
      pfSum ((residues t).map (fun p => (p.1,p.2*(1+1/(p.1-a))))) z)
    rw [hz',ha',Rat.mul_comm (1+1/(z-a)),Rat.add_mul,hs]
    simp only [Rat.div_def]
    grind

-- Power sums of the addable-content residues.  These recurrences are exact
-- even when an addable box is forbidden: the corresponding residue is zero.
def moment (r : List (Rat × Rat)) (j : Nat) : Rat := (r.map (fun p => p.2*p.1^j)).sum

def shifted (r : List (Rat × Rat)) (a : Rat) : List (Rat × Rat) :=
  r.map (fun p => (p.1,p.2*(1+1/(p.1-a))))

theorem moment_cons (p : Rat × Rat) (r : List (Rat × Rat)) (j : Nat) :
    moment (p::r) j = p.2*p.1^j+moment r j := rfl

theorem pfSum_cons (p : Rat × Rat) (r : List (Rat × Rat)) (z : Rat) :
    pfSum (p::r) z = p.2/(z-p.1)+pfSum r z := rfl

theorem shifted_cons (p : Rat × Rat) (r : List (Rat × Rat)) (a : Rat) :
    shifted (p::r) a = (p.1,p.2*(1+1/(p.1-a)))::shifted r a := rfl

theorem residues_cons (a : Rat) (l : List Rat) :
    residues (a::l) = (a,pfProduct l a)::shifted (residues l) a := rfl

theorem moment_shift0 (r : List (Rat × Rat)) (a : Rat) (h : ∀ p ∈ r, a ≠ p.1) :
    moment (shifted r a) 0 + pfSum r a = moment r 0 := by
  induction r with
  | nil => simp [moment,shifted,pfSum,Rat.add_zero]
  | cons p t ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have hb : a-p.1 ≠ 0 := by grind
    have hb' : p.1-a ≠ 0 := by grind
    have he : (p.1-a)⁻¹ + (a-p.1)⁻¹ = 0 := by
      have hI := Rat.inv_mul_cancel (a-p.1) hb
      have hJ := Rat.inv_mul_cancel (p.1-a) hb'
      have hK : ((p.1-a)⁻¹+(a-p.1)⁻¹)*(a-p.1)=0 := by grind
      have hh := congrArg (fun x => x*(a-p.1)⁻¹) hK
      grind
    simp only [shifted_cons,moment_cons,pfSum_cons,Rat.pow_zero,Rat.mul_one]
    change p.2*(1+1/(p.1-a)) + moment (shifted t a) 0 +
      (p.2/(a-p.1)+pfSum t a) = p.2+moment t 0
    simp only [Rat.div_def,Rat.one_mul]
    grind

theorem moment_shift1 (r : List (Rat × Rat)) (a : Rat) (h : ∀ p ∈ r, a ≠ p.1) :
    moment (shifted r a) 1 + a*pfSum r a = moment r 1 + moment r 0 := by
  induction r with
  | nil => simp [moment,shifted,pfSum,Rat.add_zero]
  | cons p t ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have hb : a-p.1 ≠ 0 := by grind
    have hb' : p.1-a ≠ 0 := by grind
    have hI := Rat.inv_mul_cancel (a-p.1) hb
    have hJ := Rat.inv_mul_cancel (p.1-a) hb'
    have he : p.1*(p.1-a)⁻¹ + a*(a-p.1)⁻¹ = 1 := by
      have hK : (p.1*(p.1-a)⁻¹+a*(a-p.1)⁻¹)*(a-p.1)=a-p.1 := by grind
      have hh := congrArg (fun x => x*(a-p.1)⁻¹) hK
      grind
    simp only [shifted_cons,moment_cons,pfSum_cons,Rat.pow_one,Rat.pow_zero,Rat.mul_one]
    change p.2*(1+1/(p.1-a))*p.1 + moment (shifted t a) 1 +
      a*(p.2/(a-p.1)+pfSum t a) = p.2*p.1+moment t 1+(p.2+moment t 0)
    simp only [Rat.div_def,Rat.one_mul]
    grind

theorem moment_shift2 (r : List (Rat × Rat)) (a : Rat) (h : ∀ p ∈ r, a ≠ p.1) :
    moment (shifted r a) 2 + a^2*pfSum r a = moment r 2 + moment r 1 + a*moment r 0 := by
  induction r with
  | nil => simp [moment,shifted,pfSum,Rat.add_zero]
  | cons p t ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have hb : a-p.1 ≠ 0 := by grind
    have hb' : p.1-a ≠ 0 := by grind
    have hI := Rat.inv_mul_cancel (a-p.1) hb
    have hJ := Rat.inv_mul_cancel (p.1-a) hb'
    have he : p.1^2*(p.1-a)⁻¹ + a^2*(a-p.1)⁻¹ = a+p.1 := by
      have hK : (p.1^2*(p.1-a)⁻¹+a^2*(a-p.1)⁻¹)*(a-p.1)=(a+p.1)*(a-p.1) := by grind
      have hh := congrArg (fun x => x*(a-p.1)⁻¹) hK
      grind
    simp only [shifted_cons,moment_cons,pfSum_cons,Rat.pow_one,Rat.pow_zero,Rat.mul_one]
    change p.2*(1+1/(p.1-a))*p.1^2 + moment (shifted t a) 2 +
      a^2*(p.2/(a-p.1)+pfSum t a) = p.2*p.1^2+moment t 2+(p.2*p.1+moment t 1)+a*(p.2+moment t 0)
    simp only [Rat.div_def,Rat.one_mul]
    grind

-- The exact universal addable-residue moments, in their inductive form.
theorem residues_moments_cons (a : Rat) (l : List Rat) (h : l.Nodup) (ha : a ∉ l) :
    moment (residues (a::l)) 0 = moment (residues l) 0 + 1 ∧
    moment (residues (a::l)) 1 = moment (residues l) 1 + a + moment (residues l) 0 ∧
    moment (residues (a::l)) 2 = moment (residues l) 2 + a^2 + moment (residues l) 1 + a*moment (residues l) 0 := by
  have hk : ∀ p ∈ residues l, a ≠ p.1 := fun p hp e => ha (e ▸ residue_key_mem hp)
  have h0 := moment_shift0 (residues l) a hk
  have h1 := moment_shift1 (residues l) a hk
  have h2 := moment_shift2 (residues l) a hk
  have hpf := pf_identity l h a ha
  constructor
  · simp only [residues_cons,moment_cons,Rat.pow_zero,Rat.mul_one]
    change pfProduct l a + moment (shifted (residues l) a) 0 = moment (residues l) 0 + 1
    grind
  constructor
  · simp only [residues_cons,moment_cons,Rat.pow_one]
    change pfProduct l a*a + moment (shifted (residues l) a) 1 = moment (residues l) 1+a+moment (residues l) 0
    grind
  · simp only [residues_cons,moment_cons]
    change pfProduct l a*a^2 + moment (shifted (residues l) a) 2 = moment (residues l) 2+a^2+moment (residues l) 1+a*moment (residues l) 0
    grind

-- Closed sums for arbitrary distinct rational nodes.  The length is coerced
-- to Rat; the binomial expressions are polynomials in the length.
theorem residues_moments (l : List Rat) (h : l.Nodup) :
    moment (residues l) 0 = (l.length : Rat) ∧
    moment (residues l) 1 = l.sum + (l.length : Rat)*((l.length : Rat)-1)/2 ∧
    moment (residues l) 2 = (l.map (fun a => a^2)).sum + ((l.length : Rat)-1)*l.sum +
      (l.length : Rat)*((l.length : Rat)-1)*((l.length : Rat)-2)/6 := by
  induction l with
  | nil => simp [moment,residues,List.sum_nil,List.length_nil,Rat.div_def,Rat.add_zero]
  | cons a t ih =>
    have hn := List.nodup_cons.mp h
    have hrec := residues_moments_cons a t hn.2 hn.1
    have ht := ih hn.2
    simp only [List.length_cons,List.sum_cons,List.map_cons,Rat.natCast_add]
    rcases hrec with ⟨h0,h1,h2⟩
    rcases ht with ⟨t0,t1,t2⟩
    rw [h0,h1,h2,t0,t1,t2]
    constructor
    · rfl
    constructor <;> simp only [Rat.div_def] <;> grind

-- The recursive residues agree with the explicit Weyl-dimension quotients.
theorem residue_explicit (l : List Rat) (h : l.Nodup) (p : Rat × Rat) (hp : p ∈ residues l) :
    p.2 = pfProduct (l.erase p.1) p.1 := by
  induction l generalizing p with
  | nil => simp [residues] at hp
  | cons a t ih =>
    have hn := List.nodup_cons.mp h
    rw [residues] at hp
    rcases List.mem_cons.mp hp with he | hm
    · subst p
      simp [List.erase_cons_head]
    · obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hm
      have hqa : a ≠ q.1 := fun e => hn.1 (e ▸ residue_key_mem hq)
      have he := ih hn.2 q hq
      rw [List.erase_cons_tail (by simpa using hqa),pfProduct,List.map_cons,List.prod_cons,he]
      change pfProduct (t.erase q.1) q.1 * (1+1/(q.1-a)) =
        (1+1/(q.1-a))*pfProduct (t.erase q.1) q.1
      exact Rat.mul_comm _ _

-- Telescoping the product at the empty partition.  The zero-factor case d=1
-- is included, since the base has one term rather than an empty product.
def consecutive (d : Rat) : Nat → Rat
  | 0 => factor d
  | m+1 => consecutive d m * factor (d+(m:Rat)+1)

theorem empty_product (d : Rat) (m : Nat) (hd : 1 ≤ d) :
    consecutive d m = (d-1)/(d+(m:Rat)) := by
  induction m with
  | zero =>
    simp [consecutive,factor,Rat.add_zero,Rat.div_def]
    have hd' : d ≠ 0 := by grind
    have hi := Rat.mul_inv_cancel d hd'
    grind
  | succ m ih =>
    rw [consecutive,ih]
    have heCast : ((m+1:Nat):Rat) = (m:Rat)+1 := by rw [Rat.natCast_add]; rfl
    rw [heCast]
    have hAssoc : d+((m:Rat)+1)=d+(m:Rat)+1 := by grind
    rw [hAssoc]
    have hd0 : d+(m:Rat) ≠ 0 := by
      have hn : (0:Rat) ≤ (m:Rat) := by exact_mod_cast Nat.zero_le m
      grind
    have hd1 : d+(m:Rat)+1 ≠ 0 := by
      have hn : (0:Rat) ≤ (m:Rat) := by exact_mod_cast Nat.zero_le m
      grind
    have hI := Rat.mul_inv_cancel (d+(m:Rat)) hd0
    have hJ := Rat.mul_inv_cancel (d+(m:Rat)+1) hd1
    have hE : factor (d+(m:Rat)+1) = (d+(m:Rat))*(d+(m:Rat)+1)⁻¹ := by
      unfold factor
      grind
    rw [hE]
    simp only [Rat.div_def]
    grind

-- A strict coordinate increase gives strict product growth when the other
-- factors are positive.  Used in the proof for every nonempty partition.
theorem factor_pos (a : Rat) (h : 1 < a) : 0 < factor a := by
  have ha : 0 < a := by grind
  have hi := Rat.inv_mul_cancel a (Rat.ne_of_gt ha)
  apply Rat.lt_of_mul_lt_mul_right (c := a) _ (Rat.le_of_lt ha)
  unfold factor
  have he : (1-a⁻¹)*a=a-1 := by grind
  rw [he,Rat.zero_mul]
  grind

theorem factor_strict (a b : Rat) (ha : 1 ≤ a) (hab : a < b) : factor a < factor b := by
  have ha' : 0 < a := by grind
  have hb' : 0 < b := by grind
  have hi := Rat.inv_mul_cancel a (Rat.ne_of_gt ha')
  have hj := Rat.inv_mul_cancel b (Rat.ne_of_gt hb')
  apply Rat.lt_of_mul_lt_mul_right (c:=a*b) _ (Rat.le_of_lt (Rat.mul_pos ha' hb'))
  have he : factor a*(a*b)=a*b-b := by unfold factor; grind
  have hf : factor b*(a*b)=a*b-a := by unfold factor; grind
  rw [he,hf]
  grind

#print axioms residue_explicit
#print axioms empty_product
#print axioms factor_strict

#print axioms residues_moments

#print axioms pf_identity

#print axioms factor_nonneg
#print axioms factor_mono
#print axioms prodFactors_mono
#print axioms weighted_growth_le
#print axioms direct_growth_cap
#print axioms reciprocal_growth_cap
#print axioms first_radial_pos
#print axioms two_pole
end FiskFiniteGrowth45
