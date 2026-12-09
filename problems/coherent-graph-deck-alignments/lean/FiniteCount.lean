import Std

namespace DeckCount

/-- A bijection, with both inverse equations supplied. -/
structure Bij (A B : Type) where
  toFun : A → B
  invFun : B → A
  left_inv : ∀ a, invFun (toFun a) = a
  right_inv : ∀ b, toFun (invFun b) = b

namespace Bij

def refl (A : Type) : Bij A A := ⟨id,id,fun _ => rfl,fun _ => rfl⟩
def symm (e : Bij A B) : Bij B A := ⟨e.invFun,e.toFun,e.right_inv,e.left_inv⟩
def trans (e : Bij A B) (d : Bij B C) : Bij A C :=
  ⟨fun a => d.toFun (e.toFun a), fun c => e.invFun (d.invFun c),
    fun a => by rw [d.left_inv,e.left_inv], fun c => by rw [e.right_inv,d.right_inv]⟩
theorem inj (e : Bij A B) : Function.Injective e.toFun := by
  intro a b h
  rw [← e.left_inv a, ← e.left_inv b, h]

def sigmaCongr {A : Type} {B C : A → Type} (e : ∀ a, Bij (B a) (C a)) :
    Bij (Sigma B) (Sigma C) :=
  ⟨fun x => ⟨x.1,(e x.1).toFun x.2⟩,fun x => ⟨x.1,(e x.1).invFun x.2⟩,
   fun x => by cases x; simp [Bij.left_inv], fun x => by cases x; simp [Bij.right_inv]⟩

def piCongr {I : Type} {A B : I → Type} (e : ∀ i, Bij (A i) (B i)) :
    Bij ((i : I) → A i) ((i : I) → B i) :=
  ⟨fun f i => (e i).toFun (f i),fun g i => (e i).invFun (g i),
   fun f => funext (fun i => (e i).left_inv (f i)),
   fun g => funext (fun i => (e i).right_inv (g i))⟩
end Bij

/-- A genuine finite enumeration, no repetitions or omissions. -/
structure Enum (A : Type) where
  elems : List A
  nodup : elems.Nodup
  complete : ∀ a : A, a ∈ elems

namespace Enum

def size (e : Enum A) : Nat := e.elems.length

theorem same_size (e d : Enum A) : e.size = d.size := by
  have p := (List.perm_ext_iff_of_nodup e.nodup d.nodup).2
    (fun a => ⟨fun _ => d.complete a,fun _ => e.complete a⟩)
  exact p.length_eq

def map (e : Enum A) (b : Bij A B) : Enum B where
  elems := e.elems.map b.toFun
  nodup := by
    change List.Pairwise (fun a b => a ≠ b) _
    rw [List.pairwise_map]
    exact e.nodup.imp (fun h eq => h (b.inj eq))
  complete y := List.mem_map.mpr ⟨b.invFun y,e.complete _,b.right_inv y⟩

@[simp] theorem size_map (e : Enum A) (b : Bij A B) : (e.map b).size = e.size := by
  simp [size,map]

theorem bij_size (e : Enum A) (d : Enum B) (b : Bij A B) : e.size = d.size := by
  simpa using same_size (e.map b) d

def bool : Enum Bool := ⟨[false,true],by decide,by intro a; cases a <;> simp⟩
def fin (n : Nat) : Enum (Fin n) := ⟨List.finRange n,List.nodup_finRange n,List.mem_finRange⟩

