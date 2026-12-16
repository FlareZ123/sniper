import Std
namespace KneserEightAgent6

-- All lists used for a single point block are sublists of a fixed nodup
-- ground list. Three separate tagged blocks model the literal disjoint
-- ground A,B,R. Every k-subset has a unique such representation.
def disj {α : Type} (a b : List α) : Prop := ∀ x, x ∈ a → x ∈ b → False

theorem filter_partition {α : Type} (xs : List α) (p : α → Bool) :
    (xs.filter p).length + (xs.filter fun x => !(p x)).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases h : p x <;> simp [h] at * <;> omega

theorem complement_length {α : Type} [DecidableEq α] (g t : List α)
    (hn : g.Nodup) (hs : t.Sublist g) :
    (g.filter fun x => !decide (x ∈ t)).length + t.length = g.length := by
  have p := List.filter_sublist (p := fun x => decide (x ∈ t)) (l := g)
  have hperm : (g.filter fun x => decide (x ∈ t)).Perm t := by
    apply (List.perm_ext_iff_of_nodup (List.Nodup.sublist p hn) (List.Nodup.sublist hs hn)).2
    intro x
    rw [List.mem_filter]
    simp only [decide_eq_true_eq]
    exact ⟨fun h => h.2, fun h => ⟨hs.subset h,h⟩⟩
  have hp := filter_partition g (fun x => decide (x ∈ t))
  have he := hperm.length_eq
  omega

theorem allocate_two {α : Type} [DecidableEq α] (g t : List α)
    (hn : g.Nodup) (hs : t.Sublist g) (a b : Nat)
    (hcap : t.length+a+b ≤ g.length) :
    ∃ u v : List α, u.Sublist g ∧ v.Sublist g ∧
      u.length = a ∧ v.length = b ∧ disj t u ∧ disj t v ∧ disj u v := by
  let rest := g.filter fun x => !decide (x ∈ t)
  let u := rest.take a
  let v := (rest.drop a).take b
  have hlen : rest.length + t.length = g.length := complement_length g t hn hs
  have hr : rest.Sublist g := List.filter_sublist
  have hu : u.Sublist rest := List.take_sublist a rest
  have hv : v.Sublist (rest.drop a) := List.take_sublist b (rest.drop a)
  have hd : (rest.drop a).Sublist rest := List.drop_sublist a rest
  have hU : u.length = a := by simp [u, List.length_take]; omega
  have hV : v.length = b := by simp [v, List.length_take, List.length_drop]; omega
  have hnod := List.Nodup.sublist hr hn
  have hcross : ∀ x, x ∈ u → ∀ y, y ∈ rest.drop a → x ≠ y := by
    have he : u ++ rest.drop a = rest := List.take_append_drop a rest
    rw [← he, List.nodup_append] at hnod
    exact hnod.2.2
  have htr : disj t rest := by
    intro x ht hx
    have hx' := (List.mem_filter.mp hx).2
    simp [ht] at hx'
  exact ⟨u,v,hu.trans hr,(hv.trans hd).trans hr,hU,hV,
    fun x ht hx => htr x ht (hu.subset hx),
    fun x ht hx => htr x ht ((hv.trans hd).subset hx),
    fun x hx hy => hcross x hx x (hv.subset hy) rfl⟩

structure Prof where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq, Repr

def profiles (k : Nat) : List Prof :=
  (List.range (k+1)).flatMap fun a =>
    (List.range (k+1-a)).map fun b => ⟨a,b,k-a-b⟩

def canForce (k : Nat) (t u v : Prof) : Prop :=
  t.a+u.a+v.a ≤ k ∧ t.b+u.b+v.b ≤ k ∧ t.c+u.c+v.c ≤ k+1

instance (k : Nat) (t u v : Prof) : Decidable (canForce k t u v) := by
  unfold canForce; infer_instance

def step (k : Nat) (old : List Prof) : List Prof :=
  (profiles k).filter fun t => old.contains t ||
    old.any (fun u => old.any (fun v => decide (canForce k t u v)))

