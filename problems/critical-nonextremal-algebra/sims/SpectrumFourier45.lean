import DimensionSpectrum45
open Lean.Grind DimensionSpectrum45
set_option linter.unusedSectionVars false
namespace SpectrumFourier45
variable {F : Type} [Field F] [DecidableEq F]
attribute [local instance] Semiring.natCast

 theorem total_cons {I : Type} (x : I) (l : List I) (f : I → F) :
    total (x::l) f = f x + total l f := rfl

theorem total_append {I : Type} (l k : List I) (f : I → F) :
    total (l++k) f = total l f + total k f := by
  induction l with
  | nil => simp [total]; grind
  | cons i l ih => simp only [List.cons_append,total_cons]; rw [ih]; grind

theorem total_perm {I : Type} {l k : List I} (p : l.Perm k) (f : I → F) :
    total l f = total k f := by
  induction p with
  | nil => rfl
  | cons x _ ih => simp only [total_cons]; rw [ih]
  | swap x y l => simp only [total_cons]; grind
  | trans _ _ h1 h2 => exact h1.trans h2

theorem total_map {I J : Type} (l : List I) (f : I → J) (g : J → F) :
    total (l.map f) g = total l (fun x => g (f x)) := by
  simp [total,List.map_map,Function.comp_def]

theorem total_swap {I J : Type} (l : List I) (k : List J) (f : I → J → F) :
    total l (fun i => total k (fun j => f i j)) =
      total k (fun j => total l (fun i => f i j)) := by
  induction l with
  | nil => simp only [total,List.map_nil,List.sum_nil]; exact (total_zero k).symm
  | cons i l ih =>
    rw [total_cons,ih,←total_add]
    apply total_congr
    intro j hj
    rfl

theorem total_const {I : Type} (l : List I) (c : F) :
    total l (fun _ => c) = (Nat.cast l.length : F)*c := by
  induction l with
  | nil => simp [total]; grind
  | cons i l ih =>
    rw [total_cons,ih,List.length_cons,Semiring.natCast_succ]
    grind

theorem total_delta {I : Type} [DecidableEq I] (l : List I) (a : I)
    (hn : l.Nodup) (f : I → F) :
    total l (fun x => if x=a then f x else 0) = if a∈l then f a else 0 := by
  induction l with
  | nil => simp [total]
  | cons i l ih =>
    rw [total_cons,ih (List.nodup_cons.mp hn).2]
    by_cases h : i=a
    · subst i
      have hm := (List.nodup_cons.mp hn).1
      simp [hm]; grind
    · simp [h,Ne.symm h]; grind

-- Polynomial geometric-series identity; no assumption on a primitive root.
def geom (n : Nat) (x : F) := total (List.range n) (fun d => x^d)

theorem geom_mul (n : Nat) (x : F) : (x-1)*geom n x = x^n-1 := by
  induction n with
  | zero => simp [geom,total]; grind
  | succ n ih =>
    unfold geom at *
    rw [List.range_succ,total_append]
    simp only [total,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil] at *
    rw [Semiring.pow_succ]
    grind

theorem geom_one (n : Nat) : geom n (1:F) = (Nat.cast n : F) := by
  unfold geom
  calc
    total (List.range n) (fun d => (1:F)^d) = total (List.range n) (fun _ => (1:F)) := by
      apply total_congr
      intro d hd
      simp [Semiring.one_pow]
    _ = (Nat.cast n : F) := by rw [total_const,List.length_range]; grind

theorem geom_orthogonal (n : Nat) (s : F) (hp : s^n=1) :
    geom n s = if s=1 then (Nat.cast n : F) else 0 := by
  classical
  by_cases hs : s=1
  · subst s; simp [geom_one]
  · simp only [if_neg hs]
    have he := geom_mul n s
    have hne : s-1≠0 := by grind
    have hi := Field.mul_inv_cancel hne
    grind

-- Moment and explicit inverse weights, all index lists arbitrary.
def moment {I : Type} (l : List I) (t C : I → F) (d : Nat) :=
    total l (fun j => C j*(t j)^d)

def inverseWeight {I : Type} (l : List I) (t C : I → F) (n : Nat) (r : F) :=
    (Nat.cast n : F)⁻¹ * total (List.range n) (fun d => (moment l t C d)⁻¹*(r⁻¹)^d)

