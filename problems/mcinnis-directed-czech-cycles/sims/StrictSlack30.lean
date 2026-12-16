import Std

namespace StrictSlack30

-- Pure arithmetic in the heavy-full-type count.
theorem heavyPeelingBound (q d delta e badPrivate heavy badHeavy good : Nat)
    (he : q ≤ e+delta) (hp : badPrivate ≤ 2*d+3*delta)
    (hh : e ≤ heavy+badPrivate) (hb : badHeavy ≤ 2*delta)
    (hg : heavy ≤ good+badHeavy) : q ≤ good+2*d+6*delta := by omega

theorem residualTypeBound (q d delta e s : Nat)
    (hq : q ≤ 2*d+6*delta+1) (he : e ≤ q+d) (hs : s ≤ delta) :
    e+s ≤ 3*d+7*delta+1 := by omega

theorem slackInvariant (k b b' h h' f t delta : Nat)
    (hb : b = b'+t*k) (hh : h = h'+t*f) (hd : k*h = b*f+delta) :
    k*h' = b'*f+delta := by
  subst b
  subst h
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc] at hd
  have he : k*(t*f)=t*(k*f) := Nat.mul_left_comm k t f
  omega

-- Any original successor carrying a surviving color is not a deleted hat.
-- Thus the original successor choices survive the projection.
theorem projectSuccessor {C A B : Type} (keep : C → Prop) (deleted : B → Prop)
    (L : A → C → Prop) (M : B → C → Prop) (a : A) (b : B)
    (hdel : ∀ c, deleted b → M b c → ¬ keep c)
    (hmono : ∀ c, L a c → M b c)
    (hnonempty : ∃ c, keep c ∧ L a c) :
    ¬ deleted b ∧ (∀ c, keep c ∧ L a c → keep c ∧ M b c) := by
  constructor
  · intro hd
    obtain ⟨c,hk,hl⟩ := hnonempty
    exact hdel c hd (hmono c hl) hk
  · intro c hc
    exact ⟨hc.1, hmono c hc.2⟩

-- Index each later label by the first-layer types that it contains.
def indexSet {C J : Type} (A : J → C → Prop) (L : C → Prop) (j : J) : Prop :=
  ∀ c, A j c → L c

def shrink {C J : Type} (A : J → C → Prop) (L : C → Prop) (c : C) : Prop :=
  ∃ j, indexSet A L j ∧ A j c

theorem shrinkSubset {C J : Type} (A : J → C → Prop) (L : C → Prop) :
    ∀ c, shrink A L c → L c := by
  rintro c ⟨j,hj,hc⟩
  exact hj c hc

theorem indexMono {C J : Type} (A : J → C → Prop) (L M : C → Prop)
    (h : ∀ c, L c → M c) : ∀ j, indexSet A L j → indexSet A M j := by
  intro j hj c hc
  exact h c (hj c hc)

theorem shrinkContains {C J : Type} (A : J → C → Prop) (L : C → Prop) (j : J)
    (h : indexSet A L j) : ∀ c, A j c → shrink A L c := by
  intro c hc
  exact ⟨j,h,hc⟩

theorem shrinkMono {C J : Type} (A : J → C → Prop) (L M : C → Prop)
    (h : ∀ c, L c → M c) : ∀ c, shrink A L c → shrink A M c := by
  rintro c ⟨j,hj,hc⟩
  exact ⟨j,indexMono A L M h j hj,hc⟩

-- Unit-slack residual arithmetic; the full finite-incidence proof is in the manuscript.
theorem noHeavyThree (k r : Nat) (eps : Nat) (he : eps ≤ 1)
    (h : 3*k = 2*(k+r)+eps) : k = 2*r ∨ k = 2*r+1 := by omega

theorem evenUnit (k r f h : Nat) (hr : 0 < r)
    (hk : k=2*r) (hs : k*h = r*f+1) : k=2 ∧ r=1 := by
  subst k
  have he : r*(2*h)=r*f+1 := by simpa [Nat.mul_comm,Nat.mul_assoc,Nat.mul_left_comm] using hs
  have hd : r ∣ 1 := by
    have h1 : r ∣ r*(2*h) := ⟨2*h,rfl⟩
    rw [he] at h1
    exact (Nat.dvd_add_iff_right (show r ∣ r*f from ⟨f,rfl⟩)).mpr h1
  have h2 := Nat.le_of_dvd (by decide : 0 < 1) hd
  omega

theorem oddUnit (k r f : Nat) (hr : 0 < r)
    (hk : k=2*r+1) (hs : k=r*f+1) : f=2 := by
  have he : r*f=r*2 := by rw [Nat.mul_comm r 2]; omega
  exact (Nat.mul_left_cancel_iff hr).mp he

#print axioms heavyPeelingBound
#print axioms residualTypeBound
#print axioms slackInvariant
#print axioms projectSuccessor
#print axioms shrinkSubset
#print axioms indexMono
#print axioms shrinkContains
#print axioms shrinkMono
#print axioms noHeavyThree
#print axioms evenUnit
#print axioms oddUnit

end StrictSlack30
