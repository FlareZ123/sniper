import PathGap121

namespace CycleLower121
open PathGap121 PathWeakCapacity42

/-- Cycle rank lifted to the universal cover. -/
def liftRank (rank : Nat→Nat) (n : Nat) (x : Nat) : Nat := rank (x%n)

/-- Literal weak reach along either simple arc of the cycle: unwrapped
    endpoints have the prescribed residues and arc length < n. -/
def CycleReach (rank : Nat→Nat) (n r v w : Nat) : Prop :=
  ∃ a b : Nat, a%n=v ∧ b%n=w ∧ a<b+n ∧ b<a+n ∧
    Reach (liftRank rank n) r a b

def CycleWitnesses (rank : Nat→Nat) (n r v : Nat) (ws : List Nat) : Prop :=
  ws.Nodup ∧ ∀ w∈ws, w<n ∧ CycleReach rank n r v w

def CycleWidth (rank : Nat→Nat) (n r Q : Nat) : Prop :=
  ∀ v, v<n → ∀ ws, CycleWitnesses rank n r v ws → ws.length≤Q

/-- Modulo n is injective on any interval of length <n. -/
theorem mod_inj_short (n a b : Nat) (hab : a<b+n) (hba : b<a+n)
    (he : a%n=b%n) : a=b := by
  have hn : 0<n := by omega
  suffices H : ∀ x y, x≤y → y<x+n → x%n=y%n → x=y by
    by_cases h : a≤b
    · exact H a b h hba he
    · exact (H b a (by omega) hab he.symm).symm
  intro x y hxy hdist hm
  let d := y-x
  have hd : d<n := by dsimp [d]; omega
  have hy : y=x+d := by dsimp [d]; omega
  have hmod : (x%n+d)%n=x%n := by
    rw [hy,Nat.add_mod,Nat.mod_eq_of_lt hd] at hm
    exact hm.symm
  have hx := Nat.mod_lt x hn
  by_cases hs : x%n+d<n
  · rw [Nat.mod_eq_of_lt hs] at hmod
    dsimp [d] at hmod
    omega
  · rw [Nat.mod_eq_sub_mod (by omega : n≤x%n+d),Nat.mod_eq_of_lt (by omega : x%n+d-n<n)] at hmod
    omega

