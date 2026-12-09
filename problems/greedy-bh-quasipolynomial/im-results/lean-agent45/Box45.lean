import GreedyPrefix9

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

namespace GreedyBh9
namespace Box45

abbrev Box := List (Int × Int)
def low (b : Box) : List Int := b.map Prod.fst
def high (b : Box) : List Int := b.map Prod.snd

def Inside : Box → List Int → Prop
  | [], [] => True
  | (a,b)::bs, d::ds => a ≤ d ∧ d ≤ b ∧ Inside bs ds
  | _, _ => False

def Canon : List Int → List Int → Prop
  | [], [] => True
  | w::ws, d::ds => 0≤d ∧ dot ws ds < w ∧ Canon ws ds
  | _, _ => False

def cutHi : Box → Nat → Int → Box
  | [], _, _ => []
  | (l,_)::bs, 0, m => (l,m)::bs
  | x::bs, i+1, m => x::cutHi bs i m

def cutLo : Box → Nat → Int → Box
  | [], _, _ => []
  | (_,r)::bs, 0, m => (m,r)::bs
  | x::bs, i+1, m => x::cutLo bs i m

theorem inside_split (b : Box) (ds : List Int) (i : Nat) (m : Int) (h : Inside b ds) :
    Inside (cutHi b i m) ds ∨ Inside (cutLo b i (m+1)) ds := by
  induction b generalizing ds i with
  | nil => exact Or.inl (by simpa [cutHi] using h)
  | cons p bs ih =>
    obtain ⟨l,r⟩ := p
    cases ds with
    | nil => simp [Inside] at h
    | cons d ds =>
      rcases h with ⟨hl,hr,ht⟩
      cases i with
      | zero =>
        by_cases hd : d≤m
        · exact Or.inl ⟨hl,hd,ht⟩
        · exact Or.inr ⟨by omega,hr,ht⟩
      | succ i =>
        rcases ih ds i ht with h'|h'
        · exact Or.inl ⟨hl,hr,h'⟩
        · exact Or.inr ⟨hl,hr,h'⟩

theorem inside_length (b : Box) (d : List Int) (h : Inside b d) : d.length=b.length := by
  induction b generalizing d with
  | nil => cases d <;> simp [Inside] at *
  | cons p bs ih =>
    obtain ⟨l,r⟩ := p
    cases d with
    | nil => simp [Inside] at h
    | cons d ds => exact congrArg Nat.succ (ih ds h.2.2)

theorem dot_low_le (ws : List Int) (bs : Box) (ds : List Int)
    (hw : ∀ w∈ws, 0≤w) (h : Inside bs ds) : dot ws (low bs) ≤ dot ws ds := by
  induction ws generalizing bs ds with
  | nil => simp [dot]
  | cons w ws ih =>
    cases bs with
    | nil => cases ds <;> simp [Inside,low,dot] at *
    | cons p bs =>
      obtain ⟨l,r⟩ := p
      cases ds with
      | nil => simp [Inside] at h
      | cons d ds =>
        have hw0 := hw w (by simp)
        have hwt : ∀ z∈ws, 0≤z := fun z hz => hw z (by simp [hz])
        have ht := ih bs ds hwt h.2.2
        have hm := Int.mul_le_mul_of_nonneg_left h.1 hw0
        simpa [low,dot] using Int.add_le_add hm ht

def badSuffix : List Int → Box → Bool
  | w::ws, _::bs => decide (w ≤ dot ws (low bs)) || badSuffix ws bs
  | _, _ => false

theorem badSuffix_sound (ws : List Int) (bs : Box) (ds : List Int)
    (hw : ∀ w∈ws, 0≤w) (hi : Inside bs ds) (hc : Canon ws ds)
    (hb : badSuffix ws bs=true) : False := by
  induction ws generalizing bs ds with
  | nil => simp [badSuffix] at hb
  | cons w ws ih =>
    cases bs with
    | nil => simp [badSuffix] at hb
    | cons p bs =>
      obtain ⟨l,r⟩ := p
      cases ds with
      | nil => simp [Inside] at hi
      | cons d ds =>
        have hwt : ∀ z∈ws, 0≤z := fun z hz => hw z (by simp [hz])
        simp only [badSuffix,Bool.or_eq_true,decide_eq_true_eq] at hb
        rcases hb with hh|hh
        · have hh' := dot_low_le ws bs ds hwt hi.2.2
          have hc' := hc.2.1
          omega
        · exact ih bs ds hwt hi.2.2 hc.2.2 hh

def adjust (q : Int) : List Int → Box → List Int → List Int
  | u::us,(l,_)::bs,d::ds => (u+q*(d-l))::adjust q us bs ds
  | _,_,_ => []

