import PaletteTwoPinWords24

namespace PaletteTwoPin24
open Atom

/-! From normalized signed-pair words to the four half-spin units. -/
theorem peel_odd {o e p n : Nat} {a b : Int} (h : Reach o e p n a b) (hc : 0<o) :
    ∃ x y u v : Int, Reach (o-1) e p n x y ∧ O u v ∧ a=x+u ∧ b=y+v := by
  induction h with
  | nil => omega
  | @odd o e p n a b x y hr hu ih =>
    exact ⟨a,b,x,y,by simpa using hr,hu,rfl,rfl⟩
  | @even o e p n a b x y hr hu ih =>
    obtain ⟨a',b',u,v,hh,hv,ha,hb⟩ := ih hc
    exact ⟨a'+x,b'+y,u,v,Reach.even hh hu,hv,by omega,by omega⟩
  | @pos o e p n a b x y hr hu ih =>
    obtain ⟨a',b',u,v,hh,hv,ha,hb⟩ := ih hc
    exact ⟨a'+x,b'+y,u,v,Reach.pos hh hu,hv,by omega,by omega⟩
  | @neg o e p n a b x y hr hu ih =>
    obtain ⟨a',b',u,v,hh,hv,ha,hb⟩ := ih hc
    exact ⟨a'+x,b'+y,u,v,Reach.neg hh hu,hv,by omega,by omega⟩

theorem peel_even {o e p n : Nat} {a b : Int} (h : Reach o e p n a b) (hc : 0<e) :
    ∃ x y u v : Int, Reach o (e-1) p n x y ∧ E u v ∧ a=x+u ∧ b=y+v := by
  induction h with
  | nil => omega
  | @odd o e p n a b x y hr hu ih =>
    obtain ⟨a',b',u,v,hh,hv,ha,hb⟩ := ih hc
    exact ⟨a'+x,b'+y,u,v,Reach.odd hh hu,hv,by omega,by omega⟩
  | @even o e p n a b x y hr hu ih =>
    exact ⟨a,b,x,y,by simpa using hr,hu,rfl,rfl⟩
  | @pos o e p n a b x y hr hu ih =>
    obtain ⟨a',b',u,v,hh,hv,ha,hb⟩ := ih hc
    exact ⟨a'+x,b'+y,u,v,Reach.pos hh hu,hv,by omega,by omega⟩
  | @neg o e p n a b x y hr hu ih =>
    obtain ⟨a',b',u,v,hh,hv,ha,hb⟩ := ih hc
    exact ⟨a'+x,b'+y,u,v,Reach.neg hh hu,hv,by omega,by omega⟩

theorem peel_pos {o e p n : Nat} {a b : Int} (h : Reach o e p n a b) (hc : 0<p) :
    ∃ x y u v : Int, Reach o e (p-1) n x y ∧ P u v ∧ a=x+u ∧ b=y+v := by
  induction h with
  | nil => omega
  | @odd o e p n a b x y hr hu ih =>
    obtain ⟨a',b',u,v,hh,hv,ha,hb⟩ := ih hc
    exact ⟨a'+x,b'+y,u,v,Reach.odd hh hu,hv,by omega,by omega⟩
  | @even o e p n a b x y hr hu ih =>
    obtain ⟨a',b',u,v,hh,hv,ha,hb⟩ := ih hc
    exact ⟨a'+x,b'+y,u,v,Reach.even hh hu,hv,by omega,by omega⟩
  | @pos o e p n a b x y hr hu ih =>
    exact ⟨a,b,x,y,by simpa using hr,hu,rfl,rfl⟩
  | @neg o e p n a b x y hr hu ih =>
    obtain ⟨a',b',u,v,hh,hv,ha,hb⟩ := ih hc
    exact ⟨a'+x,b'+y,u,v,Reach.neg hh hu,hv,by omega,by omega⟩

theorem peel_neg {o e p n : Nat} {a b : Int} (h : Reach o e p n a b) (hc : 0<n) :
    ∃ x y u v : Int, Reach o e p (n-1) x y ∧ N u v ∧ a=x+u ∧ b=y+v := by
  induction h with
  | nil => omega
  | @odd o e p n a b x y hr hu ih =>
    obtain ⟨a',b',u,v,hh,hv,ha,hb⟩ := ih hc
    exact ⟨a'+x,b'+y,u,v,Reach.odd hh hu,hv,by omega,by omega⟩
  | @even o e p n a b x y hr hu ih =>
    obtain ⟨a',b',u,v,hh,hv,ha,hb⟩ := ih hc
    exact ⟨a'+x,b'+y,u,v,Reach.even hh hu,hv,by omega,by omega⟩
  | @pos o e p n a b x y hr hu ih =>
    obtain ⟨a',b',u,v,hh,hv,ha,hb⟩ := ih hc
    exact ⟨a'+x,b'+y,u,v,Reach.pos hh hu,hv,by omega,by omega⟩
  | @neg o e p n a b x y hr hu ih =>
    exact ⟨a,b,x,y,by simpa using hr,hu,rfl,rfl⟩

inductive Block where
  | gO | gE | pp | pn | np | nn
  deriving DecidableEq, Repr

def Block.atoms : Block → List Atom
  | .gO => [grp 2 2 true]
  | .gE => [grp 2 2 false]
  | .pp => [pos,pos]
  | .pn => [pos,neg]
  | .np => [neg,pos]
  | .nn => [neg,neg]

