import MedicoDownGuard11

/- Set-theoretic core of the common-cube guard reduction. The manuscript
   proves all geometric premises from AM, NoBad and the specified cube. -/
namespace MedicoShatteredGuard11
open MedicoDownGuard11

 theorem path_end {X : Type} {R : S X → Prop} {a b : S X} (path : AddPath R a b) : R b := by
  induction path with
  | refl _ h => exact h
  | cons _ _ _ _ _ _ ih => exact ih

 theorem transfer_available {X : Type} {C R : S X → Prop} {a b v k : S X}
    (ca : C a) (ak : Sub a k) (vk : Sub v k)
    (path : AddPath R b v)
    (meetC : ∀ x y, C x → C y → C (Meet x y))
    (meetR : ∀ x y, R x → R y → R (Meet x y))
    (first : ∀ t, C t → Sub t a → ¬ Sub a t →
      ∃ p, a p ∧ ¬ t p ∧ C (Del a p))
    (leastR : ∀ x, R x → Sub b x)
    (join : ∀ x, C x → Sub a x → Sub b x → Sub k x)
    (persist : Sub (Down C a) v)
    (cross : ∀ x p, R x → R (Add x p) → ¬ x p → Down C a p →
      Sub (Add x p) k →
      ∃ z, C z ∧ C (Add z p) ∧ R z ∧ R (Add z p) ∧ ¬ z p ∧
        Sub z k ∧ Sub (Meet x (Del a p)) z)
    (miss : ¬ Sub (Down C a) b) :
    ∃ p, Down C a p ∧ ¬ b p ∧ Down R v p := by
  classical
  obtain ⟨x, p, rx, rxp, nxp, nbp, dp, dx, xv, bx⟩ :=
    first_cover_step path miss persist
  obtain ⟨z, cz, czp, rz, rzp, nzp, zk, lo⟩ :=
    cross x p rx rxp nxp dp (sub_trans xv vk)
  have dw : Sub (Down C a) (Add z p) := by
    intro q dq
    by_cases eq : q = p
    · exact Or.inr eq
    · exact Or.inl (lo q ⟨(dx q dq).resolve_right eq, dq.1, eq⟩)
  have cm : C (Meet (Add z p) a) := meetC _ _ czp ca
  have am : Sub a (Meet (Add z p) a) :=
    down_determines_subset cm (fun _ h => h.2) (fun q dq => ⟨dw q dq, dq.1⟩) first
  have kw : Sub k (Add z p) := join _ czp (fun q aq => (am q aq).1) (leastR _ rzp)
  have eq : Meet v z = Del v p := by
    funext q
    apply propext
    constructor
    · intro h
      exact ⟨h.1, fun hqp => nzp (hqp ▸ h.2)⟩
    · intro h
      exact ⟨h.1, (kw q (vk q h.1)).resolve_right h.2⟩
  have rv : R v := path_end path
  exact ⟨p, dp, nbp, persist p dp, eq ▸ meetR _ _ rv rz⟩

-- If a common upper context is least, any downward extreme lies in at
-- least one of the contexts generating it.
 theorem extreme_of_join {X I : Type} {C : S X → Prop} {A : I → S X} {k : S X} {p : X}
    (least : ∀ h, C h → (∀ i, Sub (A i) h) → Sub k h)
    (below : ∀ i, Sub (A i) k) (dp : Down C k p) : ∃ i, A i p := by
  classical
  apply Classical.byContradiction
  intro hn
  have all : ∀ i, Sub (A i) (Del k p) := by
    intro i q h
    exact ⟨below i q h, fun hqp => hn ⟨i, hqp ▸ h⟩⟩
  exact (least _ dp.2 all p dp.1).2 rfl

