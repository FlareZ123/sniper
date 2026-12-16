import Std

namespace MajorResetAgent5

variable {V E : Type}

-- E is the type of allowed edges, including any synthetic start edges.
def Path (src dst : E → V) : V → List E → V → Prop
  | s, [], t => s = t
  | s, e :: es, t => s = src e ∧ Path src dst (dst e) es t

def W (w : E → Int) : List E → Int
  | [] => 0
  | e :: es => w e + W w es

def Q (r : E → Nat) : List E → Int
  | [] => 0
  | e :: es => (r e : Int) * (es.length : Int) + Q r es

def Clip (r : E → Nat) (R : Nat) : List E → Int
  | [] => 0
  | e :: es => (r e : Int) * (min R es.length : Nat) + Clip r R es

def ZeroRun (r : E → Nat) (l : List E) : Prop := ∀ e ∈ l, r e = 0

theorem path_join (src dst : E → V) (p q : List E) {s t u : V}
    (hp : Path src dst s p t) (hq : Path src dst t q u) :
    Path src dst s (p ++ q) u := by
  induction p generalizing s with
  | nil =>
    simp [Path] at hp
    simpa [hp] using hq
  | cons e p ih =>
    simp only [Path, List.cons_append] at hp ⊢
    exact ⟨hp.1, ih hp.2⟩

theorem path_split (src dst : E → V) (p q : List E) {s u : V}
    (hp : Path src dst s (p ++ q) u) :
    ∃ t, Path src dst s p t ∧ Path src dst t q u := by
  induction p generalizing s with
  | nil => exact ⟨s, rfl, hp⟩
  | cons e p ih =>
    simp only [Path, List.cons_append] at hp
    obtain ⟨t, h1, h2⟩ := ih hp.2
    exact ⟨t, ⟨hp.1, h1⟩, h2⟩

theorem W_append (w : E → Int) (p q : List E) :
    W w (p ++ q) = W w p + W w q := by
  induction p with
  | nil => simp [W]
  | cons e p ih => simp [W, ih, Int.add_assoc]

theorem zero_cons (r : E → Nat) (e : E) (l : List E) :
    ZeroRun r (e :: l) ↔ r e = 0 ∧ ZeroRun r l := by
  simp [ZeroRun]

theorem Q_zero_append (r : E → Nat) (p q : List E) (hp : ZeroRun r p) :
    Q r (p ++ q) = Q r q := by
  induction p with
  | nil => rfl
  | cons e p ih =>
    rw [zero_cons] at hp
    simp [Q, hp.1, ih hp.2]

theorem Clip_zero_append (r : E → Nat) (R : Nat) (p q : List E) (hp : ZeroRun r p) :
    Clip r R (p ++ q) = Clip r R q := by
  induction p with
  | nil => rfl
  | cons e p ih =>
    rw [zero_cons] at hp
    simp [Clip, hp.1, ih hp.2]

theorem Q_zero (r : E → Nat) (p : List E) (hp : ZeroRun r p) : Q r p = 0 := by
  simpa [Q] using Q_zero_append r p [] hp

theorem clip_eq_short (r : E → Nat) (R : Nat) (l : List E)
    (h : l.length ≤ R+1) : Clip r R l = Q r l := by
  induction l with
  | nil => rfl
  | cons e l ih =>
    have hl : l.length ≤ R := by simp at h; omega
    simp [Q, Clip, Nat.min_eq_right hl, ih (by omega)]

theorem first_positive (r : E → Nat) (l : List E) : ZeroRun r l ∨
    ∃ p e q, l = p ++ e :: q ∧ ZeroRun r p ∧ 0 < r e := by
  induction l with
  | nil => exact Or.inl (by simp [ZeroRun])
  | cons e l ih =>
    by_cases h : r e = 0
    · rcases ih with hz | ⟨p, f, q, heq, hz, hf⟩
      · exact Or.inl ((zero_cons r e l).2 ⟨h, hz⟩)
      · exact Or.inr ⟨e::p, f, q, by simp [heq], (zero_cons r e p).2 ⟨h,hz⟩, hf⟩
    · exact Or.inr ⟨[], e, l, rfl, by simp [ZeroRun], by omega⟩

