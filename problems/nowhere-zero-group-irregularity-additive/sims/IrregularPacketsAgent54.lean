import Std

namespace IrregularPacketsAgent54

-- A formal atom in Z^2 x (Z/3). All cosets are distinct in the application.
abbrev Atom := Int × Int × Int
abbrev Packet := Nat × List Nat
abbrev Tile := List Packet

def zero : Atom := (0,0,0)
def add (u v : Atom) : Atom := (u.1+v.1,u.2.1+v.2.1,(u.2.2+v.2.2)%3)
def sumAtoms : List Atom → Atom
  | [] => zero
  | u::us => add u (sumAtoms us)

def cosetPair (a b : Int) : List Atom := [(a,b,0),(a,b,1),(a,b,2),(-a,-b,0),(-a,-b,2),(-a,-b,1)]
def goodAtoms : List Atom := cosetPair 1 0 ++ cosetPair 0 1 ++ cosetPair 1 1
def extraAtoms (j : Nat) : List Atom := (if j ≥ 1 then cosetPair 1 0 else []) ++
  (if j ≥ 2 then cosetPair 0 1 else []) ++ [(0,0,1),(0,0,2)]

def atomsOf (xs : List Atom) (p : Packet) : List Atom := p.2.map (fun i => xs.getD i zero)

-- kind 0: centered four-star; 1: centered additive triple;
-- kind 2: zero-sum triple; 3: inverse pair.
def shape (k : Nat) : Nat := if k = 0 then 4 else if k = 3 then 2 else 3

def packetEq (xs : List Atom) (p : Packet) : Prop :=
  if p.1 < 2 then (atomsOf xs p).headD zero = sumAtoms (atomsOf xs p).tail
  else sumAtoms (atomsOf xs p) = zero

def validPacket (xs : List Atom) (p : Packet) : Prop :=
  p.1 < 4 ∧ p.2.length = shape p.1 ∧ packetEq xs p

instance (xs : List Atom) (p : Packet) : Decidable (validPacket xs p) := by
  unfold validPacket packetEq
  infer_instance

def indices (t : Tile) : List Nat := t.flatMap Prod.snd

def validTile (xs : List Atom) (t : Tile) : Prop :=
  (indices t).Nodup ∧ (∀ i ∈ indices t, i < xs.length) ∧ (∀ p ∈ t, validPacket xs p)

instance (xs : List Atom) (t : Tile) : Decidable (validTile xs t) := by
  unfold validTile
  infer_instance

def count (k : Nat) (t : Tile) : Nat := (t.filter (fun p => p.1 == k)).length

def es (t : Tile) : Nat := count 0 t
def as_ (t : Tile) : Nat := count 1 t
def zs (t : Tile) : Nat := count 2 t
def ps (t : Tile) : Nat := count 3 t

-- Transport of the checked symbolic packet equations into an arbitrary actual group.
-- The application uses phi(i,j,t)=i*a+j*b+t*h with 3*h=0. Coset
-- distinctness and the exact order of h establish the restricted hypotheses.
section Transport
variable {A : Type} [Add A] [OfNat A 0]

def sumG : List A → A
  | [] => 0
  | x::xs => x + sumG xs

theorem map_sum (phi : Atom → A) (h0 : phi zero = 0)
    (hadd : ∀ u v, phi (add u v) = phi u + phi v) (l : List Atom) :
    phi (sumAtoms l) = sumG (l.map phi) := by
  induction l with
  | nil => exact h0
  | cons u us ih => simp only [sumAtoms, hadd, List.map_cons, sumG, ih]

def evaluatedEquation (phi : Atom → A) (xs : List Atom) (p : Packet) : Prop :=
  let ys := (atomsOf xs p).map phi
  if p.1 < 2 then ys.headD 0 = sumG ys.tail else sumG ys = 0

theorem lift_packet (phi : Atom → A) (h0 : phi zero = 0)
    (hadd : ∀ u v, phi (add u v) = phi u + phi v)
    (xs : List Atom) (p : Packet) (hp : validPacket xs p) :
    p.1 < 4 ∧ ((atomsOf xs p).map phi).length = shape p.1 ∧ evaluatedEquation phi xs p := by
  refine ⟨hp.1, by simpa [atomsOf] using hp.2.1, ?_⟩
  have he := hp.2.2
  unfold packetEq at he
  unfold evaluatedEquation
  by_cases hk : p.1 < 2
  · simp only [ite_eq_left hk] at he ⊢
    have he' := congrArg phi he
    rw [map_sum phi h0 hadd] at he'
    cases hl : atomsOf xs p <;> simp_all
  · simp only [ite_eq_right hk] at he ⊢
    have he' := congrArg phi he
    rw [map_sum phi h0 hadd, h0] at he'
    exact he'

