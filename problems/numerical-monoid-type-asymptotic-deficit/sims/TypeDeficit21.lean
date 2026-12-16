import Std

/-! Independent finite/combinatorial certificate for the numerical-monoid
    asymptotic type deficit. Vectors are lists of fixed length. No numerical
    bound on the dimension, rank, generators or modulus is imposed. -/
namespace TypeDeficit21

abbrev Vec := List Nat
abbrev SVec := List Int

def pos (u : SVec) : Vec := u.map Int.toNat
def neg (u : SVec) : Vec := u.map (fun x => (-x).toNat)
def diff (u v : SVec) : SVec := List.zipWith (· - ·) u v
def addVec (u v : Vec) : Vec := List.zipWith (· + ·) u v

def dot : SVec → SVec → Int
  | g :: gs, x :: xs => g*x + dot gs xs
  | _, _ => 0

def natDot (g : SVec) (x : Vec) : Int := dot g (x.map (fun n : Nat => (n : Int)))

def res (m : Nat) (hm : 0 < m) (g x : SVec) : Fin m :=
  ⟨(dot g x % (m : Int)).toNat, by
    have h := Int.emod_lt_of_pos (dot g x) (show (0 : Int) < (m : Int) by omega)
    have hn := Int.emod_nonneg (dot g x) (show (m : Int) ≠ 0 by omega)
    omega⟩

theorem res_eq_iff (m : Nat) (hm : 0 < m) (g x y : SVec) :
    res m hm g x = res m hm g y ↔ dot g x % (m : Int) = dot g y % (m : Int) := by
  constructor
  · intro h
    have hv := congrArg Fin.val h
    change (dot g x % (m : Int)).toNat = (dot g y % (m : Int)).toNat at hv
    have hx := Int.emod_nonneg (dot g x) (show (m : Int) ≠ 0 by omega)
    have hy := Int.emod_nonneg (dot g y) (show (m : Int) ≠ 0 by omega)
    omega
  · intro h
    apply Fin.ext
    exact congrArg Int.toNat h

theorem scalar_split (x : Int) : (x.toNat : Int) - ((-x).toNat : Int) = x := by omega

theorem scalar_pos_bound (x y : Int) : (x-y).toNat ≤ x.toNat + (-y).toNat := by omega

theorem scalar_neg_bound (x y : Int) : (-(x-y)).toNat ≤ (-x).toNat + y.toNat := by omega

theorem diff_pos_bound (u v : SVec) : (pos (diff u v)).sum ≤ (pos u).sum + (neg v).sum := by
  induction u generalizing v with
  | nil => simp [pos, neg, diff]
  | cons x xs ih =>
    cases v with
    | nil => simp [pos, neg, diff]
    | cons y ys =>
      have ht := ih ys
      have hh := scalar_pos_bound x y
      simp only [pos, neg, diff, List.zipWith_cons_cons, List.map_cons, List.sum_cons] at *
      omega

theorem diff_neg_bound (u v : SVec) : (neg (diff u v)).sum ≤ (neg u).sum + (pos v).sum := by
  induction u generalizing v with
  | nil => simp [pos, neg, diff]
  | cons x xs ih =>
    cases v with
    | nil => simp [pos, neg, diff]
    | cons y ys =>
      have ht := ih ys
      have hh := scalar_neg_bound x y
      simp only [pos, neg, diff, List.zipWith_cons_cons, List.map_cons, List.sum_cons] at *
      omega

theorem diff_length (u v : SVec) (h : u.length = v.length) :
    (diff u v).length = u.length := by simp [diff, List.length_zipWith, h]

theorem diff_split_ne (u v : SVec) (h : u.length = v.length) (hne : u ≠ v) :
    pos (diff u v) ≠ neg (diff u v) := by
  intro he
  apply hne
  induction u generalizing v with
  | nil => simpa using h.symm
  | cons x xs ih =>
    cases v with
    | nil => simp at h
    | cons y ys =>
      simp only [pos, neg, diff, List.zipWith_cons_cons, List.map_cons, List.cons.injEq] at he
      have hxy : x = y := by
        have hs := scalar_split (x-y)
        rw [he.1] at hs
        omega
      have hlen : xs.length = ys.length := by simpa using h
      have htail : xs = ys := ih ys hlen (by intro ht; exact hne (by simp [hxy,ht])) he.2
      simp [hxy, htail]