def Block.rel : Block → Int → Int → Prop
  | .gO | .pn | .np => O
  | .gE => E
  | .pp => P
  | .nn => N

def Block.co : Block → Nat
  | .gO | .pn | .np => 1
  | _ => 0

def Block.ce : Block → Nat
  | .gE => 1
  | _ => 0

def Block.cp : Block → Nat
  | .pp => 1
  | _ => 0

def Block.cn : Block → Nat
  | .nn => 1
  | _ => 0

def Block.cg : Block → Nat
  | .gO | .gE => 1
  | _ => 0

def BA : List Block → List Atom
  | [] => []
  | b::bs => b.atoms++BA bs

def BO (bs : List Block) : Nat := (bs.map Block.co).sum
def BE (bs : List Block) : Nat := (bs.map Block.ce).sum
def BP (bs : List Block) : Nat := (bs.map Block.cp).sum
def BN (bs : List Block) : Nat := (bs.map Block.cn).sum
def BG (bs : List Block) : Nat := (bs.map Block.cg).sum

@[simp] theorem BA_nil : BA []=[] := rfl
@[simp] theorem BA_cons (b : Block) (bs : List Block) : BA (b::bs)=b.atoms++BA bs := rfl
@[simp] theorem BO_nil : BO []=0 := rfl
@[simp] theorem BE_nil : BE []=0 := rfl
@[simp] theorem BP_nil : BP []=0 := rfl
@[simp] theorem BN_nil : BN []=0 := rfl
@[simp] theorem BG_nil : BG []=0 := rfl
@[simp] theorem BO_cons (b : Block) (bs : List Block) : BO (b::bs)=b.co+BO bs := rfl
@[simp] theorem BE_cons (b : Block) (bs : List Block) : BE (b::bs)=b.ce+BE bs := rfl
@[simp] theorem BP_cons (b : Block) (bs : List Block) : BP (b::bs)=b.cp+BP bs := rfl
@[simp] theorem BN_cons (b : Block) (bs : List Block) : BN (b::bs)=b.cn+BN bs := rfl
@[simp] theorem BG_cons (b : Block) (bs : List Block) : BG (b::bs)=b.cg+BG bs := rfl

theorem wr_singleton {g : Atom} {a b : Int} : WR [g] a b ↔ ar g a b := by
  constructor
  · intro h
    cases h with
    | cons h ht => cases ht; simpa using h
  · intro h; simpa using WR.cons h WR.nil

theorem block_pn_wr (a c : Int) : WR [pos,neg] (2*a) (2*c) ↔ O a c := by
  change WR ([pos]++[neg]) (2*a) (2*c) ↔ O a c
  rw [← pair_pn]
  constructor
  · intro h; obtain ⟨x,y,u,v,hx,hu,ha,hc⟩ := wr_split h
    rw [wr_singleton] at hx hu
    exact ⟨x,u,hx.1,hu.1,by omega,by have := hx.2; have := hu.2; omega⟩
  · rintro ⟨x,y,hx,hy,ha,hc⟩
    rw [ha]; have he : 2*c=x+ -y := by omega
    rw [he]
    exact wr_append ((wr_singleton (g:=pos)).mpr (show ar pos x x from ⟨hx,rfl⟩)) ((wr_singleton (g:=neg)).mpr (show ar neg y (-y) from ⟨hy,rfl⟩))

theorem block_wr (b : Block) (a c : Int) : WR b.atoms (2*a) (2*c) ↔ b.rel a c := by
  cases b with
  | gO => simpa [Block.atoms,Block.rel,wr_singleton,ar,kInt] using group22_odd a c
  | gE => simpa [Block.atoms,Block.rel,wr_singleton,ar,kInt] using group22_even a c
  | pp =>
    change WR ([pos]++[pos]) (2*a) (2*c) ↔ P a c
    rw [← pair_pp]
    constructor
    · intro h; obtain ⟨x,y,u,v,hx,hu,ha,hc⟩ := wr_split h
      rw [wr_singleton] at hx hu
      exact ⟨x,u,hx.1,hu.1,by omega,by have := hx.2; have := hu.2; omega⟩
    · rintro ⟨x,y,hx,hy,ha,hc⟩
      rw [ha]; have he : 2*c=x+y := by omega
      rw [he]
      exact wr_append ((wr_singleton (g:=pos)).mpr (show ar pos x x from ⟨hx,rfl⟩)) ((wr_singleton (g:=pos)).mpr (show ar pos y y from ⟨hy,rfl⟩))
  | nn =>
    change WR ([neg]++[neg]) (2*a) (2*c) ↔ N a c
    rw [← pair_nn]
    constructor
    · intro h; obtain ⟨x,y,u,v,hx,hu,ha,hc⟩ := wr_split h
      rw [wr_singleton] at hx hu
      exact ⟨x,u,hx.1,hu.1,by omega,by have := hx.2; have := hu.2; omega⟩
    · rintro ⟨x,y,hx,hy,ha,hc⟩
      rw [ha]; have he : 2*c= -x+ -y := by omega
      rw [he]
      exact wr_append ((wr_singleton (g:=neg)).mpr (show ar neg x (-x) from ⟨hx,rfl⟩)) ((wr_singleton (g:=neg)).mpr (show ar neg y (-y) from ⟨hy,rfl⟩))
  | pn => exact block_pn_wr a c
  | np =>
    have hp : ([neg,pos]:List Atom).Perm [pos,neg] := List.Perm.swap pos neg []
    change WR [neg,pos] (2*a) (2*c) ↔ O a c
    have hpn := block_pn_wr a c
    exact ⟨fun h => hpn.mp (wr_perm hp h),fun h => wr_perm hp.symm (hpn.mpr h)⟩

