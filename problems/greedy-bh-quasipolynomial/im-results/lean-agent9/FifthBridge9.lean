import GreedyCore9
import FifthExclusion9
import FifthCover09
import FifthCover19
import FifthCover29
import FifthCover39
import FifthCover49
import FifthCover59

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

namespace GreedyBh9

def W2 (h : Int) := h+1
def W3 (h : Int) := h*W2 h+1
def W4 (n : Int) (r : Nat) := A n r*W3 (H n r)-B n r*W2 (H n r)+C n r
def weights4 (n : Int) (r : Nat) := [W4 n r,W3 (H n r),W2 (H n r),1]
def target5 (n : Int) (r : Nat) := Q n r*W4 n r + I n r*W3 (H n r) + J n r*W2 (H n r)+K n r

def Canonical (h A B C a b c : Int) : Prop :=
  0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ c ≤ h ∧
  (b < h ∨ (b = h ∧ c = 0)) ∧
  (a < A-1 ∨ (a = A-1 ∧ (b < h-B ∨ (b = h-B ∧ c ≤ C))))
def LexLess (a b c i j k : Int) : Prop :=
  a < i ∨ (a = i ∧ (b < j ∨ (b = j ∧ c < k)))

-- Residue identities and uniform lower and upper bounds needed below.
theorem residue_params (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) :
  6 ≤ H n r ∧ A n r = B n r+1 ∧ B n r+C n r = H n r ∧
  0 ≤ C n r ∧ 2*C n r ≤ H n r ∧ 0 ≤ B n r ∧ 2*B n r ≤ H n r+1 ∧
  H n r+2 ≤ 2*A n r ∧ 0 ≤ Q n r-1 ∧ H n r < 2*Q n r ∧
  0 ≤ I n r ∧ I n r < A n r-1 ∧ 0 ≤ J n r ∧ J n r < H n r ∧
  0 ≤ K n r ∧ K n r ≤ H n r := by
  rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [H,A,B,C,Q,I,J,K,qoff,ioff,joff,kslope,koff] <;> omega

theorem target_canonical (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) :
  Canonical (H n r) (A n r) (B n r) (C n r) (I n r) (J n r) (K n r) := by
  have p := residue_params n r hn hr
  unfold Canonical; omega

theorem W4_canonical (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) :
  W4 n r = (A n r-1)*W3 (H n r)+(H n r-B n r)*W2 (H n r)+C n r+1 := by
  unfold W4 W3
  grind

theorem W4_closed (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) :
  W4 n r = A n r * (H n r)^2 + (H n r+C n r+1) := by
  have p := residue_params n r hn hr
  unfold W4 W3 W2
  grind

theorem weight_bounds (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) :
  0 < W2 (H n r) ∧ W2 (H n r) < W3 (H n r) ∧ W3 (H n r) < W4 n r ∧
  1 ≤ W2 (H n r) := by
  have p := residue_params n r hn hr
  have f := W4_canonical n r hn hr
  have h2 : 1 ≤ W2 (H n r) := by unfold W2; omega
  have h3 : W2 (H n r) < W3 (H n r) := by
    have hp := Int.mul_nonneg (show 0 ≤ H n r-1 by omega) (show 0 ≤ W2 (H n r) by omega)
    rw [Int.sub_mul, Int.one_mul] at hp
    unfold W3; omega
  have ha := Int.mul_nonneg (show 0 ≤ A n r-2 by omega) (show 0 ≤ W3 (H n r) by omega)
  rw [Int.sub_mul] at ha f
  have hb := Int.mul_nonneg (show 0 ≤ H n r-B n r by omega) (show 0 ≤ W2 (H n r) by omega)
  omega

theorem all_weights_bounded (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) :
  0 ≤ W4 n r ∧ ∀ w ∈ weights4 n r, 0 ≤ w ∧ w ≤ W4 n r := by
  have p := weight_bounds n r hn hr
  constructor
  · omega
  · intro w hw
    simp [weights4] at hw
    rcases hw with rfl|rfl|rfl|rfl <;> omega

theorem layer_cover (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) (a b c : Int)
    (hc : Canonical (H n r) (A n r) (B n r) (C n r) a b c) :
    ∃ s u v : Int, Good (H n r) (Q n r-1) (A n r) (B n r) (C n r) a b c s u v := by
  rcases hc with ⟨ha,hb,hc,hd,he,hf⟩
  rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl
  · exact layer0 n a b c hn ha hb hc hd he hf
  · exact layer1 n a b c hn ha hb hc hd he hf
  · exact layer2 n a b c hn ha hb hc hd he hf
  · exact layer3 n a b c hn ha hb hc hd he hf
  · exact layer4 n a b c hn ha hb hc hd he hf
  · exact layer5 n a b c hn ha hb hc hd he hf

