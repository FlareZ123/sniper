import Lean
import Std
namespace BlockMinimum80
open Lean.Grind Std
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
attribute [local instance] Semiring.natCast Ring.intCast
set_option maxHeartbeats 5000000
set_option exponentiation.threshold 1000
set_option maxRecDepth 20000
set_option linter.unusedSectionVars false

-- A block is encoded by excess incidence e=t-1 and private count x=n_i-t_i.
structure Block where
  e : Nat
  x : Nat
  deriving DecidableEq, Repr

def valid (b : Block) : Prop := 1 ≤ b.e+b.x

def mass : List Block → Nat
  | [] => 0
  | b::bs => b.e+b.x+mass bs

def excess : List Block → Nat
  | [] => 0
  | b::bs => b.e+excess bs

def privateCount : List Block → Nat
  | [] => 0
  | b::bs => b.x+privateCount bs

def score (w : Nat → Nat → R) : List Block → R
  | [] => 0
  | b::bs => w b.e b.x+score w bs

def feasible (k s : Nat) (bs : List Block) : Prop :=
  bs.length=k ∧ mass bs=s ∧ excess bs≤k-2 ∧ ∀ b, b∈bs → valid b

def IsMin (w : Nat → Nat → R) (k s : Nat) (bs : List Block) : Prop :=
  feasible k s bs ∧ ∀ cs, feasible k s cs → score w bs ≤ score w cs

-- These are exactly the local monotonicities needed for the budget endpoint.
-- For w(e,x)=2^(e+1)*x^p, p=2.81, the small cutoff is 4.
structure CostLaws (w : Nat → Nat → R) (q : Nat) : Prop where
  zero : ∀ e, w e 0=0
  increasing : ∀ e x, w e x < w e (x+1)
  up : ∀ e x, 1≤x → x≤q → w (e+1) (x-1) < w e x
  down : ∀ e x, 1≤e → q<x → w (e-1) (x+1) < w e x

theorem mass_split (bs : List Block) : mass bs = excess bs+privateCount bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simp only [mass,excess,privateCount]; omega

theorem mass_ge_length (bs : List Block) (hv:∀ b, b∈bs → valid b) : bs.length≤mass bs := by
  induction bs with
  | nil => simp [mass]
  | cons b bs ih =>
    have hb := hv b (by simp)
    have hbs := ih (fun c hc => hv c (List.mem_cons_of_mem _ hc))
    unfold valid at hb
    simp only [mass,List.length_cons]
    omega

theorem exists_positive_e (bs : List Block) (h:0<excess bs) : ∃ b, b∈bs ∧ 0<b.e := by
  induction bs with
  | nil => simp [excess] at h
  | cons b bs ih =>
    by_cases hb : 0<b.e
    · exact ⟨b,by simp,hb⟩
    · have hbs : 0<excess bs := by simp only [excess] at h; omega
      obtain ⟨c,hc,he⟩ := ih hbs
      exact ⟨c,List.mem_cons_of_mem _ hc,he⟩

theorem exists_positive_x (bs : List Block) (h:0<privateCount bs) : ∃ b, b∈bs ∧ 0<b.x := by
  induction bs with
  | nil => simp [privateCount] at h
  | cons b bs ih =>
    by_cases hb : 0<b.x
    · exact ⟨b,by simp,hb⟩
    · have hbs : 0<privateCount bs := by simp only [privateCount] at h; omega
      obtain ⟨c,hc,he⟩ := ih hbs
      exact ⟨c,List.mem_cons_of_mem _ hc,he⟩

