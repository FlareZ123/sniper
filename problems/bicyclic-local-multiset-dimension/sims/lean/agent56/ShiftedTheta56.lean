import Std

namespace ShiftedTheta56

def swap (a b c d : Int) : Prop := a = d ∧ b = c ∧ a ≠ b

def tent (a b l x : Int) : Int := min (a+x) (b+l-x)

theorem shifted_arc (l m e f : Int) (_hl : 0 < l) (_hm : 0 < m)
    (h1 : -l < f-e) (h2 : f-e < l) (h3 : -m < f-e) (h4 : f-e < m)
    (hp : (l+f-e)%2 = 1) :
    ∃ x : Int, 0 ≤ x ∧ x+1 ≤ l ∧
      swap (e+min x (l+m-x)) (f+min (l-x) (m+x))
           (e+min (x+1) (l+m-(x+1))) (f+min (l-(x+1)) (m+x+1)) := by
  let x := (l+f-e)/2
  have hx : 2*x+1=l+f-e := by omega
  have ha : x ≤ l+m-x := by omega
  have hb : x+1 ≤ l+m-(x+1) := by omega
  have hc : l-x ≤ m+x := by omega
  have hd : l-(x+1) ≤ m+x+1 := by omega
  refine ⟨x, by omega, by omega, ?_⟩
  simp only [Int.min_eq_left ha, Int.min_eq_left hb, Int.min_eq_left hc, Int.min_eq_left hd, swap]
  omega

theorem external_cross (a b c d l : Int)
    (hab : -l ≤ b-a ∧ b-a ≤ l) (hcd : -l ≤ d-c ∧ d-c ≤ l)
    (hac : a<c) (hdb : d<b) (hp : (d+l-a)%2=1) :
    ∃ x : Int, 0≤x ∧ x+1≤l ∧ swap (tent a b l x) (tent c d l x)
      (tent a b l (x+1)) (tent c d l (x+1)) := by
  let x := (d+l-a)/2
  have hx : 2*x+1=d+l-a := by omega
  have ha : a+x ≤ b+l-x := by omega
  have hb : a+(x+1) ≤ b+l-(x+1) := by omega
  have hc : d+l-x ≤ c+x := by omega
  have hd : d+l-(x+1) ≤ c+(x+1) := by omega
  refine ⟨x, by omega, by omega, ?_⟩
  simp only [tent, Int.min_eq_left ha, Int.min_eq_left hb, Int.min_eq_right hc, Int.min_eq_right hd, swap]
  omega

theorem same_left_flat (a b c l : Int) (ha : 0≤a) (hl : a<l) (hp : (a+l)%2=1) :
    ∃ x : Int, 0≤x ∧ x+1≤l ∧
      tent b (b+a) l x = tent b (b+a) l (x+1) ∧
      tent c (c+a) l x = tent c (c+a) l (x+1) := by
  let x := (a+l)/2
  have hx : 2*x+1=a+l := by omega
  have hb1 : b+x ≤ b+a+l-x := by omega
  have hb2 : b+a+l-(x+1) ≤ b+(x+1) := by omega
  have hc1 : c+x ≤ c+a+l-x := by omega
  have hc2 : c+a+l-(x+1) ≤ c+(x+1) := by omega
  refine ⟨x, by omega, by omega, ?_⟩
  simp only [tent, Int.min_eq_left hb1, Int.min_eq_right hb2, Int.min_eq_left hc1, Int.min_eq_right hc2]
  omega

theorem central_marked_swap (a k alpha t : Int)
    (ha : 1≤a) (hk : 1≤k) (halpha : 0≤alpha ∧ alpha≤k)
    (ht : k+1≤t ∧ t≤a+k) (hdom : a+2*k+1-t > alpha+a)
    (hp : (alpha+t)%2=0) :
    let l := a+2*k+1
    ∃ x : Int, t≤x ∧ 0≤x ∧ x+1≤l ∧
      swap (tent alpha (alpha+a) l x) (x-t)
        (tent alpha (alpha+a) l (x+1)) (x+1-t) := by
  let l := a+2*k+1
  let x := (alpha+a+l+t)/2
  have hx : 2*x+1=alpha+a+l+t := by omega
  have h1 : alpha+a+l-x ≤ alpha+x := by omega
  have h2 : alpha+a+l-(x+1) ≤ alpha+(x+1) := by omega
  refine ⟨x, by omega, by omega, by omega, ?_⟩
  simp only [tent, Int.min_eq_right h1, Int.min_eq_right h2, swap]
  omega

theorem opposite_plateau (a alpha beta : Int) (ha : 0<a) :
    ¬ (a+alpha≤beta ∧ a+beta≤alpha) := by omega

theorem left_threshold (s k e : Int) (_hs : 0≤s) (_hk : s≤k) (_he : 0≤e) :
    e < min (s+1) (k+1-s) ↔ e≤s ∧ e≤k-s := by omega

theorem bad_depth (s k e : Int) (he : 0<e) (h : e≤s ∧ e≤k-s) :
    1≤s ∧ s≤k-1 ∧ s+e≤k ∧ 0≤s-e := by omega

theorem parity_choice (l m e f : Int) (hp : (l+m)%2=1) :
    (l+f-e)%2=1 ∨ (m+f-e)%2=1 := by omega

#print axioms shifted_arc
#print axioms external_cross
#print axioms same_left_flat
#print axioms central_marked_swap
#print axioms opposite_plateau
#print axioms left_threshold
#print axioms bad_depth
#print axioms parity_choice
end ShiftedTheta56
