import Std

/-! Independent finite profile elimination for seven-point weighted line systems.
The point types are all positive weight multisets from {2,3,4,5} with total at most 7.
The first nine have positive deficit; the final three have deficit zero.
No native_decide, added axioms, or external proof-producing solver is used. -/
namespace Deficit73

structure Profile where
  t2 : Nat
  t3 : Nat
  t4 : Nat
  t5 : Nat
  t22 : Nat
  t23 : Nat
  t24 : Nat
  t33 : Nat
  t222 : Nat
  t25 : Nat
  t34 : Nat
  t223 : Nat
  deriving DecidableEq, Repr

def Profile.points (p : Profile) : Nat :=
  p.t2 + p.t3 + p.t4 + p.t5 + p.t22 + p.t23 + p.t24 + p.t33 + p.t222 + p.t25 + p.t34 + p.t223

def Profile.deficit (p : Profile) : Nat :=
  5*p.t2 + 4*p.t3 + 3*p.t4 + 2*p.t5 + 3*p.t22 + 2*p.t23 + p.t24 + p.t33 + p.t222

def Profile.inc2 (p : Profile) : Nat :=
  p.t2 + 2*p.t22 + p.t23 + p.t24 + 3*p.t222 + p.t25 + 2*p.t223

def Profile.inc3 (p : Profile) : Nat := p.t3 + p.t23 + 2*p.t33 + p.t34 + p.t223
def Profile.inc4 (p : Profile) : Nat := p.t4 + p.t24 + p.t34
def Profile.inc5 (p : Profile) : Nat := p.t5 + p.t25

def Profile.a (p : Profile) : Nat := p.inc2 / 7
def Profile.b (p : Profile) : Nat := p.inc3 / 7
def Profile.c (p : Profile) : Nat := p.inc4 / 7
def Profile.e (p : Profile) : Nat := p.inc5 / 7

def Profile.mass (p : Profile) : Nat := 2*p.a + 3*p.b + 4*p.c + 5*p.e

def Profile.valid (p : Profile) (d : Nat) : Prop :=
  13 ≤ p.points ∧ 2 ≤ p.a+p.b+p.c+p.e ∧
  p.inc2 % 7 = 0 ∧ p.inc3 % 7 = 0 ∧ p.inc4 % 7 = 0 ∧ p.inc5 % 7 = 0 ∧
  (0 < p.a → 49 ≤ p.mass+12+7*d) ∧
  (0 < p.b → 49 ≤ p.mass+18+7*d) ∧
  (0 < p.c → 49 ≤ p.mass+24+7*d) ∧
  (0 < p.e → 49 ≤ p.mass+30+7*d) ∧
  2*(p.t22 + 3*p.t222 + p.t223) ≤ p.a*(p.a-1) ∧
  p.t23+2*p.t223 ≤ p.a*p.b ∧ p.t24 ≤ p.a*p.c ∧ p.t25 ≤ p.a*p.e ∧
  2*p.t33 ≤ p.b*(p.b-1) ∧ p.t34 ≤ p.b*p.c

instance (p : Profile) (d : Nat) : Decidable (p.valid d) := by
  unfold Profile.valid
  infer_instance

-- Two exact, nonnegative linear combinations of the incidence and pair bounds.
-- These inequalities are necessary even for real-valued point-type counts.
theorem dual_one (p : Profile) (d : Nat)
    (hD : p.deficit=7*d) (hv : p.valid d) :
    28*p.a+42*p.b+42*p.c+56*p.e ≤
      4*p.points+56*d+5*(p.a*p.b)+8*(p.a*p.e)+8*(p.b*p.c) := by
  have ⟨_,_,h2,h3,h4,h5,_,_,_,_,_,hab,_,hae,_,hbc⟩ := hv
  have i2 : p.inc2=7*p.a := by unfold Profile.a; omega
  have i3 : p.inc3=7*p.b := by unfold Profile.b; omega
  have i4 : p.inc4=7*p.c := by unfold Profile.c; omega
  have i5 : p.inc5=7*p.e := by unfold Profile.e; omega
  unfold Profile.inc2 at i2
  unfold Profile.inc3 at i3
  unfold Profile.inc4 at i4
  unfold Profile.inc5 at i5
  unfold Profile.points
  unfold Profile.deficit at hD
  omega

