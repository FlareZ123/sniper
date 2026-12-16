import Std

/-! Independent forward rumor-reachability model. A round is represented
by its partner involution, whose fixed points are idle. All moves happen
from the old state. No mathlib, external axioms, or native_decide. -/
namespace Gossip42

abbrev Vertex (n : Nat) := Fin n
abbrev Round (n : Nat) := Vertex n → Vertex n
abbrev Schedule (n : Nat) := List (Round n)

def Legal (E : Vertex n → Vertex n → Prop) (r : Round n) : Prop :=
  ∀ v, r (r v) = v ∧ (r v = v ∨ E v (r v))
def Valid (E : Vertex n → Vertex n → Prop) (s : Schedule n) : Prop :=
  ∀ r ∈ s, Legal E r

-- All possible temporal destinations of a single initial rumor.
def reach : Schedule n → Vertex n → List (Vertex n)
  | [], u => [u]
  | r::rs, u => reach rs u ++ reach rs (r u)
def Complete (s : Schedule n) : Prop := ∀ u v, v ∈ reach s u

theorem reach_length (s : Schedule n) (u : Vertex n) : (reach s u).length = 2^s.length := by
  induction s generalizing u with
  | nil => simp [reach]
  | cons r rs ih => simp [reach,ih,Nat.pow_succ,Nat.mul_two]

