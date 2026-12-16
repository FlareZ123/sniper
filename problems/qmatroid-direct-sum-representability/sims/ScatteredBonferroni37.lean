import Std

namespace Scattered37

abbrev Poly := List Int

def ev (x : Int) : Poly → Int
  | [] => 0
  | a :: as => a + x * ev x as

def pa : Poly → Poly → Poly
  | [], b => b
  | a, [] => a
  | a :: as, b :: bs => (a+b) :: pa as bs

def ps (c : Int) (a : Poly) : Poly := a.map (c * ·)
def pn (a b : Poly) : Poly := pa a (ps (-1) b)
def pm : Poly → Poly → Poly
  | [], _ => []
  | a :: as, b => pa (ps a b) (0 :: pm as b)
def pp (a : Poly) : Nat → Poly
  | 0 => [1]
  | n+1 => pm a (pp a n)

theorem ev_pa (x : Int) (a b : Poly) : ev x (pa a b) = ev x a + ev x b := by
  induction a generalizing b with
  | nil => simp [pa, ev]
  | cons a as ih =>
    cases b with
    | nil => simp [pa, ev]
    | cons b bs => simp only [pa, ev, ih]; grind

theorem ev_ps (x c : Int) (a : Poly) : ev x (ps c a) = c * ev x a := by
  induction a with
  | nil => simp [ps, ev]
  | cons a as ih => simp only [ps, List.map_cons, ev]; change c*a + x*ev x (ps c as) = _; rw [ih]; grind

theorem ev_pn (x : Int) (a b : Poly) : ev x (pn a b) = ev x a - ev x b := by
  simp [pn, ev_pa, ev_ps]; grind

theorem ev_pm (x : Int) (a b : Poly) : ev x (pm a b) = ev x a * ev x b := by
  induction a with
  | nil => simp [pm, ev]
  | cons a as ih => simp only [pm, ev_pa, ev_ps, ev, Int.zero_add, ih]; grind

theorem ev_pp (x : Int) (a : Poly) (n : Nat) : ev x (pp a n) = ev x a ^ n := by
  induction n with
  | zero => simp [pp, ev]
  | succ n ih => simp only [pp, ev_pm, ih, Int.pow_succ]; grind

def prodP : List Poly → Poly
  | [] => [1]
  | a :: as => pm a (prodP as)

def prodI : List Int → Int
  | [] => 1
  | a :: as => a * prodI as

theorem ev_prod (x : Int) (a : List Poly) : ev x (prodP a) = prodI (a.map (ev x)) := by
  induction a with
  | nil => simp [prodP, prodI, ev]
  | cons a as ih => simp [prodP, prodI, ev_pm, ih]

def v : Poly := [4,1]
def mon (n : Nat) : Poly := pp v n
def gm (n : Nat) : Poly := pn (mon n) [1]
def pSeq (j : Nat) : Poly := prodP ((List.range j).map (fun i => gm (7-i)))
def qTail (j : Nat) : Poly := prodP ((List.range (6-j)).map (fun i => gm (15-j-i)))

def lp : Poly := pa [1] (pa (mon 5) (mon 10))
-- Coefficient lists written in q are converted to shifted polys by Horner.
def shift4 : Poly → Poly
  | [] => []
  | a :: as => pa [a] (pm v (shift4 as))

theorem ev_shift4 (x : Int) (p : Poly) : ev x (shift4 p) = ev (x+4) p := by
  induction p with
  | nil => rfl
  | cons a as ih => simp only [shift4, ev_pa, ev_pm, ih, v, ev]; grind

def G : Poly := shift4 [1,1,2,2,2,1,1]
def T : Poly := shift4 [1,1,1,1,1]
def H : Poly := shift4 [1,1,1,1]
def J : Poly := shift4 [1,1,1]
def G42 : Poly := shift4 [1,1,2,1,1]
def B : Poly := pm lp G
def D : Poly := pm B (pn B G)
def R : Poly := prodP [B, pa v [1], pn H [1]]
def S : Poly := pm B (pn G [1])
def C3 : Poly := pm R J
def C4 : Poly := pa (prodP [B, pn lp [1], T, pn v [1]]) (pa (pm S G42) (prodP [R,J,H]))
def C5 : Poly := pa (prodP [pa D S,H,H]) (pm R B)
def C6 : Poly := pm (pa D S) B

def term (c : Poly) (j : Nat) : Poly := prodP [c,pSeq j,qTail j]
def N : Poly := pn (pa (ps 6 (qTail 0)) (ps 3 (term D 4))) (pa (ps 6 (term B 2)) (pa (term C3 3) (pa (term C4 4) (pa (term C5 5) (term C6 6)))))

-- All coefficient computations in the arithmetic certificate are exact.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem N_coeffs : N.all (fun a => decide (0 ≤ a)) = true := by decide

