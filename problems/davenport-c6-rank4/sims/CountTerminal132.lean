import Std
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

/-! A small-alphabet terminal certificate on base-five vector codes.
A count-vector cover uses the exact total and a bounded multiplicity, then
certifies a forbidden nonempty proper submultiset for every remaining count.
No external search, counting claim, or distinct-occurrence assumption is used. -/
namespace DavenportCountTerminal132

def digit (a k : Nat) : Nat := a/5^k%5
def digitSum (l : List Nat) (k : Nat) : Nat := (l.map (fun a=>digit a k)).sum%5
def sumCode (l : List Nat) : Nat := digitSum l 0+5*digitSum l 1+25*digitSum l 2+125*digitSum l 3

theorem sum_perm {α : Type} {xs ys : List α} (p : xs.Perm ys) (f : α→Nat) : (xs.map f).sum=(ys.map f).sum := by
  induction p with
  | nil => rfl
  | cons a p ih => simp only [List.map_cons,List.sum_cons,ih]
  | swap a b xs => simp only [List.map_cons,List.sum_cons]; omega
  | trans p q ihp ihq => exact ihp.trans ihq

theorem sumCode_perm {l m : List Nat} (h : l.Perm m) : sumCode l=sumCode m := by
  unfold sumCode digitSum
  rw [sum_perm h (fun a=>digit a 0),sum_perm h (fun a=>digit a 1),sum_perm h (fun a=>digit a 2),sum_perm h (fun a=>digit a 3)]