theorem dot_diff (g u v : SVec) (h : u.length = v.length) :
    dot g (diff u v) = dot g u - dot g v := by
  induction g generalizing u v with
  | nil => simp [dot]
  | cons a gs ih =>
    cases u with
    | nil =>
      have hv : v = [] := by simpa using h.symm
      subst v
      simp [dot, diff]
    | cons x xs =>
      cases v with
      | nil => simp at h
      | cons y ys =>
        have ht := ih xs ys (by simpa using h)
        simp only [diff, List.zipWith_cons_cons, dot] at *
        rw [ht, Int.mul_sub]
        omega

theorem dot_split (g u : SVec) : natDot g (pos u) - natDot g (neg u) = dot g u := by
  induction g generalizing u with
  | nil => simp [natDot, dot]
  | cons a gs ih =>
    cases u with
    | nil => simp [natDot, pos, neg, dot]
    | cons x xs =>
      have ht := ih xs
      have hs := congrArg (fun q : Int => a*q) (scalar_split x)
      simp only [natDot, pos, neg, List.map_cons, dot, Int.mul_sub] at *
      omega

theorem finite_pigeonhole {α : Type} (s : List α) (nd : s.Nodup) {m : Nat}
    (large : m < s.length) (f : α → Fin m) :
    ∃ x ∈ s, ∃ y ∈ s, x ≠ y ∧ f x = f y := by
  classical
  apply Classical.byContradiction
  intro hn
  have inj : ∀ x ∈ s, ∀ y ∈ s, f x = f y → x = y := by
    intro x hx y hy he
    apply Classical.byContradiction
    intro hne
    exact hn ⟨x,hx,y,hy,hne,he⟩
  have nd' : (s.map f).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    exact nd.imp_of_mem (fun hx hy hne he => hne (inj _ hx _ hy he))
  have sub : s.map f ⊆ List.finRange m := by
    intro a _
    exact List.mem_finRange a
  have hl := nd'.length_le_of_subset sub
  simp at hl
  omega

/-- Actual cyclic residue map, not an assumed abstract collision relation.
    Any sufficiently large signed set of radius L forces a missing
    nonnegative vector of rank at most 2L in any injective transversal. -/
theorem missing_vector (m : Nat) (hm : 0 < m) (g : SVec) (O : List Vec)
    (inj : ∀ x ∈ O, ∀ y ∈ O, natDot g x % (m : Int) = natDot g y % (m : Int) → x = y)
    (B : List SVec) (nd : B.Nodup) (large : m < B.length) (L : Nat)
    (rad : ∀ u ∈ B, u.length = g.length ∧ (pos u).sum ≤ L ∧ (neg u).sum ≤ L) :
    ∃ b : Vec, b.length = g.length ∧ b.sum ≤ 2*L ∧ b ∉ O := by
  obtain ⟨u,hu,v,hv,hne,hres⟩ := finite_pigeonhole B nd large (res m hm g)
  obtain ⟨huLen,huP,huN⟩ := rad u hu
  obtain ⟨hvLen,hvP,hvN⟩ := rad v hv
  have hlen : u.length = v.length := huLen.trans hvLen.symm
  have hp := diff_pos_bound u v
  have hn := diff_neg_bound u v
  have hdLen := diff_length u v hlen
  have hpn := diff_split_ne u v hlen hne
  have he := (res_eq_iff m hm g u v).mp hres
  have hz : dot g (diff u v) % (m : Int) = 0 := by
    rw [dot_diff g u v hlen]
    exact (Int.emod_eq_emod_iff_emod_sub_eq_zero).mp he
  have hsplit : natDot g (pos (diff u v)) % (m : Int) = natDot g (neg (diff u v)) % (m : Int) := by
    apply (Int.emod_eq_emod_iff_emod_sub_eq_zero).mpr
    rw [dot_split]
    exact hz
  classical
  by_cases hpos : pos (diff u v) ∈ O
  · have hneg : neg (diff u v) ∉ O := by
      intro h
      exact hpn (inj _ hpos _ h hsplit)
    refine ⟨neg (diff u v),?_,?_,hneg⟩
    · simp [neg,hdLen,huLen]
    · omega
  · refine ⟨pos (diff u v),?_,?_,hpos⟩
    · simp [pos,hdLen,huLen]
    · omega

