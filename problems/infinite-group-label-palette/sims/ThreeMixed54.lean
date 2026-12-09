import Std

namespace ThreeMixed54
abbrev C := Fin 3
abbrev R := Fin 6
abbrev Profile := C → Int

def f (b : C) : C := ⟨(b.val+1)%3, by omega⟩
def aCount (b : C) (r : R) : Nat :=
  if b=0 then 1 else if b=1 then (if r.val%2=0 then 2 else 3)
  else if r.val%2=1 then 1 else if r.val%3=2 then 3 else 1
def bCount (b : C) (r : R) : Nat :=
  if b=0 then 1 else if b=1 then 2 else if r.val%2=1 then 2 else 3
def counts (b : C) (r : R) (d : Int) (c : C) : Int :=
  if c=b then d-(aCount b r : Int)-(bCount b r : Int)
  else if c=f b then aCount b r else bCount b r
def base (b : C) (r : R) : Profile := counts b r r.val
def residue (d : Nat) : R := ⟨d%6, by omega⟩
def actual (b : C) (d : Nat) : Profile := counts b (residue d) d
def hit (a i : C) : Int := if i=a then 1 else 0
def triple (a z l : C) (i : C) : Int := hit a i + hit z i + hit l i
def Primitive (P Q : Profile) : Prop :=
  ∀ p : Nat, 2≤p → ¬ ∀ i : C, (p : Int) ∣ P i-Q i
def Cert (P Q : Profile) (s : C) : Prop :=
  P s-Q s ≠ 0 ∧ -3 ≤ P s-Q s ∧ P s-Q s ≤ 3 ∧
  (∃ i : C, (P i-Q i)%2 ≠ 0) ∧ (∃ i : C, (P i-Q i)%3 ≠ 0)
instance (P Q : Profile) (s : C) : Decidable (Cert P Q s) := by unfold Cert; infer_instance
def DecorOK (b : C) (r : R) (a z l : C) : Prop :=
  ∃ s : C, s≠b ∧ Cert (base b r) (triple a z l) s
instance (b : C) (r : R) (a z l : C) : Decidable (DecorOK b r a z l) := by unfold DecorOK; infer_instance
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem decorated_residues : ∀ b c : C, ∀ r s : R, ∀ a z : C,
    b≠c → a≠z → ∃ l : C, DecorOK b r a z l ∧ DecorOK c s a z l := by decide

theorem small_divisor {p : Nat} {z : Int} (hp : 2≤p) (hne : z≠0)
    (hlo : -3≤z) (hhi : z≤3) (hd : (p : Int) ∣ z) : p=2 ∨ p=3 := by
  have hdiv := Int.natAbs_dvd_natAbs.mpr hd
  have hpos : 0 < z.natAbs := Int.natAbs_pos.mpr hne
  have hle := Nat.le_of_dvd hpos hdiv
  have habs : z.natAbs ≤ 3 := by omega
  simp at hle
  omega

theorem cert_lift {P Q X Y : Profile} {s : C} (h : Cert P Q s)
    (hs : X s-Y s=P s-Q s)
    (h2 : ∀ i, (X i-Y i)%2=(P i-Q i)%2)
    (h3 : ∀ i, (X i-Y i)%3=(P i-Q i)%3) : Primitive X Y := by
  intro p hp hdiv
  have hd := hdiv s
  rw [hs] at hd
  rcases small_divisor hp h.1 h.2.1 h.2.2.1 hd with htwo | hthree
  · subst p
    obtain ⟨i,hi⟩ := h.2.2.2.1
    have he := Int.emod_eq_zero_of_dvd (hdiv i)
    exact hi ((h2 i).symm.trans he)
  · subst p
    obtain ⟨i,hi⟩ := h.2.2.2.2
    have he := Int.emod_eq_zero_of_dvd (hdiv i)
    exact hi ((h3 i).symm.trans he)

theorem actual_nonbulk (b : C) (d : Nat) (i : C) (h : i≠b) :
    actual b d i=base b (residue d) i := by simp [actual,base,counts,h]
theorem actual_mod2 (b : C) (d : Nat) (i : C) :
    actual b d i % 2 = base b (residue d) i % 2 := by
  by_cases h : i=b
  · simp only [actual,base,counts,h,ite_true,residue]; omega
  · rw [actual_nonbulk b d i h]
theorem actual_mod3 (b : C) (d : Nat) (i : C) :
    actual b d i % 3 = base b (residue d) i % 3 := by
  by_cases h : i=b
  · simp only [actual,base,counts,h,ite_true,residue]; omega
  · rw [actual_nonbulk b d i h]
