import PaletteTwoPin24

/-! Arbitrary residue words, including large and one-sided free components.
The graph proof supplies the exact independent port-count relations. This file
checks the unbounded algebraic classification of those relations. -/
namespace PaletteTwoPin24

inductive Atom where
  | grp (i j : Nat) (k : Bool)
  | pos | neg | lx | ly
  deriving DecidableEq, Repr
open Atom

def kInt (k : Bool) : Int := if k then 1 else 0

def ar : Atom → Int → Int → Prop
  | grp i j k, a,b => Group i j (kInt k) a b
  | pos,a,b => Sign a ∧ b=a
  | neg,a,b => Sign a ∧ b= -a
  | lx,a,b => (a=2 ∨ a= -2) ∧ b=0
  | ly,a,b => a=0 ∧ (b=2 ∨ b= -2)

def dx : Atom → Nat
  | grp i _ _ => i
  | pos | neg => 1
  | lx | ly => 0

def dy : Atom → Nat
  | grp _ j _ => j
  | pos | neg => 1
  | lx | ly => 0

def fx : Atom → Nat
  | grp i j _ => if j=0 then 0 else i
  | pos | neg => 1
  | lx | ly => 0

def bx : Atom → Int
  | grp i j k => if j=0 ∧ i>0 then 2*kInt k-i else -(i:Int)
  | pos | neg => -1
  | lx => -2
  | ly => 0

def tx : Atom → Bool
  | grp i _ _ => decide (3≤i)
  | lx => true
  | _ => false

def valid : Atom → Prop
  | grp i j _ => 3≤i+j
  | _ => True

def regularAtom : Atom → Prop
  | grp i j _ => 4≤i+j ∧ (i+j)%2=0
  | _ => True

def DX (l : List Atom) : Nat := (l.map dx).sum
def DY (l : List Atom) : Nat := (l.map dy).sum
def FX (l : List Atom) : Nat := (l.map fx).sum
def BX (l : List Atom) : Int := (l.map bx).sum
def TX (l : List Atom) : Prop := ∃ g ∈ l, tx g=true

@[simp] theorem DX_nil : DX []=0 := rfl
@[simp] theorem DY_nil : DY []=0 := rfl
@[simp] theorem FX_nil : FX []=0 := rfl
@[simp] theorem BX_nil : BX []=0 := rfl
@[simp] theorem DX_cons (g : Atom) (l : List Atom) : DX (g::l)=dx g+DX l := rfl
@[simp] theorem DY_cons (g : Atom) (l : List Atom) : DY (g::l)=dy g+DY l := rfl
@[simp] theorem FX_cons (g : Atom) (l : List Atom) : FX (g::l)=fx g+FX l := rfl
@[simp] theorem BX_cons (g : Atom) (l : List Atom) : BX (g::l)=bx g+BX l := rfl

inductive WR : List Atom → Int → Int → Prop where
  | nil : WR [] 0 0
  | cons {g l a b x y} : ar g a b → WR l x y → WR (g::l) (a+x) (b+y)