def reach (k : Nat) : Nat → List Prof
  | 0 => [⟨k,0,0⟩,⟨0,k,0⟩]
  | n+1 => step k (reach k n)

theorem profile_complete (k : Nat) (p : Prof) (h : p.a+p.b+p.c = k) :
    p ∈ profiles k := by
  cases p with
  | mk a b c =>
    apply List.mem_flatMap.mpr
    refine ⟨a,List.mem_range.mpr (by simp at h; omega),?_⟩
    apply List.mem_map.mpr
    refine ⟨b,List.mem_range.mpr (by simp at h; omega),?_⟩
    simp at h
    congr
    omega

theorem profile_size (k : Nat) (p : Prof) (h : p ∈ profiles k) :
    p.a+p.b+p.c = k := by
  obtain ⟨a,ha,hh⟩ := List.mem_flatMap.mp h
  obtain ⟨b,hb,he⟩ := List.mem_map.mp hh
  subst p
  simp only [List.mem_range] at ha hb
  simp
  omega

theorem reach_size (k r : Nat) (p : Prof) (h : p ∈ reach k r) :
    p.a+p.b+p.c = k := by
  cases r with
  | zero => simp [reach] at h; rcases h with h | h <;> subst p <;> simp
  | succ r => exact profile_size k p (List.mem_filter.mp h).1

structure Blocks (α : Type) where
  a : List α
  b : List α
  c : List α

def prof {α : Type} (t : Blocks α) : Prof := ⟨t.a.length,t.b.length,t.c.length⟩
def Valid {α : Type} (g : Blocks α) (k : Nat) (t : Blocks α) : Prop :=
  t.a.Sublist g.a ∧ t.b.Sublist g.b ∧ t.c.Sublist g.c ∧
  t.a.length+t.b.length+t.c.length = k

def Disjoint {α : Type} (u v : Blocks α) : Prop :=
  disj u.a v.a ∧ disj u.b v.b ∧ disj u.c v.c

def LitBurn {α : Type} (g : Blocks α) (k : Nat) : Nat → Blocks α → Prop
  | 0,t => t = ⟨g.a,[],[]⟩ ∨ t = ⟨[],g.b,[]⟩
  | n+1,t => LitBurn g k n t ∨ (Valid g k t ∧
    ∃ u v, Valid g k u ∧ Valid g k v ∧ LitBurn g k n u ∧ LitBurn g k n v ∧
    Disjoint t u ∧ Disjoint t v ∧ Disjoint u v)

-- Every profile witness is realized by literal, mutually disjoint k-sets.
theorem realize {α : Type} [DecidableEq α] (g : Blocks α) (k : Nat)
    (hg : g.a.length=k ∧ g.b.length=k ∧ g.c.length=k+1)
    (hn : g.a.Nodup ∧ g.b.Nodup ∧ g.c.Nodup)
    (t : Blocks α) (ht : Valid g k t) (u v : Prof)
    (hu : u.a+u.b+u.c=k) (hv : v.a+v.b+v.c=k)
    (hf : canForce k (prof t) u v) :
    ∃ U V : Blocks α, Valid g k U ∧ Valid g k V ∧ prof U=u ∧ prof V=v ∧
      Disjoint t U ∧ Disjoint t V ∧ Disjoint U V := by
  rcases hf with ⟨fa,fb,fc⟩
  rcases allocate_two g.a t.a hn.1 ht.1 u.a v.a (by simpa [prof,hg.1] using fa) with
    ⟨ua,va,hua,hva,lua,lva,taU,taV,aUV⟩
  rcases allocate_two g.b t.b hn.2.1 ht.2.1 u.b v.b (by simpa [prof,hg.2.1] using fb) with
    ⟨ub,vb,hub,hvb,lub,lvb,tbU,tbV,bUV⟩
  rcases allocate_two g.c t.c hn.2.2 ht.2.2.1 u.c v.c (by simpa [prof,hg.2.2] using fc) with
    ⟨uc,vc,huc,hvc,luc,lvc,tcU,tcV,cUV⟩
  refine ⟨⟨ua,ub,uc⟩,⟨va,vb,vc⟩,⟨hua,hub,huc,?_⟩,⟨hva,hvb,hvc,?_⟩,?_,?_,
    ⟨taU,tbU,tcU⟩,⟨taV,tbV,tcV⟩,⟨aUV,bUV,cUV⟩⟩
  · simpa [lua,lub,luc] using hu
  · simpa [lva,lvb,lvc] using hv
  · cases u; simp_all [prof]
  · cases v; simp_all [prof]

