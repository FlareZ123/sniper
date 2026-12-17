import Std

/-! Exact occupancy classification for directed token sliding on a cyclic
    quotient of three nonempty modules, for rank k >= 3. -/
namespace TriangleOccupancy22

abbrev Pat := Nat × Nat × Nat

def feasible (c : Pat) (k : Nat) (p : Pat) : Prop :=
  p.1 + p.2.1 + p.2.2 = k ∧ p.1 ≤ c.1 ∧ p.2.1 ≤ c.2.1 ∧
  p.2.2 ≤ c.2.2 ∧ (p.1 = 0 ∨ p.2.1 = 0 ∨ p.2.2 = 0)

def move (p q : Pat) : Prop :=
  (p.1 = q.1 + 1 ∧ q.2.1 = p.2.1 + 1 ∧ p.2.2 = q.2.2) ∨
  (p.2.1 = q.2.1 + 1 ∧ q.2.2 = p.2.2 + 1 ∧ p.1 = q.1) ∨
  (p.2.2 = q.2.2 + 1 ∧ q.1 = p.1 + 1 ∧ p.2.1 = q.2.1)

def edge (c : Pat) (k : Nat) (p q : Pat) : Prop :=
  feasible c k p ∧ feasible c k q ∧ move p q

inductive Walk (E : Pat → Pat → Prop) : Pat → Pat → Prop where
  | refl (a : Pat) : Walk E a a
  | tail {a b d : Pat} : Walk E a b → E b d → Walk E a d

theorem Walk.trans {E : Pat → Pat → Prop} {a b d : Pat}
    (h : Walk E a b) (g : Walk E b d) : Walk E a d := by
  induction g with
  | refl => exact h
  | tail _ e ih => exact Walk.tail ih e

def Strong (c : Pat) (k : Nat) : Prop :=
  ∀ p q, feasible c k p → feasible c k q → Walk (edge c k) p q

def multiple (c : Pat) (k : Nat) : Prop :=
  ∃ p q, feasible c k p ∧ feasible c k q ∧ p ≠ q

def rot (p : Pat) : Pat := (p.2.1,p.2.2,p.1)

theorem rot3 (p : Pat) : rot (rot (rot p)) = p := by
  rcases p with ⟨x,y,z⟩; rfl

theorem rot_inj {p q : Pat} (h : rot p = rot q) : p = q := by
  have t := congrArg (fun x => rot (rot x)) h
  simpa only [rot3] using t

theorem feasible_rot (c : Pat) (k : Nat) (p : Pat) :
    feasible (rot c) k (rot p) ↔ feasible c k p := by
  rcases c with ⟨a,b,c⟩;rcases p with ⟨x,y,z⟩
  simp [feasible,rot]; omega

theorem move_rot (p q : Pat) : move (rot p) (rot q) ↔ move p q := by
  rcases p with ⟨a,b,c⟩;rcases q with ⟨x,y,z⟩
  simp [move,rot]; omega

theorem edge_rot (c : Pat) (k : Nat) (p q : Pat) :
    edge (rot c) k (rot p) (rot q) ↔ edge c k p q := by
  simp only [edge,feasible_rot,move_rot]

theorem walk_rot {c : Pat} {k : Nat} {p q : Pat} (h : Walk (edge c k) p q) :
    Walk (edge (rot c) k) (rot p) (rot q) := by
  induction h with
  | refl => exact Walk.refl _
  | tail _ e ih => exact Walk.tail ih ((edge_rot _ _ _ _).mpr e)

theorem strong_rot {c : Pat} {k : Nat} (h : Strong c k) : Strong (rot c) k := by
  intro p q hp hq
  have hp' : feasible c k (rot (rot p)) := by
    apply (feasible_rot c k _).mp
    rwa [rot3]
  have hq' : feasible c k (rot (rot q)) := by
    apply (feasible_rot c k _).mp
    rwa [rot3]
  have t := walk_rot (h _ _ hp' hq')
  rwa [rot3,rot3] at t

