import Std

namespace StrictOverlapPairs60
abbrev Label := Nat
abbrev Hyper := Label → Bool
abbrev Row := List Label

def InHyper (H : Hyper) (B : Row) : Prop := ∀ x ∈ B, H x = true

def Strict (r : Nat) (hs : List Hyper) : Prop :=
  ∀ H ∈ hs, ∀ J ∈ hs, H ≠ J → ∀ C : Row,
    C.Nodup → InHyper H C → InHyper J C → C.length + 3 ≤ r

def Core (B : Row) (a q z : Label) : Row := z :: (B.erase a).erase q

theorem not_mem_erase_nodup (B : Row) (h : B.Nodup) (a : Label) : a ∉ B.erase a := by
  induction B with
  | nil => simp
  | cons b B ih =>
    have hb := List.nodup_cons.mp h
    by_cases hab : a = b
    · subst b; simpa using hb.1
    · simp [hab, Ne.symm hab, ih hb.2]

-- Two distinct bad present chords have a common r−2 core.
theorem two_bad_cores {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {B : Row} (nd : B.Nodup) (len : B.length = r)
    {a q p z : Label} (ha : a ∈ B) (hq : q ∈ B) (hp : p ∈ B)
    (hqa : q ≠ a) (hpa : p ≠ a) (hpq : p ≠ q) (hz : z ∉ B)
    (target : ∀ H ∈ hs, ∃ x ∈ z :: B.erase a, H x = false)
    {H J : Hyper} (hH : H ∈ hs) (hJ : J ∈ hs)
    (badq : InHyper H (Core B a q z)) (badp : InHyper J (Core B a p z)) : False := by
  classical
  have hq' := (List.mem_erase_of_ne hqa).mpr hq
  have hp' := (List.mem_erase_of_ne hpa).mpr hp
  have hp'' := (List.mem_erase_of_ne hpq).mpr hp'
  let C := z :: ((B.erase a).erase q).erase p
  have nc : C.Nodup := by
    apply List.nodup_cons.mpr
    exact ⟨fun h => hz (List.mem_of_mem_erase (List.mem_of_mem_erase (List.mem_of_mem_erase h))), ((nd.erase a).erase q).erase p⟩
  have lc : C.length + 2 = r := by
    have hl := List.length_pos_of_mem hp''
    rw [List.length_erase_of_mem hq',List.length_erase_of_mem ha,len] at hl
    simp [C,List.length_erase_of_mem hp'',List.length_erase_of_mem hq',List.length_erase_of_mem ha,len]
    omega
  have insideH : InHyper H C := by
    intro x hx
    rcases List.mem_cons.mp hx with e | e
    · subst x; exact badq z (by simp [Core])
    · exact badq x (List.mem_cons_of_mem _ (List.mem_of_mem_erase e))
  have insideJ : InHyper J C := by
    intro x hx
    rcases List.mem_cons.mp hx with e | e
    · subst x; exact badp z (by simp [Core])
    · have hxp : x ≠ p := by
        intro eq; subst x; exact not_mem_erase_nodup ((B.erase a).erase q) ((nd.erase a).erase q) p e
      exact badp x (List.mem_cons_of_mem _ ((List.mem_erase_of_ne hxp).mpr (List.mem_of_mem_erase (List.mem_of_mem_erase e))))
  have eq : H = J := by
    apply Classical.byContradiction; intro ne
    have b := strict H hH J hJ ne C nc insideH insideJ
    omega
  subst J
  obtain ⟨x,hx,hxH⟩ := target H hH
  have ht : H x = true := by
    rcases List.mem_cons.mp hx with e | e
    · subst x; exact badq z (by simp [Core])
    · by_cases eq : x = q
      · subst x; exact badp q (List.mem_cons_of_mem _ ((List.mem_erase_of_ne (Ne.symm hpq)).mpr e))
      · exact badq x (List.mem_cons_of_mem _ ((List.mem_erase_of_ne eq).mpr e))
  simp [hxH] at ht

theorem dynamic_savings (r d g T : Nat) (hd : d ≤ r) (hg : d ≤ g+1)
    (hT : r-d ≤ T) : r ≤ T+g+1 := by omega

theorem static_savings (r di dj g T : Nat) (hr : 2 ≤ r)
    (hi : 1 ≤ di) (hj : 1 ≤ dj) (hdi : di ≤ r) (hdj : dj ≤ r)
    (hg : (di-1)+(dj-1) ≤ g) (ht : (r-di)+(r-dj) ≤ T) : r ≤ T+g := by omega

#print axioms two_bad_cores
#print axioms dynamic_savings
#print axioms static_savings
end StrictOverlapPairs60