theorem reach_sound {α : Type} [DecidableEq α] (g : Blocks α) (k : Nat)
    (hg : g.a.length=k ∧ g.b.length=k ∧ g.c.length=k+1)
    (hn : g.a.Nodup ∧ g.b.Nodup ∧ g.c.Nodup)
    (r : Nat) (t : Blocks α) (ht : Valid g k t)
    (hr : prof t ∈ reach k r) : LitBurn g k r t := by
  induction r generalizing t with
  | zero =>
    simp only [reach,List.mem_cons,List.mem_nil_iff,or_false] at hr
    rcases hr with h | h
    · left
      have ha : t.a.length=k := congrArg Prof.a h
      have hb : t.b.length=0 := congrArg Prof.b h
      have hc : t.c.length=0 := congrArg Prof.c h
      have ha' := ht.1.eq_of_length (ha.trans hg.1.symm)
      have hb' := List.length_eq_zero_iff.mp hb
      have hc' := List.length_eq_zero_iff.mp hc
      cases t; simp_all
    · right
      have ha : t.a.length=0 := congrArg Prof.a h
      have hb : t.b.length=k := congrArg Prof.b h
      have hc : t.c.length=0 := congrArg Prof.c h
      have ha' := List.length_eq_zero_iff.mp ha
      have hb' := ht.2.1.eq_of_length (hb.trans hg.2.1.symm)
      have hc' := List.length_eq_zero_iff.mp hc
      cases t; simp_all
  | succ r ih =>
    have h := (List.mem_filter.mp hr).2
    rw [Bool.or_eq_true] at h
    rcases h with h | h
    · exact Or.inl (ih t ht (List.contains_iff_mem.mp h))
    · obtain ⟨u,hu,hh⟩ := List.any_eq_true.mp h
      obtain ⟨v,hv,hf⟩ := List.any_eq_true.mp hh
      obtain ⟨U,V,hU,hV,hpU,hpV,dTU,dTV,dUV⟩ := realize g k hg hn t ht u v
        (reach_size k r u hu) (reach_size k r v hv) (of_decide_eq_true hf)
      exact Or.inr ⟨ht,U,V,hU,hV,ih U hU (hpU ▸ hu),ih V hV (hpV ▸ hv),dTU,dTV,dUV⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all9 : reach 9 6 = profiles 9 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all10 : reach 10 6 = profiles 10 := by decide

-- Thus with two disjoint manual ignitions, six subsequent synchronous
-- propagation rounds suffice on the literal Kneser hypergraph.
theorem literal_upper_9_10 {α : Type} [DecidableEq α] (g : Blocks α) (k : Nat)
    (hk : k=9 ∨ k=10)
    (hg : g.a.length=k ∧ g.b.length=k ∧ g.c.length=k+1)
    (hn : g.a.Nodup ∧ g.b.Nodup ∧ g.c.Nodup)
    (t : Blocks α) (ht : Valid g k t) : LitBurn g k 6 t := by
  apply reach_sound g k hg hn 6 t ht
  have hp := profile_complete k (prof t) ht.2.2.2
  rcases hk with h | h <;> subst k
  · rw [all9]; exact hp
  · rw [all10]; exact hp

#print axioms allocate_two
#print axioms literal_upper_9_10
end KneserEightAgent6
