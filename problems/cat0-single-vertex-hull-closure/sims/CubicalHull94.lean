import Std
set_option linter.unusedVariables false
set_option maxHeartbeats 1000000

namespace CubicalHull94

-- Algebra of a short chord from an interior anchor (a,b) to (0,-r).
def transfer (a b y : Rat) : Rat := (1+b*y)/a

theorem transfer_pos (a b y : Rat) (ha : 0<a) (hb : 0<b) (hy : 0<y) :
    0 < transfer a b y := by
  unfold transfer
  have h := Rat.mul_pos hb hy
  exact (Rat.lt_div_iff ha).2 (by grind)

theorem transfer_strictMono (a b x y : Rat) (ha : 0<a) (hb : 0<b) (hxy : x<y) :
    transfer a b x < transfer a b y := by
  unfold transfer
  have h := Rat.mul_lt_mul_of_pos_left hxy hb
  apply (Rat.div_lt_iff ha).2
  rw [Rat.div_mul_cancel (by grind : a ≠ 0)]
  grind

theorem reciprocal_transfer (a b r : Rat) (ha : 0<a) (hb : 0<b) (hr : 0<r) :
    1/(a*r/(b+r)) = transfer a b (1/r) := by
  unfold transfer
  have har := Rat.mul_pos ha hr
  have hbr : 0<b+r := by grind
  have hq : 0<a*r/(b+r) := (Rat.lt_div_iff hbr).2 (by grind)
  grind

-- If the next tight arc turns into the anchor's own sector, the two anchors
-- give a strictly better direct seed (outer/minimum reciprocal case).
theorem turn_obstruction (a b c d w e z : Rat)
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d)
    (hw : 0<w) (he : 0<e) (hz : 0<z)
    (h1 : a*e=1+b*w) (h2 : c*z=1+d*e) :
    (a+d)/(b*d+a*c) < z := by
  have hbd := Rat.mul_pos hb hd
  have hac := Rat.mul_pos ha hc
  have hden : 0<b*d+a*c := by grind
  have hx : (b*d+a*c)*z-(a+d)=d*b*(z+w) := by grind
  have hdb := Rat.mul_pos hd hb
  have hsum : 0<z+w := by grind
  have hpos := Rat.mul_pos hdb hsum
  have hi : a+d < z*(b*d+a*c) := by grind
  exact (Rat.div_lt_iff hden).2 hi

-- Reversing the next edge is possible unless the above turn occurs.
theorem tight_reverse_comparison (a b w e z : Rat) (ha : 0<a) (hb : 0<b)
    (ht : a*e=1+b*w) (hf : a*e≤1+b*z) : w≤z := by
  apply Classical.byContradiction
  intro h
  have hlt : z<w := by grind
  have hh := Rat.mul_lt_mul_of_pos_left hlt hb
  grind

-- Adjacent mutual tight arcs force the direct two-anchor chord seed, and
-- ac>bd is the exact short-angle condition.
theorem mutual_seed (a b c d e w : Rat)
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d)
    (he : 0<e) (hw : 0<w)
    (h1 : a*e-b*w=1) (h2 : c*w-d*e=1) :
    0<a*c-b*d ∧ (b+c)/(a*c-b*d)=e ∧ (a+d)/(a*c-b*d)=w := by
  have H1 : (a*c-b*d)*e=b+c := by grind
  have H2 : (a*c-b*d)*w=a+d := by grind
  have hdet : 0<a*c-b*d := by
    apply Classical.byContradiction
    intro hh
    have hle : a*c-b*d≤0 := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right hle (Rat.le_of_lt he)
    grind
  refine ⟨hdet, ?_, ?_⟩
  · grind
  · grind

