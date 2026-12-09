import Std

/-! Core reductions for the finite directed-cycle / extension method.
    No computed cycle census is asserted here. -/
namespace SunCycle99

def walk {A : Type} (f : A → A) (a : A) : Nat → A
  | 0 => a
  | n+1 => walk f (f a) n

def labels {A : Type} (f : A → A) (r : A → Nat) (a : A) : Nat → List Nat
  | 0 => []
  | n+1 => r a :: labels f r (f a) n

@[simp] theorem walk_zero {A : Type} (f : A → A) (a : A) : walk f a 0 = a := rfl

@[simp] theorem walk_add {A : Type} (f : A → A) (a : A) (i j : Nat) :
    walk f a (i+j) = walk f (walk f a i) j := by
  induction i generalizing a with
  | zero => simp [walk]
  | succ i ih => simpa [Nat.succ_add, walk] using ih (f a)

@[simp] theorem labels_length {A : Type} (f : A → A) (r : A → Nat) (a : A) (l : Nat) :
    (labels f r a l).length = l := by
  induction l generalizing a with
  | zero => rfl
  | succ l ih => simp [labels, ih]

theorem labels_range {A : Type} (f : A → A) (r : A → Nat) (a : A) (l n : Nat)
    (hr : ∀ a, 0 < r a ∧ r a < n) :
    ∀ q ∈ labels f r a l, 0 < q ∧ q < n := by
  induction l generalizing a with
  | zero => simp [labels]
  | succ l ih =>
    intro q hq
    simp only [labels, List.mem_cons] at hq
    rcases hq with h | h
    · subst q; exact hr a
    · exact ih (f a) q h

theorem prod_bound {A : Type} (f : A → A) (r : A → Nat) (a : A) (l n : Nat)
    (hn : 0 < n) (hr : ∀ a, 0 < r a ∧ r a < n) :
    0 < (labels f r a l).prod ∧ (labels f r a l).prod ≤ n^l ∧
      (0 < l → (labels f r a l).prod < n^l) := by
  induction l generalizing a with
  | zero => simp [labels]
  | succ l ih =>
    obtain ⟨hp, hle, _⟩ := ih (f a)
    simp only [labels, List.prod_cons, Nat.pow_succ]
    have hlt : r a * (labels f r (f a) l).prod < n^l * n := by
      calc
        r a * (labels f r (f a) l).prod ≤ r a * n^l := Nat.mul_le_mul_left _ hle
        _ < n * n^l := Nat.mul_lt_mul_of_pos_right (hr a).2 (Nat.pow_pos hn)
        _ = n^l * n := Nat.mul_comm _ _
    exact ⟨Nat.mul_pos (hr a).1 hp, Nat.le_of_lt hlt, fun _ => hlt⟩

-- Multiplication of congruences, using only natural-number remainders.
theorem mul_cong {a b m : Nat} (h : a % m = b % m) (c : Nat) :
    (c*a)%m = (c*b)%m := by
  rw [Nat.mul_mod c a m, Nat.mul_mod c b m, h]

theorem walk_cong {A : Type} (f : A → A) (r x : A → Nat) (m n : Nat)
    (h : ∀ a, (n*x a)%m = (r a*x (f a))%m) (a : A) (l : Nat) :
    (n^l*x a)%m = ((labels f r a l).prod*x (walk f a l))%m := by
  induction l generalizing a with
  | zero => simp [labels, walk]
  | succ l ih =>
    simp only [Nat.pow_succ, Nat.mul_assoc, labels, List.prod_cons, walk]
    calc
      (n^l*(n*x a))%m = (n^l*(r a*x (f a)))%m := mul_cong (h a) _
      _ = (r a*(n^l*x (f a)))%m := by congr 1; ac_rfl
      _ = (r a*((labels f r (f a) l).prod*x (walk f (f a) l)))%m := mul_cong (ih (f a)) _