theorem ar_parity {g : Atom} {a b : Int} (h : ar g a b) : a%2=(dx g:Int)%2 ∧ b%2=(dy g:Int)%2 := by
  cases g with
  | grp i j k =>
    obtain ⟨x,y,hx,hx',hy,hy',hk,ha,hb⟩ := h
    simp [dx,dy]; omega
  | pos => rcases h with ⟨h,rfl⟩; rcases h with rfl|rfl <;> decide
  | neg => rcases h with ⟨h,rfl⟩; rcases h with rfl|rfl <;> decide
  | lx => rcases h with ⟨h,rfl⟩; rcases h with rfl|rfl <;> decide
  | ly => rcases h with ⟨rfl,h⟩; rcases h with rfl|rfl <;> decide

theorem wr_parity {l : List Atom} {a b : Int} (h : WR l a b) : a%2=(DX l:Int)%2 ∧ b%2=(DY l:Int)%2 := by
  induction h with
  | nil => decide
  | cons h ht ih => have ha := ar_parity h; simp; omega

theorem dx_append (l m : List Atom) : DX (l++m)=DX l+DX m := by
  induction l with
  | nil => simp
  | cons g l ih => simp [ih,Nat.add_assoc]

theorem dy_append (l m : List Atom) : DY (l++m)=DY l+DY m := by
  induction l with
  | nil => simp
  | cons g l ih => simp [ih,Nat.add_assoc]

theorem dx_perm {l m : List Atom} (h : l.Perm m) : DX l=DX m := by
  induction h with
  | nil => rfl
  | cons g h ih => simp [ih]
  | swap x y l => simp; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem dy_perm {l m : List Atom} (h : l.Perm m) : DY l=DY m := by
  induction h with
  | nil => rfl
  | cons g h ih => simp [ih]
  | swap x y l => simp; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem dx_block (b : Block) : DX b.atoms=2 := by cases b <;> decide
theorem dy_block (b : Block) : DY b.atoms=2 := by cases b <;> decide

theorem dx_BA (bs : List Block) : DX (BA bs)=2*(BO bs+BE bs+BP bs+BN bs) := by
  induction bs with
  | nil => decide
  | cons b bs ih =>
    simp [dx_append,dx_block,ih]
    cases b <;> simp [Block.co,Block.ce,Block.cp,Block.cn] <;> omega

theorem dy_BA (bs : List Block) : DY (BA bs)=DX (BA bs) := by
  induction bs with
  | nil => decide
  | cons b bs ih => simp [dx_append,dy_append,dx_block,dy_block,ih]

theorem block_even {b : Block} {a c : Int} (h : WR b.atoms a c) : a%2=0 ∧ c%2=0 := by
  have hp := wr_parity h; rw [dx_block,dy_block] at hp; simpa using hp

theorem BA_even {bs : List Block} {a c : Int} (h : WR (BA bs) a c) : a%2=0 ∧ c%2=0 := by
  have hp := wr_parity h; rw [dy_BA,dx_BA] at hp; omega