/-- Enumeration of a subtype, with classical decidability only. -/
noncomputable def sub (e : Enum A) (P : A → Prop) : Enum {a // P a} := by
  classical
  let f : A → Option {a // P a} := fun a => if h : P a then some ⟨a,h⟩ else none
  have hv : ∀ a b, f a = some b → a = b.val := by
    intro a b h
    by_cases hp : P a
    · have h' : (⟨a,hp⟩ : {a // P a}) = b := by simpa [f,hp] using h
      exact congrArg Subtype.val h'
    · simp [f,hp] at h
  refine ⟨e.elems.filterMap f, ?_, ?_⟩
  · change List.Pairwise (fun a b => a ≠ b) _
    rw [List.pairwise_filterMap]
    exact e.nodup.imp (fun {a b} h c hc d hd eq => h ((hv a c hc).trans ((congrArg Subtype.val eq).trans (hv b d hd).symm)))
  · intro a
    exact List.mem_filterMap.mpr ⟨a.val,e.complete a.val,by simp [f,a.property]⟩

/-- Pairwise-disjoint concatenation of nodup lists has no repeats. -/
theorem nodup_flatMap {l : List A} (h : l.Nodup) {f : A → List B}
    (hf : ∀ a, (f a).Nodup)
    (hd : ∀ a b, a ≠ b → ∀ x, x ∈ f a → x ∉ f b) : (l.flatMap f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at h
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨hf a, ih h.2, ?_⟩
    intro x hx y hy eq
    rcases List.mem_flatMap.mp hy with ⟨b,hb,hy⟩
    have hab : a ≠ b := fun he => h.1 (he ▸ hb)
    exact hd a b hab x hx (eq ▸ hy)

def sigma {B : A → Type} (e : Enum A) (d : (a : A) → Enum (B a)) : Enum (Sigma B) where
  elems := e.elems.flatMap (fun a => (d a).elems.map (Sigma.mk a))
  nodup := by
    apply nodup_flatMap e.nodup
    · intro a
      change List.Pairwise (fun a b => a ≠ b) _
      rw [List.pairwise_map]
      exact (d a).nodup.imp (fun h eq => h (by cases eq; rfl))
    · intro a b h x hx hy
      rcases List.mem_map.mp hx with ⟨u,_,hu⟩
      rcases List.mem_map.mp hy with ⟨v,_,hv⟩
      exact h (congrArg Sigma.fst (hu.trans hv.symm))
  complete x := by
    apply List.mem_flatMap.mpr
    exact ⟨x.1,e.complete _,List.mem_map.mpr ⟨x.2,(d x.1).complete _,by cases x; rfl⟩⟩

@[simp] theorem size_sigma {B : A → Type} (e : Enum A) (d : (a : A) → Enum (B a)) :
    (e.sigma d).size = (e.elems.map (fun a => (d a).size)).sum := by
  simp [size,sigma,List.length_flatMap]

/-- The head/tail bijection for dependent functions on Fin (n+1). -/
def headTail {n : Nat} (B : Fin (n+1) → Type) :
    Bij (Sigma (fun _ : B 0 => (i : Fin n) → B i.succ)) ((i : Fin (n+1)) → B i) where
  toFun x := Fin.cases x.1 x.2
  invFun f := ⟨f 0,fun i => f i.succ⟩
  left_inv x := by cases x; simp
  right_inv f := by funext i; exact Fin.cases (by simp) (fun i => by simp) i

def pi : (n : Nat) → {B : Fin n → Type} → ((i : Fin n) → Enum (B i)) → Enum ((i : Fin n) → B i)
  | 0, B, _ => ⟨[fun i => Fin.elim0 i],by simp,by intro f; simp; funext i; exact Fin.elim0 i⟩
  | n+1, B, e => ((e 0).sigma (fun _ => pi n (fun i => e i.succ))).map (headTail B)

theorem sum_const (l : List A) (k : Nat) : (l.map (fun _ => k)).sum = l.length * k := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih,Nat.succ_mul,Nat.add_comm]

theorem size_pi (n : Nat) {B : Fin n → Type} (e : (i : Fin n) → Enum (B i)) :
    (pi n e).size = ((List.finRange n).map (fun i => (e i).size)).prod := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pi,size_map,size_sigma,sum_const,ih,List.finRange_succ]
    simp [size,Function.comp_def]

end Enum
end DeckCount
