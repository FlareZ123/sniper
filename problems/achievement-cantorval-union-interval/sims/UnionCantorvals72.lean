import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace UnionCantorvals72

def digits (a : List Nat) : List Nat := a.foldl (fun ds w => ds ++ ds.map (w + ·)) [0]
def stateList (cap mask : Nat) : List Nat := (List.range (cap+1)).filter mask.testBit
abbrev PairMask := Nat × Nat

def bridge (B cap : Nat) (D : List Nat) (src dst b : Nat) : Bool :=
  (stateList cap dst).all (fun q => (stateList cap src).any (fun p =>
    D.any (fun d => d+q == B*p+b)))

def pairBridge (B c1 c2 : Nat) (D1 D2 : List Nat) (src dst : PairMask) (b : Nat) : Bool :=
  bridge B c1 D1 src.1 dst.1 b && bridge B c2 D2 src.2 dst.2 b

def closedCert (B c1 c2 : Nat) (D1 D2 : List Nat) (L : List PairMask) : Bool :=
  L.all fun src => (List.range B).all fun b => L.any fun dst => pairBridge B c1 c2 D1 D2 src dst b

def nonemptyCert (c1 c2 : Nat) (L : List PairMask) : Bool :=
  L.all fun p => !((stateList c1 p.1).isEmpty && (stateList c2 p.2).isEmpty)

inductive Path (B cap : Nat) (D : List Nat) : Nat → List Nat → List Nat → Nat → Prop where
  | nil (p : Nat) (hp : p ≤ cap) : Path B cap D p [] [] p
  | cons {p q z b d : Nat} {bs ds : List Nat} (hp : p ≤ cap) (hd : d ∈ D)
      (he : d+q = B*p+b) (tail : Path B cap D q bs ds z) :
      Path B cap D p (b::bs) (d::ds) z

theorem stateBound {cap mask p : Nat} (h : p ∈ stateList cap mask) : p ≤ cap := by
  have t := (List.mem_filter.mp h).1
  have t' := List.mem_range.mp t
  omega

theorem liftBridge {B cap : Nat} {D : List Nat} {src dst b q : Nat}
    (h : bridge B cap D src dst b = true) (hq : q ∈ stateList cap dst) :
    ∃ p, p ∈ stateList cap src ∧ ∃ d, d ∈ D ∧ d+q=B*p+b := by
  obtain ⟨p,hp,h'⟩ := List.any_eq_true.mp (List.all_eq_true.mp h q hq)
  obtain ⟨d,hd,he⟩ := List.any_eq_true.mp h'
  exact ⟨p,hp,d,hd,by simpa using he⟩