-- A finite cycle with every second value nondecreasing is constant under
-- the two-step rotation, including even cycles with two different values.
theorem periodic_two_eq (x : Nat → Rat) (n : Nat) (hn : 0<n)
    (hp : ∀ i, x (i+n)=x i) (h : ∀ i, x i≤x (i+2)) :
    ∀ i, x (i+2)=x i := by
  have chain : ∀ (k i : Nat), x i≤x (i+2*k) := by
    intro k
    induction k with
    | zero => intro i; simp
    | succ k ih =>
      intro i
      have hs := h (i+2*k)
      have hi := ih i
      have eq : i+2*(k+1)=i+2*k+2 := by omega
      rw [eq]
      exact Rat.le_trans hi hs
  intro i
  have hc := chain (n-1) (i+2)
  have heq : i+2+2*(n-1)=(i+n)+n := by omega
  rw [heq,hp (i+n),hp i] at hc
  exact Rat.le_antisymm hc (h i)

-- Finite predecessor iteration and the exact n-round combinatorial bound.
def iter {α : Type} (f : α → α) : Nat → α → α
  | 0, x => x
  | k+1, x => f (iter f k x)

theorem iter_add {α : Type} (f : α → α) (a b : Nat) (x : α) :
    iter f (a+b) x = iter f b (iter f a x) := by
  induction b with
  | zero => rfl
  | succ b ih => simp [iter, ih]

theorem finite_repeat {n : Nat} (x : Nat → Fin n) :
    ∃ i j : Nat, i<j ∧ j≤n ∧ x i=x j := by
  classical
  apply Classical.byContradiction
  intro h
  let l := List.ofFn (fun i : Fin (n+1) => x i.val)
  have hl : l.length=n+1 := by simp [l]
  have hnd : l.Nodup := by
    apply List.nodup_iff_eq_of_getElem_eq.2
    intro i j hi hj he
    have hxy : x i=x j := by simpa only [l,List.getElem_ofFn] using he
    have hin : i≤n := by omega
    have hjn : j≤n := by omega
    by_cases hij : i<j
    · exact False.elim (h ⟨i,j,hij,hjn,hxy⟩)
    · by_cases hji : j<i
      · exact False.elim (h ⟨j,i,hji,hin,hxy.symm⟩)
      · omega
  have hh := hnd.length_le_of_subset (l₂:=List.finRange n) (fun _ _ => List.mem_finRange _)
  simp [hl] at hh
  omega

-- The cycle hypothesis is exactly what the mutual-seed calculation provides
-- for a tight predecessor walk. Thus some seed occurs in its first n vertices.
theorem seed_within {n : Nat} (f : Fin n → Fin n) (seed : Fin n → Prop)
    (hcycle : ∀ (x : Fin n) (k : Nat), 0<k → iter f k x=x →
       ∃ j : Nat, j<k ∧ seed (iter f j x)) (x : Fin n) :
    ∃ j : Nat, j<n ∧ seed (iter f j x) := by
  obtain ⟨i,j,hij,hjn,he⟩ := finite_repeat (fun i => iter f i x)
  let k := j-i
  have hk : 0<k := by dsimp [k]; omega
  have hij2 : i+k=j := by dsimp [k]; omega
  have hec : iter f k (iter f i x)=iter f i x := by
    rw [←iter_add,hij2,←he]
  obtain ⟨t,ht,hs⟩ := hcycle (iter f i x) k hk hec
  refine ⟨i+t,by dsimp [k] at ht; omega,?_⟩
  rw [iter_add]
  exact hs

