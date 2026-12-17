import Std
namespace HarmonicCore5

def Harmonic (c a b : Nat) : Prop := 4 ≤ c ∧ c < a ∧ a < b ∧ a*b = c*(a+b)

theorem primitive (c a b : Nat) (h : Harmonic c a b) :
    ∃ u v k : Nat, 0 < u ∧ u < v ∧ Nat.Coprime u v ∧ 0 < k ∧
      c = k*u*v ∧ a = k*u*(u+v) ∧ b = k*v*(u+v) := by
  obtain ⟨hc, hca, hab, he⟩ := h
  let g := a.gcd b
  let u := a/g
  let v := b/g
  have hg : 0 < g := Nat.gcd_pos_of_pos_left b (by omega)
  have hau : u*g = a := Nat.div_mul_cancel (Nat.gcd_dvd_left a b)
  have hbv : v*g = b := Nat.div_mul_cancel (Nat.gcd_dvd_right a b)
  have hu : 0 < u := by
    apply Nat.pos_of_ne_zero
    intro h0
    rw [h0, Nat.zero_mul] at hau
    omega
  have huv : u < v := by
    apply Classical.byContradiction
    intro h0
    have : v*g ≤ u*g := Nat.mul_le_mul_right g (by omega)
    omega
  have hcop : Nat.Coprime u v := by
    show (a/g).gcd (b/g) = 1
    rw [Nat.gcd_div (Nat.gcd_dvd_left a b) (Nat.gcd_dvd_right a b)]
    exact Nat.div_self hg
  have hc1 : g*u*v = c*(u+v) := by
    apply Nat.mul_right_cancel (m := g) (by omega : 0 < g)
    grind
  have hcu : Nat.Coprime (u+v) u := by
    show (u+v).gcd u = 1
    rw [Nat.add_comm u v, Nat.gcd_add_self_left, Nat.gcd_comm]
    exact hcop
  have hcv : Nat.Coprime (u+v) v := by
    show (u+v).gcd v = 1
    rw [Nat.gcd_add_self_left]
    exact hcop
  have hd : u+v ∣ g*u*v := ⟨c, by rw [hc1, Nat.mul_comm c]⟩
  have hgd : u+v ∣ g := hcu.dvd_of_dvd_mul_right (hcv.dvd_of_dvd_mul_right hd)
  obtain ⟨k,hk⟩ := hgd
  have hkpos : 0 < k := by
    apply Classical.byContradiction
    intro h0
    have : k = 0 := by omega
    simp [this] at hk
    omega
  have hcc : c = k*u*v := by
    apply Nat.mul_right_cancel (m := u+v) (by omega : 0 < u+v)
    grind
  exact ⟨u,v,k,hu,huv,hcop,hkpos,hcc,by grind,by grind⟩

theorem primitive_sound (u v k : Nat) (hu : 0 < u) (huv : u < v) (hk : 0 < k)
    (hc : 4 ≤ k*u*v) : Harmonic (k*u*v) (k*u*(u+v)) (k*v*(u+v)) := by
  refine ⟨hc, ?_, ?_, ?_⟩
  · apply Nat.mul_lt_mul_of_pos_left (by omega)
    exact Nat.mul_pos hk hu
  · apply Nat.mul_lt_mul_of_pos_right
    · exact Nat.mul_lt_mul_of_pos_left huv hk
    · omega
  · grind

theorem tail_bound (c a b : Nat) (h : Harmonic c a b) : b ≤ c*(c+1) := by
  obtain ⟨u,v,k,hu,huv,hcop,hk,hc,ha,hb⟩ := primitive c a b h
  have hkv : k*v ≤ c := by
    rw [hc, Nat.mul_comm k u, Nat.mul_assoc]
    exact Nat.le_mul_of_pos_left _ hu
  have hv : v ≤ k*v := Nat.le_mul_of_pos_left _ hk
  have hv' : v ≤ c := Nat.le_trans hv hkv
  have h1 : k*v*v ≤ c*c := Nat.mul_le_mul hkv hv'
  have h2 : b = c+k*v*v := by grind
  rw [h2, Nat.mul_add, Nat.mul_one]
  omega

