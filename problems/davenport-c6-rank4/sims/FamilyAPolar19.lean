import FamilyAAffine19
open Lean.Grind

/-! Matching polarization on actual occurrence lists. Both balanced formulas
are proved by local three-position exchanges, rather than a formal polynomial
ring or an exponential enumeration of matchings. -/
namespace DavenportFamilyAPolar19
open DavenportCoefficient117 DavenportFamilyAAffine19

abbrev Pair := V × V

def pairLabels : List Pair → List V
  | [] => []
  | (a,b)::ps => a::b::pairLabels ps

def pairValues (ps : List Pair) : List V := ps.map fun p => addV p.1 p.2

def halfPow : Nat → F
  | 0 => 1
  | n+1 => 3*halfPow n

theorem halfPow_ne (n : Nat) : halfPow n ≠ 0 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [halfPow]
    have h : ∀ a : F, a≠0 → 3*a≠0 := by decide
    exact h _ ih

theorem pairLabels_length (ps : List Pair) : (pairLabels ps).length=2*ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih => rcases p with ⟨a,b⟩; simp [pairLabels,ih]; omega

theorem phi_middle (as bs : List V) (a : V) : phi (as++a::bs)=phi (a::(as++bs)) :=
  phi_perm List.perm_middle

theorem half_three (a b c : V) (rest : List V) (hlen : rest.length=15) :
    phi (a::rest)=3*(phi (addV a b::rest)+phi (addV a c::rest)-phi (addV b c::rest)) := by
  simp only [phi_add_head _ hlen]
  grind

theorem half_three_marked (a b c : V) (rest : List V) (hlen : rest.length=14) :
    phi (a::b::rest)=3*(phi (addV a c::b::rest)+phi (addV b c::a::rest)-phi (addV a b::c::rest)) := by
  have h (x y z : V) := phi_add_head (z::rest) (by simp [hlen]) x y
  rw [h a c b,h b c a,h a b c]
  have h1 := phi_perm (List.Perm.swap b a rest)
  have h2 := phi_perm (List.Perm.swap b c rest)
  have h3 := phi_perm (List.Perm.swap a c rest)
  grind

private theorem extract_ab (a b c : V) (as us : List V) :
    ((a::as)++b::c::us).Perm (a::b::(as++c::us)) := by
  exact List.Perm.cons a List.perm_middle

private theorem extract_ac (a b c : V) (as us : List V) :
    ((a::as)++b::c::us).Perm (a::c::(as++b::us)) := by
  exact (((List.Perm.swap c b us).append_left as).cons a).trans (extract_ab a c b as us)

private theorem extract_bc (a b c : V) (as us : List V) :
    ((a::as)++b::c::us).Perm (b::c::(as++a::us)) := by
  have h1 : ((a::as)++b::c::us).Perm (b::((a::as)++c::us)) := List.perm_middle
  have h2 : ((a::as)++c::us).Perm (c::(a::(as++us))) := List.perm_middle
  have h3 : (a::(as++us)).Perm (as++a::us) := List.perm_middle.symm
  exact h1.trans ((h2.trans (h3.cons c)).cons b)

private theorem peel_pair (as us rest whole : List V) (a b : V) (c : F)
    (hp : whole.Perm (a::b::(as++us)))
    (h : ∀ ps y, whole.Perm (pairLabels ps++[y]) → phi (pairValues ps++rest)=c) :
    ∀ ps y, (as++us).Perm (pairLabels ps++[y]) → phi (pairValues ps++addV a b::rest)=c := by
  intro ps y hh
  have ht := hp.trans ((hh.cons b).cons a)
  have he := h ((a,b)::ps) y ht
  rw [phi_middle]
  exact he

private theorem peel_pair_marked (as us rest whole : List V) (a b : V) (c : F)
    (hp : whole.Perm (a::b::(as++us)))
    (h : ∀ ps y, whole.Perm (pairLabels ps++[y]) → phi (pairValues ps++y::rest)=c) :
    ∀ ps y, (as++us).Perm (pairLabels ps++[y]) → phi (pairValues ps++y::addV a b::rest)=c := by
  intro ps y hh
  have ht := hp.trans ((hh.cons b).cons a)
  have he := h ((a,b)::ps) y ht
  have hperm : (pairValues ps++y::addV a b::rest).Perm (addV a b::(pairValues ps++y::rest)) := by
    exact (((List.Perm.swap (addV a b) y rest).append_left (pairValues ps)).trans List.perm_middle)
  rw [phi_perm hperm]
  exact he

