import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace SinglePrime29

def ap (r : Nat) : Nat := 40 * (r % 8) + 47 * (r / 8)
def mem (n : Nat) : Prop := ap (n % 39) ≤ n
instance (n : Nat) : Decidable (mem n) := inferInstanceAs (Decidable (ap (n % 39) ≤ n))

theorem residueCheck : ∀ r : Fin 39, ap r.val % 39 = r.val := by decide

theorem closureCheck : ∀ r : Fin 39,
    ap ((r.val + 39) % 39) ≤ ap r.val + 39 ∧
    ap ((r.val + 40) % 39) ≤ ap r.val + 40 ∧
    ap ((r.val + 47) % 39) ≤ ap r.val + 47 := by decide

theorem add39 {n : Nat} (h : mem n) : mem (n + 39) := by
  have hh := (closureCheck ⟨n % 39, Nat.mod_lt _ (by decide)⟩).1
  unfold mem at *
  rw [Nat.add_mod n 39 39, show 39 % 39 = 0 by decide, Nat.add_zero]
  rw [show (n % 39) % 39 = n % 39 by omega]
  omega

theorem add40 {n : Nat} (h : mem n) : mem (n + 40) := by
  have hh := (closureCheck ⟨n % 39, Nat.mod_lt _ (by decide)⟩).2.1
  change ap ((n % 39 + 40) % 39) ≤ ap (n % 39) + 40 at hh
  unfold mem at *
  have he : (n + 40) % 39 = (n % 39 + 40) % 39 := by omega
  rw [he]
  omega

theorem add47 {n : Nat} (h : mem n) : mem (n + 47) := by
  have hh := (closureCheck ⟨n % 39, Nat.mod_lt _ (by decide)⟩).2.2
  change ap ((n % 39 + 47) % 39) ≤ ap (n % 39) + 47 at hh
  unfold mem at *
  have he : (n + 47) % 39 = (n % 39 + 47) % 39 := by omega
  rw [he]
  omega

theorem formula (n : Nat) : mem n ↔ ∃ a b c : Nat, n = 39*a+40*b+47*c := by
  constructor
  · intro hm
    have hr := residueCheck ⟨n % 39, Nat.mod_lt _ (by decide)⟩
    simp only at hr
    unfold mem at hm
    refine ⟨(n - ap (n % 39)) / 39, (n % 39) % 8, (n % 39) / 8, ?_⟩
    unfold ap at *
    omega
  · rintro ⟨a,b,c,rfl⟩
    have h0 : mem 0 := by decide
    have ha : ∀ a : Nat, mem (39*a) := by
      intro a
      induction a with
      | zero => exact h0
      | succ a ih =>
        have h := add39 ih
        rwa [show 39 * (a + 1) = 39 * a + 39 by omega]
    have hb : ∀ b : Nat, mem (39*a+40*b) := by
      intro b
      induction b with
      | zero => simpa using ha a
      | succ b ih =>
        have h := add40 ih
        rwa [show 39*a+40*(b+1) = 39*a+40*b+40 by omega]
    induction c with
    | zero => simpa using hb b
    | succ c ih =>
      have h := add47 ih
      rwa [show 39*a+40*b+47*(c+1) = 39*a+40*b+47*c+47 by omega]

theorem conductorCheck : ∀ r : Fin 39, ap r.val ≤ 390+r.val := by decide

theorem conductor (n : Nat) (hn : 390 ≤ n) : mem n := by
  have hh := conductorCheck ⟨n % 39, Nat.mod_lt _ (by decide)⟩
  change ap (n % 39) ≤ 390 + n % 39 at hh
  unfold mem
  omega

def pf (n : Nat) : Prop := ¬ mem n ∧ mem (n+39) ∧ mem (n+40) ∧ mem (n+47)
instance (n : Nat) : Decidable (pf n) := inferInstanceAs (Decidable (¬ mem n ∧ mem (n+39) ∧ mem (n+40) ∧ mem (n+47)))

theorem pfCheck : ∀ n : Fin 390, pf n.val ↔ n.val = 382 ∨ n.val = 389 := by decide

theorem allPF (n : Nat) : pf n ↔ n = 382 ∨ n = 389 := by
  by_cases hn : n < 390
  · exact pfCheck ⟨n,hn⟩
  · have hm := conductor n (by omega)
    constructor
    · intro h
      exact False.elim (h.1 hm)
    · intro h
      omega

theorem gapCount : ((List.range 390).filter (fun n => decide (¬ mem n))).length = 209 := by decide

def step (u v w : Nat) (m : Nat) (x : Nat × Nat × Nat) : Nat × Nat × Nat :=
  ((m - (w*x.2.2)%m)%m,(x.1 + m - (v*x.2.2)%m)%m,(x.2.1 + m - (u*x.2.2)%m)%m)

def powRem (u v w m : Nat) (n : Nat) : Nat × Nat × Nat :=
  Nat.rec (1,0,0) (fun _ x => step u v w m x) n

def eqs (u v w a b c m : Nat) : List Nat :=
  let r := powRem u v w m 39
  let s := powRem u v w m 40
  let t := powRem u v w m 7
  [(1+a*r.1+b*s.1)%m,(a*r.2.1+b*s.2.1)%m,(a*r.2.2+b*s.2.2)%m,
   (1+t.1+c*r.1)%m,(t.2.1+c*r.2.1)%m,(t.2.2+c*r.2.2)%m]

theorem seed : eqs 0 1 1 1 1 0 2 = [0,0,0,0,0,0] := by decide

def base4 : List Nat := eqs 0 1 1 1 1 0 4

def col (l : List Nat) : List Nat := (l.zipWith (fun x y => ((x+4-y)%4)/2) base4)

theorem jacobian : [col (eqs 2 1 1 1 1 0 4), col (eqs 0 3 1 1 1 0 4),
    col (eqs 0 1 3 1 1 0 4), col (eqs 0 1 1 3 1 0 4),
    col (eqs 0 1 1 1 3 0 4), col (eqs 0 1 1 1 1 2 4)] =
    [[1,0,1,0,0,1],[1,1,1,0,1,0],[0,1,1,1,0,0],
     [0,1,1,0,0,0],[1,1,1,0,0,0],[0,0,0,0,1,1]] := by decide

def jac (n : Nat) : Nat :=
  let bit := fun i : Nat => (n / 2^i) % 2
  (bit 0+bit 1+bit 4)%2 + 2*((bit 1+bit 2+bit 3+bit 4)%2) +
  4*((bit 0+bit 1+bit 2+bit 3+bit 4)%2) + 8*(bit 2) +
  16*((bit 1+bit 5)%2) + 32*((bit 0+bit 5)%2)

theorem jacInjective : ∀ x y : Fin 64, jac x.val = jac y.val → x = y := by decide

#print axioms formula
#print axioms conductor
#print axioms allPF
#print axioms gapCount
#print axioms seed
#print axioms jacobian
#print axioms jacInjective

end SinglePrime29