theorem BA_reach (bs : List Block) (a c : Int) :
    WR (BA bs) (2*a) (2*c) ↔ Reach (BO bs) (BE bs) (BP bs) (BN bs) a c := by
  induction bs generalizing a c with
  | nil =>
    constructor
    · intro h
      have hn : ∀ a b, WR [] a b → a=0 ∧ b=0 := by intro a b h; cases h; exact ⟨rfl,rfl⟩
      obtain ⟨ha,hc⟩ := hn _ _ h
      have ha0 : a=0 := by omega
      have hc0 : c=0 := by omega
      subst a; subst c; exact Reach.nil
    · intro h; obtain ⟨rfl,rfl⟩ := reach_zero h; exact WR.nil
  | cons b bs ih =>
    constructor
    · intro h
      obtain ⟨x,y,u,v,hx,hu,ha,hc⟩ := wr_split (show WR (b.atoms++BA bs) (2*a) (2*c) from h)
      have hp := block_even hx
      have hq := BA_even hu
      have hxe : x=2*(x/2) := by omega
      have hye : y=2*(y/2) := by omega
      have hue : u=2*(u/2) := by omega
      have hve : v=2*(v/2) := by omega
      have hb : b.rel (x/2) (y/2) := (block_wr b _ _).mp (by rwa [← hxe,← hye])
      have hr : Reach (BO bs) (BE bs) (BP bs) (BN bs) (u/2) (v/2) := (ih _ _).mp (by rwa [← hue,← hve])
      have hea : a=u/2+x/2 := by omega
      have hec : c=v/2+y/2 := by omega
      rw [hea,hec]
      cases b <;> simp [Block.co,Block.ce,Block.cp,Block.cn,Block.rel] at hb ⊢
      · simpa [Nat.add_comm] using Reach.odd hr hb
      · simpa [Nat.add_comm] using Reach.even hr hb
      · simpa [Nat.add_comm] using Reach.pos hr hb
      · simpa [Nat.add_comm] using Reach.odd hr hb
      · simpa [Nat.add_comm] using Reach.odd hr hb
      · simpa [Nat.add_comm] using Reach.neg hr hb
    · intro h
      cases b <;> simp [Block.co,Block.ce,Block.cp,Block.cn] at h
      · obtain ⟨x,y,u,v,hr,hb,ha,hc⟩ := peel_odd h (by omega)
        have hr' : Reach (BO bs) (BE bs) (BP bs) (BN bs) x y := by simpa using hr
        have hw := (ih x y).mpr hr'
        have hbw := (block_wr Block.gO u v).mpr hb
        have hp := wr_append hbw hw
        have he : 2*a=2*u+2*x := by omega
        have hf : 2*c=2*v+2*y := by omega
        rw [he,hf]
        exact hp
      · obtain ⟨x,y,u,v,hr,hb,ha,hc⟩ := peel_even h (by omega)
        have hr' : Reach (BO bs) (BE bs) (BP bs) (BN bs) x y := by simpa using hr
        have hw := (ih x y).mpr hr'
        have hbw := (block_wr Block.gE u v).mpr hb
        have hp := wr_append hbw hw
        have he : 2*a=2*u+2*x := by omega
        have hf : 2*c=2*v+2*y := by omega
        rw [he,hf]
        exact hp
      · obtain ⟨x,y,u,v,hr,hb,ha,hc⟩ := peel_pos h (by omega)
        have hr' : Reach (BO bs) (BE bs) (BP bs) (BN bs) x y := by simpa using hr
        have hw := (ih x y).mpr hr'
        have hbw := (block_wr Block.pp u v).mpr hb
        have hp := wr_append hbw hw
        have he : 2*a=2*u+2*x := by omega
        have hf : 2*c=2*v+2*y := by omega
        rw [he,hf]
        exact hp
      · obtain ⟨x,y,u,v,hr,hb,ha,hc⟩ := peel_odd h (by omega)
        have hr' : Reach (BO bs) (BE bs) (BP bs) (BN bs) x y := by simpa using hr
        have hw := (ih x y).mpr hr'
        have hbw := (block_wr Block.pn u v).mpr hb
        have hp := wr_append hbw hw
        have he : 2*a=2*u+2*x := by omega
        have hf : 2*c=2*v+2*y := by omega
        rw [he,hf]
        exact hp
      · obtain ⟨x,y,u,v,hr,hb,ha,hc⟩ := peel_odd h (by omega)
        have hr' : Reach (BO bs) (BE bs) (BP bs) (BN bs) x y := by simpa using hr
        have hw := (ih x y).mpr hr'
        have hbw := (block_wr Block.np u v).mpr hb
        have hp := wr_append hbw hw
        have he : 2*a=2*u+2*x := by omega
        have hf : 2*c=2*v+2*y := by omega
        rw [he,hf]
        exact hp
      · obtain ⟨x,y,u,v,hr,hb,ha,hc⟩ := peel_neg h (by omega)
        have hr' : Reach (BO bs) (BE bs) (BP bs) (BN bs) x y := by simpa using hr
        have hw := (ih x y).mpr hr'
        have hbw := (block_wr Block.nn u v).mpr hb
        have hp := wr_append hbw hw
        have he : 2*a=2*u+2*x := by omega
        have hf : 2*c=2*v+2*y := by omega
        rw [he,hf]
        exact hp
def Normal (g : Atom) : Prop := (∃ k, g=grp 2 2 k) ∨ g=pos ∨ g=neg

theorem normal_odd_has_direct {l : List Atom} (hn : ∀ g∈l, Normal g) (ho : DX l%2=1) :
    ∃ g∈l, g=pos ∨ g=neg := by
  induction l with
  | nil => simp at ho
  | cons g l ih =>
    rcases hn g (by simp) with ⟨k,rfl⟩ | h | h
    · have h' : DX l%2=1 := by simp [dx] at ho; omega
      obtain ⟨z,hz,hz'⟩ := ih (fun z hz => hn z (by simp [hz])) h'
      exact ⟨z,by simp [hz],hz'⟩
    · exact ⟨g,by simp,Or.inl h⟩
    · exact ⟨g,by simp,Or.inr h⟩