theorem prefix_cover (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) (a b c : Int)
    (hc : Canonical (H n r) (A n r) (B n r) (C n r) a b c)
    (hl : LexLess a b c (I n r) (J n r) (K n r)) :
    ∃ s u v : Int, Good (H n r) (Q n r) (A n r) (B n r) (C n r) a b c s u v := by
  rcases hc with ⟨ha,hb,hc,hd,he,hf⟩
  rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl
  · apply prefix0 n a b c hn ha hb hc hd he hf
    simpa [LexLess,I,J,K,ioff,joff,kslope,koff] using hl
  · apply prefix1 n a b c hn ha hb hc hd he hf
    simpa [LexLess,I,J,K,ioff,joff,kslope,koff] using hl
  · apply prefix2 n a b c hn ha hb hc hd he hf
    simpa [LexLess,I,J,K,ioff,joff,kslope,koff] using hl
  · apply prefix3 n a b c hn ha hb hc hd he hf
    simpa [LexLess,I,J,K,ioff,joff,kslope,koff] using hl
  · apply prefix4 n a b c hn ha hb hc hd he hf
    simpa [LexLess,I,J,K,ioff,joff,kslope,koff] using hl
  · apply prefix5 n a b c hn ha hb hc hd he hf
    simpa [LexLess,I,J,K,ioff,joff,kslope,koff] using hl

