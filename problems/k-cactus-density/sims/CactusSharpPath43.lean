import CactusHalf46

namespace CactusSharpPath43
open CactusHalf46

-- All families are lists with no repeated elements. No graph cardinality oracle.
def cart (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap (fun x => ys.map (fun y => (x,y)))

theorem mem_cart (xs : List α) (ys : List β) (z : α × β) :
    z ∈ cart xs ys ↔ z.1 ∈ xs ∧ z.2 ∈ ys := by
  rcases z with ⟨x,y⟩
  simp [cart, List.mem_flatMap, List.mem_map]

theorem length_cart (xs : List α) (ys : List β) :
    (cart xs ys).length = xs.length * ys.length := by
  induction xs with
  | nil => simp [cart]
  | cons x xs ih =>
    change ((ys.map (fun y => (x,y))) ++ cart xs ys).length = (xs.length+1)*ys.length
    rw [List.length_append, List.length_map, ih, Nat.succ_mul, Nat.add_comm]

-- Local injectivity suffices to obtain a duplicate-free image.
theorem nodup_map_on (xs : List α) (f : α → β) (hn : xs.Nodup)
    (hinj : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
      have hh := hinj a (by simp) b (by simp [hb]) he.symm
      exact hn.1 (hh ▸ hb)
    · apply ih hn.2
      intro x hx y hy he
      exact hinj x (by simp [hx]) y (by simp [hy]) he

-- Dependent cartesian product. Distinct first coordinates separate the fibers.
def dep (xs : List α) (ys : α → List β) : List (α × β) :=
  xs.flatMap (fun x => (ys x).map (fun y => (x,y)))

theorem mem_dep (xs : List α) (ys : α → List β) (z : α × β) :
    z ∈ dep xs ys ↔ z.1 ∈ xs ∧ z.2 ∈ ys z.1 := by
  rcases z with ⟨x,y⟩
  simp [dep, List.mem_flatMap, List.mem_map]

theorem nodup_dep (xs : List α) (ys : α → List β) (hn : xs.Nodup)
    (hy : ∀ x ∈ xs, (ys x).Nodup) : (dep xs ys).Nodup := by
  induction xs with
  | nil => simp [dep]
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    change ((ys a).map (fun y => (a,y)) ++ dep xs ys).Nodup
    rw [List.nodup_append]
    refine ⟨nodup_map_on _ _ (hy a (by simp)) ?_, ih hn.2 (fun x hx => hy x (by simp [hx])), ?_⟩
    · intro u hu v hv he
      exact congrArg Prod.snd he
    · intro u hu v hv he
      obtain ⟨y,hy0,hu0⟩ := List.mem_map.mp hu
      subst u
      subst v
      exact hn.1 ((mem_dep xs ys (a,y)).mp hv).1

theorem nodup_cart (xs : List α) (ys : List β) (hx : xs.Nodup) (hy : ys.Nodup) :
    (cart xs ys).Nodup := nodup_dep xs (fun _ => ys) hx (fun _ _ => hy)

theorem dep_lower (xs : List α) (ys : α → List β) (k : Nat)
    (h : ∀ x ∈ xs, k ≤ (ys x).length) : k * xs.length ≤ (dep xs ys).length := by
  induction xs with
  | nil => simp [dep]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    change k * (xs.length+1) ≤ ((ys a).map (fun y => (a,y)) ++ dep xs ys).length
    rw [Nat.mul_succ, List.length_append, List.length_map]
    omega

theorem count_injection (xs : List α) (ys : List β) (f : α → β) (hn : xs.Nodup)
    (hinj : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b)
    (hmem : ∀ a ∈ xs, f a ∈ ys) : xs.length ≤ ys.length := by
  have h := (nodup_map_on xs f hn hinj).length_le_of_subset (l₂ := ys) (by
    intro b hb
    obtain ⟨a,ha,he⟩ := List.mem_map.mp hb
    subst b
    exact hmem a ha)
  simpa using h

variable {α : Type} [BEq α] [LawfulBEq α]

-- A shift immediately after a specified vertex places that vertex last.
theorem shift_last (xs : List α) (i : Nat) (v : α) (hi : i < xs.length)
    (hv : xs[i]? = some v) : (shift xs (i+1)).getLast? = some v := by
  unfold shift
  rw [List.getLast?_append, List.getLast?_take]
  simp [hv]

def cutTag (xs : List α) (i : Nat) (v : α) : Nat := (rot xs i).idxOf v

def cutExtend (xs : List α) (i : Nat) (e : α × α) : List α :=
  shift (rot xs i) (cutTag xs i e.1+1) ++ [e.2]

def Cross (adj : α → α → Prop) (xs : List α) (e : α × α) : Prop :=
  e.1 ∈ xs ∧ e.2 ∉ xs ∧ adj e.1 e.2

theorem cutTag_lt (xs : List α) (i : Nat) (e : α × α) (h : e.1 ∈ xs) :
    cutTag xs i e.1 < xs.length := by
  unfold cutTag
  rw [← rot_len xs i]
  exact List.idxOf_lt_length_iff.mpr ((rot_perm xs i).mem_iff.mpr h)

theorem cutLast (xs : List α) (i : Nat) (e : α × α) (h : e.1 ∈ xs) :
    (shift (rot xs i) (cutTag xs i e.1+1)).getLast? = some e.1 := by
  have hi := List.idxOf_lt_length_iff.mpr ((rot_perm xs i).mem_iff.mpr h)
  apply shift_last _ _ _ hi
  rw [List.getElem?_eq_getElem hi, List.getElem_idxOf hi]

theorem literal_cut_extension (adj : α → α → Prop) (xs : List α) (i : Nat)
    (e : α × α) (hn : xs.Nodup) (hc : Closed adj (rot xs i)) (he : Cross adj xs e) :
    Walk adj (cutExtend xs i e) ∧ (cutExtend xs i e).Nodup ∧
      (cutExtend xs i e).length = xs.length+1 := by
  have he2 : e.2 ∉ rot xs i := fun h => he.2.1 ((rot_perm xs i).mem_iff.mp h)
  have hj : Join adj (shift (rot xs i) (cutTag xs i e.1+1)) [e.2] := by
    intro a b ha hb
    rw [cutLast xs i e he.1] at ha
    simp at ha hb
    subst a; subst b
    exact he.2.2
  obtain ⟨hw,hd⟩ := shifted_extension adj (rot xs i) _ e.2 hc ((rot_perm xs i).nodup_iff.mpr hn) he2 hj
  exact ⟨hw,hd,by simp [cutExtend, shift_len, rot_len]⟩

-- Encoded choices are (cut index, position of boundary vertex, output).
-- This is an actual injection, not a heuristic division by a fiber bound.
def code (xs : List α) (i : Nat) (e : α × α) : (Nat × Nat) × List α :=
  ((i,cutTag xs i e.1),cutExtend xs i e)

theorem code_inj (xs ys : List α) (i j : Nat) (e f : α × α)
    (hi : i ≤ xs.length) (hj : j ≤ ys.length) (he : e.1 ∈ xs) (hf : f.1 ∈ ys)
    (h : code xs i e = code ys j f) : xs = ys ∧ i = j ∧ e = f := by
  have hij := congrArg (fun z => z.1.1) h
  change i = j at hij
  subst j
  have hr := congrArg (fun z => z.1.2) h
  change cutTag xs i e.1 = cutTag ys i f.1 at hr
  have ho := congrArg Prod.snd h
  change cutExtend xs i e = cutExtend ys i f at ho
  unfold cutExtend at ho
  rw [← hr] at ho
  obtain ⟨hxy,hew⟩ := inverse_indices xs ys i (cutTag xs i e.1+1) e.2 f.2 hi hj ho
  subst ys
  have hl := congrArg (fun z : List α => z.getLast?) (congrArg List.dropLast (congrArg Prod.snd h))
  change (cutExtend xs i e).dropLast.getLast? = (cutExtend xs i f).dropLast.getLast? at hl
  simp [cutExtend, cutLast xs i e he, cutLast xs i f hf] at hl
  exact ⟨rfl,rfl,Prod.ext hl hew⟩

-- Exact finite family bound for arbitrary path lengths and arbitrary
-- adjacency, once the path and cut-edge lists satisfy their literal conditions.
theorem cut_family_bound (adj : α → α → Prop) (R Q : List (List α))
    (cuts : List α → List Nat) (edges : List α → List (α × α)) (B c E : Nat)
    (hR : R.Nodup) (hLen : ∀ p ∈ R, p.length ≤ B)
    (hc : ∀ p ∈ R, (cuts p).Nodup ∧ c ≤ (cuts p).length ∧
      ∀ i ∈ cuts p, i < p.length ∧ Closed adj (rot p i))
    (he : ∀ p ∈ R, (edges p).Nodup ∧ E ≤ (edges p).length ∧
      ∀ e ∈ edges p, Cross adj p e)
    (hQ : ∀ p ∈ R, ∀ i ∈ cuts p, ∀ e ∈ edges p, cutExtend p i e ∈ Q) :
    c*E*R.length ≤ B*B*Q.length := by
  let fam := dep R (fun p => cart (cuts p) (edges p))
  have hn : fam.Nodup := nodup_dep _ _ hR (fun p hp => nodup_cart _ _ (hc p hp).1 (he p hp).1)
  have hlo : c*E*R.length ≤ fam.length := dep_lower _ _ _ (by
    intro p hp
    rw [length_cart]
    exact Nat.mul_le_mul (hc p hp).2.1 (he p hp).2.1)
  let out := cart (cart (List.range B) (List.range B)) Q
  have hup : fam.length ≤ out.length := count_injection fam out
    (fun z => code z.1 z.2.1 z.2.2) hn (by
      intro x hx y hy h
      rcases x with ⟨p,i,e⟩
      rcases y with ⟨q,j,f⟩
      have hp := (mem_dep R (fun p => cart (cuts p) (edges p)) (p,i,e)).mp hx
      have hq := (mem_dep R (fun p => cart (cuts p) (edges p)) (q,j,f)).mp hy
      have hpe := (mem_cart (cuts p) (edges p) (i,e)).mp hp.2
      have hqe := (mem_cart (cuts q) (edges q) (j,f)).mp hq.2
      obtain ⟨h1,h2,h3⟩ := code_inj p q i j e f
        (Nat.le_of_lt ((hc p hp.1).2.2 i hpe.1).1)
        (Nat.le_of_lt ((hc q hq.1).2.2 j hqe.1).1)
        ((he p hp.1).2.2 e hpe.2).1 ((he q hq.1).2.2 f hqe.2).1 h
      subst q; subst j; subst f; rfl) (by
      intro z hz
      rcases z with ⟨p,i,e⟩
      have hp := (mem_dep R (fun p => cart (cuts p) (edges p)) (p,i,e)).mp hz
      have hpe := (mem_cart (cuts p) (edges p) (i,e)).mp hp.2
      apply (mem_cart _ _ _).mpr
      refine ⟨(mem_cart _ _ _).mpr ⟨List.mem_range.mpr ?_,List.mem_range.mpr ?_⟩, hQ p hp.1 i hpe.1 e hpe.2⟩
      · exact Nat.lt_of_lt_of_le ((hc p hp.1).2.2 i hpe.1).1 (hLen p hp.1)
      · exact Nat.lt_of_lt_of_le (cutTag_lt p i e ((he p hp.1).2.2 e hpe.2).1) (hLen p hp.1))
  have hh : out.length = B*B*Q.length := by simp [out, length_cart]
  exact Nat.le_trans hlo (hh ▸ hup)

-- Direct extension uses one orientation bit and the full output, hence
-- at most two inverse inputs even when both endpoint orientations occur.
def oriented (rev : Bool) (p : List α) : List α := if rev then p.reverse else p

theorem oriented_inv (rev : Bool) (p : List α) : oriented rev (oriented rev p) = p := by
  cases rev <;> simp [oriented]

def directExtend (rev : Bool) (p : List α) (w : α) : List α := oriented rev p ++ [w]

theorem direct_inj (rev : Bool) (p q : List α) (v w : α)
    (h : directExtend rev p v = directExtend rev q w) : p = q ∧ v = w := by
  have h1 := congrArg List.dropLast h
  have h2 := congrArg List.getLast? h
  simp [directExtend] at h1 h2
  have h3 := congrArg (oriented rev) h1
  simpa [oriented_inv] using And.intro h3 h2

theorem direct_family_bound (D Q : List (List α)) (rev : List α → Bool)
    (choices : List α → List α) (a : Nat) (hD : D.Nodup)
    (hc : ∀ p ∈ D, (choices p).Nodup ∧ a ≤ (choices p).length)
    (hQ : ∀ p ∈ D, ∀ w ∈ choices p, directExtend (rev p) p w ∈ Q) :
    a*D.length ≤ 2*Q.length := by
  let fam := dep D choices
  have hn : fam.Nodup := nodup_dep _ _ hD (fun p hp => (hc p hp).1)
  have hlo : a*D.length ≤ fam.length := dep_lower _ _ _ (fun p hp => (hc p hp).2)
  let out := cart [false,true] Q
  have hup : fam.length ≤ out.length := count_injection fam out
    (fun z => (rev z.1, directExtend (rev z.1) z.1 z.2)) hn (by
      intro x hx y hy h
      have hr := congrArg Prod.fst h
      have he := congrArg Prod.snd h
      change rev x.1 = rev y.1 at hr
      change directExtend (rev x.1) x.1 x.2 = directExtend (rev y.1) y.1 y.2 at he
      rw [← hr] at he
      obtain ⟨h1,h2⟩ := direct_inj _ _ _ _ _ he
      exact Prod.ext h1 h2) (by
      intro z hz
      have h := (mem_dep D choices z).mp hz
      apply (mem_cart _ _ _).mpr
      refine ⟨?_,hQ z.1 h.1 z.2 h.2⟩
      cases rev z.1 <;> simp)
  have hh : out.length = 2*Q.length := by simp [out, length_cart]
  exact Nat.le_trans hlo (hh ▸ hup)

-- Rooting at a prescribed vertex: rotate the closed list to that vertex.
def rootTag (xs : List α) (i : Nat) (x : α) := (rot xs i).idxOf x

def rootAt (xs : List α) (i : Nat) (x : α) := shift (rot xs i) (rootTag xs i x)

theorem rootAt_valid (adj : α → α → Prop) (xs : List α) (i : Nat) (x : α)
    (hn : xs.Nodup) (hc : Closed adj (rot xs i)) (hx : x ∈ xs) :
    Walk adj (rootAt xs i x) ∧ (rootAt xs i x).Nodup ∧
    (rootAt xs i x).head? = some x ∧ (rootAt xs i x).Perm xs := by
  let ys := rot xs i
  let r := rootTag xs i x
  have hr : r < ys.length := List.idxOf_lt_length_iff.mpr ((rot_perm xs i).mem_iff.mpr hx)
  have hc' : Closed adj (ys.take r ++ ys.drop r) := by simpa [ys] using hc
  have hwalk : Walk adj (shift ys r) := shift_walk adj _ _ hc'
  have hperm : (shift ys r).Perm xs := (shift_perm ys r).trans (rot_perm xs i)
  refine ⟨hwalk,hperm.nodup_iff.mpr hn,?_,hperm⟩
  change (ys.drop r ++ ys.take r).head? = some x
  rw [List.head?_append]
  have hhead : (ys.drop r).head? = some x := by
    rw [List.head?_eq_getElem?, List.getElem?_drop]
    simp only [Nat.add_zero]
    rw [List.getElem?_eq_getElem hr]
    exact congrArg some (List.getElem_idxOf hr)
  rw [hhead]
  rfl

theorem rootAt_inj (xs ys : List α) (i r : Nat) (x : α)
    (hi : i ≤ xs.length) (hj : i ≤ ys.length)
    (hxr : rootTag xs i x = r) (hyr : rootTag ys i x = r)
    (h : rootAt xs i x = rootAt ys i x) : xs = ys := by
  unfold rootAt at h
  rw [hxr,hyr] at h
  exact (inverse_indices xs ys i r x x hi hj (congrArg (fun z => z ++ [x]) h)).1

-- A rational growth factor num/den, with separate bounds for the two
-- types. Overlap between images is explicitly allowed.
theorem mix_scaled (a c E B D R Q num den : Nat) (hB : 0 < B)
    (ha : a*D ≤ 2*Q) (hc : c*E*R ≤ B*B*Q)
    (h1 : 4*num ≤ a*den) (h2 : 2*num*(B*B) ≤ c*E*den) :
    num*(D+R) ≤ den*Q := by
  have hd : 4*num*D ≤ 2*den*Q := by
    calc
      4*num*D ≤ (a*den)*D := Nat.mul_le_mul_right D h1
      _ = den*(a*D) := by ac_rfl
      _ ≤ den*(2*Q) := Nat.mul_le_mul_left den ha
      _ = 2*den*Q := by ac_rfl
  have hr : 2*num*R ≤ den*Q := by
    apply Nat.le_of_mul_le_mul_left (c := B*B) _ (Nat.mul_pos hB hB)
    calc
      B*B*(2*num*R) = (2*num*(B*B))*R := by ac_rfl
      _ ≤ (c*E*den)*R := Nat.mul_le_mul_right R h2
      _ = den*(c*E*R) := by ac_rfl
      _ ≤ den*(B*B*Q) := Nat.mul_le_mul_left den hc
      _ = B*B*(den*Q) := by ac_rfl
  rw [Nat.mul_assoc] at hd hr
  rw [Nat.mul_assoc 2 den Q] at hd
  rw [Nat.mul_add]
  omega

-- The adaptive threshold is compatible with a Dirac reservoir, a
-- nonempty second reservoir and a total of nearly 2d usable vertices.
def threshold (d b0 j : Nat) : Nat := max b0 (min (j-d) (2*d-j-1)/8)

theorem threshold_bounds (d b0 j : Nat) (h0 : 1 ≤ b0) (hd : 16*b0 ≤ d)
    (hj : d ≤ j) (hL : j < 2*d-8*b0) :
    let b := threshold d b0 j
    1 ≤ b ∧ 8*b ≤ 2*d-j-1 ∧ 16*b ≤ d ∧ 3*b ≤ 3*b0+j-d ∧
    min (j-d+1) (2*d-j) ≤ 16*b := by
  unfold threshold
  omega

theorem reservoir_dirac (d b j n A C : Nat)
    (hd : 16*b ≤ d) (hb : 1 ≤ b) (hj : d ≤ j)
    (hgap : 8*b ≤ 2*d-j-1) (hAlo : j+1-b ≤ A) (hAhi : A ≤ j+1)
    (hC : C ≤ b) (hn : 2*d-1 ≤ n) :
    3 ≤ A ∧ A ≤ 2*(d-2*b) ∧ j+1+C < n ∧ 0 < d-2*b := by omega

theorem reservoir_total (d b0 j b A : Nat) (hj : d ≤ j) (hA : j+1-b ≤ A)
    (hb : 3*b ≤ 3*b0+j-d) (hd : 16*b ≤ d) :
    2*d-3*b0+1 ≤ A+(d-2*b) := by omega

theorem small_boundary (b E bad : Nat) (hb : 0 < b) (he : E ≤ b*b)
    (hbad : b*bad ≤ E) : bad ≤ b := by
  exact Nat.le_of_mul_le_mul_left (Nat.le_trans hbad he) hb

#print axioms count_injection
#print axioms literal_cut_extension
#print axioms code_inj
#print axioms cut_family_bound
#print axioms direct_family_bound
#print axioms rootAt_valid
#print axioms rootAt_inj
#print axioms mix_scaled
#print axioms threshold_bounds
#print axioms reservoir_dirac
#print axioms reservoir_total
#print axioms small_boundary
end CactusSharpPath43
