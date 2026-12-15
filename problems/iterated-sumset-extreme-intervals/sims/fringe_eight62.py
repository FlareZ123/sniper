# Independent exact finite check for the parametric family.
count=0
for s in range(2,13):
    p=2*s+1; D=s*(2*s-3)
    for h in range(max(3,2*s-2),D+3):
        c=h*p-D; b=c+p-1
        A=[0,1,2,p,c,c+1,b-1,b]
        t=2*c-1
        assert A==sorted(set(A)) and b<t<(h-1)*b
        z=1
        for _ in range(h):
            z=__import__('functools').reduce(int.__or__,(z<<a for a in A))
        assert z==((1<<(h*b+1))-1)^(1<<t), (s,h)
        count+=1
print(f"Exact singleton-hole identity passed for {count} parameter pairs.")