theorem nodup_map_on {α β : Type} (f : α→β) (xs : List α) (hnd : xs.Nodup)
    (hinj : ∀ a∈xs, ∀ b∈xs, f a=f b→a=b) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    obtain ⟨hna,hns⟩ := List.nodup_cons.mp hnd
    simp only [List.map_cons,List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
      have H := hinj a (by simp) b (by simp [hb]) he.symm
      subst b
      exact hna hb
    · apply ih hns
      intro b hb c hc he
      exact hinj b (by simp [hb]) c (by simp [hc]) he

theorem cycle_map_witnesses {rank : Nat→Nat} {n r lo hi v : Nat} {ws : List Nat}
    (hlen : hi<lo+n) (hv : lo≤v ∧ v≤hi)
    (hw : Witnesses (liftRank rank n) r lo hi v ws) :
    CycleWitnesses rank n r (v%n) (ws.map (·%n)) := by
  have hn : 0<n := by omega
  refine ⟨nodup_map_on _ _ hw.1 ?_,?_⟩
  · intro a ha b hb he
    have H₁ := hw.2 a ha
    have H₂ := hw.2 b hb
    exact mod_inj_short n a b (by omega) (by omega) he
  · intro w hm
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hm
    obtain ⟨hxl,hxh,hr⟩ := hw.2 x hx
    exact ⟨Nat.mod_lt x hn,⟨v,x,rfl,rfl,by omega,by omega,hr⟩⟩

theorem arc_width {rank : Nat→Nat} {n r Q lo hi : Nat}
    (hc : CycleWidth rank n r Q) (hlen : hi<lo+n) (hlo : lo≤hi) :
    Width (liftRank rank n) r Q lo hi := by
  intro v hv₁ hv₂ ws hn hr
  have hh := cycle_map_witnesses hlen ⟨hv₁,hv₂⟩ ⟨hn,hr⟩
  have H := hc (v%n) (Nat.mod_lt _ (by omega)) (ws.map (·%n)) hh
  simpa using H

/-- Choose the global minimum and then the second minimum in a lifted cycle.
    Both resulting arcs are early-ended. This also handles rank ties; actual
    total orders are a special case. -/
theorem early_arcs (rank : Nat→Nat) (n : Nat) (hn : 2≤n) :
    ∃ a b, a<n ∧ a<b ∧ b<a+n ∧
      (∀ x, liftRank rank n a≤liftRank rank n x) ∧
      Early (liftRank rank n) a b ∧ Early (liftRank rank n) b (a+n) := by
  obtain ⟨a,_,ha,hmin⟩ := interval_min rank 0 n (by omega)
  have ha' : a<n := by omega
  have hroot : ∀ x, liftRank rank n a≤liftRank rank n x := by
    intro x
    unfold liftRank
    rw [Nat.mod_eq_of_lt ha']
    exact hmin (x%n) (by omega) (by have H := Nat.mod_lt x (by omega : 0<n); omega)
  obtain ⟨b,hb₁,hb₂,hb⟩ := interval_min (liftRank rank n) (a+1) (n-1) (by omega)
  have hsecond : ∀ x, a<x → x<a+n → liftRank rank n b≤liftRank rank n x := by
    intro x hx₁ hx₂
    exact hb x (by omega) (by omega)
  refine ⟨a,b,ha',by omega,by omega,hroot,?_,?_⟩
  · intro x hx₁ hx₂
    exact ⟨hroot x,hsecond x hx₁ (by omega)⟩
  · intro x hx₁ hx₂
    refine ⟨hsecond x (by omega) hx₂,?_⟩
    simpa [liftRank,Nat.add_mod_right] using hroot x

/-- The strict-radius cycle obstruction with literal cyclic reach. -/
theorem strict_cycle_lower (rank : Nat→Nat) (n r h : Nat) (hn : 3≤n)
    (hm : 2^h<r) (hw : CycleWidth rank n r (h+2)) : n≤2*2^h := by
  obtain ⟨a,b,_,hab,hbn,_,hel,her⟩ := early_arcs rank n (by omega)
  have hwl := arc_width hw (lo:=a) (hi:=b) hbn (by omega)
  have hwr := arc_width hw (lo:=b) (hi:=a+n) (by omega) (by omega)
  have ha := no_long_gap (liftRank rank n) r h (b-a) a b hm rfl hel hwl
  have hb := no_long_gap (liftRank rank n) r h (a+n-b) b (a+n) hm rfl her hwr
  omega

/-- An additional cyclic weak endpoint outside a saturated arc's witness
    residues contradicts the cycle width. -/
theorem saturated_cycle_extra {rank : Nat→Nat} {n r Q lo hi v e : Nat}
    (hw : CycleWidth rank n r Q) (hlen : hi<lo+n) (hv : lo≤v ∧ v≤hi)
    (hs : Saturated (liftRank rank n) r Q lo hi v)
    (hnot : ∀ w, lo≤w → w≤hi → Reach (liftRank rank n) r v w → w%n≠e)
    (he : e<n) (hr : CycleReach rank n r (v%n) e) : False := by
  obtain ⟨ws,hws,hl⟩ := hs
  have hm := cycle_map_witnesses hlen hv hws
  have hne : e∉ws.map (·%n) := by
    intro he'
    obtain ⟨w,hw',heq⟩ := List.mem_map.mp he'
    obtain ⟨hlw,hhw,hrw⟩ := hws.2 w hw'
    exact hnot w hlw hhw hrw heq
  have hc : CycleWitnesses rank n r (v%n) (e::ws.map (·%n)) := by
    refine ⟨List.nodup_cons.mpr ⟨hne,hm.1⟩,?_⟩
    intro w hmem
    simp only [List.mem_cons] at hmem
    rcases hmem with rfl | hmem
    · exact ⟨he,hr⟩
    · exact hm.2 w hmem
  have HH := hw (v%n) (Nat.mod_lt _ (by omega)) _ hc
  simp only [List.length_cons,List.length_map] at HH
  omega

/-- Main dyadic cycle parity obstruction, universally quantified over orders. -/
theorem dyadic_cycle_parity (rank : Nat→Nat) (n h : Nat) (hh : 1≤h)
    (hn : 2*2^h<n) (hw : CycleWidth rank n (2^h) (h+2)) : n%2=0 := by
  have hm : 2≤2^h := by
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hh
    rw [show 1+k=k+1 by omega,Nat.pow_succ]
    have hp := one_le_pow_two k
    omega
  obtain ⟨a,b,ha,hab,hbn,hmin,hel,her⟩ := early_arcs rank n (by omega)
  have hwl := arc_width hw (lo:=a) (hi:=b) hbn (by omega)
  have hwr := arc_width hw (lo:=b) (hi:=a+n) (by omega) (by omega)
  by_cases hleft : 2^h≤b-a
  · obtain ⟨hpar,_,hs⟩ := dyadic_gap_saturation (liftRank rank n) h (b-a) a b hh rfl hleft hel hwl
    by_cases hright : 2^h≤a+n-b
    · obtain ⟨hpar',_,_⟩ := dyadic_gap_saturation (liftRank rank n) h (a+n-b) b (a+n) hh rfl hright her hwr
      omega
    · exfalso
      have hreach : CycleReach rank n (2^h) ((b-1)%n) (a%n) := by
        refine ⟨b-1,a+n,rfl,Nat.add_mod_right a n,by omega,by omega,?_⟩
        refine ⟨⟨by omega,by omega⟩,?_⟩
        intro x _ _
        simpa [liftRank,Nat.add_mod_right] using hmin x
      apply saturated_cycle_extra hw hbn (v:=b-1) ⟨by omega,by omega⟩ hs
        (e:=a%n) ?_ (Nat.mod_lt _ (by omega)) hreach
      intro w hw₁ hw₂ hr heq
      have hwa := mod_inj_short n w a (by omega) (by omega) heq
      have hdist := hr.1
      omega
  · have hright : 2^h≤a+n-b := by omega
    obtain ⟨_,hs,_⟩ := dyadic_gap_saturation (liftRank rank n) h (a+n-b) b (a+n) hh rfl hright her hwr
    have hreach : CycleReach rank n (2^h) ((b+1)%n) (a%n) := by
      refine ⟨b+1,a,rfl,rfl,by omega,by omega,?_⟩
      refine ⟨⟨by omega,by omega⟩,?_⟩
      intro x _ _
      exact hmin x
    exfalso
    apply saturated_cycle_extra hw (lo:=b) (hi:=a+n) (by omega) (v:=b+1)
      ⟨by omega,by omega⟩ hs (e:=a%n) ?_ (Nat.mod_lt _ (by omega)) hreach
    intro w hw₁ hw₂ hr heq
    have heq' : w%n=(a+n)%n := by simpa [Nat.add_mod_right] using heq
    have hwa := mod_inj_short n w (a+n) (by omega) (by omega) heq'
    have hdist := hr.1
    omega

#print axioms strict_cycle_lower
#print axioms dyadic_cycle_parity
end CycleLower121