/-- Coordinatewise order with equal lengths required. -/
def Below : Vec → Vec → Prop
  | [], [] => True
  | x :: xs, y :: ys => x ≤ y ∧ Below xs ys
  | _, _ => False

def Downset (O : List Vec) : Prop := ∀ a ∈ O, ∀ b, Below b a → b ∈ O

theorem below_add (u v : Vec) (h : u.length = v.length) : Below u (addVec u v) := by
  induction u generalizing v with
  | nil => simp [Below,addVec]
  | cons x xs ih =>
    cases v with
    | nil => simp at h
    | cons y ys =>
      simp only [addVec, List.zipWith_cons_cons, Below]
      exact ⟨Nat.le_add_right _ _,ih ys (by simpa using h)⟩

theorem add_length (u v : Vec) (h : u.length = v.length) : (addVec u v).length = u.length := by
  simp [addVec, List.length_zipWith, h]

theorem add_rank (u v : Vec) (h : u.length = v.length) : (addVec u v).sum = u.sum + v.sum := by
  induction u generalizing v with
  | nil =>
    have hv : v = [] := by simpa using h.symm
    subst v
    simp [addVec]
  | cons x xs ih =>
    cases v with
    | nil => simp at h
    | cons y ys =>
      have ht := ih ys (by simpa using h)
      simp only [addVec, List.zipWith_cons_cons,List.sum_cons] at *
      omega

theorem add_injective (b c d : Vec) (hc : b.length = c.length) (hd : b.length = d.length)
    (h : addVec b c = addVec b d) : c = d := by
  induction b generalizing c d with
  | nil =>
    have h1 : c = [] := by simpa using hc.symm
    have h2 : d = [] := by simpa using hd.symm
    simp [h1,h2]
  | cons x xs ih =>
    cases c with
    | nil => simp at hc
    | cons y ys =>
      cases d with
      | nil => simp at hd
      | cons z zs =>
        simp only [addVec,List.zipWith_cons_cons,List.cons.injEq] at h
        have he : y = z := Nat.add_left_cancel h.1
        have ht : ys = zs := ih ys zs (by simpa using hc) (by simpa using hd) h.2
        simp [he,ht]

/-- Translation of an exact-rank family by a missing vector preserves
    cardinality and produces only missing vectors at the target rank. -/
theorem missing_cone (O : List Vec) (down : Downset O) (b : Vec) (hb : b ∉ O)
    (C : List Vec) (nd : C.Nodup) (k : Nat)
    (rank : ∀ c ∈ C, c.length = b.length ∧ c.sum + b.sum = k) :
    (C.map (addVec b)).Nodup ∧ (C.map (addVec b)).length = C.length ∧
      ∀ a ∈ C.map (addVec b), a.length = b.length ∧ a.sum = k ∧ a ∉ O := by
  refine ⟨?_,by simp,?_⟩
  · rw [List.Nodup,List.pairwise_map]
    apply nd.imp_of_mem
    intro c d hc hd hne he
    exact hne (add_injective b c d (rank c hc).1.symm (rank d hd).1.symm he)
  · intro a ha
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp ha
    obtain ⟨hl,hr⟩ := rank c hc
    refine ⟨add_length b c hl.symm,?_,?_⟩
    · rw [add_rank b c hl.symm]; omega
    · intro h
      exact hb (down _ h b (below_add b c hl.symm))

/-! Exact enumerations of unsigned rank slices and signed radius boxes. -/

def comps : Nat → Nat → List Vec
  | 0, j => if j = 0 then [[]] else []
  | e+1, j => (List.range (j+1)).flatMap (fun x => (comps e (j-x)).map (fun xs => x :: xs))

theorem comps_mem (e j : Nat) (u : Vec) : u ∈ comps e j ↔ u.length = e ∧ u.sum = j := by
  induction e generalizing j u with
  | zero =>
    cases u with
    | nil => simp [comps,eq_comm]
    | cons x xs => by_cases h : j=0 <;> simp [comps,h]
  | succ e ih =>
    cases u with
    | nil => simp [comps,List.mem_flatMap,List.mem_map]
    | cons x xs =>
      simp only [comps,List.mem_flatMap,List.mem_map,List.mem_range,List.cons.injEq,List.length_cons,List.sum_cons]
      constructor
      · rintro ⟨y,hy,z,hz,hxy,hxz⟩
        subst y; subst z
        obtain ⟨hl,hs⟩ := (ih (j-x) xs).mp hz
        omega
      · rintro ⟨hl,hs⟩
        refine ⟨x,by omega,xs,?_,rfl,rfl⟩
        apply (ih (j-x) xs).mpr
        omega