theorem multiple_rot {c : Pat} {k : Nat} (h : multiple c k) : multiple (rot c) k := by
  obtain ⟨p,q,hp,hq,hn⟩ := h
  exact ⟨rot p,rot q,(feasible_rot _ _ _).mpr hp,(feasible_rot _ _ _).mpr hq,
    fun he => hn (rot_inj he)⟩

theorem sink_walk {c : Pat} {k : Nat} {p q : Pat}
    (sink : ∀ t, ¬edge c k p t) (h : Walk (edge c k) p q) : p = q := by
  induction h with
  | refl => rfl
  | tail _ e ih => subst_vars; exact False.elim (sink _ e)

theorem source_walk {c : Pat} {k : Nat} {p q : Pat}
    (source : ∀ t, ¬edge c k t q) (h : Walk (edge c k) p q) : p = q := by
  cases h with
  | refl => rfl
  | tail _ e => exact False.elim (source _ e)

theorem no_sink_of_strong {c : Pat} {k : Nat} (hs : Strong c k)
    (hm : multiple c k) {p : Pat} (hp : feasible c k p) :
    ¬ (∀ t, ¬edge c k p t) := by
  intro sink
  obtain ⟨u,v,hu,hv,hn⟩ := hm
  exact hn ((sink_walk sink (hs p u hp hu)).symm.trans (sink_walk sink (hs p v hp hv)))

theorem no_source_of_strong {c : Pat} {k : Nat} (hs : Strong c k)
    (hm : multiple c k) {p : Pat} (hp : feasible c k p) :
    ¬ (∀ t, ¬edge c k t p) := by
  intro source
  obtain ⟨u,v,hu,hv,hn⟩ := hm
  exact hn ((source_walk source (hs u p hu hp)).trans (source_walk source (hs v p hv hp)).symm)

/-- A full, nonsingleton receiving middle-capacity block traps all outgoing
    occupancy moves. -/
theorem middle_receiver_sink (a b d k : Nat) (hb : 2 ≤ b) (hbk : b < k)
    (hfit : k-b ≤ a) :
    feasible (a,b,d) k (k-b,b,0) ∧
      ∀ p, ¬edge (a,b,d) k (k-b,b,0) p := by
  constructor
  · simp [feasible]; omega
  · rintro ⟨x,y,z⟩ h
    simp [edge,feasible,move] at h
    omega

/-- The full nonsingleton donating block similarly traps all incoming moves. -/
theorem middle_donor_source (a b d k : Nat) (ha : 2 ≤ a) (hak : a < k)
    (hfit : k-a ≤ b) :
    feasible (a,b,d) k (a,k-a,0) ∧
      ∀ p, ¬edge (a,b,d) k p (a,k-a,0) := by
  constructor
  · simp [feasible]; omega
  · rintro ⟨x,y,z⟩ h
    simp [edge,feasible,move] at h
    omega

/-- A block of intermediate capacity cannot have positive occupancy in a
    nonsingleton strongly connected occupancy graph. -/
theorem middle_absent (a b d k : Nat) (hs : Strong (a,b,d) k)
    (hm : multiple (a,b,d) k) (ha : 2 ≤ a) (hak : a < k)
    {p : Pat} (hp : feasible (a,b,d) k p) : p.1 = 0 := by
  rcases p with ⟨x,y,z⟩
  simp [feasible] at hp
  change x = 0
  apply Classical.byContradiction
  intro hn
  have hyz : y = 0 ∨ z = 0 := by omega
  rcases hyz with hy | hz
  · have fit : k-a ≤ d := by omega
    have hs' := strong_rot (strong_rot hs)
    have hm' := multiple_rot (multiple_rot hm)
    obtain ⟨hf,hsink⟩ := middle_receiver_sink d a b k ha hak fit
    exact no_sink_of_strong hs' hm' hf hsink
  · have fit : k-a ≤ b := by omega
    obtain ⟨hf,hsource⟩ := middle_donor_source a b d k ha hak fit
    exact no_source_of_strong hs hm hf hsource

