import SpectrumEven45
open Lean.Grind DimensionSpectrum45 SpectrumFourier45 SpectrumSignature45 SpectrumCoordinates45 SpectrumEven45
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option maxHeartbeats 1000000
namespace SpectrumEvenCritical45
variable {F I : Type} [Field F] [DecidableEq F] [DecidableEq I]

def prod (l : List I) (t C : I → F) (a : F) := (A l t C a).mul

theorem prod_x (l : List I) (t C : I → F) (a : F) (x y : AVec I F) :
    (prod l t C a x y).x=0 := rfl

theorem prod_u (l : List I) (t C : I → F) (a : F) (x y : AVec I F) (j : I) :
    (prod l t C a x y).u j = a*(t j*x.x)*(t j*y.x)+(t j*x.x)*y.u j+x.u j*y.u j := by
  dsimp [prod,A,coordOps,aMul,dMul]; grind

theorem prod_z (l : List I) (t C : I → F) (a : F) (x y : AVec I F) :
    (prod l t C a x y).z=total l (fun j=>C j*x.u j*(t j*y.x)) := by
  dsimp [prod,A,coordOps,aMul,dMul]
  apply total_congr; intro j hj; grind

def posPower {V : Type} (O : Ops F V) (x : V) : Nat → V
  | 0 => x
  | n+1 => O.mul (posPower O x n) x

def termPower (x : Term F) : Nat → Term F
  | 0 => x
  | n+1 => .mul (termPower x n) x

theorem eval_termPower {V : Type} (O : Ops F V) (v : Nat → V) (x : Term F) (n : Nat) :
    eval O v (termPower x n)=posPower O (eval O v x) n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [termPower,eval,posPower,ih]

theorem head_zero_power (l : List I) (t C : I → F) (a : F) (x : AVec I F) (hx : x.x=0) (n : Nat) :
    (posPower (A l t C a) x n).x=0 ∧
    (∀ j, (posPower (A l t C a) x n).u j=(x.u j)^(n+1)) ∧
    (n>0 → (posPower (A l t C a) x n).z=0) := by
  induction n with
  | zero => refine ⟨hx,?_,by omega⟩; intro j; rw [posPower,Semiring.pow_one]
  | succ n ih =>
    simp only [posPower]
    refine ⟨rfl,?_,?_⟩
    · intro j
      change (prod l t C a (posPower (A l t C a) x n) x).u j = _
      rw [prod_u,ih.2.1 j,Semiring.pow_succ]
      grind [ih.1]
    · intro _
      change (prod l t C a (posPower (A l t C a) x n) x).z=0
      rw [prod_z,show (fun j=>C j*(posPower (A l t C a) x n).u j*(t j*x.x))=(fun _=>0) by funext j; grind,total_zero]

theorem units_pos (ls : List F) (hl : unitsList ls) : 0<ls.length := by
  have h := (hl.2 1).mpr (Ne.symm (Field.zero_ne_one (α:=F)))
  cases ls <;> simp_all

theorem power_q (ls : List F) (hl : unitsList ls) (x : F) : x^(ls.length+1)=x := by
  rw [Semiring.pow_succ]
  by_cases hx : x=0
  · grind
  · rw [units_power ls hl x hx]; grind

theorem pow_multiple (x : F) (n k : Nat) (h : x^n=1) : x^(n*k)=1 := by
  induction k with
  | zero => simp [Semiring.pow_zero]
  | succ k ih => rw [Nat.mul_succ,Semiring.pow_add,ih,h]; grind

theorem pow_residue (x : F) (n d : Nat) (h : x^n=1) : x^d=x^(d%n) := by
  have hd := Nat.mod_add_div d n
  calc
    x^d = x^(d%n+n*(d/n)) := congrArg (fun k : Nat=>x^k) hd.symm
    _ = x^(d%n) := by rw [Semiring.pow_add,pow_multiple x n (d/n) h]; grind

theorem moment_nonzero_all (ls : List F) (l : List I) (t C : I → F)
    (hl : unitsList ls) (ht : ∀ j, t j≠0) (hm : ∀ d<ls.length, moment l t C d≠0) :
    ∀ d, moment l t C d≠0 := by
  intro d
  have hn := units_pos ls hl
  have he : moment l t C d=moment l t C (d%ls.length) := by
    unfold moment
    apply total_congr
    intro j hj
    rw [pow_residue (t j) ls.length d (units_power ls hl _ (ht j))]
  rw [he]
  exact hm _ (Nat.mod_lt _ hn)

def H (n : Nat) (l : List I) (t C : I → F) (a : F) (x : AVec I F) :=
  posPower (A l t C a) (prod l t C a x x) (n-1)

