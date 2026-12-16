import Std

namespace MixedBranch51

/-- Integer interval, never residue classes. -/
def InI (T x : Int) : Prop := -T ≤ x ∧ x ≤ T

def BijOnI (T : Int) (p : Int → Int) : Prop :=
  (∀ x, InI T x → InI T (p x)) ∧
  (∀ x y, InI T x → InI T y → p x = p y → x = y) ∧
  (∀ y, InI T y → ∃ x, InI T x ∧ p x = y)

def Additive (T : Int) (p : Int → Int) : Prop := BijOnI T p ∧ BijOnI T (fun x => x+p x)

structure Triple where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq, Repr

def Triple.zero (v : Triple) : Prop := v.x+v.y+v.z=0

def D (h e : Int) : Int := if e=0 then 2*h else -2*h-1

def Valid (h e w : Int) : Prop := (e=0 ∨ e=1) ∧ -2*h+e ≤ w ∧ w ≤ 2*h-e ∧ w%2=e

def fine (h e w : Int) : Triple := ⟨(w-D h e)/2,(w+D h e)/2,-w⟩

theorem fine_double {h e w : Int} (hv : Valid h e w) :
    2*(fine h e w).x=w-D h e ∧ 2*(fine h e w).y=w+D h e ∧ (fine h e w).z=-w := by
  rcases hv with ⟨he,hl,hh,hp⟩
  rcases he with he|he <;> subst e <;> simp [fine,D] at * <;> omega

theorem fine_zero {h e w : Int} (hv : Valid h e w) : (fine h e w).zero := by
  obtain ⟨hx,hy,hz⟩ := fine_double hv
  unfold Triple.zero
  omega

theorem fine_bound {h e w : Int} (hv : Valid h e w) :
    InI (2*h) (fine h e w).x ∧ InI (2*h) (fine h e w).y ∧ InI (2*h) (fine h e w).z := by
  obtain ⟨hx,hy,hz⟩ := fine_double hv
  rcases hv with ⟨he,hl,hh,hp⟩
  rcases he with he|he <;> subst e <;> simp [D,InI] at * <;> omega

theorem fine_x_inj {h e w f v : Int} (hv : Valid h e w) (hf : Valid h f v)
    (heq : (fine h e w).x=(fine h f v).x) : e=f ∧ w=v := by
  have hx := (fine_double hv).1
  have hy := (fine_double hf).1
  rcases hv with ⟨he,hl,hh,hp⟩
  rcases hf with ⟨hf,fl,fh,fp⟩
  rcases he with he|he <;> rcases hf with hf|hf <;> subst e <;> subst f <;> simp [D] at * <;> omega

theorem fine_y_inj {h e w f v : Int} (hv : Valid h e w) (hf : Valid h f v)
    (heq : (fine h e w).y=(fine h f v).y) : e=f ∧ w=v := by
  have hx := (fine_double hv).2.1
  have hy := (fine_double hf).2.1
  rcases hv with ⟨he,hl,hh,hp⟩
  rcases hf with ⟨hf,fl,fh,fp⟩
  rcases he with he|he <;> rcases hf with hf|hf <;> subst e <;> subst f <;> simp [D] at * <;> omega

theorem fine_z_inj {h e w f v : Int} (hv : Valid h e w) (hf : Valid h f v)
    (heq : (fine h e w).z=(fine h f v).z) : e=f ∧ w=v := by
  have hx := (fine_double hv).2.2
  have hy := (fine_double hf).2.2
  rcases hv with ⟨he,hl,hh,hp⟩
  rcases hf with ⟨hf,fl,fh,fp⟩
  omega

theorem fine_x_surj {h x : Int} (hx : InI (2*h) x) :
    ∃ e w, Valid h e w ∧ (fine h e w).x=x := by
  by_cases hn : x≤0
  · refine ⟨0,2*x+2*h,?_,?_⟩ <;> simp [Valid,fine,D,InI] at * <;> omega
  · refine ⟨1,2*x-2*h-1,?_,?_⟩ <;> simp [Valid,fine,D,InI] at * <;> omega

theorem fine_y_surj {h x : Int} (hx : InI (2*h) x) :
    ∃ e w, Valid h e w ∧ (fine h e w).y=x := by
  by_cases hn : 0≤x
  · refine ⟨0,2*x-2*h,?_,?_⟩ <;> simp [Valid,fine,D,InI] at * <;> omega
  · refine ⟨1,2*x+2*h+1,?_,?_⟩ <;> simp [Valid,fine,D,InI] at * <;> omega

theorem fine_z_surj {h x : Int} (hx : InI (2*h) x) :
    ∃ e w, Valid h e w ∧ (fine h e w).z=x := by
  refine ⟨(-x)%2,-x,?_,?_⟩ <;> simp [Valid,fine,D,InI] at * <;> omega

/-- Six coarse rows and the seventh untouched row. -/
def coarse (j : Fin 7) : Triple :=
  if j=0 then ⟨-2,1,1⟩ else if j=1 then ⟨-1,2,-1⟩ else if j=2 then ⟨0,3,-3⟩
  else if j=3 then ⟨1,-3,2⟩ else if j=4 then ⟨2,-2,0⟩ else if j=5 then ⟨3,-1,-2⟩ else ⟨-3,0,3⟩