theorem map_nodup_on {X Y : Type} (f : X → Y) (l : List X) (hn : l.Nodup)
    (hi : ∀ i ∈ l, ∀ j ∈ l, f i = f j → i = j) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx,ht⟩ := List.nodup_cons.mp hn
    apply List.nodup_cons.mpr
    refine ⟨?_, ?_⟩
    · intro hm
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
      have hh := hi y (by simp [hy]) x (by simp) he
      exact hx (hh ▸ hy)
    · apply ih ht
      intro i hi' j hj' hEq
      exact hi i (by simp [hi']) j (by simp [hj']) hEq

def valueAt (phi : Atom → A) (xs : List Atom) (i : Nat) : A := phi (xs.getD i zero)

theorem lift_tile (phi : Atom → A) (h0 : phi zero = 0)
    (hadd : ∀ u v, phi (add u v) = phi u + phi v)
    (xs : List Atom) (t : Tile) (ht : validTile xs t)
    (hi : ∀ i < xs.length, ∀ j < xs.length, valueAt phi xs i = valueAt phi xs j → i = j)
    (hnz : ∀ i < xs.length, valueAt phi xs i ≠ 0) :
    ((indices t).map (valueAt phi xs)).Nodup ∧
    (∀ y ∈ (indices t).map (valueAt phi xs), y ≠ 0) ∧
    (∀ p ∈ t, p.1 < 4 ∧ ((atomsOf xs p).map phi).length = shape p.1 ∧ evaluatedEquation phi xs p) := by
  refine ⟨map_nodup_on _ _ ht.1 ?_, ?_, ?_⟩
  · intro i him j hjm he
    exact hi i (ht.2.1 i him) j (ht.2.1 j hjm) he
  · intro y hym
    obtain ⟨i,him,he⟩ := List.mem_map.mp hym
    rw [← he]
    exact hnz i (ht.2.1 i him)
  · intro p hp
    exact lift_packet phi h0 hadd xs p (ht.2.2 p hp)
end Transport

