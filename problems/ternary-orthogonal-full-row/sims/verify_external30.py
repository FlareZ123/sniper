from pathlib import Path
lines=[s for s in Path(__file__).with_name("external30.txt").read_text().splitlines() if s and not s.startswith("#")]
A=[[{"+":1,"-":-1,"0":0}[x] for x in s] for s in lines]
assert len(A)==30 and all(len(r)==30 for r in A)
assert all(r[0]==1 for r in A)
assert [[sum(r[i]*r[j] for r in A) for j in range(30)] for i in range(30)]==[[([30]*2+[12]*10+[20]*18)[i] if i==j else 0 for j in range(30)] for i in range(30)]
print("external order-30 witness verified")
