import Std

/-! A certificate bridge for proper-sublist obstructions in F5^4.
All statements use indexed lists; equal labels can occur arbitrarily often. -/
namespace Quotient96
abbrev F := Fin 5
abbrev V := F × F × F × F

def zero : V := (0,0,0,0)
def add (a b : V) : V :=
  (a.1+b.1, a.2.1+b.2.1, a.2.2.1+b.2.2.1, a.2.2.2+b.2.2.2)
def smul (t : F) (a : V) : V := (t*a.1,t*a.2.1,t*a.2.2.1,t*a.2.2.2)

theorem f_assoc : ∀ a b c : F, (a+b)+c=a+(b+c) := by decide
theorem f_comm : ∀ a b : F, a+b=b+a := by decide
theorem f_cancel : ∀ a b : F, a+b=a ↔ b=0 := by decide
theorem f_shuffle : ∀ a b c d : F, (a+b)+(c+d)=(a+c)+(b+d) := by decide
theorem f_distrib : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
theorem f_neg_mul : ∀ a b c : F, -((a+b)*c)=-(a*c)+-(b*c) := by decide

theorem add_assoc (a b c : V) : add (add a b) c = add a (add b c) := by
  simp [add,f_assoc]
theorem add_comm (a b : V) : add a b = add b a := by simp [add,f_comm]
theorem zero_add (a : V) : add zero a=a := by simp [add,zero,Fin.zero_add]
theorem add_zero (a : V) : add a zero=a := by rw [add_comm,zero_add]
theorem add_eq_self (a b : V) : add a b=a ↔ b=zero := by
  rcases a with ⟨a0,a1,a2,a3⟩
  rcases b with ⟨b0,b1,b2,b3⟩
  simp [add,zero,Prod.mk.injEq,f_cancel]
theorem add_shuffle (a b c d : V) : add (add a b) (add c d) = add (add a c) (add b d) := by
  simp [add,f_shuffle]
theorem smul_add (a b : F) (x : V) : smul (a+b) x = add (smul a x) (smul b x) := by
  simp [smul,add,f_distrib]

def coord (p : Nat) (x : V) : F := match p with
  | 0 => x.1
  | 1 => x.2.1
  | 2 => x.2.2.1
  | _ => x.2.2.2

theorem coord_add (p : Nat) (a b : V) : coord p (add a b) = coord p a + coord p b := by
  cases p with
  | zero => rfl
  | succ p => cases p with
    | zero => rfl
    | succ p => cases p <;> rfl

def project (h : V) (p : Nat) (inv : F) (x : V) : V :=
  add x (smul (-(coord p x * inv)) h)

theorem project_add (h : V) (p : Nat) (inv : F) (a b : V) :
    project h p inv (add a b) = add (project h p inv a) (project h p inv b) := by
  simp only [project,coord_add,f_neg_mul,smul_add,add_shuffle]

theorem project_zero (h : V) (p : Nat) (inv : F) : project h p inv zero = zero := by
  have hc : coord p zero = 0 := by
    cases p with
    | zero => rfl
    | succ p => cases p with
      | zero => rfl
      | succ p => cases p <;> rfl
  rw [project,hc]
  have hneg : -(0 : F) = 0 := by decide
  simp [smul,add,zero,Fin.zero_mul,Fin.zero_add,hneg]

def total : List V → V
  | [] => zero
  | a::l => add a (total l)

def scale : Nat → V → V
  | 0, _ => zero
  | n+1, a => add a (scale n a)

theorem total_append (l r : List V) : total (l++r)=add (total l) (total r) := by
  induction l with
  | nil => simp [total,zero_add]
  | cons a l ih => simp [total,ih,add_assoc]

theorem total_perm {l r : List V} (h : l.Perm r) : total l = total r := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [total,ih]
  | swap a b l => simp [total,← add_assoc,add_comm a b]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem map_total (q : V → V) (qzero : q zero=zero)
    (qadd : ∀ a b, q (add a b)=add (q a) (q b)) (l : List V) :
    q (total l) = total (l.map q) := by
  induction l with
  | nil => simpa [total] using qzero
  | cons a l ih => simp [total,qadd,ih]

theorem total_const (l : List V) (a : V) (h : ∀ x ∈ l, x=a) : total l=scale l.length a := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    rw [total,List.length_cons,scale,h x (by simp),ih (fun y hy => h y (by simp [hy]))]

def Safe (B : V → Prop) (l : List V) : Prop :=
  ∀ s : List V, s.Sublist l → s ≠ [] → ¬ B (total s)