def rot (j : Fin 7) (v : Triple) : Triple :=
  if j=0 ∨ j=1 then ⟨v.z,v.y,v.x⟩
  else if j=3 then ⟨v.y,v.z,v.x⟩
  else if j=5 then ⟨v.x,v.z,v.y⟩ else v

def emb (j : Fin 6) : Fin 7 := ⟨j.val, by omega⟩

theorem cases6 (j : Fin 6) : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega

theorem cases7 (j : Fin 7) : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 := by omega

def ax (j : Fin 3) (v : Triple) : Int := if j=0 then v.x else if j=1 then v.y else v.z

theorem cases3 (j : Fin 3) : j=0 ∨ j=1 ∨ j=2 := by omega

theorem coarse_zero (j : Fin 7) : (coarse j).zero := by
  rcases cases7 j with h|h|h|h|h|h|h <;> subst j <;> simp [coarse,Triple.zero]

theorem coarse_bound (j : Fin 7) (a : Fin 3) : InI 3 (ax a (coarse j)) := by
  rcases cases7 j with h|h|h|h|h|h|h <;> subst j <;> rcases cases3 a with h|h|h <;> subst a <;> simp [InI,ax,coarse] <;> omega

theorem coarse_ax_inj (a : Fin 3) (j k : Fin 7) (he : ax a (coarse j)=ax a (coarse k)) : j=k := by
  rcases cases3 a with h|h|h <;> subst a <;> rcases cases7 j with h|h|h|h|h|h|h <;> subst j <;>
    rcases cases7 k with h|h|h|h|h|h|h <;> subst k <;> simp [ax,coarse] at *

theorem coarse_ax_surj (a : Fin 3) (v : Int) (hv : InI 3 v) : ∃ j, ax a (coarse j)=v := by
  have hc : v = -3 ∨ v = -2 ∨ v = -1 ∨ v=0 ∨ v=1 ∨ v=2 ∨ v=3 := by unfold InI at hv; omega
  rcases cases3 a with h|h|h <;> subst a <;> rcases hc with h|h|h|h|h|h|h <;> subst v <;>
    first | exact ⟨0,by decide⟩ | exact ⟨1,by decide⟩ | exact ⟨2,by decide⟩ | exact ⟨3,by decide⟩ | exact ⟨4,by decide⟩ | exact ⟨5,by decide⟩ | exact ⟨6,by decide⟩

theorem rot_zero (j : Fin 7) (v : Triple) (hv : v.zero) : (rot j v).zero := by
  rcases cases7 j with h|h|h|h|h|h|h <;> subst j <;> simp [rot,Triple.zero] at * <;> omega

theorem rot_ax_bound (j : Fin 7) (a : Fin 3) {h e w : Int} (hv : Valid h e w) : InI (2*h) (ax a (rot j (fine h e w))) := by
  obtain ⟨hx,hy,hz⟩ := fine_bound hv
  rcases cases7 j with h|h|h|h|h|h|h <;> subst j <;> rcases cases3 a with h|h|h <;> subst a <;> simp [rot,ax] <;> assumption

theorem rot_ax_inj (j : Fin 7) (a : Fin 3) {h e w f v : Int} (hv : Valid h e w) (hf : Valid h f v)
    (he : ax a (rot j (fine h e w)) = ax a (rot j (fine h f v))) : e=f ∧ w=v := by
  rcases cases7 j with h|h|h|h|h|h|h <;> subst j <;> rcases cases3 a with h|h|h <;> subst a <;>
    simp [rot,ax] at he <;> first | exact fine_x_inj hv hf he | exact fine_y_inj hv hf he | exact fine_z_inj hv hf he

theorem rot_ax_surj (j : Fin 7) (a : Fin 3) {h v : Int} (hv : InI (2*h) v) :
    ∃ e w, Valid h e w ∧ ax a (rot j (fine h e w))=v := by
  rcases cases7 j with h|h|h|h|h|h|h <;> subst j <;> rcases cases3 a with h|h|h <;> subst a <;>
    simp [rot,ax] <;> first | exact fine_x_surj hv | exact fine_y_surj hv | exact fine_z_surj hv

def base (h : Int) (j : Fin 7) (e w : Int) : Triple :=
  let c:=coarse j; let f:=rot j (fine h e w); let B:=4*h+1
  ⟨B*c.x+f.x,B*c.y+f.y,B*c.z+f.z⟩

theorem base_ax (h : Int) (j : Fin 7) (e w : Int) (a : Fin 3) :
    ax a (base h j e w)=(4*h+1)*ax a (coarse j)+ax a (rot j (fine h e w)) := by
  rcases cases3 a with h|h|h <;> subst a <;> rfl

theorem base_zero (h : Int) (j : Fin 7) {e w : Int} (hv : Valid h e w) : (base h j e w).zero := by
  have hc := coarse_zero j
  have hf := rot_zero j (fine h e w) (fine_zero hv)
  unfold Triple.zero at *
  simp [base]
  calc
    (4*h+1)*(coarse j).x+(rot j (fine h e w)).x + ((4*h+1)*(coarse j).y+(rot j (fine h e w)).y) + ((4*h+1)*(coarse j).z+(rot j (fine h e w)).z)
        = (4*h+1)*((coarse j).x+(coarse j).y+(coarse j).z) + ((rot j (fine h e w)).x+(rot j (fine h e w)).y+(rot j (fine h e w)).z) := by simp [Int.mul_add,Int.add_assoc,Int.add_comm,Int.add_left_comm]
    _ = 0 := by simp [hc,hf]

