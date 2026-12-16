import Std
namespace MobiusTurns47

/-- true is a down-step (1), false an up-step (0). -/
def ending (a : Bool) : List Bool → Bool
| [] => a
| b::l => ending b l

def flags (a : Bool) : List Bool → List Bool
| [] => []
| b::l => (a != b) :: flags b l

def fromFlags (a : Bool) : List Bool → List Bool
| [] => []
| f::l => let b := if f then !a else a; b :: fromFlags b l

def ones : List Bool → Nat
| [] => 0
| b::l => b.toNat + ones l

def positions (j : Nat) : List Bool → Nat
| [] => 0
| b::l => j*b.toNat + positions (j+1) l

def downs (a : Bool) : List Bool → Nat
| [] => 0
| b::l => (a && !b).toNat + downs b l

def ups (a : Bool) : List Bool → Nat
| [] => 0
| b::l => (!a && b).toNat + ups b l

/-- Major-index contributions at consecutive transitions, first at j. -/
def majFrom (j : Nat) (a : Bool) : List Bool → Nat
| [] => 0
| b::l => j*(a && !b).toNat + majFrom (j+1) b l

def maj : List Bool → Nat
| [] => 0
| a::l => majFrom 1 a l

theorem flags_length (a : Bool) (l : List Bool) : (flags a l).length = l.length := by
  induction l generalizing a with
  | nil => rfl
  | cons b l ih => simp [flags, ih]

theorem fromFlags_length (a : Bool) (l : List Bool) : (fromFlags a l).length = l.length := by
  induction l generalizing a with
  | nil => rfl
  | cons b l ih => simp [fromFlags, ih]

theorem fromFlags_flags (a : Bool) (l : List Bool) : fromFlags a (flags a l) = l := by
  induction l generalizing a with
  | nil => rfl
  | cons b l ih => cases a <;> cases b <;> simp [flags, fromFlags, ih]

theorem flags_fromFlags (a : Bool) (l : List Bool) : flags a (fromFlags a l) = l := by
  induction l generalizing a with
  | nil => rfl
  | cons b l ih => cases a <;> cases b <;> simp [flags, fromFlags, ih]

theorem ending_append (a : Bool) (l m : List Bool) : ending a (l++m) = ending (ending a l) m := by
  induction l generalizing a with
  | nil => rfl
  | cons b l ih => exact ih b

theorem ending_complement (a : Bool) (l : List Bool) : ending (!a) (l.map Bool.not) = !(ending a l) := by
  induction l generalizing a with
  | nil => rfl
  | cons b l ih => exact ih b

theorem turns_count (a : Bool) (l : List Bool) : ones (flags a l) = downs a l + ups a l := by
  induction l generalizing a with
  | nil => rfl
  | cons b l ih =>
    cases a <;> cases b <;> simp [flags, ones, downs, ups, ih] <;> omega

theorem direction_balance (a : Bool) (l : List Bool) :
    downs a l + (ending a l).toNat = ups a l + a.toNat := by
  induction l generalizing a with
  | nil => simp [downs, ups, ending]
  | cons b l ih =>
    have h := ih b
    cases a <;> cases b <;> simp [downs, ups, ending] at h ⊢ <;> omega

theorem majFrom_append (j : Nat) (a : Bool) (l m : List Bool) :
    majFrom j a (l++m) = majFrom j a l + majFrom (j+l.length) (ending a l) m := by
  induction l generalizing a j with
  | nil => simp [majFrom, ending]
  | cons b l ih =>
    simp only [List.cons_append, majFrom, ending, List.length_cons]
    rw [ih (j+1) b]
    have h : j+1+l.length = j+(l.length+1) := by omega
    rw [h, Nat.add_assoc]

theorem downs_append (a : Bool) (l m : List Bool) :
    downs a (l++m) = downs a l + downs (ending a l) m := by
  induction l generalizing a with
  | nil => simp [downs, ending]
  | cons b l ih => simp only [List.cons_append, downs, ending, ih, Nat.add_assoc]

theorem downs_complement (a : Bool) (l : List Bool) : downs (!a) (l.map Bool.not) = ups a l := by
  induction l generalizing a with
  | nil => rfl
  | cons b l ih =>
    have h := ih b
    cases a <;> cases b <;> simp [downs,ups] at h ⊢ <;> omega

theorem majFrom_zero (a : Bool) (l : List Bool) : majFrom 0 a l = maj l := by
  cases l with
  | nil => rfl
  | cons b l => simp [majFrom,maj]

