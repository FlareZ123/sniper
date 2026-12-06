import Std

namespace DistinctLaneFast8

-- The carry-quota and residue algorithms concern one lane's exact grouping
-- certificate from A11; every source prefix mass is nondecreasing.
def MonoMass (S : Int → Int) : Prop := ∀ j k, 0≤j → j≤k → S j≤S k

def OutStep (K : Int) (S : Int → Int) (t : Int) (R : Int → Int → Prop)
    (k f : Int) : Prop :=
  0≤k ∧ 0≤f ∧ ∃ j a, R j a ∧ j≤k ∧ a≤f ∧ S k-S j≤t+K*(f-a)

def Down (R : Int → Int → Prop) : Prop :=
  ∀ j f, R j f → ∀ k, 0≤k → k≤j → R k f

def Pos (R : Int → Int → Prop) : Prop := ∀ j f, R j f → 0≤j ∧ 0≤f

theorem out_down (K : Int) (S : Int → Int) (t : Int) (R : Int → Int → Prop)
    (hK : 0≤K) (ht : 0≤t) (hS : MonoMass S) (hD : Down R) (hP : Pos R) :
    Down (OutStep K S t R) := by
  intro k f H k' hk' hkk'
  obtain ⟨hk,hf,j,a,hr,hjk,haf,hcap⟩ := H
  have hj := (hP j a hr).1
  refine ⟨hk',hf,?_⟩
  by_cases h : j≤k'
  · have hs := hS k' k hk' hkk'
    exact ⟨j,a,hr,h,haf,by omega⟩
  · have hm := Int.mul_nonneg hK (show 0≤f-a by omega)
    exact ⟨k',a,hD j a hr k' hk' (by omega),by omega,haf,by omega⟩

-- Exact maxima, including absence. Bounds include a finite source cutoff.
def MaxRep (L : Int) (R : Int → Int → Prop) (M : Int → Option Int) : Prop :=
  ∀ j a, R j a ↔ ∃ m, M a=some m ∧ 0≤j ∧ j≤m ∧ m≤L ∧ 0≤a

theorem out_step_max (K : Int) (S : Int → Int) (L t k f : Int)
    (R : Int → Int → Prop) (M : Int → Option Int) (hK : 0≤K) (ht : 0≤t)
    (hS : MonoMass S) (hM : MaxRep L R M) (hValid : ∀ a m, M a=some m → 0≤m ∧ m≤L ∧ 0≤a) :
    OutStep K S t R k f ↔ 0≤k ∧ 0≤f ∧
      ∃ a m, M a=some m ∧ a≤f ∧ S k≤S m+t+K*(f-a) := by
  constructor
  · rintro ⟨hk,hf,j,a,hr,hjk,haf,hcap⟩
    obtain ⟨m,hm,hj,hjm,hmL,ha⟩ := (hM j a).mp hr
    have hs := hS j m hj hjm
    exact ⟨hk,hf,a,m,hm,haf,by omega⟩
  · rintro ⟨hk,hf,a,m,hm,haf,hcap⟩
    obtain ⟨hm0,hmL,ha⟩ := hValid a m hm
    refine ⟨hk,hf,?_⟩
    by_cases h : m≤k
    · exact ⟨m,a,(hM m a).mpr ⟨m,hm,hm0,by omega,hmL,ha⟩,h,haf,by omega⟩
    · have hmul := Int.mul_nonneg hK (show 0≤f-a by omega)
      exact ⟨k,a,(hM k a).mpr ⟨m,hm,hk,by omega,hmL,ha⟩,by omega,haf,by omega⟩

theorem out_cost_identity (K : Int) (S : Int → Int) (t k f m a : Int) :
    S k≤S m+t+K*(f-a) ↔ S k≤t+K*f+(S m-K*a) := by
  rw [Int.mul_sub]; omega