theorem clip_le_Q (r : E → Nat) (R : Nat) (l : List E) :
    Clip r R l ≤ Q r l := by
  induction l with
  | nil => simp [Clip,Q]
  | cons e l ih =>
    have h : ((min R l.length : Nat) : Int) ≤ (l.length : Int) := by
      exact Int.ofNat_le.mpr (Nat.min_le_right _ _)
    have hm := Int.mul_le_mul_of_nonneg_left h (show (0 : Int) ≤ (r e : Int) by omega)
    simp only [Q, Clip]
    omega

def SumNat (a : E → Nat) : List E → Nat
  | [] => 0
  | e::es => a e + SumNat a es

section Potential
variable (src dst : E → V) (a r : E → Nat) (d : V → Nat)
variable (rel : ∀ e, r e + d (dst e) = a e + d (src e))

include rel in
theorem sum_potential {s t : V} {l : List E} (h : Path src dst s l t) :
    SumNat r l + d t = SumNat a l + d s := by
  induction l generalizing s with
  | nil =>
    simp [Path] at h
    simp [SumNat,h]
  | cons e l ih =>
    change s = src e ∧ Path src dst (dst e) l t at h
    have hl := ih h.2
    have he := rel e
    simp only [SumNat, h.1]
    omega

theorem zero_of_sum_zero (r : E → Nat) (l : List E) (h : SumNat r l = 0) :
    ZeroRun r l := by
  induction l with
  | nil => simp [ZeroRun]
  | cons e l ih =>
    simp only [SumNat] at h
    exact (zero_cons r e l).2 ⟨by omega, ih (by omega)⟩

include rel in
theorem shortest_path_zero {root t : V} {l : List E} (hroot : d root = 0)
    (hp : Path src dst root l t) (hmin : SumNat a l = d t) : ZeroRun r l := by
  apply zero_of_sum_zero r l
  have h := sum_potential src dst a r d rel hp
  omega

include rel in
theorem Q_potential {s t : V} {l : List E} (h : Path src dst s l t) :
    Q a l + (d s : Int) * (l.length : Int) =
    Q r l + W (fun e => (d (src e) : Int)) l := by
  induction l generalizing s with
  | nil => simp [Q,W]
  | cons e l ih =>
    change s = src e ∧ Path src dst (dst e) l t at h
    have hl := ih h.2
    have he : (r e : Int) + (d (dst e) : Int) = (a e : Int) + (d (src e) : Int) := by
      have := rel e
      omega
    have hm := congrArg (fun x : Int => x * (l.length : Int)) he
    simp only [Int.add_mul] at hm
    simp only [Q,W,h.1,List.length_cons,Int.natCast_add,Int.mul_add]
    omega
end Potential

-- The exact reset premise is that every state has a bounded zero-residual-cost
-- prefix from the source.  It follows by finite-graph shortest descent paths.
-- The source may terminate with cost zero; all ordinary states may terminate.
section Reset
variable (src dst : E → V) (w : E → Int) (r : E → Nat) (term : V → Int)
variable (root : V) (B T M R : Nat)
variable (reset : ∀ s, ∃ p, Path src dst root p s ∧ ZeroRun r p ∧ W w p ≤ B)
variable (nonneg : ∀ l t, Path src dst root l t → 0 ≤ W w l + Q r l + term t)
variable (terminal_bound : ∀ t, term t ≤ T)
variable (edge_bound : ∀ e, -(M : Int) ≤ w e)

include reset nonneg in
theorem full_lower {s t : V} {l : List E} (h : Path src dst s l t) :
    -(B : Int) ≤ W w l + Q r l + term t := by
  obtain ⟨p, hp, hz, hw⟩ := reset s
  have hn := nonneg (p ++ l) t (path_join src dst p l hp h)
  rw [W_append, Q_zero_append r p l hz] at hn
  omega

include reset nonneg terminal_bound in
theorem zero_lower {s t : V} {l : List E} (h : Path src dst s l t)
    (hz : ZeroRun r l) : -(B : Int) - T ≤ W w l := by
  have hl := full_lower src dst w r term root B reset nonneg h
  rw [Q_zero r l hz] at hl
  have ht := terminal_bound t
  omega