theorem adjust_stats (q : Int) (ws us : List Int) (bs : Box) (ds : List Int)
    (hq : 0≤q) (hu : us.length=ws.length) (hb : bs.length=ws.length)
    (hi : Inside bs ds) :
    (adjust q us bs ds).length=ws.length ∧
    dot ws (adjust q us bs ds)=dot ws us+q*(dot ws ds-dot ws (low bs)) ∧
    pos (adjust q us bs ds)≤pos (adjust q us bs (high bs)) ∧
    neg (adjust q us bs ds)≤neg us := by
  induction ws generalizing us bs ds with
  | nil =>
    have h1 : us=[] := by simpa using hu
    have h2 : bs=[] := by simpa using hb
    subst us; subst bs
    cases ds <;> simp [Inside,adjust,dot,low,high,pos,neg] at *
  | cons w ws ih =>
    cases us with
    | nil => simp at hu
    | cons u us =>
      cases bs with
      | nil => simp at hb
      | cons p bs =>
        obtain ⟨l,r⟩ := p
        cases ds with
        | nil => simp [Inside] at hi
        | cons d ds =>
          simp only [List.length_cons,Nat.add_right_cancel_iff] at hu hb
          obtain ⟨hLen,hDot,hPos,hNeg⟩ := ih us bs ds hu hb hi.2.2
          have hdl : 0≤d-l := by have := hi.1; omega
          have hdr : d-l≤r-l := by have := hi.2.1; omega
          have h1 := Int.mul_nonneg hq hdl
          have h2 := Int.mul_le_mul_of_nonneg_left hdr hq
          refine ⟨by simp [adjust,hLen],?_,?_,?_⟩
          · simp only [adjust,dot,low,List.map_cons,Prod.fst,hDot]
            simp [Int.mul_add,Int.mul_sub,Int.mul_assoc,Int.mul_left_comm,Int.mul_comm,Int.add_assoc,Int.add_left_comm,Int.add_comm,Int.sub_eq_add_neg,Int.mul_neg] <;> omega
          · simp only [adjust,high,List.map_cons,Prod.snd,pos,List.sum_cons] at *
            omega
          · simp only [adjust,neg,List.map_cons,List.sum_cons] at *
            omega

def checkW (h : Int) (ws : List Int) (bs : Box) (q : Int) (u : List Int) : Bool :=
  decide (1≤q ∧ q≤h ∧ u.length=ws.length ∧ bs.length=ws.length ∧
    dot ws u=q*dot ws (low bs) ∧
    pos (adjust q u bs (high bs))≤h ∧ neg u≤h-q)

theorem checkW_sound (h : Int) (ws : List Int) (bs : Box) (q : Int) (u ds : List Int)
    (hi : Inside bs ds) (hc : checkW h ws bs q u=true) : Forbidden h ws (dot ws ds) := by
  simp only [checkW,decide_eq_true_eq] at hc
  obtain ⟨hq,hqh,hu,hb,hd,hp,hn⟩ := hc
  obtain ⟨hl,he,hpp,hnn⟩ := adjust_stats q ws u bs ds (by omega) hu hb hi
  refine ⟨q,adjust q u bs ds,hq,hqh,hl,by omega,by omega,?_⟩
  rw [he,hd,Int.mul_sub]
  omega

inductive Cert where
  | empty
  | witness (q : Int) (u : List Int)
  | split (i : Nat) (m : Int) (l r : Cert)
  deriving Inhabited

def check (h : Int) (ws : List Int) (R : Int) (bs : Box) : Cert → Bool
  | .empty => badSuffix ws bs || decide (R < dot ws.tail (low bs.tail))
  | .witness q u => checkW h ws bs q u
  | .split i m l r => check h ws R (cutHi bs i m) l && check h ws R (cutLo bs i (m+1)) r

def Covers (h : Int) (ws : List Int) (R : Int) (bs : Box) : Prop :=
  ∀ ds, Inside bs ds → Canon ws ds → dot ws.tail ds.tail≤R → Forbidden h ws (dot ws ds)

theorem cover_join (h : Int) (ws : List Int) (R : Int) (bs : Box) (i : Nat) (m : Int)
    (hl : Covers h ws R (cutHi bs i m)) (hr : Covers h ws R (cutLo bs i (m+1))) : Covers h ws R bs := by
  intro ds hi hc hR
  rcases inside_split bs ds i m hi with hh|hh
  · exact hl ds hh hc hR
  · exact hr ds hh hc hR

theorem check_sound (h : Int) (ws : List Int) (R : Int) (bs : Box) (c : Cert)
    (hw : ∀ w∈ws, 0≤w) (hc : check h ws R bs c=true) : Covers h ws R bs := by
  induction c generalizing bs with
  | empty =>
    intro ds hi hCan hR
    exfalso
    simp only [check,Bool.or_eq_true,decide_eq_true_eq] at hc
    rcases hc with hh|hh
    · exact badSuffix_sound ws bs ds hw hi hCan hh
    · have hwt : ∀ w∈ws.tail, 0≤w := fun w hw' => hw w (List.mem_of_mem_tail hw')
      have hit : Inside bs.tail ds.tail := by
        cases bs with
        | nil => cases ds <;> simp [Inside] at *
        | cons p bs =>
          obtain ⟨l,r⟩ := p
          cases ds with
          | nil => simp [Inside] at hi
          | cons d ds => exact hi.2.2
      have hd := dot_low_le ws.tail bs.tail ds.tail hwt hit
      omega
  | witness q u =>
    intro ds hi hCan hR
    exact checkW_sound h ws bs q u ds hi hc
  | split i m l r ihl ihr =>
    simp only [check,Bool.and_eq_true] at hc
    exact cover_join h ws R bs i m (ihl _ hc.1) (ihr _ hc.2)

#print axioms check_sound
end Box45
end GreedyBh9