/-- Balanced radix digits; the intervals of width 4h+1 are disjoint. -/
theorem digit_bound {h c f : Int} (hh : 0≤h) (hc : InI 3 c) (hf : InI (2*h) f) : InI (14*h+3) ((4*h+1)*c+f) := by
  have hc0 : c = -3 ∨ c = -2 ∨ c = -1 ∨ c=0 ∨ c=1 ∨ c=2 ∨ c=3 := by unfold InI at hc; omega
  rcases hc0 with h|h|h|h|h|h|h <;> subst c <;> unfold InI at * <;> omega

theorem digit_inj {h c d f g : Int} (hh : 0≤h) (hc : InI 3 c) (hd : InI 3 d) (hf : InI (2*h) f) (hg : InI (2*h) g)
    (he : (4*h+1)*c+f=(4*h+1)*d+g) : c=d ∧ f=g := by
  have hc0 : c = -3 ∨ c = -2 ∨ c = -1 ∨ c=0 ∨ c=1 ∨ c=2 ∨ c=3 := by unfold InI at hc; omega
  have hd0 : d = -3 ∨ d = -2 ∨ d = -1 ∨ d=0 ∨ d=1 ∨ d=2 ∨ d=3 := by unfold InI at hd; omega
  rcases hc0 with h|h|h|h|h|h|h <;> subst c <;> rcases hd0 with h|h|h|h|h|h|h <;> subst d <;> unfold InI at * <;> omega

theorem digit_surj {h v : Int} (hh : 0≤h) (hv : InI (14*h+3) v) : ∃ c f, InI 3 c ∧ InI (2*h) f ∧ (4*h+1)*c+f=v := by
  unfold InI at *
  by_cases h1 : v≤-10*h-3
  · exact ⟨-3,v+12*h+3,by omega,by omega,by omega⟩
  by_cases h2 : v≤-6*h-2
  · exact ⟨-2,v+8*h+2,by omega,by omega,by omega⟩
  by_cases h3 : v≤-2*h-1
  · exact ⟨-1,v+4*h+1,by omega,by omega,by omega⟩
  by_cases h4 : v≤2*h
  · exact ⟨0,v,by omega,by omega,by omega⟩
  by_cases h5 : v≤6*h+1
  · exact ⟨1,v-4*h-1,by omega,by omega,by omega⟩
  by_cases h6 : v≤10*h+2
  · exact ⟨2,v-8*h-2,by omega,by omega,by omega⟩
  · exact ⟨3,v-12*h-3,by omega,by omega,by omega⟩

structure Row (h : Int) where
  j : Fin 7
  e : Int
  w : Int
  valid : Valid h e w

def rowTriple {h : Int} (r : Row h) : Triple := base h r.j r.e r.w

theorem row_bound {h : Int} (hh : 0≤h) (r : Row h) (a : Fin 3) : InI (14*h+3) (ax a (rowTriple r)) := by
  unfold rowTriple
  rw [base_ax]
  exact digit_bound hh (coarse_bound r.j a) (rot_ax_bound r.j a r.valid)

theorem row_inj {h : Int} (hh : 0≤h) (a : Fin 3) (r s : Row h) (he : ax a (rowTriple r)=ax a (rowTriple s)) : r=s := by
  unfold rowTriple at he
  rw [base_ax,base_ax] at he
  have hd := digit_inj hh (coarse_bound r.j a) (coarse_bound s.j a) (rot_ax_bound r.j a r.valid) (rot_ax_bound s.j a s.valid) he
  have hj := coarse_ax_inj a r.j s.j hd.1
  cases r with | mk rj re rw rv =>
  cases s with | mk sj se sw sv =>
  simp only at hj hd
  subst sj
  obtain ⟨hee,hww⟩ := rot_ax_inj rj a rv sv hd.2
  subst se; subst sw; rfl

theorem row_surj {h : Int} (hh : 0≤h) (a : Fin 3) (v : Int) (hv : InI (14*h+3) v) : ∃ r : Row h, ax a (rowTriple r)=v := by
  obtain ⟨c,f,hc,hf,he⟩ := digit_surj hh hv
  obtain ⟨j,hj⟩ := coarse_ax_surj a c hc
  obtain ⟨e,w,hw,hfw⟩ := rot_ax_surj j a hf
  exact ⟨⟨j,e,w,hw⟩,by simp [rowTriple,base_ax,hj,hfw,he]⟩


/-- Four groups: parity of the first four relevant branches, and choice of the half interval. -/
abbrev Group := Bool × Bool

def bit (b : Bool) : Int := if b then 1 else 0

def U (h : Int) (g : Group) (i : Int) : Int :=
  if g.2 then 2*i+2-bit g.1 else -2*h+2*i+bit g.1

def V (h : Int) (g : Group) (i : Int) : Int := -D h (bit g.2)-2*U h g i

def isV (j : Fin 6) : Bool := j=3 ∨ j=5

def branch (g : Group) (j : Fin 6) : Int := if isV j then bit g.2 else bit g.1

def param (h : Int) (g : Group) (j : Fin 6) (i : Int) : Int := if isV j then V h g i else U h g i

theorem U_valid {h i : Int} (g : Group) (hl : 0≤i) (hr : i<h) : Valid h (bit g.1) (U h g i) := by
  obtain ⟨a,z⟩ := g
  cases a <;> cases z <;> simp [Valid,U,bit] <;> omega

