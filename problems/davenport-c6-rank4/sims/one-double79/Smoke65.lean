import BucketMeet65
open MeetPairs79 FastMask65 FastMeet65 BucketMeet65
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000

def basis : List V := [decode 1,decode 5,decode 25,decode 125]
def Spos : V := (4,3,3,3)
def Sneg : V := (3,0,0,0)
def noForbidden (_ : V) : Bool := false
-- The positive witness needs four repeated-index blocks (4,3,3,3).
#eval fastSurvivor basis noForbidden Spos
#eval fastSurvivor (basis.take 3) noForbidden Sneg
example : fastSurvivor basis noForbidden Spos = true := by decide
example : fastSurvivor (basis.take 3) noForbidden Sneg = false := by decide
-- Forbidding e0+e1 rejects every sequence whose total requires both axes.
def crossForbidden (x : V) : Bool := decide (x = decode 6)
#eval fastSurvivor basis crossForbidden Spos
example : fastSurvivor basis crossForbidden Spos = false := by decide
