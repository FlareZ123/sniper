import Std
namespace ProductBudget124

theorem deficit_identity (n r a b u j t : Rat)
    (ht : t = (n+r-a)*(n+r-b)+u) (hj : a+b=2*r+j) :
    t-n*n+n*j = -r*j-r*r+a*b+u := by
  have h : (n+r)*(a+b) = (n+r)*(2*r+j) := by rw [hj]
  grind

theorem gap_window (r j a b u E : Rat) (hr : 0 ≤ r)
    (hj1 : -3 ≤ j) (hj2 : j ≤ 18) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hu : 0 ≤ u) (hu2 : u ≤ a*b) (hs : a+b=2*r+j)
    (hE : E = -r*j-r*r+a*b+u) :
    -(r+13)^2 ≤ E ∧ E ≤ (r+13)^2 := by
  have hab : 0 ≤ a*b := Rat.mul_nonneg ha hb
  have hsq : 0 ≤ (a-b)*(a-b) := by
    by_cases h : a ≤ b
    · have h1 : 0 ≤ b-a := by grind
      have h2 := Rat.mul_nonneg h1 h1
      grind
    · have h1 : 0 ≤ a-b := by grind
      exact Rat.mul_nonneg h1 h1
  have hsum : (a+b)*(a+b) = (2*r+j)*(2*r+j) := by rw [hs]
  have hjp : 0 ≤ 18+j := by grind
  have hjm : 0 ≤ 18-j := by grind
  have hjs := Rat.mul_nonneg hjp hjm
  have hjr1 := Rat.mul_nonneg hr hjp
  have hjr2 := Rat.mul_nonneg hr hjm
  grind

theorem down_residual (i j d v : Int) (_hi : 1 ≤ i) (_hj : 0 ≤ j)
    (hlo : (i-1)*(i-1+j) < d) (hhi : d ≤ i*(i+j))
    (hv : v = i*(i+j)-d) : 0 ≤ v ∧ v < 2*i+j-1 := by
  grind

def cores (A : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 => (List.range (A-3)).flatMap (fun i => (cores A k).map (fun w => (i+2)::w))
def prod (w : List Nat) : Nat := w.foldr (· * ·) 1
def boxOK (A k : Nat) (w : List Nat) : Bool :=
  let L := A-1
  let P := prod w
  let Q := prod (w.map (fun x => A-x))
  (List.range (k+2)).all fun e =>
    let f := k+1-e
    let t := if e%2 == 1 then P%A else (A-P%A)%A
    if P ≤ L^e && Q ≤ L^f && t != 0 then
      P*L ≥ t*L^e && Q*L ≥ (A-t)*L^f
    else true
def capOK (A : Nat) : Bool :=
  (List.range 5).all fun k => (cores A k).all (boxOK A k)
theorem closed_count_check :
    (List.range 9).all (fun i =>
      let A := i+4
      2*(A-2)>A-1 && (2*(A-2))^5>(A-1)^6) = true := by decide
#print axioms deficit_identity
#print axioms gap_window
#print axioms down_residual
#print axioms closed_count_check
end ProductBudget124
