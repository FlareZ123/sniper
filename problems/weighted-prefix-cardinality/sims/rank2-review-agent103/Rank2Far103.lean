import Std
namespace Rank2Far103

/-- Beyond exponent 3, the doubled exponential exceeds the linear window. -/
theorem power_gt (t : Nat) (ht : 4 ≤ t) : 2^t > 2*t+2 := by
  obtain ⟨k, hk⟩ : ∃ k : Nat, t = 4+k := ⟨t-4, by omega⟩
  subst t
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 4 + (k+1) = (4+k)+1 by omega, Nat.pow_succ]
    omega

/-- First-negative strict Kraft gives this natural-number stock inequality:
    q + d + 2^(S-e-1)*h ≤ S+2, where q,d,h are positive. -/
theorem far_window (e S q d h : Nat)
    (he : 1 ≤ e) (hS : 2*e ≤ S)
    (hq : 1 ≤ q) (hd : 1 ≤ d) (hh : 1 ≤ h)
    (budget : q+d+2^(S-e-1)*h ≤ S+2) :
    (e=1 ∧ S=2) ∨ (e=1 ∧ S=3) ∨ (e=1 ∧ S=4) ∨
    (e=2 ∧ S=4) ∨ (e=2 ∧ S=5) ∨ (e=3 ∧ S=6) ∨ (e=4 ∧ S=8) := by
  let t := S-e-1
  have ht : e+t+1=S := by dsimp [t]; omega
  have hm : 2^t ≤ 2^t*h := by
    calc
      2^t = 2^t*1 := by simp
      _ ≤ 2^t*h := Nat.mul_le_mul_left _ hh
  have hp : 2^t ≤ S := by
    change q+d+2^t*h ≤ S+2 at budget
    omega
  have hl : S ≤ 2*t+2 := by omega
  have hsmall : t ≤ 3 := by
    by_cases h4 : 4 ≤ t
    · have hbig := power_gt t h4
      omega
    · omega
  have cases : t=0 ∨ t=1 ∨ t=2 ∨ t=3 := by omega
  rcases cases with ht0 | ht1 | ht2 | ht3
  · rw [ht0] at hp ht
    simp at hp
    omega
  · rw [ht1] at hp ht
    simp at hp
    omega
  · rw [ht2] at hp ht
    simp at hp
    omega
  · rw [ht3] at hp ht
    simp at hp
    omega

/-- No far-window witness needs to keep its pure-b marker. If one exists,
    the finite-marker strict stock inequality forces its length above S. -/
theorem far_marker_above (e S q d h m : Nat)
    (he : 1 ≤ e) (hS : 2*e ≤ S)
    (hq : 1 ≤ q) (hd : 1 ≤ d) (hh : 1 ≤ h)
    (budget : q+d+2^(S-e-1)*h ≤ S+2)
    (markerBudget : q+d+2^(S-e-1)*h < m) : S < m := by
  have hc := far_window e S q d h he hS hq hd hh budget
  rcases hc with h1|h2|h3|h4|h5|h6|h7 <;>
    rcases ‹e = _ ∧ S = _› with ⟨rfl,rfl⟩ <;>
    simp at markerBudget <;> omega

/-- Exact conversion of a strict integer Kraft inequality to the stock budget. -/
theorem stock_budget (S q d stock : Nat)
    (h : d+stock < S+3-q) : q+d+stock ≤ S+2 := by omega

/-- Each rank-two histogram is forced once the cumulative rank-one count and
    successive signed-tail coefficients are fixed. -/
theorem determined_y (u hprev hnext y : Int)
    (h : hnext = 3*hprev+u-y) : y=3*hprev+u-hnext := by omega

#print axioms power_gt
#print axioms far_window
#print axioms far_marker_above
#print axioms stock_budget
#print axioms determined_y

abbrev Profile := List (Nat × Nat)

def stockCost : List Nat → Nat
  | [] => 0
  | h::hs => 2^hs.length*h + stockCost hs

def stockGen : Nat → Nat → Bool → List (List Nat × Nat)
  | 0, b, _ => (List.range b).map (fun j => ([], j+1))
  | n+1, b, first =>
    ((List.range (b+1)).filter (fun h => (!first || h>0) && 2^n*h+1 ≤ b)).flatMap
      (fun h => (stockGen n (b-2^n*h) false).map (fun p => (h::p.1,p.2)))

theorem stock_complete (hs : List Nat) (b d : Nat) (first : Bool)
    (hd : 1 ≤ d) (hb : stockCost hs+d ≤ b)
    (hf : first = true → 0 < hs.headD 0) :
    (hs,d) ∈ stockGen hs.length b first := by
  induction hs generalizing b first with
  | nil =>
    simp [stockCost] at hb
    simp [stockGen]
    exact ⟨d-1, by omega, by omega⟩
  | cons h hs ih =>
    simp only [List.length_cons, stockGen, List.mem_flatMap, List.mem_filter,
      List.mem_range, List.mem_map, Bool.and_eq_true, Bool.or_eq_true,
      decide_eq_true_eq]
    refine ⟨h, ⟨?_, ?_, ?_⟩, ?_⟩
    · have hp : h ≤ 2^hs.length*h := by
        have hpos : 1 ≤ 2^hs.length := by
          exact Nat.one_le_pow _ _ (by decide)
        exact calc
          h = 1*h := by simp
          _ ≤ 2^hs.length*h := Nat.mul_le_mul_right h hpos
      simp only [stockCost] at hb
      omega
    · cases first <;> simp_all
    · simp only [stockCost] at hb
      omega
    · refine ⟨(hs,d), ih _ false ?_ (by simp), rfl⟩
      simp only [stockCost] at hb
      omega