-- A one-block substitution keeps the rest of the profile unchanged.
theorem replace_one (w : Nat → Nat → R) (bs : List Block) (b c : Block) (h:b∈bs) :
  ∃ cs : List Block, cs.length=bs.length ∧
    mass cs+b.e+b.x=mass bs+c.e+c.x ∧
    excess cs+b.e=excess bs+c.e ∧
    score w cs+w b.e b.x=score w bs+w c.e c.x ∧
    (∀ a, a∈cs → a=c ∨ a∈bs) ∧
    (∀ a, a∈bs → a≠b → a∈cs) := by
  induction bs with
  | nil => simp at h
  | cons a bs ih =>
    rcases List.mem_cons.mp h with he | hh
    · subst a
      refine ⟨c::bs,by simp,?_,?_,?_,?_,?_⟩
      · simp only [mass]; omega
      · simp only [excess]; omega
      · simp only [score]; grind
      · intro d hd
        rcases List.mem_cons.mp hd with hd | hd
        · exact Or.inl hd
        · exact Or.inr (List.mem_cons_of_mem _ hd)
      · intro d hd hne
        rcases List.mem_cons.mp hd with hd | hd
        · exact False.elim (hne hd)
        · exact List.mem_cons_of_mem _ hd
    · obtain ⟨cs,hl,hm,he,hs,hmem,hkeep⟩ := ih hh
      refine ⟨a::cs,by simp [hl],?_,?_,?_,?_,?_⟩
      · simp only [mass]; omega
      · simp only [excess]; omega
      · simp only [score]; grind
      · intro d hd
        rcases List.mem_cons.mp hd with hd | hd
        · subst d; exact Or.inr (by simp)
        · rcases hmem d hd with hd | hd
          · exact Or.inl hd
          · exact Or.inr (List.mem_cons_of_mem _ hd)

      · intro d hd hne
        rcases List.mem_cons.mp hd with hd | hd
        · subst d; exact List.mem_cons_self
        · exact List.mem_cons_of_mem _ (hkeep d hd hne)
-- A minimizing profile cannot have a positive private count <=q when spare
-- excess remains: replace one private vertex by one cut incidence.
theorem no_small_positive (w : Nat → Nat → R) (q k s : Nat) (bs : List Block)
    (laws : CostLaws w q) (hmin:IsMin w k s bs) (hsp:excess bs<k-2)
    (b : Block) (hb:b∈bs) (hx:1≤b.x) : q<b.x := by
  apply Classical.byContradiction
  intro hnq
  have hq : b.x≤q := by omega
  let c : Block := ⟨b.e+1,b.x-1⟩
  obtain ⟨cs,hl,hm,he,hs,hmem,_⟩ := replace_one w bs b c hb
  obtain ⟨hk,hmass,hex,hvalid⟩ := hmin.1
  have hfeas : feasible k s cs := by
    refine ⟨hl.trans hk,?_,?_,?_⟩
    · dsimp [c] at hm; omega
    · dsimp [c] at he; omega
    · intro a ha
      rcases hmem a ha with ha | ha
      · subst a; unfold valid; dsimp [c]; omega
      · exact hvalid a ha
  have hh := hmin.2 cs hfeas
  have hc := laws.up b.e b.x hx hq
  dsimp [c] at hs
  grind

-- A zero-private block can absorb a private vertex from a block with x>=2.
theorem no_zero_with_large (w : Nat → Nat → R) (q k s : Nat) (bs : List Block)
    (laws:CostLaws w q) (hmin:IsMin w k s bs) (hsp:excess bs<k-2)
    (b d : Block) (hb:b∈bs) (hd:d∈bs) (hz:b.x=0) (hx:2≤d.x) : False := by
  let c : Block := ⟨b.e+1,0⟩
  have hne : d≠b := by intro he; subst d; omega
  obtain ⟨cs,hl,hm,he,hs,hmem,hkeep⟩ := replace_one w bs b c hb
  let a : Block := ⟨d.e,d.x-1⟩
  obtain ⟨ds,hl',hm',he',hs',hmem',_⟩ := replace_one w cs d a (hkeep d hd hne)
  obtain ⟨hk,hmass,hex,hvalid⟩ := hmin.1
  have hfeas : feasible k s ds := by
    refine ⟨hl'.trans (hl.trans hk),?_,?_,?_⟩
    · dsimp [c] at hm; dsimp [a] at hm'; omega
    · dsimp [c] at he; dsimp [a] at he'; omega
    · intro v hv
      rcases hmem' v hv with hv | hv
      · subst v; unfold valid; dsimp [a]; omega
      · rcases hmem v hv with hv | hv
        · subst v; unfold valid; dsimp [c]; omega
        · exact hvalid v hv
  have hh := hmin.2 ds hfeas
  have hdec := laws.increasing d.e (d.x-1)
  have heq : d.x-1+1=d.x := by omega
  rw [heq] at hdec
  dsimp [c] at hs; dsimp [a] at hs'
  rw [hz,laws.zero,laws.zero] at hs
  grind

