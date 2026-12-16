import Std

namespace MedicoGuardHit37
variable {α : Type}
abbrev Set := α → Prop
def Sub (A B : Set (α := α)) : Prop := ∀ x, A x → B x
def Hit (A B : Set (α := α)) : Prop := ∃ x, A x ∧ B x

theorem exclusive_hit (A B U V Y : Set (α := α))
    (bv : Sub B V) (cover : Sub B Y ∨ Sub U Y)
    (cross : ¬ Sub V A → ∃ x, B x ∧ U x ∧ ¬ A x)
    (proper : ∃ x, B x ∧ ¬ A x) :
    ∃ x, B x ∧ Y x ∧ ¬ A x := by
  obtain ⟨p, hpB, hpA⟩ := proper
  rcases cover with h | h
  · exact ⟨p, hpB, h p hpB, hpA⟩
  · have nv : ¬ Sub V A := fun s => hpA (s p (bv p hpB))
    obtain ⟨q, hqB, hqU, hqA⟩ := cross nv
    exact ⟨q, hqB, h q hqU, hqA⟩

-- The alternative in 'bridge' is supplied by the first-deletion cover,
-- existence of the least guard above A, and the two-letter diamond.
theorem guard_hits (B Y : Set (α := α)) (ne : ∃ x, B x)
    (bridge : Sub B Y ∨ ∃ A U V : Set (α := α),
      Sub A U ∧ Sub U Y ∧ Sub B V ∧
      (¬ Sub V A → ∃ x, B x ∧ U x ∧ ¬ A x)) : Hit B Y := by
  classical
  obtain ⟨p, hp⟩ := ne
  rcases bridge with h | ⟨A,U,V,au,uy,bv,cross⟩
  · exact ⟨p,hp,h p hp⟩
  · by_cases ba : Sub B A
    · exact ⟨p,hp,uy p (au p (ba p hp))⟩
    · have proper : ∃ x, B x ∧ ¬ A x := by
        apply Classical.byContradiction
        intro h
        apply ba
        intro x hx
        apply Classical.byContradiction
        intro hn
        exact h ⟨x,hx,hn⟩
      obtain ⟨q,hqB,hqY,_⟩ := exclusive_hit A B U V Y bv (.inr uy) cross proper
      exact ⟨q,hqB,hqY⟩

-- If the only possible common bits in the opposite grandchildren are a
-- single exceptional coordinate, the two cross witnesses are incompatible.
theorem single_defect_diamond_impossible (A B U V : Set (α := α)) (e : α)
    (au : Sub A U) (bv : Sub B V)
    (ao : ∃ x, A x ∧ x ≠ e) (bo : ∃ x, B x ∧ x ≠ e)
    (ub : ∀ x, U x → B x → x = e)
    (va : ∀ x, V x → A x → x = e)
    (cu : ¬ Sub U B → ∃ x, A x ∧ V x ∧ ¬ B x)
    (cv : ¬ Sub V A → ∃ x, B x ∧ U x ∧ ¬ A x) : False := by
  obtain ⟨a,ha,hae⟩ := ao
  obtain ⟨b,hb,hbe⟩ := bo
  have nu : ¬ Sub U B := fun h => hae (ub a (au a ha) (h a (au a ha)))
  have nv : ¬ Sub V A := fun h => hbe (va b (bv b hb) (h b (bv b hb)))
  obtain ⟨p,hpA,hpV,hpB⟩ := cu nu
  obtain ⟨q,hqB,hqU,hqA⟩ := cv nv
  have heP : p = e := va p hpV hpA
  have heQ : q = e := ub q hqU hqB
  exact hpB (heP.symm ▸ (heQ ▸ hqB))

-- If three supports overlap only at one distinguished shared bit, every
-- coordinate pair not involving that bit is avoided by at least one support.
theorem one_double_pair_cover (P Q R : Set (α := α)) (e u v : α)
    (hu : u ≠ e) (hv : v ≠ e)
    (pq : ∀ x, P x → ¬ Q x) (pr : ∀ x, P x → ¬ R x)
    (qr : ∀ x, x ≠ e → Q x → ¬ R x) :
    (¬ P u ∧ ¬ P v) ∨ (¬ Q u ∧ ¬ Q v) ∨ (¬ R u ∧ ¬ R v) := by
  classical
  by_cases pu : P u <;> by_cases pv : P v
  · exact .inr (.inl ⟨pq u pu,pq v pv⟩)
  · by_cases qv : Q v
    · exact .inr (.inr ⟨pr u pu,qr v hv qv⟩)
    · exact .inr (.inl ⟨pq u pu,qv⟩)
  · by_cases qu : Q u
    · exact .inr (.inr ⟨qr u hu qu,pr v pv⟩)
    · exact .inr (.inl ⟨qu,pq v pv⟩)
  · exact .inl ⟨pu,pv⟩

-- A tag's first guard cannot be contained in another first guard if pair
-- viability makes its intersection with both opposite-order guards empty.
theorem transversal_first_incomparable (A B C V W : Set (α := α))
    (ne : ∃ x, A x) (bv : Sub B V) (cw : Sub C W)
    (pv : ∀ x, A x → V x → W x → False)
    (cross : ¬ Sub A C → ∃ x, A x ∧ W x ∧ ¬ C x) : ¬ Sub A B := by
  intro ab
  have aw : ∀ x, A x → W x → False := fun x ax wx => pv x ax (bv x (ab x ax)) wx
  obtain ⟨a,ha⟩ := ne
  have nac : ¬ Sub A C := fun ac => aw a ha (cw a (ac a ha))
  obtain ⟨x,hxA,hxW,_⟩ := cross nac
  exact aw x hxA hxW

theorem transversal_first_two (A B C V W : Set (α := α))
    (nab : ¬ Sub A B) (nac : ¬ Sub A C)
    (pv : ∀ x, A x → V x → W x → False)
    (cb : ¬ Sub A B → ∃ x, A x ∧ V x ∧ ¬ B x)
    (cc : ¬ Sub A C → ∃ x, A x ∧ W x ∧ ¬ C x) :
    ∃ x y, A x ∧ A y ∧ x ≠ y := by
  obtain ⟨x,hxA,hxV,_⟩ := cb nab
  obtain ⟨y,hyA,hyW,_⟩ := cc nac
  refine ⟨x,y,hxA,hyA,?_⟩
  intro h
  subst y
  exact pv x hxA hxV hyW

-- A two-deletion witness containing a first guard with two distinct bits
-- and meeting the opposite exclusive difference has at least three bits.
theorem transversal_double_three (A B Y : Set (α := α))
    (ay : Sub A Y) (a2 : ∃ x y, A x ∧ A y ∧ x ≠ y)
    (outside : ∃ z, B z ∧ Y z ∧ ¬ A z) :
    ∃ x y z, Y x ∧ Y y ∧ Y z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z := by
  obtain ⟨x,y,hx,hy,hxy⟩ := a2
  obtain ⟨z,_,hz,hza⟩ := outside
  exact ⟨x,y,z,ay x hx,ay y hy,hz,hxy,
    fun h => hza (h ▸ hx), fun h => hza (h ▸ hy)⟩

#print axioms exclusive_hit
#print axioms guard_hits
#print axioms single_defect_diamond_impossible
#print axioms one_double_pair_cover
#print axioms transversal_first_incomparable
#print axioms transversal_first_two
#print axioms transversal_double_three
end MedicoGuardHit37
