import PunctureCodes132
import TerminalBridge42
import CountTerminal132
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

/-! From actual endpoint containment to the literal pair alphabet and forbidden
mask targets. This removes the need to assume a matching or a tensor rank at
the terminal. The count checker uses all thirteen pairs and their exact total. -/
namespace DavenportPuncturePair132
open DavenportExact42 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19
open DavenportCoefficient117 DavenportCharacter117 DavenportAtomCubic117 DavenportLiteralCoefficient117
open DavenportPunctureBridge132 DavenportPunctureCodes132 DavenportCountTerminal132

abbrev Codes := List Nat
abbrev Domains := Fin 12→List V

theorem canonical_key (xs : List CRTVec) (hc : Canonical 4 xs) (x : CRTVec) (hx : x∈xs) :
    encodeBin x.1∈keys 4 := by
  have h := (canonical_partition 4 (Or.inl rfl) xs hc).mem_iff.mp hx
  obtain ⟨f,hf,hx'⟩ := List.mem_flatten.mp h
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hf
  rwa [(fiber_mem xs b x).mp hx' |>.2]

theorem actual_key (xs : List CRTVec) (hc : Canonical 4 xs) (x : CRTVec) (hx : x∈xs) :
    ∃ i : Fin 12, x.1=decodeBin (key i) ∧ x∈fiber xs (key i) := by
  have hb := canonical_key xs hc x hx
  rw [keys_eq] at hb
  obtain ⟨i,hi,he⟩ := List.mem_map.mp hb
  have hf := (fiber_mem xs (key i) x).mpr ⟨hx,he.symm⟩
  exact ⟨i,fiber_bin _ _ _ hf,hf⟩

theorem pair_bin_eq (x y : CRTVec) (h : (blockSumCRT [x,y]).1=fun _=>0) : x.1=y.1 := by
  funext k
  have hk := congrArg Fin.val (congrFun h k)
  change ((x.1 k).val+(y.1 k).val)%2=0 at hk
  apply Fin.ext
  have h1 := (x.1 k).isLt
  have h2 := (y.1 k).isLt
  omega

theorem pair_odd_eq (x y : CRTVec) : (blockSumCRT [x,y]).2=addV x.2 y.2 := by
  funext k; apply Fin.ext
  rfl

theorem pair_in_alphabet (xs : List CRTVec) (hc : Canonical 4 xs) (q : List CRTVec)
    (hq : q.length=2) (hb : (blockSumCRT q).1=fun _=>0) (hm : ∀ x∈q,x∈xs)
    (ds : Domains) (D : Codes)
    (hend : ∀ i z,(decodeBin (key i),z)∈fiber xs (key i)→z∈ds i)
    (hD : ∀ i a b,a∈ds i→b∈ds i→encodeV (addV a b)∈D) : encodeV (blockSumCRT q).2∈D := by
  cases q with
  | nil => simp at hq
  | cons x q =>
    cases q with
    | nil => simp at hq
    | cons y q =>
      have he : q=[] := by apply List.length_eq_zero_iff.mp; simp only [List.length_cons] at hq; omega
      subst q
      have hx := hm x (by simp)
      have hy := hm y (by simp)
      obtain ⟨i,hix,hfx⟩ := actual_key xs hc x hx
      have hyb : y.1=decodeBin (key i) := (pair_bin_eq x y hb).symm.trans hix
      have hfy : y∈fiber xs (key i) := (fiber_mem _ _ _).mpr ⟨hy,by rw [hyb,encode_decode]⟩
      have h1 : (decodeBin (key i),x.2)∈fiber xs (key i) := by rw [←hix]; exact hfx
      have h2 : (decodeBin (key i),y.2)∈fiber xs (key i) := by rw [←hyb]; exact hfy
      rw [pair_odd_eq]
      exact hD i _ _ (hend i _ h1) (hend i _ h2)

def pairCodes (ps : List CRTVec) : Codes := ps.map (fun x=>encodeV x.2)

theorem digit_encodeV (v : V) (k : Fin 4) : digit (encodeV v) k.val=(v k).val :=
  congrArg Fin.val (congrFun (decode_encodeV v) k)

theorem digitSum_pairCodes (ps : List CRTVec) (k : Fin 4) : digitSum (pairCodes ps) k.val=(oddSum ps k).val := by
  unfold digitSum pairCodes oddSum blockSum coordSum
  simp only [List.map_map,Function.comp_def,digit_encodeV]

theorem sumCode_pairCodes (ps : List CRTVec) : sumCode (pairCodes ps)=encodeV (oddSum ps) := by
  have h0 := digitSum_pairCodes ps 0
  have h1 := digitSum_pairCodes ps 1
  have h2 := digitSum_pairCodes ps 2
  have h3 := digitSum_pairCodes ps 3
  change digitSum (pairCodes ps) 0=(oddSum ps 0).val at h0
  change digitSum (pairCodes ps) 1=(oddSum ps 1).val at h1
  change digitSum (pairCodes ps) 2=(oddSum ps 2).val at h2
  change digitSum (pairCodes ps) 3=(oddSum ps 3).val at h3
  unfold sumCode encodeV
  rw [h0,h1,h2,h3]

theorem sumV_blockSum (ls : List V) : sumV ls=blockSum (by decide : 0<5) ls := by
  funext k; apply Fin.ext
  induction ls with
  | nil => rfl
  | cons x ls ih =>
    change ((x k).val+(sumV ls k).val)%5 = ((x k).val+coordSum ls k)%5
    rw [ih]
    change ((x k).val+coordSum ls k%5)%5=((x k).val+coordSum ls k)%5
    omega

theorem negativeOddSum_eq (ys : List CRTVec) : negativeOddSum ys=neg5 (oddSum ys) := by
  unfold negativeOddSum
  rw [sumV_blockSum]
  funext k; apply Fin.ext
  have h := (oddSum ys k).isLt
  change (0+5-(oddSum ys k).val)%5=(5-(oddSum ys k).val)%5
  rfl

def badCodes (ys : Fin 12→V) : Codes := masks.map (fun u=>encodeV (negativeOddSum (selectedList ys u)))

theorem mask_bad_target (ps : List CRTVec) (ys : Fin 12→V) (u : C)
    (ha : atomCRT (ps++singletonList ys)) (hp : ∀ x∈ps,x.1=fun _=>0) :
    badPairTarget ps (singletonList ys) (negativeOddSum (selectedList ys u)) := by
  by_cases h0 : selectedList ys u=[]
  · left; rw [h0]; rfl
  by_cases h1 : selectedList ys u=singletonList ys
  · right; left
    rw [h1,negativeOddSum_eq]
    exact (singleton_total ps _ ha hp).2.symm
  · right; right
    exact ⟨selectedList ys u,selected_sublist ys u,h0,h1,selected_binary_zero ys u,Or.inl (negativeOddSum_eq _)⟩

theorem safe_pair_codes (ps : List CRTVec) (ys : Fin 12→V)
    (ha : atomCRT (ps++singletonList ys)) (hp : ∀ x∈ps,x.1=fun _=>0) (hy : singletonList ys≠[])
    (bad : Codes) (hbad : ∀ a∈bad,a∈badCodes ys) : Safe bad (pairCodes ps) := by
  intro u hu hn hlt hsum
  obtain ⟨v,hv,rfl⟩ := List.sublist_map_iff.mp hu
  have hne : v≠[] := by intro h; exact hn (by simp [h])
  have hl : v.length<ps.length := by simpa [pairCodes] using hlt
  have hm := hbad _ hsum
  change sumCode (pairCodes v)∈badCodes ys at hm
  rw [sumCode_pairCodes] at hm
  obtain ⟨mask,hmask,he⟩ := List.mem_map.mp hm
  have hvect : negativeOddSum (selectedList ys mask)=oddSum v := by
    have H := congrArg decodeV he
    simpa only [decode_encodeV] using H
  have htarget := mask_bad_target ps ys mask ha hp
  rw [hvect] at htarget
  exact proper_pair_avoids_targets ps _ v ha hp hy hv hne hl htarget

/-- All thirteen actual pair occurrences have a certified enlarged alphabet,
exact total, and avoidance of every certified mask target. -/
theorem canonical_count_exclusion (xs : List CRTVec) (ys : B→V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys b)∈fiber xs b)
    (ds : Domains) (D bad : Codes) (S : Nat) (qs : List (List Nat))
    (hend : ∀ i z,(decodeBin (key i),z)∈fiber xs (key i)→z∈ds i)
    (hD : ∀ i a b,a∈ds i→b∈ds i→encodeV (addV a b)∈D)
    (hbad : ∀ a∈bad,a∈badCodes (fun i=>ys (key i)))
    (hS : encodeV (negativeOddSum (singletonList (fun i=>ys (key i))))=S)
    (hn : D.Nodup) (h0 : 0∈bad) (hcheck : checkCover D S bad qs=true) : False := by
  obtain ⟨blocks,hcount,hperm,hpair,hatom⟩ := compress_canonical_chosen 4 (Or.inl rfl) xs hc ha hl ys hchoose
  let ps := blocks.map blockSumCRT
  let yy : Fin 12→V := fun i=>ys (key i)
  rw [singletons_eq] at hatom
  have hp : ∀ x∈ps,x.1=fun _=>0 := by
    intro x hx
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx
    exact (hpair q hq).2
  have hlen : ps.length=13 := by simp [ps]; omega
  have hy : singletonList yy≠[] := by intro h; have H := congrArg List.length h; simp [singletonList,idxs] at H
  apply checkCover_sound D (pairCodes ps) bad S qs hcheck hn h0 (by simpa [pairCodes] using hlen)
  · intro a ha'
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha'
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx
    apply pair_in_alphabet xs hc q (hpair q hq).1 (hpair q hq).2 _ ds D hend hD
    intro x hx
    apply hperm.mem_iff.mpr
    exact List.mem_append_left _ (List.mem_flatten.mpr ⟨q,hq,hx⟩)
  · rw [sumCode_pairCodes,(singleton_total ps _ hatom hp).2,←negativeOddSum_eq]
    exact hS
  · exact safe_pair_codes ps yy hatom hp hy bad hbad

#print axioms pair_bin_eq
#print axioms pair_odd_eq
#print axioms sumCode_pairCodes
#print axioms negativeOddSum_eq
#print axioms canonical_count_exclusion
end DavenportPuncturePair132