#print axioms lift_tile
def goodTiles : List Tile := [
  [(2, [0, 6, 15]), (3, [1, 4]), (3, [2, 5]), (3, [7, 10]), (3, [8, 11]), (3, [13, 16]), (3, [14, 17])],
  [(2, [0, 6, 15]), (3, [1, 4]), (3, [7, 10]), (2, [3, 9, 12]), (3, [2, 5]), (3, [8, 11]), (3, [13, 16]), (3, [14, 17])],
  [(2, [0, 6, 15]), (2, [1, 7, 17]), (3, [2, 5]), (3, [8, 11]), (2, [3, 9, 12]), (3, [13, 16])],
  [(2, [0, 6, 15]), (2, [1, 7, 17]), (3, [2, 5]), (3, [8, 11]), (2, [3, 9, 12]), (2, [4, 10, 14]), (3, [13, 16])],
  [(2, [0, 6, 15]), (2, [1, 7, 17]), (2, [2, 8, 16]), (2, [3, 9, 12]), (2, [4, 10, 14])],
  [(1, [12, 0, 6]), (3, [1, 4]), (3, [2, 5]), (3, [7, 10]), (3, [8, 11]), (3, [13, 16]), (3, [14, 17])],
  [(1, [12, 0, 6]), (2, [3, 10, 13]), (3, [1, 4]), (3, [2, 5]), (3, [8, 11]), (3, [14, 17])],
  [(1, [12, 0, 6]), (2, [3, 10, 13]), (3, [1, 4]), (2, [2, 7, 15]), (3, [8, 11]), (3, [14, 17])],
  [(1, [12, 0, 6]), (2, [3, 10, 13]), (3, [1, 4]), (2, [2, 7, 15]), (2, [5, 9, 14]), (3, [8, 11])],
  [(1, [12, 0, 6]), (2, [2, 8, 16]), (2, [1, 7, 17]), (2, [3, 10, 13]), (2, [5, 9, 14])],
  [(1, [12, 0, 6]), (3, [13, 16]), (3, [2, 5]), (1, [15, 3, 9]), (3, [1, 4]), (3, [7, 10]), (3, [8, 11]), (3, [14, 17])],
  [(1, [12, 0, 6]), (1, [11, 1, 15]), (3, [7, 10]), (2, [4, 9, 13]), (3, [2, 5]), (3, [14, 17])],
  [(1, [12, 0, 6]), (2, [1, 7, 17]), (1, [15, 3, 9]), (2, [4, 10, 14]), (3, [2, 5]), (3, [8, 11]), (3, [13, 16])],
  [(1, [12, 0, 6]), (1, [11, 1, 15]), (2, [2, 8, 16]), (2, [3, 10, 13]), (2, [5, 9, 14])],
  [(1, [12, 0, 6]), (2, [1, 7, 17]), (1, [15, 3, 9]), (2, [2, 8, 16]), (2, [4, 10, 14]), (2, [5, 11, 13])],
  [(1, [12, 0, 6]), (1, [13, 2, 8]), (1, [15, 3, 9]), (3, [1, 4]), (3, [7, 10]), (3, [14, 17])],
  [(1, [12, 0, 6]), (1, [14, 1, 7]), (1, [16, 3, 10]), (3, [2, 5]), (2, [4, 9, 13]), (3, [8, 11])],
  [(1, [12, 0, 6]), (1, [14, 1, 7]), (1, [15, 3, 9]), (2, [2, 8, 16]), (2, [5, 11, 13])],
  [(1, [12, 0, 6]), (1, [11, 1, 15]), (2, [2, 8, 16]), (2, [3, 10, 13]), (1, [4, 7, 17]), (2, [5, 9, 14])],
  [(1, [12, 0, 6]), (1, [13, 2, 8]), (1, [15, 3, 9]), (1, [16, 5, 11]), (3, [1, 4]), (3, [7, 10]), (3, [14, 17])],
  [(1, [12, 0, 6]), (1, [14, 1, 7]), (1, [15, 3, 9]), (1, [17, 4, 10]), (2, [2, 8, 16])],
  [(1, [12, 0, 6]), (1, [14, 1, 7]), (1, [15, 3, 9]), (1, [17, 4, 10]), (2, [2, 8, 16]), (2, [5, 11, 13])],
  [(1, [12, 0, 6]), (1, [13, 2, 8]), (1, [14, 1, 7]), (1, [15, 3, 9]), (1, [17, 4, 10])],
  [(1, [12, 0, 6]), (1, [14, 1, 7]), (1, [16, 3, 10]), (1, [4, 8, 15]), (1, [9, 2, 17]), (2, [5, 11, 13])],
  [(0, [2, 0, 1, 5]), (3, [6, 9]), (3, [7, 10]), (2, [3, 11, 14]), (3, [12, 15]), (3, [13, 16])],
  [(0, [8, 0, 4, 6]), (2, [1, 7, 17]), (3, [2, 5]), (2, [3, 11, 14]), (3, [12, 15]), (3, [13, 16])],
  [(0, [8, 0, 4, 6]), (2, [1, 7, 17]), (3, [12, 15]), (2, [5, 9, 14]), (2, [3, 10, 13])],
  [(0, [2, 0, 1, 5]), (1, [15, 3, 9]), (3, [7, 10]), (3, [8, 11]), (3, [13, 16]), (3, [14, 17])],
  [(0, [8, 0, 4, 6]), (3, [13, 16]), (2, [3, 9, 12]), (1, [11, 1, 15]), (3, [2, 5]), (3, [7, 10]), (3, [14, 17])],
  [(0, [8, 0, 4, 6]), (1, [1, 9, 13]), (3, [14, 17]), (2, [2, 7, 15]), (2, [5, 10, 12])],
  [(0, [8, 0, 4, 6]), (2, [3, 10, 13]), (1, [11, 2, 16]), (2, [1, 7, 17]), (2, [5, 9, 14]), (3, [12, 15])],
  [(0, [8, 0, 4, 6]), (3, [13, 16]), (1, [15, 3, 9]), (1, [1, 11, 12]), (3, [2, 5]), (3, [7, 10]), (3, [14, 17])],
  [(0, [8, 0, 4, 6]), (1, [7, 3, 13]), (1, [9, 1, 16]), (2, [5, 10, 12]), (3, [14, 17])],
  [(0, [8, 0, 4, 6]), (1, [2, 11, 13]), (1, [16, 3, 10]), (2, [1, 7, 17]), (2, [5, 9, 14]), (3, [12, 15])],
  [(0, [8, 0, 4, 6]), (1, [7, 3, 13]), (1, [2, 10, 12]), (3, [14, 17]), (1, [16, 5, 11])],
  [(0, [8, 0, 4, 6]), (1, [7, 3, 13]), (1, [11, 2, 16]), (1, [10, 1, 17]), (2, [5, 9, 14]), (3, [12, 15])],
  [(0, [8, 0, 4, 6]), (1, [7, 3, 13]), (3, [12, 15]), (1, [17, 5, 9]), (1, [1, 10, 14]), (1, [11, 2, 16])],
  [(0, [2, 0, 1, 5]), (2, [3, 9, 12]), (0, [7, 6, 8, 10]), (3, [13, 16]), (3, [14, 17])],
  [(0, [8, 0, 4, 6]), (0, [11, 2, 3, 10]), (2, [1, 7, 17]), (2, [5, 9, 14]), (3, [12, 15]), (3, [13, 16])],
  [(0, [2, 0, 1, 5]), (1, [15, 3, 9]), (0, [7, 6, 8, 10]), (3, [13, 16]), (3, [14, 17])],
  [(0, [2, 0, 1, 5]), (1, [15, 3, 9]), (2, [4, 10, 14]), (3, [8, 11]), (0, [7, 6, 12, 17]), (3, [13, 16])],
  [(0, [2, 0, 1, 5]), (1, [15, 3, 9]), (1, [4, 6, 16]), (3, [7, 10]), (3, [8, 11]), (0, [14, 12, 13, 17])],
  [(0, [2, 0, 1, 5]), (2, [3, 9, 12]), (0, [7, 6, 8, 10]), (0, [16, 13, 15, 17])],
  [(0, [2, 0, 1, 5]), (2, [3, 9, 12]), (2, [4, 10, 14]), (0, [8, 6, 7, 11]), (0, [16, 13, 15, 17])],
  [(0, [2, 0, 1, 5]), (1, [15, 3, 9]), (0, [7, 6, 8, 10]), (0, [13, 12, 14, 16])],
  [(0, [2, 0, 1, 5]), (1, [3, 6, 15]), (2, [4, 9, 13]), (0, [14, 7, 11, 12]), (0, [16, 8, 10, 17])],
  [(0, [2, 0, 1, 5]), (1, [15, 3, 9]), (1, [17, 4, 10]), (0, [8, 6, 7, 11]), (0, [13, 12, 14, 16])]
]