theorem V_valid {h i : Int} (g : Group) (hl : 0≤i) (hr : i<h) : Valid h (bit g.2) (V h g i) := by
  obtain ⟨a,z⟩ := g
  cases a <;> cases z <;> simp [Valid,V,U,bit,D] <;> omega

theorem param_valid {h i : Int} (g : Group) (j : Fin 6) (hl : 0≤i) (hr : i<h) : Valid h (branch g j) (param h g j i) := by
  by_cases hv : isV j = true
  · simpa [branch,param,hv] using V_valid g hl hr
  · simpa [branch,param,hv] using U_valid g hl hr

theorem U_inj {h i k : Int} (g q : Group) (hi : 0≤i ∧ i<h) (hk : 0≤k ∧ k<h)
    (he : bit g.1=bit q.1) (hp : U h g i=U h q k) : g=q ∧ i=k := by
  obtain ⟨a,z⟩ := g; obtain ⟨b,w⟩ := q
  cases a <;> cases z <;> cases b <;> cases w <;> simp [bit,U] at * <;> omega

theorem V_inj {h i k : Int} (g q : Group) (hi : 0≤i ∧ i<h) (hk : 0≤k ∧ k<h)
    (he : bit g.2=bit q.2) (hp : V h g i=V h q k) : g=q ∧ i=k := by
  obtain ⟨a,z⟩ := g; obtain ⟨b,w⟩ := q
  cases a <;> cases z <;> cases b <;> cases w <;> simp [bit,V,U,D] at * <;> omega

theorem param_inj {h i k : Int} (g q : Group) (j : Fin 6) (hi : 0≤i ∧ i<h) (hk : 0≤k ∧ k<h)
    (he : branch g j=branch q j) (hp : param h g j i=param h q j k) : g=q ∧ i=k := by
  by_cases hv : isV j=true
  · exact V_inj g q hi hk (by simpa [branch,hv] using he) (by simpa [param,hv] using hp)
  · exact U_inj g q hi hk (by simpa [branch,hv] using he) (by simpa [param,hv] using hp)

structure Trade (h : Int) where
  g : Group
  i : Int
  s : Int
  valid : 0≤s ∧ 0≤i-s ∧ i+2*s<h

def label {h : Int} (t : Trade h) (j : Fin 6) : Int :=
  if j=1 then t.i-t.s else if j=2 ∨ j=3 then t.i+t.s else if j=4 then t.i+2*t.s else t.i

theorem label_valid {h : Int} (t : Trade h) (j : Fin 6) : 0≤label t j ∧ label t j<h := by
  have ht := t.valid
  rcases cases6 j with he|he|he|he|he|he <;> subst j <;> simp [label] <;> omega

def rowOf {h : Int} (t : Trade h) (j : Fin 6) : Row h :=
  ⟨emb j,branch t.g j,param h t.g j (label t j),param_valid t.g j (label_valid t j).1 (label_valid t j).2⟩

def sy (j : Fin 6) : Fin 6 := if j=0 then 2 else if j=1 then 5 else if j=2 then 1 else if j=3 then 4 else if j=4 then 0 else 3

def sz (j : Fin 6) : Fin 6 := if j=0 then 1 else if j=1 then 3 else if j=2 then 5 else if j=3 then 0 else if j=4 then 2 else 4

def iy (j : Fin 6) : Fin 6 := if j=0 then 4 else if j=1 then 2 else if j=2 then 0 else if j=3 then 5 else if j=4 then 3 else 1

def iz (j : Fin 6) : Fin 6 := if j=0 then 3 else if j=1 then 0 else if j=2 then 4 else if j=3 then 1 else if j=4 then 5 else 2

theorem iy_sy (j : Fin 6) : iy (sy j)=j := by rcases cases6 j with e|e|e|e|e|e <;> subst j <;> decide
theorem sy_iy (j : Fin 6) : sy (iy j)=j := by rcases cases6 j with e|e|e|e|e|e <;> subst j <;> decide
theorem iz_sz (j : Fin 6) : iz (sz j)=j := by rcases cases6 j with e|e|e|e|e|e <;> subst j <;> decide
theorem sz_iz (j : Fin 6) : sz (iz j)=j := by rcases cases6 j with e|e|e|e|e|e <;> subst j <;> decide

@[simp] theorem emb0 : emb (0:Fin 6)=(0:Fin 7) := by decide
@[simp] theorem emb1 : emb (1:Fin 6)=(1:Fin 7) := by decide
@[simp] theorem emb2 : emb (2:Fin 6)=(2:Fin 7) := by decide
@[simp] theorem emb3 : emb (3:Fin 6)=(3:Fin 7) := by decide
@[simp] theorem emb4 : emb (4:Fin 6)=(4:Fin 7) := by decide
@[simp] theorem emb5 : emb (5:Fin 6)=(5:Fin 7) := by decide

-- Exact switched integer zero-sums, including the two mixed-branch groups.
set_option maxHeartbeats 0 in
theorem trade_zero {h : Int} (t : Trade h) (j : Fin 6) :
    ax 0 (rowTriple (rowOf t j)) + ax 1 (rowTriple (rowOf t (sy j))) + ax 2 (rowTriple (rowOf t (sz j))) = 0 := by
  obtain ⟨⟨a,z⟩,i,s,ht⟩ := t
  rcases cases6 j with he|he|he|he|he|he <;> subst j <;> cases a <;> cases z <;>
    simp [rowTriple,rowOf,base,coarse,rot,ax,sy,sz,label,branch,param,isV,U,V,bit,D,fine] <;> omega

