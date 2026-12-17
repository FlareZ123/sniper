import PunctureDual132
import AtomCubicClasses117
import CoverCompression19
open Lean.Grind
set_option maxRecDepth 10000
set_option maxHeartbeats 12000000

/-! Lift the proof-producing puncture rows to actual Family B occurrences.
Every replacement label is compressed from the same original indexed atom;
no full-rank or distinctness premise is imposed on the replacement. -/
namespace DavenportPunctureBridge132
open DavenportExact42 DavenportCoefficient117 DavenportCentered117
open DavenportCharacter117 DavenportAtomCubic117 DavenportLiteralCoefficient117
open DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19
abbrev R := DavenportPunctureDual132.Row

def replace (ys : Fin 12 → V) (g : Fin 12) (z : V) : Fin 12 → V :=
  fun i => if i=g then z else ys i

theorem selected_replace (ys : Fin 12 → V) (g : Fin 12) (z : V) (u : C)
    (h : selected u g=false) : selectedList (replace ys g z) u=selectedList ys u := by
  unfold selectedList
  apply List.map_congr_left
  intro i hi
  have hs := (List.mem_filter.mp hi).2
  have hne : i≠g := by
    intro e; subst i; rw [h] at hs; contradiction
  simp [replace,hne]

theorem selected255 : ∀ i : Fin 12, selected 255 i=true := by decide

def masks : List C := (List.range 256).map (BitVec.ofNat 8)
def unitV (i : Fin 4) : V := fun k => if k=i then 1 else 0
def probes : List V := zeroV :: (DavenportPunctureDual132.coords.map unitV ++
  DavenportPunctureDual132.coords.flatMap (fun i =>
    (DavenportPunctureDual132.coords.filter (fun j => decide (i<j))).map
      (fun j => addV (unitV i) (unitV j))))

def reflRow (S x : V) : R := ⟨[(1,x),(1,subV S x)],0⟩

def punctureRows (ys : Fin 12 → V) (g : Fin 12) (z : V) : List R :=
  ((masks.filter (fun u => !(selected u g))).map (fun u =>
    DavenportPunctureDual132.evalRow (negativeOddSum (selectedList ys u)) (if u=0 then 1 else 0))) ++
  (probes.map (fun v => let S := negativeOddSum (singletonList (replace ys g z));
    reflRow S (addV (halfV S) v)))

theorem rows_count (ys : Fin 12 → V) (g : Fin 12) (z : V) :
    (punctureRows ys g z).length=139 := by
  simp only [punctureRows,List.length_append,List.length_map]
  have h : ∀ g : Fin 12, (masks.filter (fun u => !(selected u g))).length=128 := by decide
  rw [h]
  decide

theorem product_eq (is : List (Fin 4)) (x : V) :
    DavenportPunctureDual132.product is x = product is x := by
  induction is with
  | nil => rfl
  | cons i is ih => simp only [DavenportPunctureDual132.product,product,ih]

theorem eval_eq (p : Poly) (x : V) : DavenportPunctureDual132.eval p x=eval p x := by
  induction p with
  | nil => rfl
  | cons m p ih => rcases m with ⟨a,is⟩; simp only [DavenportPunctureDual132.eval,eval,product_eq,ih]

theorem evalRow_holds (x : V) (b : F) (p : Poly) (h : eval p x=b) :
    DavenportPunctureDual132.Holds (DavenportPunctureDual132.evalRow x b) p := by
  simp [DavenportPunctureDual132.Holds,DavenportPunctureDual132.evalRow,
    DavenportPunctureDual132.applyTerms,eval_eq,Fin.one_mul,Fin.add_zero,h]

theorem reflRow_holds (S x : V) (p : Poly) (h : eval p (subV S x) = -eval p x) :
    DavenportPunctureDual132.Holds (reflRow S x) p := by
  simp only [DavenportPunctureDual132.Holds,reflRow,DavenportPunctureDual132.applyTerms,
    eval_eq,Fin.one_mul,Fin.add_zero,h]
  grind