def W (n : Nat) (l : List I) (t C : I → F) (a : F) (x : AVec I F) :=
  (A l t C a).add (prod l t C a x (H n l t C a x))
    ((A l t C a).smul (-1) (prod l t C a (H n l t C a x) x))

def Y (n : Nat) (l : List I) (t C : I → F) (a : F) (x : AVec I F) :=
  prod l t C a (prod l t C a (W n l t C a x) (W n l t C a x)) x

def witness (n : Nat) (l : List I) (t C : I → F) (a : F) (x : AVec I F) :=
  (A l t C a).add (Y n l t C a x) ((A l t C a).smul (-1) (posPower (A l t C a) (Y n l t C a x) n))

def hTerm (n : Nat) : Term F := termPower (.mul (.var 0) (.var 0)) (n-1)
def wTerm (n : Nat) : Term F := .add (.mul (.var 0) (hTerm n)) (.smul (-1) (.mul (hTerm n) (.var 0)))
def yTerm (n : Nat) : Term F := .mul (.mul (wTerm n) (wTerm n)) (.var 0)
def witnessTerm (n : Nat) : Term F := .add (yTerm n) (.smul (-1) (termPower (yTerm n) n))

theorem eval_witness (n : Nat) (l : List I) (t C : I → F) (a : F) (v : Nat → AVec I F) :
    eval (A l t C a) v (witnessTerm n)=witness n l t C a (v 0) := by
  simp [witnessTerm,yTerm,wTerm,hTerm,eval,eval_termPower,witness,Y,W,H,prod]

theorem posPower_mem {V : Type} {O : Ops F V} (S : Subalg O) (x : V) (hx : S.mem x) (n : Nat) :
    S.mem (posPower O x n) := by
  induction n with
  | zero => exact hx
  | succ n ih => exact S.mul_mem ih hx

theorem W_mem (n : Nat) (l : List I) (t C : I → F) (a : F) (S : Subalg (A l t C a)) (x : AVec I F)
    (hx : S.mem x) : S.mem (W n l t C a x) := by
  have hh : S.mem (H n l t C a x) := posPower_mem S _ (S.mul_mem hx hx) _
  exact S.add_mem (S.mul_mem hx hh) (S.smul_mem (-1) (S.mul_mem hh hx))

theorem W_formula (ls : List F) (l : List I) (t C : I → F) (a : F)
    (hl : unitsList ls) (ht : ∀ j, t j≠0) (ha : ∀ s : F, a+s+s*s≠0) (x : AVec I F) :
    (W ls.length l t C a x).x=0 ∧ ∀ j, (W ls.length l t C a x).u j=t j*x.x := by
  have hn := units_pos ls hl
  have hs := head_zero_power l t C a (prod l t C a x x) rfl (ls.length-1)
  have hHx : (H ls.length l t C a x).x=0 := hs.1
  have hHu : ∀ j, (H ls.length l t C a x).u j=(prod l t C a x x).u j ^ ls.length := by
    intro j
    have he := hs.2.1 j
    have hlen : ls.length-1+1=ls.length := by omega
    rw [hlen] at he
    exact he
  refine ⟨?_,?_⟩
  · dsimp [W,A,coordOps]; change (prod l t C a x _).x + -1*(prod l t C a _ x).x=0; rw [prod_x,prod_x]; grind
  · intro j
    change (prod l t C a x (H ls.length l t C a x)).u j + -1*(prod l t C a (H ls.length l t C a x) x).u j = t j*x.x
    rw [prod_u,prod_u]
    by_cases h0 : x.x=0
    · grind
    · have htx : t j*x.x≠0 := by grind [ht j]
      have hi := Field.mul_inv_cancel htx
      have hsq : (prod l t C a x x).u j≠0 := by
        intro h
        rw [prod_u] at h
        let s := x.u j*(t j*x.x)⁻¹
        have hs0 := ha s
        apply hs0
        dsimp [s] at *
        grind
      have he := units_power ls hl _ hsq
      have hH : (H ls.length l t C a x).u j=1 := (hHu j).trans he
      grind

