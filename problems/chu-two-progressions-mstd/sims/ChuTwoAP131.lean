import Std

def bit (x : Bool) : Int := if x then 1 else 0

theorem union_accounting (c cn u v : Bool) :
    bit (c || cn || u || v) + bit (u && v && !c) =
      bit c + bit (u && !c) + bit (v && !c) +
      bit (cn && !c && !u && !v) := by
  cases c <;> cases cn <;> cases u <;> cases v <;> decide

theorem large_offset (t u v delta w B A q len : Int)
    (ht : 2 <= t) (hu : 0 <= u ∧ u <= 1) (hv : 0 <= v ∧ v <= 1)
    (hd : 0 <= delta) (hw : 1 <= w) (hB : B = t + u)
    (hA : A = t - v + delta) (hbound : B <= w + 1)
    (hq : q >= B + A - 2) (hlen : len >= 2*w - 1) :
    0 <= A ∧ B - 1 <= min q len ∧ B <= 2*(B-1) := by
  omega

theorem negative_offset (t v delta k A : Int)
    (ht : t < 0) (hv : 0 <= v ∧ v <= 1) (hd : 0 <= delta)
    (hk : k = 2*t + delta) (ha : A = t-v+delta) (hmiss : A < 0)
    (hl : -2 <= k) (hl1 : v = 1 → -1 <= k) :
    t = -1 ∧ A = -1 ∧ ((v = 0 ∧ delta = 0) ∨ (v = 1 ∧ delta = 1)) := by
  omega

theorem negative_residues (I J R S L : Int)
    (hI : 0 <= I ∧ I < L) (hJ : 0 <= J ∧ J < L)
    (hR : 0 <= R ∧ R < L) (hS : 0 <= S ∧ S < L)
    (hcase : (J <= S ∧ 2*I-R+S-2*J > 2*L) ∨
             (J > S ∧ 2*I-R+S-2*J > L)) :
    I > 0 ∧ I > R ∧ S ≠ J := by
  omega

theorem corner_forced (I J R S L : Int)
    (hu : I > R) (hv : J > S) (hr : 0 <= R) (hs : 0 <= S)
    (hleft : 2*I < L ∨ 2*J < L)
    (hright : 2*(I-R) > L ∨ 2*(J-S) > L)
    (hd : 2*I-R > 2*J-S) :
    2*J < L ∧ 2*(I-R) > L ∧ 2*I-R > L ∧ 2*J-S < L := by
  omega

#print axioms union_accounting
#print axioms large_offset
#print axioms negative_offset
#print axioms negative_residues
#print axioms corner_forced