/-- Exact, not merely mod n: paired complementary major contributions. -/
theorem paired_major_global (n j : Nat) (a : Bool) (l : List Bool) :
    majFrom j a l + majFrom (n+j) (!a) (l.map Bool.not) =
      positions j (flags a l) + n*ups a l := by
  induction l generalizing j a with
  | nil => simp [majFrom, positions, flags, ups]
  | cons b l ih =>
    have h := ih (j+1) b
    have e : n+j+1 = n+(j+1) := by omega
    cases a <;> cases b <;>
      simp [majFrom,positions,flags,ups,Nat.mul_add,e] at h ⊢ <;> omega

theorem half_odd_iff (l : List Bool) :
    ending true l = false ↔ ones (flags true l) % 2 = 1 := by
  have hb := direction_balance true l
  have hc := turns_count true l
  cases h : ending true l <;> simp [h] at hb ⊢ <;> omega

/-- A subset of the n transition indices (encoded by flags) is realizable by a
    unique halfword ending up exactly when its cardinality is odd. -/
theorem odd_flags_bijection (f : List Bool) :
    ones f % 2 = 1 ↔ ∃ l : List Bool,
      (flags true l = f ∧ ending true l = false) ∧
      ∀ m : List Bool, (flags true m = f ∧ ending true m = false) → m = l := by
  constructor
  · intro h
    let l := fromFlags true f
    have he : flags true l = f := flags_fromFlags true f
    refine ⟨l, ⟨he,(half_odd_iff l).mpr (by rw [he]; exact h)⟩, ?_⟩
    intro m hm
    have h1 := congrArg (fromFlags true) hm.1
    simpa [l, fromFlags_flags] using h1
  · rintro ⟨l,⟨he,hl⟩,_⟩
    exact he ▸ (half_odd_iff l).mp hl

/-- The full word is the halfword followed by its bitwise complement. -/
def antiword (l : List Bool) := l ++ l.map Bool.not

def circularPeaks (l : List Bool) := downs (ending true l) l

theorem exact_antiword_stats (l : List Bool) (h : ending true l = false) :
    let f := flags true l
    let k := ones f
    k % 2 = 1 ∧
      maj (antiword l) = positions 0 f + l.length*((k-1)/2) ∧
      circularPeaks (antiword l) = k := by
  dsimp only
  have hb := direction_balance true l
  rw [h] at hb
  simp at hb
  have hc := turns_count true l
  have hd : ups true l = (ones (flags true l)-1)/2 := by omega
  refine ⟨(half_odd_iff l).mp h, ?_, ?_⟩
  · rw [← majFrom_zero true, antiword, majFrom_append, h, Nat.zero_add]
    have p := paired_major_global l.length 0 true l
    simp only [Nat.add_zero, Bool.not_true] at p
    rw [p,hd]
  · have he : ending true (antiword l) = true := by
      rw [antiword,ending_append,h]
      simpa only [Bool.not_true, h, Bool.not_false] using ending_complement true l
    rw [circularPeaks,he,antiword,downs_append,h]
    have hp := downs_complement true l
    simp only [Bool.not_true] at hp
    rw [hp, hc]

/-- Literal up/down height displacement for a finite step list. -/
def disp : List Bool → Int
| [] => 0
| b::l => (if b then -1 else 1) + disp l

theorem disp_append (l m : List Bool) : disp (l++m) = disp l + disp m := by
  induction l with
  | nil => simp [disp]
  | cons b l ih => simp only [List.cons_append, disp, ih, Int.add_assoc]

theorem disp_complement (l : List Bool) : disp (l.map Bool.not) = -disp l := by
  induction l with
  | nil => simp [disp]
  | cons b l ih => cases b <;> simp [disp,ih] <;> omega

theorem map_not_involutive (l : List Bool) : (l.map Bool.not).map Bool.not = l := by
  induction l with
  | nil => rfl
  | cons b l ih => cases b <;> simp [ih]

theorem prefix_append_split {α : Type} (l m u v : List α) (h : u++v=l++m) :
    (∃ q, u++q=l) ∨ ∃ p q, u=l++p ∧ p++q=m := by
  induction l generalizing u v with
  | nil => exact Or.inr ⟨u,v,by simp,by simpa using h⟩
  | cons a l ih =>
    cases u with
    | nil => exact Or.inl ⟨a::l,rfl⟩
    | cons b u =>
      have hh : b=a ∧ u++v=l++m := by simpa using h
      rcases hh with ⟨e,hh⟩
      subst b
      rcases ih u v hh with ⟨q,hq⟩ | ⟨p,q,hp,hq⟩
      · exact Or.inl ⟨q,by simp [hq]⟩
      · exact Or.inr ⟨p,q,by simp [hp],hq⟩

/-- All prefix heights (including both endpoints) lie in the closed strip. -/
def Fits (w h : Int) (l : List Bool) : Prop :=
  ∀ u v, u++v=l → 0 ≤ h+disp u ∧ h+disp u ≤ w

