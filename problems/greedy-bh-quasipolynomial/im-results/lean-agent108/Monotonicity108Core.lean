import GreedyPrefix9

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

namespace GreedyBh108
open GreedyBh9

-- Componentwise order on equal-length lists.
def LeVec : List Int → List Int → Prop
  | [], [] => True
  | a::as, b::bs => a ≤ b ∧ LeVec as bs
  | _, _ => False

theorem levec_length (a b : List Int) (h : LeVec a b) : a.length=b.length := by
  induction a generalizing b with
  | nil => cases b <;> simp [LeVec] at h ⊢
  | cons a as ih =>
    cases b with
    | nil => simp [LeVec] at h
    | cons b bs => exact congrArg (·+1) (ih bs h.2)

theorem levec_dot (ws a b : List Int) (h : LeVec a b) (hw : ∀ w∈ws, 0≤w) :
    dot ws a ≤ dot ws b := by
  induction ws generalizing a b with
  | nil => simp [dot]
  | cons w ws ih =>
    cases a with
    | nil => cases b <;> simp [LeVec,dot] at h ⊢
    | cons a as =>
      cases b with
      | nil => simp [LeVec] at h
      | cons b bs =>
        have h1 := Int.mul_le_mul_of_nonneg_left h.1 (hw w (by simp))
        have h2 := ih as bs h.2 (fun z hz => hw z (by simp [hz]))
        simp only [dot]; omega

theorem levec_pos (a b : List Int) (h : LeVec a b) : pos a ≤ pos b := by
  induction a generalizing b with
  | nil => cases b <;> simp [LeVec,pos] at h ⊢
  | cons a as ih =>
    cases b with
    | nil => simp [LeVec] at h
    | cons b bs =>
      have h1 := h.1
      have h2 := ih bs h.2
      simp only [pos,List.map_cons,List.sum_cons] at h2 ⊢
      omega

theorem levec_neg (a b : List Int) (h : LeVec a b) : neg b ≤ neg a := by
  induction a generalizing b with
  | nil => cases b <;> simp [LeVec,neg] at h ⊢
  | cons a as ih =>
    cases b with
    | nil => simp [LeVec] at h
    | cons b bs =>
      have h1 := h.1
      have h2 := ih bs h.2
      simp only [neg,List.map_cons,List.sum_cons] at h2 ⊢
      omega

-- A kernel witness q*d+c, with q>0 and dot(ws,c)=0.
def aff (q : Int) : List Int → List Int → List Int
  | d::ds,c::cs => (q*d+c)::aff q ds cs
  | _,_ => []

theorem aff_length (q : Int) (a c : List Int) (h : a.length=c.length) :
    (aff q a c).length=a.length := by
  induction a generalizing c with
  | nil => simp [aff]
  | cons a as ih =>
    cases c with
    | nil => simp at h
    | cons c cs =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at h
      simp [aff,ih cs h]

theorem aff_le (q : Int) (a b c : List Int) (hq : 0≤q) (h : LeVec a b) :
    LeVec (aff q a c) (aff q b c) := by
  induction a generalizing b c with
  | nil => cases b <;> simp [LeVec,aff] at h ⊢
  | cons a as ih =>
    cases b with
    | nil => simp [LeVec] at h
    | cons b bs =>
      cases c with
      | nil => simp [aff,LeVec]
      | cons c cs =>
        have h1 := Int.mul_le_mul_of_nonneg_left h.1 hq
        exact ⟨by omega, ih bs cs h.2⟩

theorem aff_dot (q : Int) (ws ds cs : List Int) (hd : ds.length=ws.length)
    (hc : cs.length=ws.length) : dot ws (aff q ds cs)=q*dot ws ds+dot ws cs := by
  induction ws generalizing ds cs with
  | nil => simp [dot]
  | cons w ws ih =>
    cases ds with
    | nil => simp at hd
    | cons d ds =>
      cases cs with
      | nil => simp at hc
      | cons c cs =>
        simp only [List.length_cons,Nat.add_right_cancel_iff] at hd hc
        simp only [dot,aff,ih ds cs hd hc,Int.mul_add]
        rw [Int.mul_left_comm w q d]
        omega

