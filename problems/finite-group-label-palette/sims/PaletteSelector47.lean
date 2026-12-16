import Std

namespace PaletteSelector47

def assignments (a b : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (assignments a b n).flatMap (fun xs => [a::xs,b::xs])

def incident (v : Nat) (el : List ((Nat × Nat) × Nat)) : Nat :=
  el.foldl (fun w e => if e.1.1 == v || e.1.2 == v then w+e.2 else w) 0

def proper (m : Nat) (edges : List (Nat × Nat)) (ls : List Nat) : Bool :=
  let el := edges.zip ls
  edges.all (fun e => incident e.1 el % m != incident e.2 el % m)

def path : List (Nat × Nat) := [(0,1),(1,2),(2,3),(3,4),(4,5)]
def paw : List (Nat × Nat) := [(0,1),(0,2),(0,3),(2,3)]
def fan2 : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(0,5),(4,5)]

def smallFeasible (m a b : Nat) (es : List (Nat × Nat)) : Bool :=
  (assignments a b es.length).any (proper m es)

def fanFeasible (m a b j : Nat) : Bool :=
  let l := 2^j-1
  (List.range (l+1)).any fun k =>
    let w := ((l-k)*a+k*b+a+b)%m
    (!(k<l && w==a)) && (!(k>0 && w==b)) &&
    [a,b].any (fun c => w != (a+c)%m && w != (b+c)%m)

def doubleFeasible (m a b t u : Nat) : Bool :=
  [a,b].any fun e =>
    let x := (e+t*(a+b))%m
    let y := (e+u*(a+b))%m
    let ok := fun w => [a,b].any (fun c => w != (a+c)%m && w != (b+c)%m)
    x != y && ok x && ok y

def selector (a b : Nat) : Bool :=
  smallFeasible 8 a b path && smallFeasible 8 a b paw &&
  smallFeasible 8 a b fan2 && doubleFeasible 8 a b 6 3 &&
  doubleFeasible 8 a b 4 5 && doubleFeasible 8 a b 2 7

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem selector_exact : ∀ a b : Fin 8, a.val < b.val →
    (selector a.val b.val = true ↔
      (a.val = 1 ∧ b.val = 3) ∨ (a.val = 5 ∧ b.val = 7)) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem fan_compression : ∀ a b : Fin 8, a.val < b.val →
  (smallFeasible 8 a.val b.val paw = fanFeasible 8 a.val b.val 1) ∧
  (smallFeasible 8 a.val b.val fan2 = fanFeasible 8 a.val b.val 2) := by decide

theorem triangle_spokes {a b x y : Nat}
    (hx : x=a ∨ x=b) (hy : y=a ∨ y=b) (h : x≠y) : x+y=a+b := by
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl
  · exact False.elim (h rfl)
  · rfl
  · exact Nat.add_comm _ _
  · exact False.elim (h rfl)

theorem triangle_forbids_sum (m a b c w : Nat) (hc : c=a ∨ c=b)
    (hw : w%m=(a+b)%m) : w%m=(a+c)%m ∨ w%m=(b+c)%m := by
  rcases hc with rfl|rfl
  · right; simpa [Nat.add_comm] using hw
  · left; exact hw

theorem double_bridge_impossible (m a b t u e : Nat) (he : e=a ∨ e=b)
    (ht : (a+t*(a+b))%m=(a+b)%m)
    (hu : (b+u*(a+b))%m=(a+b)%m) :
    (e+t*(a+b))%m=(a+b)%m ∨ (e+u*(a+b))%m=(a+b)%m := by
  rcases he with rfl|rfl
  · exact Or.inl ht
  · exact Or.inr hu

theorem lift_min_order (q N d e : Nat) (hd : 1≤d) (he : e<N)
    (h : d+q≤e) : q+2≤N := by omega

-- A difference q between adjacent degrees implies unequal degree residues
-- modulo 2q when those vertices are matched modulo q.
theorem quotient_parity_gap (q d e : Nat) (_hq : 0<q)
    (hm : d%q=e%q) (hp : (d/q)%2≠(e/q)%2) :
    d+q≤e ∨ e+q≤d := by
  have hn : d/q≠e/q := fun h => hp (congrArg (fun x => x%2) h)
  have hd := Nat.mod_add_div d q
  have he := Nat.mod_add_div e q
  rcases Nat.lt_or_gt_of_ne hn with h|h
  · left
    have hmul := Nat.mul_le_mul_left q (Nat.succ_le_of_lt h)
    rw [Nat.mul_succ] at hmul
    omega
  · right
    have hmul := Nat.mul_le_mul_left q (Nat.succ_le_of_lt h)
    rw [Nat.mul_succ] at hmul
    omega

end PaletteSelector47

#print axioms PaletteSelector47.selector_exact
#print axioms PaletteSelector47.fan_compression
#print axioms PaletteSelector47.triangle_spokes
#print axioms PaletteSelector47.triangle_forbids_sum
#print axioms PaletteSelector47.double_bridge_impossible
#print axioms PaletteSelector47.lift_min_order
#print axioms PaletteSelector47.quotient_parity_gap
