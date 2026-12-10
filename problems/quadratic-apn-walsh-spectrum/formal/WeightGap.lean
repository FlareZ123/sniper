import Std

/- The exact induction for the first binary Reed--Muller weight gap.
   The interface names the elementary affine-slice facts used in the paper.
   It is a conditional theorem on any such family, not a formalization of
   finite-field linear algebra or of the Pfaffian-to-polynomial bridge. -/
namespace WalshGap30

structure SliceSystem where
  Word : Nat → Type
  wt : {n : Nat} → Word n → Nat
  degree : {n : Nat} → Nat → Word n → Prop
  contained : {n : Nat} → Word n → Prop
  low : {n : Nat} → Word (n+1) → Word n
  high : {n : Nat} → Word (n+1) → Word n
  splitWeight : ∀ {n} (w : Word (n+1)), wt w = wt (low w) + wt (high w)
  splitDegree : ∀ {n r} {w : Word (n+1)}, degree r w →
    degree r (low w) ∧ degree r (high w)
  constWeight : ∀ {n} {w : Word n}, degree 0 w → wt w = 0 ∨ wt w = 2^n
  singleContained : ∀ {n} {w : Word (n+1)}, wt w = 1 → contained w
  zeroSliceContained : ∀ {n} {w : Word (n+1)},
    wt (low w) = 0 ∨ wt (high w) = 0 → contained w
  factor : ∀ {n r} {w : Word (n+1)}, degree (r+1) w → contained w →
    ∃ v : Word n, degree r v ∧ wt v = wt w
  crossLow : ∀ {n r} {w : Word (n+1)}, degree r w → ¬ contained w →
    contained (low w) → ∃ a b : Word n,
      degree r a ∧ degree r b ∧ 0 < wt a ∧ 0 < wt b ∧ wt a + wt b = wt (high w)
  crossHigh : ∀ {n r} {w : Word (n+1)}, degree r w → ¬ contained w →
    contained (high w) → ∃ a b : Word n,
      degree r a ∧ degree r b ∧ 0 < wt a ∧ 0 < wt b ∧ wt a + wt b = wt (low w)

variable (S : SliceSystem)

theorem minWeight (n : Nat) : ∀ r (w : S.Word n), r ≤ n → S.degree r w →
    0 < S.wt w → 2^(n-r) ≤ S.wt w := by
  induction n with
  | zero =>
    intro r w hr hd hp
    have : r = 0 := by omega
    subst r
    simp
    omega
  | succ n ih =>
    intro r w hr hd hp
    cases r with
    | zero =>
      rcases S.constWeight hd with h | h
      · omega
      · simp; omega
    | succ r =>
      by_cases hfull : r = n
      · subst r
        simp
        omega
      · have hr' : r + 1 ≤ n := by omega
        by_cases hc : S.contained w
        · obtain ⟨v,hv,he⟩ := S.factor hd hc
          have h := ih r v (by omega) hv (by omega)
          have hh : n + 1 - (r+1) = n-r := by omega
          rw [hh]
          omega
        · have hl : 0 < S.wt (S.low w) := by
            by_cases hz : S.wt (S.low w) = 0
            · exact False.elim (hc (S.zeroSliceContained (Or.inl hz)))
            · omega
          have hh : 0 < S.wt (S.high w) := by
            by_cases hz : S.wt (S.high w) = 0
            · exact False.elim (hc (S.zeroSliceContained (Or.inr hz)))
            · omega
          have h1 := ih (r+1) (S.low w) hr' (S.splitDegree hd).1 hl
          have h2 := ih (r+1) (S.high w) hr' (S.splitDegree hd).2 hh
          have he := S.splitWeight w
          have hpow : n + 1 - (r+1) = (n-(r+1))+1 := by omega
          rw [hpow,Nat.pow_succ]
          omega