-- Canonical digits: each proper lower suffix has value below the next weight.
def Canon : List Int → List Int → Prop
  | [], [] => True
  | w::ws,d::ds => 0≤d ∧ dot ws ds<w ∧ Canon ws ds
  | _,_ => False

theorem canon_length (ws ds : List Int) (h : Canon ws ds) : ds.length=ws.length := by
  induction ws generalizing ds with
  | nil => cases ds <;> simp [Canon] at h ⊢
  | cons w ws ih =>
    cases ds with
    | nil => simp [Canon] at h
    | cons d ds => exact congrArg (·+1) (ih ds h.2.2)

theorem canon_dot_nonneg (ws ds : List Int) (h : Canon ws ds) (hw : ∀ w∈ws, 0≤w) : 0≤dot ws ds := by
  induction ws generalizing ds with
  | nil => simp [dot]
  | cons w ws ih =>
    cases ds with
    | nil => simp [dot]
    | cons d ds =>
      have h1 := Int.mul_nonneg (hw w (by simp)) h.1
      have h2 := ih ds h.2.2 (fun z hz => hw z (by simp [hz]))
      simp only [dot]; omega

def badCanon : List Int → List Int → Bool
  | w::ws,d::ds => decide (w≤dot ws ds) || badCanon ws ds
  | _,_ => false

theorem badCanon_sound (ws lo ds : List Int) (hw : ∀ w∈ws, 0≤w)
    (hc : Canon ws ds) (hl : LeVec lo ds) : badCanon ws lo=false := by
  induction ws generalizing lo ds with
  | nil => simp [badCanon]
  | cons w ws ih =>
    cases ds with
    | nil => simp [Canon] at hc
    | cons d ds =>
      cases lo with
      | nil => simp [LeVec] at hl
      | cons a as =>
        have hw' : ∀ z∈ws, 0≤z := fun z hz => hw z (by simp [hz])
        have h1 := levec_dot ws as ds hl.2 hw'
        have h2 := hc.2.1
        have h3 := ih as ds hw' hc.2.2 hl.2
        simp [badCanon,h3,show ¬w≤dot ws as by omega]

-- Split a box by an arbitrary integer coordinate threshold.
def setAt : List Int → Nat → Int → List Int
  | [],_,_ => []
  | _::as,0,k => k::as
  | a::as,i+1,k => a::setAt as i k

def readAt : List Int → Nat → Int
  | [],_ => 0
  | a::_,0 => a
  | _::as,i+1 => readAt as i

theorem upper_split (a b : List Int) (i : Nat) (k : Int) (h : LeVec a b)
    (hk : readAt a i≤k) : LeVec a (setAt b i k) := by
  induction i generalizing a b with
  | zero =>
    cases a <;> cases b <;> simp_all [LeVec,readAt,setAt]
  | succ i ih =>
    cases a with
    | nil => cases b <;> simp_all [LeVec,setAt]
    | cons a as =>
      cases b with
      | nil => simp [LeVec] at h
      | cons b bs => exact ⟨h.1,ih as bs h.2 hk⟩

theorem lower_split (a b : List Int) (i : Nat) (k : Int) (h : LeVec a b)
    (hk : k≤readAt b i) : LeVec (setAt a i k) b := by
  induction i generalizing a b with
  | zero =>
    cases a <;> cases b <;> simp_all [LeVec,readAt,setAt]
  | succ i ih =>
    cases a with
    | nil => cases b <;> simp_all [LeVec,setAt]
    | cons a as =>
      cases b with
      | nil => simp [LeVec] at h
      | cons b bs => exact ⟨h.1,ih as bs h.2 hk⟩

-- A positive answer covers every canonical tuple in the box below limit.
def Covered (h : Int) (ws : List Int) (limit : Int) (lo hi : List Int) : Prop :=
  ∀ ds, Canon ws ds → dot ws ds<limit → LeVec lo ds → LeVec ds hi →
    Forbidden h ws (dot ws ds)

theorem covered_split (h : Int) (ws : List Int) (limit : Int) (lo hi : List Int)
    (i : Nat) (k : Int)
    (hl : Covered h ws limit lo (setAt hi i k))
    (hr : Covered h ws limit (setAt lo i (k+1)) hi) : Covered h ws limit lo hi := by
  intro ds hc hd hlow hhigh
  by_cases hk : readAt ds i≤k
  · exact hl ds hc hd hlow (upper_split ds hi i k hhigh hk)
  · exact hr ds hc hd (lower_split lo ds i (k+1) hlow (by omega)) hhigh

