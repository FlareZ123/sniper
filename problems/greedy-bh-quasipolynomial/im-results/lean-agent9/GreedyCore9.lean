import Std
import Lean

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

namespace GreedyBh9

-- A count vector records the multiplicity of each positive weight.
-- The zero multiplicity is uniquely h - sum counts, so the mass <= h
-- convention is exactly the original multiset-of-h convention for distinct
-- positive weights together with zero.
def dot : List Int → List Int → Int
  | w :: ws, e :: es => w*e + dot ws es
  | _, _ => 0

def GoodCounts (h : Int) (ws xs : List Int) : Prop :=
  xs.length = ws.length ∧ (∀ x ∈ xs, 0 ≤ x) ∧ xs.sum ≤ h

def Bh (h : Int) (ws : List Int) : Prop :=
  ∀ u v : List Int, GoodCounts h ws u → GoodCounts h ws v → dot ws u = dot ws v → u = v

def pos (e : List Int) : Int := (e.map (fun x => max x 0)).sum
def neg (e : List Int) : Int := (e.map (fun x => max (-x) 0)).sum

def diff : List Int → List Int → List Int
  | u :: us, v :: vs => (u-v) :: diff us vs
  | _, _ => []

def Forbidden (h : Int) (ws : List Int) (x : Int) : Prop :=
  ∃ q : Int, ∃ e : List Int, 1 ≤ q ∧ q ≤ h ∧ e.length = ws.length ∧
    pos e ≤ h ∧ neg e ≤ h-q ∧ q*x = dot ws e

theorem diff_length (u v : List Int) (he : u.length = v.length) : (diff u v).length = u.length := by
  induction u generalizing v with
  | nil => simp [diff]
  | cons a u ih =>
    cases v with
    | nil => simp at he
    | cons b v =>
      simp only [List.length_cons, Nat.add_right_cancel_iff] at he
      simp [diff, ih v he]

theorem dot_diff (ws u v : List Int) (hu : ws.length = u.length) (hv : ws.length = v.length) :
    dot ws (diff u v) = dot ws u - dot ws v := by
  induction ws generalizing u v with
  | nil => simp [dot]
  | cons w ws ih =>
    cases u with
    | nil => simp at hu
    | cons a u =>
      cases v with
      | nil => simp at hv
      | cons b v =>
        simp only [List.length_cons, Nat.add_right_cancel_iff] at hu hv
        simp only [dot, diff, ih u v hu hv, Int.mul_sub]
        omega

theorem pos_diff_le (u v : List Int) (hu : ∀ x ∈ u, 0 ≤ x) (hv : ∀ x ∈ v, 0 ≤ x) (he : u.length = v.length) :
    pos (diff u v) ≤ u.sum := by
  induction u generalizing v with
  | nil => simp [diff, pos]
  | cons a u ih =>
    cases v with
    | nil => simp at he
    | cons b v =>
      have ha := hu a (by simp)
      have hb := hv b (by simp)
      have hut : ∀ x ∈ u, 0 ≤ x := fun x hx => hu x (by simp [hx])
      have hvt : ∀ x ∈ v, 0 ≤ x := fun x hx => hv x (by simp [hx])
      simp only [List.length_cons, Nat.add_right_cancel_iff] at he
      have ht := ih v hut hvt he
      simp only [diff, pos, List.map_cons, List.sum_cons] at ht ⊢
      omega

theorem neg_diff_le (u v : List Int) (hu : ∀ x ∈ u, 0 ≤ x) (hv : ∀ x ∈ v, 0 ≤ x) (he : u.length = v.length) :
    neg (diff u v) ≤ v.sum := by
  induction u generalizing v with
  | nil =>
    cases v with
    | nil => simp [diff, neg]
    | cons b v => simp at he
  | cons a u ih =>
    cases v with
    | nil => simp at he
    | cons b v =>
      have ha := hu a (by simp)
      have hb := hv b (by simp)
      have hut : ∀ x ∈ u, 0 ≤ x := fun x hx => hu x (by simp [hx])
      have hvt : ∀ x ∈ v, 0 ≤ x := fun x hx => hv x (by simp [hx])
      simp only [List.length_cons, Nat.add_right_cancel_iff] at he
      have ht := ih v hut hvt he
      simp only [diff, neg, List.map_cons, List.sum_cons] at ht ⊢
      omega

