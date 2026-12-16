import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def bit (w i : Nat) : Nat := (w / (2 ^ i)) % 2

def interval (w i m : Nat) : Nat := ((List.range m).map fun j => bit w (i+j)).sum

def ok (w : Nat) : Bool := (List.range 12).all fun k =>
  let m := k+1
  m % 3 == 0 || (List.range (13-m)).all fun i =>
    m/3 <= interval w i m && interval w i m <= (m+2)/3

def lag (w d : Nat) : Nat := ((List.range (12-d)).map fun i => bit w i * bit w (i+d)).sum

def check (w : Nat) : Bool := !ok w ||
  lag w 2 + lag w 4 + lag w 8 + lag w 10 + 2 * lag w 11 <=
    lag w 3 + 2 * lag w 6 + lag w 9

-- Coverage of this explicit 61-word list is checked by the exact Python script.
def words : List Nat := [292,293,296,297,324,325,328,329,548,549,552,553,580,581,584,585,586,593,594,649,650,657,658,1097,1098,1105,1106,1161,1162,1169,1170,1172,1186,1188,1298,1300,1314,1316,2194,2196,2210,2212,2322,2324,2338,2340,2341,2344,2345,2372,2373,2376,2377,2596,2597,2600,2601,2628,2629,2632,2633]
theorem words_ok : words.all ok = true := by decide
theorem words_check : words.all check = true := by decide
theorem word_count : words.length = 61 := by decide
theorem moment_contradiction : ¬ ((12-2 : Nat) + (12-4) + (12-8) + (12-10) + 2*(12-11) <= (12-3) + 2*(12-6) + (12-9)) := by decide
#print axioms words_ok
#print axioms words_check
#print axioms word_count
#print axioms moment_contradiction