def HalfFit (w h : Int) (l : List Bool) : Prop :=
  ∀ u v, u++v=l →
    (0 ≤ h+disp u ∧ h+disp u ≤ w) ∧
    (0 ≤ h+disp l-disp u ∧ h+disp l-disp u ≤ w)

/-- Full antiword admissibility, including offsets, is equivalent to checking
    each prefix of its first half and the corresponding reflected height. -/
theorem full_fit_iff (w h : Int) (l : List Bool) :
    Fits w h (antiword l) ↔ HalfFit w h l := by
  constructor
  · intro hf u v hu
    constructor
    · apply hf u (v++l.map Bool.not)
      simp [antiword,←List.append_assoc,hu]
    · have he : (l++u.map Bool.not)++v.map Bool.not=antiword l := by
        simp [antiword,List.append_assoc,←List.map_append,hu]
      have hs := hf (l++u.map Bool.not) (v.map Bool.not) he
      rw [disp_append,disp_complement] at hs
      omega
  · intro hf u v hu
    unfold antiword at hu
    rcases prefix_append_split l (l.map Bool.not) u v hu with ⟨q,hq⟩ | ⟨p,q,hp,hq⟩
    · exact (hf u q hq).1
    · have e := congrArg (List.map Bool.not) hq
      simp only [List.map_append,map_not_involutive] at e
      have hs := (hf (p.map Bool.not) (q.map Bool.not) e).2
      rw [disp_complement] at hs
      rw [hp,disp_append]
      omega

/-- Centering the height reflection is an extra condition, not implied by
    the complement condition on steps. -/
def CenteredFit (w h : Int) (l : List Bool) : Prop :=
  Fits w h (antiword l) ∧ 2*h+disp l=w

def SpanAtMost (w : Int) (l : List Bool) : Prop :=
  ∀ u v, u++v=l → -w ≤ 2*disp u-disp l ∧ 2*disp u-disp l ≤ w

theorem centered_width_iff (w : Int) (l : List Bool) :
    (∃ h : Int, CenteredFit w h l) ↔ (w-disp l)%2=0 ∧ SpanAtMost w l := by
  constructor
  · rintro ⟨h,hf,hc⟩
    refine ⟨by omega,?_⟩
    intro u v hu
    have hb := ((full_fit_iff w h l).mp hf) u v hu
    omega
  · rintro ⟨hp,hs⟩
    let h := (w-disp l)/2
    have hc : 2*h+disp l=w := by dsimp [h]; omega
    refine ⟨h, (full_fit_iff w h l).mpr ?_,hc⟩
    intro u v hu
    have hb := hs u v hu
    omega

theorem centered_unique (w h j : Int) (l : List Bool)
    (hh : CenteredFit w h l) (hj : CenteredFit w j l) : h=j := by
  have h1 := hh.2
  have h2 := hj.2
  omega

theorem displacement_bound (l : List Bool) : -(l.length : Int) ≤ disp l ∧ disp l ≤ (l.length : Int) := by
  induction l with
  | nil => simp [disp]
  | cons b l ih => cases b <;> simp [disp] <;> omega

theorem displacement_parity (l : List Bool) : (disp l-(l.length : Int))%2=0 := by
  induction l with
  | nil => simp [disp]
  | cons b l ih => cases b <;> simp [disp] <;> omega

theorem span_bound (l : List Bool) : SpanAtMost (l.length : Int) l := by
  intro u v hu
  have hb := displacement_bound u
  have hc := displacement_bound v
  have he := disp_append u v
  rw [hu] at he
  have hl := congrArg List.length hu
  simp only [List.length_append] at hl
  omega

/-- For sufficiently wide centered strips, parity is the only constraint on
    a halfword. This is the exact domain for the Gaussian-binomial formula. -/
theorem wide_centered_iff (w : Int) (l : List Bool) (hw : (l.length : Int)≤w) :
    (∃ h : Int, CenteredFit w h l) ↔ (w-(l.length : Int))%2=0 := by
  rw [centered_width_iff]
  have hp := displacement_parity l
  constructor
  · intro hh
    have h := hh.1
    omega
  · intro h
    refine ⟨by omega,?_⟩
    intro u v hu
    have hs := span_bound l u v hu
    omega

#print axioms full_fit_iff
#print axioms centered_width_iff
#print axioms centered_unique
#print axioms wide_centered_iff

#print axioms fromFlags_flags
#print axioms flags_fromFlags
#print axioms flags_length
#print axioms half_odd_iff
#print axioms odd_flags_bijection
#print axioms paired_major_global
#print axioms exact_antiword_stats
end MobiusTurns47