theorem literal_rows_hold (ps : List CRTVec) (ys : Fin 12 → V) (g : Fin 12) (z : V)
    (ha : atomCRT (ps++singletonList (replace ys g z)))
    (hp : ∀ x∈ps, x.1=fun _=>0) (hlen : ps.length=13) :
    ∃ p : DavenportPunctureDual132.Poly, DavenportPunctureDual132.degreeLE 3 p ∧
      ∀ r∈punctureRows ys g z, DavenportPunctureDual132.Holds r p := by
  let ys' := replace ys g z
  have hne : singletonList ys' ≠ [] := by
    intro h
    have hh := congrArg List.length h
    simp [singletonList,idxs] at hh
  obtain ⟨p,hd,he,hi⟩ := atom_cubic_interpolation ps (singletonList ys') ha hp hlen hne
  refine ⟨p,hd,?_⟩
  intro r hr
  simp only [punctureRows,List.mem_append,List.mem_map] at hr
  rcases hr with ⟨u,hu,rfl⟩ | ⟨v,hv,rfl⟩
  · have hs : selected u g=false := by
      have hh := (List.mem_filter.mp hu).2
      cases h : selected u g <;> simp [h] at hh ⊢
    have hnot : u≠255 := by intro h; subst u; rw [selected255] at hs; contradiction
    have H := hi (selectedList ys' u) (selected_sublist ys' u) (selected_binary_zero ys' u)
    simp only [selected_empty,selected_full,if_neg hnot] at H
    have hrepl : selectedList ys' u=selectedList ys u := selected_replace ys g z u hs
    rw [hrepl] at H
    exact evalRow_holds _ _ _ H
  · apply reflRow_holds
    rw [he,he,full_hit ps (singletonList ys') ha]
    exact coeff13_odd _ (by simpa using hlen) _

-- The literal binary keys and eight free mask bits are not independently
-- chosen conventions: the canonical compression uses precisely these columns.
def key (i : Fin 12) : B := BitVec.ofNat 4 (i.val+4)

theorem key_inj : ∀ i j : Fin 12, key i=key j → i=j := by decide
theorem key_bin : ∀ i : Fin 12, ∀ k : Fin 4, bin i k=decodeBin (key i) k := by decide
theorem keys_eq : keys 4=idxs.map key := by decide
theorem key_mem : ∀ i : Fin 12, key i∈keys 4 := by decide

theorem singletons_eq (ys : B → V) :
    canonicalSingletons 4 ys=singletonList (fun i => ys (key i)) := by
  simp only [canonicalSingletons,keys_eq,List.map_map,singletonList]
  apply List.map_congr_left
  intro i hi
  have hb : bin i=decodeBin (key i) := funext (key_bin i)
  simp [hb]

def replaceB (ys : B → V) (g : Fin 12) (z : V) : B → V :=
  fun b => if b=key g then z else ys b

theorem replace_keys (ys : B → V) (g : Fin 12) (z : V) :
    (fun i => replaceB ys g z (key i))=replace (fun i => ys (key i)) g z := by
  funext i
  by_cases h : i=g
  · simp [replaceB,replace,h]
  · have hh : key i≠key g := fun h' => h (key_inj i g h')
    simp [replaceB,replace,h,hh]

/-- Every actual endpoint survives every sound dual check. The replacement
compression can have arbitrary tensor rank and arbitrary row multiplicities. -/
theorem canonical_endpoint_rows (xs : List CRTVec) (ys : B → V) (g : Fin 12) (z : V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys b)∈fiber xs b)
    (hz : (decodeBin (key g),z)∈fiber xs (key g)) :
    ∃ p : DavenportPunctureDual132.Poly, DavenportPunctureDual132.degreeLE 3 p ∧
      ∀ r∈punctureRows (fun i => ys (key i)) g z, DavenportPunctureDual132.Holds r p := by
  have hchoose' : ∀ b∈keys 4,(decodeBin b,replaceB ys g z b)∈fiber xs b := by
    intro b hb
    by_cases h : b=key g
    · subst b; simpa [replaceB] using hz
    · simpa [replaceB,h] using hchoose b hb
  obtain ⟨ps,hcount,hperm,hpair,hatom⟩ :=
    compress_canonical_chosen 4 (Or.inl rfl) xs hc ha hl (replaceB ys g z) hchoose'
  have hn : ps.length=13 := by omega
  rw [singletons_eq,replace_keys] at hatom
  apply literal_rows_hold (ps.map blockSumCRT) _ g z hatom
  · intro x hx
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx
    exact (hpair q hq).2
  · simpa using hn

theorem canonical_endpoint_not_rejected (xs : List CRTVec) (ys : B → V) (g : Fin 12) (z : V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys b)∈fiber xs b)
    (hz : (decodeBin (key g),z)∈fiber xs (key g))
    (ws : List F) : DavenportPunctureDual132.check
      (punctureRows (fun i => ys (key i)) g z) ws ≠ true := by
  intro h
  obtain ⟨p,hd,hrows⟩ := canonical_endpoint_rows xs ys g z hc ha hl hchoose hz
  exact DavenportPunctureDual132.check_sound _ ws p hd h hrows

#print axioms literal_rows_hold
#print axioms canonical_endpoint_rows
#print axioms canonical_endpoint_not_rejected
end DavenportPunctureBridge132
