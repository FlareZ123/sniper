
import LuckyFactor43
set_option linter.unusedSimpArgs false
namespace LuckyLeading43
open LuckyCanonical43 LuckyPath43 LuckyFactor43 LuckyReduction43 LuckyNecessity43
open LuckyGap43 (Color Reach)
open Mark

theorem dyck_start {w : Word} (hd : Dyck w) (hp : 0<numL w) :
    ∃ t, w=L::t := by
  cases hd with
  | nil => simp [numL] at hp
  | node a b ha hb => exact ⟨a++X::b,rfl⟩

theorem dyck_one {w : Word} (hd : Dyck w) (h1 : numL w=1) :
    w=[L,X] := by
  cases hd with
  | nil => simp [numL] at h1
  | node a b ha hb =>
    simp [numL,numL_append] at h1
    have ha0 := dyck_zero ha (by omega)
    have hb0 := dyck_zero hb (by omega)
    simp [ha0,hb0]

theorem start_positive (f : Factors) (n : Nat) (hd : Dyck (f 0))
    {t : Word} (h : join f 0 n=L::t) : 0<numL (f 0) := by
  by_cases hz : numL (f 0)=0
  · have he := dyck_zero hd hz
    cases n <;> simp [join,he] at h
  · omega

theorem preJoin_empty_run (f : Factors) (a n : Nat)
    (h : ∀ i, a≤i → i<a+n → f i=[]) :
    preJoin f a n=List.replicate n X := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih =>
    rw [preJoin,h a (by omega) (by omega)]
    simp only [List.nil_append,List.singleton_append,List.replicate_succ]
    rw [ih (a+1) (fun i hi hj => h i (by omega) (by omega))]

theorem leading_prefix (f : Factors) (n r : Nat)
    (hd : ∀ i, Dyck (f i)) (h0 : numL (f 0)=1)
    (hr : FirstAt (fun i => numL (f i)) r) (hrn : r≤n) :
    ∃ t, join f 0 n=L::(List.replicate (r+1) X++L::t) := by
  have hrp := hr.1
  have hf0 := dyck_one (hd 0) h0
  have hpre : preJoin f 0 r=L::List.replicate (r+1) X := by
    have hre : r=(r-1)+1 := by omega
    rw [hre,preJoin,hf0]
    rw [preJoin_empty_run f 1 (r-1)]
    · simp [List.replicate_succ]
    · intro i hi hj
      exact dyck_zero (hd i) (hr.2.2 i (by omega) (by omega))
  obtain ⟨t,ht⟩ := dyck_start (hd r) hr.2.1
  rw [show n=r+(n-r) by omega,join_split]
  simp only [Nat.zero_add]
  rw [hpre,join_tail,ht]
  exact ⟨t++tailJoin f r (n-r),by simp [List.append_assoc]⟩

theorem join_zero_numL (f : Factors) (a n : Nat)
    (h : ∀ i, a≤i → i≤a+n → numL (f i)=0) :
    numL (join f a n)=0 := by
  induction n generalizing a with
  | zero => exact h a (by omega) (by omega)
  | succ n ih =>
    simp only [join,numL_append,numL]
    rw [h a (by omega) (by omega),ih (a+1) (fun i hi hj => h i (by omega) (by omega))]

theorem replicate_gap_unique (m r : Nat) (t u : Word)
    (h : List.replicate m X++L::t=List.replicate r X++L::u) :
    m=r := by
  induction m generalizing r with
  | zero =>
    cases r
    · rfl
    · simp [List.replicate_succ] at h
  | succ m ih =>
    cases r with
    | zero => simp [List.replicate_succ] at h
    | succ r =>
      simp only [List.replicate_succ,List.cons_append,List.cons.injEq,true_and] at h
      rw [ih r h]

theorem numL_replicateX (m : Nat) : numL (List.replicate m X)=0 := by
  induction m with
  | zero => rfl
  | succ m ih => simp [List.replicate_succ,numL,ih]