theorem normal_decomp (l : List Atom) (hn : ∀ g∈l, Normal g) (he : DX l%2=0) :
    ∃ bs : List Block, l.Perm (BA bs) := by
  cases l with
  | nil => exact ⟨[],List.Perm.nil⟩
  | cons g l =>
    have ht : ∀ z∈l, Normal z := fun z hz => hn z (by simp [hz])
    rcases hn g (by simp) with ⟨k,rfl⟩ | h | h
    · have ht' : DX l%2=0 := by simp [dx] at he; omega
      obtain ⟨bs,hbs⟩ := normal_decomp l ht ht'
      cases k
      · exact ⟨Block.gE::bs,hbs.cons _⟩
      · exact ⟨Block.gO::bs,hbs.cons _⟩
    · have ho : DX l%2=1 := by subst g; simp [dx] at he; omega
      obtain ⟨z,hz,hz'⟩ := normal_odd_has_direct ht ho
      obtain ⟨s,t,hr⟩ := List.append_of_mem hz
      have hp : l.Perm (z::(s++t)) := hr ▸ List.perm_middle
      have hlen : (s++t).length < (g::l).length := by simp [hr]; omega
      have hnorm : ∀ x∈s++t, Normal x := fun x hx => ht x (hp.symm.subset (by simp [hx]))
      have hd := dx_perm hp
      have hzdx : dx z=1 := by rcases hz' with rfl|rfl <;> rfl
      have hpar : DX (s++t)%2=0 := by simp [hzdx] at hd; omega
      obtain ⟨bs,hbs⟩ := normal_decomp (s++t) hnorm hpar
      have hperm := (hp.trans (hbs.cons z)).cons g
      subst g
      rcases hz' with rfl|rfl
      · exact ⟨Block.pp::bs,hperm⟩
      · exact ⟨Block.pn::bs,hperm⟩
    · have ho : DX l%2=1 := by subst g; simp [dx] at he; omega
      obtain ⟨z,hz,hz'⟩ := normal_odd_has_direct ht ho
      obtain ⟨s,t,hr⟩ := List.append_of_mem hz
      have hp : l.Perm (z::(s++t)) := hr ▸ List.perm_middle
      have hlen : (s++t).length < (g::l).length := by simp [hr]; omega
      have hnorm : ∀ x∈s++t, Normal x := fun x hx => ht x (hp.symm.subset (by simp [hx]))
      have hd := dx_perm hp
      have hzdx : dx z=1 := by rcases hz' with rfl|rfl <;> rfl
      have hpar : DX (s++t)%2=0 := by simp [hzdx] at hd; omega
      obtain ⟨bs,hbs⟩ := normal_decomp (s++t) hnorm hpar
      have hperm := (hp.trans (hbs.cons z)).cons g
      subst g
      rcases hz' with rfl|rfl
      · exact ⟨Block.np::bs,hperm⟩
      · exact ⟨Block.nn::bs,hperm⟩
termination_by l.length

theorem BA_has_group {bs : List Block} {k : Bool} (h : grp 2 2 k ∈ BA bs) : 0<BO bs+BE bs := by
  induction bs with
  | nil => simp at h
  | cons b bs ih =>
    simp at h
    rcases h with h | h
    · cases b <;> simp [Block.atoms,Block.co,Block.ce] at * <;> omega
    · have hh := ih h; simp; omega

theorem BA_total_parity {bs : List Block} (h : ∀ a b, WR (BA bs) a b → (a+b)%4=0)
    (hw : ∃ a b, WR (BA bs) a b) : BO bs%2=0 := by
  obtain ⟨a,b,hab⟩ := hw
  have hp := BA_even hab
  have he : a=2*(a/2) := by omega
  have hf : b=2*(b/2) := by omega
  have hr := (BA_reach bs (a/2) (b/2)).mp (by rwa [← he,← hf])
  have hh := reach_parity hr
  have hs := h a b hab
  omega

theorem BA_wordCan (bs : List Block) : WordCan (BA bs) 4 4 ↔ Can (BO bs) (BE bs) (BP bs) (BN bs) 2 2 := by
  constructor
  · rintro ⟨a,b,hw,ha,hb⟩
    have hp := BA_even hw
    have he : a=2*(a/2) := by omega
    have hf : b=2*(b/2) := by omega
    exact ⟨a/2,b/2,(BA_reach bs _ _).mp (by rwa [← he,← hf]),by omega,by omega⟩
  · rintro ⟨a,b,hr,ha,hb⟩
    exact ⟨2*a,2*b,(BA_reach bs _ _).mpr hr,by omega,by omega⟩

theorem wordCan_perm {l m : List Atom} (hp : l.Perm m) {a b : Int} : WordCan l a b ↔ WordCan m a b := by
  constructor
  · rintro ⟨x,y,h,hx,hy⟩; exact ⟨x,y,wr_perm hp h,hx,hy⟩
  · rintro ⟨x,y,h,hx,hy⟩; exact ⟨x,y,wr_perm hp.symm h,hx,hy⟩

theorem wordSpecial_perm {l m : List Atom} (hp : l.Perm m) : WordSpecial l ↔ WordSpecial m := by
  constructor
  · rintro ⟨x,y,h,ht⟩; exact ⟨x,y,wr_perm hp h,ht⟩
  · rintro ⟨x,y,h,ht⟩; exact ⟨x,y,wr_perm hp.symm h,ht⟩

theorem block_count_length (bs : List Block) : BO bs+BE bs+BP bs+BN bs=bs.length := by
  induction bs with
  | nil => decide
  | cons b bs ih =>
    simp
    cases b <;> simp [Block.co,Block.ce,Block.cp,Block.cn] <;> omega

def RegularBad (l : List Atom) : Prop :=
  l.Perm [grp 2 2 true,grp 2 2 true] ∨ l.Perm [grp 2 2 true,pos,neg]