-- Cancellation by the unit coordinate; no primality of the modulus required.
theorem cycle_divisor {A : Type} (f : A → A) (r x : A → Nat) (m n : Nat)
    (h : ∀ a, (n*x a)%m = (r a*x (f a))%m)
    (hu : ∀ a, Nat.Coprime m (x a)) (a : A) (l : Nat)
    (hc : walk f a l = a) : m ∣ n^l - (labels f r a l).prod := by
  have he := walk_cong f r x m n h a l
  rw [hc] at he
  have hd : m ∣ n^l*x a - (labels f r a l).prod*x a :=
    Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq he)
  rw [← Nat.sub_mul] at hd
  exact (hu a).dvd_of_dvd_mul_right hd

-- A finite pigeonhole argument: a walk of k steps in k vertices repeats.
theorem walk_repeat {k : Nat} (f : Fin k → Fin k) (a : Fin k) :
    ∃ i j : Nat, i < j ∧ j ≤ k ∧ walk f a i = walk f a j := by
  classical
  apply Classical.byContradiction
  intro hn
  let L : List (Fin k) := List.ofFn (fun t : Fin (k+1) => walk f a t.val)
  have hL : L.length = k+1 := List.length_ofFn
  have hd : L.Nodup := by
    rw [List.nodup_iff_eq_of_getElem_eq]
    intro i j hi hj he
    have hi' : i ≤ k := by omega
    have hj' : j ≤ k := by omega
    have he' : walk f a i = walk f a j := by
      simpa only [L, List.getElem_ofFn] using he
    apply Classical.byContradiction
    intro hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · exact hn ⟨i,j,hlt,hj',he'⟩
    · exact hn ⟨j,i,hgt,hi',he'.symm⟩
  have hl := hd.length_le_of_subset (l₂ := List.finRange k) (fun {v} _ => List.mem_finRange v)
  rw [hL, List.length_finRange] at hl
  omega

theorem closed_walk {k : Nat} (f : Fin k → Fin k) (a : Fin k) :
    ∃ b : Fin k, ∃ l : Nat, 0 < l ∧ l ≤ k ∧ walk f b l = b := by
  obtain ⟨i,j,hij,hjk,he⟩ := walk_repeat f a
  refine ⟨walk f a i, j-i, by omega, by omega, ?_⟩
  have h : i+(j-i)=j := by omega
  rw [← walk_add, h, ← he]

-- Existence of a shortest positive closed walk, by finite strong induction.
theorem minimal_closed {A : Type} (f : A → A) (K : Nat)
    (h : ∃ b : A, ∃ l : Nat, 0 < l ∧ l ≤ K ∧ walk f b l = b) :
    ∃ b : A, ∃ l : Nat, 0 < l ∧ l ≤ K ∧ walk f b l = b ∧
      (∀ c : A, ∀ t : Nat, 0 < t → t < l → walk f c t ≠ c) := by
  classical
  induction K using Nat.strongRecOn with
  | ind K ih =>
    by_cases hsmall : ∃ b : A, ∃ l : Nat, 0 < l ∧ l < K ∧ walk f b l = b
    · obtain ⟨b,l,hl,hlt,hc⟩ := hsmall
      obtain ⟨c,t,ht,htl,hct,hm⟩ := ih l hlt ⟨b,l,hl,Nat.le_refl _,hc⟩
      exact ⟨c,t,ht,by omega,hct,hm⟩
    · obtain ⟨b,l,hl,hle,hc⟩ := h
      refine ⟨b,l,hl,hle,hc,?_⟩
      intro c t ht htl he
      exact hsmall ⟨c,t,ht,by omega,he⟩

theorem simple_closed {k : Nat} (f : Fin k → Fin k) (a : Fin k) :
    ∃ b : Fin k, ∃ l : Nat, 0 < l ∧ l ≤ k ∧ walk f b l = b ∧
      (∀ i j : Nat, i < j → j < l → walk f b i ≠ walk f b j) := by
  obtain ⟨b,l,hl,hle,hc,hm⟩ := minimal_closed f k (closed_walk f a)
  refine ⟨b,l,hl,hle,hc,?_⟩
  intro i j hi hj he
  have h : i+(j-i)=j := by omega
  apply hm (walk f b i) (j-i) (by omega) (by omega)
  rw [← walk_add, h, ← he]