theorem smallWeight (n : Nat) : ∀ r (w : S.Word n), r ≤ n → S.degree r w →
    0 < S.wt w → 2*S.wt w < 3*2^(n-r) →
    S.wt w = 2^(n-r) ∧ (0 < r → S.contained w) := by
  induction n with
  | zero =>
    intro r w hr hd hp hs
    have : r = 0 := by omega
    subst r
    rcases S.constWeight hd with h | h
    · omega
    · exact ⟨by simpa using h, by omega⟩
  | succ n ih =>
    intro r w hr hd hp hs
    cases r with
    | zero =>
      rcases S.constWeight hd with h | h
      · omega
      · exact ⟨by simpa using h, by omega⟩
    | succ r =>
      by_cases hfull : r = n
      · subst r
        have hs' : 2*S.wt w < 3 := by simpa using hs
        have he : S.wt w = 1 := by omega
        exact ⟨by simpa using he, fun _ => S.singleContained he⟩
      · have hr' : r+1 ≤ n := by omega
        by_cases hc : S.contained w
        · obtain ⟨v,hv,he⟩ := S.factor hd hc
          have hpow : n + 1 - (r+1) = n-r := by omega
          rw [hpow] at hs ⊢
          have h := ih r v (by omega) hv (by omega) (by omega)
          exact ⟨by omega, fun _ => hc⟩
        · exfalso
          have hl : 0 < S.wt (S.low w) := by
            by_cases hz : S.wt (S.low w) = 0
            · exact False.elim (hc (S.zeroSliceContained (Or.inl hz)))
            · omega
          have hh : 0 < S.wt (S.high w) := by
            by_cases hz : S.wt (S.high w) = 0
            · exact False.elim (hc (S.zeroSliceContained (Or.inr hz)))
            · omega
          have he := S.splitWeight w
          have hpow : n + 1 - (r+1) = (n-(r+1))+1 := by omega
          rw [hpow,Nat.pow_succ] at hs
          by_cases hsmall : 2*S.wt (S.low w) < 3*2^(n-(r+1))
          · obtain ⟨hlw,hlc⟩ := ih (r+1) (S.low w) hr' (S.splitDegree hd).1 hl hsmall
            obtain ⟨a,b,ha,hb,hap,hbp,hab⟩ := S.crossLow hd hc (hlc (by omega))
            have h1 := minWeight S n (r+1) a hr' ha hap
            have h2 := minWeight S n (r+1) b hr' hb hbp
            omega
          · have hsmall' : 2*S.wt (S.high w) < 3*2^(n-(r+1)) := by omega
            obtain ⟨hhw,hhc⟩ := ih (r+1) (S.high w) hr' (S.splitDegree hd).2 hh hsmall'
            obtain ⟨a,b,ha,hb,hap,hbp,hab⟩ := S.crossHigh hd hc (hhc (by omega))
            have h1 := minWeight S n (r+1) a hr' ha hap
            have h2 := minWeight S n (r+1) b hr' hb hbp
            omega

theorem noElevenEighths (n r : Nat) (w : S.Word n) (hr : r ≤ n)
    (hd : S.degree r w) (hgap : 3 ≤ n-r)
    (hw : S.wt w = 2^(n-r)+2^(n-r-2)+2^(n-r-3)) : False := by
  have h2 : n-r = (n-r-3)+3 := by omega
  have h3 : n-r-2 = (n-r-3)+1 := by omega
  have he : 2^(n-r) = 8*2^(n-r-3) := by
    calc
      2^(n-r) = 2^((n-r-3)+3) := congrArg (fun z : Nat => 2^z) h2
      _ = 8*2^(n-r-3) := by rw [Nat.pow_add]; omega
  have he2 : 2^(n-r-2) = 2*2^(n-r-3) := by
    rw [h3,Nat.pow_succ]
    omega
  have hw' : S.wt w = 11*2^(n-r-3) := by
    omega
  have hp : 0 < 2^(n-r-3) := Nat.two_pow_pos _
  have h := smallWeight S n r w hr hd (by omega) (by omega)
  omega

end WalshGap30
#print axioms WalshGap30.minWeight
#print axioms WalshGap30.smallWeight
#print axioms WalshGap30.noElevenEighths
