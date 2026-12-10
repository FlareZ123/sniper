import Std

namespace DefaultRows19

-- A default mixed row has full histogram H=d+1 in every color.
-- A nonstar B comparison is unsaturated: h=11-e, delta=e-I,
-- and the putative truncation limit is 8-d0-delta < h.
theorem heavy_unsaturated (e delta i d0 : Nat) (he : e≤7) (hi : i≤1)
    (hdelta : delta+i=e) : 11-e > 8-d0-delta := by
  -- A true support has at most seven off-heavy colors.
  by_cases h : e≤7
  · omega
  · omega

-- The actual row comparison gives the nonstar AA degree cap.
theorem nonstar_degree (d0 d h delta : Nat)
    (hcmp : d0+1+min (d+1) h+delta≤9)
    (hbig : h>8-d0-delta) : d0+d+delta≤7 := by omega

theorem one_high_small_support (s v : Nat) (hs : s≤4) (hv : v≤7)
    (hmass : 11=v+(s-1)) : False := by omega

theorem star_high_two (s d0 d : Nat) (hs : s≤5) (hpair : d0+d≤7)
    (hmass : 11=d0+d+(s-2)) : False := by omega

theorem star_high_alone (s d0 : Nat) (hs : s≤5) (h0 : d0≤5)
    (hmass : 11=d0+(s-1)) : False := by omega

theorem five_one_high (v d0 : Nat) (hv : d0+v≤7)
    (hmass : 11=v+4) : v=7 ∧ d0=0 := by omega

-- Three default rows cannot share a color: the unique common color
-- determines the edge, so two other rows force degree at least two.
theorem triple_common_impossible {Row Color : Type}
    (D : Row → Color → Nat) (aa : Row → Row → Color)
    (x y w : Row) (z : Color) (hxy : x≠y) (hxw : x≠w) (hyw : y≠w)
    (hcommon : ∀ a b c, a≠b → D a c>0 → D b c>0 → aa a b=c)
    (hdeg : ∀ a b c z, b≠c → aa a b=z → aa a c=z → D a z≥2)
    (hone : min (D x z) (D y z)≤1)
    (hx : D x z>0) (hy : D y z>0) (hw : D w z>0) : False := by
  have ha := hdeg x y w z hyw (hcommon x y z hxy hx hy) (hcommon x w z hxw hx hw)
  have hb := hdeg y x w z hxw (hcommon y x z (Ne.symm hxy) hy hx) (hcommon y w z hyw hy hw)
  omega

-- Count the four rows after putting a potential size-five row first.
-- If all have at least two high colors, the star is high in one row.
theorem all_two_impossible (q0 q1 q2 q3 : Nat)
    (h0 : q0≥2) (h1 : q1≥2) (h2 : q2≥2) (h3 : q3≥2)
    (hcap : q0+q1+q2+q3≤8)
    (hstar : q0≥3 ∨ q1≥3 ∨ q2≥3 ∨ q3≥3) : False := by omega

theorem exceptional_one_impossible (q1 q2 q3 : Nat)
    (h1 : q1≥2) (h2 : q2≥2) (h3 : q3≥2)
    (hcap : 1+q1+q2+q3≤7)
    (hstar : (q1≥3 ∨ q2≥3 ∨ q3≥3) ∨ (1+q1+q2+q3≤6)) : False := by omega

end DefaultRows19

#print axioms DefaultRows19.heavy_unsaturated
#print axioms DefaultRows19.nonstar_degree
#print axioms DefaultRows19.one_high_small_support
#print axioms DefaultRows19.star_high_two
#print axioms DefaultRows19.star_high_alone
#print axioms DefaultRows19.five_one_high
#print axioms DefaultRows19.triple_common_impossible
#print axioms DefaultRows19.all_two_impossible
#print axioms DefaultRows19.exceptional_one_impossible