theorem dot_signed (ws e : List Int) :
    dot ws e = dot ws (e.map (fun x => max x 0)) - dot ws (e.map (fun x => max (-x) 0)) := by
  induction ws generalizing e with
  | nil => simp [dot]
  | cons w ws ih =>
    cases e with
    | nil => simp [dot]
    | cons x e =>
      simp only [dot, List.map_cons, ih e]
      have hx : max x 0 - max (-x) 0 = x := by omega
      have hm := congrArg (fun z : Int => w*z) hx
      simp only [Int.mul_sub] at hm
      omega

theorem forbidden_not_Bh (h : Int) (ws : List Int) (x : Int) (hf : Forbidden h ws x) : ¬ Bh h (x::ws) := by
  rintro hb
  obtain ⟨q,e,hq,hqh,he,hp,hn,hd⟩ := hf
  let u := e.map (fun z => max z 0)
  let v := e.map (fun z => max (-z) 0)
  have hu : GoodCounts h (x::ws) (0::u) := by
    constructor
    · simp [u, he]
    constructor
    · intro z hz
      simp [u] at hz
      rcases hz with rfl | ⟨a,ha,rfl⟩ <;> omega
    · simpa [u,pos] using hp
  have hv : GoodCounts h (x::ws) (q::v) := by
    constructor
    · simp [v, he]
    constructor
    · intro z hz
      simp [v] at hz
      rcases hz with rfl | ⟨a,ha,rfl⟩ <;> omega
    · simp [v]; unfold neg at hn; omega
  have hs := dot_signed ws e
  change dot ws e = dot ws u - dot ws v at hs
  have hd' : dot (x::ws) (0::u) = dot (x::ws) (q::v) := by
    simp only [dot, Int.mul_zero, Int.zero_add]
    rw [Int.mul_comm x q]
    omega
  have hc := hb (0::u) (q::v) hu hv hd'
  have heq : (0:Int) = q := (List.cons.inj hc).1
  omega