-- A complete abstract outer-propagation theorem.  The hypotheses isolate
-- exactly the geometric chord tests: a turn into the old anchor sector
-- gives a better direct seed; otherwise the reversed arc exists; mutual
-- tight arcs give exact two-anchor seeds.  No finite-attainment assumption.
theorem outer_reachability {n : Nat}
    (f other : Fin n → Fin n) (seed : Fin n → Prop) (a b y : Fin n → Rat)
    (ha : ∀ v, 0<a v) (hb : ∀ v, 0<b v) (hy : ∀ v, 0<y v)
    (htight : ∀ v, ¬seed v → a v*y v=1+b v*y (f v))
    (hturn : ∀ v z, ¬seed v → ¬seed z → f z=v → other v=z →
       y z≤(a v+b z)/(b v*b z+a v*a z))
    (hreverse : ∀ v z, ¬seed v → ¬seed z → f z=v → other v≠z →
       a v*y v≤1+b v*y z)
    (hseed : ∀ v z, ¬seed v → ¬seed z → f z=v → other v≠z →
       0<a v*a z-b v*b z →
       (b v+a z)/(a v*a z-b v*b z)=y v →
       (a v+b z)/(a v*a z-b v*b z)=y z → seed v)
    (x : Fin n) : ∃ j : Nat, j<n ∧ seed (iter f j x) := by
  apply seed_within f seed _ x
  intro x k hk hcycle
  apply Classical.byContradiction
  intro hn
  let u : Nat → Fin n := fun i => iter f i x
  have hu : ∀ i, u (i+1)=f (u i) := by intro i; rfl
  have hp : ∀ i, u (i+k)=u i := by
    intro i
    unfold u
    rw [Nat.add_comm i k,iter_add,hcycle]
  have hns : ∀ i, ¬seed (u i) := by
    intro i
    induction i using Nat.strongRecOn with
    | ind i ih =>
      by_cases hi : i<k
      · intro hs
        exact hn ⟨i,hi,hs⟩
      · have heq : i-k+k=i := by omega
        rw [←heq,hp]
        exact ih (i-k) (by omega)
  have ht : ∀ i, a (u i)*y (u i)=1+b (u i)*y (u (i+1)) := by
    intro i
    rw [hu]
    exact htight _ (hns _)
  have nt : ∀ i, other (u (i+1))≠u i := by
    intro i heq
    have ho := turn_obstruction (a (u (i+1))) (b (u (i+1))) (a (u i)) (b (u i))
      (y (u (i+2))) (y (u (i+1))) (y (u i))
      (ha _) (hb _) (ha _) (hb _) (hy _) (hy _) (hy _) (ht (i+1)) (ht i)
    have hbound := hturn (u (i+1)) (u i) (hns _) (hns _) (hu i).symm heq
    grind
  have hc : ∀ i, y (u (i+2))≤y (u i) := by
    intro i
    have hh := hreverse (u (i+1)) (u i) (hns _) (hns _) (hu i).symm (nt i)
    exact tight_reverse_comparison _ _ _ _ _ (ha _) (hb _) (ht (i+1)) hh
  have hperiod : ∀ i, -y (u (i+k)) = -y (u i) := by intro i; rw [hp]
  have hmono : ∀ i, -y (u i) ≤ -y (u (i+2)) := by intro i; have := hc i; grind
  have heq := periodic_two_eq (fun i => -y (u i)) k hk hperiod hmono 0
  have h1 : a (u 1)*y (u 1)-b (u 1)*y (u 0)=1 := by
    have h := ht 1
    change -y (u 2) = -y (u 0) at heq
    grind
  have h2 : a (u 0)*y (u 0)-b (u 0)*y (u 1)=1 := by have := ht 0; grind
  obtain ⟨hd,hv,hz⟩ := mutual_seed (a (u 1)) (b (u 1)) (a (u 0)) (b (u 0))
    (y (u 1)) (y (u 0)) (ha _) (hb _) (ha _) (hb _) (hy _) (hy _) h1 h2
  exact hns 1 (hseed (u 1) (u 0) (hns _) (hns _) (hu 0).symm (nt 0) hd hv hz)