-- For the prefix maximum of S(M[a])-K*a, testing just its attained
-- maximum is equivalent to the original existential transition.
theorem out_sweep (K : Int) (S : Int → Int) (L t k f C : Int)
    (R : Int → Int → Prop) (M : Int → Option Int) (hK : 0≤K) (ht : 0≤t)
    (hS : MonoMass S) (hM : MaxRep L R M) (hValid : ∀ a m, M a=some m → 0≤m ∧ m≤L ∧ 0≤a)
    (hAttain : ∃ a m, M a=some m ∧ a≤f ∧ C=S m-K*a)
    (hMax : ∀ a m, M a=some m → a≤f → S m-K*a≤C) :
    OutStep K S t R k f ↔ 0≤k ∧ 0≤f ∧ S k≤t+K*f+C := by
  rw [out_step_max K S L t k f R M hK ht hS hM hValid]
  constructor
  · rintro ⟨hk,hf,a,m,hm,haf,hcap⟩
    have hb := (out_cost_identity K S t k f m a).mp hcap
    have hc := hMax a m hm haf
    exact ⟨hk,hf,by omega⟩
  · rintro ⟨hk,hf,hcap⟩
    obtain ⟨a,m,hm,haf,hc⟩ := hAttain
    exact ⟨hk,hf,a,m,hm,haf,(out_cost_identity K S t k f m a).mpr (by omega)⟩

-- For an exact incoming quota, the mass congruence at the new prefix and
-- monotonicity of the source/incoming indices characterize a transition.
def Cong (K x y : Int) : Prop := ∃ z, x=y+K*z

def InInv (K : Int) (S : Int → Int) (T : Int) (R : Int → Int → Prop) : Prop :=
  ∀ j a, R j a → 0≤j ∧ 0≤a ∧ Cong K (S j+a) T

def InStep (K : Int) (S : Int → Int) (t : Int) (R : Int → Int → Prop)
    (k c : Int) : Prop :=
  0≤k ∧ 0≤c ∧ ∃ j a f, R j a ∧ j≤k ∧ a≤c ∧ 0≤f ∧ S k-S j+c-a=t+K*f

theorem in_step_iff (K : Int) (S : Int → Int) (T t k c : Int)
    (R : Int → Int → Prop) (hK : 0<K) (ht : 0≤t ∧ t<K) (hS : MonoMass S)
    (hI : InInv K S T R) :
    InStep K S t R k c ↔ 0≤k ∧ 0≤c ∧ Cong K (S k+c) (T+t) ∧
      ∃ j a, R j a ∧ j≤k ∧ a≤c := by
  constructor
  · rintro ⟨hk,hc,j,a,f,hr,hjk,hac,hf,he⟩
    obtain ⟨hj,ha,z,hz⟩ := hI j a hr
    refine ⟨hk,hc,⟨z+f,?_⟩,j,a,hr,hjk,hac⟩
    rw [Int.mul_add];omega
  · rintro ⟨hk,hc,⟨z,hz⟩,j,a,hr,hjk,hac⟩
    obtain ⟨hj,ha,b,hb⟩ := hI j a hr
    have hs := hS j k hj hjk
    have he : S k-S j+c-a=t+K*(z-b) := by rw [Int.mul_sub];omega
    have hf : 0≤z-b := by
      by_cases h : 0≤z-b
      · exact h
      · have hm := Int.mul_le_mul_of_nonneg_left (show z-b≤-1 by omega) (by omega : 0≤K)
        rw [Int.mul_neg,Int.mul_one] at hm
        omega
    exact ⟨hk,hc,j,a,z-b,hr,hjk,hac,hf,he⟩

-- A prefix minimum over the exact incoming-budget minima suffices to
-- test every later index in the appropriate residue bucket.
theorem in_sweep (K : Int) (S : Int → Int) (T t k c J : Int)
    (R : Int → Int → Prop) (hK : 0<K) (ht : 0≤t ∧ t<K) (hS : MonoMass S)
    (hI : InInv K S T R) (hAttain : ∃ a, R J a ∧ a≤c)
    (hMin : ∀ j a, R j a → a≤c → J≤j) :
    InStep K S t R k c ↔ 0≤k ∧ 0≤c ∧ Cong K (S k+c) (T+t) ∧ J≤k := by
  rw [in_step_iff K S T t k c R hK ht hS hI]
  constructor
  · rintro ⟨hk,hc,hr,j,a,h,hle,ha⟩
    have hm := hMin j a h ha
    exact ⟨hk,hc,hr,by omega⟩
  · rintro ⟨hk,hc,hr,hle⟩
    obtain ⟨a,h,ha⟩ := hAttain
    exact ⟨hk,hc,hr,J,a,h,hle,ha⟩