def extraTiles : List (Nat × Tile) := [
  (0, [(3, [0, 1])]),
  (1, [(2, [0, 4, 6]), (3, [2, 5])]),
  (1, [(2, [0, 4, 6]), (2, [1, 3, 7]), (3, [2, 5])]),
  (1, [(1, [7, 0, 4]), (3, [2, 5])]),
  (1, [(1, [7, 0, 4]), (2, [1, 5, 6])]),
  (1, [(1, [7, 0, 4]), (1, [6, 1, 3]), (3, [2, 5])]),
  (1, [(0, [2, 0, 1, 5]), (1, [3, 4, 6])]),
  (2, [(2, [0, 4, 12]), (3, [2, 5]), (0, [7, 1, 3, 6]), (3, [8, 11])]),
  (2, [(1, [1, 0, 12]), (2, [6, 11, 13]), (3, [2, 5]), (3, [7, 10]), (0, [4, 3, 8, 9])]),
  (2, [(1, [12, 0, 5]), (1, [8, 6, 13]), (3, [1, 4]), (3, [7, 10]), (0, [9, 2, 3, 11])]),
  (2, [(2, [0, 4, 12]), (0, [2, 1, 6, 11]), (3, [7, 10]), (0, [3, 5, 8, 9])]),
  (2, [(1, [12, 0, 5]), (0, [7, 1, 3, 6]), (3, [8, 11]), (0, [9, 2, 4, 10])]),
  (2, [(1, [12, 0, 5]), (2, [1, 3, 13]), (0, [7, 2, 4, 6]), (0, [11, 8, 9, 10])]),
  (2, [(0, [12, 0, 4, 13]), (0, [2, 1, 6, 11]), (3, [7, 10]), (0, [3, 5, 8, 9])])
]