theorem leading_prefix_converse (f : Factors) (n m : Nat) (t : Word)
    (hd : ∀ i, Dyck (f i)) (hm : 2≤m)
    (h : join f 0 n=L::(List.replicate m X++L::t)) :
    numL (f 0)=1 ∧ FirstAt (fun i => numL (f i)) (m-1) := by
  have hp := start_positive f n (hd 0) h
  have h0 : numL (f 0)=1 := by
    by_cases hbig : 2≤numL (f 0)
    · have hlen := dyck_length (hd 0)
      have hlen' : 3≤(f 0).length := by omega
      have ht : (f 0).take 3=[L,X,X] := by
        have htake := congrArg (List.take 3) h
        rw [join_tail,List.take_append_of_le_length hlen'] at htake
        have hm' : m=(m-2)+2 := by omega
        rw [hm',show m-2+2=(m-2+1)+1 by omega] at htake
        simpa [List.replicate_succ] using htake
      have hsplit : f 0=[L,X,X]++(f 0).drop 3 := by
        rw [← ht,List.take_append_drop]
      have hneg := dyck_prefix_nonnegative (hd 0) [L,X,X] ((f 0).drop 3) hsplit
      have hh : height [L,X,X] = -1 := by decide
      omega
    · omega
  have hsome : ∃ i, 0<i ∧ i≤n ∧ 0<numL (f i) := by
    classical
    by_cases hex : ∃ i, 0<i ∧ i≤n ∧ 0<numL (f i)
    · exact hex
    · have hnum : numL (join f 0 n)=1 := by
        cases n with
        | zero => simpa [join] using h0
        | succ n =>
          simp only [join,numL_append,numL,h0]
          rw [join_zero_numL f 1 n (fun i hi hj => by
            by_cases hz : numL (f i)=0
            · exact hz
            · exact False.elim (hex ⟨i,by omega,by omega,by omega⟩))]
      have hrep : numL (List.replicate m X)=0 := numL_replicateX m
      rw [h] at hnum
      simp [numL,numL_append,hrep] at hnum
  obtain ⟨i,hi,hin,hip⟩ := hsome
  obtain ⟨r,hri,hr⟩ := first_at_exists (fun j => numL (f j)) hi hip
  obtain ⟨u,hu⟩ := leading_prefix f n r hd h0 hr (by omega)
  have he := h.symm.trans hu
  simp only [List.cons.injEq,true_and] at he
  have hm' := replicate_gap_unique m (r+1) t u he
  rw [show m-1=r by omega]
  exact ⟨h0,hr⟩

-- Lift a projected gap to an exact colored gap.
theorem proj_gap_lift (w : CWord) (m : Nat) (t : Word)
    (h : proj w=List.replicate m X++L::t) :
    ∃ xs tail, w=xs++Color.L::tail ∧ xs.length=m ∧ Color.L∉xs := by
  induction m generalizing w with
  | zero =>
    cases w with
    | nil => simp [proj] at h
    | cons c w =>
      cases c <;> simp [proj,mark] at h
      exact ⟨[],w,rfl,rfl,by simp⟩
  | succ m ih =>
    cases w with
    | nil => simp [proj,List.replicate_succ] at h
    | cons c w =>
      have he : mark c=X ∧ proj w=List.replicate m X++L::t := by
        simpa [proj,List.replicate_succ] using h
      obtain ⟨xs,tail,hw,hx,hn⟩ := ih w he.2
      refine ⟨c::xs,tail,by simp [hw],by simp [hx],?_⟩
      cases c <;> simp [mark,hn] at he ⊢

theorem proj_leading_lift (w : CWord) (m : Nat) (t : Word)
    (h : proj w=L::(List.replicate m X++L::t)) :
    ∃ xs tail, w=Color.L::(xs++Color.L::tail) ∧ xs.length=m ∧ Color.L∉xs := by
  cases w with
  | nil => simp [proj] at h
  | cons c w =>
    have he : mark c=L ∧ proj w=List.replicate m X++L::t := by
      simpa [proj] using h
    have hc : c=Color.L := by cases c <;> simp [mark] at he ⊢
    subst c
    obtain ⟨xs,tail,hw,hx,hn⟩ := proj_gap_lift w m t he.2
    exact ⟨xs,tail,by rw [hw],hx,hn⟩

theorem proj_nonL (xs : CWord) (hn : Color.L∉xs) :
    proj xs=List.replicate xs.length X := by
  induction xs with
  | nil => rfl
  | cons c xs ih =>
    simp at hn
    have hh := ih hn.2
    cases c <;> simp [proj,mark,List.replicate_succ] at hn hh ⊢ <;> exact hh

-- New even leading gaps in a B step cannot contain its newly
-- inserted H pair, by the already verified leading-gap theorem.
-- Thus the complete prefix through the second L preceded insertion
-- and exists unchanged in the old projection.
theorem leading_B_stable (pre mid suf : CWord) (m : Nat) (t : Word)
    (hnew : Reach (pre++[Color.U]++mid++[Color.H,Color.H]++suf))
    (hm : m%2=0)
    (hproj : proj (pre++[Color.U]++mid++[Color.H,Color.H]++suf)
      =L::(List.replicate m X++L::t)) :
    ∃ u, proj (pre++[Color.H]++mid++suf)=L::(List.replicate m X++L::u) := by
  obtain ⟨xs,tail,hw,hx,hn⟩ := proj_leading_lift _ m t hproj
  have hh : Color.H∉xs := LuckyGap43.even_leading_gap (by simpa only [hw] using hnew) hn (by rwa [hx])
  let p : CWord := Color.L::(xs++[Color.L])
  let a : CWord := pre++[Color.U]++mid
  have hp : Color.H∉p := by simp [p,hh]
  have h : a++([Color.H,Color.H]++suf)=p++tail := by
    simpa [p,a,List.append_assoc] using hw
  have hlen : p.length≤a.length := by
    by_cases hl : a.length<p.length
    · obtain ⟨v,hpv,hv⟩ := split_append_left p tail a ([Color.H,Color.H]++suf) h.symm (by omega)
      have hvn : v≠[] := by
        intro he
        rw [he,List.append_nil] at hpv
        rw [hpv] at hl
        omega
      cases v with
      | nil => contradiction
      | cons c v =>
        simp only [List.singleton_append,List.cons_append,List.cons.injEq] at hv
        have hc : Color.H=c := hv.1
        subst c
        rw [hpv] at hp
        simp at hp
    · omega
  obtain ⟨v,hav,hvt⟩ := split_append_left a ([Color.H,Color.H]++suf) p tail h hlen
  have hpa : proj a=proj p++proj v := by rw [hav,proj_append]
  have hpp : proj p=L::(List.replicate m X++[L]) := by
    have hxs := proj_nonL xs hn
    rw [hx] at hxs
    simp [p,proj,mark] at hxs ⊢
    exact hxs
  have hae : proj (pre++[Color.H]++mid)=proj a := by
    simp [a,proj,mark]
  rw [proj_append,hae,hpa,hpp]
  exact ⟨proj v++proj suf,by simp [List.append_assoc]⟩

theorem firstOddStable_B {f g : Factors} {n : Nat}
    (hdf : ∀ i, Dyck (f i)) (hdg : ∀ i, Dyck (g i))
    (hsg : ∀ i, n+2<i → numL (g i)=0)
    (pre mid suf : CWord)
    (hnew : Reach (pre++[Color.U]++mid++[Color.H,Color.H]++suf))
    (hf : proj (pre++[Color.H]++mid++suf)=join f 0 n)
    (hg : proj (pre++[Color.U]++mid++[Color.H,Color.H]++suf)=join g 0 (n+2)) :
    FirstOddStable (fun i => numL (f i)) (fun i => numL (g i)) := by
  intro r h0 hr hro
  have hrb : r≤n+2 := by
    by_cases h : n+2<r
    · have hz := hsg r h
      have hp : 0<numL (g r) := hr.2.1
      omega
    · omega
  obtain ⟨t,ht⟩ := leading_prefix g (n+2) r hdg h0 hr hrb
  have hnewproj := hg.trans ht
  obtain ⟨u,hu⟩ := leading_B_stable pre mid suf (r+1) t hnew (by omega) hnewproj
  have hres := leading_prefix_converse f n (r+1) u hdf (by have hp := hr.1; omega) (hf.symm.trans hu)
  rwa [show r+1-1=r by omega] at hres

#print axioms firstOddStable_B
end LuckyLeading43