theorem good_shift (h d d' A B C a b c s u v : Int) (hd : 0 ≤ d' ∧ d' ≤ d)
    (hg : Good h d A B C a b c s u v) : Good h d' A B C a b c s u v := by
  unfold Good at *; omega

theorem good_budget (h d A B C a b c s u v : Int) (hg : Good h d A B C a b c s u v) :
  let e := [d+s,a-A*s+u,b+B*s-h*u+v,c-C*s-u-(h+1)*v]
  pos e ≤ h ∧ neg e ≤ h-1 := by
  unfold Good at hg
  simp [pos,neg]; omega

theorem good_forbidden (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6)
    (d a b c s u v : Int) (hg : Good (H n r) d (A n r) (B n r) (C n r) a b c s u v) :
    Forbidden (H n r) (weights4 n r) (d*W4 n r+a*W3 (H n r)+b*W2 (H n r)+c) := by
  have p := residue_params n r hn hr
  have hb := good_budget _ _ _ _ _ _ _ _ _ _ _ hg
  refine ⟨1,[d+s,a-A n r*s+u,b+B n r*s-H n r*u+v,c-C n r*s-u-(H n r+1)*v],by omega,by omega,by simp [weights4],hb.1,hb.2,?_⟩
  simp [dot,weights4,W4,W3,W2]; grind

#print axioms good_forbidden
#print axioms layer_cover
#print axioms prefix_cover
-- Lexicographic order is exact for mixed-radix quotient/remainder pairs.
theorem pair_lex (w a b i j : Int) (hw : 0 < w)
    (hb : 0 ≤ b ∧ b < w) (hj : 0 ≤ j ∧ j < w) :
    a*w+b < i*w+j ↔ a < i ∨ (a=i ∧ b<j) := by
  constructor
  · intro h
    by_cases hai : a<i
    · exact Or.inl hai
    · right
      by_cases he : a=i
      · subst i; exact ⟨rfl,by omega⟩
      · have hm := Int.mul_le_mul_of_nonneg_right (show i+1 ≤ a by omega) (show 0 ≤ w by omega)
        rw [Int.add_mul,Int.one_mul] at hm
        omega
  · intro h
    rcases h with h | ⟨rfl,h⟩
    · have hm := Int.mul_le_mul_of_nonneg_right (show a+1 ≤ i by omega) (show 0 ≤ w by omega)
      rw [Int.add_mul,Int.one_mul] at hm
      omega
    · omega

theorem canonical_remainders (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6)
    (a b c : Int) (ha0 : 0 ≤ a) (hb0 : 0 ≤ b) (hc0 : 0 ≤ c)
    (hc1 : c < W2 (H n r)) (hb1 : b*W2 (H n r)+c < W3 (H n r))
    (ha1 : a*W3 (H n r)+(b*W2 (H n r)+c) < W4 n r) :
    Canonical (H n r) (A n r) (B n r) (C n r) a b c := by
  have p := residue_params n r hn hr
  have w := weight_bounds n r hn hr
  have w2 : W2 (H n r) = H n r+1 := rfl
  have w3 : W3 (H n r) = H n r*W2 (H n r)+1 := rfl
  have w4 := W4_canonical n r hn hr
  have hbl := (pair_lex (W2 (H n r)) b c (H n r) 1 w.1 ⟨hc0,hc1⟩ (by omega)).mp (by omega)
  have htmp0 := Int.mul_nonneg (show 0 ≤ b by omega) (show 0 ≤ W2 (H n r) by omega)
  have htmp1 := Int.mul_nonneg (show 0 ≤ H n r-B n r by omega) (show 0 ≤ W2 (H n r) by omega)
  have htmp2 := Int.mul_le_mul_of_nonneg_right (show H n r-B n r+1 ≤ H n r by omega) (show 0 ≤ W2 (H n r) by omega)
  rw [Int.add_mul,Int.one_mul] at htmp2
  have hcut : (H n r-B n r)*W2 (H n r)+C n r+1 < W3 (H n r) := by omega
  have hal := (pair_lex (W3 (H n r)) a (b*W2 (H n r)+c) (A n r-1)
    ((H n r-B n r)*W2 (H n r)+C n r+1) (by omega) ⟨by omega,hb1⟩ ⟨by omega,hcut⟩).mp (by omega)
  refine ⟨ha0,hb0,hc0,by omega,by omega,?_⟩
  rcases hal with hal|⟨hal,ht⟩
  · exact Or.inl hal
  · right; refine ⟨hal,?_⟩
    have hb' := (pair_lex (W2 (H n r)) b c (H n r-B n r) (C n r+1) w.1 ⟨hc0,hc1⟩ (by omega)).mp (by omega)
    omega

theorem canonical_value (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) (a b c : Int)
    (hc : Canonical (H n r) (A n r) (B n r) (C n r) a b c) :
    0 ≤ b*W2 (H n r)+c ∧ b*W2 (H n r)+c < W3 (H n r) ∧
    0 ≤ a*W3 (H n r)+(b*W2 (H n r)+c) ∧
    a*W3 (H n r)+(b*W2 (H n r)+c) < W4 n r := by
  have p := residue_params n r hn hr
  have w := weight_bounds n r hn hr
  have w2 : W2 (H n r) = H n r+1 := rfl
  have w3 : W3 (H n r) = H n r*W2 (H n r)+1 := rfl
  have w4 := W4_canonical n r hn hr
  rcases hc with ⟨ha0,hb0,hc0,hc1,hbl,hal⟩
  have hb' := (pair_lex (W2 (H n r)) b c (H n r) 1 w.1 ⟨hc0,by omega⟩ (by omega)).mpr (by omega)
  have hb1 : b*W2 (H n r)+c < W3 (H n r) := by omega
  have htmp0 := Int.mul_nonneg hb0 (show 0 ≤ W2 (H n r) by omega)
  have htmpa := Int.mul_nonneg ha0 (show 0 ≤ W3 (H n r) by omega)
  have htmp1 := Int.mul_nonneg (show 0 ≤ H n r-B n r by omega) (show 0 ≤ W2 (H n r) by omega)
  have htmp2 := Int.mul_le_mul_of_nonneg_right (show H n r-B n r+1 ≤ H n r by omega) (show 0 ≤ W2 (H n r) by omega)
  rw [Int.add_mul,Int.one_mul] at htmp2
  have hcut : (H n r-B n r)*W2 (H n r)+C n r+1 < W3 (H n r) := by omega
  have hal' : a < A n r-1 ∨ (a=A n r-1 ∧ b*W2 (H n r)+c < (H n r-B n r)*W2 (H n r)+(C n r+1)) := by
    rcases hal with hal|⟨hal,hbl'⟩
    · exact Or.inl hal
    · right; exact ⟨hal,(pair_lex (W2 (H n r)) b c (H n r-B n r) (C n r+1) w.1 ⟨hc0,by omega⟩ (by omega)).mpr (by omega)⟩
  have ha' := (pair_lex (W3 (H n r)) a (b*W2 (H n r)+c) (A n r-1)
    ((H n r-B n r)*W2 (H n r)+C n r+1) (by omega) ⟨by omega,hb1⟩ ⟨by omega,hcut⟩).mpr (by omega)
  omega