-- Residue sweep: decomposing the cumulative incoming cost K*z+r.
def Wrap (r s : Int) : Int := if s<r then 1 else 0

def Delta (K r s : Int) : Int := s-r+K*Wrap r s

theorem residue_delta (K r s : Int) (hK : 0<K) (hr : 0≤r ∧ r<K) (hs : 0≤s ∧ s<K) :
    Delta K r s=(s-r)%K := by
  unfold Delta Wrap
  by_cases h : s<r
  · rw [ite_eq_left h,Int.mul_one]
    have he : s-r+K=(s-r)+K*1 := by omega
    have hmod : (s-r+K)%K=s-r+K := Int.emod_eq_of_lt (by omega) (by omega)
    have hsame : (s-r+K)%K=(s-r)%K := by simp
    omega
  · rw [ite_eq_right h,Int.mul_zero,Int.add_zero]
    exact (Int.emod_eq_of_lt (by omega) (by omega)).symm

theorem residue_cost_identity (K z r s : Int) :
    K*z+r+Delta K r s=K*(z+Wrap r s)+s := by
  unfold Delta
  rw [Int.mul_add];omega

theorem lex_min_wrap (z0 r0 z r s : Int) (hz : z0≤z)
    (hr : z0=z → r0≤r) : z0+Wrap r0 s≤z+Wrap r s := by
  unfold Wrap
  by_cases h : z0=z
  · have hr' := hr h
    by_cases h0 : s<r0
    · have h1 : s<r := by omega
      rw [ite_eq_left h0,ite_eq_left h1];omega
    · rw [ite_eq_right h0]
      split <;> omega
  · split <;> split <;> omega

theorem lex_sweep_exact (R : Int → Int → Prop) (z0 r0 s : Int)
    (hAttain : R z0 r0)
    (hMin : ∀ z r, R z r → z0≤z ∧ (z0=z → r0≤r)) :
    R z0 r0 ∧ ∀ z r, R z r → z0+Wrap r0 s≤z+Wrap r s := by
  exact ⟨hAttain,fun z r h => lex_min_wrap z0 r0 z r s (hMin z r h).1 (hMin z r h).2⟩

#print axioms out_down
#print axioms out_step_max
#print axioms out_sweep
#print axioms in_step_iff
#print axioms in_sweep
#print axioms residue_delta
#print axioms residue_cost_identity
#print axioms lex_sweep_exact

-- Cyclic quota interval contraction: no K^s-sized integer is needed.
def QLo (K C lo d : Int) : Int := max 0 ((lo+d+K-1)/K)
def QHi (K C hi d : Int) : Int := min C ((hi+d)/K)

theorem quota_contains (K C lo hi d a b : Int) (hK : 0<K)
    (ha : lo≤a ∧ a≤hi) (hb : 0≤b ∧ b≤C) (he : K*b=a+d) :
    QLo K C lo d≤b ∧ b≤QHi K C hi d := by
  unfold QLo QHi
  rw [Int.max_le,Int.ediv_le_iff_le_mul hK,Int.le_min,Int.le_ediv_iff_mul_le hK]
  rw [Int.mul_comm b K]
  exact ⟨⟨hb.1,by omega⟩,hb.2,by omega⟩

theorem quota_contract (K C lo hi d : Int) (hK : 0<K) :
    K*(QHi K C hi d-QLo K C lo d)≤hi-lo := by
  let l := QLo K C lo d
  let h := QHi K C hi d
  have hl : (lo+d+K-1)/K≤l := by dsimp [l,QLo];omega
  have hh : h≤(hi+d)/K := by dsimp [h,QHi];omega
  have hl' := (Int.ediv_le_iff_le_mul hK).mp hl
  have hh' := (Int.le_ediv_iff_mul_le hK).mp hh
  change K*(h-l)≤hi-lo
  rw [Int.mul_sub,Int.mul_comm K h,Int.mul_comm K l]
  omega

#print axioms quota_contains
#print axioms quota_contract

end DistinctLaneFast8
