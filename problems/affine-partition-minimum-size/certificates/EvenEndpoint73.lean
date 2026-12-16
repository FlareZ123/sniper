import Std

/-! Finite and scalar checks for the even-order dimension-five endpoint theorem.
    GF(8) is represented by 3-bit coefficients in F2[X]/(X^3+X+1).
    No native_decide, sorry, or extra axioms. -/
namespace EvenEndpoint73

-- Counts and the even-order deficient-component estimate.
theorem cauchy_fewer_than_twice (q h n : Nat)
    (hh : 2*h ≤ q) (hq : 0 < q) (hh' : 0 < h)
    (hc : q*n ≤ h*(q+n-1)) : n < 2*h := by
  by_cases hn : n < 2*h
  · exact hn
  have hn' : 2*h ≤ n := by omega
  have h1 : h*(q+n-1) + h = h*q+h*n := by
    have hp : 1 ≤ q+n := by omega
    calc
      h*(q+n-1) + h = h*((q+n-1)+1) := by rw [Nat.mul_add]; simp
      _ = h*(q+n) := by congr 1; omega
      _ = h*q+h*n := by rw [Nat.mul_add]
  have h2 : (q-h)*n+h*n=q*n := by
    rw [← Nat.add_mul]; congr 1; omega
  have h3 : 2*h*(q-h) ≤ n*(q-h) := Nat.mul_le_mul_right _ hn'
  have h4 : h*q ≤ 2*h*(q-h) := by
    have hp : q ≤ 2*(q-h) := by omega
    calc
      h*q ≤ h*(2*(q-h)) := Nat.mul_le_mul_left _ hp
      _ = 2*h*(q-h) := by ac_rfl
  have h5 : h*q ≤ (q-h)*n := by
    calc h*q ≤ 2*h*(q-h) := h4
         _ ≤ n*(q-h) := h3
         _ = (q-h)*n := Nat.mul_comm ..
  omega

theorem deficient_contradiction (q h n : Int)
    (hh : 1 ≤ h) (hq : 2*h ≤ q)
    (hnlo : h+1 ≤ n) (hnhi : n ≤ 2*h-1)
    (hbad : n*(q-n+1) ≤ 2*(q-h)) : False := by
  have hA : 0 ≤ q-2*h+2 := by omega
  have hB : 0 ≤ n-(h+1) := by omega
  have hC : 0 ≤ (2*h-1)-n := by omega
  have hD : 0 ≤ (h-1)*(q-2*h) := Int.mul_nonneg (by omega) (by omega)
  have hE : 0 ≤ (n-(h+1))*(q-2*h+2) := Int.mul_nonneg hB hA
  have hF : 0 ≤ n*((2*h-1)-n) := Int.mul_nonneg (by omega) hC
  -- Exact arithmetic identity, then linear contradiction.
  have hid : n*(q-n+1) = 2*(q-h)+(h-1)*(q-2*h)+2 +
      (n-(h+1))*(q-2*h+2) + n*((2*h-1)-n) := by
    grind
  omega

theorem tail_budget (q k ell T N M : Nat)
    (hq : q=2*k) (hk : 1 ≤ k)
    (hT : T < q) (hN : q*(q-T)+1 ≤ N)
    (hM : k*(q+1) ≤ M) (hH : N+M ≤ q*ell) :
    3*k+1 ≤ ell+T := by
  by_cases h : 3*k+1 ≤ ell+T
  · exact h
  have h' : ell+T ≤ 3*k := by omega
  have h1 : q*(ell+T) ≤ q*(3*k) := Nat.mul_le_mul_left _ h'
  have h2 : q*(q-T)+q*T=q*q := by
    rw [← Nat.mul_add]; congr 1; omega
  have h3 : q*(ell+T)=q*ell+q*T := Nat.mul_add ..
  have h4 : q*q+k*(q+1)=q*(3*k)+k := by
    rw [hq]; grind
  omega

-- GF(8): all operations on the literal polynomial-basis encoding.
def plus (a b : Nat) : Nat := a ^^^ b

def xtime (a : Nat) : Nat := if a < 4 then 2*a else (2*a) ^^^ 11

def times (a b : Nat) : Nat :=
  plus (plus (if b % 2 = 1 then a else 0)
    (if (b / 2) % 2 = 1 then xtime a else 0))
    (if b / 4 = 1 then xtime (xtime a) else 0)

def power (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => times (power a n) a

theorem gf8_range : ∀ a b : Fin 8,
    plus a.val b.val < 8 ∧ times a.val b.val < 8 := by decide

theorem gf8_laws :
    (∀ a b c : Fin 8,
      plus (plus a.val b.val) c.val = plus a.val (plus b.val c.val) ∧
      times (times a.val b.val) c.val = times a.val (times b.val c.val) ∧
      times a.val (plus b.val c.val) = plus (times a.val b.val) (times a.val c.val)) ∧
    (∀ a b : Fin 8, plus a.val b.val = plus b.val a.val ∧
      times a.val b.val = times b.val a.val) ∧
    (∀ a : Fin 8, plus a.val 0 = a.val ∧ plus a.val a.val = 0 ∧
      times a.val 1 = a.val ∧ times a.val 0 = 0 ∧
      (a.val ≠ 0 → times a.val (power a.val 6) = 1)) ∧
    power 2 3 = plus 2 1 := by decide

-- A normalized arrangement has vertical lines x=0,1 and horizontal lines y=0,1.
-- The other q lines are y=b+x*(pi(b)+b), where pi is a permutation fixing 0,1.
def perms (n : Nat) (xs : List Nat) : List (List Nat) :=
  match n with
  | 0 => [[]]
  | n+1 => xs.flatMap (fun x => (perms n (xs.erase x)).map (fun l => x :: l))

theorem perms_complete (l xs : List Nat) (h : l.Perm xs) :
    l ∈ perms l.length xs := by
  induction l generalizing xs with
  | nil => simp [perms]
  | cons x l ih =>
    have hx : x ∈ xs := h.mem_iff.mp (List.mem_cons_self)
    have he : l.Perm (xs.erase x) := by
      simpa only [List.erase_cons_head] using h.erase x
    have hl := ih (xs.erase x) he
    apply List.mem_flatMap.mpr
    exact ⟨x, hx, List.mem_map.mpr ⟨l, hl, rfl⟩⟩

def slopes (pi : List Nat) : List Nat :=
  (List.range 8).map (fun b => plus b (pi.getD b 0))

def row (pi : List Nat) (x : Nat) : List Nat :=
  (List.range 8).map (fun b => plus b (times x (plus b (pi.getD b 0))))

def zeroOrTwo (l : List Nat) : Bool :=
  (List.range 8).all fun y => l.count y == 0 || l.count y == 2

def valid (pi : List Nat) : Bool :=
  decide pi.Nodup && zeroOrTwo (slopes pi) &&
    ([2,3,4,5,6,7] : List Nat).all (fun x => zeroOrTwo (row pi x))

def moment (pi : List Nat) (i j : Nat) : Nat :=
  ([2,3,4,5,6,7] : List Nat).foldl (fun acc x =>
    (List.range 8).foldl (fun acc' y =>
      if (row pi x).contains y then acc' else plus acc' (times (power x i) (power y j))) acc) 0

def normalized : List (List Nat) := perms 6 [2,3,4,5,6,7]

def check (l : List Nat) : Bool :=
  let pi := 0 :: 1 :: l
  !valid pi || (moment pi 1 3 != 0 || moment pi 3 1 != 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_certificate : normalized.all check = true := by decide

theorem order8_double_cover_moment (l : List Nat)
    (hp : l.Perm [2,3,4,5,6,7]) (hv : valid (0 :: 1 :: l) = true) :
    moment (0 :: 1 :: l) 1 3 ≠ 0 ∨ moment (0 :: 1 :: l) 3 1 ≠ 0 := by
  have hl := perms_complete l [2,3,4,5,6,7] hp
  have hlen : l.length = 6 := hp.length_eq
  rw [hlen] at hl
  have hc := List.all_eq_true.mp finite_certificate l hl
  simpa [check, hv] using hc

#print axioms cauchy_fewer_than_twice
#print axioms deficient_contradiction
#print axioms tail_budget
#print axioms gf8_range
#print axioms gf8_laws
#print axioms perms_complete
#print axioms finite_certificate
#print axioms order8_double_cover_moment
end EvenEndpoint73
