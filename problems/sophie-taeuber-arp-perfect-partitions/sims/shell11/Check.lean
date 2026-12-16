import Std

namespace Shell11
abbrev Clause := Nat × Nat
abbrev Formula := Array Clause

def Model (v : Nat → Bool) (f : Formula) : Prop :=
  ∀ (i : Nat) (c : Clause), f[i]? = some c → ∃ j,
    (c.1.testBit j = true ∧ v j = true) ∨ (c.2.testBit j = true ∧ v j = false)

def Assigned (v : Nat → Bool) (t f : Nat) : Prop :=
  ∀ j, (t.testBit j = true → v j = true) ∧ (f.testBit j = true → v j = false)

def submask (x y : Nat) : Bool := x &&& y == x

def bit (i : Nat) : Nat := 2^i

inductive Cert where
  | clash (i : Nat)
  | unit (i j : Nat) (s : Bool) (next : Cert)
  | split (j : Nat) (pos neg : Cert)
  deriving Inhabited

def check (g : Formula) (t f : Nat) : Cert → Bool
  | .clash i => match g[i]? with
    | none => false
    | some c => submask c.1 f && submask c.2 t
  | .unit i j true p => match g[i]? with
    | none => false
    | some c => (submask c.1 (f ||| bit j) && submask c.2 t) && check g (t ||| bit j) f p
  | .unit i j false p => match g[i]? with
    | none => false
    | some c => (submask c.1 f && submask c.2 (t ||| bit j)) && check g t (f ||| bit j) p
  | .split j p q => check g (t ||| bit j) f p && check g t (f ||| bit j) q

theorem submask_sound {x y j : Nat} (h : submask x y = true)
    (hx : x.testBit j = true) : y.testBit j = true := by
  have e : x &&& y = x := beq_iff_eq.mp h
  have hbit := congrArg (fun z : Nat => z.testBit j) e
  simpa [hx] using hbit

theorem or_bit {x i j : Nat} (h : (x ||| bit i).testBit j = true) :
    x.testBit j = true ∨ i = j := by
  simpa [bit,Nat.testBit_two_pow] using h

theorem assigned_pos {v : Nat → Bool} {t f j : Nat} (h : Assigned v t f)
    (hv : v j = true) : Assigned v (t ||| bit j) f := by
  intro k
  refine ⟨?_,(h k).2⟩
  intro hk
  rcases or_bit hk with ht | rfl
  · exact (h k).1 ht
  · exact hv

theorem assigned_neg {v : Nat → Bool} {t f j : Nat} (h : Assigned v t f)
    (hv : v j = false) : Assigned v t (f ||| bit j) := by
  intro k
  refine ⟨(h k).1,?_⟩
  intro hk
  rcases or_bit hk with ht | rfl
  · exact (h k).2 ht
  · exact hv

theorem conflict {v : Nat → Bool} {t f : Nat} {c : Clause}
    (ha : Assigned v t f) (hp : submask c.1 f = true)
    (hn : submask c.2 t = true)
    (hc : ∃ j, (c.1.testBit j = true ∧ v j = true) ∨ (c.2.testBit j = true ∧ v j = false)) : False := by
  obtain ⟨j,hj⟩ := hc
  rcases hj with ⟨hbit,hv⟩ | ⟨hbit,hv⟩
  · have hf := (ha j).2 (submask_sound hp hbit)
    rw [hv] at hf; contradiction
  · have ht := (ha j).1 (submask_sound hn hbit)
    rw [hv] at ht; contradiction

theorem infer_pos {v : Nat → Bool} {t f j : Nat} {c : Clause}
    (ha : Assigned v t f) (hp : submask c.1 (f ||| bit j) = true)
    (hn : submask c.2 t = true)
    (hc : ∃ k, (c.1.testBit k = true ∧ v k = true) ∨ (c.2.testBit k = true ∧ v k = false)) : v j = true := by
  obtain ⟨k,hk⟩ := hc
  rcases hk with ⟨hb,hv⟩ | ⟨hb,hv⟩
  · rcases or_bit (submask_sound hp hb) with hf | rfl
    · have h := (ha k).2 hf
      rw [hv] at h; contradiction
    · exact hv
  · have h := (ha k).1 (submask_sound hn hb)
    rw [hv] at h; contradiction

theorem infer_neg {v : Nat → Bool} {t f j : Nat} {c : Clause}
    (ha : Assigned v t f) (hp : submask c.1 f = true)
    (hn : submask c.2 (t ||| bit j) = true)
    (hc : ∃ k, (c.1.testBit k = true ∧ v k = true) ∨ (c.2.testBit k = true ∧ v k = false)) : v j = false := by
  obtain ⟨k,hk⟩ := hc
  rcases hk with ⟨hb,hv⟩ | ⟨hb,hv⟩
  · have h := (ha k).2 (submask_sound hp hb)
    rw [hv] at h; contradiction
  · rcases or_bit (submask_sound hn hb) with ht | rfl
    · have h := (ha k).1 ht
      rw [hv] at h; contradiction
    · exact hv

theorem check_sound (g : Formula) (p : Cert) (t f : Nat) (v : Nat → Bool)
    (h : check g t f p = true) (hg : Model v g) (ha : Assigned v t f) : False := by
  induction p generalizing t f with
  | clash i =>
    simp only [check] at h
    cases hi : g[i]? with
    | none => simp [hi] at h
    | some c =>
      rw [hi] at h
      obtain ⟨hp,hn⟩ := Bool.and_eq_true_iff.mp h
      exact conflict ha hp hn (hg i c hi)
  | unit i j s p ih =>
    cases s <;> simp only [check] at h
    · cases hi : g[i]? with
      | none => simp [hi] at h
      | some c =>
        rw [hi] at h
        obtain ⟨hh,hnext⟩ := Bool.and_eq_true_iff.mp h
        obtain ⟨hp,hn⟩ := Bool.and_eq_true_iff.mp hh
        exact ih t (f ||| bit j) hnext (assigned_neg ha (infer_neg ha hp hn (hg i c hi)))
    · cases hi : g[i]? with
      | none => simp [hi] at h
      | some c =>
        rw [hi] at h
        obtain ⟨hh,hnext⟩ := Bool.and_eq_true_iff.mp h
        obtain ⟨hp,hn⟩ := Bool.and_eq_true_iff.mp hh
        exact ih (t ||| bit j) f hnext (assigned_pos ha (infer_pos ha hp hn (hg i c hi)))
  | split j p q ihp ihq =>
    obtain ⟨hp,hq⟩ := Bool.and_eq_true_iff.mp h
    cases hv : v j with
    | false => exact ihq _ _ hq (assigned_neg ha hv)
    | true => exact ihp _ _ hp (assigned_pos ha hv)

theorem unsat (g : Formula) (p : Cert) (h : check g 0 0 p = true) : ¬ ∃ v, Model v g := by
  rintro ⟨v,hv⟩
  exact check_sound g p 0 0 v h hv (by simp [Assigned])

#print axioms unsat
end Shell11