theorem prepend_Bh_iff (h : Int) (ws : List Int) (x : Int) :
    Bh h (x::ws) ↔ Bh h ws ∧ ¬ Forbidden h ws x := by
  constructor
  · intro hb
    constructor
    · intro u v hu hv he
      have hu' : GoodCounts h (x::ws) (0::u) := by
        rcases hu with ⟨hl,hn,hs⟩
        simp only [GoodCounts,List.length_cons,hl, true_and,List.sum_cons,Int.zero_add]
        exact ⟨by intro z hz; simp at hz; rcases hz with rfl|hz; exact Int.le_refl 0; exact hn z hz, hs⟩
      have hv' : GoodCounts h (x::ws) (0::v) := by
        rcases hv with ⟨hl,hn,hs⟩
        simp only [GoodCounts,List.length_cons,hl, true_and,List.sum_cons,Int.zero_add]
        exact ⟨by intro z hz; simp at hz; rcases hz with rfl|hz; exact Int.le_refl 0; exact hn z hz, hs⟩
      have hh : dot (x::ws) (0::u) = dot (x::ws) (0::v) := by simpa [dot] using he
      exact (List.cons.inj (hb (0::u) (0::v) hu' hv' hh)).2
    · intro hf
      exact forbidden_not_Bh h ws x hf hb
  · rintro ⟨hb,hf⟩ u v hu hv he
    cases u with
    | nil => simp [GoodCounts] at hu
    | cons a us =>
      cases v with
      | nil => simp [GoodCounts] at hv
      | cons b vs =>
        rcases hu with ⟨hul,hun,hus⟩
        rcases hv with ⟨hvl,hvn,hvs⟩
        simp only [List.length_cons, Nat.add_right_cancel_iff] at hul hvl
        simp only [List.sum_cons] at hus hvs
        simp only [dot] at he
        have ha : 0 ≤ a := hun a (by simp)
        have hb0 : 0 ≤ b := hvn b (by simp)
        have hun' : ∀ z ∈ us, 0 ≤ z := fun z hz => hun z (by simp [hz])
        have hvn' : ∀ z ∈ vs, 0 ≤ z := fun z hz => hvn z (by simp [hz])
        have hmass (l : List Int) (hl : ∀ z ∈ l, 0 ≤ z) : 0 ≤ l.sum := by
          induction l with
          | nil => simp
          | cons z zs ih =>
            have hz := hl z (by simp)
            have hzs := ih (fun y hy => hl y (by simp [hy]))
            simp only [List.sum_cons]; omega
        have hus0 := hmass us hun'
        have hvs0 := hmass vs hvn'
        by_cases hab : a=b
        · subst b
          have hu' : GoodCounts h ws us := ⟨hul,hun',by omega⟩
          have hv' : GoodCounts h ws vs := ⟨hvl,hvn',by omega⟩
          have htail : dot ws us = dot ws vs := by omega
          rw [hb us vs hu' hv' htail]
        · exfalso; apply hf
          by_cases hlt : a<b
          · refine ⟨b-a,diff us vs,by omega,by omega,diff_length us vs (hul.trans hvl.symm) |>.trans hul,?_,?_,?_⟩
            · have hp := pos_diff_le us vs hun' hvn' (hul.trans hvl.symm); omega
            · have hn := neg_diff_le us vs hun' hvn' (hul.trans hvl.symm); omega
            · rw [dot_diff ws us vs hul.symm hvl.symm,Int.sub_mul,Int.mul_comm b x,Int.mul_comm a x]; omega
          · refine ⟨a-b,diff vs us,by omega,by omega,diff_length vs us (hvl.trans hul.symm) |>.trans hvl,?_,?_,?_⟩
            · have hp := pos_diff_le vs us hvn' hun' (hvl.trans hul.symm); omega
            · have hn := neg_diff_le vs us hvn' hun' (hvl.trans hul.symm); omega
            · rw [dot_diff ws vs us hvl.symm hul.symm,Int.sub_mul,Int.mul_comm a x,Int.mul_comm b x]; omega

-- A general quantitative cutoff used in the EQP proof.
theorem dot_upper (ws e : List Int) (M : Int) (hM : 0 ≤ M) (hw : ∀ w ∈ ws, 0 ≤ w ∧ w ≤ M) :
    dot ws e ≤ M * pos e := by
  induction ws generalizing e with
  | nil =>
    simp only [dot]
    have hp : 0 ≤ pos e := by
      induction e with
      | nil => simp [pos]
      | cons a e ih => simp only [pos,List.map_cons,List.sum_cons] at *; omega
    exact Int.mul_nonneg hM hp
  | cons w ws ih =>
    cases e with
    | nil => simp [dot,pos]
    | cons a e =>
      have hw0 := hw w (by simp)
      have hwt : ∀ z ∈ ws, 0 ≤ z ∧ z ≤ M := fun z hz => hw z (by simp [hz])
      have ht := ih e hwt
      have hp : 0 ≤ max a 0 := by omega
      have h1 := Int.mul_le_mul_of_nonneg_left (show a ≤ max a 0 by omega) hw0.1
      have h2 := Int.mul_le_mul_of_nonneg_right hw0.2 hp
      simp only [dot,pos,List.map_cons,List.sum_cons,Int.mul_add] at *
      omega

theorem forbidden_bound (h M x : Int) (ws : List Int) (hM : 0 ≤ M)
    (hw : ∀ w ∈ ws, 0 ≤ w ∧ w ≤ M) (hf : Forbidden h ws x) :
    ∃ q : Int, 1 ≤ q ∧ q ≤ h ∧ q*x ≤ M*h := by
  obtain ⟨q,e,hq,hqh,he,hp,hn,hd⟩ := hf
  refine ⟨q,hq,hqh,?_⟩
  have h1 := dot_upper ws e M hM hw
  have h2 := Int.mul_le_mul_of_nonneg_left hp hM
  omega

#print axioms prepend_Bh_iff
#print axioms forbidden_bound

end GreedyBh9
