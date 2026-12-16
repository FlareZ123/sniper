import Std

namespace StarsBars24

/-- The list of binary words of length n having exactly k ones. -/
def words : Nat -> Nat -> List (List Bool)
  | 0, k => if k=0 then [[]] else []
  | n+1, 0 => (words n 0).map (fun xs => false::xs)
  | n+1, k+1 => (words n (k+1)).map (fun xs => false::xs) ++
      (words n k).map (fun xs => true::xs)

/-- Pascal recursion, with the usual zero convention outside the range. -/
def choose : Nat -> Nat -> Nat
  | 0, k => if k=0 then 1 else 0
  | n+1, 0 => choose n 0
  | n+1, k+1 => choose n (k+1)+choose n k

theorem words_length (n k : Nat) : (words n k).length=choose n k := by
  induction n generalizing k with
  | zero => by_cases h : k=0 <;> simp [words,choose,h]
  | succ n ih =>
    cases k <;> simp [words,choose,ih]

theorem words_complete (xs : List Bool) (n k : Nat)
    (hlen : xs.length=n) (hones : xs.countP id=k) : xs ∈ words n k := by
  induction xs generalizing n k with
  | nil =>
    simp at hlen hones
    subst n; subst k
    simp [words]
  | cons x xs ih =>
    subst n
    cases x
    · have h : xs.countP id=k := by simpa [List.countP_cons] using hones
      have hm := ih xs.length k rfl h
      cases k <;> simp [words,hm]
    · have h : xs.countP id+1=k := by simpa [List.countP_cons,Nat.add_comm] using hones
      cases k with
      | zero => omega
      | succ k =>
        have h' : xs.countP id=k := by omega
        have hm := ih xs.length k rfl h'
        simp [words,hm]

/-- Each nonnegative entry is encoded as that many zeroes followed by one
    separator bit. Trailing zeroes pad a sequence to the full budget. -/
def pack : List Nat -> List Bool
  | [] => []
  | z::zs => List.replicate z false ++ [true] ++ pack zs

def encode (U : Nat) (zs : List Nat) : List Bool :=
  pack zs ++ List.replicate (U-zs.sum) false

/-- Run-length decoding, ignoring an unfinished trailing zero run. -/
def decode : List Bool -> Nat -> List Nat
  | [], _ => []
  | false::xs, a => decode xs (a+1)
  | true::xs, a => a::decode xs 0

theorem decode_zero_run (m a : Nat) (xs : List Bool) :
    decode (List.replicate m false ++ xs) a=decode xs (a+m) := by
  induction m generalizing a with
  | zero => simp
  | succ m ih =>
    simp [List.replicate_succ,decode,ih,Nat.add_left_comm,Nat.add_comm]

theorem decode_pack_pad (zs : List Nat) (pad : Nat) :
    decode (pack zs ++ List.replicate pad false) 0=zs := by
  induction zs with
  | nil =>
    change decode (List.replicate pad false) 0=[]
    have h := decode_zero_run pad 0 []
    simpa [decode] using h
  | cons z zs ih =>
    simp only [pack,List.append_assoc]
    rw [decode_zero_run]
    simp [decode,ih]

theorem encode_inj (U : Nat) (zs zs' : List Nat)
    (he : encode U zs=encode U zs') : zs=zs' := by
  have h := congrArg (fun xs => decode xs 0) he
  simpa [encode,decode_pack_pad] using h

theorem pack_length (zs : List Nat) : (pack zs).length=zs.sum+zs.length := by
  induction zs with
  | nil => rfl
  | cons z zs ih => simp [pack,ih,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm]

theorem pack_ones (zs : List Nat) : (pack zs).countP id=zs.length := by
  induction zs with
  | nil => rfl
  | cons z zs ih => simp [pack,List.countP_append,ih]

theorem encode_length (U : Nat) (zs : List Nat) (hb : zs.sum<=U) :
    (encode U zs).length=U+zs.length := by
  simp [encode,pack_length]
  omega

theorem encode_ones (U : Nat) (zs : List Nat) :
    (encode U zs).countP id=zs.length := by
  simp [encode,pack_ones,List.countP_append]

theorem encode_mem (U t : Nat) (zs : List Nat) (hb : zs.sum<=U) (hl : zs.length=t) :
    encode U zs ∈ words (U+t) t := by
  apply words_complete
  · rw [encode_length U zs hb,hl]
  · rw [encode_ones,hl]

/-- Duplicate-free image of an injectively encoded finite index set. -/
theorem nodup_ofFn {α : Type} {n : Nat} (f : Fin n -> α)
    (hinj : forall x y, f x=f y -> x=y) : (List.ofFn f).Nodup := by
  rw [List.Nodup,List.pairwise_iff_getElem]
  intro i j hi hj hij heq
  simp only [List.getElem_ofFn] at heq
  have h := hinj _ _ heq
  have hh := congrArg Fin.val h
  simp only at hh
  omega

/-- Count a nonnegative composition of budget <=U and a finite endpoint
    coordinate. This is the exact prefix-code capacity in the manuscript. -/
theorem composition_capacity {n : Nat} (U t B : Nat)
    (z : Fin n -> List Nat) (endpoint : Fin n -> Nat)
    (hb : forall x, (z x).sum<=U)
    (hl : forall x, (z x).length=t)
    (he : forall x, endpoint x<B)
    (hinj : forall x y, z x=z y -> endpoint x=endpoint y -> x=y) :
    n<=B*choose (U+t) t := by
  let f : Fin n -> Nat × List Bool := fun x => (endpoint x,encode U (z x))
  let alphabet := words (U+t) t
  let enumeration := (List.range B).flatMap (fun b => alphabet.map (fun xs => (b,xs)))
  have hf : forall x y, f x=f y -> x=y := by
    intro x y h
    apply hinj x y
    · apply encode_inj U
      exact congrArg Prod.snd h
    · exact congrArg Prod.fst h
  have hsub : List.Subset (List.ofFn f) enumeration := by
    intro p hp
    obtain ⟨x,rfl⟩ := List.mem_ofFn.mp hp
    apply List.mem_flatMap.mpr
    refine ⟨endpoint x,List.mem_range.mpr (he x),?_⟩
    apply List.mem_map.mpr
    exact ⟨encode U (z x),encode_mem U t (z x) (hb x) (hl x),rfl⟩
  have hlen : forall l : List Nat, (l.flatMap (fun b => alphabet.map (fun xs => (b,xs)))).length=l.length*alphabet.length := by
    intro l
    induction l with
    | nil => simp
    | cons b l ih => simp [ih,Nat.add_mul,Nat.add_comm]
  have h := List.Nodup.length_le_of_subset (nodup_ofFn f hf) hsub
  change (List.ofFn f).length<=enumeration.length at h
  simp only [List.length_ofFn] at h
  unfold enumeration at h
  rw [hlen,List.length_range] at h
  simpa [alphabet,words_length] using h

#print axioms words_length
#print axioms words_complete
#print axioms decode_pack_pad
#print axioms encode_inj
#print axioms encode_mem
#print axioms composition_capacity

end StarsBars24