inductive Tree where
  | invalid
  | witness (q : Int) (c : List Int)
  | branch (i : Nat) (k : Int) (l r : Tree)
  deriving Repr

def check (h : Int) (ws : List Int) (limit : Int) : List Int → List Int → Tree → Bool
  | lo,_,.invalid => badCanon ws lo || decide (limit≤dot ws lo)
  | lo,hi,.witness q c => decide (1≤q ∧ q≤h ∧ c.length=ws.length ∧ dot ws c=0 ∧
      pos (aff q hi c)≤h ∧ neg (aff q lo c)≤h-q)
  | lo,hi,.branch i k l r => check h ws limit lo (setAt hi i k) l &&
      check h ws limit (setAt lo i (k+1)) hi r

theorem check_sound (h : Int) (ws : List Int) (limit : Int) (lo hi : List Int)
    (tree : Tree) (hw : ∀ w∈ws, 0≤w) (hcheck : check h ws limit lo hi tree=true) :
    Covered h ws limit lo hi := by
  induction tree generalizing lo hi with
  | invalid =>
    intro ds hc hd hlow hhigh
    simp only [check,Bool.or_eq_true,decide_eq_true_eq] at hcheck
    have hb := badCanon_sound ws lo ds hw hc hlow
    have hh := levec_dot ws lo ds hlow hw
    rcases hcheck with h1|h2
    · rw [hb] at h1; contradiction
    · omega
  | witness q c =>
    simp only [check,decide_eq_true_eq] at hcheck
    rcases hcheck with ⟨hq,hqh,hc,hd,hp,hn⟩
    intro ds hcan hlimit hlow hhigh
    have he := canon_length ws ds hcan
    refine ⟨q,aff q ds c,hq,hqh,aff_length q ds c (he.trans hc.symm) |>.trans he,?_,?_,?_⟩
    · exact Int.le_trans (levec_pos _ _ (aff_le q ds hi c (by omega) hhigh)) hp
    · exact Int.le_trans (levec_neg _ _ (aff_le q lo ds c (by omega) hlow)) hn
    · rw [aff_dot q ws ds c he hc,hd,Int.add_zero]
  | branch i k l r ihl ihr =>
    simp only [check,Bool.and_eq_true] at hcheck
    exact covered_split h ws limit lo hi i k (ihl _ _ hcheck.1) (ihr _ _ hcheck.2)

-- Every nonnegative integer has canonical digits if the final weight is 1.
def LastOne : List Int → Prop
  | [] => False
  | [w] => w=1
  | _::ws => LastOne ws

def digits : List Int → Int → List Int
  | [],_ => []
  | w::ws,x => (x/w)::digits ws (x%w)

theorem digits_correct (ws : List Int) (x : Int) (hx : 0≤x)
    (hw : ∀ w∈ws, 0<w) (hl : LastOne ws) : Canon ws (digits ws x) ∧ dot ws (digits ws x)=x := by
  induction ws generalizing x with
  | nil => simp [LastOne] at hl
  | cons w ws ih =>
    have hp := hw w (by simp)
    have hq : 0≤x/w := Int.ediv_nonneg hx (by omega)
    cases ws with
    | nil =>
      have he : w=1 := hl
      subst w
      simp [digits,dot,Canon,hx]
    | cons v vs =>
      have hr := Int.emod_nonneg x (show w≠0 by omega)
      have hlt := Int.emod_lt_of_pos x hp
      have hwt : ∀ z∈v::vs, 0<z := fun z hz => hw z (by simp [hz])
      have hlast : LastOne (v::vs) := hl
      obtain ⟨hc,hd⟩ := ih (x%w) hr hwt hlast
      constructor
      · exact ⟨hq,by rw [hd]; exact hlt,hc⟩
      · simp only [digits,dot]
        change w*(x/w)+dot (v::vs) (digits (v::vs) (x%w))=x
        rw [hd]
        exact Int.mul_ediv_add_emod x w

def zeros : List Int → List Int
  | [] => []
  | _::ws => 0::zeros ws

