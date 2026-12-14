import Std

namespace ContinuantWord34

private theorem digit_unique (w z p q r : Int)
    (hp : 0 < p) (hq : 0 ≤ q) (hqp : q < p)
    (hr : 0 ≤ r) (hrp : r < p)
    (h : w*p-q = z*p-r) : w=z := by
  by_cases hwz : w ≤ z
  · by_cases he : w=z
    · exact he
    · have hstep : w+1 ≤ z := by omega
      have hm := Int.mul_le_mul_of_nonneg_right hstep (Int.le_of_lt hp)
      grind
  · have hstep : z+1 ≤ w := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hstep (Int.le_of_lt hp)
    grind

def pair : List Nat → Int × Int
  | [] => (1,0)
  | w::ws => let p := pair ws; ((w:Int)*p.1-p.2,p.1)

def valid (ws : List Nat) : Prop := ∀ w ∈ ws, 2 ≤ w

theorem pair_positive (ws : List Nat) (hv : valid ws) :
    0 ≤ (pair ws).2 ∧ (pair ws).2 < (pair ws).1 := by
  induction ws with
  | nil => simp [pair]
  | cons w ws ih =>
    have hw : 2 ≤ w := hv w (by simp)
    have ht : valid ws := by
      intro v hmem
      exact hv v (by simp [hmem])
    have hp := ih ht
    simp only [pair]
    have hp0 : 0 ≤ (pair ws).1 := by omega
    have hwi : (2:Int) ≤ (w:Int) := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hwi hp0
    constructor <;> grind

theorem pair_nonempty (w : Nat) (ws : List Nat) (hv : valid (w::ws)) :
    1 < (pair (w::ws)).1 := by
  have hw : 2 ≤ w := hv w (by simp)
  have ht : valid ws := by
    intro v hmem
    exact hv v (by simp [hmem])
  have hp := pair_positive ws ht
  have hp0 : 0 ≤ (pair ws).1 := by omega
  have hwi : (2:Int) ≤ (w:Int) := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hwi hp0
  simp only [pair]
  grind

theorem pair_injective (as bs : List Nat) (ha : valid as) (hb : valid bs)
    (he : pair as = pair bs) : as=bs := by
  induction as generalizing bs with
  | nil =>
    cases bs with
    | nil => rfl
    | cons w ws =>
      have hn := pair_nonempty w ws hb
      simp only [pair] at he
      have hfirst := congrArg Prod.fst he
      simp only [pair] at hn
      omega
  | cons w ws ih =>
    cases bs with
    | nil =>
      have hn := pair_nonempty w ws ha
      have hfirst := congrArg Prod.fst he
      simp only [pair] at hfirst hn
      omega
    | cons z zs =>
      have hat : valid ws := by
        intro v hmem
        exact ha v (by simp [hmem])
      have hbt : valid zs := by
        intro v hmem
        exact hb v (by simp [hmem])
      have hp := pair_positive ws hat
      have hq := pair_positive zs hbt
      have hfirst := congrArg Prod.fst he
      have hsecond := congrArg Prod.snd he
      simp only [pair] at hfirst hsecond
      have hwz : (w:Int)=(z:Int) := by
        apply digit_unique (w:Int) (z:Int) (pair ws).1 (pair ws).2 (pair zs).2
        · omega
        · exact hp.1
        · exact hp.2
        · exact hq.1
        · omega
        · grind
      have hwzNat : w=z := by omega
      have htail : pair ws=pair zs := by
        apply Prod.ext
        · exact hsecond
        · grind
      have hws := ih zs hat hbt htail
      simp [hwzNat,hws]

theorem pair_coprime (ws : List Nat) : Int.gcd (pair ws).1 (pair ws).2 = 1 := by
  induction ws with
  | nil => simp [pair]
  | cons w ws ih =>
    simp only [pair, Int.gcd_mul_right_sub_left]
    simpa only [Int.gcd_comm] using ih

-- Natural left-to-right word order: after appending w the current pair
-- (K_i,K_(i-1)) changes to (w*K_i-K_(i-1),K_i).
def wordPair (ws : List Nat) : Int × Int := pair ws.reverse

theorem wordPair_empty : wordPair [] = (1,0) := rfl

theorem wordPair_append (ws : List Nat) (w : Nat) :
    wordPair (ws++[w]) =
      ((w:Int)*(wordPair ws).1-(wordPair ws).2,(wordPair ws).1) := by
  simp [wordPair, List.reverse_append, pair]

theorem wordPair_injective (as bs : List Nat) (ha : valid as) (hb : valid bs)
    (he : wordPair as = wordPair bs) : as=bs := by
  have har : valid as.reverse := by
    intro w hmem
    exact ha w (by simpa using hmem)
  have hbr : valid bs.reverse := by
    intro w hmem
    exact hb w (by simpa using hmem)
  have hr := pair_injective as.reverse bs.reverse har hbr he
  have hrr := congrArg List.reverse hr
  simpa using hrr

theorem wordPair_coprime (ws : List Nat) :
    Int.gcd (wordPair ws).1 (wordPair ws).2 = 1 := pair_coprime ws.reverse

#print axioms pair_positive
#print axioms pair_nonempty
#print axioms pair_injective
#print axioms pair_coprime
#print axioms wordPair_empty
#print axioms wordPair_append
#print axioms wordPair_injective
#print axioms wordPair_coprime

end ContinuantWord34
