import Std

/-! Literal integral cone presentation for A_3 (Agent 21).
The coefficient module below contains the finite-support polynomials as its
finitely supported elements. Every relation and every span witness is finite.
No external algebra library is used. -/
namespace ConePresentation21
noncomputable section

abbrev Mon (V : Type) := Option V → Nat
abbrev Form (V : Type) := Mon V → Int

def mplus {V : Type} (m n : Mon V) : Mon V := fun i => m i + n i
infixl:65 " +m " => mplus

def mzero (V : Type) : Mon V := fun _ => 0

def var {V : Type} (i : Option V) : Mon V := by
  classical
  exact fun j => if j = i then 1 else 0

def x {V : Type} : Mon V := var none

def z {V : Type} (i : V) : Mon V := var (some i)

theorem mplus_assoc {V : Type} (a b c : Mon V) : (a +m b) +m c = a +m (b +m c) := by
  funext i; simp [mplus, Nat.add_assoc]

theorem mplus_comm {V : Type} (a b : Mon V) : a +m b = b +m a := by
  funext i; simp [mplus, Nat.add_comm]

theorem mplus_left_comm {V : Type} (a b c : Mon V) : a +m (b +m c) = b +m (a +m c) := by
  funext i; simp [mplus, Nat.add_left_comm]

theorem mzero_add {V : Type} (a : Mon V) : mzero V +m a = a := by
  funext i; simp [mzero, mplus]

theorem add_mzero {V : Type} (a : Mon V) : a +m mzero V = a := by
  funext i; simp [mzero, mplus]

def basis {V : Type} (m : Mon V) : Form V := by
  classical
  exact fun t => if t = m then 1 else 0

def fzero (V : Type) : Form V := fun _ => 0

def fadd {V : Type} (a b : Form V) : Form V := fun t => a t + b t
infixl:65 " +f " => fadd

def smul {V : Type} (k : Int) (a : Form V) : Form V := fun t => k * a t
infixr:75 " *f " => smul

-- The three kinds of actual polynomial relation, each multiplied by any monomial.
def cube {V : Type} (m : Mon V) : Form V := basis (m +m x +m x +m x)

def hub {V : Type} (m : Mon V) (i : V) : Form V :=
  basis (m +m z i +m z i) +f 3 *f basis (m +m x +m z i) +f 3 *f basis (m +m x +m x)

def rim {V : Type} (m : Mon V) (i j : V) : Form V :=
  basis (m +m z i +m z j) +f (-3) *f basis (m +m x +m x)

inductive Rel {V : Type} (E : V → V → Prop) : Form V → Prop where
| cube (m : Mon V) : Rel E (ConePresentation21.cube m)
| hub (m : Mon V) (i : V) : Rel E (ConePresentation21.hub m i)
| rim (m : Mon V) (i j : V) (h : E i j) : Rel E (ConePresentation21.rim m i j)

inductive Span {V : Type} (E : V → V → Prop) : Form V → Prop where
| zero : Span E (fzero V)
| gen {a : Form V} : Rel E a → Span E a
| add {a b : Form V} : Span E a → Span E b → Span E (a +f b)
| scale (k : Int) {a : Form V} : Span E a → Span E (k *f a)

-- Coordinates which survive in the mod-three independent-set monomial quotient.
def Good {V : Type} (E : V → V → Prop) (t : Mon V) : Prop :=
  t none ≤ 2 ∧ (∀ i, t (some i) ≤ 1) ∧
  (∀ i j, E i j → ¬ (0 < t (some i) ∧ 0 < t (some j)))

theorem cube_bad {V : Type} {E : V → V → Prop} {t : Mon V} (h : Good E t) (m : Mon V) :
    t ≠ m +m x +m x +m x := by
  intro he
  have h0 := h.1
  rw [he] at h0
  simp [mplus, x, var] at h0

theorem hub_bad {V : Type} {E : V → V → Prop} {t : Mon V} (h : Good E t) (m : Mon V) (i : V) :
    t ≠ m +m z i +m z i := by
  intro he
  have h0 := h.2.1 i
  rw [he] at h0
  simp [mplus, z, var] at h0