theorem five_zero (a : Nat) : sumCode (List.replicate 5 a)=0 := by
  have h (k : Nat) : digitSum (List.replicate 5 a) k=0 := by
    simp only [digitSum,List.replicate_succ,List.replicate_zero,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
    omega
  unfold sumCode
  rw [h,h,h,h]

def Safe (bad : List Nat) (l : List Nat) : Prop :=
  ∀ u : List Nat, u.Sublist l → u≠[] → u.length<l.length → sumCode u∉bad

-- Transfer ordered occurrence selection through an arbitrary permutation.
theorem perm_sublist_lift {α : Type} {xs ys : List α} (p : xs.Perm ys)
    {ts : List α} (h : ts.Sublist xs) : ∃ us, us.Sublist ys ∧ ts.Perm us := by
  induction p generalizing ts with
  | nil => cases h; exact ⟨[],List.Sublist.slnil,List.Perm.nil⟩
  | cons a p ih =>
    cases h with
    | cons a h => obtain ⟨us,hu,hp⟩ := ih h; exact ⟨us,hu.cons a,hp⟩
    | cons_cons a h => obtain ⟨us,hu,hp⟩ := ih h; exact ⟨a::us,hu.cons_cons a,hp.cons a⟩
  | swap a b xs =>
    cases h with
    | cons b h =>
      cases h with
      | cons a h => exact ⟨ts,(h.cons b).cons a,List.Perm.refl _⟩
      | cons_cons a h => exact ⟨_,(h.cons b).cons_cons a,List.Perm.refl _⟩
    | cons_cons b h =>
      cases h with
      | cons a h => exact ⟨_,(h.cons_cons b).cons a,List.Perm.refl _⟩
      | cons_cons a h => exact ⟨_,(h.cons_cons b).cons_cons a,List.Perm.swap _ _ _⟩
  | trans p q ihp ihq =>
    obtain ⟨us,hu,hpu⟩ := ihp h
    obtain ⟨vs,hv,hpv⟩ := ihq hu
    exact ⟨vs,hv,hpu.trans hpv⟩

theorem safe_perm {bad l m : List Nat} (h : l.Perm m) (hs : Safe bad l) : Safe bad m := by
  intro u hu hn hlt
  obtain ⟨v,hv,hp⟩ := perm_sublist_lift h.symm hu
  have hl := hp.length_eq
  have hne : v≠[] := by intro he; simp [he] at hl; exact hn hl
  have hlt' : v.length<l.length := by rw [←hl,h.length_eq]; exact hlt
  rw [sumCode_perm hp]
  exact hs v hv hne hlt'

def expand : List Nat → List Nat → List Nat
  | a::d,n::ns => List.replicate n a ++ expand d ns
  | _,_ => []

theorem count_expand_map (D : List Nat) (f : Nat→Nat) (hn : D.Nodup) (a : Nat) :
    (expand D (D.map f)).count a = if a∈D then f a else 0 := by
  induction D with
  | nil => simp [expand]
  | cons b D ih =>
    obtain ⟨hb,hd⟩ := List.nodup_cons.mp hn
    simp only [List.map_cons,expand,List.count_append,List.count_replicate,ih hd,List.mem_cons]
    by_cases h : a=b
    · subst b; simp [hb]
    · have h' : b≠a := Ne.symm h
      simp [h,h']

theorem expand_perm (D l : List Nat) (hn : D.Nodup) (hd : ∀ a∈l,a∈D) :
    (expand D (D.map (fun a=>l.count a))).Perm l := by
  apply List.perm_iff_count.mpr
  intro a
  rw [count_expand_map _ _ hn]
  by_cases h : a∈D
  · simp [h]
  · have hh : a∉l := fun hl=>h (hd a hl)
    simp [h,List.count_eq_zero.mpr hh]

def countsLE : List Nat → List Nat → Bool
  | a::as,b::bs => (a≤b) && countsLE as bs
  | [],[] => true
  | _,_ => false

theorem expand_sublist (D q m : List Nat) (h : countsLE q m=true) : (expand D q).Sublist (expand D m) := by
  induction D generalizing q m with
  | nil => simp [expand]
  | cons a D ih =>
    cases q with
    | nil => simp [expand]
    | cons b q =>
      cases m with
      | nil => simp [countsLE] at h
      | cons c m =>
        simp only [countsLE,Bool.and_eq_true,decide_eq_true_eq] at h
        exact List.Sublist.append ((List.replicate_sublist_replicate a).mpr h.1) (ih q m h.2)

def countVecs : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range 5).flatMap (fun a=>(countVecs n).map (List.cons a))

theorem countVecs_mem (m : List Nat) (h : ∀ a∈m,a≤4) : m∈countVecs m.length := by
  induction m with
  | nil => simp [countVecs]
  | cons a m ih =>
    simp only [List.length_cons,countVecs,List.mem_flatMap,List.mem_range,List.mem_map]
    exact ⟨a,by have := h a List.mem_cons_self; omega,m,ih (fun x hx=>h x (List.mem_cons_of_mem _ hx)),rfl⟩

def validWitness (D bad q : List Nat) : Bool :=
  let u:=expand D q
  (u.length>0) && (u.length<13) && bad.contains (sumCode u)

def candidate (D : List Nat) (S : Nat) (m : List Nat) : Bool :=
  let l:=expand D m
  (l.length==13) && (sumCode l==S)

def checkCover (D : List Nat) (S : Nat) (bad : List Nat) (qs : List (List Nat)) : Bool :=
  qs.all (validWitness D bad) && (countVecs D.length).all (fun m=> !(candidate D S m) || qs.any (fun q=>countsLE q m))

theorem checkCover_sound (D l bad : List Nat) (S : Nat) (qs : List (List Nat))
    (hcheck : checkCover D S bad qs=true) (hn : D.Nodup) (h0 : 0∈bad)
    (hl : l.length=13) (hd : ∀ a∈l,a∈D) (ht : sumCode l=S) (hs : Safe bad l) : False := by
  have hcap (a : Nat) : l.count a≤4 := by
    apply Classical.byContradiction
    intro h
    have hsub : (List.replicate 5 a).Sublist l := List.replicate_sublist_iff.mpr (by omega)
    have hz := hs _ hsub (by simp) (by simp [hl])
    exact hz (by rw [five_zero]; exact h0)
  let m := D.map (fun a=>l.count a)
  have hm : m∈countVecs D.length := by
    have h := countVecs_mem m (by intro a ha; obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha; exact hcap b)
    simpa [m] using h
  have hp := expand_perm D l hn hd
  have hlen : (expand D m).length=13 := hp.length_eq.trans hl
  have hsum : sumCode (expand D m)=S := (sumCode_perm hp).trans ht
  have hc : candidate D S m=true := by simp [candidate,hlen,hsum]
  simp only [checkCover,Bool.and_eq_true] at hcheck
  have hh := List.all_eq_true.mp hcheck.2 m hm
  rw [hc] at hh; simp only [Bool.not_true,Bool.false_or] at hh
  obtain ⟨q,hq,hqm⟩ := List.any_eq_true.mp hh
  have hw := List.all_eq_true.mp hcheck.1 q hq
  simp only [validWitness,Bool.and_eq_true,decide_eq_true_eq,List.contains_iff_mem] at hw
  have hsafe := safe_perm hp.symm hs
  have hsub := expand_sublist D q m hqm
  exact hsafe _ hsub (by intro h; rw [h] at hw; simp at hw) (by rw [hlen]; exact hw.1.2) hw.2

#print axioms count_expand_map
#print axioms expand_perm
#print axioms expand_sublist
#print axioms checkCover_sound
end DavenportCountTerminal132
