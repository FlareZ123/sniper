import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
set_option maxSynthPendingDepth 100
set_option synthInstance.maxHeartbeats 10000000

namespace ArchdeaconTenA2

def extra (b c d e f g h i j : Nat) : Nat :=
  160*b + 440*c + 520*d + 640*e + 680*f + 760*g + 800*h + 840*i + 880*j

def number (b c d e f g h i j : Nat) : Nat := b+c+d+e+f+g+h+i+j

def planarSum (b c d e f g h i j : Nat) : Nat :=
  82*(10-number b c d e f g h i j) + 90*b + 56*c + 84*d + 90*e + 80*f + 84*g + 86*h + 88*i + 90*j

def costSum (b c d e f g h i j : Nat) : Nat :=
  10*(10-number b c d e f g h i j) + 18*b + 20*d + 26*e + 20*f + 24*g + 26*h + 28*i + 30*j

def possible (b c d e f g h i j : Nat) : Prop :=
  (b=0 ∧ c=0 ∧ d=1 ∧ e=0 ∧ f=0 ∧ g=0 ∧ h=0 ∧ i=0 ∧ j=0) ∨
  (b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 ∧ g=0 ∧ h=0 ∧ i=0 ∧ j=1) ∨
  (b=0 ∧ c=2 ∧ d=0 ∧ e=0 ∧ f=0 ∧ g=0 ∧ h=0 ∧ i=0 ∧ j=0)

instance (b c d e f g h i j : Nat) : Decidable (possible b c d e f g h i j) := by
  unfold possible
  infer_instance

-- A finite arithmetic certificate only; the rotation-system census is separate.
theorem bounded_cases : ∀ (b : Fin 6) (c : Fin 3) (d e f g h i j : Fin 2),
    number b c d e f g h i j ≤ 10 → extra b c d e f g h i j ≤ 880 →
    planarSum b c d e f g h i j % 6 = 0 → costSum b c d e f g h i j % 5 = 0 →
    (3440 + extra b c d e f g h i j) % 3 = 0 → possible b c d e f g h i j := by
  decide

theorem ten_profiles (b c d e f g h i j : Nat)
    (hn : number b c d e f g h i j ≤ 10)
    (hs : extra b c d e f g h i j ≤ 880)
    (hp : planarSum b c d e f g h i j % 6 = 0)
    (hc : costSum b c d e f g h i j % 5 = 0)
    (ht : (3440 + extra b c d e f g h i j) % 3 = 0) :
    possible b c d e f g h i j := by
  have hb : b < 6 := by unfold extra at hs; omega
  have hc' : c < 3 := by unfold extra at hs; omega
  have hd : d < 2 := by unfold extra at hs; omega
  have he : e < 2 := by unfold extra at hs; omega
  have hf : f < 2 := by unfold extra at hs; omega
  have hg : g < 2 := by unfold extra at hs; omega
  have hh : h < 2 := by unfold extra at hs; omega
  have hi : i < 2 := by unfold extra at hs; omega
  have hj : j < 2 := by unfold extra at hs; omega
  exact bounded_cases ⟨b,hb⟩ ⟨c,hc'⟩ ⟨d,hd⟩ ⟨e,he⟩ ⟨f,hf⟩ ⟨g,hg⟩ ⟨h,hh⟩ ⟨i,hi⟩ ⟨j,hj⟩ hn hs hp hc ht

-- The cost-chain bounds for the exact nine-point census through 1224.
theorem cost_caps (p8 c8 p9 c9 c7 c6 : Nat)
    (h8p : p8 ≤ 56) (h9p : p9 ≤ 100)
    (h8s : 672 + 30*c8 ≤ 272 + 16*p8)
    (h9s : 3024 + 60*c9 ≤ 1224 + 40*p9)
    (h7 : 8*c7 ≤ 3*c8) (h6 : 7*c6 ≤ 2*c7) :
    c8 ≤ 16 ∧ c9 ≤ 36 ∧ c7 ≤ 6 ∧ c6 ≤ 1 := by omega

#print axioms bounded_cases
#print axioms ten_profiles
#print axioms cost_caps
end ArchdeaconTenA2