def alphabet : String := "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_"
def recipes : List String := [
  "0", "00", "00E", "00I", "00L", "00N", "00U", "00X", "00Z", "00a", "01", "018",
  "01I", "01L", "01N", "01Q", "01U", "01X", "01Z", "01a", "01e", "01h", "02", "02L",
  "02N", "02X", "02Z", "02a", "02h", "02j", "02k", "03", "03N", "03Z", "03a", "03e",
  "03j", "03k", "04", "04a", "04f", "04k", "04kk", "05", "05a", "06", "07", "07a",
  "07k", "08", "09", "09a", "09f", "09k", "09kk", "0A", "0AZ", "0Ae", "0B", "0Bk",
  "0C", "0CZ", "0Cj", "0Ck", "0D", "0Df", "0Dk", "0E", "0EZ", "0Ee", "0Ef", "0Ej",
  "0Ejk", "0Ek", "0F", "0Fk", "0G", "0H", "0Hf", "0Hk", "0I", "0If", "0Ik", "0J",
  "0Jj", "0K", "0L", "0M", "0N", "0O", "0P", "0Q", "0R", "0S", "0Sh", "0Sk",
  "0T", "0U", "0Uh", "0V", "0W", "0X", "0Y", "0Z", "0a", "0b", "0c", "0ch",
  "0d", "0e", "0f", "0g", "0gh", "0ghh", "0ghhk", "0ghj", "0ghjk", "0ghk", "0ghkk", "0gj",
  "0gjk", "0gjkk", "0gk", "0gkk", "0h", "0hh", "0hhj", "0hhk", "0hj", "0hjk", "0hk", "0hkk",
  "0i", "0ik", "0ikk", "0j", "0jk", "0jkk", "0k", "0kk", "1", "1E", "1I", "1L",
  "1N", "1X", "1a", "1c", "1e", "2", "28", "2I", "2If", "2L", "2N", "2Q",
  "2U", "2X", "2Z", "2a", "2c", "2e", "2f", "2h", "3", "4", "5", "5Z",
  "5e", "5f", "6", "61", "61I", "61L", "61U", "61X", "61Z", "61a", "61e", "61h",
  "63", "63Z", "63a", "63e", "63j", "63k", "6A", "6Ae", "6C", "6Cj", "6Ck", "6E",
  "6Ee", "6Ef", "6Ej", "6Ek", "6I", "6J", "6L", "6S", "6Sh", "6Sk", "6U", "6Uh",
  "6V", "6X", "6Z", "6a", "6c", "6ch", "6e", "6f", "6h", "6j", "6k", "7",
  "7E", "8", "8E", "8I", "8L", "9", "A", "A1", "A1h", "A3", "AE", "AI",
  "AL", "AN", "AX", "Aa", "Ac", "Ach", "Ah", "Ahh", "B", "B1", "B3", "C",
  "C3", "D"
]