-- The literal divisibility and simplicity conclusion used to enumerate
-- cycles, with the original hypothesis that every coordinate has a forced
-- smaller-labelled outgoing edge. Coordinates must be units mod m.
theorem forced_cycle {k : Nat} (x : Fin k → Nat) (m n : Nat) (a : Fin k)
    (hm : n < m) (hn : 0 < n) (hu : ∀ v, Nat.Coprime m (x v))
    (hout : ∀ v, ∃ w : Fin k, ∃ r : Nat, 0 < r ∧ r < n ∧ (n*x v)%m=(r*x w)%m) :
    ∃ f : Fin k → Fin k, ∃ r : Fin k → Nat, ∃ b : Fin k, ∃ l : Nat,
      2 ≤ l ∧ l ≤ k ∧ walk f b l=b ∧
      (∀ i j : Nat, i<j → j<l → walk f b i ≠ walk f b j) ∧
      (∀ q ∈ labels f r b l, 0<q ∧ q<n) ∧
      (labels f r b l).length=l ∧ 0 < n^l-(labels f r b l).prod ∧
      m ∣ n^l-(labels f r b l).prod ∧
      (∀ v, (n*x v)%m=(r v*x (f v))%m) := by
  classical
  let f : Fin k → Fin k := fun v => Classical.choose (hout v)
  let r : Fin k → Nat := fun v => Classical.choose (Classical.choose_spec (hout v))
  have hrs : ∀ v, 0<r v ∧ r v<n ∧ (n*x v)%m=(r v*x (f v))%m :=
    fun v => Classical.choose_spec (Classical.choose_spec (hout v))
  obtain ⟨b,l,hl,hk,hc,hs⟩ := simple_closed f a
  have he : ∀ v, (n*x v)%m=(r v*x (f v))%m := fun v => (hrs v).2.2
  have hd := cycle_divisor f r x m n he hu b l hc
  have hr : ∀ v, 0<r v ∧ r v<n := fun v => ⟨(hrs v).1,(hrs v).2.1⟩
  have hb := (prod_bound f r b l n hn hr).2.2 hl
  have ht : 2 ≤ l := by
    apply Classical.byContradiction
    intro hnot
    have h1 : l=1 := by omega
    subst l
    simp [labels] at hd
    have hpos : 0 < n-r b := by have := (hr b).2; omega
    have hle := Nat.le_of_dvd hpos hd
    omega
  exact ⟨f,r,b,l,ht,hk,hc,hs,labels_range f r b l n hr,labels_length f r b l,
    by omega,hd,he⟩


/-! Assignment semantics: coordinates and coefficients are both used exactly
once, via permutations of their lists. The product list is duplicate-free. -/
abbrev Pair := Nat × Nat

def prodmod (m : Nat) (p : Pair) : Nat := (p.1*p.2)%m

def Valid (m : Nat) (xs bs : List Nat) (L : List Pair) : Prop :=
  (L.map Prod.fst).Perm xs ∧ (L.map Prod.snd).Perm bs ∧
  (L.map (prodmod m)).Nodup

def Solvable (m : Nat) (xs bs : List Nat) : Prop := ∃ L, Valid m xs bs L

theorem valid_pair_mem {m xs bs L} (h : Valid m xs bs L) {p : Pair} (hp : p ∈ L) :
    p.1 ∈ xs ∧ p.2 ∈ bs :=
  ⟨h.1.mem_iff.mp (List.mem_map.mpr ⟨p,hp,rfl⟩),
   h.2.1.mem_iff.mp (List.mem_map.mpr ⟨p,hp,rfl⟩)⟩

