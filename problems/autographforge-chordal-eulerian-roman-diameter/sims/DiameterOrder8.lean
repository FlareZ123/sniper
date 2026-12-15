import Std

namespace DiameterOrder8

-- Arithmetic consequences of the analytic graph-to-layer lemmas.
def BlocksOK : List Nat → Prop
  | a :: b :: c :: rest => 7 ≤ a+b+c ∧ BlocksOK rest
  | _ => True

theorem twoInteriorBound : ∀ xs : List Nat,
    (∀ x ∈ xs, 2 ≤ x) → BlocksOK xs → 2*xs.length + xs.length/3 ≤ xs.sum
  | [], _, _ => by decide
  | [a], ha, _ => by
    have h := ha a (by simp)
    simp; omega
  | [a,b], ha, _ => by
    have h1 := ha a (by simp)
    have h2 := ha b (by simp)
    simp; omega
  | a :: b :: c :: rest, ha, hb => by
    change 7 ≤ a+b+c ∧ BlocksOK rest at hb
    have h := twoInteriorBound rest (fun x hx => ha x (by simp [hx])) hb.2
    simp only [List.length_cons, List.sum_cons]
    omega

theorem oddFront (k a b : Nat) (hk : k%2=1) (ha : k ≤ a) (hb : k ≤ b)
    (he : a%2=0) (hn : ¬(a=k+1 ∧ b=k)) : 2*k+2 ≤ a+b := by omega

theorem oddTail (k c a b : Nat) (hc : k ≤ c) (ha : k ≤ a) (hb : 1 ≤ b)
    (hs : b=1 → k+1 ≤ a)
    (hn1 : ¬(b=1 ∧ a=k+1 ∧ c=k))
    (hn2 : ¬(b=2 ∧ a=k ∧ c=k)) : 2*k+3 ≤ c+a+b := by omega

theorem oddShortTail (k a b : Nat) (ha : k ≤ a) (hb : 1 ≤ b)
    (hs : b=1 → k+1 ≤ a) : k+2 ≤ a+b := by omega

theorem oddLongTotal (k d front tail mid : Nat) (hd : 5 ≤ d)
    (hf : 2*k+2 ≤ front) (ht : 2*k+3 ≤ tail)
    (hm : k*(d-5) ≤ mid) : k*(d-1)+6 ≤ 1+front+mid+tail := by
  have h : d-1=(d-5)+4 := by omega
  rw [h, Nat.mul_add]
  omega

def bit (b : Bool) : Nat := if b then 1 else 0

-- Literal 2x2 cut, in the presence of the analytic clique-separator bridge.
-- The disjoint diagonal/off-diagonal patterns are exactly the chordless C4s.
theorem twoCutFull (a b c d : Bool)
    (he : (bit a+bit b+bit c+bit d)%2=0)
    (hm : (a=true ∧ d=true) ∨ (b=true ∧ c=true))
    (hc1 : ¬(a=true ∧ d=true ∧ b=false ∧ c=false))
    (hc2 : ¬(b=true ∧ c=true ∧ a=false ∧ d=false)) :
    a=true ∧ b=true ∧ c=true ∧ d=true := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [bit] at *

-- Ferrers columns are counted directly from the actual row-length lists.
def cols (rs : List Nat) (j : Nat) : Nat := rs.countP (fun l => decide (j<l))
def EA (m : Nat) : List Nat := (m-2) :: List.replicate (m-1) m
def EB (m : Nat) : List Nat := List.replicate (m-2) (m-1) ++ [m,m]
def EC (m : Nat) : List Nat := (m-3) :: (List.replicate (m-3) (m-1) ++ [m,m])
def OA (m : Nat) : List Nat := EA m -- column relabeling may put the two shortened columns first.
def OE (k : Nat) : List Nat := (k-1) :: 0 :: List.replicate (k-1) k
def OD (k : Nat) : List Nat := List.replicate (k-1) k ++ [k-1]
def OC (m : Nat) : List Nat := m :: m :: 1 :: List.replicate (m-3) (m-1)

theorem evenAcols (m j : Nat) (hm : 4≤m) (hj : j<m) :
    cols (EA m) j = if j<m-2 then m else m-1 := by
  simp [cols,EA,List.countP_cons,List.countP_replicate,hj]
  split <;> omega

theorem evenBcols (m j : Nat) (hm : 4≤m) (hj : j<m) :
    cols (EB m) j = if j<m-1 then m else 2 := by
  simp [cols,EB,List.countP_append,List.countP_replicate,hj]
  split <;> omega

theorem evenCcols (m j : Nat) (hm : 4≤m) (hj : j<m) :
    cols (EC m) j = if j<m-3 then m else if j<m-1 then m-1 else 2 := by
  simp [cols,EC,List.countP_append,List.countP_replicate,List.countP_cons,hj]
  split <;> split <;> omega

theorem oddEcols (k j : Nat) (hk : 3≤k) (hj : j<k) :
    cols (OE k) j = if j<k-1 then k else k-1 := by
  simp [cols,OE,List.countP_cons,List.countP_replicate,hj]
  split <;> omega

theorem oddDcols (k j : Nat) (hk : 3≤k) (hj : j<k) :
    cols (OD k) j = if j<k-1 then k else k-1 := by
  simp [cols,OD,List.countP_append,List.countP_replicate,List.countP_cons,hj]
  split <;> omega

theorem oddCcols (m j : Nat) (hm : 4≤m) (hj : j<m) :
    cols (OC m) j = if j=0 then m else if j<m-1 then m-1 else 2 := by
  simp [cols,OC,List.countP_cons,List.countP_replicate,hj]
  split <;> split <;> omega

-- A Ferrers full row is forced when the union covers the odd-sized opposite shore.
theorem oddFullRowImpossible (k : Nat) (hk : k%2=1)
    (rs : List Nat) (he : ∀ r ∈ rs, r%2=0) (hf : k ∈ rs) : False := by
  have h := he k hf
  omega

-- Parities used at even-width and odd-width interior layers.
theorem evenLayerParity (m p q : Nat) (hm : 4≤m) (he : m%2=0)
    (hpq : (p+q)%2=1) : (m-1+p+q)%2=0 := by omega

theorem oddLayerParity (k p q : Nat) (hk : 3≤k) (ho : k%2=1)
    (hpq : p%2=q%2) : (k-1+p+q)%2=0 := by omega

#print axioms twoInteriorBound
#print axioms oddFront
#print axioms oddTail
#print axioms oddLongTotal
#print axioms twoCutFull
#print axioms evenAcols
#print axioms evenBcols
#print axioms evenCcols
#print axioms oddEcols
#print axioms oddDcols
#print axioms oddCcols
#print axioms oddFullRowImpossible
#print axioms evenLayerParity
#print axioms oddLayerParity

end DiameterOrder8