theorem dual_two (p : Profile) (d : Nat)
    (hD : p.deficit=7*d) (hv : p.valid d) :
    4*p.points+8*p.a+2*p.c ≤
      10*d+2*p.b+8*p.e+p.a*(p.a-1)+2*(p.a*p.b)+4*(p.a*p.c)+
      4*(p.a*p.e)+p.b*(p.b-1)+4*(p.b*p.c) := by
  have ⟨_,_,h2,h3,h4,h5,_,_,_,_,haa,hab,hac,hae,hbb,hbc⟩ := hv
  have i2 : p.inc2=7*p.a := by unfold Profile.a; omega
  have i3 : p.inc3=7*p.b := by unfold Profile.b; omega
  have i4 : p.inc4=7*p.c := by unfold Profile.c; omega
  have i5 : p.inc5=7*p.e := by unfold Profile.e; omega
  unfold Profile.inc2 at i2
  unfold Profile.inc3 at i3
  unfold Profile.inc4 at i4
  unfold Profile.inc5 at i5
  unfold Profile.points
  unfold Profile.deficit at hD
  omega

theorem mass_identity (p : Profile) (d : Nat)
    (hD : p.deficit=7*d) (hv : p.valid d) : p.mass+d=p.points := by
  have ⟨_,_,h2,h3,h4,h5,_⟩ := hv
  have i2 : p.inc2=7*p.a := by unfold Profile.a; omega
  have i3 : p.inc3=7*p.b := by unfold Profile.b; omega
  have i4 : p.inc4=7*p.c := by unfold Profile.c; omega
  have i5 : p.inc5=7*p.e := by unfold Profile.e; omega
  unfold Profile.inc2 at i2
  unfold Profile.inc3 at i3
  unfold Profile.inc4 at i4
  unfold Profile.inc5 at i5
  unfold Profile.points Profile.mass
  unfold Profile.deficit at hD
  omega

structure LineCounts where
  a : Nat
  b : Nat
  c : Nat
  e : Nat
  deriving DecidableEq, Repr

def LineCounts.mass (l : LineCounts) : Nat := 2*l.a+3*l.b+4*l.c+5*l.e

def LineCounts.valid (l : LineCounts) (d : Nat) : Prop :=
  13 ≤ l.mass+d ∧ l.mass+d ≤ 42-6*d ∧ 2 ≤ l.a+l.b+l.c+l.e ∧
  (0 < l.a → 49 ≤ l.mass+12+7*d) ∧
  (0 < l.b → 49 ≤ l.mass+18+7*d) ∧
  (0 < l.c → 49 ≤ l.mass+24+7*d) ∧
  (0 < l.e → 49 ≤ l.mass+30+7*d) ∧
  28*l.a+42*l.b+42*l.c+56*l.e ≤
    4*(l.mass+d)+56*d+5*(l.a*l.b)+8*(l.a*l.e)+8*(l.b*l.c) ∧
  4*(l.mass+d)+8*l.a+2*l.c ≤
    10*d+2*l.b+8*l.e+l.a*(l.a-1)+2*(l.a*l.b)+4*(l.a*l.c)+
    4*(l.a*l.e)+l.b*(l.b-1)+4*(l.b*l.c)

instance (l : LineCounts) (d : Nat) : Decidable (l.valid d) := by
  unfold LineCounts.valid
  infer_instance

-- Only enumerate line counts, with a decreasing mass budget.
def lineProfiles (d : Nat) : List LineCounts :=
  let M := 42-7*d
  (List.range (M/2+1)).flatMap fun a =>
    (List.range ((M-2*a)/3+1)).flatMap fun b =>
      (List.range ((M-2*a-3*b)/4+1)).flatMap fun c =>
        ((List.range ((M-2*a-3*b-4*c)/5+1)).map fun e =>
          LineCounts.mk a b c e).filter (fun l => decide (l.valid d))

theorem lineProfiles_complete (d : Nat) (l : LineCounts) (hv : l.valid d) : l ∈ lineProfiles d := by
  rcases l with ⟨a,b,c,e⟩
  have hM : 2*a+3*b+4*c+5*e+d ≤ 42-6*d := hv.2.1
  simp only [lineProfiles, List.mem_flatMap, List.mem_filter, List.mem_map, List.mem_range, decide_eq_true_eq]
  refine ⟨a, ?_, b, ?_, c, ?_, ⟨e, ?_, rfl⟩, hv⟩ <;> omega

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lineProfiles0 : lineProfiles 0 = [] := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lineProfiles1 : lineProfiles 1 = [⟨7,0,0,4⟩] := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lineProfiles2 : lineProfiles 2 = [] := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lineProfiles3 : lineProfiles 3 = [] := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lineProfiles4 : lineProfiles 4 = [⟨0,0,0,2⟩,⟨0,3,0,0⟩] := by decide +kernel