/-- Exactly two large blocks, with a singleton between them, yield a proper
    forward-closed three-pattern cycle. -/
def trap (k : Nat) (p : Pat) : Prop :=
  p = (k,0,0) ∨ p = (k-1,1,0) ∨ p = (k-1,0,1)

theorem trap_closed (a d k : Nat) (hk : 3 ≤ k) {p q : Pat}
    (hp : trap k p) (he : edge (a,1,d) k p q) : trap k q := by
  rcases q with ⟨x,y,z⟩
  rcases hp with rfl | rfl | rfl <;>
    simp [edge,feasible,move] at he <;>
    simp [trap] <;> omega

theorem trap_walk (a d k : Nat) (hk : 3 ≤ k) {p q : Pat}
    (h : Walk (edge (a,1,d) k) p q) (hp : trap k p) : trap k q := by
  induction h with
  | refl => exact hp
  | tail _ e ih => exact trap_closed a d k hk ih e

theorem two_large_not_strong (a d k : Nat) (hk : 3 ≤ k)
    (ha : k ≤ a) (hd : k ≤ d) : ¬Strong (a,1,d) k := by
  intro h
  have p : feasible (a,1,d) k (k,0,0) := by simp [feasible]; omega
  have q : feasible (a,1,d) k (0,0,k) := by simp [feasible]; omega
  have ht := trap_walk a d k hk (h _ _ p q) (Or.inl rfl)
  simp [trap] at ht; omega

/-- Every positive-capacity triple with more than one feasible pattern and
    k>=3 must have all large blocks or one large and two singletons. -/
theorem necessary (a b d k : Nat) (hk : 3 ≤ k)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hd : 1 ≤ d)
    (hm : multiple (a,b,d) k) (hs : Strong (a,b,d) k) :
    (k ≤ a ∧ k ≤ b ∧ k ≤ d) ∨
    (k ≤ a ∧ b = 1 ∧ d = 1) ∨
    (a = 1 ∧ k ≤ b ∧ d = 1) ∨
    (a = 1 ∧ b = 1 ∧ k ≤ d) := by
  have hsr := strong_rot hs
  have hsrr := strong_rot hsr
  have hmr := multiple_rot hm
  have hmrr := multiple_rot hmr
  have large : k ≤ a ∨ k ≤ b ∨ k ≤ d := by
    apply Classical.byContradiction
    intro hn
    obtain ⟨⟨x,y,z⟩,q,hp,hq,hne⟩ := hm
    have hp0 := hp
    simp [feasible] at hp
    have hxa : x ≤ 1 := by
      apply Classical.byContradiction
      intro hx
      have hz := middle_absent a b d k hs ⟨_,q,hp0,hq,hne⟩ (by omega) (by omega) hp0
      simp at hz; omega
    have hyb : y ≤ 1 := by
      apply Classical.byContradiction
      intro hy
      have hp1 := (feasible_rot (a,b,d) k (x,y,z)).mpr hp0
      have hz := middle_absent b d a k hsr hmr (by omega) (by omega) hp1
      simp [rot] at hz; omega
    have hzd : z ≤ 1 := by
      apply Classical.byContradiction
      intro hz
      have hp2 := (feasible_rot (rot (a,b,d)) k (rot (x,y,z))).mpr ((feasible_rot (a,b,d) k (x,y,z)).mpr hp0)
      have hz0 := middle_absent d a b k hsrr hmrr (by omega) (by omega) hp2
      simp [rot] at hz0; omega
    omega
  have acase : a = 1 ∨ k ≤ a := by
    apply Classical.byContradiction
    intro hn
    have fit : feasible (a,b,d) k (1,k-1,0) ∨ feasible (a,b,d) k (1,0,k-1) := by
      simp [feasible]; omega
    rcases fit with hp | hp
    · have h0 := middle_absent a b d k hs hm (by omega) (by omega) hp
      simp at h0
    · have h0 := middle_absent a b d k hs hm (by omega) (by omega) hp
      simp at h0
  have bcase : b = 1 ∨ k ≤ b := by
    apply Classical.byContradiction
    intro hn
    have fit : feasible (b,d,a) k (1,k-1,0) ∨ feasible (b,d,a) k (1,0,k-1) := by
      simp [feasible]; omega
    rcases fit with hp | hp
    · have h0 := middle_absent b d a k hsr hmr (by omega) (by omega) hp
      simp at h0
    · have h0 := middle_absent b d a k hsr hmr (by omega) (by omega) hp
      simp at h0
  have dcase : d = 1 ∨ k ≤ d := by
    apply Classical.byContradiction
    intro hn
    have fit : feasible (d,a,b) k (1,k-1,0) ∨ feasible (d,a,b) k (1,0,k-1) := by
      simp [feasible]; omega
    rcases fit with hp | hp
    · have h0 := middle_absent d a b k hsrr hmrr (by omega) (by omega) hp
      simp at h0
    · have h0 := middle_absent d a b k hsrr hmrr (by omega) (by omega) hp
      simp at h0
  rcases acase with ha1 | haK <;> rcases bcase with hb1 | hbK <;> rcases dcase with hd1 | hdK
  · omega
  · omega
  · omega
  · subst a; exact False.elim (two_large_not_strong d b k hk hdK hbK hsrr)
  · omega
  · subst b; exact False.elim (two_large_not_strong a d k hk haK hdK hs)
  · subst d; exact False.elim (two_large_not_strong b a k hk hbK haK hsr)
  · omega