-- m isolated selected factors, m+1 unused actual positions.
theorem polar_unmarked (as us rest : List V) (c : F)
    (hu : us.length=as.length+1) (hlen : as.length+rest.length=16)
    (h : ∀ ps y, (as++us).Perm (pairLabels ps++[y]) → phi (pairValues ps++rest)=c) :
    phi (as++rest)=halfPow as.length*c := by
  induction as generalizing us rest with
  | nil =>
    obtain ⟨y,rfl⟩ := List.length_eq_one_iff.mp hu
    have he := h [] y (List.Perm.refl _)
    simpa [halfPow,pairValues,Fin.one_mul] using he
  | cons a as ih =>
    cases us with
    | nil => simp at hu
    | cons b us =>
      cases us with
      | nil => simp at hu
      | cons d us =>
        have h1 : (d::us).length=as.length+1 := by simp at hu ⊢; omega
        have h2 : (b::us).length=as.length+1 := h1
        have h3 : (a::us).length=as.length+1 := h1
        have hl (x : V) : as.length+(x::rest).length=16 := by simp at hlen ⊢; omega
        have ha := ih (d::us) (addV a b::rest) h1 (hl _) (peel_pair _ _ _ _ _ _ _ (extract_ab a b d as us) h)
        have hb := ih (b::us) (addV a d::rest) h2 (hl _) (peel_pair _ _ _ _ _ _ _ (extract_ac a b d as us) h)
        have hc := ih (a::us) (addV b d::rest) h3 (hl _) (peel_pair _ _ _ _ _ _ _ (extract_bc a b d as us) h)
        rw [phi_middle] at ha hb hc
        change phi (a::(as++rest)) = _
        rw [half_three a b d (as++rest) (by simp at hlen ⊢; omega),ha,hb,hc]
        simp only [List.length_cons,halfPow]
        grind

-- m+1 selected factors (including the marked singleton), m unused.
theorem polar_marked (as us rest : List V) (c : F)
    (hu : as.length=us.length+1) (hlen : as.length+rest.length=16)
    (h : ∀ ps y, (as++us).Perm (pairLabels ps++[y]) → phi (pairValues ps++y::rest)=c) :
    phi (as++rest)=halfPow us.length*c := by
  induction as generalizing us rest with
  | nil => simp at hu
  | cons a as ih =>
    cases us with
    | nil =>
      have hn : as=[] := by simpa using hu
      subst as
      have he := h [] a (List.Perm.refl _)
      simpa [halfPow,pairValues,Fin.one_mul] using he
    | cons b us =>
      cases us with
      | nil =>
        have ha : as.length=1 := by simp at hu; omega
        obtain ⟨d,rfl⟩ := List.length_eq_one_iff.mp ha
        have hr : rest.length=14 := by simp at hlen; omega
        change phi (a::d::rest)=_
        rw [half_three_marked a d b rest hr]
        have h1 := h [(a,b)] d (List.Perm.cons a (List.Perm.swap b d []))
        have h2 := h [(d,b)] a ((List.Perm.swap d a [b]).trans (List.Perm.cons d (List.Perm.swap b a [])))
        have h3 := h [(a,d)] b (List.Perm.refl _)
        simp only [pairValues,List.map_cons,List.map_nil,List.cons_append,List.nil_append] at h1 h2 h3
        rw [h1,h2,h3]
        simp only [List.length_cons,List.length_nil,halfPow]
        grind
      | cons d us =>
        have h1 : as.length=(d::us).length+1 := by simp at hu ⊢; omega
        have h2 : as.length=(b::us).length+1 := h1
        have h3 : as.length=(a::us).length+1 := h1
        have hl (x : V) : as.length+(x::rest).length=16 := by simp at hlen ⊢; omega
        have ha := ih (d::us) (addV a b::rest) h1 (hl _) (peel_pair_marked _ _ _ _ _ _ _ (extract_ab a b d as us) h)
        have hb := ih (b::us) (addV a d::rest) h2 (hl _) (peel_pair_marked _ _ _ _ _ _ _ (extract_ac a b d as us) h)
        have hc := ih (a::us) (addV b d::rest) h3 (hl _) (peel_pair_marked _ _ _ _ _ _ _ (extract_bc a b d as us) h)
        rw [phi_middle] at ha hb hc
        change phi (a::(as++rest)) = _
        rw [half_three a b d (as++rest) (by simp at hlen ⊢; omega),ha,hb,hc]
        simp only [List.length_cons,halfPow]
        grind

#print axioms halfPow_ne
#print axioms polar_unmarked
#print axioms polar_marked
end DavenportFamilyAPolar19
