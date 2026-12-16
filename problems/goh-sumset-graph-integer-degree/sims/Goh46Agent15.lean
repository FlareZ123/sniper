import Std

namespace Goh46Agent15

def B (x : Nat) : Bool := x % 23 < 3
def C (x : Nat) : Bool := 7 ≤ x % 23 && x % 23 ≤ 11
def V := List.range 46
def S (z : Nat) : Bool := V.any fun x => B x && V.any fun y => (B y || C y) && (x+y)%46 == z
def degree (x : Nat) : Nat := (V.filter fun y => C y && x != y && !(S ((x+y)%46))).length

theorem witness : (V.filter B).length = 6 ∧ (V.filter C).length = 10 ∧
    (V.filter S).length = 24 ∧ (V.filter fun x => B x && C x).length = 0 ∧
    (V.filter C).all (fun x => degree x == 9) = true := by decide

-- The degree envelope of a fixed selected vertex: new good points in either
-- parity cannot exceed either its good-candidate count or that parity quota.
theorem quota_degree (old a b ga gb na nb : Nat)
    (ha : na ≤ a) (hga : na ≤ ga) (hb : nb ≤ b) (hgb : nb ≤ gb) :
    old + na + nb ≤ old + min a ga + min b gb := by omega

-- If more potential summands create v than there are omitted slots,
-- at least one of the chosen summands creates v.
theorem mandatory_hit (pool quota hits chosen omitted : Nat)
    (hq : quota ≤ pool) (h : pool-quota < hits)
    (hs : hits = chosen+omitted) (ho : omitted ≤ pool-quota) : 0 < chosen := by omega

-- Weighted degree remains monotone when a self-inclusive allowed count drops;
-- losing a good diagonal term can at most restore one unit.
theorem weighted_monotone (w t t' e e' : Nat)
    (hw : 1 ≤ w) (he : e ≤ 1) (he' : e' ≤ 1)
    (h : t' ≤ t) (hd : t'=t → e≤e') (hdiag : e>e' → t'<t) :
    w*t'-e' ≤ w*t-e := by
  by_cases ht : t'=t
  · subst t'; have := hd rfl; omega
  · have hlt : t'+1 ≤ t := by omega
    have H := Nat.mul_le_mul_left w hlt
    rw [Nat.mul_add] at H
    omega

#print axioms witness
#print axioms quota_degree
#print axioms mandatory_hit
#print axioms weighted_monotone
end Goh46Agent15
