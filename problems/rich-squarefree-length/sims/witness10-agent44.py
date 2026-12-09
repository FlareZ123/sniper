from pathlib import Path
w9=Path(__file__).with_name("witness9-agent44.txt").read_text().strip()
w=w9+"9"+w9[::-1]
p={""}
for i in range(len(w)):
    for j in (i,i+1):
        a,b=i,j
        while a>=0 and b<len(w) and w[a]==w[b]:
            p.add(w[a:b+1]); a-=1; b+=1
assert len(w)==1259 and len(set(w))==10 and len(p)==1260
assert all(w[i:i+k]!=w[i+k:i+2*k] for i in range(len(w)) for k in range(1,(len(w)-i)//2+1))
print(len(w),len(set(w)),len(p),"zero squares")