theorem witness_formula (ls : List F) (l : List I) (t C : I → F) (a : F)
    (hl : unitsList ls) (ht : ∀ j, t j≠0) (ha : ∀ s : F, a+s+s*s≠0) (x : AVec I F) :
    witness ls.length l t C a x=(A l t C a).smul (x.x*x.x*x.x*moment l t C 3) center := by
  let n := ls.length
  let w := W n l t C a x
  let w2 := prod l t C a w w
  let y := Y n l t C a x
  have hw := W_formula ls l t C a hl ht ha x
  change w.x=0 ∧ ∀ j, w.u j=t j*x.x at hw
  have hw2 : ∀ j, w2.u j=(t j*x.x)*(t j*x.x) := by
    intro j; dsimp [w2]; rw [prod_u]; grind [hw.1,hw.2 j]
  have hyx : y.x=0 := rfl
  have hyz : y.z=x.x*x.x*x.x*moment l t C 3 := by
    change (prod l t C a w2 x).z=_
    rw [prod_z]
    unfold moment
    rw [←total_mul]
    apply total_congr
    intro j hj
    rw [hw2 j]
    grind
  have hp := head_zero_power l t C a y hyx n
  have hpz := hp.2.2 (units_pos ls hl)
  have hpu : ∀ j, (posPower (A l t C a) y n).u j=y.u j := by
    intro j; rw [hp.2.1 j]; exact power_q ls hl _
  apply avec_ext
  · change y.x + -1*(posPower (A l t C a) y n).x = _
    rw [hyx,hp.1]
    dsimp [A,coordOps,center]; grind
  · intro j
    change y.u j + -1*(posPower (A l t C a) y n).u j = _
    rw [hpu j]
    dsimp [A,coordOps,center]; grind
  · change y.z + -1*(posPower (A l t C a) y n).z = _
    rw [hpz,hyz]
    dsimp [A,coordOps,center]; grind

theorem witness_mem (ls : List F) (l : List I) (t C : I → F) (a : F) (S : Subalg (A l t C a))
    (x : AVec I F) (hx : S.mem x) : S.mem (witness ls.length l t C a x) := by
  have hw := W_mem ls.length l t C a S x hx
  have hy : S.mem (Y ls.length l t C a x) := S.mul_mem (S.mul_mem hw hw) hx
  exact S.add_mem hy (S.smul_mem (-1) (posPower_mem S _ hy _))

theorem even_nonzero_head_generates (ls : List F) (l : List I) (t C : I → F) (a : F)
    (hl : unitsList ls) (hn : l.Nodup) (hc : ∀ j, j∈l) (ht : ∀ j, t j≠0)
    (hinj : ∀ i j, t i=t j → i=j) (ha : ∀ s : F, a+s+s*s≠0)
    (hm3 : moment l t C 3≠0) (S : Subalg (A l t C a)) (x : AVec I F)
    (hx : S.mem x) (hx0 : x.x≠0) : ∀ y, S.mem y := by
  have hv := witness_mem ls l t C a S x hx
  rw [witness_formula ls l t C a hl ht ha] at hv
  have hz : S.mem center := scalar_cancel_mem _ (by grind) hv
  let w := W ls.length l t C a x
  have hw := W_mem ls.length l t C a S x hx
  change S.mem w at hw
  have hwf := W_formula ls l t C a hl ht ha x
  change w.x=0 ∧ ∀ j, w.u j=t j*x.x at hwf
  have hinj' : ∀ i j, t i*x.x=t j*x.x → i=j := by
    intro i j h
    apply hinj
    have hi := Field.mul_inv_cancel hx0
    grind
  have hdiag : ∀ y, y.x=0 → (prod l t C a w y).x=0 ∧ ∀ j, (prod l t C a w y).u j=(t j*x.x)*y.u j := by
    intro y hy
    refine ⟨rfl,?_⟩
    intro j; rw [prod_u]; grind [hwf.1,hwf.2 j]
  have hu : ∀ j, S.mem (branch j) := by
    intro j
    obtain ⟨v,hv,hv0,hvt,hkill⟩ := isolate_on_list (mul:=prod l t C a) l (fun j=>t j*x.x) hinj' S w
      (fun y hy=>S.mul_mem hw hy) hdiag j w hw hwf.1
    have hvn : v.u j≠0 := by rw [hvt,hwf.2 j]; grind [ht j]
    exact isolated_basis_mem j v hv hv0 hvn (fun i hi=>hkill i (hc i) hi) hz
  exact nonzero_head_span l hn hc hu hz x hx hx0