-- In the no-apex all-right case every two active original rays are
-- adjacent; triangle-freeness leaves at most two of them.  If both are
-- unseeded, their two predecessor edges must be mutual.
theorem inner_reachability_two {n : Nat} (hn : n≤2)
    (f : Fin n → Fin n) (seed : Fin n → Prop) (a b y : Fin n → Rat)
    (ha : ∀ v, 0<a v) (hb : ∀ v, 0<b v) (hy : ∀ v, 0<y v)
    (hnonloop : ∀ v, ¬seed v → f v≠v)
    (htight : ∀ v, ¬seed v → a v*y v=1+b v*y (f v))
    (hseed : ∀ v z, ¬seed v → ¬seed z → f v=z → f z=v →
       0<a v*a z-b v*b z →
       (b v+a z)/(a v*a z-b v*b z)=y v →
       (a v+b z)/(a v*a z-b v*b z)=y z → seed v)
    (x : Fin n) : ∃ j : Nat, j<n ∧ seed (iter f j x) := by
  by_cases hx : seed x
  · exact ⟨0,by have := x.isLt; omega,hx⟩
  · let z := f x
    have hxz : z≠x := hnonloop _ hx
    have hne : 2≤n := by
      have hxv := x.isLt
      have hzv := z.isLt
      have hval : z.val≠x.val := fun h => hxz (Fin.ext h)
      omega
    by_cases hz : seed z
    · exact ⟨1,by omega,hz⟩
    · have hzf : f z≠z := hnonloop _ hz
      have he : f z=x := by
        apply Fin.ext
        have h1 : (f z).val≠z.val := fun h => hzf (Fin.ext h)
        have h2 : z.val≠x.val := fun h => hxz (Fin.ext h)
        have h3 := (f z).isLt
        have h4 := z.isLt
        have h5 := x.isLt
        omega
      have e1 : a x*y x-b x*y z=1 := by have h := htight _ hx; change a x*y x=1+b x*y z at h; grind
      have e2 : a z*y z-b z*y x=1 := by have h := htight _ hz; rw [he] at h; grind
      obtain ⟨hd,hv,hw⟩ := mutual_seed (a x) (b x) (a z) (b z) (y x) (y z)
        (ha _) (hb _) (ha _) (hb _) (hy _) (hy _) e1 e2
      exact False.elim (hx (hseed x z hx hz rfl he hd hv hw))

-- Endpoint charging does not mix the two types.  A radial supporting
-- functional with positive (negative) directional slope has positive
-- (negative) intercept; every boundary term at equality is an outer
-- (inner) endpoint, respectively.
theorem outer_support_charge (r s t c d : Rat) (hr : 0<r) (hs : 0<s)
    (hd : 0<d) (he : r*d=c) (hterm : s*t=c) :
    0<t ∧ ∀ u : Rat, u*t≤c → u≤s := by
  have hc := Rat.mul_pos hr hd
  have ht : 0<t := by
    apply Classical.byContradiction
    intro h
    have ht0 : t≤0 := by grind
    have hh := Rat.mul_le_mul_of_nonneg_left ht0 (Rat.le_of_lt hs)
    grind
  refine ⟨ht,?_⟩
  intro u hu
  apply Classical.byContradiction
  intro hn
  have hu' : s<u := by grind
  have hh := Rat.mul_lt_mul_of_pos_right hu' ht
  grind

theorem inner_support_charge (r s t c d : Rat) (hr : 0<r) (hs : 0<s)
    (hd : d<0) (he : r*d=c) (hterm : s*t=c) :
    t<0 ∧ ∀ u : Rat, u*t≤c → s≤u := by
  have hc : c<0 := by
    have hh := Rat.mul_lt_mul_of_pos_left hd hr
    grind
  have ht : t<0 := by
    apply Classical.byContradiction
    intro h
    have ht0 : 0≤t := by grind
    have hh := Rat.mul_nonneg (Rat.le_of_lt hs) ht0
    grind
  refine ⟨ht,?_⟩
  intro u hu
  apply Classical.byContradiction
  intro hn
  have hu' : u<s := by grind
  have hp : 0< -t := by grind
  have hh := Rat.mul_lt_mul_of_pos_right hu' hp
  grind