theorem ev_nonneg (x : Int) (hx : 0 ≤ x) (p : Poly) (hp : ∀ a ∈ p, 0 ≤ a) : 0 ≤ ev x p := by
  induction p with
  | nil => simp [ev]
  | cons a as ih =>
    have ha := hp a (by simp)
    have htail : ∀ b ∈ as, 0 ≤ b := by intro b hb; exact hp b (by simp [hb])
    exact Int.add_nonneg ha (Int.mul_nonneg hx (ih htail))

theorem ev_pos (x : Int) (hx : 0 ≤ x) (p : Poly) (hp : ∀ a ∈ p, 0 < a) (hn : p ≠ []) : 0 < ev x p := by
  cases p with
  | nil => exact False.elim (hn rfl)
  | cons a as =>
    have ha := hp a (by simp)
    have htail : ∀ b ∈ as, 0 ≤ b := by
      intro b hb
      exact Int.le_of_lt (hp b (by simp [hb]))
    exact Int.add_pos_of_pos_of_nonneg ha (Int.mul_nonneg hx (ev_nonneg x hx as htail))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem N_head : 0 < N.headD 0 := by decide

theorem bonferroni_positive (q : Int) (hq : 4 ≤ q) : 0 < ev (q-4) N := by
  have hn := N_head
  have hp : ∀ a ∈ N, 0 ≤ a := by
    intro a ha
    exact of_decide_eq_true ((List.all_eq_true.mp N_coeffs) a ha)
  generalize he : N = p at hn hp ⊢
  cases p with
  | nil => simp at hn
  | cons a as =>
    have ha : 0 < a := by simpa using hn
    have htail : ∀ b ∈ as, 0 ≤ b := by intro b hb; exact hp b (by simp [hb])
    exact Int.add_pos_of_pos_of_nonneg ha (Int.mul_nonneg (by omega) (ev_nonneg (q-4) (by omega) as htail))

-- Link the formal coefficient arithmetic to the cleared-denominator formula.
def pI (q : Int) (j : Nat) : Int := prodI ((List.range j).map (fun i => q ^ (7-i) - 1))
def tI (q : Int) (j : Nat) : Int := prodI ((List.range (6-j)).map (fun i => q ^ (15-j-i) - 1))

theorem ev_v (x : Int) : ev x v = x+4 := by simp [v, ev]; grind

theorem ev_gm (x : Int) (n : Nat) : ev x (gm n) = (x+4)^n-1 := by
  simp [gm, mon, ev_pn, ev_pp, ev_v, ev]

theorem ev_pSeq (x : Int) (j : Nat) : ev x (pSeq j) = pI (x+4) j := by
  simp [pSeq, pI, ev_prod, List.map_map, Function.comp_def, ev_gm]

theorem ev_qTail (x : Int) (j : Nat) : ev x (qTail j) = tI (x+4) j := by
  simp [qTail, tI, ev_prod, List.map_map, Function.comp_def, ev_gm]

theorem ev_term (x : Int) (c : Poly) (j : Nat) : ev x (term c j) = ev x c * pI (x+4) j * tI (x+4) j := by
  simp [term, ev_prod, prodI, ev_pSeq, ev_qTail]; grind

def numerator (q : Int) : Int :=
  let l := 1+q^5+q^10
  let g := ev q [1,1,2,2,2,1,1]
  let t := ev q [1,1,1,1,1]
  let h := ev q [1,1,1,1]
  let j := ev q [1,1,1]
  let g42 := ev q [1,1,2,1,1]
  let b := l*g
  let d := b*(b-g)
  let r := b*(q+1)*(h-1)
  let s := b*(g-1)
  let c3 := r*j
  let c4 := b*(l-1)*t*(q-1)+s*g42+r*j*h
  let c5 := (d+s)*h*h+r*b
  let c6 := (d+s)*b
  6*tI q 0 + 3*d*pI q 4*tI q 4 -
    (6*b*pI q 2*tI q 2 + c3*pI q 3*tI q 3 + c4*pI q 4*tI q 4 + c5*pI q 5*tI q 5 + c6*pI q 6*tI q 6)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem ev_N (x : Int) : ev x N = numerator (x+4) := by
  simp only [N, ev_pn, ev_pa, ev_ps, ev_term, ev_qTail, numerator, C3, C4, C5, C6,
    R, S, D, B, lp, G, T, H, J, G42, ev_pm, ev_prod, prodI, List.map_cons, List.map_nil,
    ev_shift4, ev_pp, mon, ev_v, ev, Int.mul_one, Int.mul_zero, Int.add_zero]
  grind

theorem cleared_numerator_positive (q : Int) (hq : 4 ≤ q) : 0 < numerator q := by
  have h := bonferroni_positive q hq
  rw [ev_N] at h
  have eq : q-4+4 = q := by omega
  rwa [eq] at h

#print axioms N_coeffs
#print axioms bonferroni_positive
#print axioms cleared_numerator_positive

end Scattered37