-- The exact endpoint theorem: all global minima have one of the two
-- extremal cut-incidence budgets. No enumeration or finite size cutoff.
theorem budget_endpoint (w : Nat → Nat → R) (q k s : Nat) (bs : List Block)
    (hq:1≤q) (hk:2≤k) (laws:CostLaws w q) (hmin:IsMin w k s bs) :
    excess bs=0 ∨ excess bs=k-2 := by
  apply Classical.byContradiction
  intro h
  have hn0 : excess bs≠0 := fun he => h (Or.inl he)
  have hnmax : excess bs≠k-2 := fun he => h (Or.inr he)
  have hsp : excess bs<k-2 := by have := hmin.1.2.2.1; omega
  have hE : 0<excess bs := by omega
  have hlarge : ∀ b, b∈bs → 1≤b.x → q<b.x := fun b hb hx => no_small_positive w q k s bs laws hmin hsp b hb hx
  have hmass := mass_ge_length bs hmin.1.2.2.2
  have hsplit := mass_split bs
  have hpos : 0<privateCount bs := by
    have := hmin.1.1; omega
  obtain ⟨d,hd,hx⟩ := exists_positive_x bs hpos
  have hdlarge := hlarge d hd (by omega)
  have nozero : ∀ b, b∈bs → 1≤b.x := by
    intro b hb
    apply Classical.byContradiction
    intro hz
    exact no_zero_with_large w q k s bs laws hmin hsp b d hb hd (by omega) (by omega)
  obtain ⟨b,hb,he⟩ := exists_positive_e bs hE
  let c : Block := ⟨b.e-1,b.x+1⟩
  obtain ⟨cs,hl,hm,hex,hs,hmem,_⟩ := replace_one w bs b c hb
  obtain ⟨hl0,hmass0,hbudget,hvalid⟩ := hmin.1
  have hfeas : feasible k s cs := by
    refine ⟨hl.trans hl0,?_,?_,?_⟩
    · dsimp [c] at hm; omega
    · dsimp [c] at hex; omega
    · intro a ha
      rcases hmem a ha with ha | ha
      · subst a; unfold valid; dsimp [c]; omega
      · exact hvalid a ha
  have hh := hmin.2 cs hfeas
  have hdec := laws.down b.e b.x he (hlarge b hb (nozero b hb))
  dsimp [c] at hs
  grind


-- The root specification is exact: in R=real numbers p(x) is the unique
-- nonnegative 100th root of x^281. No floating exponent or rounding.
structure Power281 (p : Nat → R) : Prop where
  nonneg : ∀ x, 0≤p x
  root : ∀ x, (p x)^100=(x:R)^281

private theorem pow_nonnegative (a : R) (n : Nat) (ha:0≤a) : 0≤a^n := by
  induction n with
  | zero => rw [Semiring.pow_zero]; exact OrderedRing.zero_le_one
  | succ n ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_nonneg ih ha

private theorem pow_monotone (a b : R) (n : Nat) (ha:0≤a) (hab:a≤b) : a^n≤b^n := by
  induction n with
  | zero => simp [Semiring.pow_zero]
  | succ n ih =>
    rw [Semiring.pow_succ,Semiring.pow_succ]
    have hb : 0≤b := by grind
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right ih ha
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left hab (pow_nonnegative b n hb)
    exact Std.le_trans h1 h2

private theorem lt_of_pow_lt (a b : R) (n : Nat) (hb:0≤b) (h:a^n<b^n) : a<b := by
  apply Classical.byContradiction
  intro hn
  have hba : b≤a := by grind
  have hp := pow_monotone b a n hb hba
  grind

private theorem mul_pow' (a b : R) (n : Nat) : (a*b)^n=a^n*b^n := by
  induction n with
  | zero => simp [Semiring.pow_zero,Semiring.mul_one]
  | succ n ih => rw [Semiring.pow_succ,Semiring.pow_succ,Semiring.pow_succ,ih]; grind

private theorem power_zero (p : Nat → R) (hp:Power281 p) : p 0=0 := by
  have hr := hp.root 0
  rw [Semiring.natCast_zero, show (0:R)^281=(0:R)^280*0 from Semiring.pow_succ 0 280, Semiring.mul_zero] at hr
  have hn := hp.nonneg 0
  by_cases he : p 0=0
  · exact he
  · have hpos : 0<p 0 := by grind
    have hpow : 0<(p 0)^100 := by
      have aux : ∀ n : Nat, 0<(p 0)^n := by
        intro n; induction n with
        | zero => rw [Semiring.pow_zero]; exact OrderedRing.zero_lt_one
        | succ n ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_pos ih hpos
      exact aux 100
    grind

private theorem ratio_small (x : Nat) (hx:1≤x) (hq:x≤4) :
  2^100*(x-1)^281<x^281 := by
  have h : x=1 ∨ x=2 ∨ x=3 ∨ x=4 := by omega
  rcases h with h | h | h | h <;> subst x <;> decide