theorem rim_bad {V : Type} {E : V → V → Prop} {t : Mon V} (h : Good E t) (m : Mon V) (i j : V) (he : E i j) :
    t ≠ m +m z i +m z j := by
  intro hh
  apply h.2.2 i j he
  rw [hh]
  constructor <;> simp [mplus, z, var] <;> omega

theorem rel_coord_multiple {V : Type} {E : V → V → Prop} {t : Mon V} (hg : Good E t)
    {f : Form V} (hr : Rel E f) : ∃ k : Int, f t = 3*k := by
  cases hr with
  | cube m =>
    refine ⟨0, ?_⟩
    simp [cube, basis, cube_bad hg m]
  | hub m i =>
    refine ⟨basis (m +m x +m z i) t + basis (m +m x +m x) t, ?_⟩
    simp [hub, fadd, smul, basis, hub_bad hg m i]
    omega
  | rim m i j he =>
    refine ⟨-basis (m +m x +m x) t, ?_⟩
    simp [rim, fadd, smul, basis, rim_bad hg m i j he]
    omega

theorem span_coord_multiple {V : Type} {E : V → V → Prop} {t : Mon V} (hg : Good E t)
    {f : Form V} (hf : Span E f) : ∃ k : Int, f t = 3*k := by
  induction hf with
  | zero => exact ⟨0, rfl⟩
  | gen h => exact rel_coord_multiple hg h
  | add ha hb ia ib =>
    obtain ⟨p,hp⟩ := ia
    obtain ⟨q,hq⟩ := ib
    exact ⟨p+q, by simp only [fadd, hp, hq]; omega⟩
  | scale k ha ia =>
    obtain ⟨p,hp⟩ := ia
    refine ⟨k*p, ?_⟩
    simp only [smul, hp]
    rw [← Int.mul_assoc, Int.mul_comm k 3, Int.mul_assoc]

-- Explicit 3-torsion vector from an edge and a multiplier.
def witness {V : Type} (m : Mon V) (i j : V) : Form V :=
  basis (m +m x +m x +m z i) +f basis (m +m x +m x +m z j)

theorem witness_annihilated {V : Type} {E : V → V → Prop} (m : Mon V) (i j : V) (he : E i j) :
    Span E (3 *f witness m i j) := by
  have h1 := Span.gen (Rel.hub (E := E) (m +m z j) i)
  have h2 := Span.scale (-1) (Span.gen (Rel.rim (m +m z i) i j he))
  have h3 := Span.scale (-3) (Span.gen (Rel.rim (m +m x) i j he))
  have h4 := Span.scale (-9) (Span.gen (Rel.cube (E := E) m))
  have h := Span.add (Span.add (Span.add h1 h2) h3) h4
  have eq : hub (m +m z j) i +f (-1) *f rim (m +m z i) i j +f
      (-3) *f rim (m +m x) i j +f (-9) *f cube m = 3 *f witness m i j := by
    funext t
    simp only [hub, rim, cube, witness, fadd, smul]
    simp only [mplus_assoc, mplus_left_comm, mplus_comm]
    omega
  rw [eq] at h
  exact h

theorem witness_coord {V : Type} (m : Mon V) (i j : V) (hne : i ≠ j) :
    witness m i j (m +m x +m x +m z i) = 1 := by
  have hn : m +m x +m x +m z i ≠ m +m x +m x +m z j := by
    intro h
    have hh := congrFun h (some i)
    simp [mplus, z, x, var, hne] at hh
  simp [witness, fadd, basis, hn]

-- Every integer multiple of the witness vanishes in the presentation iff
-- the multiplier is divisible by 3; in particular this is exact order 3.
theorem literal_cone_order_three {V : Type} {E : V → V → Prop}
    (m : Mon V) (i j : V) (he : E i j) (hne : i ≠ j)
    (hg : Good E (m +m x +m x +m z i)) (k : Int) :
    Span E (k *f witness m i j) ↔ ∃ u : Int, k = 3*u := by
  constructor
  · intro h
    obtain ⟨u,hu⟩ := span_coord_multiple hg h
    exact ⟨u, by simpa [smul, witness_coord m i j hne] using hu⟩
  · rintro ⟨u,rfl⟩
    have h := Span.scale u (witness_annihilated m i j he)
    have eq : u *f (3 *f witness m i j) = (3*u) *f witness m i j := by
      funext t; simp only [smul]; rw [← Int.mul_assoc, Int.mul_comm u 3]
    exact eq ▸ h