theorem even_every_ideal_center (ls : List F) (l : List I) (t C : I → F) (a : F)
    (hl : unitsList ls) (hn : l.Nodup) (hc : ∀ j, j∈l) (ht : ∀ j, t j≠0)
    (hC : ∀ j, C j≠0) (ha : ∀ s : F, a+s+s*s≠0) (hm3 : moment l t C 3≠0)
    (K : Ideal (A l t C a)) (x : AVec I F) (hx : K.mem x) (hne : x≠(A l t C a).zero) : K.mem center := by
  by_cases hx0 : x.x=0
  · by_cases hu : ∃ j, x.u j≠0
    · obtain ⟨j,hj⟩ := hu
      have hv := K.right_mem (branch j) hx
      have he : prod l t C a x (branch j)=(A l t C a).smul (x.u j) (branch j) := by
        apply avec_ext
        · dsimp [prod,A,coordOps,branch,aMul]; grind
        · intro i; rw [prod_u]; dsimp [A,coordOps,branch]
          by_cases h : i=j <;> simp [h] <;> grind
        · rw [prod_z]; dsimp [A,coordOps,branch]
          have h : total l (fun i=>C i*x.u i*(t i*0))=0 := by
            rw [show (fun i=>C i*x.u i*(t i*0))=(fun _=>0) by funext i; grind,total_zero]
          grind
      change K.mem (prod l t C a x (branch j)) at hv
      rw [he] at hv
      have hb : K.mem (branch j) := scalar_cancel_mem _ hj hv
      have hv := K.right_mem head hb
      have he : prod l t C a (branch j) head=(A l t C a).smul (C j*t j) center := by
        apply avec_ext
        · dsimp [prod,A,coordOps,branch,head,center,aMul]; grind
        · intro i; rw [prod_u]; dsimp [A,coordOps,branch,head,center]; grind
        · rw [prod_z]; dsimp [A,coordOps,branch,head,center]
          have h : total l (fun i=>C i*(if i=j then 1 else 0)*(t i*1))=C j*t j := by
            calc
              _ = total l (fun i=>if i=j then C i*t i else 0) := by
                apply total_congr; intro i hi; by_cases h : i=j <;> simp [h] <;> grind
              _ = C j*t j := by rw [total_delta l j hn]; simp [hc j]
          grind
      change K.mem (prod l t C a (branch j) head) at hv
      rw [he] at hv
      exact scalar_cancel_mem _ (by grind [hC j,ht j]) hv
    · have hall : ∀ j, x.u j=0 := by intro j; by_cases h : x.u j=0; exact h; exact False.elim (hu ⟨j,h⟩)
      have hz : x.z≠0 := by
        intro h
        apply hne
        exact avec_ext hx0 hall h
      exact center_of_mem x hx hx0 hall hz
  · have hv := witness_mem ls l t C a K.toSubalg x hx
    rw [witness_formula ls l t C a hl ht ha] at hv
    exact scalar_cancel_mem _ (by grind) hv

theorem even_critical (ls : List F) (l : List I) (t C : I → F) (a : F)
    (hl : unitsList ls) (hn : l.Nodup) (hc : ∀ j, j∈l) (ht : ∀ j, t j≠0)
    (hC : ∀ j, C j≠0) (hinj : ∀ i j, t i=t j → i=j) (ha : ∀ s : F, a+s+s*s≠0)
    (hm3 : moment l t C 3≠0) : CriticalWitness (A l t C a) (witnessTerm ls.length : Term F) .zero := by
  apply critical_from_zero_term
  · intro h
    have he := h (fun _=>head)
    rw [eval_witness,witness_formula ls l t C a hl ht ha] at he
    have hz := congrArg AVec.z he
    dsimp [A,coordOps,head,center,eval] at hz
    grind
  · intro S hp v hv
    rw [eval_witness,witness_formula ls l t C a hl ht ha]
    have hx : (v 0).x=0 := by
      by_cases h : (v 0).x=0
      · exact h
      · exact False.elim (hp (even_nonzero_head_generates ls l t C a hl hn hc ht hinj ha hm3 S (v 0) (hv 0) h))
    apply avec_ext <;> (try intro j) <;> dsimp [A,coordOps,center] <;> grind
  · intro K hK v
    obtain ⟨x,hx,hne⟩ := hK
    have hz := even_every_ideal_center ls l t C a hl hn hc ht hC ha hm3 K x hx hne
    rw [eval_witness,witness_formula ls l t C a hl ht ha]
    exact K.smul_mem _ hz

theorem even_construction (ls : List F) (l : List I) (t C : I → F) (i0 : I) (a : F)
    (hl : unitsList ls) (hn : l.Nodup) (hc : ∀ j, j∈l) (ht : ∀ j, t j≠0)
    (hC : ∀ j, C j≠0) (hinj : ∀ i j, t i=t j → i=j) (ha : ∀ s : F, a+s+s*s≠0)
    (hm : ∀ d<ls.length, moment l t C d≠0) :
    SameVariety (D a) (A l t C a) ∧ CriticalWitness (A l t C a) (witnessTerm ls.length : Term F) .zero :=
  ⟨even_same_variety ls l t C i0 a hl ht hm,
    even_critical ls l t C a hl hn hc ht hC hinj ha (moment_nonzero_all ls l t C hl ht hm 3)⟩

#print axioms moment_nonzero_all
#print axioms W_formula
#print axioms witness_formula
#print axioms even_nonzero_head_generates
#print axioms even_every_ideal_center
#print axioms even_construction
end SpectrumEvenCritical45
