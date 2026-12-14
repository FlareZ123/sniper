import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace NestedGCD127

-- The parity-sensitive generating series has a factor X+1 and a
-- quotient with constant-at-X=1 equal to 1.
def oddQuotient (x : Int) : Nat → Int
  | 0 => 1
  | j+1 => x*x*oddQuotient x j + 1 - x

theorem odd_quotient_at_one (j : Nat) : oddQuotient 1 j = 1 := by
  induction j with
  | zero => rfl
  | succ j ih => simp [oddQuotient, ih]

theorem odd_quotient_identity (x : Int) (j : Nat) :
    (x+1)*oddQuotient x j = x^(2*j+1)+1 := by
  induction j with
  | zero => simp [oddQuotient, Int.pow_one]
  | succ j ih =>
    have h : 2*(j+1)+1 = (2*j+1)+2 := by omega
    rw [h, Int.pow_add]
    simp only [oddQuotient]
    have hx : x^2 = x*x := by grind
    rw [hx]
    grind

theorem quotient_identity (a A B P V R J Q Hd C : Int)
    (hbez : A*P+B*J*Q=C)
    (hder : Q*Hd=a*J*Q*V+P*V*R) :
    C*a*V = a*A*(P*V)+B*(Q*Hd-(P*V)*R) := by
  grind

theorem divisor_extension (M q j h v : Int)
    (heq : q*j*h=v) (hv : M ∣ v) : M ∣ q*j*h := by
  rw [heq]
  exact hv

theorem divisor_quotient (M C a V h d : Int)
    (heq : C*a*V=h+d) (hh : M ∣ h) (hd : M ∣ d) :
    M ∣ C*a*V := by
  rw [heq]
  exact Int.dvd_add hh hd

theorem residue_interval (M x S Smax L : Int)
    (hS : 0 ≤ S) (hSmax : S ≤ Smax) (hx : Smax ≤ x)
    (hL : x ≤ L) (hmod : M ∣ x-S) :
    ∃ t : Int, 0 ≤ t ∧ t ≤ L ∧ M ∣ t ∧ x=t+S := by
  exact ⟨x-S, by omega, by omega, hmod, by omega⟩

theorem optional_coin (L w x : Nat) (hw : w ≤ L+1)
    (hx : x ≤ L+w) :
    x ≤ L ∨ ∃ y : Nat, y ≤ L ∧ x=y+w := by
  by_cases h : x ≤ L
  · exact Or.inl h
  · exact Or.inr ⟨x-w, by omega, by omega⟩

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def mul (a b : List Int) : List Int :=
  (List.range (a.length+b.length-1)).map fun i =>
    (List.range (i+1)).foldl (fun s j => s + (a[j]?.getD 0)*(b[i-j]?.getD 0)) 0

def stepT (d : Nat) : List Int :=
  (List.range d).map (fun i => Int.ofNat (choose d (i+1)))

def stepX (d : Nat) : List Int := [-1] ++ List.replicate (d-1) 0 ++ [1]

def polyT (ds : List Nat) : List Int := ds.foldl (fun p d => mul p (stepT d)) [2,1]

def polyX (ds : List Nat) : List Int := ds.foldl (fun p d => mul p (stepX d)) [1]

def content (p : List Int) : Nat := p.foldl (fun g x => Nat.gcd g x.natAbs) 0

def fixedContent (k : Nat) (ds : List Nat) : Nat :=
  content ((polyT ds).take (k-ds.length+1))

def binom (n k : Nat) : Nat :=
  (List.range k).foldl (fun c i => c*(n-i)/(i+1)) 1

def f (n k a : Nat) : Int :=
  Int.ofNat (binom (n-1) k) - Int.ofNat (binom a k) - Int.ofNat (binom (n-a) k)

def applyPoly (p : List Int) (n k a : Nat) : Int :=
  (List.range p.length).foldl (fun s j => s+(p[j]?.getD 0)*f n k (a+j)) 0

def observedContent (n k : Nat) (ds : List Nat) : Nat :=
  content ((List.range (k-ds.length+1)).map (fun a => applyPoly (polyX ds) n k (a+1)))

theorem content_regression :
    (observedContent 100 8 [1,2,3,4,2,3,1,2] =
     fixedContent 8 [1,2,3,4,2,3,1,2]) ∧
    (observedContent 102 8 [1,2,3,4,2,3,1] =
     fixedContent 8 [1,2,3,4,2,3,1]) ∧
    (observedContent 100 8 [1,2,3,4,2] =
     fixedContent 8 [1,2,3,4,2]) ∧
    (observedContent 104 8 [1,2] = fixedContent 8 [1,2]) := by decide

theorem final_content : fixedContent 8 [1,2] = 1 := by decide

end NestedGCD127

#print axioms NestedGCD127.odd_quotient_at_one
#print axioms NestedGCD127.odd_quotient_identity
#print axioms NestedGCD127.quotient_identity
#print axioms NestedGCD127.divisor_extension
#print axioms NestedGCD127.divisor_quotient
#print axioms NestedGCD127.residue_interval
#print axioms NestedGCD127.optional_coin
#print axioms NestedGCD127.content_regression
#print axioms NestedGCD127.final_content
