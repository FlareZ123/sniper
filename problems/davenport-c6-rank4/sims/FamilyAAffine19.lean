import CoverCompression19
import LiteralCoefficientBridge117
open Lean.Grind

/-! Full eight-singleton Family A: the affine coefficient forces the same
nonzero value at every singleton, without deleting a distinguished type. -/
namespace DavenportFamilyAAffine19
open DavenportCoefficient117 DavenportCover19 DavenportLiteral19 DavenportExact42 DavenportCompression19 DavenportLiteralCoefficient117

-- A polynomial of degree at most one has a linear increment.
def increment (p : Poly) (x : V) : F := eval p x - eval p zeroV

def smulV (c : F) (x : V) : V := fun i => c*x i

theorem increment_add (p : Poly) (hp : degreeLE 1 p) (x y : V) :
    increment p (addV x y) = increment p x + increment p y := by
  induction p with
  | nil => simp [increment,eval]
  | cons m p ih =>
    have hm := hp m List.mem_cons_self
    have ht : degreeLE 1 p := fun n hn => hp n (List.mem_cons_of_mem _ hn)
    have h := ih ht
    rcases m with ⟨c,is⟩
    cases is with
    | nil => simp only [increment,eval,product] at h ⊢; grind
    | cons i is =>
      have he : is=[] := by simpa using hm
      subst is
      simp only [increment,eval,product,addV,zeroV] at h ⊢; grind

theorem increment_smul (p : Poly) (hp : degreeLE 1 p) (c : F) (x : V) :
    increment p (smulV c x) = c * increment p x := by
  induction p with
  | nil => simp [increment,eval]; grind
  | cons m p ih =>
    have hm := hp m List.mem_cons_self
    have ht : degreeLE 1 p := fun n hn => hp n (List.mem_cons_of_mem _ hn)
    have h := ih ht
    rcases m with ⟨d,is⟩
    cases is with
    | nil => simp only [increment,eval,product] at h ⊢; grind
    | cons i is =>
      have he : is=[] := by simpa using hm
      subst is
      simp only [increment,eval,product,smulV,zeroV] at h ⊢; grind

theorem increment_sum (p : Poly) (hp : degreeLE 1 p) (xs : List V) :
    increment p (sumV xs) = sumF (xs.map (increment p)) := by
  induction xs with
  | nil => simp [sumV,increment,sumF]
  | cons a xs ih => simp only [sumV,increment_add p hp,ih,List.map_cons,sumF]

def aidxs : List (Fin 8) := List.ofFn fun i => i

def abin (i : Fin 8) : Vec 2 := decodeBin (BitVec.ofNat 4 (i.val+8))

def aSingletons (ys : Fin 8 → V) : List CRTVec := aidxs.map fun i => (abin i,ys i)

def planes8 : List (List (Fin 8)) :=
  [[0,2,4,6],[1,3,5,7],[0,1,4,5],[0,3,4,7],[0,1,2,3],[0,2,5,7],[0,1,6,7],[0,3,5,6]]

theorem planes_sublist : ∀ s ∈ planes8, s.Sublist aidxs := by decide

theorem planes_zero : ∀ s ∈ planes8, zeroSum (s.map abin) := by unfold zeroSum; decide

theorem planes_size : ∀ s ∈ planes8, s.length=4 := by decide

theorem incidence (x : Fin 8 → F)
    (h : ∀ s ∈ planes8, sumF (s.map x)=1) : ∀ i, x i=4 := by
  have h0 := h [0,2,4,6] (by decide)
  have h1 := h [1,3,5,7] (by decide)
  have h2 := h [0,1,4,5] (by decide)
  have h3 := h [0,3,4,7] (by decide)
  have h4 := h [0,1,2,3] (by decide)
  have h5 := h [0,2,5,7] (by decide)
  have h6 := h [0,1,6,7] (by decide)
  have h7 := h [0,3,5,6] (by decide)
  simp only [List.map_cons,List.map_nil,sumF,Fin.add_zero] at h0 h1 h2 h3 h4 h5 h6 h7
  intro i
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 := by omega
  rcases hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> grind

theorem atom_coeff_one (ps ys : List CRTVec) (ha : atomCRT (ps++ys))
    (hp : ∀ x ∈ ps, x.1=fun _ => 0) (hy : ys ≠ []) : coeff (ps.map Prod.snd) zeroV=1 := by
  apply coeff_only_empty _ _ rfl
  intro us hu he
  have hb : zeroSum (([] : List CRTVec).map Prod.fst) := by intro k; rfl
  have hz : negativeOddSum []=zeroV := by funext k; rfl
  rw [←hz] at he
  rcases hit_extremes ps ys ha hp [] (List.nil_sublist _) hb us hu he with hh|hh
  · exact hh.1
  · exact False.elim (hy hh.2.symm)

theorem atom_coeff_proper (ps ys v : List CRTVec) (ha : atomCRT (ps++ys))
    (hp : ∀ x ∈ ps, x.1=fun _ => 0) (hv : v.Sublist ys) (hb : zeroSum (v.map Prod.fst))
    (hne : v≠[]) (hproper : v.length < ys.length) :
    coeff (ps.map Prod.snd) (negativeOddSum v)=0 := by
  apply signedCount_no_hit
  intro us hu he
  rcases hit_extremes ps ys ha hp v hv hb us hu he with hh|hh
  · exact hne hh.2
  · rw [hh.2] at hproper; omega