-- A finite monomial is represented by its hub power and list of rim factors.
def xp {V : Type} : Nat → Mon V
  | 0 => mzero V
  | a+1 => x +m xp a

def zp {V : Type} : List V → Mon V
  | [] => mzero V
  | i::l => z i +m zp l

def monomial {V : Type} (a : Nat) (l : List V) : Mon V := xp a +m zp l

theorem xp_add {V : Type} (a b : Nat) : (xp (V := V) (a+b)) = xp a +m xp b := by
  induction b with
  | zero => simp [xp, add_mzero]
  | succ b ih =>
    change x +m xp (a+b) = xp a +m (x +m xp b)
    rw [ih]
    exact mplus_left_comm x (xp a) (xp b)

theorem zp_append {V : Type} (l r : List V) : zp (l ++ r) = zp l +m zp r := by
  induction l with
  | nil => simp [zp, mzero_add]
  | cons i l ih => simp [zp, ih, mplus_assoc]

def Independent {V : Type} (E : V → V → Prop) (l : List V) : Prop :=
  l.Pairwise (fun i j => i ≠ j ∧ ¬ E i j)

theorem extract_bad_pair {V : Type} {R : V → V → Prop} (l : List V)
    (h : ¬ l.Pairwise R) : ∃ p q r i j, l = p ++ i :: q ++ j :: r ∧ ¬ R i j := by
  classical
  induction l with
  | nil => simp at h
  | cons i l ih =>
    rw [List.pairwise_cons] at h
    by_cases htail : l.Pairwise R
    · have hhead : ¬ ∀ j ∈ l, R i j := fun hh => h ⟨hh,htail⟩
      obtain ⟨j,hj⟩ := Classical.not_forall.mp hhead
      have hm : j ∈ l := by
        apply Classical.byContradiction
        intro hn
        exact hj (fun h => False.elim (hn h))
      have hn : ¬ R i j := fun hr => hj (fun _ => hr)
      obtain ⟨q,r,heq⟩ := List.append_of_mem hm
      exact ⟨[],q,r,i,j,by simp [heq],hn⟩
    · obtain ⟨p,q,r,a,b,heq,hbad⟩ := ih htail
      exact ⟨i::p,q,r,a,b,by simp [heq],hbad⟩

theorem monomial_succ {V : Type} (a : Nat) (l : List V) :
    monomial (a+1) l = monomial a l +m x := by
  simp only [monomial, xp, mplus_assoc, mplus_left_comm, mplus_comm]

theorem monomial_cons {V : Type} (a : Nat) (i : V) (l : List V) :
    monomial a (i::l) = monomial a l +m z i := by
  simp only [monomial, zp, mplus_assoc, mplus_left_comm, mplus_comm]

theorem monomial_bad_pair {V : Type} (a : Nat) (p q r : List V) (i j : V) :
    monomial a (p ++ i :: q ++ j :: r) = monomial a (p ++ q ++ r) +m z i +m z j := by
  simp only [monomial, zp_append, zp, mplus_assoc, mplus_left_comm, mplus_comm]

