import Std

/-! Exact algebraic checks for the charge and parity tables used in the
arbitrary-bare-cactus extension of the four-edge Wormald-kernel theorem.
This file formalizes the finite gluing arithmetic, not the graph grammar
or the finite-state automata. -/

structure Charge where
  w  : Int
  d1 : Int
  d2 : Int
  deriving DecidableEq, Repr

namespace Charge

def zero : Charge := ⟨0, 0, 0⟩
def W    : Charge := ⟨1, 0, 0⟩
def D1   : Charge := ⟨0, 1, 0⟩
def D2   : Charge := ⟨0, 0, 1⟩
def D3   : Charge := ⟨0, -1, 1⟩
def B    : Charge := ⟨-1, 0, -1⟩
def C    : Charge := ⟨-1, -1, 0⟩

def add (x y : Charge) : Charge := ⟨x.w + y.w, x.d1 + y.d1, x.d2 + y.d2⟩
def neg (x : Charge) : Charge := ⟨-x.w, -x.d1, -x.d2⟩
def sub (x y : Charge) : Charge := add x (neg y)
def scale (n : Int) (x : Charge) : Charge := ⟨n*x.w, n*x.d1, n*x.d2⟩

theorem B_eq : B = neg (add W D2) := by decide
theorem C_eq : C = neg (add W D1) := by decide
theorem B_sub_C_eq : sub B C = neg D3 := by decide

def rootRows : List (Charge × Int × Charge) :=
  [ (zero, 0, zero)
  , (B, 1, D2)
  , (C, 1, D1)
  , (sub B C, 0, D3)
  ]

def rootRowOK (r : Charge × Int × Charge) : Bool :=
  decide (add (add r.1 (scale r.2.1 W)) r.2.2 = zero)

theorem root_correction_table_exact : rootRows.all rootRowOK = true := by decide

/- The nonroot table: s is the selected scalar part, K = delta - s.
   The exceptional (A,L)=(0,1), delta=d3 row is used only for N=3 mod 4. -/
def delta : Fin 4 → Charge
  | ⟨0, _⟩ => zero
  | ⟨1, _⟩ => D1
  | ⟨2, _⟩ => D2
  | ⟨_, _⟩ => D3

def sVal (a l : Bool) (i : Fin 4) : Charge :=
  match a, l, i.val with
  | false, false, _ => zero
  | true,  false, _ => D2
  | false, true,  0 => D1
  | false, true,  1 => D1
  | false, true,  2 => D1
  | false, true,  _ => neg D1
  | true,  true,  0 => D3
  | true,  true,  1 => neg D3
  | true,  true,  2 => D3
  | true,  true,  _ => D3

def kVal (a l : Bool) (i : Fin 4) : Charge :=
  match a, l, i.val with
  | false, false, _ => delta i
  | true,  false, 0 => neg D2
  | true,  false, 1 => neg D3
  | true,  false, 2 => zero
  | true,  false, _ => neg D1
  | false, true,  0 => neg D1
  | false, true,  1 => zero
  | false, true,  2 => D3
  | false, true,  _ => D2
  | true,  true,  0 => neg D3
  | true,  true,  1 => D2
  | true,  true,  2 => D1
  | true,  true,  _ => zero

def rVal (a l n1 : Bool) (i : Fin 4) : Charge :=
  if !a && !l then zero
  else if a && !l then add W D2
  else if !a && l && i.val == 3 && !n1 then C
  else if !a && l then add W D1
  else sVal a l i

def tVal (a l n1 : Bool) (i : Fin 4) : Int :=
  if !a && !l then (if n1 then 1 else 0)
  else if a && !l then (if n1 then 0 else -1)
  else if !a && l && i.val == 3 && !n1 then 1
  else if !a && l then (if n1 then 0 else -1)
  else (if n1 then 1 else 0)

def zVal (n1 : Bool) : Charge := if n1 then W else zero

theorem nonroot_table_exact (a l n1 : Bool) (i : Fin 4)
    (h : ¬ (a = false ∧ l = true ∧ n1 = true ∧ i.val = 3)) :
    add (rVal a l n1 i) (scale (tVal a l n1 i) W) =
      add (zVal n1) (sVal a l i) ∧
    kVal a l i = sub (delta i) (sVal a l i) := by decide +revert

/- q' = q+h is the number of independently selectable w-signs after
   absorbing the h odd components of w-type. -/
theorem root_adjusted_parity (A L h q : Nat)
    (hpar : (A + L + h + q) % 2 = 0) :
    (q + h) % 2 = (A + L) % 2 := by omega

