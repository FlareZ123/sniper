import Std

namespace SameLane8
abbrev W := List Nat

def Digit (K d : Nat) : Prop := 0 < d ∧ d < K

def Good (K : Nat) (w : W) : Prop := ∀ d ∈ w, Digit K d

def ones (f : Nat) : W := List.replicate f 1

theorem ones_succ_right (f : Nat) : ones (f+1) = ones f ++ [1] := by
  induction f with
  | zero => rfl
  | succ f ih =>
    change 1 :: ones (f+1) = 1 :: (ones f ++ [1])
    rw [ih]

theorem good_append (K : Nat) (x y : W) : Good K (x++y) ↔ Good K x ∧ Good K y := by
  simp [Good, List.mem_append, or_imp, forall_and]

inductive Step (K : Nat) : W → W → Prop where
| merge (l r : W) (a b : Nat) : Digit K a → Digit K b → a+b<K →
    Step K (l++a::b::r) (l++(a+b)::r)
| exact (l r : W) (a b : Nat) : Digit K a → Digit K b → a+b=K →
    Step K (l++a::b::r) (l++1::r)
| carry (l r : W) (a b : Nat) : Digit K a → Digit K b → K<a+b →
    Step K (l++a::b::r) (l++(a+b-K)::1::r)

inductive Reach (K : Nat) : W → W → Prop where
| refl (w : W) : Reach K w w
| step {x y z : W} : Step K x y → Reach K y z → Reach K x z

theorem reach_trans {K : Nat} {x y z : W} (h : Reach K x y) (g : Reach K y z) : Reach K x z := by
  induction h with
  | refl => exact g
  | step a _ ih => exact Reach.step a (ih g)

theorem step_ctx {K : Nat} {x y : W} (h : Step K x y) (l r : W) : Step K (l++x++r) (l++y++r) := by
  cases h with
  | merge l' r' a b ha hb hs =>
    simpa [List.append_assoc] using Step.merge (l++l') (r'++r) a b ha hb hs
  | exact l' r' a b ha hb hs =>
    simpa [List.append_assoc] using Step.exact (l++l') (r'++r) a b ha hb hs
  | carry l' r' a b ha hb hs =>
    simpa [List.append_assoc] using Step.carry (l++l') (r'++r) a b ha hb hs

theorem reach_ctx {K : Nat} {x y : W} (h : Reach K x y) (l r : W) : Reach K (l++x++r) (l++y++r) := by
  induction h with
  | refl => exact Reach.refl _
  | step a _ ih => exact Reach.step (step_ctx a l r) ih

theorem good_step {K : Nat} {x y : W} (h : Step K x y) (hg : Good K x) : Good K y := by
  cases h with
  | merge l r a b ha hb hs =>
    rw [good_append] at hg ⊢
    refine ⟨hg.1, ?_⟩
    intro d hd
    simp only [List.mem_cons] at hd
    rcases hd with rfl | hd
    · unfold Digit at *; omega
    · exact hg.2 d (by simp [hd])
  | exact l r a b ha hb hs =>
    rw [good_append] at hg ⊢
    refine ⟨hg.1, ?_⟩
    intro d hd
    simp only [List.mem_cons] at hd
    rcases hd with rfl | hd
    · unfold Digit at *; omega
    · exact hg.2 d (by simp [hd])
  | carry l r a b ha hb hs =>
    rw [good_append] at hg ⊢
    refine ⟨hg.1, ?_⟩
    intro d hd
    simp only [List.mem_cons] at hd
    rcases hd with rfl | rfl | hd
    · unfold Digit at *; omega
    · unfold Digit at *; omega
    · exact hg.2 d (by simp [hd])

theorem good_reach {K : Nat} {x y : W} (h : Reach K x y) (hg : Good K x) : Good K y := by
  induction h with
  | refl => exact hg
  | step a _ ih => exact ih (good_step a hg)

