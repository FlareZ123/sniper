import CarouselStarter33

namespace CarouselFourHold2
open CarouselStarter33

/-- Lower bound for available candidates from two opposite signed progressions.
Here L is the number of nonunit lifts. For prime b it is 1, and for repeated
prime powers with underlying prime >=5, b>=25 and 5*L<=b. -/
theorem reserve_counts (b L : Nat) (hb : b%2=1)
    (hc : (11≤b ∧ L=1) ∨ (25≤b ∧ 5*L≤b)) :
    2+L ≤ ((b+1)/2)/3 + ((b-1)/2)/3 ∧
    1+L ≤ (2*(b/4))/3 + (2*(b/4+b%4/3))/3 := by
  rcases hc with h|h <;> omega

/-- Ordinary and overlap scale-row capacities with two holds per signed row.
The repeated case includes multiplier 25. -/
theorem hold_capacity (b R : Nat) (hb : b%2=1) (_hR : 0<R)
    (hc : (11≤b ∧ R=1) ∨ (3≤R ∧ 10*R-5≤b)) :
    R+2*((R+1)/2)+2 ≤ (b-1)/2 ∧
    2*R+1 ≤ (b-1)/2-R ∧
    (R=1 ∨ (2*((R+1)/2)≤(b-1)/2-R-2 ∧
      (R+1)/2+R≤(b-1)/2-R-2)) := by
  rcases hc with h|h <;> omega

/-- Ordinary B-starter can consume P+1 entries from either sign. -/
theorem B_capacity (b R : Nat) (hb : b%2=1)
    (hc : (13≤b ∧ R=1) ∨ (3≤R ∧ 10*R-5≤b)) :
    (b+1)/4+1+(R+1) ≤ (b-1)/2 := by
  rcases hc with h|h <;> omega

/-- For the simple-five base: at least seven surviving z candidates, so at most
six can be forbidden by three undirected columns and their inverse doubles. -/
theorem simple_five_z_count (b L : Nat) (hb : b%2=1)
    (hc : (41≤b ∧ L=1) ∨ (49≤b ∧ 7*L≤b)) :
    7+L ≤ ((b+1)/2)/3+((b-1)/2)/3 := by
  rcases hc with h|h <;> omega

/-- The positive representative of a nonzero undirected residue. -/
def rep (x n : Nat) : Nat := min (x%n) (n-x%n)

/-- A finite reformulation of the exact existing starter predicate. -/
def StarterFin (n : Nat) (xs : List Nat) : Prop :=
  0<xs.length ∧ xs.Nodup ∧
  (∀ i : Fin xs.length, 1≤xs[i.val] ∧ xs[i.val]≤(n-1)/2) ∧
  Nat.gcd xs.sum n=xs.length ∧
  (∀ i j : Fin xs.length, (xs.take i.val).sum % xs.length =
    (xs.take j.val).sum % xs.length → i=j)

instance (n : Nat) (xs : List Nat) : Decidable (StarterFin n xs) := by
  unfold StarterFin
  infer_instance

theorem starterFin_sound {n : Nat} {xs : List Nat} (h : StarterFin n xs) :
    Starter n xs := by
  refine ⟨h.1,h.2.1,?_,h.2.2.2.1,?_⟩
  · intro d hd
    obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp hd
    have hh := h.2.2.1 ⟨i,hi⟩
    simpa [he] using hh
  · intro i j hi hj he
    exact congrArg Fin.val (h.2.2.2.2 ⟨i,hi⟩ ⟨j,hj⟩ he)