theorem flatMap_nd {α β : Type} (l : List α) (nd : l.Nodup) (f : α → List β)
    (ndf : ∀ a ∈ l, (f a).Nodup)
    (disj : ∀ a ∈ l, ∀ b ∈ l, a ≠ b → ∀ x ∈ f a, ∀ y ∈ f b, x ≠ y) :
    (l.flatMap f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at nd
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨ndf _ (by simp),ih nd.2 (fun b hb => ndf b (by simp [hb])) (fun b hb c hc => disj b (by simp [hb]) c (by simp [hc])),?_⟩
    intro x hx y hy
    obtain ⟨b,hb,hy⟩ := List.mem_flatMap.mp hy
    exact disj a (by simp) b (by simp [hb]) (fun he => nd.1 (he ▸ hb)) x hx y hy

theorem consMap_nd {α : Type} (x : α) (l : List (List α)) (nd : l.Nodup) :
    (l.map (fun xs => x :: xs)).Nodup := by
  rw [List.Nodup,List.pairwise_map]
  exact nd.imp (by intro a b h he; exact h (List.cons.inj he).2)

theorem comps_nd (e j : Nat) : (comps e j).Nodup := by
  induction e generalizing j with
  | zero => by_cases h : j=0 <;> simp [comps,h]
  | succ e ih =>
    simp only [comps]
    apply flatMap_nd _ List.nodup_range
    · intro x _; exact consMap_nd x _ (ih _)
    · intro x _ y _ hne u hu v hv he
      obtain ⟨xs,_,rfl⟩ := List.mem_map.mp hu
      obtain ⟨ys,_,rfl⟩ := List.mem_map.mp hv
      exact hne (List.cons.inj he).1

def signedHeads (p q : Nat) : List Int :=
  ((List.range (p+1)).map (fun n : Nat => (n : Int))) ++
  ((List.range q).map (fun n : Nat => -((n+1 : Nat) : Int)))

theorem signedHeads_mem (p q : Nat) (x : Int) : x ∈ signedHeads p q ↔ x.toNat ≤ p ∧ (-x).toNat ≤ q := by
  simp only [signedHeads,List.mem_append,List.mem_map,List.mem_range]
  constructor
  · rintro (⟨n,hn,rfl⟩ | ⟨n,hn,rfl⟩) <;> omega
  · intro h
    by_cases hx : 0 ≤ x
    · exact Or.inl ⟨x.toNat,by omega,by omega⟩
    · exact Or.inr ⟨(-x).toNat-1,by omega,by omega⟩

theorem signedHeads_nd (p q : Nat) : (signedHeads p q).Nodup := by
  simp only [signedHeads,List.nodup_append]
  refine ⟨?_,?_,?_⟩
  · rw [List.Nodup,List.pairwise_map]
    exact List.nodup_range.imp (by intro a b h he; exact h (by omega))
  · rw [List.Nodup,List.pairwise_map]
    exact List.nodup_range.imp (by intro a b h he; exact h (by omega))
  · intro x hx y hy he
    obtain ⟨a,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨b,_,rfl⟩ := List.mem_map.mp hy
    omega

def signedBox : Nat → Nat → Nat → List SVec
  | 0, _, _ => [[]]
  | e+1,p,q => (signedHeads p q).flatMap (fun x =>
      (signedBox e (p-x.toNat) (q-(-x).toNat)).map (fun xs => x :: xs))

theorem signedBox_mem (e p q : Nat) (u : SVec) :
    u ∈ signedBox e p q ↔ u.length = e ∧ (pos u).sum ≤ p ∧ (neg u).sum ≤ q := by
  induction e generalizing p q u with
  | zero => cases u <;> simp [signedBox,pos,neg]
  | succ e ih =>
    cases u with
    | nil => simp [signedBox,List.mem_flatMap,List.mem_map]
    | cons x xs =>
      simp only [signedBox,List.mem_flatMap,List.mem_map,List.cons.injEq,List.length_cons]
      constructor
      · rintro ⟨y,hy,z,hz,hxy,hxz⟩
        subst y; subst z
        obtain ⟨hp,hq⟩ := (signedHeads_mem p q x).mp hy
        obtain ⟨hl,hps,hqs⟩ := (ih (p-x.toNat) (q-(-x).toNat) xs).mp hz
        simp only [pos,neg,List.map_cons,List.sum_cons] at *
        omega
      · intro h
        simp only [pos,neg,List.map_cons,List.sum_cons] at h
        refine ⟨x,(signedHeads_mem p q x).mpr (by omega),xs,?_,rfl,rfl⟩
        apply (ih (p-x.toNat) (q-(-x).toNat) xs).mpr
        simp only [pos,neg]
        omega

theorem signedBox_nd (e p q : Nat) : (signedBox e p q).Nodup := by
  induction e generalizing p q with
  | zero => simp [signedBox]
  | succ e ih =>
    simp only [signedBox]
    apply flatMap_nd _ (signedHeads_nd p q)
    · intro x _; exact consMap_nd x _ (ih _ _)
    · intro x _ y _ hne u hu v hv he
      obtain ⟨xs,_,rfl⟩ := List.mem_map.mp hu
      obtain ⟨ys,_,rfl⟩ := List.mem_map.mp hv
      exact hne (List.cons.inj he).1

theorem signed_box_forces_missing (m : Nat) (hm : 0 < m) (g : SVec) (O : List Vec)
    (inj : ∀ x ∈ O, ∀ y ∈ O, natDot g x % (m : Int) = natDot g y % (m : Int) → x = y)
    (L : Nat) (large : m < (signedBox g.length L L).length) :
    ∃ b : Vec, b.length = g.length ∧ b.sum ≤ 2*L ∧ b ∉ O :=
  missing_vector m hm g O inj _ (signedBox_nd _ _ _) large L
    (fun _u hu => (signedBox_mem _ _ _ _).mp hu)

/-- For every rank k≥rank(b), exact enumeration produces at least the
    full lower-rank composition count of missing vectors. -/
theorem missing_rank_count (O : List Vec) (down : Downset O) (b : Vec) (hb : b ∉ O)
    (k : Nat) (hk : b.sum ≤ k) :
    ((comps b.length (k-b.sum)).length) ≤
      ((comps b.length k).filter (fun a => decide (a ∉ O))).length := by
  let C := comps b.length (k-b.sum)
  have h := missing_cone O down b hb C (comps_nd _ _) k (by
    intro c hc
    obtain ⟨hl,hs⟩ := (comps_mem _ _ _).mp hc
    exact ⟨hl,by omega⟩)
  have hsub : C.map (addVec b) ⊆ (comps b.length k).filter (fun a => decide (a ∉ O)) := by
    intro a ha
    obtain ⟨hl,hr,hn⟩ := h.2.2 a ha
    exact List.mem_filter.mpr ⟨(comps_mem _ _ _).mpr ⟨hl,hr⟩,by simp [hn]⟩
  have hh := h.1.length_le_of_subset hsub
  rwa [h.2.1] at hh

/-! A deterministic replacement for the rank-uniform random chain:
weighted edges are explicitly marked at the incremented coordinate. The
number leaving a rank-j vector is j+e; the number entering a rank-(j+1)
vector is j+1. The proof below establishes the actual finite edge injection. -/

structure Slot where
  pre : Vec
  value : Nat
  post : Vec
  tag : Nat
  deriving DecidableEq

def Slot.lower (s : Slot) : Vec := s.pre ++ s.value :: s.post
def Slot.upper (s : Slot) : Vec := s.pre ++ (s.value+1) :: s.post
def prepend (x : Nat) (s : Slot) : Slot := {s with pre := x :: s.pre}

def outSlots : Vec → List Slot
  | [] => []
  | x::xs => (List.range (x+1)).map (fun t => ⟨[],x,xs,t⟩) ++
      (outSlots xs).map (prepend x)

def inSlots : Vec → List Slot
  | [] => []
  | x::xs => (List.range x).map (fun t => ⟨[],x-1,xs,t⟩) ++
      (inSlots xs).map (prepend x)

theorem prepend_inj (x : Nat) (s t : Slot) (h : prepend x s = prepend x t) : s=t := by
  cases s; cases t
  simp [prepend] at h
  simp_all

theorem outSlots_mem (a : Vec) (s : Slot) :
    s ∈ outSlots a ↔ s.lower = a ∧ s.tag ≤ s.value := by
  induction a generalizing s with
  | nil =>
    cases s with
    | mk p v q t => simp [outSlots,Slot.lower]
  | cons x xs ih =>
    simp only [outSlots,List.mem_append,List.mem_map,List.mem_range]
    constructor
    · rintro (⟨t,ht,rfl⟩ | ⟨r,hr,rfl⟩)
      · exact ⟨rfl,by change t ≤ x; omega⟩
      · obtain ⟨hl,ht⟩ := (ih r).mp hr
        exact ⟨by simp [Slot.lower,prepend,← hl],ht⟩
    · rintro ⟨hl,ht⟩
      cases s with
      | mk p v q t =>
        cases p with
        | nil =>
          simp only [Slot.lower,List.nil_append,List.cons.injEq] at hl
          obtain ⟨rfl,rfl⟩ := hl
          exact Or.inl ⟨t,by change t < v+1; change t ≤ v at ht; omega,rfl⟩
        | cons a p =>
          simp only [Slot.lower,List.cons_append,List.cons.injEq] at hl
          obtain ⟨rfl,he⟩ := hl
          refine Or.inr ⟨⟨p,v,q,t⟩,(ih _).mpr ⟨he,ht⟩,rfl⟩

theorem inSlots_mem (a : Vec) (s : Slot) :
    s ∈ inSlots a ↔ s.upper = a ∧ s.tag ≤ s.value := by
  induction a generalizing s with
  | nil =>
    cases s with
    | mk p v q t => simp [inSlots,Slot.upper]
  | cons x xs ih =>
    simp only [inSlots,List.mem_append,List.mem_map,List.mem_range]
    constructor
    · rintro (⟨t,ht,rfl⟩ | ⟨r,hr,rfl⟩)
      · refine ⟨?_,by change t ≤ x-1; omega⟩
        simp [Slot.upper]; omega
      · obtain ⟨hl,ht⟩ := (ih r).mp hr
        exact ⟨by simp [Slot.upper,prepend,← hl],ht⟩
    · rintro ⟨hl,ht⟩
      cases s with
      | mk p v q t =>
        cases p with
        | nil =>
          simp only [Slot.upper,List.nil_append,List.cons.injEq] at hl
          obtain ⟨he,rfl⟩ := hl
          refine Or.inl ⟨t,by change t ≤ v at ht; omega,?_⟩
          have hv : x-1=v := by omega
          simp [hv]
        | cons a p =>
          simp only [Slot.upper,List.cons_append,List.cons.injEq] at hl
          obtain ⟨rfl,he⟩ := hl
          exact Or.inr ⟨⟨p,v,q,t⟩,(ih _).mpr ⟨he,ht⟩,rfl⟩

theorem slot_length (s : Slot) : s.lower.length = s.upper.length := by
  simp [Slot.lower,Slot.upper]

theorem slot_rank (s : Slot) : s.upper.sum = s.lower.sum+1 := by
  simp [Slot.lower,Slot.upper,List.sum_append]
  omega

theorem slot_below (s : Slot) : Below s.lower s.upper := by
  cases s with
  | mk p v q t =>
    simp only [Slot.lower,Slot.upper]
    induction p with
    | nil =>
      simp only [List.nil_append,Below]
      refine ⟨by omega,?_⟩
      induction q with
      | nil => trivial
      | cons x xs ih => exact ⟨Nat.le_refl _,ih⟩
    | cons x xs ih => exact ⟨Nat.le_refl _,ih⟩

theorem slot_ne (s : Slot) : s.lower ≠ s.upper := by
  intro h
  have hr := slot_rank s
  rw [h] at hr
  omega

theorem outSlots_length (a : Vec) : (outSlots a).length = a.sum+a.length := by
  induction a with
  | nil => rfl
  | cons x xs ih => simp [outSlots,ih]; omega

theorem inSlots_length (a : Vec) : (inSlots a).length = a.sum := by
  induction a with
  | nil => rfl
  | cons x xs ih => simp [inSlots,ih]

theorem outSlots_nd (a : Vec) : (outSlots a).Nodup := by
  induction a with
  | nil => simp [outSlots]
  | cons x xs ih =>
    simp only [outSlots,List.nodup_append]
    refine ⟨?_,?_,?_⟩
    · rw [List.Nodup,List.pairwise_map]
      exact List.nodup_range.imp (by intro a b hn he; exact hn (congrArg Slot.tag he))
    · rw [List.Nodup,List.pairwise_map]
      exact ih.imp (by intro a b hn he; exact hn (prepend_inj x a b he))
    · intro a ha b hb he
      obtain ⟨t,_,rfl⟩ := List.mem_map.mp ha
      obtain ⟨s,_,rfl⟩ := List.mem_map.mp hb
      have hp := congrArg Slot.pre he
      simp [prepend] at hp

theorem inSlots_nd (a : Vec) : (inSlots a).Nodup := by
  induction a with
  | nil => simp [inSlots]
  | cons x xs ih =>
    simp only [inSlots,List.nodup_append]
    refine ⟨?_,?_,?_⟩
    · rw [List.Nodup,List.pairwise_map]
      exact List.nodup_range.imp (by intro a b hn he; exact hn (congrArg Slot.tag he))
    · rw [List.Nodup,List.pairwise_map]
      exact ih.imp (by intro a b hn he; exact hn (prepend_inj x a b he))
    · intro a ha b hb he
      obtain ⟨t,_,rfl⟩ := List.mem_map.mp ha
      obtain ⟨s,_,rfl⟩ := List.mem_map.mp hb
      have hp := congrArg Slot.pre he
      simp [prepend] at hp

def outEdges (A : List Vec) : List Slot := A.flatMap outSlots
def inEdges (B : List Vec) : List Slot := B.flatMap inSlots

theorem outEdges_nd (A : List Vec) (nd : A.Nodup) : (outEdges A).Nodup := by
  apply flatMap_nd _ nd
  · intro a _; exact outSlots_nd a
  · intro a _ b _ hn s hs t ht he
    subst t
    exact hn (((outSlots_mem a s).mp hs).1.symm.trans ((outSlots_mem b s).mp ht).1)

theorem inEdges_nd (B : List Vec) (nd : B.Nodup) : (inEdges B).Nodup := by
  apply flatMap_nd _ nd
  · intro a _; exact inSlots_nd a
  · intro a _ b _ hn s hs t ht he
    subst t
    exact hn (((inSlots_mem a s).mp hs).1.symm.trans ((inSlots_mem b s).mp ht).1)

theorem outEdges_length (A : List Vec) (e j : Nat)
    (rank : ∀ a ∈ A, a.length=e ∧ a.sum=j) : (outEdges A).length = A.length*(j+e) := by
  induction A with
  | nil => simp [outEdges]
  | cons a as ih =>
    have h := rank a (by simp)
    have ht := ih (fun b hb => rank b (by simp [hb]))
    simp only [outEdges,List.flatMap_cons,List.length_append,List.length_cons,Nat.add_mul,Nat.one_mul] at *
    rw [outSlots_length,h.1,h.2,ht]
    omega

theorem inEdges_length (B : List Vec) (j : Nat)
    (rank : ∀ a ∈ B, a.sum=j) : (inEdges B).length = B.length*j := by
  induction B with
  | nil => simp [inEdges]
  | cons a as ih =>
    have h := rank a (by simp)
    have ht := ih (fun b hb => rank b (by simp [hb]))
    simp only [inEdges,List.flatMap_cons,List.length_append,List.length_cons,Nat.add_mul,Nat.one_mul] at *
    rw [inSlots_length,h,ht]
    omega

/-- The uniform-rank normalization identity, obtained by matching actual
    marked edges in both directions. -/
theorem rank_normalization (e j : Nat) :
    (comps e (j+1)).length*(j+1) = (comps e j).length*(j+e) := by
  let A := comps e j
  let B := comps e (j+1)
  have sub1 : inEdges B ⊆ outEdges A := by
    intro s hs
    obtain ⟨b,hb,hs⟩ := List.mem_flatMap.mp hs
    obtain ⟨hu,ht⟩ := (inSlots_mem b s).mp hs
    obtain ⟨hl,hr⟩ := (comps_mem _ _ b).mp hb
    have hl' := slot_length s
    have hr' := slot_rank s
    rw [hu,hl] at hl'
    rw [hu,hr] at hr'
    exact List.mem_flatMap.mpr ⟨s.lower,(comps_mem _ _ _).mpr ⟨hl',by omega⟩,(outSlots_mem _ _).mpr ⟨rfl,ht⟩⟩
  have sub2 : outEdges A ⊆ inEdges B := by
    intro s hs
    obtain ⟨a,ha,hs⟩ := List.mem_flatMap.mp hs
    obtain ⟨hu,ht⟩ := (outSlots_mem a s).mp hs
    obtain ⟨hl,hr⟩ := (comps_mem _ _ a).mp ha
    have hl' := slot_length s
    have hr' := slot_rank s
    rw [hu,hl] at hl'
    rw [hu,hr] at hr'
    exact List.mem_flatMap.mpr ⟨s.upper,(comps_mem _ _ _).mpr ⟨hl'.symm,hr'⟩,(inSlots_mem _ _).mpr ⟨rfl,ht⟩⟩
  have h1 := (inEdges_nd B (comps_nd _ _)).length_le_of_subset sub1
  have h2 := (outEdges_nd A (comps_nd _ _)).length_le_of_subset sub2
  have he : (inEdges B).length = (outEdges A).length := by omega
  rw [inEdges_length B (j+1) (fun a ha => ((comps_mem _ _ _).mp ha).2),
    outEdges_length A e j (fun a ha => (comps_mem _ _ _).mp ha)] at he
  exact he

def rankIn (O : List Vec) (e j : Nat) : List Vec := (comps e j).filter (fun a => decide (a ∈ O))
def rankNonMax (O Max : List Vec) (e j : Nat) : List Vec :=
  (comps e j).filter (fun a => decide (a ∈ O ∧ a ∉ Max))

/-- Exact deterministic shadow inequality. Every maximal vector is excluded
    from the available lower endpoints; the weighted edge injection proves
    (j+1)|O_(j+1)| ≤ (j+e)(|O_j|-|A_j|). -/
theorem rank_flow (O Max : List Vec) (down : Downset O)
    (maximal : ∀ a ∈ Max, ∀ b ∈ O, Below a b → a=b) (e j : Nat) :
    (rankIn O e (j+1)).length*(j+1) ≤ (rankNonMax O Max e j).length*(j+e) := by
  let B := rankIn O e (j+1)
  let A := rankNonMax O Max e j
  have nd : B.Nodup := List.Nodup.sublist List.filter_sublist (comps_nd _ _)
  have sub : inEdges B ⊆ outEdges A := by
    intro s hs
    obtain ⟨b,hb,hs⟩ := List.mem_flatMap.mp hs
    obtain ⟨hu,ht⟩ := (inSlots_mem b s).mp hs
    obtain ⟨hbc,hbo⟩ := List.mem_filter.mp hb
    have hbo' : b ∈ O := by simpa using hbo
    obtain ⟨hl,hr⟩ := (comps_mem _ _ b).mp hbc
    have hl' := slot_length s
    have hr' := slot_rank s
    rw [hu,hl] at hl'
    rw [hu,hr] at hr'
    have blo := slot_below s
    rw [hu] at blo
    have ho := down b hbo' s.lower blo
    have hn : s.lower ∉ Max := by
      intro hm
      have h := maximal _ hm b hbo' blo
      exact slot_ne s (h.trans hu.symm)
    have ha : s.lower ∈ A := List.mem_filter.mpr ⟨(comps_mem _ _ _).mpr ⟨hl',by omega⟩,by simp [ho,hn]⟩
    exact List.mem_flatMap.mpr ⟨s.lower,ha,(outSlots_mem _ _).mpr ⟨rfl,ht⟩⟩
  have he := (inEdges_nd B nd).length_le_of_subset sub
  rw [inEdges_length B (j+1) (fun a ha => ((comps_mem _ _ _).mp (List.mem_filter.mp ha).1).2),
    outEdges_length A e j (fun a ha => (comps_mem _ _ _).mp (List.mem_filter.mp ha).1)] at he
  exact he

#print axioms rank_normalization
#print axioms rank_flow
#print axioms missing_vector
#print axioms missing_cone
#print axioms comps_mem
#print axioms comps_nd
#print axioms signedBox_mem
#print axioms signedBox_nd
#print axioms signed_box_forces_missing
#print axioms missing_rank_count
end TypeDeficit21