-- Coefficient at s after multiplication in the group algebra.
theorem inverse_coefficient {I : Type} (l : List I) (t C : I → F) (n : Nat) (s : F)
    (hn : (Nat.cast n : F)≠0) (hs : s^n=1) (hs0 : s≠0)
    (ht : ∀ j∈l, t j≠0) (hm : ∀ d<n, moment l t C d ≠ 0) :
    total l (fun j => C j * inverseWeight l t C n (s*(t j)⁻¹)) =
      if s=1 then 1 else 0 := by
  classical
  let ds := List.range n
  calc
    _ = (Nat.cast n : F)⁻¹ * total l (fun j => total ds (fun d =>
          C j * ((moment l t C d)⁻¹ * (s⁻¹)^d * (t j)^d))) := by
      rw [←total_mul]
      apply total_congr
      intro j hj
      unfold inverseWeight
      have hsum : total ds (fun d => C j * ((moment l t C d)⁻¹ * (s*(t j)⁻¹)⁻¹^d)) =
          total ds (fun d => C j * ((moment l t C d)⁻¹ * (s⁻¹)^d * (t j)^d)) := by
        apply total_congr
        intro d hd
        rw [Field.inv_mul,Field.inv_inv,CommSemiring.mul_pow]
        grind
      rw [←hsum,total_mul]
      dsimp [ds]
      grind
    _ = (Nat.cast n : F)⁻¹ * total ds (fun d =>
          (moment l t C d)⁻¹ * (s⁻¹)^d * moment l t C d) := by
      rw [total_swap]
      congr 1
      apply total_congr
      intro d hd
      unfold moment
      rw [←total_mul]
      apply total_congr
      intro j hj
      grind
    _ = (Nat.cast n : F)⁻¹ * geom n s⁻¹ := by
      congr 1
      unfold geom
      apply total_congr
      intro d hd
      have hlt : d<n := List.mem_range.mp hd
      have h := Field.inv_mul_cancel (hm d hlt)
      grind
    _ = _ := by
      have hpow : (s⁻¹)^n=1 := by rw [←Field.inv_pow,hs]; grind
      rw [geom_orthogonal n s⁻¹ hpow]
      have heq : s⁻¹=1 ↔ s=1 := by
        constructor
        · intro h; have h' := Field.inv_mul_cancel hs0; grind
        · intro h; subst s; grind
      by_cases h : s=1
      · have h' := heq.mpr h
        rw [if_pos h',if_pos h]
        exact Field.inv_mul_cancel hn
      · have h' : s⁻¹≠1 := fun hh => h (heq.mp hh)
        simp [h,h']; grind

-- Translation permutations supplied by the actual finite field unit list.
-- This is a general group-algebra theorem for every enumeration satisfying
-- the stated group laws, not a finite numerical check.
theorem inverse_convolution {I : Type} (ls : List F) (l : List I) (t C : I → F) (n : Nat)
    (hn : (Nat.cast n : F)≠0) (hlist : ls.Nodup) (hone : (1:F)∈ls)
    (hs : ∀ s∈ls, s≠0 ∧ s^n=1)
    (ht : ∀ j∈l, t j≠0)
    (hperm : ∀ j∈l, (ls.map (fun s => s*(t j)⁻¹)).Perm ls)
    (hm : ∀ d<n, moment l t C d≠0) :
    convolution ls l t C (inverseWeight l t C n) := by
  classical
  intro f
  let L := inverseWeight l t C n
  change total ls (fun r => L r*total l (fun j => C j*f (r*t j)))=f 1
  calc
    _ = total ls (fun r => total l (fun j => L r*C j*f (r*t j))) := by
      apply total_congr
      intro r hr
      rw [←total_mul]
      apply total_congr
      intro j hj
      grind
    _ = total l (fun j => total ls (fun r => L r*C j*f (r*t j))) := total_swap ls l _
    _ = total l (fun j => total ls (fun s => L (s*(t j)⁻¹)*C j*f s)) := by
      apply total_congr
      intro j hj
      rw [← total_perm (hperm j hj) (fun r => L r*C j*f (r*t j)),total_map]
      apply total_congr
      intro s hs'
      have h := Field.inv_mul_cancel (ht j hj)
      congr 1
      congr 1
      grind
    _ = total ls (fun s => total l (fun j => L (s*(t j)⁻¹)*C j*f s)) := total_swap l ls _
    _ = total ls (fun s => (if s=1 then f s else 0)) := by
      apply total_congr
      intro s hs'
      have hh := inverse_coefficient l t C n s hn (hs s hs').2 (hs s hs').1 ht hm
      have he : total l (fun j => L (s*(t j)⁻¹)*C j*f s) =
          f s * total l (fun j => C j*L (s*(t j)⁻¹)) := by
        rw [←total_mul]
        apply total_congr
        intro j hj
        grind
      rw [he]
      change total l (fun j => C j*L (s*(t j)⁻¹)) = _ at hh
      rw [hh]
      by_cases h : s=1 <;> simp [h] <;> grind
    _ = f 1 := by rw [total_delta ls 1 hlist f]; simp [hone]

-- A complete nodup enumeration of the nonzero field elements supplies
-- all the preceding hypotheses; no cyclic generator choice is necessary.
def unitsList (ls : List F) := ls.Nodup ∧ ∀ x : F, x∈ls ↔ x≠0

theorem nodup_map_inj {I J : Type} (ls : List I) (f : I → J)
    (hn : ls.Nodup) (hi : ∀ a b, f a=f b → a=b) : (ls.map f).Nodup := by
  induction ls with
  | nil => simp
  | cons a ls ih =>
    rw [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih (List.nodup_cons.mp hn).2⟩
    intro hm
    obtain ⟨b,hb,hfb⟩ := List.mem_map.mp hm
    have he := hi b a hfb
    subst b
    exact (List.nodup_cons.mp hn).1 hb

theorem units_perm_mul (ls : List F) (hl : unitsList ls) (a : F) (ha : a≠0) :
    (ls.map (fun x => x*a)).Perm ls := by
  have hn := hl.1
  have hi := Field.mul_inv_cancel ha
  have hm := nodup_map_inj ls (fun x => x*a) hn (by intro x y he; grind)
  apply (List.perm_ext_iff_of_nodup hm hn).mpr
  intro x
  constructor
  · intro hx
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hx
    have hy0 := (hl.2 y).mp hy
    have hiy := Field.mul_inv_cancel hy0
    apply (hl.2 x).mpr
    grind
  · intro hx
    have hx0 := (hl.2 x).mp hx
    have hp : x*a⁻¹ ≠ 0 := by grind
    apply List.mem_map.mpr
    exact ⟨x*a⁻¹,(hl.2 _).mpr hp,by grind⟩

def product (ls : List F) := ls.foldr (·*·) 1

theorem product_cons (x : F) (ls : List F) : product (x::ls)=x*product ls := rfl

theorem product_nonzero (ls : List F) (hs : ∀ x∈ls, x≠0) : product ls≠0 := by
  induction ls with
  | nil => unfold product; simp; exact Ne.symm Field.zero_ne_one
  | cons x ls ih =>
    rw [product_cons]
    have hx := hs x (by simp)
    have hp := ih (fun y hy => hs y (by simp [hy]))
    have hix := Field.mul_inv_cancel hx
    have hip := Field.mul_inv_cancel hp
    grind

theorem product_perm {ls k : List F} (h : ls.Perm k) : product ls=product k := by
  induction h with
  | nil => rfl
  | cons x _ ih => rw [product_cons,product_cons,ih]
  | swap x y l => simp only [product_cons]; grind
  | trans _ _ h1 h2 => exact h1.trans h2

theorem product_scaled (ls : List F) (a : F) :
    product (ls.map (fun x => x*a)) = product ls*a^ls.length := by
  induction ls with
  | nil => simp [product,Semiring.pow_zero]; grind
  | cons x ls ih =>
    rw [List.map_cons,product_cons,ih,product_cons,List.length_cons,Semiring.pow_succ]
    grind

theorem units_power (ls : List F) (hl : unitsList ls) (a : F) (ha : a≠0) :
    a^ls.length=1 := by
  have hp := product_perm (units_perm_mul ls hl a ha)
  rw [product_scaled] at hp
  have hz := product_nonzero ls (fun x hx => (hl.2 x).mp hx)
  have hi := Field.mul_inv_cancel hz
  grind

theorem units_cast_nonzero (ls : List F) (hl : unitsList ls) :
    (Nat.cast ls.length : F) ≠ 0 := by
  let all := (0:F)::ls
  have hall : ∀ x : F, x∈all := by
    intro x
    by_cases h : x=0
    · simp [all,h]
    · have hx := (hl.2 x).mpr h
      simp [all,hx]
  have hnd : all.Nodup := by
    apply List.nodup_cons.mpr
    exact ⟨fun h => (hl.2 0).mp h rfl,hl.1⟩
  have hi := nodup_map_inj all (fun x => x+1) hnd (by intro x y h; grind)
  have hperm : (all.map (fun x => x+1)).Perm all := by
    apply (List.perm_ext_iff_of_nodup hi hnd).mpr
    intro x
    constructor
    · intro _; exact hall x
    · intro _; exact List.mem_map.mpr ⟨x-1,hall _,by grind⟩
  have he := total_perm hperm (fun x => x)
  rw [total_map,total_add,total_const] at he
  have hq : (Nat.cast all.length : F)=0 := by grind
  change (Nat.cast (ls.length+1) : F)=0 at hq
  rw [Semiring.natCast_succ] at hq
  have hz := Field.zero_ne_one (α:=F)
  grind

theorem finite_field_inverse {I : Type} (ls : List F) (l : List I) (t C : I → F)
    (hl : unitsList ls) (ht : ∀ j∈l, t j≠0)
    (hm : ∀ d<ls.length, moment l t C d≠0) :
    convolution ls l t C (inverseWeight l t C ls.length) := by
  apply inverse_convolution ls l t C ls.length (units_cast_nonzero ls hl) hl.1
  · exact (hl.2 1).mpr (Ne.symm Field.zero_ne_one)
  · intro s hs
    exact ⟨(hl.2 s).mp hs,units_power ls hl s ((hl.2 s).mp hs)⟩
  · exact ht
  · intro j hj
    apply units_perm_mul ls hl
    have hi := Field.mul_inv_cancel (ht j hj)
    grind [Field.zero_ne_one]
  · exact hm

#print axioms units_perm_mul
#print axioms units_power
#print axioms units_cast_nonzero
#print axioms finite_field_inverse

#print axioms geom_mul
#print axioms geom_orthogonal
#print axioms inverse_coefficient
#print axioms inverse_convolution
end SpectrumFourier45
