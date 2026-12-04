#!/usr/bin/env python3
"""Exhaustive exact diagnostic for the two P3 tail inequalities (not a proof)."""
def words(counts):
    counts=list(counts)
    w=[]
    def visit():
        if not any(counts):
            yield tuple(w)
            return
        for i,k in enumerate(counts):
            if k:
                counts[i]-=1
                w.append(i)
                yield from visit()
                w.pop()
                counts[i]+=1
    return visit()

def walk(w,i,j,h):
    retain=w.count(j)-h
    H=seen=0
    walks=[]
    for x in w:
        if x==i: H-=1
        elif x==j:
            seen+=1
            if seen<=retain: H+=1
        walks.append(H)
    return walks

def defect(w,i,j,h):
    z=walk(w,i,j,h)
    J=z[-1]; ans=0
    for x,u in zip(reversed(w),reversed(z)):
        J=max(J,u)
        ans+=u if x in (i,j) else J
    return ans

def main():
    arcs=((0,1),(1,0),(1,2),(2,1))
    center=leaf=0
    for h in (1,2):
        for u in range(h+1):
            for v in range(h+1):
                A=h+u; C=h+v
                bound=(A+C)*(A+C+1)//2+3*h*h+h-(u*(u+1)+v*(v+1))//2+C*(h-u)+A*(h-v)
                for w in words((A,h,C)):
                    S=-sum(defect(w,i,j,h) for i,j in arcs)
                    assert S<=bound,(h,u,v,w,S,bound)
                    center+=1
        for u in range(h+1):
            for v in range(u+h+1):
                if abs(v-u)>h: continue
                for w in words((h,h+u,h+v)):
                    K=max(0,*(max(walk(w,i,j,h)) for i,j in arcs))
                    D=[sum([len(w)-t for t,x in enumerate(w) if x==i][-h:]) for i in range(3)]
                    bound=4*h*h+h+h*(abs(u-v)-u-min(u,v))+5*h*K
                    assert D[1]+D[2]<=bound,(h,u,v,K,D,bound,w)
                    leaf+=1
    print(f"PASS {center} center-first, {leaf} leaf-first tails")

if __name__=="__main__":
    main()