theorem bad_two_blocks {bs : List Block}
    (ho : BO bs=2) (he : BE bs=0) (hp : BP bs=0) (hn : BN bs=0)
    (hg : ∃ k, grp 2 2 k∈BA bs) : RegularBad (BA bs) := by
  have hlen := block_count_length bs
  have hl : bs.length=2 := by omega
  cases bs with
  | nil => simp at hl
  | cons b bs =>
    cases bs with
    | nil => simp at hl
    | cons c bs =>
      have hn' : bs=[] := by apply List.eq_nil_of_length_eq_zero; change bs.length+1+1=2 at hl; omega
      subst bs
      cases b <;> cases c <;> simp [Block.co,Block.ce,Block.cp,Block.cn] at ho he hp hn
      all_goals
        first
        | exact Or.inl (List.Perm.refl _)
        | exact Or.inr (List.Perm.refl _)
        | exact Or.inr (List.Perm.cons _ (List.Perm.swap _ _ []))
        | exact Or.inr (List.perm_append_comm (l₁:=[pos,neg]) (l₂:=[grp 2 2 true]))
        | exact Or.inr ((List.Perm.swap pos neg [grp 2 2 true]).trans (List.perm_append_comm (l₁:=[pos,neg]) (l₂:=[grp 2 2 true])))
        | obtain ⟨k,hk⟩ := hg; simp [BA,Block.atoms] at hk

theorem bad_regular_fails {l : List Atom} (h : RegularBad l) : ¬ WordCan l 4 4 := by
  rcases h with hp|hp
  · intro hc
    have hw := (wordCan_perm hp).mp hc
    have hr := (BA_wordCan [Block.gO,Block.gO]).mp hw
    exact noTwoO hr
  · intro hc
    have hw := (wordCan_perm hp).mp hc
    have hr := (BA_wordCan [Block.gO,Block.pn]).mp hw
    exact noTwoO hr

theorem regular_word_classification (l : List Atom)
    (hv : ∀ g∈l, regularAtom g)
    (hx : 4≤DX l) (hy : 4≤DY l) (hxe : DX l%2=0) (hye : DY l%2=0)
    (hmid : ∃ a b, WR l a b ∧ a%4=0 ∧ b%4=0)
    (hs : ∀ a b, WR l a b → (a+b)%4=0)
    (hg : ∃ i j k, grp i j k∈l) : ¬ WordCan l 4 4 ↔ RegularBad l := by
  constructor
  · intro hfail
    have hvalid : ∀ g∈l, valid g := fun g hm => atom_valid_of_regular (hv g hm)
    have htx : ¬TX l := fun ht => hfail (regular_toggle_solves hvalid hx hy hxe hye hmid hs (Or.inl ht))
    have hty : ¬TX (l.map swapAtom) := fun ht => hfail (regular_toggle_solves hvalid hx hy hxe hye hmid hs (Or.inr ht))
    have hnorm := no_toggles_normal_regular hv htx hty
    obtain ⟨bs,hperm⟩ := normal_decomp l hnorm hxe
    have hg' : ∃ k, grp 2 2 k∈BA bs := by
      obtain ⟨i,j,k,hk⟩ := hg
      rcases hnorm _ hk with ⟨k',hh⟩ | hh | hh
      · cases hh; exact ⟨k,hperm.subset hk⟩
      · contradiction
      · contradiction
    have hreal : 0<BO bs+BE bs := by obtain ⟨k,hk⟩ := hg'; exact BA_has_group hk
    have hdegree := dx_perm hperm
    rw [dx_BA] at hdegree
    have hcount : 2≤BO bs+BE bs+BP bs+BN bs := by omega
    have hpar : BO bs%2=0 := BA_total_parity
      (fun a b hw => hs a b (wr_perm hperm.symm hw))
      (by obtain ⟨a,b,hw,_,_⟩ := hmid; exact ⟨a,b,wr_perm hperm hw⟩)
    have hbad : BO bs=2 ∧ BE bs=0 ∧ BP bs=0 ∧ BN bs=0 := by
      by_cases hh : BO bs=2 ∧ BE bs=0 ∧ BP bs=0 ∧ BN bs=0
      · exact hh
      · exact False.elim (hfail ((wordCan_perm hperm).mpr ((BA_wordCan bs).mpr ((regular _ _ _ _ hpar hcount hreal).mpr hh))))
    have hb := bad_two_blocks hbad.1 hbad.2.1 hbad.2.2.1 hbad.2.2.2 hg'
    rcases hb with hh|hh
    · exact Or.inl (hperm.trans hh)
    · exact Or.inr (hperm.trans hh)
  · exact bad_regular_fails

#print axioms regular_word_classification

theorem BA_exists (bs : List Block) : ∃ a b, Reach (BO bs) (BE bs) (BP bs) (BN bs) a b := by
  induction bs with
  | nil => exact ⟨0,0,Reach.nil⟩
  | cons g bs ih =>
    obtain ⟨a,b,h⟩ := ih
    cases g
    · exact ⟨a+1,b,by simpa [Block.co,Block.ce,Block.cp,Block.cn,Nat.add_comm] using Reach.odd h (show O 1 0 by decide)⟩
    · exact ⟨a,b,by simpa [Block.co,Block.ce,Block.cp,Block.cn,Nat.add_comm] using Reach.even h (show E 0 0 by decide)⟩
    · exact ⟨a,b,by simpa [Block.co,Block.ce,Block.cp,Block.cn,Nat.add_comm] using Reach.pos h (show P 0 0 by decide)⟩
    · exact ⟨a+1,b,by simpa [Block.co,Block.ce,Block.cp,Block.cn,Nat.add_comm] using Reach.odd h (show O 1 0 by decide)⟩
    · exact ⟨a+1,b,by simpa [Block.co,Block.ce,Block.cp,Block.cn,Nat.add_comm] using Reach.odd h (show O 1 0 by decide)⟩
    · exact ⟨a,b,by simpa [Block.co,Block.ce,Block.cp,Block.cn,Nat.add_comm] using Reach.neg h (show N 0 0 by decide)⟩