include reset nonneg terminal_bound edge_bound in
theorem clip_lower (hR : B+T+M ≤ R) {s t : V} {l : List E}
    (h : Path src dst s l t) :
    -(B : Int) ≤ W w l + Clip r R l + term t := by
  generalize hn : l.length = n
  induction n using Nat.strongRecOn generalizing l s with
  | ind n ih =>
    rcases first_positive r l with hz | ⟨p, e, q, heq, hz, hr⟩
    · have hfull := full_lower src dst w r term root B reset nonneg h
      rw [Q_zero r l hz] at hfull
      have hc : Clip r R l = 0 := by simpa [Clip] using Clip_zero_append r R l [] hz
      rw [hc]
      exact hfull
    · subst l
      by_cases hq : q.length ≤ R
      · have hc : Clip r R (p ++ e :: q) = Q r (p ++ e :: q) := by
          rw [Clip_zero_append r R p (e::q) hz, Q_zero_append r p (e::q) hz]
          exact clip_eq_short r R (e::q) (by simp; omega)
        rw [hc]
        exact full_lower src dst w r term root B reset nonneg h
      · obtain ⟨u, hp, heqpath⟩ := path_split src dst p (e::q) h
        change u = src e ∧ Path src dst (dst e) q t at heqpath
        have hpw := zero_lower src dst w r term root B T reset nonneg terminal_bound hp hz
        have hqw := ih q.length (by simp at hn; omega) (l := q) (s := dst e) heqpath.2 rfl
        have hew := edge_bound e
        have hc : (R : Int) ≤ (r e : Int) * (R : Int) := by
          have hr' : (0 : Int) ≤ (r e : Int)-1 := by omega
          have hm := Int.mul_nonneg hr' (show (0 : Int) ≤ R by omega)
          rw [Int.sub_mul, Int.one_mul] at hm
          omega
        rw [W_append, Clip_zero_append r R p (e::q) hz]
        simp only [W, Clip, Nat.min_eq_left (by omega : R ≤ q.length)]
        omega

include reset nonneg terminal_bound edge_bound in
theorem root_clip_nonnegative (hR : B+T+M ≤ R) {t : V} {l : List E}
    (h : Path src dst root l t) :
    0 ≤ W w l + Clip r R l + term t := by
  rcases first_positive r l with hz | ⟨p, e, q, heq, hz, hr⟩
  · have hfull := nonneg l t h
    rw [Q_zero r l hz] at hfull
    have hc : Clip r R l = 0 := by simpa [Clip] using Clip_zero_append r R l [] hz
    rw [hc]
    exact hfull
  · subst l
    by_cases hq : q.length ≤ R
    · have hc : Clip r R (p ++ e::q) = Q r (p ++ e::q) := by
        rw [Clip_zero_append r R p (e::q) hz, Q_zero_append r p (e::q) hz]
        exact clip_eq_short r R (e::q) (by simp; omega)
      rw [hc]
      exact nonneg _ _ h
    · obtain ⟨u, hp, heqpath⟩ := path_split src dst p (e::q) h
      change u = src e ∧ Path src dst (dst e) q t at heqpath
      have hpw := nonneg p u hp
      rw [Q_zero r p hz] at hpw
      have hpu := terminal_bound u
      have hqw := clip_lower src dst w r term root B T M R reset nonneg terminal_bound edge_bound hR heqpath.2
      have hew := edge_bound e
      have hc : (R : Int) ≤ (r e : Int) * (R : Int) := by
        have hr' : (0 : Int) ≤ (r e : Int)-1 := by omega
        have hm := Int.mul_nonneg hr' (show (0 : Int) ≤ R by omega)
        rw [Int.sub_mul, Int.one_mul] at hm
        omega
      rw [W_append, Clip_zero_append r R p (e::q) hz]
      simp only [W, Clip, Nat.min_eq_left (by omega : R ≤ q.length)]
      omega
end Reset

#print axioms clip_le_Q
#print axioms sum_potential
#print axioms shortest_path_zero
#print axioms Q_potential
#print axioms full_lower
#print axioms zero_lower
#print axioms clip_lower
#print axioms root_clip_nonnegative

end MajorResetAgent5