private theorem ratio_large (x : Nat) (hx:5≤x) :
  x^281<2^100*(x-1)^281 := by
  have h:4*x≤5*(x-1) := by omega
  have hp := Nat.pow_le_pow_left h 281
  rw [Nat.mul_pow,Nat.mul_pow] at hp
  have h5 : (5:Nat)^281<2^100*4^281 := by decide
  have hh := Nat.mul_lt_mul_of_pos_right h5 (Nat.pow_pos (n:=281) (show 0<x-1 by omega))
  apply Nat.lt_of_mul_lt_mul_left (a:=4^281)
  calc
    4^281*x^281 ≤ 5^281*(x-1)^281 := hp
    _ < (2^100*4^281)*(x-1)^281 := hh
    _ = 4^281*(2^100*(x-1)^281) := by ac_rfl

def cost (p : Nat → R) (e x : Nat) : R := (2:R)^(e+1)*p x

theorem exact_cost_laws (p : Nat → R) (hp:Power281 p) : CostLaws (cost p) 4 := by
  have twoPos : (0:R)<2 := by grind
  have weightPos : ∀ e : Nat, 0<(2:R)^e := by
    intro e; induction e with
    | zero => rw [Semiring.pow_zero]; exact OrderedRing.zero_lt_one
    | succ e ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_pos ih twoPos
  have hmul : ∀ (a b c : R), a<b → 0<c → c*a<c*b := by
    intro a b c hab hc
    have hp := OrderedRing.mul_pos (a:=c) (b:=b-a) hc (by grind)
    grind
  constructor
  · intro e; simp [cost,power_zero p hp,Semiring.mul_zero]
  · intro e x
    have hn : x^281<(x+1)^281 := Nat.pow_lt_pow_left (by omega) (by decide)
    have hh := OrderedRing.natCast_lt_natCast_of_lt (R:=R) _ _ hn
    rw [Semiring.natCast_pow,Semiring.natCast_pow,←hp.root,←hp.root] at hh
    exact hmul _ _ _ (lt_of_pow_lt _ _ 100 (hp.nonneg _) hh) (weightPos _)
  · intro e x hx hq
    have hn := ratio_small x hx hq
    have hh := OrderedRing.natCast_lt_natCast_of_lt (R:=R) _ _ hn
    rw [Semiring.natCast_mul,Semiring.natCast_pow,Semiring.natCast_pow,Semiring.natCast_pow,←hp.root,←hp.root,←mul_pow'] at hh
    have htwo : ((2:Nat):R) = 2 := Semiring.natCast_eq_ofNat 2
    rw [htwo] at hh
    have hlt : 2*p (x-1)<p x := lt_of_pow_lt _ _ 100 (hp.nonneg _) hh
    have hm := hmul _ _ _ hlt (weightPos (e+1))
    unfold cost
    rw [show e+1+1=(e+1)+1 by rfl,Semiring.pow_succ]
    rw [Semiring.mul_assoc]
    exact hm
  · intro e x he hx
    have hn := ratio_large (x+1) (by omega)
    have hh := OrderedRing.natCast_lt_natCast_of_lt (R:=R) _ _ hn
    rw [Semiring.natCast_mul,Semiring.natCast_pow,Semiring.natCast_pow,Semiring.natCast_pow,←hp.root,←hp.root,←mul_pow'] at hh
    have htwo : ((2:Nat):R) = 2 := Semiring.natCast_eq_ofNat 2
    rw [htwo] at hh
    have hh0 : 0≤(2:R)*p (x+1-1) := OrderedRing.mul_nonneg (by grind) (hp.nonneg _)
    have hlt := lt_of_pow_lt _ _ 100 hh0 hh
    have heq : x+1-1=x := by omega
    rw [heq] at hlt
    have hm := hmul _ _ _ hlt (weightPos e)
    unfold cost
    rw [show e-1+1=e by omega,Semiring.pow_succ]
    rw [Semiring.mul_assoc]
    exact hm

theorem actual_budget_endpoint (p : Nat → R) (hp:Power281 p) (k s : Nat) (hk:2≤k)
    (bs : List Block) (hmin:IsMin (cost p) k s bs) : excess bs=0 ∨ excess bs=k-2 :=
  budget_endpoint (cost p) 4 k s bs (by decide) hk (exact_cost_laws p hp) hmin

#print axioms mass_split
#print axioms replace_one
#print axioms budget_endpoint
#print axioms exact_cost_laws
#print axioms actual_budget_endpoint
end BlockMinimum80
