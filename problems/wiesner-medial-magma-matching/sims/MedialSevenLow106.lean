import Std

namespace MedialSevenLow106

def heavyCost (e : Nat) : Nat := (12-e)*(11-e)/2

def heavyExcess (e : Nat) : Nat := heavyCost e + 10*e - 65

theorem heavyTangent (e : Nat) (he : e <= 9) :
    heavyCost e + 10*e >= 65 ∧ (e >= 4 → heavyExcess e >= 3) := by
  have h : e=0 ∨ e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 ∨ e=6 ∨ e=7 ∨ e=8 ∨ e=9 := by omega
  rcases h with h|h|h|h|h|h|h|h|h|h <;> subst e <;> decide

theorem sumHeavyTangent (L : List Nat) (hb : ∀ e ∈ L, e <= 9) :
    (L.map heavyCost).sum + 10*L.sum = 65*L.length + (L.map heavyExcess).sum := by
  induction L with
  | nil => simp
  | cons e t ih =>
    have he := (heavyTangent e (hb e (by simp))).1
    have ht : ∀ u ∈ t, u <= 9 := by
      intro u hu
      exact hb u (by simp [hu])
    have hi := ih ht
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    unfold heavyExcess at *
    omega

theorem member_le_sum (xs : List Nat) (x : Nat) (hx : x ∈ xs) : x <= xs.sum := by
  induction xs with
  | nil => simp at hx
  | cons a t ih =>
    simp only [List.mem_cons] at hx
    simp only [List.sum_cons]
    rcases hx with h|h
    · omega
    · have h' := ih h
      omega

theorem lowMassRange (L : List Nat) (hlen : L.length=7)
    (hb : ∀ e ∈ L, e <= 9) (hcost : (L.map heavyCost).sum <= 347) :
    L.sum >= 11 ∧ (L.sum=11 → (L.map heavyCost).sum>=345 ∧ ∀ e ∈ L, e <= 3) := by
  have h := sumHeavyTangent L hb
  constructor
  · omega
  · intro hm
    constructor
    · omega
    · intro e he
      by_cases hn : e <= 3
      · exact hn
      · have hg := (heavyTangent e (hb e he)).2 (by omega)
        have hx : heavyExcess e ∈ L.map heavyExcess := List.mem_map.mpr ⟨e,he,rfl⟩
        have hs := member_le_sum _ _ hx
        omega

-- At least g+k-a occurrences of a column color in a selected k-row subset.
theorem forcedCount (g k a inside outside : Nat)
    (h : inside+outside=g) (ho : outside<=a-k) : g-(a-k)<=inside := by omega

theorem truncContribution (h c v : Nat) (hv : v<=h) (hc : v<=c) :
    v <= min h c := by omega

theorem scalarLoss (p h r c : Nat) (hp : p<=h+r) :
    min p c <= min h c+r := by omega

def overlap : List Nat → List Nat → Nat
  | x::xs,y::ys => min x y + overlap xs ys
  | _,_ => 0

def covered : List Nat → List Nat → List Nat → Prop
  | p::ps,h::hs,r::rs => p<=h+r ∧ covered ps hs rs
  | [],[],[] => True
  | _,_,_ => False

theorem overlapLoss (ps hs rs cs : List Nat) (hc : covered ps hs rs) :
    overlap ps cs <= overlap hs cs + rs.sum := by
  induction ps generalizing hs rs cs with
  | nil => simp [overlap]
  | cons p t ih =>
    cases hs with
    | nil => simp [covered] at hc
    | cons h ht =>
      cases rs with
      | nil => simp [covered] at hc
      | cons r rt =>
        cases cs with
        | nil => simp [overlap]
        | cons c ct =>
          simp only [covered] at hc
          have h1 := scalarLoss p h r c hc.1
          have h2 := ih ht rt ct hc.2
          simp only [overlap,List.sum_cons]
          omega

theorem massLoss (ps hs rs : List Nat) (hc : covered ps hs rs) :
    ps.sum <= hs.sum + rs.sum := by
  induction ps generalizing hs rs with
  | nil => simp
  | cons p t ih =>
    cases hs with
    | nil => simp [covered] at hc
    | cons h ht =>
      cases rs with
      | nil => simp [covered] at hc
      | cons r rt =>
        simp only [covered] at hc
        have h1 := hc.1
        have h2 := ih ht rt hc.2
        simp only [List.sum_cons]
        omega

theorem distinctDiagonalCharge (owners kept missed : Nat)
    (h : owners=kept+missed) (hk : kept<=1) : owners-1<=missed := by omega

theorem starSixUnique (h1 h2 : List Nat) (hlen : h1.length=6)
    (hlen2 : h2.length=6) (s1 : h1.sum=13) (s2 : h2.sum=13)
    (cap1 : ∀ h ∈ h1, h<=3) (cap2 : ∀ h ∈ h2, h<=3) :
    6+overlap h1 h2>9 := by
  have aux : ∀ (xs ys : List Nat), xs.length=ys.length →
      (∀ h ∈ xs, h<=3) → (∀ h ∈ ys, h<=3) →
      xs.sum+ys.sum<=3*xs.length+overlap xs ys := by
    intro xs
    induction xs with
    | nil => intro ys hlen _ _; cases ys <;> simp_all [overlap]
    | cons x t ih =>
      intro ys hl hx hy
      cases ys with
      | nil => simp at hl
      | cons y u =>
        have hxy : x+y<=3+min x y := by
          have h1 := hx x (by simp)
          have h2 := hy y (by simp)
          omega
        have ht : ∀ h ∈ t, h<=3 := by intro h hh; exact hx h (by simp [hh])
        have hu : ∀ h ∈ u, h<=3 := by intro h hh; exact hy h (by simp [hh])
        have h := ih u (by simpa using hl) ht hu
        simp only [List.sum_cons,List.length_cons,overlap]
        omega
  have h := aux h1 h2 (by omega) cap1 cap2
  omega

#print axioms heavyTangent
#print axioms lowMassRange
#print axioms forcedCount
#print axioms truncContribution
#print axioms overlapLoss
#print axioms massLoss
#print axioms distinctDiagonalCharge
#print axioms starSixUnique
end MedialSevenLow106