theorem valid_append {m : Nat} {xs ys bs cs : List Nat} {L R : List Pair}
    (hL : Valid m xs bs L) (hR : Valid m ys cs R)
    (hcross : ∀ p ∈ L, ∀ q ∈ R, prodmod m p ≠ prodmod m q) :
    Valid m (xs++ys) (bs++cs) (L++R) := by
  refine ⟨?_,?_,?_⟩
  · simpa only [List.map_append] using hL.1.append hR.1
  · simpa only [List.map_append] using hL.2.1.append hR.2.1
  · rw [List.map_append, List.nodup_append]
    refine ⟨hL.2.2,hR.2.2,?_⟩
    intro u hu v hv
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hu
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hv
    exact hcross p hp q hq

theorem solvable_perm {m xs ys bs cs}
    (h : Solvable m xs bs) (hx : xs.Perm ys) (hb : bs.Perm cs) :
    Solvable m ys cs := by
  obtain ⟨L,hL⟩ := h
  exact ⟨L,hL.1.trans hx,hL.2.1.trans hb,hL.2.2⟩

theorem valid_single (m x b : Nat) : Valid m [x] [b] [(x,b)] := by
  simp [Valid]

-- If deleting any coordinate and the last exponent permits an assignment,
-- an unsolvable input forces an outgoing collision at each coordinate.
theorem counterexample_edge {m n : Nat} {xs bs : List Nat}
    (hx : xs.Nodup) (hbs : ∀ b ∈ bs, 0<b ∧ b<n)
    (hprefix : ∀ x ∈ xs, Solvable m (xs.erase x) bs)
    (hbad : ¬Solvable m xs (bs++[n])) :
    ∀ x ∈ xs, ∃ y ∈ xs, y ≠ x ∧ ∃ b : Nat,
      0<b ∧ b<n ∧ (n*x)%m=(b*y)%m := by
  classical
  intro x hxm
  obtain ⟨L,hL⟩ := hprefix x hxm
  have hcollision : ∃ p ∈ L, prodmod m p = prodmod m (x,n) := by
    apply Classical.byContradiction
    intro hno
    have hv := valid_append hL (valid_single m x n) (by
      intro p hp q hq he
      simp only [List.mem_singleton] at hq
      subst q
      exact hno ⟨p,hp,he⟩)
    have hp : (xs.erase x ++ [x]).Perm xs :=
      List.perm_append_comm.trans (List.perm_cons_erase hxm).symm
    exact hbad (solvable_perm ⟨L++[(x,n)],hv⟩ hp (List.Perm.refl _))
  obtain ⟨p,hp,he⟩ := hcollision
  obtain ⟨hy,hb⟩ := valid_pair_mem hL hp
  obtain ⟨hne,hym⟩ := hx.mem_erase_iff.mp hy
  have hb' := hbs p.2 hb
  exact ⟨p.1,hym,hne,p.2,hb'.1,hb'.2,by simpa [prodmod, Nat.mul_comm] using he.symm⟩

-- F is the exact set of coordinates outside the prefix that can collide
-- with at least one assigned prefix product under a remaining coefficient.
def Forbidden (m : Nat) (xs cs : List Nat) (L : List Pair) (x : Nat) : Prop :=
  x ∉ xs ∧ ∃ p ∈ L, ∃ c ∈ cs, prodmod m p = (x*c)%m

theorem extension_of_avoid {m : Nat} {xs ys bs cs : List Nat} {L : List Pair}
    (hL : Valid m xs bs L) (hR : Solvable m ys cs)
    (hd : ∀ y ∈ ys, y ∉ xs)
    (ha : ∀ y ∈ ys, ¬Forbidden m xs cs L y) :
    Solvable m (xs++ys) (bs++cs) := by
  obtain ⟨R,hR⟩ := hR
  refine ⟨L++R,valid_append hL hR ?_⟩
  intro p hp q hq he
  obtain ⟨hy,hc⟩ := valid_pair_mem hR hq
  exact ha q.1 hy ⟨hd q.1 hy,p,hp,q.2,hc,he⟩