theorem decor_lift (b : C) (d : Nat) (a z l : C) (h : DecorOK b (residue d) a z l) :
    Primitive (actual b d) (triple a z l) := by
  obtain ⟨s,hs,hcert⟩ := h
  apply cert_lift hcert
  · rw [actual_nonbulk b d s hs]
  · intro i; rw [Int.sub_emod, actual_mod2, ← Int.sub_emod]
  · intro i; rw [Int.sub_emod, actual_mod3, ← Int.sub_emod]
theorem decorated_actual (b c : C) (d e : Nat) (a z : C) (h : b≠c) (hz : a≠z) :
    ∃ l : C, Primitive (actual b d) (triple a z l) ∧
      Primitive (actual c e) (triple a z l) ∧ Primitive (triple a z l) (hit l) := by
  obtain ⟨l,hb,hc⟩ := decorated_residues b c (residue d) (residue e) a z h hz
  refine ⟨l,decor_lift b d a z l hb,decor_lift c e a z l hc,?_⟩
  intro p hp hd
  have h1 := hd a
  have he : triple a z l a - hit l a = 1 := by simp [triple,hit,hz]
  rw [he] at h1
  have h2 := Int.eq_one_of_dvd_one (show (0:Int)≤p by omega) h1
  omega

-- Encoded endpoint pairs 3*x+y, in cyclic bundle order 01,12,20.
-- The root codes were found by complete enumeration; checking these witnesses is sufficient.
def root3 : List Nat := [112126567,111267567,112226567,112256567,112227567,112257567,122225567,122255567,112116567,111167567,112126567,111267567,112127567,111277567,112227567,112257567,112116123,111166135,112116126,111166156,112116156,111166357,112116267,111166567,122126567,112267567,122226567,122256567,122227567,122257567,222225567,222255567,122116567,112167567,122126567,112267567,122127567,112277567,122227567,122257567,122116123,112166135,122116126,112166156,122116156,112166357,122116267,112166567]
def root2 : List Nat := [225556,125756,117715,127767,225756,127715]
def direct2 : List Nat := [1,1,0,2,1,0]
def digits (k n : Nat) : List Nat := (List.range k).map fun i => n / 10^(k-1-i)%10
def rootType (r : R) : Nat := if r.val%2=1 then 0 else if r.val%3=2 then 2 else 1
def rootIdx (r s : R) : Nat := 3*(r.val%2)+rootType s
def dir3 (m : Nat) : List Nat := (List.range 3).map fun i => if m / 2^i %2 =1 then (if i=1 then 1 else 0) else 3
-- Root direct colors use 3 as the absent sentinel; c is always a physical color.
def rootCount' (t : Nat) (w cs : List Nat) (b c : Nat) : Nat :=
  ((List.range (3*t)).map fun j =>
    (if j/t=b ∧ w[j]!/3=c then 1 else 0) +
    (if (j/t+1)%3=b ∧ w[j]!%3=c then 1 else 0)).sum +
  ((List.range 3).map fun i => if (i=b ∨ (i+1)%3=b) ∧ cs[i]! = c then 1 else 0).sum
def rootOK (t m : Nat) (w cs : List Nat) (r s : R) : Prop :=
  w.length=3*t ∧ cs.length=3 ∧
  (∀ i : Fin 3, cs[i.val]! ≤ 3 ∧ (cs[i.val]! < 3 ↔ m/2^i.val%2=1)) ∧
  (∀ i : Fin (3*t), w[i.val]! < 9 ∧ w[i.val]!/3 ≠ w[i.val]!%3) ∧
  rootCount' t w cs 0 1=1 ∧ rootCount' t w cs 0 2=1 ∧
  rootCount' t w cs 1 2=aCount 1 r ∧ rootCount' t w cs 1 0=bCount 1 r ∧
  rootCount' t w cs 2 0=aCount 2 s ∧ rootCount' t w cs 2 1=bCount 2 s
instance (t m : Nat) (w cs : List Nat) (r s : R) : Decidable (rootOK t m w cs r s) := by unfold rootOK; infer_instance
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem root_three : ∀ r s : R, ∀ m : Fin 8,
    rootOK 3 m.val (digits 9 root3[8*rootIdx r s+m.val]!) (dir3 m.val) r s := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem root_two_full : ∀ r s : R,
    rootOK 2 7 (digits 6 root2[rootIdx r s]!) (digits 3 direct2[rootIdx r s]!) r s := by decide

theorem child_quota (q e cap : Nat) (hq : 1≤q) (he : e≤1) (hc : q≤cap+e) :
    q-e≤cap ∧ e+(q-e)=q := by omega

#print axioms decorated_residues
#print axioms decorated_actual
#print axioms root_three
#print axioms root_two_full
#print axioms child_quota
end ThreeMixed54
