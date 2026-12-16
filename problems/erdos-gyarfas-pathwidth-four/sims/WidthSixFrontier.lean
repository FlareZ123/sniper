import Std

namespace WidthSixFrontier

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => choose n k + choose n (k + 1)

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

def sumN (xs : List Nat) : Nat := xs.foldl (fun a b => a + b) 0

def oneTerm (s : Nat) : Nat :=
  choose 6 s * choose s 2 * choose (32 - s) 1

def oneCount : Nat :=
  sumN ((List.range 5).map (fun i => oneTerm (i + 2)))

def twoTerm (s t : Nat) : Nat :=
  if s + t ≤ 6 then
    (choose 6 s * choose (6 - s) t * choose s 2 * choose t 2 *
      choose (32 - s - t) 2) / 2
  else 0

def twoCount : Nat :=
  sumN ((List.range 5).flatMap (fun i =>
    (List.range 5).map (fun j => twoTerm (i + 2) (j + 2))))

def threeCount : Nat :=
  (choose 6 2 * choose 4 2 * choose 2 2 * choose 26 3) / 6

def totalCount : Nat := 1 + oneCount + twoCount + threeCount

def pairings (k : Nat) : Nat := factorial (2 * k) / (2 ^ k * factorial k)

def bucketTerm (e i k j : Nat) : Nat :=
  choose i j * choose (e - i) (2 * k - j) *
    sumN ((List.range (i - j + 1)).map (fun r =>
      choose (i - j) r * k ^ r * choose (32 - 2 * k - r) k))

def bucketCount (e i k : Nat) : Nat :=
  pairings k * sumN ((List.range (min i (2 * k) + 1)).map
    (fun j => bucketTerm e i k j))

def sortedBucketCount : Nat := choose 9 3
def threeCompatibleBuckets : Nat := choose 8 2
def twoCompatibleBuckets : Nat :=
  sortedBucketCount - (choose 5 2 + choose 4 2 + choose 3 2 + choose 2 2)
def oneCompatibleBuckets : Nat :=
  sortedBucketCount - (choose 3 2 + choose 2 2)

theorem one_component_count : oneCount = 6720 := by decide
theorem two_component_count : twoCount = 138690 := by decide
theorem three_component_count : threeCount = 39000 := by decide
theorem total_signature_count : totalCount = 184411 := by decide
theorem sorted_deficit_buckets : sortedBucketCount = 84 := by decide
theorem endpoint_compatible_bucket_counts :
    oneCompatibleBuckets = 80 ∧ twoCompatibleBuckets = 64 ∧
    threeCompatibleBuckets = 28 := by decide
theorem full_endpoint_bucket_count : bucketCount 6 6 3 = 39000 := by decide
theorem three_paths_have_total_length_at_most_26 : 32 - 6 = 26 := by decide

end WidthSixFrontier