theorem canonical_decomposition (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) (x : Int) (hx : 0 ≤ x) :
    ∃ d a b c : Int, 0 ≤ d ∧ Canonical (H n r) (A n r) (B n r) (C n r) a b c ∧
      x = d*W4 n r+a*W3 (H n r)+b*W2 (H n r)+c := by
  have w := weight_bounds n r hn hr
  let d := x / W4 n r
  let t := x % W4 n r
  let a := t / W3 (H n r)
  let u := t % W3 (H n r)
  let b := u / W2 (H n r)
  let c := u % W2 (H n r)
  have e0 : d*W4 n r+t=x := Int.ediv_mul_add_emod _ _
  have e1 : a*W3 (H n r)+u=t := Int.ediv_mul_add_emod _ _
  have e2 : b*W2 (H n r)+c=u := Int.ediv_mul_add_emod _ _
  have ht0 : 0 ≤ t := Int.emod_nonneg _ (by omega)
  have ht1 : t < W4 n r := Int.emod_lt_of_pos _ (by omega)
  have hu0 : 0 ≤ u := Int.emod_nonneg _ (by omega)
  have hu1 : u < W3 (H n r) := Int.emod_lt_of_pos _ (by omega)
  have hc0 : 0 ≤ c := Int.emod_nonneg _ (by omega)
  have hc1 : c < W2 (H n r) := Int.emod_lt_of_pos _ (by omega)
  have hd0 : 0 ≤ d := Int.ediv_nonneg hx (by omega)
  have ha0 : 0 ≤ a := Int.ediv_nonneg ht0 (by omega)
  have hb0 : 0 ≤ b := Int.ediv_nonneg hu0 (by omega)
  exact ⟨d,a,b,c,hd0,canonical_remainders n r hn hr a b c ha0 hb0 hc0 hc1 (by omega) (by omega),by omega⟩

theorem canonical_lex_target (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) (d a b c : Int)
    (hc : Canonical (H n r) (A n r) (B n r) (C n r) a b c)
    (hx : d*W4 n r+a*W3 (H n r)+b*W2 (H n r)+c < target5 n r) :
    d < Q n r ∨ (d=Q n r ∧ LexLess a b c (I n r) (J n r) (K n r)) := by
  have p := residue_params n r hn hr
  have w := weight_bounds n r hn hr
  have hb := canonical_value n r hn hr a b c hc
  have ht := canonical_value n r hn hr (I n r) (J n r) (K n r) (target_canonical n r hn hr)
  unfold target5 at hx
  have h0 := (pair_lex (W4 n r) d (a*W3 (H n r)+(b*W2 (H n r)+c)) (Q n r)
    (I n r*W3 (H n r)+(J n r*W2 (H n r)+K n r)) (by omega) ⟨hb.2.2.1,hb.2.2.2⟩ ⟨ht.2.2.1,ht.2.2.2⟩).mp (by omega)
  rcases h0 with h0|⟨hd,h0⟩
  · exact Or.inl h0
  · right; refine ⟨hd,?_⟩
    have h1 := (pair_lex (W3 (H n r)) a (b*W2 (H n r)+c) (I n r)
      (J n r*W2 (H n r)+K n r) (by omega) ⟨hb.1,hb.2.1⟩ ⟨ht.1,ht.2.1⟩).mp h0
    unfold LexLess
    rcases h1 with h1|⟨ha,h1⟩
    · exact Or.inl h1
    · right; refine ⟨ha,?_⟩
      have w2 : W2 (H n r) = H n r+1 := rfl
      exact (pair_lex (W2 (H n r)) b c (J n r) (K n r) w.1 ⟨hc.2.2.1,by have hh := hc.2.2.2.1; omega⟩ ⟨by omega,by omega⟩).mp h1

theorem all_below_forbidden (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) (x : Int)
    (hx : 0 ≤ x ∧ x < target5 n r) : Forbidden (H n r) (weights4 n r) x := by
  obtain ⟨d,a,b,c,hd,hc,rfl⟩ := canonical_decomposition n r hn hr x hx.1
  have hl := canonical_lex_target n r hn hr d a b c hc hx.2
  rcases hl with hlt | ⟨heq,hlt⟩
  · obtain ⟨s,u,v,hg⟩ := layer_cover n r hn hr a b c hc
    exact good_forbidden n r hn hr d a b c s u v (good_shift _ _ _ _ _ _ _ _ _ _ _ _ (by omega) hg)
  · subst d
    obtain ⟨s,u,v,hg⟩ := prefix_cover n r hn hr a b c hc hlt
    exact good_forbidden n r hn hr _ _ _ _ _ _ _ hg

#print axioms canonical_decomposition
#print axioms all_below_forbidden
end GreedyBh9