theorem BA_shift {bs : List Block} {base : List Atom} {R : Int → Int → Prop}
    (hr : ∀ a b, R a b → WR base a b)
    (h : Shift (BO bs) (BE bs) (BP bs) (BN bs) R) : WordSpecial (base++BA bs) := by
  obtain ⟨a,b,x,y,hb,hw,ht⟩ := h
  exact ⟨a+2*x,b+2*y,wr_append (hr a b hb) ((BA_reach bs _ _).mpr hw),ht⟩

theorem base21_wr (k : Bool) (a b : Int) : WR [grp 2 1 k] a b ↔ S21 (2*kInt k-1) a b := by
  simpa [wr_singleton,ar] using group21 (kInt k) a b (kInt_bound k)

theorem base12pos_wr (k : Bool) (a b : Int) : WR [grp 1 2 k,pos] a b ↔ Base12 (2*kInt k-1) 1 a b := by
  change WR ([grp 1 2 k]++[pos]) a b ↔ _
  constructor
  · intro h
    obtain ⟨x,y,u,v,hx,hu,ha,hb⟩ := wr_split h
    rw [wr_singleton] at hx hu
    exact ⟨x,y,u,(group12 _ _ _ (kInt_bound k)).mp hx,hu.1,ha,by have := hu.2; omega⟩
  · rintro ⟨x,y,t,hx,ht,rfl,rfl⟩
    have hw : WR [grp 1 2 k] x y := wr_singleton.mpr ((group12 _ _ _ (kInt_bound k)).mpr hx)
    have ht' : WR [pos] t (1*t) := wr_singleton.mpr ⟨ht,by omega⟩
    exact wr_append hw ht'

theorem base12neg_wr (k : Bool) (a b : Int) : WR [grp 1 2 k,neg] a b ↔ Base12 (2*kInt k-1) (-1) a b := by
  change WR ([grp 1 2 k]++[neg]) a b ↔ _
  constructor
  · intro h
    obtain ⟨x,y,u,v,hx,hu,ha,hb⟩ := wr_split h
    rw [wr_singleton] at hx hu
    exact ⟨x,y,u,(group12 _ _ _ (kInt_bound k)).mp hx,hu.1,ha,by have := hu.2; omega⟩
  · rintro ⟨x,y,t,hx,ht,rfl,rfl⟩
    have hw : WR [grp 1 2 k] x y := wr_singleton.mpr ((group12 _ _ _ (kInt_bound k)).mpr hx)
    have ht' : WR [neg] t ((-1)*t) := wr_singleton.mpr ⟨ht,by omega⟩
    exact wr_append hw ht'

theorem BA_parity_base {bs : List Block} {base : List Atom} {a b : Int}
    (hw : WR base a b)
    (hs : ∀ x y, WR (base++BA bs) x y → (x+y)%4=3) :
    (a+b+2*(BO bs:Int))%4=3 := by
  obtain ⟨x,y,hr⟩ := BA_exists bs
  have h := hs _ _ (wr_append hw ((BA_reach bs x y).mpr hr))
  have hp := reach_parity hr
  omega

def SpecialBad (l : List Atom) : Prop := l.Perm [grp 1 2 true,neg]

theorem bad_special_fails {l : List Atom} (h : SpecialBad l) : ¬ WordSpecial l := by
  intro hw
  obtain ⟨a,b,hab,ht⟩ := (wordSpecial_perm h).mp hw
  have hb := (base12neg_wr true a b).mp hab
  exact b12_pn_zero (shift_of (show Base12 1 (-1) a b from hb) Reach.nil (by simpa using ht))

