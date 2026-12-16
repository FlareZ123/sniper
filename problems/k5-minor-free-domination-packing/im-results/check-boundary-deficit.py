from itertools import product
counts={}
for d in range(2,6):
    nchecked=0; valid=0
    for b in product((False,True),repeat=d):
        q=sum(b)
        if q>3: continue
        for k in product(range(5),repeat=d):
            nchecked+=1
            if d==2 and all(x<2 for x in k): continue
            if any((x==1 and not (b[i] and b[(i+1)%d])) or (x==3 and not (b[i] or b[(i+1)%d])) for i,x in enumerate(k)):continue
            ed=set(); tw=set()
            for i,x in enumerate(k):
                j=(i+1)%d
                if x==0: ed.update(((i,j),(j,i)))
                elif x==2: tw.update(((i,j),(j,i)))
            close=lambda i,j:i==j or (i,j) in ed or (i,j) in tw or any((i,t) in ed and (t,j) in ed for t in range(d))
            if not all(any(not close(i,j) for j in range(d)) for i in range(d)):continue
            valid+=1
            T=sum(0 if x<2 else 1 if x==2 else 2 for x in k)
            delta=max(0,6-d-T)
            assert delta<=q and (q==0 or q==d or delta<q),(d,b,k,delta)
    counts[d]=(nchecked,valid)
print(counts)