theorem emb_inj {j k : Fin 6} (he : emb j=emb k) : j=k := by
  have h := congrArg Fin.val he
  exact Fin.eq_of_val_eq h

theorem rowOf_eq {h : Int} {t u : Trade h} {j k : Fin 6} (he : rowOf t j=rowOf u k) : j=k ∧ t.g=u.g ∧ label t j=label u k := by
  have hj : j=k := emb_inj (congrArg Row.j he)
  subst k
  have hb : branch t.g j=branch u.g j := congrArg Row.e he
  have hw : param h t.g j (label t j)=param h u.g j (label u j) := congrArg Row.w he
  exact ⟨rfl,param_inj t.g u.g j (label_valid t j) (label_valid u j) hb hw⟩

/-- Precisely the disjointness criterion imposed by the four auxiliary labels
    i, i-s, i+s, i+2s in each of the four groups. -/
def Good {h : Int} (S : Trade h → Prop) : Prop :=
  ∀ t u, S t → S u → t.g=u.g → (∃ j, label t j=label u j) → t=u

abbrev Chosen {h : Int} (S : Trade h → Prop) := {t : Trade h // S t} × Fin 6

def chosenRow {h : Int} {S : Trade h → Prop} (p : Chosen S) : Row h := rowOf p.1.val p.2

theorem chosen_inj {h : Int} {S : Trade h → Prop} (hg : Good S) (p q : Chosen S)
    (he : chosenRow p=chosenRow q) : p=q := by
  have hh := rowOf_eq he
  have ht := hg p.1.val q.1.val p.1.property q.1.property hh.2.1 ⟨p.2,by simpa [hh.1] using hh.2.2⟩
  exact Prod.ext (Subtype.ext ht) hh.1

/-- Arbitrary disjoint selections, not just matchings of a fixed cardinality. -/
noncomputable def spin {h : Int} {S : Trade h → Prop} (d : Fin 6 → Fin 6) (r : Row h) : Row h := by
  classical
  exact if hex : ∃ p : Chosen S, chosenRow p=r then chosenRow ((Classical.choose hex).1,d (Classical.choose hex).2) else r

theorem spin_at {h : Int} {S : Trade h → Prop} (hg : Good S) (d : Fin 6 → Fin 6) (p : Chosen S) :
    spin (S:=S) d (chosenRow p)=chosenRow (p.1,d p.2) := by
  classical
  have hex : ∃ q : Chosen S, chosenRow q=chosenRow p := ⟨p,rfl⟩
  have he : Classical.choose hex=p := chosen_inj hg _ _ (Classical.choose_spec hex)
  simp [spin,hex,he]

theorem spin_out {h : Int} {S : Trade h → Prop} (d : Fin 6 → Fin 6) (r : Row h)
    (hn : ¬∃ p : Chosen S, chosenRow p=r) : spin (S:=S) d r=r := by
  classical
  simp [spin,hn]

theorem spin_inverse {h : Int} {S : Trade h → Prop} (hg : Good S) (d e : Fin 6 → Fin 6)
    (he : ∀ j, e (d j)=j) (r : Row h) : spin (S:=S) e (spin (S:=S) d r)=r := by
  classical
  by_cases hx : ∃ p : Chosen S, chosenRow p=r
  · obtain ⟨p,rfl⟩ := hx
    rw [spin_at hg,spin_at hg,he]
  · rw [spin_out d r hx,spin_out e r hx]

theorem spin_inj {h : Int} {S : Trade h → Prop} (hg : Good S) (d e : Fin 6 → Fin 6)
    (he : ∀ j, e (d j)=j) (r s : Row h) (hs : spin (S:=S) d r=spin (S:=S) d s) : r=s := by
  have hh := congrArg (spin (S:=S) e) hs
  simpa only [spin_inverse hg d e he] using hh

def oldCoord {h : Int} (a : Fin 3) (r : Row h) : Int := ax a (rowTriple r)

noncomputable def newY {h : Int} {S : Trade h → Prop} (r : Row h) : Int := oldCoord 1 (spin (S:=S) sy r)
noncomputable def newZ {h : Int} {S : Trade h → Prop} (r : Row h) : Int := oldCoord 2 (spin (S:=S) sz r)

theorem new_zero {h : Int} {S : Trade h → Prop} (hg : Good S) (r : Row h) : oldCoord 0 r+newY (S:=S) r+newZ (S:=S) r=0 := by
  classical
  by_cases hx : ∃ p : Chosen S, chosenRow p=r
  · obtain ⟨p,rfl⟩ := hx
    rw [newY,newZ,spin_at hg,spin_at hg]
    exact trade_zero p.1.val p.2
  · rw [newY,newZ,spin_out sy r hx,spin_out sz r hx]
    exact base_zero h r.j r.valid

/-- Select the unique original row with a given x coordinate. The proof never uses modular sums. -/
noncomputable def atX {h : Int} (hh : 0≤h) (x : Int) : Row h := by
  classical
  exact if hx : InI (14*h+3) x then Classical.choose (row_surj hh 0 x hx) else ⟨0,0,0,by unfold Valid; omega⟩

theorem atX_spec {h x : Int} (hh : 0≤h) (hx : InI (14*h+3) x) : oldCoord 0 (atX hh x)=x := by
  classical
  simp [atX,hx,oldCoord,Classical.choose_spec (row_surj hh 0 x hx)]

theorem atX_row {h : Int} (hh : 0≤h) (r : Row h) : atX hh (oldCoord 0 r)=r := by
  exact row_inj hh 0 _ _ (atX_spec hh (row_bound hh r 0))

noncomputable def encode {h : Int} (hh : 0≤h) (S : Trade h → Prop) (x : Int) : Int := newY (S:=S) (atX hh x)

theorem encode_additive {h : Int} (hh : 0≤h) {S : Trade h → Prop} (hg : Good S) : Additive (14*h+3) (encode hh S) := by
  have hz : ∀ x, InI (14*h+3) x → x+encode hh S x= -newZ (S:=S) (atX hh x) := by
    intro x hx
    have he := new_zero hg (atX hh x)
    rw [atX_spec hh hx] at he
    unfold encode
    omega
  refine ⟨⟨?_,?_,?_⟩,⟨?_,?_,?_⟩⟩
  · intro x hx
    exact row_bound hh _ 1
  · intro x y hx hy he
    have hs := row_inj hh 1 _ _ he
    have hr := spin_inj hg sy iy iy_sy _ _ hs
    rw [← atX_spec hh hx,← atX_spec hh hy,hr]
  · intro y hy
    obtain ⟨r,hr⟩ := row_surj hh 1 y hy
    let r' := spin (S:=S) iy r
    refine ⟨oldCoord 0 r',row_bound hh r' 0,?_⟩
    rw [encode,atX_row]
    unfold newY r'
    rw [spin_inverse hg iy sy sy_iy]
    exact hr
  · intro x hx
    change InI (14*h+3) (x+encode hh S x)
    rw [hz x hx]
    have hb := row_bound hh (spin (S:=S) sz (atX hh x)) 2
    unfold newZ oldCoord InI at *
    omega
  · intro x y hx hy he
    change x+encode hh S x=y+encode hh S y at he
    rw [hz x hx,hz y hy] at he
    have hs := row_inj hh 2 (spin (S:=S) sz (atX hh x)) (spin (S:=S) sz (atX hh y)) (by unfold newZ oldCoord at he; omega)
    have hr := spin_inj hg sz iz iz_sz _ _ hs
    rw [← atX_spec hh hx,← atX_spec hh hy,hr]
  · intro y hy
    have hny : InI (14*h+3) (-y) := by unfold InI at *; omega
    obtain ⟨r,hr⟩ := row_surj hh 2 (-y) hny
    let r' := spin (S:=S) iz r
    refine ⟨oldCoord 0 r',row_bound hh r' 0,?_⟩
    change oldCoord 0 r' + encode hh S (oldCoord 0 r')=y
    rw [hz (oldCoord 0 r') (row_bound hh r' 0),atX_row]
    unfold newZ r' oldCoord
    rw [spin_inverse hg iz sz sz_iz,hr]
    omega