/-- Complete the supplied nontrivial blocks by every unused difference. -/
def complete (n : Nat) (bs : List (List Nat)) : List (List Nat) :=
  bs ++ ((List.range' 1 ((n-1)/2)).filter (fun d => !(bs.flatten.contains d))).map (fun d => [d])

def Holds (n : Nat) (bs : List (List Nat)) (a z : Nat) : Prop :=
  n<4*a ∧ 2*a<n ∧ a%3≠n%3 ∧ z%3=0 ∧
  ([a,rep (2*a) n,z,rep (2*z) n] : List Nat).Nodup ∧
  ([a,rep (2*a) n,z,rep (2*z) n] : List Nat).all
    (fun d => decide (1≤d ∧ d≤(n-1)/2 ∧ Nat.gcd d n=1) && !(bs.flatten.contains d)) = true

instance (n : Nat) (bs : List (List Nat)) (a z : Nat) : Decidable (Holds n bs a z) := by
  unfold Holds
  infer_instance

def Cert (n : Nat) (bs : List (List Nat)) (a z : Nat) : Prop :=
  (complete n bs).flatten.Perm (List.range' 1 ((n-1)/2)) ∧
  (∀ i : Fin (complete n bs).length, StarterFin n (complete n bs)[i.val]) ∧
  Holds n bs a z ∧ ∃ i : Fin bs.length, 1<bs[i.val].length

instance (n : Nat) (bs : List (List Nat)) (a z : Nat) : Decidable (Cert n bs a z) := by
  unfold Cert
  infer_instance

theorem cert_sound {n : Nat} {bs : List (List Nat)} {a z : Nat} (h : Cert n bs a z) :
    StarterPartition n (complete n bs) ∧ Holds n bs a z ∧
    (∃ b ∈ complete n bs, 1<b.length) := by
  refine ⟨⟨h.1,?_⟩,h.2.2.1,?_⟩
  · intro b hb
    obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp hb
    have hh := starterFin_sound (h.2.1 ⟨i,hi⟩)
    simpa [he] using hh
  · obtain ⟨i,hi⟩ := h.2.2.2
    exact ⟨bs[i.val], List.mem_append_left _ (List.getElem_mem i.isLt), hi⟩

/-- Each held entry is literally a singleton of the completed partition. -/
theorem held_singleton {n : Nat} {bs : List (List Nat)} {a z d : Nat}
    (h : Holds n bs a z) (hd : d ∈ [a,rep (2*a) n,z,rep (2*z) n]) :
    [d] ∈ complete n bs ∧ Nat.gcd d n=1 := by
  have hh := List.all_eq_true.mp h.2.2.2.2.2 d hd
  have hb : (1≤d ∧ d≤(n-1)/2 ∧ Nat.gcd d n=1) ∧
      (!(bs.flatten.contains d))=true := by simpa using hh
  refine ⟨List.mem_append_right bs (List.mem_map.mpr ⟨d, ?_, rfl⟩),hb.1.2.2⟩
  exact List.mem_filter.mpr ⟨List.mem_range'.mpr ⟨d-1,by omega,by omega⟩,hb.2⟩

-- Nine small simple-five terminal bases (only the 35 certificate is newly searched).
def b35 : List (List Nat) := [[5,15,10,1,8,4,13],[7,14,2,16,11]]
def b55 : List (List Nat) := [[25,24,15,12,5,3,17,10,18,20,27],[11,22,4,7,6]]
def b65 : List (List Nat) := [[15,20,10,25,5,30,28,22,8,1,29,19,9],[13,26,27,31,23]]
def b85 : List (List Nat) := [[6,33,30,9,20,36,10,29,40,22,24,15,31,25,38,35,5],[17,34,3,39,12]]
def b95 : List (List Nat) := [[25,20,30,15,35,10,40,5,45,44,31,14,36,47,3,42,8,37,26],[19,38,34,22,12]]
def b115 : List (List Nat) := [[32,42,45,52,35,39,25,26,15,13,5,55,18,10,54,20,44,30,34,40,1,50,28],[23,46,43,29,14]]
def b145 : List (List Nat) := [[7,8,35,38,5,10,4,40,61,70,60,71,30,14,65,44,28,45,27,17,55,18,25,19,53,20,23,50,15],[29,58,16,3,69]]
def b155 : List (List Nat) := [[70,69,40,68,10,5,11,35,43,65,75,2,45,32,15,8,16,30,17,60,49,59,50,27,20,26,52,25,22,55,46],[31,62,34,37,56]]
def b185 : List (List Nat) := [[20,14,26,45,32,76,75,70,81,64,50,21,19,15,25,46,31,40,57,34,80,65,49,59,55,90,24,10,30,41,36,35,5,66,85,60,71],[37,74,47,6,16]]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem small_certs : Cert 35 b35 9 3 ∧ Cert 55 b55 23 21 ∧
    Cert 65 b65 24 3 ∧ Cert 85 b85 32 42 ∧ Cert 95 b95 27 9 ∧
    Cert 115 b115 33 3 ∧ Cert 145 b145 39 6 ∧ Cert 155 b155 39 3 ∧
    Cert 185 b185 48 9 := by decide

#print axioms reserve_counts
#print axioms hold_capacity
#print axioms B_capacity
#print axioms simple_five_z_count
#print axioms cert_sound
#print axioms held_singleton
#print axioms small_certs

end CarouselFourHold2