theorem nonroot_adjusted_parity (A L h q : Nat) (n1 : Bool)
    (hpar : (A + L + h + q) % 2 = (if n1 then 1 else 0)) :
    (q + h) % 2 = (A + L + (if n1 then 1 else 0)) % 2 := by
  cases n1 <;> omega

/- For a spanning cactus on n=2k branch vertices, c vertex-disjoint cycles
   give m=2k-1+c bare edges and L=3k-m nonbare chains. -/
theorem spanning_cactus_has_two_nonbare_chains (k c : Nat)
    (hk : 2 ≤ k) (hc : 3*c ≤ 2*k) :
    2 ≤ k + 1 - c := by omega

theorem spanning_cactus_chain_count (k c : Nat)
    (hk : 2 ≤ k) (hc : 3*c ≤ 2*k) :
    3*k - (2*k - 1 + c) = k + 1 - c := by omega

theorem root_order_parity (k m q L : Nat)
    (hm : m ≤ 3*k) (hL : L = 3*k - m) (hq : q ≤ L)
    (horder : (2*k + 2*(L-q)) % 4 = 0) :
    (m+q) % 2 = 0 := by
  have hdiv : 4 ∣ 2 * (k + (L-q)) := by
    apply Nat.dvd_of_mod_eq_zero
    simpa [Nat.mul_add, Nat.add_mul, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using horder
  rcases hdiv with ⟨t, ht⟩
  have heven : 2 ∣ k + (L-q) := by
    refine ⟨t, ?_⟩
    omega
  rcases heven with ⟨u, hu⟩
  have hu' := hu
  rw [hL] at hu'
  have hsum : m+q + 2*u = 4*k := by omega
  have hpar : (m+q) % 2 = 0 ∨ (m+q) % 2 = 1 := by omega
  rcases hpar with h0 | h1
  · exact h0
  · omega

theorem nonroot_order_parity (k m q E N : Nat)
    (hm : m ≤ 3*k+1) (hE : E = 3*k + 1 - m) (hq : q ≤ E)
    (hN : N = 2*k + 1 + 2*(E-q)) :
    ((m+q) % 2 = 1 ↔ N % 4 = 1) := by
  have hN' := hN
  rw [hE] at hN'
  have hsum : N + 2*(m+q) = 8*k+3 := by omega
  have hpar : (m+q) % 2 = 0 ∨ (m+q) % 2 = 1 := by omega
  rcases hpar with h0 | h1
  · have hx : m+q = 2*((m+q)/2) := by omega
    rw [hx] at hsum
    have hNmod : N % 4 = 3 := by omega
    rw [hNmod]
    simp [h0]
  · have hx : m+q = 2*((m+q)/2)+1 := by omega
    rw [hx] at hsum
    have hNmod : N % 4 = 1 := by omega
    rw [hNmod]
    simp [h1]

/- A sum of q freely selectable plus/minus one chain scalars can realize
   every target in [-2,2] whose parity agrees with q, provided it is in range. -/
theorem small_sign_counts (q : Nat) (T : Int)
    (hbound : -(q : Int) ≤ T ∧ T ≤ (q : Int))
    (hsmall : -2 ≤ T ∧ T ≤ 2)
    (hpar : (q : Int) % 2 = T % 2) :
    ∃ p n : Nat, p+n=q ∧ (p : Int) - (n : Int) = T := by
  have hq : q % 2 = 0 ∨ q % 2 = 1 := by omega
  rcases hq with heven | hodd
  · have hT : T = -2 ∨ T = 0 ∨ T = 2 := by omega
    rcases hT with hminus | hzero | hplus
    · subst T
      refine ⟨q/2-1, q/2+1, ?_, ?_⟩ <;> omega
    · subst T
      refine ⟨q/2, q/2, ?_, ?_⟩ <;> omega
    · subst T
      refine ⟨q/2+1, q/2-1, ?_, ?_⟩ <;> omega
  · have hT : T = -1 ∨ T = 1 := by omega
    rcases hT with hminus | hplus
    · subst T
      refine ⟨q/2, q/2+1, ?_, ?_⟩ <;> omega
    · subst T
      refine ⟨q/2+1, q/2, ?_, ?_⟩ <;> omega

theorem correction_sign_counts (q : Nat) (T t : Int)
    (hq : 2 ≤ q)
    (hT : T = -1 ∨ T = 0 ∨ T = 1)
    (ht : t = -1 ∨ t = 1)
    (hpar : (q : Int) % 2 = T % 2) :
    ∃ p n : Nat, p+n=q-1 ∧ (p : Int) - (n : Int) = T-t := by
  apply small_sign_counts (q-1) (T-t)
  · constructor <;> omega
  · constructor <;> omega
  · omega

end Charge