theorem safe_sublist {B : V → Prop} {l r : List V} (h : l.Sublist r) (hs : Safe B r) : Safe B l := by
  intro s hsub hn
  exact hs s (hsub.trans h) hn

theorem safe_perm {B : V → Prop} {l r : List V} (h : l.Perm r) (hs : Safe B r) : Safe B l := by
  intro s hsub hn
  obtain ⟨t,ht,htsub⟩ := List.exists_perm_sublist hsub h
  have htn : t ≠ [] := by
    intro hz
    have hl := ht.length_eq
    rw [hz] at hl
    exact hn (List.length_eq_zero_iff.mp hl.symm)
  rw [← total_perm ht]
  exact hs t htsub htn

def FullGood (Fbad : V → Prop) (l : List V) : Prop :=
  Safe (fun x => x=zero ∨ Fbad x) l

def ProperBad (Fbad : V → Prop) (S : V) (x : V) : Prop := x=zero ∨ x=S ∨ Fbad x

theorem proper_safe {l r : List V} {Fbad : V → Prop} {S : V}
    (hsub : r.Sublist l) (hlt : r.length < l.length) (ht : total l=S)
    (hg : FullGood Fbad l) : Safe (ProperBad Fbad S) r := by
  intro s hs hn hbad
  have hsl := hs.trans hsub
  have hgood := hg s hsl hn
  rcases hbad with hz | hS | hf
  · exact hgood (Or.inl hz)
  · obtain ⟨u,hperm⟩ := hsl.exists_perm_append
    have hu : u ≠ [] := by
      intro he
      have hl := hperm.length_eq
      rw [he,List.append_nil] at hl
      have hsle := hs.length_le
      omega
    have hsum : add (total s) (total u) = S := by
      rw [← total_append,← total_perm hperm,ht]
    have hz : total u=zero := (add_eq_self _ _).mp (hsum.trans hS.symm)
    have hgu := safe_perm hperm.symm hg
    exact hgu u (List.sublist_append_right s u) hu (Or.inl hz)
  · exact hgood (Or.inr hf)

structure Fiber where
  representative : V
  members : List V
  deriving Repr

inductive Filled : List Fiber → List Nat → List V → Prop where
  | nil : Filled [] [] []
  | cons {g gs n ns xs ys} : (∀ x ∈ xs, x ∈ g.members) → xs.length=n →
      Filled gs ns ys → Filled (g::gs) (n::ns) (xs++ys)

inductive CountsLE : List Nat → List Nat → Prop where
  | nil : CountsLE [] []
  | cons {m n ms ns} : m≤n → CountsLE ms ns → CountsLE (m::ms) (n::ns)

def dominates : List Nat → List Nat → Bool
  | [], [] => true
  | n::ns, b::bs => decide (b≤n) && dominates ns bs
  | _, _ => false

theorem dominates_iff (n b : List Nat) : dominates n b=true ↔ CountsLE b n := by
  induction n generalizing b with
  | nil => cases b <;> simp [dominates,CountsLE.nil] <;> intro h <;> cases h
  | cons n ns ih =>
    cases b with
    | nil => simp [dominates]; intro h; cases h
    | cons b bs =>
      simp only [dominates,Bool.and_eq_true,decide_eq_true_eq,ih]
      constructor
      · rintro ⟨h,hh⟩; exact .cons h hh
      · intro h; cases h with | cons a b => exact ⟨a,b⟩

theorem Filled.length {gs ns l} (h : Filled gs ns l) : l.length=ns.sum := by
  induction h with
  | nil => rfl
  | cons hm hl hf ih => simp [List.length_append,hl,ih]

theorem Filled.countLength {gs ns l} (h : Filled gs ns l) : ns.length=gs.length := by
  induction h with
  | nil => rfl
  | cons _ _ _ ih => simp [ih]

def profileTotal : List Fiber → List Nat → V
  | g::gs,n::ns => add (scale n g.representative) (profileTotal gs ns)
  | _,_ => zero

theorem Filled.project_total {gs ns l} (h : Filled gs ns l) (q : V → V)
    (qzero : q zero=zero) (qadd : ∀ a b, q (add a b)=add (q a) (q b))
    (hproj : ∀ g ∈ gs, ∀ x ∈ g.members, q x=g.representative) :
    q (total l)=profileTotal gs ns := by
  induction h with
  | nil => exact qzero
  | @cons g gs n ns xs ys hm hl hf ih =>
    have hxs : total (xs.map q)=scale n g.representative := by
      rw [total_const (xs.map q) g.representative]
      · simp [hl]
      · intro a ha
        obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
        exact hproj g (by simp) x (hm x hx)
    rw [total_append,qadd,map_total q qzero qadd xs,hxs,ih (fun g hg => hproj g (by simp [hg])),profileTotal]