-- Extremality of p descends to every actual subcontext containing it.
 theorem extreme_restrict {X : Type} {C : S X → Prop} {a k : S X} {p : X}
    (ca : C a) (below : Sub a k) (ap : a p) (dp : Down C k p)
    (meetC : ∀ x y, C x → C y → C (Meet x y)) : Down C a p := by
  have eq : Meet a (Del k p) = Del a p := by
    funext q
    apply propext
    constructor
    · intro h
      exact ⟨h.1, h.2.2⟩
    · intro h
      exact ⟨h.1, below q h.1, h.2⟩
  exact ⟨ap, eq ▸ meetC _ _ ca dp.2⟩

-- If k is the least actual upper witness of a guard v, all extremes of k
-- occur in v, regardless of coordinate block multiplicities.
 theorem mandatory_extreme {X : Type} {C : S X → Prop} {v k : S X} {p : X}
    (below : Sub v k) (least : ∀ h, C h → Sub v h → Sub k h)
    (dp : Down C k p) : v p := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : Sub v (Del k p) := fun q h => ⟨below q h, fun eq => hn (eq ▸ h)⟩
  exact (least _ dp.2 sub p dp.1).2 rfl

-- Common-cube closure gives the intermediate context h for each possible
-- deletion word; the geometric manuscript proves this premise.
 theorem common_cube_obstruction {X I Y : Type} {C : S X → Prop}
    {A : I → S X} {k : S X} {tags : Y → I → Prop} {ctx : Y → S X}
    (below : ∀ i, Sub (A i) k)
    (join : ∀ h, C h → (∀ i, Sub (A i) h) → Sub k h)
    (meetC : ∀ x y, C x → C y → C (Meet x y))
    (down : ∃ p, Down C k p)
    (pairViable : ∀ i p, ∃ y, ¬ tags y i ∧ ¬ ctx y p)
    (cover : ∀ y i, ¬ tags y i → ∃ h v, C h ∧ Sub (A i) h ∧ Sub h k ∧
      Sub v h ∧ Sub v (ctx y) ∧ (∀ t, C t → Sub v t → Sub h t)) : False := by
  obtain ⟨p, dp⟩ := down
  obtain ⟨i, aip⟩ := extreme_of_join join below dp
  obtain ⟨y, ni, np⟩ := pairViable i p
  obtain ⟨h, v, ch, ah, hk, vh, vy, least⟩ := cover y i ni
  exact np (vy p (mandatory_extreme vh least (extreme_restrict ch hk (ah p aip) dp meetC)))

-- With two active first branches, all guards of a three-tag deletion word
-- containing i either carry its first guard a, the reverse guard v, or the
-- opposite final guard w. The transfer lemma chooses a usable bit unless
-- all the extreme bits already belong to b.
 theorem two_active_obstruction {X Y : Type} {C R : S X → Prop}
    {a b v w : S X} {ctx : Y → S X}
    (down : ∃ p, Down C a p)
    (bv : Sub b v) (bw : Sub b w)
    (persist : Sub (Down C a) v)
    (transfer : ¬ Sub (Down C a) b → ∃ p, Down C a p ∧ ¬ b p ∧ Down R v p)
    (next : Sub (Down R v) w)
    (pairViable : ∀ p, ∃ y, ¬ ctx y p)
    (cover : ∀ y, Sub a (ctx y) ∨ Sub v (ctx y) ∨ Sub w (ctx y)) : False := by
  classical
  by_cases db : Sub (Down C a) b
  · obtain ⟨p, dp⟩ := down
    obtain ⟨y, hn⟩ := pairViable p
    rcases cover y with h | h | h
    · exact hn (h p dp.1)
    · exact hn (h p (bv p (db p dp)))
    · exact hn (h p (bw p (db p dp)))
  · obtain ⟨p, dp, _, rv⟩ := transfer db
    obtain ⟨y, hn⟩ := pairViable p
    rcases cover y with h | h | h
    · exact hn (h p dp.1)
    · exact hn (h p (persist p dp))
    · exact hn (h p (next p rv))

#print axioms transfer_available
#print axioms extreme_of_join
#print axioms extreme_restrict
#print axioms mandatory_extreme
#print axioms common_cube_obstruction
#print axioms two_active_obstruction
end MedicoShatteredGuard11
