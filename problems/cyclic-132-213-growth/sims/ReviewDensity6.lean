import Std

namespace ReviewDensity6

-- Index order agrees with the independently enumerated lower-bound states.
def vals : List Nat := [1,2,3]
structure S where
  b : Nat
  d : Nat
  i : List Nat
  deriving DecidableEq, Repr

def states : List S := vals.flatMap fun b => vals.flatMap fun d =>
  [⟨b,d,[]⟩] ++ vals.map (fun x => ⟨b,d,[x]⟩) ++
  vals.flatMap (fun x => vals.map (fun y => ⟨b,d,[x,y]⟩))
def V : List Nat := [20,65,23,18,97,63,57,66,32,27,61,27,21,15,50,16,12,72,46,41,49,23,18,45,19,14,15,48,16,11,68,44,39,47,22,18,43,18,14,4,24,6,4,58,36,33,36,15,11,33,11,7,3,18,5,3,43,27,24,27,11,9,24,9,6,3,17,4,3,39,25,22,25,11,8,22,8,5,3,19,5,3,53,33,30,33,13,10,30,10,6,2,14,4,2,39,24,22,24,10,7,22,7,5,2,13,3,2,35,22,20,22,9,7,20,7,4]
def c (n : Nat) := min 3 n
def rep (p : List Nat) : S :=
  let b := p.getLast!
  let a := p.head!
  let i := p.tail.dropLast
  ⟨c b,c (a-b), if i.length ≤ 2 then i.map c else [c i.head!,c i.getLast!]⟩
def representative (s : S) : List Nat :=
  [s.b+s.d] ++ (match s.i with | [x,y] => [x,1,y] | l => l) ++ [s.b]
def rawBC (p : List Nat) : List (Nat × List Nat) :=
  let a := p.head!
  let u := p.tail.head!
  [(u, [a+2*u]++p.drop 2++[u]), (a,[2*a]++p.tail++[a])]
def edges (s : S) : List (Nat × S) :=
  let p := representative s
  let a := p.head!
  let b := p.getLast!
  ([(a-b,[2*a-b]++p.tail.dropLast++[a])]++rawBC p++rawBC p.reverse).map
    (fun (k,q) => (c k,rep q))
def value (s : S) : Nat := V[(s.b-1)*39+(s.d-1)*13+(match s.i with | [] => 0 | [x] => x | x::y::_ => 4+(x-1)*3+y-1)]!
def D : Nat := 169^3
def W (k : Nat) : Nat := 64^k * 169^(3-k)
def row (s : S) : Bool :=
  decide (1 ≤ value s ∧ value s ≤ 97 ∧
    D+((edges s).map (fun (k,t) => W k*value t)).sum ≤ D*value s) &&
    (edges s).all (fun (k,t) => decide (1 ≤ k ∧ k ≤ 3 ∧ 1 ≤ t.b ∧ t.b ≤ 3 ∧ 1 ≤ t.d ∧ t.d ≤ 3 ∧ t.i.length ≤ 2 ∧ t.i.all (fun z => decide (1 ≤ z ∧ z ≤ 3)) = true))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem independentRows : states.length=117 ∧ V.length=117 ∧ states.all row=true := by decide

def h : List Nat := [0,1,0,0,0,1,0,2,1,3,4,11,6,16,25,53,42,94,119,247,264,501,584]
theorem exactRenewal : ((List.range 23).map (fun j => h[j]! * 3^j * 5^(22-j))).sum = 2399838362160396 ∧ 5^22 < 2399838362160396 := by decide
theorem exactTail : (169+4*64*97)*13 < 400*169*5 := by decide

def sumNat {α : Type} (l : List α) (f : α → Nat) := (l.map f).sum

theorem sum_le {α : Type} (l : List α) (f g : α → Nat)
    (hfg : ∀ x ∈ l, f x ≤ g x) : sumNat l f ≤ sumNat l g := by
  induction l with
  | nil => simp [sumNat]
  | cons a l ih =>
    simp only [sumNat,List.map_cons,List.sum_cons]
    exact Nat.add_le_add (hfg a (by simp)) (ih (fun x hx => hfg x (by simp [hx])))

theorem sum_mul {α : Type} (l : List α) (f : α → Nat) (k : Nat) :
    sumNat l (fun x => k*f x) = k*sumNat l f := by
  induction l with
  | nil => simp [sumNat]
  | cons a l ih => simp [sumNat] at ih ⊢; rw [ih,Nat.mul_add]

def tree {X : Type} (D : Nat) (moves : X → List (Nat × X)) : Nat → X → Nat
  | 0,_ => 1
  | n+1,x => D^(n+1)+sumNat (moves x) (fun e => e.1*tree D moves n e.2)

theorem arbitraryStatePotential {X S : Type} (D B : Nat)
    (moves : X → List (Nat × X)) (abstract : X → S) (v : S → Nat)
    (base : ∀ x, B ≤ v (abstract x))
    (localBound : ∀ x, D*B + sumNat (moves x) (fun e => e.1*v (abstract e.2)) ≤ D*v (abstract x))
    (n : Nat) (x : X) : B*tree D moves n x ≤ D^n*v (abstract x) := by
  induction n generalizing x with
  | zero => simpa [tree] using base x
  | succ n ih =>
    have h : sumNat (moves x) (fun e => B*(e.1*tree D moves n e.2)) ≤
        sumNat (moves x) (fun e => D^n*(e.1*v (abstract e.2))) := by
      apply sum_le
      intro e _
      calc
        _ = e.1*(B*tree D moves n e.2) := by rw [Nat.mul_left_comm]
        _ ≤ e.1*(D^n*v (abstract e.2)) := Nat.mul_le_mul_left _ (ih e.2)
        _ = _ := by rw [Nat.mul_left_comm]
    rw [sum_mul,sum_mul] at h
    rw [tree,Nat.mul_add]
    calc
      _ ≤ B*D^(n+1)+D^n*sumNat (moves x) (fun e => e.1*v (abstract e.2)) := Nat.add_le_add_left h _
      _ = D^n*(D*B + sumNat (moves x) (fun e => e.1*v (abstract e.2))) := by
        rw [Nat.mul_add,Nat.pow_succ]; ac_rfl
      _ ≤ D^n*(D*v (abstract x)) := Nat.mul_le_mul_left _ (localBound x)
      _ = _ := by rw [Nat.pow_succ,Nat.mul_assoc]

theorem parityA (a b : Nat) (h : b ≤ a) : (2*a-b)%2+a%2 = a%2+b%2 := by omega
theorem parityB (a u : Nat) : (a+2*u)%2+u%2 = a%2+u%2 := by omega
theorem parityC (a : Nat) : (2*a)%2+a%2 = a%2 := by omega

def cap4 (n : Nat) : Nat := if n ≤ 4 then n else 5 + (n-5)%2
theorem cap4_le (n : Nat) : cap4 n ≤ n := by unfold cap4; split <;> omega
theorem cap4_mod (n : Nat) : cap4 n % 2 = n % 2 := by unfold cap4; split <;> omega
theorem cap4_pos (n : Nat) (h : 0 < n) : 0 < cap4 n := by unfold cap4; split <;> omega
theorem cap4_bound (n : Nat) : cap4 n ≤ 6 := by unfold cap4; split <;> omega

#print axioms independentRows
#print axioms exactRenewal
#print axioms exactTail
#print axioms arbitraryStatePotential
#print axioms parityA
#print axioms parityB
#print axioms parityC
#print axioms cap4_le
#print axioms cap4_mod
#print axioms cap4_pos
#print axioms cap4_bound

end ReviewDensity6