-- The coefficient of 16 differences is the symmetric linearized top form.
def phi (xs : List V) : F := coeff xs zeroV

theorem phi_at_singleton (ps : List V) (hp : ps.length=15) (y : V) :
    phi (y::ps) = increment (coeffPoly ps) y := by
  have hd := coeff_degree ps (by omega)
  rw [hp] at hd
  have h : degreeLE 1 (coeffPoly ps) := hd
  have hx : subV zeroV y=smulV (-1) y := by funext i; simp only [subV,zeroV,smulV]; grind
  unfold phi
  rw [coeff,←coeff_eval,←coeff_eval,hx]
  have he := increment_smul (coeffPoly ps) h (-1) y
  unfold increment at he ⊢
  grind

theorem phi_add_head (ps : List V) (hp : ps.length=15) (x y : V) :
    phi (addV x y::ps) = phi (x::ps)+phi (y::ps) := by
  rw [phi_at_singleton ps hp,phi_at_singleton ps hp,phi_at_singleton ps hp]
  have hd := coeff_degree ps (by omega)
  rw [hp] at hd
  exact increment_add _ hd x y

theorem phi_scale_head (ps : List V) (hp : ps.length=15) (c : F) (x : V) :
    phi (smulV c x::ps) = c*phi (x::ps) := by
  rw [phi_at_singleton ps hp,phi_at_singleton ps hp]
  have hd := coeff_degree ps (by omega)
  rw [hp] at hd
  exact increment_smul _ hd c x

theorem coeff_swap (a b : V) (xs : List V) (x : V) :
    coeff (a::b::xs) x=coeff (b::a::xs) x := by
  have he : subV (subV x a) b = subV (subV x b) a := by
    funext i; simp only [subV]; grind
  simp only [coeff,he]
  grind

theorem coeff_perm {xs ys : List V} (hp : xs.Perm ys) (x : V) : coeff xs x=coeff ys x := by
  induction hp generalizing x with
  | nil => rfl
  | cons a hp ih => simp only [coeff,ih]
  | swap a b xs => exact coeff_swap _ _ _ _
  | trans p q ihp ihq => exact (ihp x).trans (ihq x)

theorem phi_perm {xs ys : List V} (hp : xs.Perm ys) : phi xs=phi ys := coeff_perm hp _

theorem full_affine (ps : List CRTVec) (ys : Fin 8 → V)
    (ha : atomCRT (ps++aSingletons ys)) (hp : ∀ x ∈ ps, x.1=fun _ => 0)
    (hlen : ps.length=15) : ∀ i, phi (ys i::ps.map Prod.snd)=4 := by
  let p := coeffPoly (ps.map Prod.snd)
  have hd := coeff_degree (ps.map Prod.snd) (by simp [hlen])
  have hdeg : degreeLE 1 p := by simpa [p,hlen] using hd
  have h0 : eval p zeroV=1 := by
    unfold p
    rw [coeff_eval]
    exact atom_coeff_one ps (aSingletons ys) ha hp (by simp [aSingletons,aidxs])
  have hinc : ∀ s ∈ planes8, sumF (s.map (fun i => increment p (ys i)))=1 := by
    intro s hs
    let v := s.map fun i => (abin i,ys i)
    have hv : v.Sublist (aSingletons ys) := (planes_sublist s hs).map _
    have hb : zeroSum (v.map Prod.fst) := by simpa [v,List.map_map,Function.comp_def] using planes_zero s hs
    have hl := planes_size s hs
    have hvne : v≠[] := by intro hh; have := congrArg List.length hh; simp [v,hl] at this
    have hproper : v.length < (aSingletons ys).length := by simp [v,hl,aSingletons,aidxs]
    have hz : eval p (negativeOddSum v)=0 := by
      unfold p
      rw [coeff_eval]
      exact atom_coeff_proper ps _ v ha hp hv hb hvne hproper
    have hneg : negativeOddSum v=smulV (-1) (sumV (s.map ys)) := by
      funext i
      simp only [negativeOddSum,v,List.map_map,Function.comp_def,subV,zeroV,smulV]; grind
    have he := increment_smul p hdeg (-1) (sumV (s.map ys))
    rw [←hneg,increment_sum p hdeg] at he
    change eval p (negativeOddSum v) - eval p zeroV = _ at he
    rw [hz,h0] at he
    simp only [List.map_map,Function.comp_def] at he
    change (0:F)-1 = -1 * sumF (s.map (fun i => increment p (ys i))) at he
    exact (by revert he; generalize sumF (s.map (fun i => increment p (ys i))) = a; revert a; decide)
  intro i
  rw [phi_at_singleton _ (by simp [hlen])]
  exact incidence _ hinc i

#print axioms incidence
#print axioms phi_add_head
#print axioms phi_scale_head
#print axioms phi_perm
#print axioms full_affine
end DavenportFamilyAAffine19
