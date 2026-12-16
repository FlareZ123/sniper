from group_factor_agent50 import *

def exact_deficiency(sizes, unions, k, t, h):
    a=max(k-h,0);b=k-a;D=max(t-a,0)
    ans=0
    for s,u in zip(sizes,unions):
        E=max(0,u-h-s*a)
        q,z=divmod(E,b) if b else (0,0)
        assert E<=s*b
        ans+=(s-q)*D-min(D,z)
    return ans

def exact_extremal(sizes, unions, k, h):
    rows=[];nextc=h
    for s,u in zip(sizes,unions):
        if u<=h:
            for i in range(s):
                rows.append(sum(1<<((i*k+j)%u) for j in range(k))) if k else rows.append(0)
            continue
        v=u-h;a=max(0,k-h);b=k-a
        if v<=s*a:
            outs=[sum(1<<(nextc+(i*a+j)%v) for j in range(a)) for i in range(s)]
            ds=[a]*s
        else:
            E=v-s*a;ds=[];off=0;outs=[]
            for i in range(s):
                x=min(E,b);E-=x;d=a+x;ds.append(d)
                outs.append(((1<<d)-1)<<(nextc+off));off+=d
            assert E==0 and off==v
        off=0
        for d,out in zip(ds,outs):
            inside=k-d
            rows.append(out|sum(1<<((off+j)%h) for j in range(inside)))
            off+=inside
        assert off>=h
        nextc+=v
    return rows

def test():
    rng=Random(20261202);num=0;better=0;ex=None
    for _ in range(10000):
        g=rng.randint(1,7);s=[rng.randint(1,5) for i in range(g)]
        k=rng.randint(1,8);u=[rng.randint(k,a*k) for a in s]
        h=rng.randrange(sum(s));rows=exact_extremal(s,u,k,h)
        assert group_profile(rows,s)==tuple(u) and all(a.bit_count()==k for a in rows)
        for t in range(1,k+1):
            lhs=sum(max(0,t-(a & ~((1<<h)-1)).bit_count()) for a in rows)
            assert lhs==exact_deficiency(s,u,k,t,h)
            assert lhs<=worst_deficiency(s,u,k,t,h)
            if lhs<worst_deficiency(s,u,k,t,h):better+=1
            num+=1
        if ex is None:
            D0=max(t for t in range(k+1) if guaranteed(s,u,k,t))
            D1=max(t for t in range(k+1) if all(exact_deficiency(s,u,k,t,j)<=t*j for j in range(sum(s))))
            if D1>D0:ex=(s,u,k,D0,D1)
    print(num,'exact-row profile equalities,',better,'strict cut improvements; example:',ex)
if __name__=='__main__':test()