-- A missing refined endpoint of one fixed type charges a new original
-- endpoint of the SAME type.  Monotone presence and N possible original
-- endpoints force all refined endpoints of this type by round N.  Apply
-- twice in parallel; the bound is N rather than 2*N.
theorem type_charge_bound (count : Nat → Nat) (missing : Nat → Prop) (n : Nat)
    (hpersist : ∀ k, missing (k+1) → missing k)
    (hcharge : ∀ k, missing k → count (k+1)<count k)
    (hinit : count 0≤n) : ¬missing n := by
  intro hn
  have before : ∀ k≤n, missing k := by
    have h : ∀ d : Nat, d≤n → missing (n-d) := by
      intro d
      induction d with
      | zero => intro hd; simpa using hn
      | succ d ih =>
        intro hd
        have hh := ih (by omega : d≤n)
        have he : n-d=(n-(d+1))+1 := by omega
        rw [he] at hh
        exact hpersist _ hh
    intro k hk
    have hh := h (n-k) (by omega)
    have he : n-(n-k)=k := by omega
    rwa [he] at hh
  have bound : ∀ k≤n+1, count k+k≤count 0 := by
    intro k
    induction k with
    | zero => intro; simp
    | succ k ih =>
      intro hk
      have hh := ih (by omega)
      have hc := hcharge k (before k (by omega))
      omega
  have hh := bound (n+1) (by omega)
  omega

-- Lower-bound path: the root first appears in round 1, each transfer
-- y -> y+1 increases the reciprocal by exactly one.  At round k the
-- reachable path indices are precisely those < k (root index zero).
def reach (k i : Nat) : Prop := i<k

theorem path_reach_step (k i : Nat) :
    reach (k+1) i ↔ reach k i ∨ i=0 ∨ (∃ j : Nat, reach k j ∧ (j+1=i ∨ i+1=j)) := by
  unfold reach
  constructor
  · intro h
    by_cases hi : i<k
    · exact Or.inl hi
    · by_cases hz : i=0
      · exact Or.inr (Or.inl hz)
      · exact Or.inr (Or.inr ⟨i-1,by omega,Or.inl (by omega)⟩)
  · rintro (h|h|⟨j,hj,hij⟩) <;> omega

theorem path_value_step (i : Nat) : transfer 1 1 (i+1 : Rat) = (i+2 : Rat) := by
  simp [transfer]
  grind

theorem path_lower_exact (n : Nat) (hn : 0<n) :
    ¬reach (n-1) (n-1) ∧ reach n (n-1) := by
  simp [reach]
  omega

-- Energy continuation: square comparison follows from the actual slope
-- inequalities, with equality forcing a distinct opposite slope partner.
theorem energy_outer (d g : Rat) (h1 : 0≤g+d) (h2 : 0≤g-d) :
    d*d≤g*g := by
  have h := Rat.mul_nonneg h1 h2
  grind

theorem energy_inner (d g : Rat) (h1 : g+d≤0) (h2 : g-d≤0) :
    d*d≤g*g := by
  have ha : 0≤ -(g+d) := by grind
  have hb : 0≤ -(g-d) := by grind
  have h := Rat.mul_nonneg ha hb
  grind

theorem equal_energy_partner (d g : Rat) (he : d*d=g*g) :
    g+d=0 ∨ g-d=0 := by
  have h : (g+d)*(g-d)=0 := by grind
  exact Rat.mul_eq_zero.mp h

#print axioms reciprocal_transfer
#print axioms transfer_strictMono
#print axioms turn_obstruction
#print axioms tight_reverse_comparison
#print axioms mutual_seed
#print axioms periodic_two_eq
#print axioms finite_repeat
#print axioms seed_within
#print axioms outer_reachability
#print axioms inner_reachability_two
#print axioms outer_support_charge
#print axioms inner_support_charge
#print axioms type_charge_bound
#print axioms path_reach_step
#print axioms path_value_step
#print axioms path_lower_exact
#print axioms energy_outer
#print axioms energy_inner
#print axioms equal_energy_partner

end CubicalHull94