def cap (r s : Nat) : Nat := s+r-1
def totalCap (r s : Nat) : Nat := s*(s+1)/2+(r-1)*s
def yCap (s : Nat) : Nat := (s+2)*(s+1)/2

def rowGen (r qcap : Nat) :
    Nat → Nat → Int → List Int → List Profile
  | _, q, _, [] => if 1 ≤ q ∧ q ≤ qcap then [[]] else []
  | s, q, prev, h::hs =>
      (List.range (cap r s+1)).flatMap (fun x =>
        let y : Int := 3*prev+Int.ofNat (s+1)-Int.ofNat (q+x)-h
        if q+x ≤ qcap ∧ 0 ≤ y ∧ y.toNat ≤ yCap s ∧ x+y.toNat ≤ totalCap r s then
          (rowGen r qcap (s+1) (q+x) h hs).map (fun p => (x,y.toNat)::p)
        else [])

def RowsOK (r qcap : Nat) : Nat → Nat → Int → List Int → Profile → Prop
  | _, q, _, [], [] => 1 ≤ q ∧ q ≤ qcap
  | s, q, prev, h::hs, (x,y)::ps =>
      x ≤ cap r s ∧ q+x ≤ qcap ∧ y ≤ yCap s ∧ x+y ≤ totalCap r s ∧
      (Int.ofNat y = 3*prev+Int.ofNat (s+1)-Int.ofNat (q+x)-h) ∧
      RowsOK r qcap (s+1) (q+x) h hs ps
  | _, _, _, _, _ => False

theorem row_complete (r qcap s q : Nat) (prev : Int) (hs : List Int) (ps : Profile)
    (hOK : RowsOK r qcap s q prev hs ps) :
    ps ∈ rowGen r qcap s q prev hs := by
  induction hs generalizing s q prev ps with
  | nil =>
    cases ps with
    | nil =>
      simp only [RowsOK] at hOK
      simp [rowGen,hOK]
    | cons p ps => simp [RowsOK] at hOK
  | cons h hs ih =>
    cases ps with
    | nil => simp [RowsOK] at hOK
    | cons p ps =>
      rcases p with ⟨x,y⟩
      simp only [RowsOK] at hOK
      rcases hOK with ⟨hx,hq,hy,hxy,heq,hrest⟩
      simp only [rowGen,List.mem_flatMap,List.mem_range]
      refine ⟨x, by omega, ?_⟩
      rw [← heq]
      simp [hq, hy, hxy, List.mem_map]
      exact ih _ _ _ _ hrest

def rowMass (S : Nat) : Nat → Profile → Nat
  | _, [] => 0
  | s, (x,y)::ps =>
      x*2^s*3*5^(S+1-s) + y*2^s*9*5^(S-s) + rowMass S (s+1) ps

def kraftMass (r S : Nat) (ps : Profile) : Nat :=
  3^r*5^(S+2-r)+rowMass S 1 ps

def profileGen (r e S : Nat) : List Profile :=
  ((stockGen (S-e) (S+1) true).flatMap (fun p =>
    let qcap := S+2-(stockCost p.1+p.2)
    let hs : List Int := List.replicate (e-1) 0 ++ p.1.map Int.ofNat ++ [-Int.ofNat p.2]
    rowGen r qcap 1 (if r=1 then 1 else 0) 0 hs)).filter
      (fun ps => kraftMass r S ps ≤ 5^(S+2))

theorem profile_complete (r e S d : Nat) (hs : List Nat) (ps : Profile)
    (hlen : hs.length = S-e) (hd : 1 ≤ d) (hpos : 0 < hs.headD 0)
    (hb : stockCost hs+d ≤ S+1)
    (hOK : RowsOK r (S+2-(stockCost hs+d)) 1 (if r=1 then 1 else 0)
      0 (List.replicate (e-1) 0 ++ hs.map Int.ofNat ++ [-Int.ofNat d]) ps)
    (hk : kraftMass r S ps ≤ 5^(S+2)) :
    ps ∈ profileGen r e S := by
  simp only [profileGen, List.mem_filter, decide_eq_true_eq, List.mem_flatMap]
  refine ⟨⟨(hs,d), ?_, ?_⟩,hk⟩
  · rw [←hlen]
    exact stock_complete hs (S+1) d true hd hb (fun _ => hpos)
  · exact row_complete _ _ _ _ _ _ _ hOK

def windows : List (Nat × Nat) := [(1,2),(1,3),(1,4),(2,4),(2,5),(3,6),(4,8)]
def counts (r : Nat) : List Nat := windows.map (fun p => (profileGen r p.1 p.2).length)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem profile_counts_one : counts 1 = [0,0,0,19,1,8,0] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem profile_counts_two : counts 2 = [0,6,0,58,5,33,0] := by decide

#print axioms stock_complete
#print axioms row_complete
#print axioms profile_complete
#print axioms profile_counts_one
#print axioms profile_counts_two

end Rank2Far103