theorem trade_ext {h : Int} {t u : Trade h} (hg : t.g=u.g) (hi : t.i=u.i) (hs : t.s=u.s) : t=u := by
  cases t; cases u; simp_all

/-- Every selected trade is recoverable: its anchor row (slot 0) identifies group and i,
    and its new y (slot 2) identifies i+s. -/
theorem recover {h : Int} (hh : 0≤h) {S Q : Trade h → Prop} (hs : Good S) (hq : Good Q)
    (he : ∀ x, InI (14*h+3) x → encode hh S x=encode hh Q x) (t : Trade h) (ht : S t) : Q t := by
  classical
  let r := rowOf t 0
  let p : Chosen S := (⟨t,ht⟩,0)
  have hp : chosenRow p=r := rfl
  have heq := he (oldCoord 0 r) (row_bound hh r 0)
  simp only [encode,atX_row,newY] at heq
  rw [← hp,spin_at hs,hp] at heq
  have hrow : rowOf t 2 = spin (S:=Q) sy r := row_inj hh 1 _ _ heq
  by_cases hx : ∃ q : Chosen Q, chosenRow q=r
  · obtain ⟨⟨u,j⟩,hu⟩ := hx
    have ha := rowOf_eq (show rowOf u.val j=rowOf t 0 from hu)
    have hj : j=0 := ha.1
    subst j
    have hg : u.val.g=t.g := ha.2.1
    have hi : u.val.i=t.i := by simpa [label] using ha.2.2
    rw [← hu,spin_at hq] at hrow
    have hb := rowOf_eq hrow
    have hsum : t.i+t.s=u.val.i+u.val.s := by simpa [sy,label] using hb.2.2
    have hd : t.s=u.val.s := by omega
    have htu : t=u.val := trade_ext hg.symm hi.symm hd
    rw [htu]
    exact u.property
  · rw [spin_out sy r hx] at hrow
    have hbad := (rowOf_eq (show rowOf t 2=rowOf t 0 from hrow)).1
    have hn : (2:Fin 6) ≠ 0 := by decide
    exact False.elim (hn hbad)

theorem encode_injective {h : Int} (hh : 0≤h) {S Q : Trade h → Prop} (hs : Good S) (hq : Good Q)
    (he : ∀ x, InI (14*h+3) x → encode hh S x=encode hh Q x) : ∀ t, S t ↔ Q t := by
  intro t
  exact ⟨recover hh hs hq he t,recover hh hq hs (fun x hx => (he x hx).symm) t⟩