theorem wr_append {l m : List Atom} {a b c d : Int}
    (h : WR l a b) (h' : WR m c d) : WR (l++m) (a+c) (b+d) := by
  induction h with
  | nil => simpa using h'
  | cons h ht ih => simpa [Int.add_assoc] using WR.cons h ih

theorem wr_split {l m : List Atom} {a b : Int} (h : WR (l++m) a b) :
    ∃ x y u v : Int, WR l x y ∧ WR m u v ∧ a=x+u ∧ b=y+v := by
  induction l generalizing a b with
  | nil => exact ⟨0,0,a,b,WR.nil,h,by omega,by omega⟩
  | cons g l ih =>
    cases h with
    | cons hg hr =>
      obtain ⟨x,y,u,v,hx,hu,ha,hb⟩ := ih hr
      exact ⟨_,_,u,v,WR.cons hg hx,hu,by omega,by omega⟩

theorem wr_perm {l m : List Atom} (h : l.Perm m) {a b : Int} (w : WR l a b) : WR m a b := by
  induction h generalizing a b with
  | nil => exact w
  | cons g h ih =>
    cases w with
    | cons hg hw => exact WR.cons hg (ih hw)
  | swap x y l =>
    cases w with
    | cons hy hw =>
      cases hw with
      | cons hx ht => simpa [Int.add_left_comm] using WR.cons hx (WR.cons hy ht)
  | trans h₁ h₂ ih₁ ih₂ => exact ih₂ (ih₁ w)

theorem atom_valid_of_regular {g : Atom} (h : regularAtom g) : valid g := by
  cases g <;> simp [regularAtom,valid] at * <;> omega

theorem kInt_bound (k : Bool) : kInt k=0 ∨ kInt k=1 := by cases k <;> decide

theorem atom_project_x (g : Atom) (hg : valid g) (t : Nat) (ht : t≤fx g) :
    ∃ b : Int, ar g (bx g+2*t) b := by
  cases g with
  | grp i j k =>
    by_cases hj : j=0
    · subst j
      have hi : 3≤i := by simpa [valid] using hg
      have ht0 : t=0 := by simpa [fx] using ht
      subst t
      have hi0 : 0<i := by omega
      refine ⟨0, ?_⟩
      cases k
      · refine ⟨0,0,?_,?_,?_,?_,?_,?_,?_⟩ <;> (try simp [bx,kInt,hi0]) <;> omega
      · refine ⟨1,0,?_,?_,?_,?_,?_,?_,?_⟩ <;> (try simp [bx,kInt,hi0]) <;> omega
    · have hJ : 1≤(j:Int) := by omega
      have hT : (t:Int)≤i := by simpa [fx,hj] using ht
      obtain ⟨b,hb⟩ := group_project_x (i:=i) (j:=j) (k:=kInt k) (x:=t) hJ (by omega) hT
      exact ⟨b,by simpa [ar,bx,hj,Int.sub_eq_add_neg,Int.add_comm] using hb⟩
  | pos =>
    have ht' : t=0 ∨ t=1 := by simp [fx] at ht; omega
    rcases ht' with rfl | rfl <;> simp [ar,bx,Sign] <;> omega
  | neg =>
    have ht' : t=0 ∨ t=1 := by simp [fx] at ht; omega
    rcases ht' with rfl | rfl <;> simp [ar,bx,Sign] <;> omega
  | lx =>
    have ht' : t=0 := by simpa [fx] using ht
    subst t; exact ⟨0,by simp [ar,bx]⟩
  | ly =>
    have ht' : t=0 := by simpa [fx] using ht
    subst t; exact ⟨2,by simp [ar,bx]⟩

theorem word_project_range (l : List Atom) (hv : ∀ g ∈ l, valid g) (t : Nat) (ht : t≤FX l) :
    ∃ b : Int, WR l (BX l+2*t) b := by
  induction l generalizing t with
  | nil =>
    have h : t=0 := by simpa using ht
    subst t; exact ⟨0,WR.nil⟩
  | cons g l ih =>
    let t₁ := min t (fx g)
    let t₂ := t-t₁
    have h₁ : t₁≤fx g := Nat.min_le_right ..
    have h₂ : t₂≤FX l := by dsimp [t₁,t₂]; simp at ht; omega
    have ht12 : t₁+t₂=t := by dsimp [t₁,t₂]; omega
    obtain ⟨b,hb⟩ := atom_project_x g (hv g (by simp)) t₁ h₁
    obtain ⟨d,hd⟩ := ih (fun g hg => hv g (by simp [hg])) t₂ h₂
    refine ⟨b+d,?_⟩
    have h := WR.cons hb hd
    have heq : bx g+2*(t₁:Int)+(BX l+2*(t₂:Int)) = BX (g::l)+2*(t:Int) := by simp; omega
    rw [← heq]
    exact h

theorem atom_base_parity (g : Atom) : bx g % 2 = (dx g : Int)%2 := by
  cases g with
  | grp i j k => cases k <;> simp [bx,dx,kInt] <;> split <;> omega
  | pos | neg | lx | ly => decide

theorem word_base_parity (l : List Atom) : BX l%2=(DX l:Int)%2 := by
  induction l with
  | nil => decide
  | cons g l ih => have h := atom_base_parity g; simp; omega

theorem atom_toggle_x {g : Atom} {a b : Int} (ht : tx g=true) (h : ar g a b) :
    ∃ a' : Int, ar g a' b ∧ a'%8=(a+4)%8 := by
  cases g with
  | grp i j k =>
    have hi : 3≤(i:Int) := by simp [tx] at ht; omega
    exact group_toggle_x hi h
  | pos | neg | ly => simp [tx] at ht
  | lx =>
    simp [ar] at h
    obtain ⟨ha,rfl⟩ := h
    rcases ha with rfl | rfl
    · exact ⟨-2,by simp [ar],by decide⟩
    · exact ⟨2,by simp [ar],by decide⟩

theorem word_toggle_x {l : List Atom} {a b : Int} (ht : TX l) (h : WR l a b) :
    ∃ a' : Int, WR l a' b ∧ a'%8=(a+4)%8 := by
  induction h with
  | nil => obtain ⟨g,hg,_⟩ := ht; simp at hg
  | @cons g l a b x y hg hw ih =>
    obtain ⟨z,hz,hz'⟩ := ht
    rcases List.mem_cons.mp hz with rfl | hz
    · obtain ⟨a',ha',heq⟩ := atom_toggle_x hz' hg
      exact ⟨a'+x,WR.cons ha' hw,by omega⟩
    · obtain ⟨x',hx',heq⟩ := ih ⟨z,hz,hz'⟩
      exact ⟨a+x',WR.cons hg hx',by omega⟩

theorem no_toggle_atom {g : Atom} (hv : valid g) (ht : tx g=false) : fx g=dx g ∧ bx g= -(dx g:Int) := by
  cases g with
  | grp i j k =>
    have hi : i<3 := by simp [tx] at ht; omega
    by_cases hj : j=0
    · subst j; simp [valid] at hv; omega
    · simp [fx,dx,bx,hj]
  | pos | neg | ly => decide
  | lx => simp [tx] at ht

theorem no_toggle_word {l : List Atom} (hv : ∀ g ∈ l, valid g) (ht : ¬ TX l) :
    FX l=DX l ∧ BX l= -(DX l:Int) := by
  induction l with
  | nil => decide
  | cons g l ih =>
    have hg : tx g=false := by
      cases h : tx g
      · rfl
      · exact False.elim (ht ⟨g,by simp,h⟩)
    have hl : ¬TX l := fun ⟨z,hz,hh⟩ => ht ⟨z,by simp [hz],hh⟩
    obtain ⟨h₁,h₂⟩ := no_toggle_atom (hv g (by simp)) hg
    obtain ⟨h₃,h₄⟩ := ih (fun z hz => hv z (by simp [hz])) hl
    simp [h₁,h₂,h₃,h₄]; omega

def swapAtom (g : Atom) : Atom := match g with
  | grp i j k => grp j i k
  | pos => pos
  | neg => neg
  | lx => ly
  | ly => lx

theorem swap_valid (g : Atom) (h : valid g) : valid (swapAtom g) := by
  cases g <;> simp [swapAtom,valid] at * <;> omega

theorem swap_ar {g : Atom} {a b : Int} (h : ar g a b) : ar (swapAtom g) b a := by
  cases g with
  | grp i j k =>
    obtain ⟨x,y,hx,hx',hy,hy',hk,ha,hb⟩ := h
    exact ⟨y,x,hy,hy',hx,hx',by omega,hb,ha⟩
  | pos => simp [ar,swapAtom] at *; omega
  | neg => simp [ar,swapAtom] at *; omega
  | lx => exact ⟨h.2,h.1⟩
  | ly => exact ⟨h.2,h.1⟩

theorem swap_wr {l : List Atom} {a b : Int} (h : WR l a b) : WR (l.map swapAtom) b a := by
  induction h with
  | nil => exact WR.nil
  | cons ha hw ih => exact WR.cons (swap_ar ha) ih

theorem swapAtom_inv (g : Atom) : swapAtom (swapAtom g)=g := by cases g <;> rfl

theorem swap_list_inv (l : List Atom) : (l.map swapAtom).map swapAtom=l := by
  induction l with
  | nil => rfl
  | cons g l ih => simp [swapAtom_inv,ih]

theorem DX_swap (l : List Atom) : DX (l.map swapAtom)=DY l := by
  induction l with
  | nil => rfl
  | cons g l ih => simp [ih]; cases g <;> rfl

theorem valid_swap_list {l : List Atom} (hv : ∀ g ∈ l, valid g) :
    ∀ g ∈ l.map swapAtom, valid g := by
  intro g hg
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hg
  exact swap_valid a (hv a ha)

theorem proj_x_residue_range {l : List Atom} (hv : ∀ g ∈ l, valid g) (h3 : 3≤FX l)
    (r : Int) (hp : r%2=(DX l:Int)%2) : ∃ a b : Int, WR l a b ∧ a%8=r%8 := by
  have hbase := word_base_parity l
  let q := ((r-BX l)/2)%4
  have hq : 0≤q ∧ q≤3 := by dsimp [q]; omega
  let t := q.toNat
  have ht : (t:Int)=q := by dsimp [t]; omega
  obtain ⟨b,hb⟩ := word_project_range l hv t (by omega)
  exact ⟨_,b,hb,by dsimp [q] at ht; omega⟩

theorem proj_x_residue_toggle {l : List Atom} (hv : ∀ g ∈ l, valid g) (hf : 1≤FX l)
    (ht : TX l) (r : Int) (hp : r%2=(DX l:Int)%2) : ∃ a b : Int, WR l a b ∧ a%8=r%8 := by
  have hbase := word_base_parity l
  let q := ((r-BX l)/2)%2
  have hq : 0≤q ∧ q≤1 := by dsimp [q]; omega
  let t := q.toNat
  have ht' : (t:Int)=q := by dsimp [t]; omega
  obtain ⟨b,hb⟩ := word_project_range l hv t (by omega)
  by_cases hh : (BX l+2*(t:Int))%8=r%8
  · exact ⟨_,b,hb,hh⟩
  · obtain ⟨a',ha',heq⟩ := word_toggle_x ht hb
    exact ⟨a',b,ha',by dsimp [q] at ht'; omega⟩

theorem regular_proj_x {l : List Atom} (hv : ∀ g ∈ l, valid g) (hd : 4≤DX l) (he : DX l%2=0)
    (hmid : ∃ a b, WR l a b ∧ a%4=0) : ∃ a b, WR l a b ∧ a%8=4 := by
  by_cases h3 : 3≤FX l
  · exact proj_x_residue_range hv h3 4 (by omega)
  · have ht : TX l := by
      classical
      by_cases hh : TX l
      · exact hh
      · have h := no_toggle_word hv hh; omega
    by_cases hf : 1≤FX l
    · exact proj_x_residue_toggle hv hf ht 4 (by omega)
    · obtain ⟨a,b,hab,ha⟩ := hmid
      by_cases hh : a%8=4
      · exact ⟨a,b,hab,hh⟩
      · obtain ⟨a',ha',heq⟩ := word_toggle_x ht hab
        exact ⟨a',b,ha',by omega⟩

theorem special_proj_x {l : List Atom} (hv : ∀ g ∈ l, valid g) (hd : 2≤DX l) (he : DX l%2=0) :
    ∃ a b, WR l a b ∧ (a%8=4 ∨ a%8=6) := by
  by_cases h3 : 3≤FX l
  · obtain ⟨a,b,h,h'⟩ := proj_x_residue_range hv h3 4 (by omega)
    exact ⟨a,b,h,Or.inl h'⟩
  · by_cases ht : TX l
    · by_cases hf : 1≤FX l
      · obtain ⟨a,b,h,h'⟩ := proj_x_residue_toggle hv hf ht 4 (by omega)
        exact ⟨a,b,h,Or.inl h'⟩
      · obtain ⟨b,hb⟩ := word_project_range l hv 0 (by omega)
        have hpar := word_base_parity l
        by_cases hh : BX l%8=4 ∨ BX l%8=6
        · exact ⟨_,b,hb,by simpa using hh⟩
        · obtain ⟨a',ha',heq⟩ := word_toggle_x ht hb
          exact ⟨a',b,ha',by omega⟩
    · obtain ⟨h₁,h₂⟩ := no_toggle_word hv ht
      have hd2 : DX l=2 := by omega
      obtain ⟨b,hb⟩ := word_project_range l hv 0 (by omega)
      exact ⟨_,b,hb,Or.inr (by omega)⟩

theorem special_proj_y_as_x {l : List Atom} (hv : ∀ g ∈ l, valid g) (hd : 3≤DX l) (he : DX l%2=1) :
    ∃ a b, WR l a b ∧ (a%8=5 ∨ a%8=7) := by
  by_cases h3 : 3≤FX l
  · obtain ⟨a,b,h,h'⟩ := proj_x_residue_range hv h3 5 (by omega)
    exact ⟨a,b,h,Or.inl h'⟩
  · have ht : TX l := by
      classical
      by_cases hh : TX l
      · exact hh
      · have h := no_toggle_word hv hh; omega
    by_cases hf : 1≤FX l
    · obtain ⟨a,b,h,h'⟩ := proj_x_residue_toggle hv hf ht 5 (by omega)
      exact ⟨a,b,h,Or.inl h'⟩
    · obtain ⟨b,hb⟩ := word_project_range l hv 0 (by omega)
      have hpar := word_base_parity l
      by_cases hh : BX l%8=5 ∨ BX l%8=7
      · exact ⟨_,b,hb,by simpa using hh⟩
      · obtain ⟨a',ha',heq⟩ := word_toggle_x ht hb
        exact ⟨a',b,ha',by omega⟩


theorem swap_wr_back {l : List Atom} {a b : Int} (h : WR (l.map swapAtom) b a) : WR l a b := by
  have hh := swap_wr h
  rw [swap_list_inv] at hh
  exact hh

theorem word_toggle_y {l : List Atom} {a b : Int} (ht : TX (l.map swapAtom)) (h : WR l a b) :
    ∃ b' : Int, WR l a b' ∧ b'%8=(b+4)%8 := by
  obtain ⟨b',hb',heq⟩ := word_toggle_x ht (swap_wr h)
  exact ⟨b',swap_wr_back hb',heq⟩

def WordCan (l : List Atom) (a b : Int) : Prop :=
  ∃ x y : Int, WR l x y ∧ x%8=a%8 ∧ y%8=b%8

def WordSpecial (l : List Atom) : Prop := ∃ x y : Int, WR l x y ∧ Target x y

theorem regular_toggle_solves {l : List Atom} (hv : ∀ g ∈ l, valid g)
    (hx : 4≤DX l) (hy : 4≤DY l) (hxe : DX l%2=0) (hye : DY l%2=0)
    (hmid : ∃ a b, WR l a b ∧ a%4=0 ∧ b%4=0)
    (hs : ∀ a b, WR l a b → (a+b)%4=0)
    (ht : TX l ∨ TX (l.map swapAtom)) : WordCan l 4 4 := by
  rcases ht with ht | ht
  · obtain ⟨b,a,h,hb⟩ := regular_proj_x (l:=l.map swapAtom) (valid_swap_list hv)
      (by simpa [DX_swap] using hy) (by simpa [DX_swap] using hye)
      (by obtain ⟨a,b,h,_,hb⟩ := hmid; exact ⟨b,a,swap_wr h,hb⟩)
    have h' := swap_wr_back h
    have hh := hs a b h'
    by_cases ha : a%8=4
    · exact ⟨a,b,h',ha,hb⟩
    · obtain ⟨a',ha',heq⟩ := word_toggle_x ht h'
      exact ⟨a',b,ha',by omega,hb⟩
  · obtain ⟨a,b,h,ha⟩ := regular_proj_x hv hx hxe
      (by obtain ⟨a,b,h,ha,_⟩ := hmid; exact ⟨a,b,h,ha⟩)
    have hh := hs a b h
    by_cases hb : b%8=4
    · exact ⟨a,b,h,ha,hb⟩
    · obtain ⟨b',hb',heq⟩ := word_toggle_y ht h
      exact ⟨a,b',hb',ha,by omega⟩

theorem special_toggle_solves {l : List Atom} (hv : ∀ g ∈ l, valid g)
    (hx : 2≤DX l) (hy : 3≤DY l) (hxe : DX l%2=0) (hyo : DY l%2=1)
    (hs : ∀ a b, WR l a b → (a+b)%4=3)
    (ht : TX l ∨ TX (l.map swapAtom)) : WordSpecial l := by
  rcases ht with ht | ht
  · obtain ⟨b,a,h,hb⟩ := special_proj_y_as_x (l:=l.map swapAtom) (valid_swap_list hv)
      (by simpa [DX_swap] using hy) (by simpa [DX_swap] using hyo)
    have h' := swap_wr_back h
    have hh := hs a b h'
    by_cases ha : Target a b
    · exact ⟨a,b,h',ha⟩
    · obtain ⟨a',ha',heq⟩ := word_toggle_x ht h'
      exact ⟨a',b,ha',by unfold Target at *; omega⟩
  · obtain ⟨a,b,h,ha⟩ := special_proj_x hv hx hxe
    have hh := hs a b h
    by_cases hb : Target a b
    · exact ⟨a,b,h,hb⟩
    · obtain ⟨b',hb',heq⟩ := word_toggle_y ht h
      exact ⟨a,b',hb',by unfold Target at *; omega⟩

theorem no_toggles_normal_regular {l : List Atom} (hv : ∀ g ∈ l, regularAtom g)
    (htx : ¬ TX l) (hty : ¬ TX (l.map swapAtom)) :
    ∀ g ∈ l, (∃ k, g=grp 2 2 k) ∨ g=pos ∨ g=neg := by
  intro g hg
  have hh := hv g hg
  have htx' : tx g=false := by
    cases h : tx g
    · rfl
    · exact False.elim (htx ⟨g,hg,h⟩)
  have hty' : tx (swapAtom g)=false := by
    cases h : tx (swapAtom g)
    · rfl
    · exact False.elim (hty ⟨swapAtom g,List.mem_map.mpr ⟨g,hg,rfl⟩,h⟩)
  cases g with
  | grp i j k =>
    simp [tx,swapAtom] at htx' hty'
    simp [regularAtom] at hh
    have hi : i=2 := by omega
    have hj : j=2 := by omega
    exact Or.inl ⟨k,by rw [hi,hj]⟩
  | pos => exact Or.inr (Or.inl rfl)
  | neg => exact Or.inr (Or.inr rfl)
  | lx => simp [tx] at htx'
  | ly => simp [tx,swapAtom] at hty'

theorem no_toggles_normal_special {l : List Atom} {i j : Nat} {k : Bool}
    (hs : 3≤i+j ∧ (i+j)%2=1) (hm : grp i j k ∈ l)
    (htx : ¬ TX l) (hty : ¬ TX (l.map swapAtom)) : (i=2 ∧ j=1) ∨ (i=1 ∧ j=2) := by
  have hi : i<3 := by
    by_cases h : i<3
    · exact h
    · exact False.elim (htx ⟨grp i j k,hm,by simp [tx]; omega⟩)
  have hj : j<3 := by
    by_cases h : j<3
    · exact h
    · exact False.elim (hty ⟨swapAtom (grp i j k),List.mem_map.mpr ⟨_,hm,rfl⟩,by simp [tx,swapAtom]; omega⟩)
  omega

#print axioms regular_toggle_solves
#print axioms special_toggle_solves
#print axioms no_toggles_normal_regular
#print axioms no_toggles_normal_special
end PaletteTwoPin24