structure Edge where
  c : Nat
  a : Nat
  b : Nat
  shape : Nat
  adjacent : Bool

def Contains (e : Edge) (v : Nat) : Prop := v=e.c ∨ v=e.a ∨ v=e.b
def Disjoint (e f : Edge) : Prop := ∀ v, Contains e v → ¬ Contains f v
def Feasible (A : Edge → Prop) (R : Nat → Prop) : Prop :=
  ∃ M : Edge → Prop, (∀ e, M e → A e) ∧
    (∀ e f, M e → M f → e ≠ f → Disjoint e f) ∧
    (∀ v, R v → ∃ e, M e ∧ Contains e v)

theorem coreBranch (A : Edge → Prop) (C : Nat → Prop) (v : Nat) (hv : C v)
    (B : Edge → Nat → Prop)
    (hsub : ∀ e w, A e → Contains e v → B e w → C w ∧ ¬ Contains e w)
    (hbad : ∀ e, A e → Contains e v → ¬ Feasible (fun f => A f ∧ Disjoint e f) (B e)) :
    ¬ Feasible A C := by
  intro h
  obtain ⟨M,hA,hD,hC⟩ := h
  obtain ⟨e,he,hve⟩ := hC v hv
  apply hbad e (hA e he) hve
  refine ⟨fun f => M f ∧ f ≠ e, ?_, ?_, ?_⟩
  · intro f hf
    exact ⟨hA f hf.1, hD e f he hf.1 (Ne.symm hf.2)⟩
  · intro f g hf hg hfg
    exact hD f g hf.1 hg.1 hfg
  · intro w hw
    obtain ⟨hCw, hnot⟩ := hsub e w (hA e he) hve hw
    obtain ⟨f,hf,hwf⟩ := hC w hCw
    refine ⟨f,⟨hf,?_⟩,hwf⟩
    intro hfe
    subst f
    exact hnot hwf

def Allowed (base : Edge → Prop) (S : Nat → Prop) (e : Edge) : Prop :=
  base e ∧ (e.adjacent = true ∨ S e.shape)

theorem coreRequiresNewShape (base : Edge → Prop) (S0 S1 : Nat → Prop) (C : Nat → Prop)
    (hbad : ¬ Feasible (Allowed base S0) C) (hgood : Feasible (Allowed base S1) C) :
    ∃ e v, C v ∧ Contains e v ∧ base e ∧ e.adjacent ≠ true ∧ S1 e.shape ∧ ¬ S0 e.shape := by
  classical
  apply Classical.byContradiction
  intro hnone
  apply hbad
  obtain ⟨M,hA,hD,hC⟩ := hgood
  refine ⟨fun e => M e ∧ ∃ v, C v ∧ Contains e v, ?_, ?_, ?_⟩
  · intro e he
    obtain ⟨hm,v,hcv,hve⟩ := he
    obtain ⟨hbase,hallowed⟩ := hA e hm
    refine ⟨hbase,?_⟩
    by_cases hadj : e.adjacent = true
    · exact Or.inl hadj
    · apply Or.inr
      apply Classical.byContradiction
      intro hnot
      apply hnone
      exact ⟨e,v,hcv,hve,hbase,hadj,hallowed.resolve_left hadj,hnot⟩
  · intro e f he hf hef
    exact hD e f he.1 hf.1 hef
  · intro v hv
    obtain ⟨e,he,hve⟩ := hC v hv
    exact ⟨e,⟨he,v,hv,hve⟩,hve⟩

#print axioms primitive
#print axioms primitive_sound
#print axioms tail_bound
#print axioms coreBranch
#print axioms coreRequiresNewShape
end HarmonicCore5