def maxDigits (prev : Int) : List Int → List Int
  | [] => []
  | w::ws => (prev-1)/w :: maxDigits w ws

theorem canon_bounds (ws ds : List Int) (prev : Int) (hw : ∀ w∈ws, 0<w)
    (hc : Canon ws ds) (hprev : dot ws ds<prev) : LeVec (zeros ws) ds ∧ LeVec ds (maxDigits prev ws) := by
  induction ws generalizing ds prev with
  | nil => cases ds <;> simp_all [Canon,zeros,maxDigits,LeVec]
  | cons w ws ih =>
    cases ds with
    | nil => simp [Canon] at hc
    | cons d ds =>
      have hwp := hw w (by simp)
      have hwt : ∀ z∈ws, 0<z := fun z hz => hw z (by simp [hz])
      have hn := canon_dot_nonneg ws ds hc.2.2 (fun z hz => by have h := hwt z hz; omega)
      have hmul : d*w≤prev-1 := by
        simp only [dot] at hprev
        rw [Int.mul_comm]
        omega
      have hbound := (Int.le_ediv_iff_mul_le hwp).mpr hmul
      obtain ⟨hl,hu⟩ := ih ds w hwt hc.2.2 hc.2.1
      exact ⟨⟨hc.1,hl⟩,⟨hbound,hu⟩⟩

-- Two boxes cover the entire range between old maximum and candidate:
-- top digit 1..floor(x/w)-1, or top digit exactly floor(x/w).
theorem coverage_to_forbidden (h w x : Int) (ws : List Int) (hw : ∀ z∈w::ws, 0<z)
    (hl : LastOne (w::ws))
    (hfull : Covered h (w::ws) x (1::zeros ws) ((x/w-1)::maxDigits w ws))
    (hpart : Covered h (w::ws) x ((x/w)::zeros ws) ((x/w)::maxDigits w ws)) :
    ∀ y, w<y → y<x → Forbidden h (w::ws) y := by
  intro y hy hyx
  have hwp := hw w (by simp)
  have hyn : 0≤y := by omega
  obtain ⟨hc,he⟩ := digits_correct (w::ws) y hyn hw hl
  change Canon (w::ws) ((y/w)::digits ws (y%w)) at hc
  change dot (w::ws) ((y/w)::digits ws (y%w))=y at he
  obtain ⟨hlo,hhi⟩ := canon_bounds ws (digits ws (y%w)) w (fun z hz => hw z (by simp [hz])) hc.2.2 hc.2.1
  have h1 : 1≤y/w := (Int.le_ediv_iff_mul_le hwp).mpr (by omega)
  have h2 : y/w≤x/w := Int.ediv_le_ediv (by omega) (by omega)
  have hval : dot (w::ws) ((y/w)::digits ws (y%w))<x := by rw [he]; exact hyx
  by_cases hlt : y/w<x/w
  · have hh := hfull _ hc hval ⟨h1,hlo⟩ ⟨by omega,hhi⟩
    rwa [he] at hh
  · have heq : y/w=x/w := by omega
    have hh := hpart _ hc hval ⟨by omega,hlo⟩ ⟨by omega,hhi⟩
    rwa [he] at hh

-- Complete exact greedy extension; no unproved assertion about earlier terms.
theorem extend_certified (h w x : Int) (ws : List Int)
    (hg : GreedyPrefix h (w::ws)) (hl : LastOne (w::ws)) (hx : w<x)
    (had : forbiddenSearch h (w::ws) x=false)
    (hfull : Covered h (w::ws) x (1::zeros ws) ((x/w-1)::maxDigits w ws))
    (hpart : Covered h (w::ws) x ((x/w)::zeros ws) ((x/w)::maxDigits w ws)) :
    GreedyPrefix h (x::w::ws) := by
  have hw := greedyPrefix_pos h (w::ws) hg
  apply greedy_extend h x (w::ws) hg hx
  · intro hf
    have hh := (forbiddenSearch_correct h x (w::ws) hw).mpr hf
    rw [had] at hh; contradiction
  · exact coverage_to_forbidden h w x ws hw hl hfull hpart

#print axioms check_sound
#print axioms coverage_to_forbidden
#print axioms extend_certified
end GreedyBh108