theorem Filled.select {gs ns l} (h : Filled gs ns l) {bs} (hb : CountsLE bs ns) :
    ∃ r, r.Sublist l ∧ Filled gs bs r := by
  induction h generalizing bs with
  | nil => cases hb; exact ⟨[],List.Sublist.slnil,.nil⟩
  | @cons g gs n ns xs ys hm hl hf ih =>
    cases hb with
    | @cons b _ bs _ hbn hbs =>
      obtain ⟨r,hr,hfill⟩ := ih hbs
      have ht := List.take_sublist b xs
      have hlen : (xs.take b).length=b := List.length_take_of_le (by omega)
      exact ⟨xs.take b ++ r,ht.append hr,.cons (fun x hx => hm x (ht.subset hx)) hlen hfill⟩

theorem assemble (gs : List Fiber) (l : List V)
    (hm : ∀ x ∈ l, x ∈ gs.flatMap Fiber.members) :
    ∃ ns r, r.Perm l ∧ Filled gs ns r := by
  induction gs generalizing l with
  | nil =>
    cases l with
    | nil => exact ⟨[],[],.nil,.nil⟩
    | cons a l => exact False.elim (by simpa using hm a (by simp))
  | cons g gs ih =>
    let p : V → Bool := fun x => decide (x ∈ g.members)
    let xs := l.filter p
    let ys := l.filter (fun x => !p x)
    have hy : ∀ x ∈ ys, x ∈ gs.flatMap Fiber.members := by
      intro x hx
      have hx' : x ∈ l ∧ x ∉ g.members := by simpa [ys,p] using hx
      have h := hm x hx'.1
      simp only [List.flatMap_cons,List.mem_append] at h
      exact h.resolve_left hx'.2
    obtain ⟨ns,r,hperm,hfill⟩ := ih ys hy
    have hxs : ∀ x ∈ xs, x ∈ g.members := by
      intro x hx
      have hh : x ∈ l ∧ x ∈ g.members := by simpa [xs,p] using hx
      exact hh.2
    exact ⟨xs.length::ns,xs++r,(hperm.append_left xs).trans (List.filter_append_perm p l),.cons hxs rfl hfill⟩

-- Certificate soundness independent of any algorithm used to find witnesses.
theorem exclude (D : List V) (Fbad : V → Prop) (S : V) (gs : List Fiber)
    (q : V → V) (qzero : q zero=zero) (qadd : ∀ a b, q (add a b)=add (q a) (q b))
    (hd : ∀ x ∈ D, x ∈ gs.flatMap Fiber.members)
    (hp : ∀ g ∈ gs, ∀ x ∈ g.members, q x=g.representative)
    (blocks : List (List Nat))
    (hb : ∀ b ∈ blocks, b.sum≤12 ∧ ∀ r, Filled gs b r → ¬ Safe (ProperBad Fbad S) r)
    (cover : ∀ ns, ns.length=gs.length → ns.sum=13 → profileTotal gs ns=q S →
        ∃ b ∈ blocks, CountsLE b ns)
    (l : List V) (hl : l.length=13) (hD : ∀ x ∈ l, x ∈ D)
    (ht : total l=S) (hg : FullGood Fbad l) : False := by
  obtain ⟨ns,r,hperm,hfill⟩ := assemble gs l (fun x hx => hd x (hD x hx))
  have hrlen : r.length=13 := hperm.length_eq.trans hl
  have hrt : total r=S := (total_perm hperm).trans ht
  have hrg : FullGood Fbad r := safe_perm hperm hg
  obtain ⟨b,hbm,hble⟩ := cover ns hfill.countLength (hfill.length.symm.trans hrlen)
    ((hfill.project_total q qzero qadd hp).symm.trans (congrArg q hrt))
  obtain ⟨t,hsub,hft⟩ := hfill.select hble
  have hlt : t.length<r.length := by
    rw [hft.length,hrlen]; have h := (hb b hbm).1; omega
  exact (hb b hbm).2 t hft (proper_safe hsub hlt hrt hrg)

#print axioms project_add
#print axioms project_zero
#print axioms proper_safe
#print axioms Filled.project_total
#print axioms Filled.select
#print axioms assemble
#print axioms exclude
end Quotient96