/-- Transfer any number of tokens along an occupied cyclic pair when both
    capacities reach k. -/
theorem ab_walk (a b d k x y m : Nat) (ha : k ≤ a) (hb : k ≤ b)
    (hxy : x+y=k) (hm : m≤x) : Walk (edge (a,b,d) k) (x,y,0) (x-m,y+m,0) := by
  induction m with
  | zero => simpa using Walk.refl (x,y,0)
  | succ m ih =>
    apply Walk.tail (ih (by omega))
    simp [edge,feasible,move]
    omega

theorem all_large (a b d k : Nat) (ha : k≤a) (hb : k≤b) (hd : k≤d) :
    Strong (a,b,d) k := by
  have ab (x y m : Nat) (hxy : x+y=k) (hm : m≤x) :
      Walk (edge (a,b,d) k) (x,y,0) (x-m,y+m,0) :=
    ab_walk a b d k x y m ha hb hxy hm
  have bc (y z m : Nat) (hyz : y+z=k) (hm : m≤y) :
      Walk (edge (a,b,d) k) (0,y,z) (0,y-m,z+m) := by
    have h := walk_rot (walk_rot (ab_walk b d a k y z m hb hd hyz hm))
    exact h
  have ca (z x m : Nat) (hzx : z+x=k) (hm : m≤z) :
      Walk (edge (a,b,d) k) (x,0,z) (x+m,0,z-m) := by
    have h := walk_rot (ab_walk d a b k z x m hd ha hzx hm)
    exact h
  have abK : Walk (edge (a,b,d) k) (k,0,0) (0,k,0) := by
    simpa using ab k 0 k (by omega) (by omega)
  have bcK : Walk (edge (a,b,d) k) (0,k,0) (0,0,k) := by
    simpa using bc k 0 k (by omega) (by omega)
  have caK : Walk (edge (a,b,d) k) (0,0,k) (k,0,0) := by
    simpa using ca k 0 k (by omega) (by omega)
  have fromK (p : Pat) (hp : feasible (a,b,d) k p) :
      Walk (edge (a,b,d) k) (k,0,0) p := by
    rcases p with ⟨x,y,z⟩
    simp [feasible] at hp
    rcases hp.2.2.2.2 with hx | hy | hz
    · subst x
      have h := bc k 0 z (by omega) (by omega)
      have eq : k-z=y := by omega
      simpa [eq] using abK.trans h
    · subst y
      have h := ca k 0 x (by omega) (by omega)
      have eq : k-x=z := by omega
      simpa [eq] using (abK.trans bcK).trans h
    · subst z
      have h := ab k 0 y (by omega) (by omega)
      have eq : k-y=x := by omega
      simpa [eq] using h
  have toK (p : Pat) (hp : feasible (a,b,d) k p) :
      Walk (edge (a,b,d) k) p (k,0,0) := by
    rcases p with ⟨x,y,z⟩
    simp [feasible] at hp
    rcases hp.2.2.2.2 with hx | hy | hz
    · subst x
      have h := bc y z y (by omega) (by omega)
      have eq : z+y=k := by omega
      simpa [eq] using (show Walk (edge (a,b,d) k) (0,y,z) (0,0,k) by simpa [eq] using h).trans caK
    · subst y
      have h := ca z x z (by omega) (by omega)
      have eq : x+z=k := by omega
      simpa [eq] using h
    · subst z
      have h := ab x y x (by omega) (by omega)
      have eq : y+x=k := by omega
      exact (show Walk (edge (a,b,d) k) (x,y,0) (0,k,0) by simpa [eq] using h).trans (bcK.trans caK)
  intro p q hp hq
  exact (toK p hp).trans (fromK q hq)