def rows : List String := [
  "000000012C2C0A2L2L0M0M0M0V0V0V0c0c0c0h2a2a0j2b2b0k0k0k0n0n0n0o0o0o0B2M2M0t2c2c0w0w0w0y0y0y101010131313022D2D1A1A1A1C1C1C1D1D1D1G1G1G032E2E0C2N2N1J1J1J1L1L1L1M1M1M042F2F0D2P2P0N0N0N1N1N1N1O1O1O052G2G0E2Q2Q0O0O0O0W0W0W",
  "0000001P1P3N1Q2L2L1R1R1R0V0V0V0F2R2R1S2g2g1T1T3P1W2h2h1X1X1X062q2q0G2S2S1Z1Z3T1a1a1a1b1b1b072H2H0H2T2T0P0P3O1c2w2w1d1d1d082y2y0I2U2U0Q2_2_0X0X3Q1e1e1e092I2I0J2V2V0R34340Y0Y3R0d2i2i0i35350u2d2d0l36360z0z3S0p2j2j141414",
  "0000001f2C3U1g2L2L0M2J3V0V2W0V0c0c3X1i2a3i1j1j3l0k2K3j0K2X2X0o0o3k0Z0Z3m1k2c2c0w37370y2Y0y103A3A1313130e2k3Y1A3C3C0v2e2e1D3D3D1G1G1G0q2l3Z152N2N1J2f1J1L3E3E1M1M1M112m3a162P2P0N2r2r1N3F3F1O1O1O1E2n3b1H2Q2Q0O2s2s0W2O0W",
  "00003n1P1l3N1y1y1y1R1R1R0L2Z2Z0S2R2R1S2g2g1T273P1W2h3G1X1X1X0T2q2q0a2S2S1Z2A3T1a3I3I1b1b1b0U2o3c0b2T2T0P2t2t1c2w3J1d1d1d0m2y2y0-2U2U0Q2_2_0X173Q1e1e1e0x2x3d0_2V2V0R34340Y193R0d2i301B35351K2d2d0l36360z1I3S0p2j31141414",
  "000000012C3U0A2L2L0M0M3e0V0V0V0c0c3X0h2a3i1j1j3l0k3K3K1U2X2X0o2p3k0Z1Y3m0t2c2c0w373L0y0y0y103A3A131313022u3Y1A3C3M1V2e2e1D3D3D1G1G1G032v3Z0C2N2N1J1J1J1L3E3E1M1M1M042z3a0D2P2P0N2r321N3F3F1O1O1O052-3b0E2Q2Q0O2s330W0W0W",
  "00003n1P1P3N1y1y1y1R1R3g1h2Z2Z0F2R3W1S2g2g1T1T3P1W2h2h1X1X1X062q2q0G2S2S1Z1Z3T1a3I3I1b1b1b07383c0H2T2T0P2t3B1c2w2w1d1d1d082y2y0I2U2U0Q2_2_0X0X3Q1e1e1e09393d0J2V2V0R34340Y0Y3R0d2i2i0i35350u2d2d0l36360z0z3S0p2j2j141414",
  "0000001f2C3U1g2L2L0M0M3V0V0V0V0c0c3X1i2a3i1j1j3l0k3K3K0K2X2X0o2p3k0Z0Z3m1k2c2c0w37370y0y0y103A3A1313130e2k3Y1A3C3C0v2e2e1D3D3D1G1G1G0q2l3Z152N2N1J1J1J1L3E3E1M1M1M112m3a162P2P0N2r2r1N3F3F1O1O1O1E2n3b1H2Q2Q0O2s2s0W0W0W",
  "00003n1l1P3N1y1y1y1R1R3g0L2Z2Z0S2R3f242g2g1T1T3P1W3G2h1X1X1X0T2q2q0a2S2S1Z1Z3T1a3I3I1b1b1b0U2o3c0b2T2T0f2t2t1c3J2w1d1d1d0m2y2y0-2U2U0r2_2_0X0X3Q1e1e1e0x2x3d0_2V2V1234340Y0Y3R0d302i1B35351K2d2d1F36360z0z3S0p312j141414",
  "000000012C3U0A2L2L0M0M3e0V0V2W0c0c3X0h2a3i1j1j3l0k3K3K1U2X2X0o2p3k1Y0Z3m0t2c2c0w37370y0y2Y103A3A131313022u3Y1A3C3C1V2e2e1D3D3D1G1G1G032v3Z0C2N2N1J1J2f1L3E3E1M1M1M042z3a0D2P2P0N2r2r1N3F3F1O1O1O052-3b0E2Q2Q0O2s2s0W0W2O",
  "00003n1P1P3N1y1y1y1R1R3g1h2Z2Z0F2R3W1S2g2g1T1T3P1W2h2h1X1X1X062q2q0G2S2S1Z1Z3T1a3I3I1b1b1b07383c0H2T2T0P2t2t1c2w2w1d1d1d082y2y0I2U2U0Q2_2_0X0X3Q1e1e1e09393d0J2V2V0R34340Y0Y3R0d2i2i0i35350u2d2d0l36360z0z3S0p2j2j141414",
  "0000001f2C3U1g2L2L1m0M3V0V0V0V0c0c3X1i2a3i1j1j3l1t3K3K0K2X2X0o3H3k0Z0Z3m1k2c2c1w37370y0y0y103A3A1313130e2k3Y253C3C0v2e2e1D3D3D1G1G1G0q2l3Z152N2N1J1J1J1L3E3E1M1M1M112m3a162P2P0g2r2r1N3F3F1O1O1O1E2n3b1H2Q2Q0s2s2s0W0W0W",
  "00003n1l1P3N1y1y1y1R1R3g0L2Z2Z0S2R3f242g2g271T3P1W3G2h1X1X1X0T2q2q0a2S2S2A1Z3T1a3I3I1b1b1b0U2o3c0b2T2T0f2t2t1c3J2w1d1d1d0m2y2y0-2U2U0r2_2_170X3Q1e1e1e0x2x3d0_2V2V123434190Y3R0d302i1B35351K2d2d1F36361I0z3S0p312j141414",
  "000000012C3U0A2L2L0M0M3e0V0V0V0c0c3X0h2a3i1j1j3l0k3K3K1U2X2X0o2p3k1Y0Z3m0t2c2c0w37370y0y0y103A3A131313022u3Y1A3C3C1V2e2e1D3D3D1G1G1G032v3Z0C2N2N1J1J1J1L3E3E1M1M1M042z3a0D2P2P0N2r2r1N3F3F1O1O1O052-3b0E2Q2Q0O2s2s0W0W0W",
  "00003n1P1l3N1y1y1y1R1R3g1h2Z2Z1n2R3W1S2g2g1T1T3P1W2h3G1X1X1X1p2q2q0G2S2S1Z1Z3T1a3I3I1b1b1b1r383c0H2T2T0P3B2t1c2w3J1d1d1d1u2y2y0I2U2U0Q2_2_0X0X3Q1e1e1e1x393d0J2V2V0R34340Y0Y3R0d2i302635350u2d2d0l36360z0z3S0p2j31141414",
  "0000001f2C3U1g2L2L1m0M3V1z0V0V0c0c3X1i2a3i1j1j3l1t3K3K202X2X0o3H3k0Z1Y3m1k2c2c1w3737220y0y103A3A1313130e2k3Y253C3C282e2e1D3D3D1G1G1G0q2l3Z152N2N2B1J1J1L3E3E1M1M1M112m3a162P2P0g2r2r1N3F3F1O1O1O1E2n3b1H2Q2Q0s2s2s180W0W",
  "00003n1l1P3N1y1y1y1R1R3g0L2Z2Z0S2R3f242g2g271T3P1W3G2h1X1X1X0T2q2q0a2S2S2A1Z3T1a3I3I1b1b1b0U2o3c0b2T2T0f2t2t1c3J2w1d1d1d0m2y2y0-2U2U0r2_2_170X3Q1e1e1e0x2x3d0_2V2V123434190Y3R0d302i1B35351K2d2d1F36361I0z3S0p312j141414",
  "0000001l2C3U0A2L2L0M1m3e0V0V0V0c0c3h242a3i1j1j3l0k3K3K1U2X2X0o2p3H1Y0Z3m0t2c2c0w3L370y0y0y103A3A1313131o2u3Y1A3M3C1V2e2e1D3D3D1G1G1G1q2v3Z0C2N2N1J1J1J1L3E3E1M1M1M1s2z3a0D2P2P0N322r1N3F3F1O1O1O1v2-3b0E2Q2Q0O332s0W0W0W",
  "00003n1P1l3N1y1y1y1R1R3g1h2Z2Z1n2R3W1S2g2g1T273P1W2h3G1X1X1X1p2q2q1-2S2S1Z2A3T1a3I3I1b1b1b1r383c1_2T2T0P3B2t1c2w3J1d1d1d1u2y2y212U2U0Q2_2_0X173Q1e1e1e1x393d232V2V0R34340Y193R0d2i30263535292d2d0l36360z1I3S0p2j31141414"
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked_good_tiles : ∀ t ∈ goodTiles, validTile goodAtoms t := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked_extra_tiles : ∀ jt ∈ extraTiles, jt.1 ≤ 2 ∧ validTile (extraAtoms jt.1) jt.2 := by decide

-- Number of coset pairs needed for e four-stars in the generic construction.
def rneed (e : Nat) : Nat := 4 * (e/6) + ([0,1,2,3,3,4] : List Nat).getD (e%6) 100

def kmin (e a z b : Nat) : Nat := (4*e+3*(a+z)+7+17-(6*b+3))/18

def msize (k b : Nat) : Nat := 18*k+6*b+3

def decode (c : Char) : Nat := alphabet.toList.idxOf c

def recipeAt (e a z b : Nat) : String :=
  let row := (rows.getD e "").toList
  let j := 2*(18*a+3*z+b)
  let i := 64*decode (row.getD j ' ') + decode (row.getD (j+1) ' ')
  recipes.getD i ""

structure Recipe where
  extra : Nat
  good : List Nat
  deriving Repr

def getRecipe (e a z b : Nat) : Recipe :=
  let cs := (recipeAt e a z b).toList
  ⟨decode (cs.headD ' '), cs.tail.map decode⟩

def chosenExtra (r : Recipe) : Nat × Tile := extraTiles.getD r.extra (100, [])
def chosenGood (r : Recipe) : List Tile := r.good.map (fun j => goodTiles.getD j [])
def allChosen (r : Recipe) : Tile := (chosenExtra r).2 ++ (chosenGood r).flatten

-- Certificate requirements. Every checked recipe includes actual valid packet
-- templates, uses no more good blocks and spare coset pairs than available,
-- produces exactly the requested triples, and leaves enough generic coset pairs
-- to realize the remaining stars and the maximum permitted number of inverse pairs.
def recipeOK (e a z b : Nat) (r : Recipe) : Prop :=
  let k := kmin e a z b
  let t := allChosen r
  let j := (chosenExtra r).1
  let e' := e-es t
  let r' := 3*(k-r.good.length)+b-j
  r.extra < extraTiles.length ∧ (∀ i ∈ r.good, i < goodTiles.length) ∧
  j ≤ b ∧ r.good.length ≤ k ∧ es t ≤ e ∧ as_ t = a ∧ zs t = z ∧
  rneed e' ≤ r' ∧ 4*e'+2*(e'%2) ≤ 6*r' ∧
  (msize k b - (4*e+3*(a+z)) - 7)/2 ≤ ps t + (6*r'-4*e'-2*(e'%2))/2

instance (e a z b : Nat) (r : Recipe) : Decidable (recipeOK e a z b r) := by
  unfold recipeOK
  infer_instance

def rowOK (e : Nat) : Bool :=
  (List.range 6).all (fun a => (List.range 6).all (fun z => (List.range 3).all (fun b => decide (recipeOK e a z b (getRecipe e a z b)))))

-- Split reductions to keep kernel recursion depth and allocation modest.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row0 : rowOK 0 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row1 : rowOK 1 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row2 : rowOK 2 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row3 : rowOK 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row4 : rowOK 4 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row5 : rowOK 5 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row6 : rowOK 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row7 : rowOK 7 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row8 : rowOK 8 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row9 : rowOK 9 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row10 : rowOK 10 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row11 : rowOK 11 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row12 : rowOK 12 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row13 : rowOK 13 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row14 : rowOK 14 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row15 : rowOK 15 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row16 : rowOK 16 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row17 : rowOK 17 = true := by decide

theorem checked_rows (e : Fin 18) : rowOK e.val = true := by
  have he : e.val < 18 := e.isLt
  have h : e.val = 0 ∨ e.val = 1 ∨ e.val = 2 ∨ e.val = 3 ∨ e.val = 4 ∨ e.val = 5 ∨ e.val = 6 ∨ e.val = 7 ∨ e.val = 8 ∨ e.val = 9 ∨ e.val = 10 ∨ e.val = 11 ∨ e.val = 12 ∨ e.val = 13 ∨ e.val = 14 ∨ e.val = 15 ∨ e.val = 16 ∨ e.val = 17 := by omega
  rcases h with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15 | h16 | h17
  · rw [h0]; exact row0
  · rw [h1]; exact row1
  · rw [h2]; exact row2
  · rw [h3]; exact row3
  · rw [h4]; exact row4
  · rw [h5]; exact row5
  · rw [h6]; exact row6
  · rw [h7]; exact row7
  · rw [h8]; exact row8
  · rw [h9]; exact row9
  · rw [h10]; exact row10
  · rw [h11]; exact row11
  · rw [h12]; exact row12
  · rw [h13]; exact row13
  · rw [h14]; exact row14
  · rw [h15]; exact row15
  · rw [h16]; exact row16
  · rw [h17]; exact row17

theorem all_residues (e a z b : Nat) (he : e < 18) (ha : a < 6) (hz : z < 6) (hb : b < 3) :
    recipeOK e a z b (getRecipe e a z b) := by
  have h := checked_rows ⟨e,he⟩
  simp only [rowOK, List.all_eq_true, List.mem_range, decide_eq_true_eq] at h
  exact h a ha z hz b hb

-- Arbitrary packet counts reduce to these residues by removing pure, exact
-- groups of 18 stars or 6 same-type triples, with no wastage.
def usedBlocks (e a z : Nat) : Nat := 4*(e/18)+a/6+z/6

theorem used_eq (e a z : Nat) :
    18*usedBlocks e a z + 4*(e%18)+3*(a%6+z%6) = 4*e+3*(a+z) := by
  unfold usedBlocks
  omega

theorem enough_blocks (e a z p k b : Nat) (hb : b ≤ 2)
    (h : 4*e+3*(a+z)+2*p+7 ≤ msize k b) : usedBlocks e a z ≤ k := by
  have hh := used_eq e a z
  unfold msize at h
  omega

theorem kmin_le (e a z k b : Nat) (h : 4*e+3*(a+z)+7 ≤ msize k b) : kmin e a z b ≤ k := by
  unfold kmin msize at *
  omega

theorem residual_capacity (e a z p k b : Nat)
    (hb : b ≤ 2) (h : 4*e+3*(a+z)+2*p+7 ≤ msize k b) :
    let e' := e%18
    let a' := a%6
    let z' := z%6
    let k' := k-usedBlocks e a z
    let k₀ := kmin e' a' z' b
    k₀ ≤ k' ∧ p ≤ (msize k₀ b - (4*e'+3*(a'+z')) - 7)/2 + 9*(k'-k₀) := by
  dsimp
  have hh := used_eq e a z
  have hu := enough_blocks e a z p k b hb h
  have hr : 4*(e%18)+3*(a%6+z%6)+2*p+7 ≤ msize (k-usedBlocks e a z) b := by
    unfold msize at *
    omega
  have hk := kmin_le (e%18) (a%6) (z%6) (k-usedBlocks e a z) b (by omega : _)
  constructor
  · exact hk
  · unfold msize kmin at *
    omega

-- Explicit group order rounding: every n has an odd multiple of 3 in [n+7,n+12].
theorem choose_order (n : Nat) : ∃ m : Nat, m%6=3 ∧ n+7 ≤ m ∧ m ≤ n+12 := by
  let m := n+7 + (3+6-(n+7)%6)%6
  refine ⟨m,?_,?_,?_⟩ <;> dsimp [m] <;> omega

#print axioms checked_good_tiles
#print axioms checked_extra_tiles
#print axioms all_residues
#print axioms residual_capacity
#print axioms choose_order

end IrregularPacketsAgent54