theorem line_elimination (d : Nat) (l : LineCounts) (hd : d≤4) (hv : l.valid d) :
    (d=1 ∧ l=⟨7,0,0,4⟩) ∨ (d=4 ∧ (l=⟨0,0,0,2⟩ ∨ l=⟨0,3,0,0⟩)) := by
  have h := lineProfiles_complete d l hv
  have cases : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl <;>
    simp_all [lineProfiles0, lineProfiles1, lineProfiles2, lineProfiles3, lineProfiles4]

def exceptional1 : Profile := ⟨0,0,0,0,0,0,0,0,7,28,0,0⟩
def exceptional4 : Profile := ⟨0,0,0,14,0,0,0,0,0,0,0,0⟩

theorem profile_elimination (d : Nat) (p : Profile) (hd : d≤4)
    (hD : p.deficit=7*d) (hN : p.points≤42-6*d) (hv : p.valid d) :
    (d=1 ∧ p=exceptional1) ∨ (d=4 ∧ p=exceptional4) := by
  let l : LineCounts := ⟨p.a,p.b,p.c,p.e⟩
  have hMass := mass_identity p d hD hv
  have hF := dual_one p d hD hv
  have hG := dual_two p d hD hv
  have ⟨hlo,hnum,h2,h3,h4,h5,ha,hb,hc,he,haa,hab,hac,hae,hbb,hbc⟩ := hv
  have hl : l.valid d := by
    change 13≤p.mass+d ∧ p.mass+d≤42-6*d ∧ 2≤p.a+p.b+p.c+p.e ∧ _
    refine ⟨by omega,by omega,hnum,ha,hb,hc,he,?_,?_⟩
    · change 28*p.a+42*p.b+42*p.c+56*p.e ≤ _
      change _ ≤ 4*(p.mass+d)+56*d+5*(p.a*p.b)+8*(p.a*p.e)+8*(p.b*p.c)
      rwa [hMass]
    · change 4*(p.mass+d)+8*p.a+2*p.c ≤ _
      rw [hMass]
      exact hG
  have i2 : p.inc2=7*p.a := by unfold Profile.a; omega
  have i3 : p.inc3=7*p.b := by unfold Profile.b; omega
  have i4 : p.inc4=7*p.c := by unfold Profile.c; omega
  have i5 : p.inc5=7*p.e := by unfold Profile.e; omega
  have hCases := line_elimination d l hd hl
  rcases p with ⟨t2,t3,t4,t5,t22,t23,t24,t33,t222,t25,t34,t223⟩
  -- The three surviving line count profiles reduce to linear arithmetic.
  rcases hCases with ⟨rfl,h⟩ | ⟨rfl,h | h⟩
  · left
    refine ⟨rfl, ?_⟩
    have h' := congrArg (fun z : LineCounts => (z.a,z.b,z.c,z.e)) h
    simp only [l, Prod.mk.injEq] at h'
    rcases h' with ⟨hA,hB,hC,hE⟩
    rw [hA] at i2; rw [hB] at i3; rw [hC] at i4; rw [hE] at i5
    simp only [Profile.inc2,Profile.inc3,Profile.inc4,Profile.inc5,Profile.deficit] at i2 i3 i4 i5 hD
    unfold exceptional1
    congr <;> omega
  · right
    refine ⟨rfl, ?_⟩
    have h' := congrArg (fun z : LineCounts => (z.a,z.b,z.c,z.e)) h
    simp only [l, Prod.mk.injEq] at h'
    rcases h' with ⟨hA,hB,hC,hE⟩
    rw [hA] at i2; rw [hB] at i3; rw [hC] at i4; rw [hE] at i5
    simp only [Profile.inc2,Profile.inc3,Profile.inc4,Profile.inc5,Profile.deficit] at i2 i3 i4 i5 hD
    unfold exceptional4
    congr <;> omega
  · have h' := congrArg (fun z : LineCounts => (z.a,z.b,z.c,z.e)) h
    simp only [l, Prod.mk.injEq] at h'
    rcases h' with ⟨hA,hB,hC,hE⟩
    rw [hA] at i2; rw [hB] at i3 hbb; rw [hC] at i4; rw [hE] at i5
    simp only [Profile.inc2,Profile.inc3,Profile.inc4,Profile.inc5,Profile.deficit] at i2 i3 i4 i5 hD
    simp at hbb
    omega

#print axioms dual_one
#print axioms dual_two
#print axioms mass_identity
#print axioms lineProfiles_complete
#print axioms lineProfiles0
#print axioms lineProfiles1
#print axioms lineProfiles2
#print axioms lineProfiles3
#print axioms lineProfiles4
#print axioms line_elimination
#print axioms profile_elimination

end Deficit73
