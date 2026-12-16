import Std
namespace MovingSeams87
def PeriodicFrom (f : Nat → Nat) (l p : Nat) : Prop :=
  ∀ n, l ≤ n → f (n+p) = f n

theorem periodMul {f : Nat → Nat} {l p : Nat} (h : PeriodicFrom f l p)
    (u : Nat) (hu : l ≤ u) (q : Nat) : f (u+q*p) = f u := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [Nat.succ_mul, ← Nat.add_assoc]
    exact (h (u+q*p) (by omega)).trans ih

theorem transport_grid {f : Nat → Nat} {l p n D : Nat}
    (hp : 0 < p) (hper : PeriodicFrom f l p) (hn : l ≤ n)
    (hlate : ∀ a ≤ D, a % 12 = 0 → f (n+a) ≠ f (n+a+14)) :
    ∃ u, l ≤ u ∧ u < l+p ∧ ∀ a ≤ D, a % 12 = 0 → f (u+a) ≠ f (u+a+14) := by
  let u := l+(n-l)%p
  let q := (n-l)/p
  have hu : l ≤ u := by dsimp [u]; omega
  have hu' : u < l+p := by
    have := Nat.mod_lt (n-l) hp
    dsimp [u]; omega
  have he : n = u+q*p := by
    have hh := Nat.mod_add_div (n-l) p
    rw [Nat.mul_comm p] at hh
    dsimp [u,q]; omega
  refine ⟨u,hu,hu',?_⟩
  intro a ha hmod hbad
  have h1 := periodMul hper (u+a) (by omega) q
  have h2 := periodMul hper (u+a+14) (by omega) q
  have e1 : n+a = (u+a)+q*p := by omega
  have e2 : n+a+14 = (u+a+14)+q*p := by omega
  apply hlate a ha hmod
  calc
    f (n+a) = f (u+a) := by rw [e1]; exact h1
    _ = f (u+a+14) := hbad
    _ = f (n+a+14) := by rw [e2]; exact h2.symm

theorem grid_ceiling (u a : Nat) (h : u ≤ a) :
    ∃ v, a ≤ v ∧ v ≤ a+11 ∧ u ≤ v ∧ (v-u)%12 = 0 := by
  let v := a+(12-(a-u)%12)%12
  refine ⟨v,?_,?_,?_,?_⟩ <;> dsimp [v] <;> omega

theorem hit_gap (u h0 h1 h2 a0 a1 D : Nat)
    (hu0 : h0 ≤ u) (hu1 : u < h1)
    (ha0 : h0 ≤ a0) (ha1 : h1 ≤ a1)
    (hg0 : a0+26 ≤ h1) (hg1 : a1+26 ≤ h2)
    (hb0 : a0+11 ≤ h0+D) (hb1 : a1+25 ≤ h1+D) :
    ∃ v, u ≤ v ∧ v ≤ u+D ∧ (v-u)%12=0 ∧
      ((a0 ≤ v ∧ v+14 < h1) ∨ (a1 ≤ v ∧ v+14 < h2)) := by
  by_cases h : u ≤ a0
  · obtain ⟨v,hv1,hv2,hv3,hv4⟩ := grid_ceiling u a0 h
    exact ⟨v,hv3,by omega,hv4,Or.inl ⟨hv1,by omega⟩⟩
  · by_cases h' : u+14 < h1
    · exact ⟨u,by omega,by omega,by simp,Or.inl ⟨by omega,h'⟩⟩
    · obtain ⟨v,hv1,hv2,hv3,hv4⟩ := grid_ceiling u a1 (by omega)
      exact ⟨v,hv3,by omega,hv4,Or.inr ⟨hv1,by omega⟩⟩

theorem parameters (c T t : Nat) (hT : 9 ≤ T)
    (hc : 809+84*T ≤ c) (hmax : c < 893+84*T)
    (ht : t+9 ≤ T) :
    let D := 84*T+96
    let b := 800+84*t
    D % 12 = 0 ∧ D+14 < 120+84*T ∧ D < c ∧
      b+26 ≤ c ∧ b+25 ≤ D := by
  dsimp; omega

theorem lower_bound {f : Nat → Nat} {l p n D B : Nat}
    (hp : 0 < p) (hper : PeriodicFrom f l p) (hn : B ≤ n)
    (hlate : ∀ a ≤ D, a%12=0 → f (n+a) ≠ f (n+a+14))
    (hearly : ∀ u < B, ∃ a, a ≤ D ∧ a%12=0 ∧ f (u+a)=f (u+a+14)) :
    B < l+p := by
  by_cases h : B < l+p
  · exact h
  · exfalso
    have hB : l+p ≤ B := by omega
    obtain ⟨u,hu,hu',hgrid⟩ := transport_grid hp hper (by omega : l ≤ n) hlate
    obtain ⟨a,ha,hm,he⟩ := hearly u (by omega)
    exact hgrid a ha hm he

#print axioms periodMul
#print axioms transport_grid
#print axioms grid_ceiling
#print axioms hit_gap
#print axioms parameters
#print axioms lower_bound
end MovingSeams87