theorem one_large (a k : Nat) (ha : k≤a) (hk : 3≤k) : Strong (a,1,1) k := by
  have only (p : Pat) (hp : feasible (a,1,1) k p) : trap k p := by
    rcases p with ⟨x,y,z⟩
    simp [feasible] at hp
    simp [trap]; omega
  have e1 : edge (a,1,1) k (k,0,0) (k-1,1,0) := by
    simp [edge,feasible,move]; omega
  have e2 : edge (a,1,1) k (k-1,1,0) (k-1,0,1) := by
    simp [edge,feasible,move]; omega
  have e3 : edge (a,1,1) k (k-1,0,1) (k,0,0) := by
    simp [edge,feasible,move]; omega
  have fromK (p : Pat) (hp : feasible (a,1,1) k p) :
      Walk (edge (a,1,1) k) (k,0,0) p := by
    rcases only p hp with rfl | rfl | rfl
    · exact Walk.refl _
    · exact Walk.tail (Walk.refl _) e1
    · exact Walk.tail (Walk.tail (Walk.refl _) e1) e2
  have toK (p : Pat) (hp : feasible (a,1,1) k p) :
      Walk (edge (a,1,1) k) p (k,0,0) := by
    rcases only p hp with rfl | rfl | rfl
    · exact Walk.refl _
    · exact Walk.tail (Walk.tail (Walk.refl _) e2) e3
    · exact Walk.tail (Walk.refl _) e3
  intro p q hp hq
  exact (toK p hp).trans (fromK q hq)

theorem exact_occupancy (a b d k : Nat) (hk : 3≤k)
    (ha : 1≤a) (hb : 1≤b) (hd : 1≤d) (hm : multiple (a,b,d) k) :
    Strong (a,b,d) k ↔
    (k≤a ∧ k≤b ∧ k≤d) ∨ (k≤a ∧ b=1 ∧ d=1) ∨
    (a=1 ∧ k≤b ∧ d=1) ∨ (a=1 ∧ b=1 ∧ k≤d) := by
  constructor
  · exact necessary a b d k hk ha hb hd hm
  · intro h
    rcases h with ⟨ha,hb,hd⟩ | ⟨ha,rfl,rfl⟩ | ⟨rfl,hb,rfl⟩ | ⟨rfl,rfl,hd⟩
    · exact all_large a b d k ha hb hd
    · exact one_large a k ha hk
    · exact strong_rot (strong_rot (one_large b k hb hk))
    · exact strong_rot (one_large d k hd hk)

#print axioms exact_occupancy
#print axioms necessary
#print axioms middle_receiver_sink
#print axioms middle_donor_source
#print axioms two_large_not_strong
end TriangleOccupancy22