/-- The extra coarse block is disjoint from every switched row. -/
theorem emb_ne_six (j : Fin 6) : emb j ≠ 6 := by
  intro he
  have hv := congrArg Fin.val he
  simp [emb] at hv
  omega

theorem chosen_ne_six {h : Int} {S : Trade h → Prop} (p : Chosen S) : (chosenRow p).j ≠ 6 := by
  exact emb_ne_six p.2

theorem spin_six {h : Int} {S : Trade h → Prop} (d : Fin 6 → Fin 6) (r : Row h) :
    (spin (S:=S) d r).j=6 ↔ r.j=6 := by
  classical
  unfold spin
  split
  · rename_i hex
    obtain ⟨p,hp⟩ := hex
    constructor
    · intro he
      exact False.elim (chosen_ne_six _ he)
    · intro he
      rw [←hp] at he
      exact False.elim (chosen_ne_six p he)
  · rfl

def block (h : Int) (a : Fin 3) (x : Int) : Prop := InI (2*h) (x-(4*h+1)*ax a (coarse 6))

theorem block_iff {h : Int} (hh : 0≤h) (a : Fin 3) (r : Row h) : block h a (oldCoord a r) ↔ r.j=6 := by
  unfold block oldCoord rowTriple
  rw [base_ax]
  constructor
  · intro hb
    have he : (4*h+1)*ax a (coarse r.j)+ax a (rot r.j (fine h r.e r.w))=(4*h+1)*ax a (coarse 6)+((4*h+1)*ax a (coarse r.j)+ax a (rot r.j (fine h r.e r.w))-(4*h+1)*ax a (coarse 6)) := by omega
    have hd := digit_inj hh (coarse_bound r.j a) (coarse_bound 6 a) (rot_ax_bound r.j a r.valid) hb he
    exact coarse_ax_inj a r.j 6 hd.1
  · intro hj
    rw [hj]
    have hf := rot_ax_bound 6 a r.valid
    unfold InI at *
    omega