theorem bad_extension_hits {m : Nat} {xs ys bs cs : List Nat} {L : List Pair}
    (hL : Valid m xs bs L) (hR : Solvable m ys cs)
    (hd : ∀ y ∈ ys, y ∉ xs)
    (hb : ¬Solvable m (xs++ys) (bs++cs)) :
    ∃ y ∈ ys, Forbidden m xs cs L y := by
  classical
  apply Classical.byContradiction
  intro h
  exact hb (extension_of_avoid hL hR hd (fun y hy hf => h ⟨y,hy,hf⟩))

-- More pairwise disjoint forbidden sets than remaining coordinates imply
-- extension impossible for a counterexample. No probability assumption.
theorem disjoint_hits_bound {k : Nat} {ys : List Nat} (F : Fin k → Nat → Prop)
    (hd : ∀ i j, i ≠ j → ∀ y, F i y → ¬ F j y)
    (hh : ∀ i, ∃ y ∈ ys, F i y) : k ≤ ys.length := by
  classical
  let w : Fin k → Nat := fun i => Classical.choose (hh i)
  have hw : ∀ i, w i ∈ ys ∧ F i (w i) := fun i => Classical.choose_spec (hh i)
  let L : List Nat := List.ofFn w
  have hL : L.length=k := List.length_ofFn
  have hn : L.Nodup := by
    rw [List.nodup_iff_eq_of_getElem_eq]
    intro i j hi hj he
    let ii : Fin k := ⟨i,by omega⟩
    let jj : Fin k := ⟨j,by omega⟩
    have he' : w ii=w jj := by simpa only [L,List.getElem_ofFn,ii,jj] using he
    by_cases h : i=j
    · exact h
    · have hne : ii ≠ jj := fun h' => h (congrArg Fin.val h')
      exact False.elim (hd ii jj hne (w ii) (hw ii).2 (he' ▸ (hw jj).2))
  have hsub : L ⊆ ys := by
    intro y hy
    obtain ⟨i,hi⟩ := List.mem_ofFn.mp hy
    exact hi ▸ (hw i).1
  simpa only [hL] using hn.length_le_of_subset hsub

-- The coefficient-ratio Sidon property of the largest suffix, checked
-- literally (all smaller suffixes are subsets). Distinct ordered ratios
-- have unequal cross-products before reduction modulo m.
def hiCoeff (i : Fin 6) : Nat := i.val+5

theorem suffix_ratio_sidon : ∀ a b c d : Fin 6,
    a ≠ b → c ≠ d → hiCoeff a * hiCoeff d = hiCoeff c * hiCoeff b → a=c ∧ b=d := by
  decide

theorem suffix_ratio_sidon_mod (m : Nat) (hm : 100<m) (a b c d : Fin 6)
    (hab : a ≠ b) (hcd : c ≠ d)
    (he : (hiCoeff a*hiCoeff d)%m=(hiCoeff c*hiCoeff b)%m) : a=c ∧ b=d := by
  have h1 : hiCoeff a ≤ 10 := by unfold hiCoeff; omega
  have h2 : hiCoeff b ≤ 10 := by unfold hiCoeff; omega
  have h3 : hiCoeff c ≤ 10 := by unfold hiCoeff; omega
  have h4 : hiCoeff d ≤ 10 := by unfold hiCoeff; omega
  have h5 : hiCoeff a*hiCoeff d < m := Nat.lt_of_le_of_lt (Nat.mul_le_mul h1 h4) hm
  have h6 : hiCoeff c*hiCoeff b < m := Nat.lt_of_le_of_lt (Nat.mul_le_mul h3 h2) hm
  rw [Nat.mod_eq_of_lt h5,Nat.mod_eq_of_lt h6] at he
  exact suffix_ratio_sidon a b c d hab hcd he

#print axioms forced_cycle
#print axioms counterexample_edge
#print axioms extension_of_avoid
#print axioms bad_extension_hits
#print axioms disjoint_hits_bound
#print axioms suffix_ratio_sidon
#print axioms suffix_ratio_sidon_mod

end SunCycle99