-- All homogeneous monomials above alpha+2 vanish in the actual relation span.
-- The sole graph hypothesis is the ordinary maximum independent-list bound.
theorem high_monomial {V : Type} {E : V → V → Prop} (alpha : Nat)
    (hmax : ∀ l : List V, Independent E l → l.length ≤ alpha)
    (a : Nat) (l : List V) (hdeg : alpha+2 < a+l.length) :
    Span E (basis (monomial a l)) := by
  classical
  have aux : ∀ n : Nat, ∀ l : List V, l.length = n → ∀ a : Nat,
      alpha+2 < a+l.length → Span E (basis (monomial a l)) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro l hn a hd
      by_cases ha : 3 ≤ a
      · have heq : monomial a l = monomial (a-3) l +m x +m x +m x := by
          have h : a-3+1+1+1 = a := by omega
          rw [← h, monomial_succ, monomial_succ, monomial_succ]
          congr 3 <;> omega
        rw [heq]
        exact Span.gen (Rel.cube (monomial (a-3) l))
      · have hbad : ¬ Independent E l := by
          intro hi
          have := hmax l hi
          omega
        obtain ⟨p,q,r,i,j,hl,hpair⟩ := extract_bad_pair l hbad
        let rest := p ++ q ++ r
        have hlen : rest.length+2 = l.length := by
          rw [hl]
          simp [rest]
          omega
        have h0 : rest.length < n := by omega
        have h2 := ih rest.length h0 rest rfl (a+2) (by omega)
        have h2' : Span E (basis (monomial a rest +m x +m x)) := by
          simpa only [show a+2 = a+1+1 by omega, monomial_succ] using h2
        have hrewrite : monomial a l = monomial a rest +m z i +m z j := by
          rw [hl]
          exact monomial_bad_pair a p q r i j
        by_cases hij : i = j
        · subst j
          have h1 := ih (i::rest).length (by simp; omega) (i::rest) rfl (a+1) (by simp; omega)
          have h1' : Span E (basis (monomial a rest +m x +m z i)) := by
            simpa only [monomial_succ, monomial_cons, mplus_assoc, mplus_left_comm, mplus_comm] using h1
          have hr := Span.gen (Rel.hub (E := E) (monomial a rest) i)
          have hc := Span.add (Span.add hr (Span.scale (-3) h1')) (Span.scale (-3) h2')
          have heq : hub (monomial a rest) i +f (-3) *f basis (monomial a rest +m x +m z i) +f
              (-3) *f basis (monomial a rest +m x +m x) = basis (monomial a l) := by
            rw [hrewrite]
            funext t
            simp only [hub, fadd, smul]
            omega
          exact heq ▸ hc
        · have he : E i j := by
            apply Classical.byContradiction
            intro hne
            exact hpair ⟨hij,hne⟩
          have hr := Span.gen (Rel.rim (monomial a rest) i j he)
          have hc := Span.add hr (Span.scale 3 h2')
          have heq : rim (monomial a rest) i j +f 3 *f basis (monomial a rest +m x +m x) =
              basis (monomial a l) := by
            rw [hrewrite]
            funext t
            simp only [rim, fadd, smul]
            omega
          exact heq ▸ hc
  exact aux l.length l rfl a hdeg

-- A finite polynomial of terms all above the degree cutoff.
def poly {V : Type} : List (Int × Nat × List V) → Form V
  | [] => fzero V
  | (c,a,l)::ts => c *f basis (monomial a l) +f poly ts

theorem high_polynomial {V : Type} {E : V → V → Prop} (alpha : Nat)
    (hmax : ∀ l : List V, Independent E l → l.length ≤ alpha)
    (ts : List (Int × Nat × List V))
    (hdeg : ∀ t ∈ ts, alpha+2 < t.2.1+t.2.2.length) : Span E (poly ts) := by
  induction ts with
  | nil => exact Span.zero
  | cons t ts ih =>
    obtain ⟨c,a,l⟩ := t
    exact Span.add (Span.scale c (high_monomial alpha hmax a l (hdeg (c,a,l) (by simp))))
      (ih (fun t ht => hdeg t (by simp [ht])))

theorem xp_none {V : Type} (a : Nat) : (xp (V := V) a) none = a := by
  induction a with
  | zero => rfl
  | succ a ih => simp [xp,mplus,x,var,ih]; omega

theorem xp_some {V : Type} (a : Nat) (i : V) : xp a (some i) = 0 := by
  induction a with
  | zero => rfl
  | succ a ih => simp [xp,mplus,x,var,ih]

theorem zp_none {V : Type} (l : List V) : zp l none = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih => simp [zp,mplus,z,var,ih]

theorem zp_support {V : Type} (l : List V) (i : V) : 0 < zp l (some i) ↔ i ∈ l := by
  classical
  induction l with
  | nil => simp [zp,mzero]
  | cons j l ih =>
    rw [zp]
    by_cases h : i = j
    · subst j; simp [mplus,z,var]; omega
    · simp [mplus,z,var,h,ih]

theorem zp_squarefree {V : Type} (l : List V) (h : l.Nodup) (i : V) : zp l (some i) ≤ 1 := by
  classical
  induction l with
  | nil => simp [zp,mzero]
  | cons j l ih =>
    obtain ⟨hn,ht⟩ := List.nodup_cons.mp h
    by_cases he : i = j
    · subst j
      have hz : zp l (some i) = 0 := by
        have hp : ¬ 0 < zp l (some i) := fun hp => hn ((zp_support l i).mp hp)
        omega
      simp [zp,mplus,z,var,hz]
    · simpa [zp,mplus,z,var,he] using ih ht

theorem independent_nodup {V : Type} {E : V → V → Prop} {l : List V}
    (h : Independent E l) : l.Nodup := h.imp (fun h => h.1)

theorem independent_noedge {V : Type} {E : V → V → Prop}
    (hs : ∀ i j, E i j → E j i) (hl : ∀ i, ¬ E i i)
    {l : List V} (h : Independent E l) (i j : V) (hi : i ∈ l) (hj : j ∈ l) : ¬ E i j := by
  induction l with
  | nil => simp at hi
  | cons a l ih =>
    obtain ⟨hh,ht⟩ := List.pairwise_cons.mp h
    rcases List.mem_cons.mp hi with hie|hit
    · rcases List.mem_cons.mp hj with hje|hjt
      · subst i; subst j; exact hl a
      · subst i; exact (hh j hjt).2
    · rcases List.mem_cons.mp hj with hje|hjt
      · subst j; exact fun he => (hh i hit).2 (hs i a he)
      · exact ih ht hit hjt

theorem independent_good {V : Type} {E : V → V → Prop}
    (hs : ∀ i j, E i j → E j i) (hl : ∀ i, ¬ E i i)
    (l : List V) (h : Independent E l) : Good E (monomial 2 l) := by
  refine ⟨?_,?_,?_⟩
  · simp [monomial,mplus,xp_none,zp_none]
  · intro i
    simpa [monomial,mplus,xp_some] using zp_squarefree l (independent_nodup h) i
  · intro i j he hij
    simp only [monomial,mplus,xp_some,Nat.zero_add,zp_support] at hij
    exact independent_noedge hs hl h i j hij.1 hij.2 he

theorem independent_edge_order_three {V : Type} {E : V → V → Prop}
    (hs : ∀ i j, E i j → E j i) (hl : ∀ i, ¬ E i i)
    (i j : V) (l : List V) (hi : Independent E (i::l)) (he : E i j) (k : Int) :
    Span E (k *f witness (monomial 0 l) i j) ↔ ∃ u : Int, k = 3*u := by
  have hne : i ≠ j := by intro h; subst j; exact hl i he
  have hg := independent_good hs hl (i::l) hi
  rw [show (2 : Nat) = 0+1+1 by rfl, monomial_succ, monomial_succ, monomial_cons] at hg
  simp only [mplus_assoc,mplus_left_comm,mplus_comm] at hg
  apply literal_cone_order_three (monomial 0 l) i j he hne
  simpa only [mplus_assoc,mplus_left_comm,mplus_comm] using hg

-- The literal cycle on n rim vertices, with no wrap-around ambiguity.
def cnext {n : Nat} (i : Fin n) : Fin n :=
  if h : i.val+1<n then ⟨i.val+1,h⟩ else ⟨0, Nat.zero_lt_of_lt i.isLt⟩

def CycleEdge {n : Nat} (i j : Fin n) : Prop := j = cnext i ∨ i = cnext j

theorem cycle_symm {n : Nat} (i j : Fin n) : CycleEdge i j → CycleEdge j i := by
  intro h; exact Or.symm h

theorem cnext_val {n : Nat} (i : Fin n) : (cnext i).val = (if i.val+1<n then i.val+1 else 0) := by
  unfold cnext; split <;> simp_all

theorem cnext_inj {n : Nat} (i j : Fin n) (h : cnext i = cnext j) : i = j := by
  have hh := congrArg Fin.val h
  rw [cnext_val,cnext_val] at hh
  apply Fin.ext
  have hi := i.isLt
  have hj := j.isLt
  split at hh <;> split at hh <;> omega

theorem cycle_loopfree {n : Nat} (hn : 2 ≤ n) (i : Fin n) : ¬ CycleEdge i i := by
  intro h
  have hh : i = cnext i := h.elim id id
  have hv := congrArg Fin.val hh
  rw [cnext_val] at hv
  have hi := i.isLt
  split at hv <;> omega

-- Succ(l) is disjoint from l and has the same size, proving alpha(C_n)≤floor(n/2).
theorem cycle_independence_upper {n : Nat} (hn : 2 ≤ n) (l : List (Fin n))
    (hi : Independent CycleEdge l) : l.length ≤ n/2 := by
  have hnd := independent_nodup hi
  have hmap : (l.map cnext).Nodup := List.Pairwise.map cnext
    (fun i j hne hh => hne (cnext_inj i j hh)) hnd
  have happ : (l ++ l.map cnext).Nodup := List.nodup_append.mpr ⟨hnd,hmap,by
    intro a ha b hb hab
    obtain ⟨c,hc,he⟩ := List.mem_map.mp hb
    have he' : a = cnext c := hab.trans he.symm
    exact independent_noedge cycle_symm (cycle_loopfree hn) hi c a hc ha (Or.inl he')⟩
  have hsub : l ++ l.map cnext ⊆ List.ofFn (fun i : Fin n => i) := by
    intro a ha
    exact List.mem_ofFn.mpr ⟨a,rfl⟩
  have hlen := happ.length_le_of_subset hsub
  simp only [List.length_append,List.length_map,List.length_ofFn] at hlen
  omega

-- Explicit alternating independent lists of every size up to floor(n/2).
def evens {n k : Nat} (hk : k ≤ n/2) : List (Fin n) :=
  List.ofFn (fun i : Fin k => ⟨2*i.val, by have := i.isLt; omega⟩)

theorem evens_length {n k : Nat} (hk : k ≤ n/2) : (evens hk).length = k := by
  simp [evens]

theorem evens_independent {n k : Nat} (hk : k ≤ n/2) : Independent CycleEdge (evens hk) := by
  unfold Independent evens
  apply List.pairwise_iff_getElem.mpr
  intro i j hi hj hij
  have hi' : i < k := by simpa using hi
  have hj' : j < k := by simpa using hj
  have h2i : 2*i+1 < n := by omega
  have h2j : 2*j+1 < n := by omega
  simp only [List.getElem_ofFn]
  constructor
  · intro h
    have hh := congrArg Fin.val h
    simp at hh
    omega
  · intro h
    rcases h with h|h
    · have hh := congrArg Fin.val h
      rw [cnext_val] at hh
      simp [h2i] at hh
      omega
    · have hh := congrArg Fin.val h
      rw [cnext_val] at hh
      simp [h2j] at hh
      omega

-- First vertex of every nonempty alternating list has a rim neighbor.
theorem evens_head {n k : Nat} (hk : k ≤ n/2) (hpos : 0 < k) :
    ∃ (i j : Fin n) (l : List (Fin n)), evens hk = i::l ∧ CycleEdge i j := by
  cases k with
  | zero => omega
  | succ k =>
    unfold evens
    rw [List.ofFn_succ]
    refine ⟨_,_,_,rfl,Or.inl rfl⟩

-- Literal all-n wheel upper degree bound and order-three witness in each
-- admissible complementary degree, not merely a bounded computational check.
theorem wheel_high_vanish {n : Nat} (hn : 3 ≤ n) (ts : List (Int × Nat × List (Fin n)))
    (hdeg : ∀ t ∈ ts, n/2+2 < t.2.1+t.2.2.length) : Span CycleEdge (poly ts) :=
  high_polynomial (n/2) (fun l h => cycle_independence_upper (by omega) l h) ts hdeg

theorem wheel_exact_three {n k : Nat} (hn : 3 ≤ n) (hk : k ≤ n/2) (hpos : 0 < k) :
    ∃ (i j : Fin n) (l : List (Fin n)), l.length+1 = k ∧
      Independent CycleEdge (i::l) ∧ CycleEdge i j ∧
      ∀ a : Int, Span CycleEdge (a *f witness (monomial 0 l) i j) ↔ ∃ b : Int, a=3*b := by
  obtain ⟨i,j,l,heq,he⟩ := evens_head hk hpos
  have hlen := evens_length hk
  rw [heq] at hlen
  have hi := evens_independent hk
  rw [heq] at hi
  refine ⟨i,j,l,by simpa using hlen,hi,he,?_⟩
  exact independent_edge_order_three cycle_symm (cycle_loopfree (by omega)) i j l hi he

#print axioms literal_cone_order_three
#print axioms high_monomial
#print axioms high_polynomial
#print axioms cycle_independence_upper
#print axioms evens_independent
#print axioms wheel_high_vanish
#print axioms wheel_exact_three
end
end ConePresentation21