theorem special_word_classification (i j : Nat) (k : Bool) (rest : List Atom)
    (hodd : 3≤i+j ∧ (i+j)%2=1)
    (hrest : ∀ g∈rest, regularAtom g)
    (hx : 2≤DX (grp i j k::rest)) (hy : 3≤DY (grp i j k::rest))
    (hxe : DX (grp i j k::rest)%2=0) (hyo : DY (grp i j k::rest)%2=1)
    (hs : ∀ a b, WR (grp i j k::rest) a b → (a+b)%4=3) :
    ¬ WordSpecial (grp i j k::rest) ↔ SpecialBad (grp i j k::rest) := by
  constructor
  · intro hfail
    have hv : ∀ g∈grp i j k::rest, valid g := by
      intro g hg; rcases List.mem_cons.mp hg with rfl|hg
      · exact hodd.1
      · exact atom_valid_of_regular (hrest g hg)
    have htx : ¬ TX (grp i j k::rest) := fun h => hfail (special_toggle_solves hv hx hy hxe hyo hs (Or.inl h))
    have hty : ¬ TX ((grp i j k::rest).map swapAtom) := fun h => hfail (special_toggle_solves hv hx hy hxe hyo hs (Or.inr h))
    have hnorm := no_toggles_normal_regular hrest
      (fun ⟨g,hg,h⟩ => htx ⟨g,by simp [hg],h⟩)
      (fun ⟨g,hg,h⟩ => hty ⟨g,by simp [hg],h⟩)
    rcases no_toggles_normal_special hodd (by simp : grp i j k∈grp i j k::rest) htx hty with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · have hpar : DX rest%2=0 := by simp [dx] at hxe; omega
      obtain ⟨bs,hperm⟩ := normal_decomp rest hnorm hpar
      have hp := hperm.cons (grp 2 1 k)
      have hs' : ∀ a b, WR ([grp 2 1 k]++BA bs) a b → (a+b)%4=3 :=
        fun a b hw => hs a b (wr_perm hp.symm hw)
      cases k
      · have hb : WR [grp 2 1 false] 2 (-1) := (base21_wr false _ _).mpr (by decide)
        have hpar' := BA_parity_base hb hs'
        have ho : BO bs%2=1 := by omega
        have h := BA_shift (fun a b h => (base21_wr false a b).mpr h) (s21_neg _ _ _ _ ho)
        exact False.elim (hfail ((wordSpecial_perm hp).mpr h))
      · have hb : WR [grp 2 1 true] 2 1 := (base21_wr true _ _).mpr (by decide)
        have hpar' := BA_parity_base hb hs'
        have ho : BO bs%2=0 := by omega
        have hd := dy_perm hp
        simp [dy,dy_BA,dx_BA] at hd hy
        have hcount : 1≤BO bs+BE bs+BP bs+BN bs := by omega
        have h := BA_shift (fun a b h => (base21_wr true a b).mpr h) (s21_pos _ _ _ _ ho hcount)
        exact False.elim (hfail ((wordSpecial_perm hp).mpr h))
    · have hpar : DX rest%2=1 := by simp [dx] at hxe; omega
      obtain ⟨z,hz,hz'⟩ := normal_odd_has_direct hnorm hpar
      obtain ⟨s,t,hr⟩ := List.append_of_mem hz
      have hp : rest.Perm (z::(s++t)) := hr ▸ List.perm_middle
      have hnorm' : ∀ g∈s++t, Normal g := fun g hg => hnorm g (hp.symm.subset (by simp [hg]))
      have hd := dx_perm hp
      have hzdx : dx z=1 := by rcases hz' with rfl|rfl <;> rfl
      have hpar' : DX (s++t)%2=0 := by simp [hzdx] at hd; omega
      obtain ⟨bs,hbs⟩ := normal_decomp (s++t) hnorm' hpar'
      have hperm := (hp.trans (hbs.cons z)).cons (grp 1 2 k)
      have hs' : ∀ a b, WR ([grp 1 2 k,z]++BA bs) a b → (a+b)%4=3 :=
        fun a b hw => hs a b (wr_perm hperm.symm hw)
      rcases hz' with rfl|rfl
      · cases k
        · have hb : WR [grp 1 2 false,pos] (-2) (-3) := (base12pos_wr false _ _).mpr
            (show Base12 (-1) 1 (-2) (-3) from ⟨-1,-2,-1,by decide,by decide,by decide,by decide⟩)
          have hpar'' := BA_parity_base hb hs'
          have ho : BO bs%2=0 := by omega
          have h := BA_shift (fun a b h => (base12pos_wr false a b).mpr h) (b12_np _ _ _ _ ho)
          exact False.elim (hfail ((wordSpecial_perm hperm).mpr h))
        · have hb : WR [grp 1 2 true,pos] (-2) (-1) := (base12pos_wr true _ _).mpr
            (show Base12 1 1 (-2) (-1) from ⟨-1,0,-1,by decide,by decide,by decide,by decide⟩)
          have hpar'' := BA_parity_base hb hs'
          have ho : BO bs%2=1 := by omega
          have h := BA_shift (fun a b h => (base12pos_wr true a b).mpr h) (b12_pp _ _ _ _ ho)
          exact False.elim (hfail ((wordSpecial_perm hperm).mpr h))
      · cases k
        · have hb : WR [grp 1 2 false,neg] (-2) (-1) := (base12neg_wr false _ _).mpr
            (show Base12 (-1) (-1) (-2) (-1) from ⟨-1,-2,-1,by decide,by decide,by decide,by decide⟩)
          have hpar'' := BA_parity_base hb hs'
          have ho : BO bs%2=1 := by omega
          have h := BA_shift (fun a b h => (base12neg_wr false a b).mpr h) (b12_nn _ _ _ _ ho)
          exact False.elim (hfail ((wordSpecial_perm hperm).mpr h))
        · have hb : WR [grp 1 2 true,neg] 2 (-3) := (base12neg_wr true _ _).mpr
            (show Base12 1 (-1) 2 (-3) from ⟨1,-2,1,by decide,by decide,by decide,by decide⟩)
          have hpar'' := BA_parity_base hb hs'
          have ho : BO bs%2=0 := by omega
          by_cases hcount : 0<BO bs+BE bs+BP bs+BN bs
          · have h := BA_shift (fun a b h => (base12neg_wr true a b).mpr h) ((b12_pn _ _ _ _ ho).mpr hcount)
            exact False.elim (hfail ((wordSpecial_perm hperm).mpr h))
          · have hlen := block_count_length bs
            have hnil : bs=[] := List.eq_nil_of_length_eq_zero (by omega)
            subst bs
            exact hperm
  · exact bad_special_fails

#print axioms special_word_classification
#print axioms BA_reach
#print axioms normal_decomp
end PaletteTwoPin24