-- A finite inductive certificate actually implies a digit path for every finite word,
-- not merely a bounded-depth enumeration.
theorem certifiedAllWords {B c1 c2 : Nat} {D1 D2 : List Nat} {L : List PairMask}
    (hc : closedCert B c1 c2 D1 D2 L = true) (hn : nonemptyCert c1 c2 L = true)
    (w : List Nat) (hw : ∀ b, b ∈ w → b < B) (src : PairMask) (hs : src ∈ L) :
    (∃ p ds z, p ∈ stateList c1 src.1 ∧ Path B c1 D1 p w ds z) ∨
    (∃ p ds z, p ∈ stateList c2 src.2 ∧ Path B c2 D2 p w ds z) := by
  induction w generalizing src with
  | nil =>
    have h := List.all_eq_true.mp hn src hs
    simp only [Bool.not_eq_true', Bool.and_eq_false_iff] at h
    rcases h with h | h
    · obtain ⟨p,hp⟩ := List.exists_mem_of_ne_nil _ (List.isEmpty_eq_false_iff.mp h)
      exact Or.inl ⟨p,[],p,hp,Path.nil _ (stateBound hp)⟩
    · obtain ⟨p,hp⟩ := List.exists_mem_of_ne_nil _ (List.isEmpty_eq_false_iff.mp h)
      exact Or.inr ⟨p,[],p,hp,Path.nil _ (stateBound hp)⟩
  | cons b bs ih =>
    have hb : b < B := hw b (by simp)
    have ht : ∀ t, t ∈ bs → t < B := fun t h => hw t (by simp [h])
    have hbr := List.all_eq_true.mp (List.all_eq_true.mp hc src hs) b (List.mem_range.mpr hb)
    obtain ⟨dst,hdst,hp⟩ := List.any_eq_true.mp hbr
    have hb12 : bridge B c1 D1 src.1 dst.1 b = true ∧ bridge B c2 D2 src.2 dst.2 b = true := by
      simpa only [pairBridge, Bool.and_eq_true] using hp
    rcases ih ht dst hdst with ⟨q,ds,z,hq,hpath⟩ | ⟨q,ds,z,hq,hpath⟩
    · obtain ⟨p,hm,d,hd,he⟩ := liftBridge hb12.1 hq
      exact Or.inl ⟨p,d::ds,z,hm,Path.cons (stateBound hm) hd he hpath⟩
    · obtain ⟨p,hm,d,hd,he⟩ := liftBridge hb12.2 hq
      exact Or.inr ⟨p,d::ds,z,hm,Path.cons (stateBound hm) hd he hpath⟩

def value (B : Nat) : List Nat → Nat
  | [] => 0
  | d::ds => d * B^ds.length + value B ds

-- Telescoping identity for the actual selected block digits.
theorem pathValue {B cap : Nat} {D : List Nat} {p z : Nat} {w ds : List Nat}
    (h : Path B cap D p w ds z) :
    ds.length = w.length ∧ (∀ d, d ∈ ds → d ∈ D) ∧ z ≤ cap ∧
      value B ds + z = p * B^w.length + value B w := by
  induction h with
  | nil p hp => simp [value,hp]
  | @cons p q z b d bs ds hp hd he tail ih =>
    obtain ⟨hlen,hds,hz,hval⟩ := ih
    refine ⟨by simp [hlen], ?_, hz, ?_⟩
    · intro a ha
      rcases List.mem_cons.mp ha with h | h
      · simpa [h] using hd
      · exact hds a h
    · simp only [value, List.length_cons, hlen, Nat.pow_succ]
      calc
        d * B^bs.length + value B ds + z = d * B^bs.length + (value B ds + z) := by omega
        _ = d * B^bs.length + (q * B^bs.length + value B bs) := by rw [hval]
        _ = (d+q) * B^bs.length + value B bs := by rw [Nat.add_mul]; omega
        _ = (B*p+b) * B^bs.length + value B bs := by rw [he]
        _ = p * (B^bs.length * B) + (b * B^bs.length + value B bs) := by
          rw [Nat.add_mul]
          rw [show (B*p)*B^bs.length = p*(B^bs.length*B) by ac_rfl]
          omega

-- Original Agent29 witness, with a different dominance-minimal certificate.
def A8 := digits [1,4,6]
def B8 := digits [3,12,18]
def L8 : List PairMask := [(1,1),(3,0),(0,4),(0,9),(0,18)]
theorem close8 : closedCert 8 1 4 A8 B8 L8 = true := by decide
theorem live8 : nonemptyCert 1 4 L8 = true := by decide

theorem originalAllWords (w : List Nat) (hw : ∀ b, b ∈ w → b<8) :
    (∃ ds z, ds.length=w.length ∧ (∀ d, d∈ds → d∈A8) ∧ z≤1 ∧ value 8 ds+z=value 8 w) ∨
    (∃ ds z, ds.length=w.length ∧ (∀ d, d∈ds → d∈B8) ∧ z≤4 ∧ value 8 ds+z=value 8 w) := by
  rcases certifiedAllWords close8 live8 w hw (1,1) (by decide) with ⟨p,ds,z,hp,hpath⟩ | ⟨p,ds,z,hp,hpath⟩
  · have hp0 : p=0 := by change p ∈ [0] at hp; simpa using hp
    obtain ⟨hl,hd,hz,hv⟩ := pathValue hpath
    exact Or.inl ⟨ds,z,hl,hd,hz,by simpa [hp0] using hv⟩
  · have hp0 : p=0 := by change p ∈ [0] at hp; simpa using hp
    obtain ⟨hl,hd,hz,hv⟩ := pathValue hpath
    exact Or.inr ⟨ds,z,hl,hd,hz,by simpa [hp0] using hv⟩

-- New pure multigeometric witness, no finite prefix.
def A6 := digits [2,7,9]
def B6 := digits [3,4,11]
def L6 : List PairMask := [(0,6),(0,11),(0,12),(1,1),(2,2),(4,3),(5,0),(6,0),(10,0)]
theorem close6 : closedCert 6 3 3 A6 B6 L6 = true := by decide
theorem live6 : nonemptyCert 3 3 L6 = true := by decide

theorem pureAllWords (k : Nat) (hk : k≤1) (w : List Nat) (hw : ∀ b, b ∈ w → b<6) :
    (∃ ds z, ds.length=w.length ∧ (∀ d, d∈ds → d∈A6) ∧ z≤3 ∧ value 6 ds+z=k*6^w.length+value 6 w) ∨
    (∃ ds z, ds.length=w.length ∧ (∀ d, d∈ds → d∈B6) ∧ z≤3 ∧ value 6 ds+z=k*6^w.length+value 6 w) := by
  have hki : k=0 ∨ k=1 := by omega
  have hm : (2^k,2^k) ∈ L6 := by rcases hki with h|h <;> subst k <;> decide
  have hs : stateList 3 (2^k) = [k] := by rcases hki with h|h <;> subst k <;> decide
  rcases certifiedAllWords close6 live6 w hw (2^k,2^k) hm with ⟨p,ds,z,hp,hpath⟩ | ⟨p,ds,z,hp,hpath⟩
  · change p ∈ stateList 3 (2^k) at hp
    have he : p=k := by rw [hs] at hp; simpa using hp
    obtain ⟨hl,hd,hz,hv⟩ := pathValue hpath
    exact Or.inl ⟨ds,z,hl,hd,hz,by simpa [he] using hv⟩
  · change p ∈ stateList 3 (2^k) at hp
    have he : p=k := by rw [hs] at hp; simpa using hp
    obtain ⟨hl,hd,hz,hv⟩ := pathValue hpath
    exact Or.inr ⟨ds,z,hl,hd,hz,by simpa [he] using hv⟩

theorem residueAndGap6 :
    (List.range 6).all (fun b => A6.any (fun d => d%6==b)) = true ∧
    (List.range 6).all (fun b => B6.any (fun d => d%6==b)) = true ∧
    2+7+9=18 ∧ 3+4+11=18 ∧ 9≤6*2 ∧ 11≤6*3 ∧
    7*5>2*5+18 ∧ 11*5>(3+4)*5+18 ∧ 2*2*5≥18 := by decide

#print axioms liftBridge
#print axioms certifiedAllWords
#print axioms pathValue
#print axioms close8
#print axioms live8
#print axioms originalAllWords
#print axioms close6
#print axioms live6
#print axioms pureAllWords
#print axioms residueAndGap6

end UnionCantorvals72