-- The exact one-group constructive lemma.  Its output is t followed by f units.
theorem collapse (K : Nat) (hK : 2 ≤ K) (w : W) (t f h : Nat)
    (hg : Good K w) (ht : Digit K t)
    (hm : w.sum = t + K*f + (K-1)*h) : Reach K w (t :: ones f) := by
  have ht0 := ht.1
  have htK := ht.2
  cases hr : w.reverse with
  | nil =>
    have he := congrArg List.reverse hr
    simp at he
    subst w
    simp at hm
    omega
  | cons b tail =>
    cases htail : tail with
    | nil =>
      have hw : w = [b] := by
        have he := congrArg List.reverse hr
        simpa [htail] using he
      have hb : Digit K b := hg b (by simp [hw])
      simp [hw] at hm
      have hf0 : f = 0 := by
        by_cases hf : f=0
        · exact hf
        have hf1 : 1 ≤ f := by omega
        have hmul : K ≤ K*f := by simpa using Nat.mul_le_mul_left K hf1
        have hbK := hb.2
        omega
      have hh0 : h = 0 := by
        by_cases hh : h=0
        · exact hh
        have hh1 : 1 ≤ h := by omega
        have hmul : K-1 ≤ (K-1)*h := by simpa using Nat.mul_le_mul_left (K-1) hh1
        have hbK := hb.2
        omega
      have hbt : b = t := by simp [hf0, hh0] at hm; exact hm
      simp [hw, hf0, hbt, ones]
      exact Reach.refl _
    | cons a xs =>
      have hw : w = xs.reverse ++ [a,b] := by
        have he := congrArg List.reverse hr
        simpa [htail, List.reverse_cons, List.append_assoc] using he
      let p := xs.reverse
      have hw' : w = p ++ [a,b] := hw
      have ha : Digit K a := hg a (by simp [hw'])
      have hb : Digit K b := hg b (by simp [hw'])
      have ha0 := ha.1; have haK := ha.2
      have hb0 := hb.1; have hbK := hb.2
      have hp : Good K p := (good_append K p [a,b]).mp (hw' ▸ hg) |>.1
      have hm' : p.sum + a + b = t + K*f + (K-1)*h := by
        rw [hw', List.sum_append] at hm
        simp at hm
        omega
      by_cases hlt : a+b<K
      · have hs : Step K w (p++[a+b]) := by
          rw [hw']
          exact Step.merge p [] a b ha hb hlt
        have hg' := good_step hs hg
        have hm'' : (p++[a+b]).sum = t + K*f + (K-1)*h := by
          simp [List.sum_append]; omega
        exact Reach.step hs (collapse K hK (p++[a+b]) t f h hg' ht hm'')
      · by_cases hf : 0 < f
        · have hf' : f = (f-1)+1 := by omega
          have hmul : K*f = K*(f-1)+K := by
            calc
              K*f = K*((f-1)+1) := congrArg (fun z => K*z) hf'
              _ = K*(f-1)+K := by simp [Nat.mul_add]
          by_cases he : a+b=K
          · have hs : Step K w (p++[1]) := by
              rw [hw']; exact Step.exact p [] a b ha hb he
            have hm'' : p.sum = t + K*(f-1) + (K-1)*h := by omega
            have rr := collapse K hK p t (f-1) h hp ht hm''
            have rrc := reach_ctx rr [] [1]
            have hone : ones (f-1) ++ [1] = ones f := by
              rw [← ones_succ_right]; congr 1; omega
            exact Reach.step hs (by simpa [hone] using rrc)
          · have hs : Step K w (p++[a+b-K,1]) := by
              rw [hw']; exact Step.carry p [] a b ha hb (by omega)
            have hg' : Good K (p++[a+b-K]) := by
              rw [good_append]; refine ⟨hp, ?_⟩
              intro d hd; simp at hd; subst d; unfold Digit; omega
            have hm'' : (p++[a+b-K]).sum = t + K*(f-1)+(K-1)*h := by
              simp [List.sum_append]; omega
            have rr := collapse K hK (p++[a+b-K]) t (f-1) h hg' ht hm''
            have rrc := reach_ctx rr [] [1]
            have hone : ones (f-1) ++ [1] = ones f := by
              rw [← ones_succ_right]; congr 1; omega
            exact Reach.step hs (by simpa [List.append_assoc, hone] using rrc)
        · have hf0 : f=0 := by omega
          have hh : 0<h := by
            by_cases hh0 : h=0
            · simp [hf0, hh0] at hm'
              omega
            · omega
          have hh' : h=(h-1)+1 := by omega
          have hmul : (K-1)*h = (K-1)*(h-1)+(K-1) := by
            calc
              (K-1)*h = (K-1)*((h-1)+1) := congrArg (fun z => (K-1)*z) hh'
              _ = (K-1)*(h-1)+(K-1) := by simp [Nat.mul_add]
          by_cases he : a+b=K
          · have hs : Step K w (p++[1]) := by
              rw [hw']; exact Step.exact p [] a b ha hb he
            have hm'' : (p++[1]).sum = t + K*f + (K-1)*(h-1) := by
              simp [List.sum_append]; omega
            exact Reach.step hs (collapse K hK (p++[1]) t f (h-1) (good_step hs hg) ht hm'')
          · let d := a+b-K
            have hd : Digit K d := by unfold Digit d; omega
            have h1 : Digit K 1 := by unfold Digit; omega
            have hs : Step K w (p++[d,1]) := by
              rw [hw']; exact Step.carry p [] a b ha hb (by omega)
            have hs' : Step K (p++[d,1]) (p++[d+1]) := Step.merge p [] d 1 hd h1 (by unfold d; omega)
            have hm'' : (p++[d+1]).sum = t + K*f + (K-1)*(h-1) := by
              simp [List.sum_append, d]; omega
            exact Reach.step hs (Reach.step hs' (collapse K hK (p++[d+1]) t f (h-1) (good_step hs' (good_step hs hg)) ht hm''))
termination_by w.length
decreasing_by all_goals simp [hw', p]

-- A prefix-collapse certificate.  Each step freezes its first output digit;
-- its emitted ones stay in front of the as-yet-unconsumed suffix.
def Cert (K : Nat) : W → W → Prop
| w, [] => w=[]
| w, t::ts => ∃ chunk rest : W, ∃ f h : Nat,
    w=chunk++rest ∧ Digit K t ∧ chunk.sum=t+K*f+(K-1)*h ∧ Cert K (ones f++rest) ts

theorem cert_refl {K : Nat} (w : W) (hg : Good K w) : Cert K w w := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    have ha := hg a (by simp)
    have hgood : Good K w := by intro d hd; exact hg d (by simp [hd])
    exact ⟨[a], w, 0, 0, rfl, ha, by simp, by simpa [ones] using ih hgood⟩

theorem cert_sound {K : Nat} (hK : 2≤K) {w v : W} (h : Cert K w v) (hg : Good K w) : Reach K w v := by
  induction v generalizing w with
  | nil =>
    change w=[] at h
    subst w; exact Reach.refl _
  | cons t ts ih =>
    obtain ⟨chunk,rest,f,k,hw,ht,hm,hh⟩ := h
    subst w
    have gg := (good_append K chunk rest).mp hg
    have rr := collapse K hK chunk t f k gg.1 ht hm
    have rr' : Reach K (chunk++rest) (t::(ones f++rest)) := by
      simpa using reach_ctx rr [] rest
    have hg' := good_reach rr' hg
    have hg'' : Good K (ones f++rest) := by
      intro d hd; exact hg' d (by simp [hd])
    have rr'' : Reach K (t::(ones f++rest)) (t::ts) := by
      simpa using reach_ctx (ih hh hg'') [t] []
    exact reach_trans rr' rr''


-- A one-letter replacement can be moved backwards through the first cut.
-- delta=0 for a no-carry merge and delta=1 for an exact carry.
theorem cert_back_one {K a b c delta : Nat} (hmass : a+b=c+(K-1)*delta)
    {l r v : W} (hC : Cert K (l++c::r) v) : Cert K (l++a::b::r) v := by
  induction v generalizing l r with
  | nil =>
    change l++c::r=[] at hC
    simp at hC
  | cons t ts ih =>
    obtain ⟨chunk,rest,f,k,hw,ht,hm,hh⟩ := hC
    rcases List.append_eq_append_iff.mp hw with ⟨p,hp,hr⟩ | ⟨p,hp,hr⟩
    · cases p with
      | nil =>
        simp at hp hr
        subst chunk rest
        exact ⟨l,a::b::r,f,k,rfl,ht,hm,ih hh⟩
      | cons d p =>
        simp at hr
        obtain ⟨hd,hr⟩ := hr
        subst d chunk r
        refine ⟨l++a::b::p,rest,f,k+delta,by simp [List.append_assoc],ht,?_,hh⟩
        simp [List.sum_append, Nat.mul_add] at hm ⊢
        omega
    · subst l rest
      refine ⟨chunk,p++a::b::r,f,k,by simp [List.append_assoc],ht,hm,?_⟩
      have hh' : Cert K ((ones f++p)++c::r) ts := by simpa [List.append_assoc] using hh
      simpa [List.append_assoc] using ih hh'

-- The only new case for two outputs is a first cut between d and its carry 1.
-- Absorb the whole input pair in the first chunk, increasing its emitted run
-- by one. The next residual word is literally unchanged.
theorem cert_back_two {K a b d : Nat} (hK : 2≤K) (hmass : a+b=d+K)
    {l r v : W} (hC : Cert K (l++d::1::r) v) : Cert K (l++a::b::r) v := by
  induction v generalizing l r with
  | nil =>
    change l++d::1::r=[] at hC
    simp at hC
  | cons t ts ih =>
    obtain ⟨chunk,rest,f,k,hw,ht,hm,hh⟩ := hC
    rcases List.append_eq_append_iff.mp hw with ⟨p,hp,hr⟩ | ⟨p,hp,hr⟩
    · cases p with
      | nil =>
        simp at hp hr
        subst chunk rest
        exact ⟨l,a::b::r,f,k,rfl,ht,hm,ih hh⟩
      | cons e p =>
        simp at hr
        obtain ⟨he,hr⟩ := hr
        subst e
        cases p with
        | nil =>
          simp at hr
          subst chunk rest
          refine ⟨l++[a,b],r,f+1,k,by simp [List.append_assoc],ht,?_,?_⟩
          · simp [List.sum_append, Nat.mul_add] at hm ⊢
            omega
          · simpa [ones_succ_right, List.append_assoc] using hh
        | cons e p =>
          simp at hr
          obtain ⟨he,hr⟩ := hr
          subst e chunk r
          refine ⟨l++a::b::p,rest,f,k+1,by simp [List.append_assoc],ht,?_,hh⟩
          simp [List.sum_append, Nat.mul_add] at hm ⊢
          omega
    · subst l rest
      refine ⟨chunk,p++a::b::r,f,k,by simp [List.append_assoc],ht,hm,?_⟩
      have hh' : Cert K ((ones f++p)++d::1::r) ts := by simpa [List.append_assoc] using hh
      simpa [List.append_assoc] using ih hh'

theorem cert_back_step {K : Nat} (hK : 2≤K) {x y v : W}
    (hs : Step K x y) (hC : Cert K y v) : Cert K x v := by
  cases hs with
  | merge l r a b ha hb hlt =>
    exact cert_back_one (delta:=0) (by simp) hC
  | exact l r a b ha hb he =>
    exact cert_back_one (delta:=1) (by simp; omega) hC
  | carry l r a b ha hb hlt =>
    exact cert_back_two hK (by omega) hC

theorem cert_complete {K : Nat} (hK : 2≤K) {w v : W} (hr : Reach K w v)
    (hg : Good K w) : Cert K w v := by
  induction hr with
  | refl => exact cert_refl _ hg
  | step hs _ ih => exact cert_back_step hK hs (ih (good_step hs hg))

theorem same_lane_iff_certificate {K : Nat} (hK : 2≤K) {w v : W} (hg : Good K w) :
    Reach K w v ↔ Cert K w v := ⟨fun h => cert_complete hK h hg, fun h => cert_sound hK h hg⟩

#print axioms collapse
#print axioms cert_back_one
#print axioms cert_back_two
#print axioms same_lane_iff_certificate


@[simp] theorem length_ones (n : Nat) : (ones n).length=n := by simp [ones]
@[simp] theorem sum_ones (n : Nat) : (ones n).sum=n := by simp [ones,List.sum_replicate_nat]
@[simp] theorem ones_append (a b : Nat) : ones a++ones b=ones (a+b) := by simp [ones]
@[simp] theorem ones_zero : ones 0=[] := rfl

def Compressed (K : Nat) : Nat → W → W → Prop
| p, w, [] => p=0 ∧ w=[]
| p, w, t::ts => ∃ chunk rest : W, ∃ u f h : Nat,
    w=chunk++rest ∧ u≤p ∧ (chunk≠[] → u=p) ∧ Digit K t ∧
    u+chunk.sum=t+K*f+(K-1)*h ∧ Compressed K (p-u+f) rest ts

theorem compressed_iff_certificate (K : Nat) (p : Nat) (w v : W) :
    Cert K (ones p++w) v ↔ Compressed K p w v := by
  induction v generalizing p w with
  | nil =>
    change ones p++w=[] ↔ p=0 ∧ w=[]
    simp [ones]
  | cons t ts ih =>
    constructor
    · intro hC
      obtain ⟨chunk,rest,f,k,hw,ht,hm,hh⟩ := hC
      rcases List.append_eq_append_iff.mp hw with ⟨a,ha,hr⟩ | ⟨b,hb,hr⟩
      · subst chunk w
        refine ⟨a,rest,p,f,k,rfl,Nat.le_refl _,fun _ => rfl,ht,?_,?_⟩
        · simpa [List.sum_append] using hm
        · simpa using (ih f rest).mp hh
      · have hb' : (ones p) = chunk++b := hb
        unfold ones at hb'
        obtain ⟨hpb,hchunk,hbword⟩ := List.replicate_eq_append_iff.mp hb'
        let u := chunk.length
        have hu : u≤p := by unfold u; omega
        have hchunk' : chunk=ones u := hchunk
        have hbword' : b=ones (p-u) := by
          change b=List.replicate (p-u) 1
          rw [hbword]
          congr 1
          unfold u; omega
        refine ⟨[],w,u,f,k,rfl,hu,by simp,ht,?_,?_⟩
        · have hs : chunk.sum=u := by rw [hchunk']; simp
          simpa [hs] using hm
        · apply (ih (p-u+f) w).mp
          rw [hr,hbword', ← List.append_assoc, ones_append] at hh
          simpa [Nat.add_comm] using hh
    · intro hC
      obtain ⟨chunk,rest,u,f,k,hw,hu,huc,ht,hm,hh⟩ := hC
      refine ⟨ones u++chunk,ones (p-u)++rest,f,k,?_,ht,?_,?_⟩
      · cases chunk with
        | nil =>
          simp at hw; subst w
          rw [List.append_nil, ← List.append_assoc, ones_append]
          have he : u+(p-u)=p := by omega
          rw [he]
        | cons d chunk =>
          have he : u=p := huc (by simp)
          subst u
          simp [hw, List.append_assoc]
      · simpa [List.sum_append] using hm
      · have hc := (ih (p-u+f) rest).mpr hh
        simpa [← List.append_assoc, Nat.add_comm] using hc

theorem step_length_le {K : Nat} {w v : W} (h : Step K w v) : v.length ≤ w.length := by
  cases h <;> simp

theorem reach_length_le {K : Nat} {w v : W} (h : Reach K w v) : v.length ≤ w.length := by
  induction h with
  | refl => exact Nat.le_refl _
  | step hs _ ih => exact Nat.le_trans ih (step_length_le hs)

theorem compressed_transition_length (K : Nat) (hK : 2≤K)
    (p u f h t : Nat) (chunk rest : W) (hu : u≤p) (hg : Good K chunk)
    (ht : Digit K t) (hm : u+chunk.sum=t+K*f+(K-1)*h) :
    1+(p-u+f)+rest.length ≤ p+(chunk++rest).length := by
  have hg1 : Good K (ones u) := by
    intro d hd
    have he : d=1 := by
      unfold ones at hd
      exact (List.mem_replicate.mp hd).2
    subst d; unfold Digit; omega
  have hc := collapse K hK (ones u++chunk) t f h
      ((good_append K (ones u) chunk).mpr ⟨hg1,hg⟩) ht (by simpa [List.sum_append] using hm)
  have hl := reach_length_le hc
  simp at hl ⊢
  omega

#print axioms compressed_iff_certificate
#print axioms compressed_transition_length
theorem same_lane_iff_compressed {K : Nat} (hK : 2≤K) {w v : W} (hg : Good K w) :
    Reach K w v ↔ Compressed K 0 w v := by
  rw [same_lane_iff_certificate hK hg]
  simpa using compressed_iff_certificate K 0 w v

#print axioms same_lane_iff_compressed
end SameLane8