theorem block_y {h : Int} (hh : 0≤h) {S : Trade h → Prop} (x : Int) (hx : InI (14*h+3) x) :
    InI (2*h) (encode hh S x) ↔ InI (2*h) (x+3*(4*h+1)) := by
  have hy := block_iff hh 1 (spin (S:=S) sy (atX hh x))
  have hs := spin_six (S:=S) sy (atX hh x)
  have hx' := block_iff hh 0 (atX hh x)
  rw [atX_spec hh hx] at hx'
  simp [block,coarse,ax,encode,newY] at hy hx' ⊢
  have hrew : x-(4*h+1)*(-3)=x+3*(4*h+1) := by omega
  rw [hrew] at hx'
  exact hy.trans (hs.trans hx'.symm)

theorem block_sum {h : Int} (hh : 0≤h) {S : Trade h → Prop} (hg : Good S) (x : Int) (hx : InI (14*h+3) x) :
    InI (2*h) (x+encode hh S x+3*(4*h+1)) ↔ InI (2*h) (x+3*(4*h+1)) := by
  have hy := block_iff hh 2 (spin (S:=S) sz (atX hh x))
  have hs := spin_six (S:=S) sz (atX hh x)
  have hx' := block_iff hh 0 (atX hh x)
  rw [atX_spec hh hx] at hx'
  have he := new_zero hg (atX hh x)
  rw [atX_spec hh hx] at he
  simp only [newY,newZ] at he
  have he' : x+encode hh S x= -oldCoord 2 (spin (S:=S) sz (atX hh x)) := by unfold encode newY; omega
  rw [he']
  have hd : InI (2*h) (-oldCoord 2 (spin (S:=S) sz (atX hh x))+3*(4*h+1)) ↔ block h 2 (oldCoord 2 (spin (S:=S) sz (atX hh x))) := by
    simp [block,coarse,ax,InI]; omega
  have hx'' : block h 0 x ↔ InI (2*h) (x+3*(4*h+1)) := by
    simp [block,coarse,ax,InI]; omega
  exact hd.trans (hy.trans (hs.trans (hx'.symm.trans hx'')))

/-- Replace a bijection on an isolated pair of domain and range blocks. -/
theorem replace_bij {T : Int} (A C : Int → Prop) [DecidablePred A] (f g : Int → Int)
    (hf : BijOnI T f) (hfc : ∀ x, InI T x → (C (f x) ↔ A x))
    (hgb : ∀ x, InI T x → A x → InI T (g x) ∧ C (g x))
    (hgi : ∀ x y, InI T x → InI T y → A x → A y → g x=g y → x=y)
    (hgs : ∀ y, InI T y → C y → ∃ x, InI T x ∧ A x ∧ g x=y) :
    BijOnI T (fun x => if A x then g x else f x) := by
  refine ⟨?_,?_,?_⟩
  · intro x hx
    by_cases ha : A x
    · simpa [ha] using (hgb x hx ha).1
    · simpa [ha] using hf.1 x hx
  · intro x y hx hy he
    by_cases ha : A x <;> by_cases hb : A y <;> simp [ha,hb] at he
    · exact hgi x y hx hy ha hb he
    · have hcy := (hfc y hy).1 (he ▸ (hgb x hx ha).2)
      contradiction
    · have hcx := (hfc x hx).1 (he.symm ▸ (hgb y hy hb).2)
      contradiction
    · exact hf.2.1 x y hx hy he
  · intro y hy
    by_cases hc : C y
    · obtain ⟨x,hx,ha,he⟩ := hgs y hy hc
      exact ⟨x,hx,by simp [ha,he]⟩
    · obtain ⟨x,hx,he⟩ := hf.2.2 y hy
      have ha : ¬A x := by intro ha; apply hc; rw [←he]; exact (hfc x hx).2 ha
      exact ⟨x,hx,by simp [ha,he]⟩

def A (h x : Int) : Prop := InI (2*h) (x+3*(4*h+1))

instance (h : Int) : DecidablePred (A h) := by
  intro x
  unfold A InI
  infer_instance

theorem A_bound {h x : Int} (hh : 0≤h) (hx : A h x) : InI (14*h+3) x := by unfold A InI at *; omega

noncomputable def extend {h : Int} (hh : 0≤h) (S : Trade h → Prop) (p : Int → Int) (x : Int) : Int :=
  if A h x then p (x+3*(4*h+1)) else encode hh S x

theorem extend_additive {h : Int} (hh : 0≤h) {S : Trade h → Prop} (hg : Good S) {p : Int → Int} (hp : Additive (2*h) p) :
    Additive (14*h+3) (extend hh S p) := by
  have he := encode_additive hh hg
  constructor
  · unfold extend
    apply replace_bij (A h) (InI (2*h)) (encode hh S) (fun x => p (x+3*(4*h+1))) he.1
    · intro x hx; exact block_y hh x hx
    · intro x hx ha
      have hb := hp.1.1 _ ha
      exact ⟨by unfold InI at *; omega,hb⟩
    · intro x y hx hy ha hb hxy
      have h := hp.1.2.1 _ _ ha hb hxy
      omega
    · intro y hy hc
      obtain ⟨u,hu,heu⟩ := hp.1.2.2 y hc
      have ha : A h (u-3*(4*h+1)) := by unfold A InI at *; omega
      refine ⟨u-3*(4*h+1),A_bound hh ha,ha,?_⟩
      simpa using heu
  · have hh' : (fun x => x+extend hh S p x) = (fun x => if A h x then x+p (x+3*(4*h+1)) else x+encode hh S x) := by
      funext x; unfold extend; split <;> rfl
    rw [hh']
    apply replace_bij (A h) (A h) (fun x => x+encode hh S x) (fun x => x+p (x+3*(4*h+1))) he.2
    · intro x hx; exact block_sum hh hg x hx
    · intro x hx ha
      have hb := hp.2.1 _ ha
      simp only at hb
      have hb' : A h (x+p (x+3*(4*h+1))) := by unfold A InI at *; omega
      exact ⟨A_bound hh hb',hb'⟩
    · intro x y hx hy ha hb hxy
      have hxy' : x+3*(4*h+1)+p (x+3*(4*h+1))=y+3*(4*h+1)+p (y+3*(4*h+1)) := by omega
      have h := hp.2.2.1 _ _ ha hb hxy'
      omega
    · intro y hy hc
      obtain ⟨u,hu,heu⟩ := hp.2.2.2 (y+3*(4*h+1)) hc
      have ha : A h (u-3*(4*h+1)) := by unfold A InI at *; omega
      refine ⟨u-3*(4*h+1),A_bound hh ha,ha,?_⟩
      simp at heu
      simpa using (show u-3*(4*h+1)+p u=y by omega)

/-- Independent variation of the untouched block, in addition to the selected trades. -/
theorem extend_injective {h : Int} (hh : 0≤h) {S Q : Trade h → Prop} (hs : Good S) (hq : Good Q) (p q : Int → Int)
    (he : ∀ x, InI (14*h+3) x → extend hh S p x=extend hh Q q x) :
    (∀ t, S t ↔ Q t) ∧ (∀ x, InI (2*h) x → p x=q x) := by
  have hpq : ∀ x, InI (2*h) x → p x=q x := by
    intro x hx
    have ha : A h (x-3*(4*h+1)) := by unfold A InI at *; omega
    have he' := he _ (A_bound hh ha)
    simpa [extend,ha] using he'
  refine ⟨?_,hpq⟩
  apply encode_injective hh hs hq
  intro x hx
  by_cases ha : A h x
  · have hj : (atX hh x).j=6 := by
      apply (block_iff hh 0 (atX hh x)).1
      rw [atX_spec hh hx]
      simp [block,coarse,ax,A,InI] at ha ⊢
      omega
    have hnS : ¬ ∃ p : Chosen S, chosenRow p=atX hh x := by
      rintro ⟨p,hp⟩; apply chosen_ne_six p; rw [hp,hj]
    have hnQ : ¬ ∃ p : Chosen Q, chosenRow p=atX hh x := by
      rintro ⟨p,hp⟩; apply chosen_ne_six p; rw [hp,hj]
    simp [encode,newY,spin_out sy _ hnS,spin_out sy _ hnQ]
  · simpa [extend,ha] using he x hx

#print axioms fine_double
#print axioms row_bound
#print axioms row_inj
#print axioms row_surj
#print axioms trade_zero
#print axioms param_inj
#print axioms encode_additive
#print axioms encode_injective
#print axioms extend_additive
#print axioms extend_injective
end MixedBranch51