theorem idle_exists {r : Round n} (hinv : ∀ v, r (r v) = v) (hodd : n % 2 = 1) :
    ∃ v, r v = v := by
  classical
  apply Classical.byContradiction
  intro hn
  have hne : ∀ v, r v ≠ v := fun v h => hn ⟨v,h⟩
  let lo := (List.finRange n).filter (fun v => decide (v < r v))
  have hlo : ∀ v, v ∈ lo ↔ v < r v := by simp [lo]
  have inj : Function.Injective r := by
    intro a b h
    have H := congrArg r h
    simpa [hinv] using H
  have nodup_lo : lo.Nodup := by
    exact List.Pairwise.filter _ (List.nodup_finRange n)
  have nodup_hi : (lo.map r).Nodup := by
    apply List.pairwise_map.mpr
    exact nodup_lo.imp (fun h eq => h (inj eq))
  have disj : ∀ a ∈ lo, ∀ b ∈ lo.map r, a ≠ b := by
    intro a ha b hb eq
    obtain ⟨c,hc,he⟩ := List.mem_map.mp hb
    have he' : r c = a := he.trans eq.symm
    have aa := (hlo a).mp ha
    have cc := (hlo c).mp hc
    have hh : r a = c := by simpa [hinv] using congrArg r he'.symm
    rw [he'] at cc
    rw [hh] at aa
    exact Fin.lt_asymm aa cc
  have nd : (lo ++ lo.map r).Nodup := List.nodup_append.mpr ⟨nodup_lo,nodup_hi,disj⟩
  have sub1 : lo ++ lo.map r ⊆ List.finRange n := fun v _ => List.mem_finRange v
  have sub2 : List.finRange n ⊆ lo ++ lo.map r := by
    intro v _
    apply List.mem_append.mpr
    by_cases h : v < r v
    · exact Or.inl ((hlo v).mpr h)
    · apply Or.inr
      apply List.mem_map.mpr
      refine ⟨r v, (hlo (r v)).mpr ?_,hinv v⟩
      rw [hinv]
      have hn := hne v
      have hh : (r v).val ≠ v.val := fun e => hn (Fin.ext e)
      simp only [Fin.lt_def] at h ⊢
      omega
  have a := nd.length_le_of_subset sub1
  have b := (List.nodup_finRange n).length_le_of_subset sub2
  simp only [List.length_append,List.length_map,List.length_finRange] at a b
  omega

theorem odd_size_bound {s : Schedule n} {E : Vertex n → Vertex n → Prop}
    (ho : n % 2 = 1) (hn : 1 < n) (hv : Valid E s) (hc : Complete s) :
    n ≤ 2^(s.length-1) := by
  cases s with
  | nil =>
    have u : Vertex n := ⟨0,by omega⟩
    have h := (List.nodup_finRange n).length_le_of_subset (show List.finRange n ⊆ reach [] u from fun v _ => hc u v)
    simp [reach] at h
    omega
  | cons r rs =>
    obtain ⟨u,hu⟩ := idle_exists (fun v => (hv r (by simp) v).1) ho
    have h : List.finRange n ⊆ reach rs u := by
      intro v _
      have H := hc u v
      simpa [reach,hu] using H
    have h' := (List.nodup_finRange n).length_le_of_subset h
    simpa [reach_length] using h'

-- Reachability is the literal chronological full-duplex update, not a
-- simultaneous transitive closure within a round.
theorem mem_reach_append (s t : Schedule n) (u v : Vertex n) :
    v ∈ reach (s++t) u ↔ ∃ z, z ∈ reach s u ∧ v ∈ reach t z := by
  induction s generalizing u with
  | nil => simp [reach]
  | cons r rs ih =>
    simp only [List.cons_append, reach, List.mem_append, ih]
    constructor
    · intro h
      rcases h with ⟨z,hz,hv⟩ | ⟨z,hz,hv⟩
      · exact ⟨z,Or.inl hz,hv⟩
      · exact ⟨z,Or.inr hz,hv⟩
    · intro h
      obtain ⟨z,hz,hv⟩ := h
      rcases hz with hz | hz
      · exact Or.inl ⟨z,hz,hv⟩
      · exact Or.inr ⟨z,hz,hv⟩

theorem chronological_step (s : Schedule n) (r : Round n)
    (hinv : ∀ v, r (r v) = v) (u v : Vertex n) :
    v ∈ reach (s++[r]) u ↔ v ∈ reach s u ∨ r v ∈ reach s u := by
  rw [mem_reach_append]
  constructor
  · intro h
    obtain ⟨z,hz,hv⟩ := h
    simp only [reach,List.mem_append,List.mem_singleton] at hv
    rcases hv with h | h
    · exact Or.inl (h ▸ hz)
    · have h' : r v = z := by simpa [hinv] using congrArg r h
      exact Or.inr (h'.symm ▸ hz)
  · intro h
    rcases h with h | h
    · exact ⟨v,h,by simp [reach]⟩
    · exact ⟨r v,h,by simp [reach,hinv]⟩

-- General metric obstruction for odd graphs. A potential that increases by
-- at most one per legal edge is sufficient; a triangle inequality is not
-- needed. The common far-point condition is local, including idle moves.
theorem reach_distance {s : Schedule n} {E : Vertex n → Vertex n → Prop}
    (d : Vertex n → Vertex n → Nat)
    (h0 : ∀ u, d u u = 0)
    (h1 : ∀ u v, E u v → ∀ w, d u w ≤ d v w+1)
    (hv : Valid E s) {u v : Vertex n} (hr : v ∈ reach s u) :
    d u v ≤ s.length := by
  induction s generalizing u with
  | nil => simp [reach] at hr; subst v; simp [h0]
  | cons r rs ih =>
    have ht : Valid E rs := fun q hq => hv q (by simp [hq])
    simp only [reach,List.mem_append] at hr
    rcases hr with h | h
    · have H := ih ht h
      simp; omega
    · have H := ih ht h
      rcases (hv r (by simp) u).2 with he | he
      · rw [he] at H
        simp; omega
      · have I := h1 u (r u) he v
        simp; omega

theorem odd_geometry_bound {s : Schedule n} {E : Vertex n → Vertex n → Prop}
    (d : Vertex n → Vertex n → Nat) (D : Nat) (hD : 0 < D)
    (ho : n % 2 = 1)
    (h0 : ∀ u, d u u = 0)
    (h1 : ∀ u v, E u v → ∀ w, d u w ≤ d v w+1)
    (hfar : ∀ u v, v = u ∨ E u v → ∃ w, D ≤ d u w ∧ D ≤ d v w)
    (hv : Valid E s) (hc : Complete s) : D+2 ≤ s.length := by
  cases s with
  | nil =>
    let u : Vertex n := ⟨0,by omega⟩
    obtain ⟨w,hw,_⟩ := hfar u u (Or.inl rfl)
    have H := reach_distance d h0 h1 hv (hc u w)
    simp at H
    omega
  | cons r rs =>
    obtain ⟨u,hu⟩ := idle_exists (fun v => (hv r (by simp) v).1) ho
    have H (w : Vertex n) : w ∈ reach rs u := by
      have H' := hc u w
      simpa [reach,hu] using H'
    have ht : Valid E rs := fun q hq => hv q (by simp [hq])
    cases rs with
    | nil =>
      obtain ⟨w,hw,_⟩ := hfar u u (Or.inl rfl)
      have I := reach_distance d h0 h1 ht (H w)
      simp at I
      omega
    | cons q qs =>
      obtain ⟨w,hw,hw'⟩ := hfar u (q u) (ht q (by simp) u).2
      have I := H w
      have hqs : Valid E qs := fun a ha => ht a (by simp [ha])
      simp only [reach,List.mem_append] at I
      rcases I with I | I
      · have J := reach_distance d h0 h1 hqs I
        simp; omega
      · have J := reach_distance d h0 h1 hqs I
        simp; omega

-- Elementary cyclic distance and cyclic adjacency on bounded natural
-- coordinates. The adjacency is written without modulo to expose the
-- two possible ordinary edges and two wrap-around orientations.
def cd (n a b : Nat) : Nat := min (a-b+(b-a)) (n-(a-b+(b-a)))
def ca (n a b : Nat) : Prop := a+1=b ∨ b+1=a ∨ (a+1=n ∧ b=0) ∨ (b+1=n ∧ a=0)
instance (n a b : Nat) : Decidable (ca n a b) := by unfold ca; infer_instance

theorem cd_self (n a : Nat) : cd n a a = 0 := by simp [cd]

theorem cd_lip {n a b c : Nat} (ha : a<n) (hb : b<n) (hc : c<n)
    (h : ca n a b) : cd n a c ≤ cd n b c+1 := by
  unfold ca at h
  unfold cd
  simp only [Nat.min_def]
  split <;> split <;> omega

-- Every consecutive pair (or equal pair) on a cycle of odd length 2k+1
-- has a common antipode at distance k. This yields the common far-point
-- property for every odd-by-odd torus.
theorem cd_common_far {k a b : Nat} (ha : a<2*k+1) (hb : b<2*k+1)
    (h : a=b ∨ ca (2*k+1) a b) :
    ∃ c, c<2*k+1 ∧ cd (2*k+1) a c=k ∧ cd (2*k+1) b c=k := by
  unfold ca at h
  rcases h with h | h | h | h | h
  · subst b
    refine ⟨if a+k<2*k+1 then a+k else a+k-(2*k+1), ?_,?_,?_⟩
    · split <;> omega
    · simp only [cd,Nat.min_def]; split <;> split <;> omega
    · simp only [cd,Nat.min_def]; split <;> split <;> omega
  · refine ⟨if a+k+1<2*k+1 then a+k+1 else a+k+1-(2*k+1), ?_,?_,?_⟩
    · split <;> omega
    · simp only [cd,Nat.min_def]; split <;> split <;> omega
    · simp only [cd,Nat.min_def]; split <;> split <;> omega
  · refine ⟨if b+k+1<2*k+1 then b+k+1 else b+k+1-(2*k+1), ?_,?_,?_⟩
    · split <;> omega
    · simp only [cd,Nat.min_def]; split <;> split <;> omega
    · simp only [cd,Nat.min_def]; split <;> split <;> omega
  · refine ⟨k,by omega,?_,?_⟩ <;> simp only [cd,Nat.min_def] <;> split <;> omega
  · refine ⟨k,by omega,?_,?_⟩ <;> simp only [cd,Nat.min_def] <;> split <;> omega

def torusEdge (w h : Nat) (u v : Vertex (w*h)) : Prop :=
  (u.val % w = v.val % w ∧ ca h (u.val/w) (v.val/w)) ∨
  (u.val / w = v.val / w ∧ ca w (u.val%w) (v.val%w))
instance (w h : Nat) (u v : Vertex (w*h)) : Decidable (torusEdge w h u v) := by
  unfold torusEdge; infer_instance

def torusDist (w h : Nat) (u v : Vertex (w*h)) : Nat :=
  cd w (u.val%w) (v.val%w) + cd h (u.val/w) (v.val/w)

theorem coord_x {w h : Nat} (hw : 0<w) (v : Vertex (w*h)) : v.val%w<w := Nat.mod_lt _ hw

theorem coord_y {w h : Nat} (hw : 0<w) (v : Vertex (w*h)) : v.val/w<h := by
  apply (Nat.div_lt_iff_lt_mul hw).mpr
  simp [Nat.mul_comm]

theorem torus_dist_self (w h : Nat) (u : Vertex (w*h)) : torusDist w h u u=0 := by
  simp [torusDist,cd_self]

theorem torus_dist_lip {w h : Nat} (hw : 0<w) (u v : Vertex (w*h))
    (he : torusEdge w h u v) (z : Vertex (w*h)) :
    torusDist w h u z ≤ torusDist w h v z+1 := by
  rcases he with ⟨hx,hy⟩ | ⟨hy,hx⟩
  · have H := cd_lip (coord_y hw u) (coord_y hw v) (coord_y hw z) hy
    unfold torusDist
    rw [hx]
    omega
  · have H := cd_lip (coord_x hw u) (coord_x hw v) (coord_x hw z) hx
    unfold torusDist
    rw [hy]
    omega

theorem torus_common_far (a b : Nat) (u v : Vertex ((2*a+1)*(2*b+1)))
    (he : v=u ∨ torusEdge (2*a+1) (2*b+1) u v) :
    ∃ z, a+b ≤ torusDist (2*a+1) (2*b+1) u z ∧
          a+b ≤ torusDist (2*a+1) (2*b+1) v z := by
  let w := 2*a+1
  let h := 2*b+1
  have hw : 0<w := by simp [w]
  have hx : u.val%w = v.val%w ∨ ca w (u.val%w) (v.val%w) := by
    rcases he with rfl | ⟨hx,hy⟩ | ⟨hy,hx⟩
    · exact Or.inl rfl
    · exact Or.inl hx
    · exact Or.inr hx
  have hy : u.val/w = v.val/w ∨ ca h (u.val/w) (v.val/w) := by
    rcases he with rfl | ⟨hx,hy⟩ | ⟨hy,hx⟩
    · exact Or.inl rfl
    · exact Or.inr hy
    · exact Or.inl hy
  obtain ⟨x,hxl,hxu,hxv⟩ := cd_common_far (coord_x hw u) (coord_x hw v) hx
  obtain ⟨y,hyl,hyu,hyv⟩ := cd_common_far (coord_y hw u) (coord_y hw v) hy
  have hz : x+w*y < w*h := by
    have H := Nat.mul_le_mul_left w (show y+1 ≤ h from hyl)
    rw [Nat.mul_succ] at H
    omega
  let z : Vertex (w*h) := ⟨x+w*y,hz⟩
  have zx : z.val%w=x := by
    change (x+w*y)%w=x
    rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hxl]
  have zy : z.val/w=y := by
    change (x+w*y)/w=y
    rw [Nat.add_mul_div_left _ _ hw,Nat.div_eq_of_lt hxl,Nat.zero_add]
  refine ⟨z,?_,?_⟩
  · change a+b ≤ cd w (u.val%w) (z.val%w) + cd h (u.val/w) (z.val/w)
    rw [zx,zy,hxu,hyu]; exact Nat.le_refl _
  · change a+b ≤ cd w (v.val%w) (z.val%w) + cd h (v.val/w) (z.val/w)
    rw [zx,zy,hxv,hyv]; exact Nat.le_refl _

-- All odd side lengths >=3. No finite-size search or external theorem.
theorem odd_torus_lower (a b : Nat) (ha : 0<a) (hb : 0<b)
    {s : Schedule ((2*a+1)*(2*b+1))}
    (hv : Valid (torusEdge (2*a+1) (2*b+1)) s) (hc : Complete s) :
    a+b+2 ≤ s.length := by
  apply odd_geometry_bound (torusDist (2*a+1) (2*b+1)) (a+b) (by omega) ?_
    (torus_dist_self _ _) (torus_dist_lip (by omega)) (torus_common_far a b) hv hc
  rw [Nat.mul_mod]
  have ha' : (2*a+1)%2=1 := by omega
  have hb' : (2*b+1)%2=1 := by omega
  rw [ha',hb']

#print axioms idle_exists
#print axioms odd_size_bound
#print axioms chronological_step
#print axioms odd_geometry_bound
#print axioms odd_torus_lower
-- Modulo characterization of each cyclic coordinate (including wrap edges).
theorem ca_mod {n a b : Nat} (ha : a<n) (hb : b<n) :
    ca n a b ↔ (a+1)%n=b ∨ (b+1)%n=a := by
  have modstep (x : Nat) (hx : x<n) : (x+1)%n=if x+1=n then 0 else x+1 := by
    split
    · rename_i h; rw [h,Nat.mod_self]
    · apply Nat.mod_eq_of_lt; omega
  rw [modstep a ha,modstep b hb]
  unfold ca
  split <;> split <;> omega

-- A finite undirected matching relation is exactly an involution with
-- fixed points for idle vertices. These maps cover arbitrary schedules.
def IsMatching (E : Vertex n → Vertex n → Prop) (M : Vertex n → Vertex n → Prop) : Prop :=
  (∀ u v, M u v → u≠v ∧ E u v ∧ M v u) ∧
  (∀ u v w, M u v → M u w → v=w)

def call (r : Round n) (u v : Vertex n) : Prop := r u=v ∧ u≠v

theorem call_is_matching {E : Vertex n → Vertex n → Prop} {r : Round n}
    (hr : Legal E r) : IsMatching E (call r) := by
  constructor
  · intro u v h
    have H := hr u
    refine ⟨h.2,?_,?_,Ne.symm h.2⟩
    · rcases H.2 with he | he
      · exact False.elim (h.2 (he.symm.trans h.1))
      · simpa [h.1] using he
    · simpa [← h.1] using H.1
  · intro u v w hv hw
    exact hv.1.symm.trans hw.1

noncomputable def matching_partner (M : Vertex n → Vertex n → Prop) (u : Vertex n) : Vertex n := by
  classical
  exact if h : ∃ v, M u v then Classical.choose h else u

theorem matching_partner_eq {E : Vertex n → Vertex n → Prop} {M : Vertex n → Vertex n → Prop}
    (hm : IsMatching E M) {u v : Vertex n} (h : M u v) : matching_partner M u=v := by
  unfold matching_partner
  rw [dite_eq_left (show ∃ v, M u v from ⟨v,h⟩)]
  exact hm.2 u _ v (Classical.choose_spec _) h

theorem matching_partner_legal {E : Vertex n → Vertex n → Prop} {M : Vertex n → Vertex n → Prop}
    (hm : IsMatching E M) : Legal E (matching_partner M) := by
  intro u
  classical
  by_cases h : ∃ v, M u v
  · obtain ⟨v,hv⟩ := h
    rw [matching_partner_eq hm hv,matching_partner_eq hm (hm.1 u v hv).2.2]
    exact ⟨rfl,Or.inr (hm.1 u v hv).2.1⟩
  · have H : matching_partner M u=u := by simp [matching_partner,h]
    rw [H,H]
    exact ⟨rfl,Or.inl rfl⟩

theorem matching_partner_call {E : Vertex n → Vertex n → Prop} {M : Vertex n → Vertex n → Prop}
    (hm : IsMatching E M) (u v : Vertex n) : call (matching_partner M) u v ↔ M u v := by
  constructor
  · intro h
    classical
    by_cases H : ∃ z, M u z
    · obtain ⟨z,hz⟩ := H
      have hzv := (matching_partner_eq hm hz).symm.trans h.1
      simpa [hzv] using hz
    · have h' : matching_partner M u=u := by simp [matching_partner,H]
      exact False.elim (h.2 (h'.symm.trans h.1))
  · intro h
    exact ⟨matching_partner_eq hm h,(hm.1 u v h).1⟩

-- Literal relational schedule with simultaneous pre-round knowledge.
abbrev RelRound (n : Nat) := Vertex n → Vertex n → Prop
def RelValid (E : Vertex n → Vertex n → Prop) (s : List (RelRound n)) : Prop :=
  ∀ M ∈ s, IsMatching E M
def relReach : List (RelRound n) → Vertex n → Vertex n → Prop
  | [], u, v => u=v
  | M::ms, u, v => relReach ms u v ∨ ∃ z, M u z ∧ relReach ms z v
def RelComplete (s : List (RelRound n)) : Prop := ∀ u v, relReach s u v

theorem rel_partner_reach {E : Vertex n → Vertex n → Prop} {s : List (RelRound n)}
    (hv : RelValid E s) (u v : Vertex n) :
    relReach s u v ↔ v ∈ reach (s.map matching_partner) u := by
  induction s generalizing u with
  | nil => simp [relReach,reach,eq_comm]
  | cons M ms ih =>
    have hm := hv M (by simp)
    have ht : RelValid E ms := fun r hr => hv r (by simp [hr])
    simp only [relReach,List.map_cons,reach,List.mem_append,← ih ht]
    constructor
    · intro h
      rcases h with h | ⟨z,hz,h⟩
      · exact Or.inl h
      · rw [matching_partner_eq hm hz]
        exact Or.inr h
    · intro h
      rcases h with h | h
      · exact Or.inl h
      · by_cases he : matching_partner M u=u
        · simpa [he] using Or.inl h
        · exact Or.inr ⟨matching_partner M u,(matching_partner_call hm _ _).mp ⟨rfl,Ne.symm he⟩,h⟩

theorem rel_to_valid {E : Vertex n → Vertex n → Prop} {s : List (RelRound n)}
    (hv : RelValid E s) : Valid E (s.map matching_partner) := by
  intro r hr
  obtain ⟨M,hM,he⟩ := List.mem_map.mp hr
  rw [← he]
  exact matching_partner_legal (hv M hM)

theorem rel_odd_torus_lower (a b : Nat) (ha : 0<a) (hb : 0<b)
    {s : List (RelRound ((2*a+1)*(2*b+1)))}
    (hv : RelValid (torusEdge (2*a+1) (2*b+1)) s) (hc : RelComplete s) :
    a+b+2 ≤ s.length := by
  have h := odd_torus_lower a b ha hb (rel_to_valid hv)
    (fun u v => (rel_partner_reach hv u v).mp (hc u v))
  simpa using h

-- Explicit schedule checking is by kernel reduction of finite lists.
def partner : List (Vertex n × Vertex n) → Round n
  | [], v => v
  | (a,b)::rs, v => if a=v then b else if b=v then a else partner rs v

def validCheck (w h : Nat) (s : Schedule (w*h)) : Bool :=
  s.all (fun r => (List.finRange (w*h)).all (fun u =>
    decide (r (r u)=u ∧ (r u=u ∨ torusEdge w h u (r u)))))
-- Efficient independent chronological set update; membership is proved equal
-- to the literal path semantics, so deduplication cannot change the theorem.
def spread (s : Schedule n) (A : List (Vertex n)) : List (Vertex n) :=
  s.foldl (fun l r => (l ++ l.map r).eraseDups) A

theorem mem_spread (s : Schedule n) (A : List (Vertex n)) (v : Vertex n) :
    v ∈ spread s A ↔ ∃ u, u ∈ A ∧ v ∈ reach s u := by
  induction s generalizing A with
  | nil => simp [spread,reach]
  | cons r rs ih =>
    change v ∈ spread rs (A ++ A.map r).eraseDups ↔ _
    rw [ih]
    simp only [List.mem_eraseDups,List.mem_append,List.mem_map,reach]
    constructor
    · intro h
      obtain ⟨z,hz,hv⟩ := h
      rcases hz with hz | ⟨u,hu,he⟩
      · exact ⟨z,hz,Or.inl hv⟩
      · exact ⟨u,hu,Or.inr (he.symm ▸ hv)⟩
    · intro h
      obtain ⟨u,hu,hv⟩ := h
      rcases hv with hv | hv
      · exact ⟨u,Or.inl hu,hv⟩
      · exact ⟨r u,Or.inr ⟨u,hu,rfl⟩,hv⟩

def completeCheck (s : Schedule n) : Bool :=
  (List.finRange n).all (fun u =>
    let A := spread s [u]
    (List.finRange n).all (fun v => decide (v ∈ A)))

theorem valid_of_check {w h : Nat} {s : Schedule (w*h)} (hc : validCheck w h s = true) :
    Valid (torusEdge w h) s := by
  intro r hr u
  exact of_decide_eq_true ((List.all_eq_true.mp ((List.all_eq_true.mp hc) r hr)) u (List.mem_finRange u))

theorem complete_of_check {s : Schedule n} (hc : completeCheck s = true) : Complete s := by
  intro u v
  have H := of_decide_eq_true ((List.all_eq_true.mp ((List.all_eq_true.mp hc) u (List.mem_finRange u))) v (List.mem_finRange v))
  have I := (mem_spread s [u] v).mp H
  simpa using I

#print axioms ca_mod
#print axioms call_is_matching
#print axioms matching_partner_legal
#print axioms matching_partner_call
#print axioms rel_partner_reach
#print axioms rel_odd_torus_lower
theorem call_reach (s : Schedule n) (u v : Vertex n) :
    relReach (s.map call) u v ↔ v ∈ reach s u := by
  induction s generalizing u with
  | nil => simp [relReach,reach,eq_comm]
  | cons r rs ih =>
    simp only [List.map_cons,relReach,reach,List.mem_append,ih]
    constructor
    · intro h
      rcases h with h | ⟨z,hz,h⟩
      · exact Or.inl h
      · exact Or.inr (hz.1.symm ▸ h)
    · intro h
      rcases h with h | h
      · exact Or.inl h
      · by_cases he : r u=u
        · exact Or.inl (he ▸ h)
        · exact Or.inr ⟨r u,⟨rfl,Ne.symm he⟩,h⟩

def Exact (w h t : Nat) : Prop :=
  (∃ s : List (RelRound (w*h)), RelValid (torusEdge w h) s ∧ RelComplete s ∧ s.length=t) ∧
  ∀ s : List (RelRound (w*h)), RelValid (torusEdge w h) s → RelComplete s → t≤s.length

theorem exact_of_witness {w h t : Nat} {s : Schedule (w*h)}
    (hv : Valid (torusEdge w h) s) (hc : Complete s) (hlen : s.length=t)
    (hlower : ∀ q : Schedule (w*h), Valid (torusEdge w h) q → Complete q → t≤q.length) :
    Exact w h t := by
  constructor
  · refine ⟨s.map call,?_,?_,by simpa using hlen⟩
    · intro M hM
      obtain ⟨r,hr,he⟩ := List.mem_map.mp hM
      rw [← he]
      exact call_is_matching (hv r hr)
    · intro u v
      exact (call_reach s u v).mpr (hc u v)
  · intro q hq hqc
    have H := hlower (q.map matching_partner) (rel_to_valid hq)
      (fun u v => (rel_partner_reach hq u v).mp (hqc u v))
    simpa using H

-- The displayed coordinate enumeration is a bijection for all w,h>0.
def encode (w h : Nat) (x : Fin w) (y : Fin h) : Vertex (w*h) :=
  ⟨x.val+w*y.val, by
    have H := Nat.mul_le_mul_left w (show y.val+1≤h from y.isLt)
    rw [Nat.mul_succ] at H
    have hx := x.isLt
    omega⟩

theorem encode_x {w h : Nat} (x : Fin w) (y : Fin h) : (encode w h x y).val%w=x.val := by
  change (x.val+w*y.val)%w=x.val
  rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt x.isLt]

theorem encode_y {w h : Nat} (x : Fin w) (y : Fin h) : (encode w h x y).val/w=y.val := by
  have hw : 0<w := Nat.zero_lt_of_lt x.isLt
  change (x.val+w*y.val)/w=y.val
  rw [Nat.add_mul_div_left _ _ hw,Nat.div_eq_of_lt x.isLt,Nat.zero_add]

theorem encode_surj {w h : Nat} (hw : 0<w) (v : Vertex (w*h)) :
    ∃ (x : Fin w) (y : Fin h), encode w h x y=v := by
  refine ⟨⟨v.val%w,coord_x hw v⟩,⟨v.val/w,coord_y hw v⟩,?_⟩
  apply Fin.ext
  exact Nat.mod_add_div v.val w

theorem edge_encode {w h : Nat} (x a : Fin w) (y b : Fin h) :
    torusEdge w h (encode w h x y) (encode w h a b) ↔
    (x.val=a.val ∧ ((y.val+1)%h=b.val ∨ (b.val+1)%h=y.val)) ∨
    (y.val=b.val ∧ ((x.val+1)%w=a.val ∨ (a.val+1)%w=x.val)) := by
  unfold torusEdge
  rw [encode_x,encode_x,encode_y,encode_y,ca_mod y.isLt b.isLt,ca_mod x.isLt a.isLt]

#print axioms mem_spread
#print axioms exact_of_witness
#print axioms encode_surj
#print axioms edge_encode
-- Split certificates by individual source to bound kernel memory usage.
def sourceCheck (s : Schedule n) (u : Vertex n) : Bool :=
  let A := spread s [u]
  (List.finRange n).all (fun v => decide (v ∈ A))
theorem source_of_check {s : Schedule n} {u : Vertex n}
    (hc : sourceCheck s u = true) : ∀ v, v ∈ reach s u := by
  intro v
  have H := of_decide_eq_true ((List.all_eq_true.mp hc) v (List.mem_finRange v))
  have I := (mem_spread s [u] v).mp H
  simpa using I

end Gossip42
