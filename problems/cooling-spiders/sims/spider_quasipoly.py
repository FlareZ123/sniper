"""Quasipolynomial exact cooling solver for explicit spiders (standard library)."""


def mixed_bound(H,c):
    return (max(0,(H-2+2*c)//3)+1).bit_length()-1


def pure_feasible(legs,c,markers,target):
    # Each marker records (x,y,X,Y), with a reserved arm and verified cost.
    phases=[[],[]]
    for side in range(2):
        start=0
        for marker in markers:
            end=marker[side]
            if end<start:return False
            phases[side].append((start,end)); start=marker[2+side]
        if target[side]<start:return False
        phases[side].append((start,target[side]))
    k=len(markers)+1

    def close(side,j,z):
        while j<k and z==phases[side][j][1]:
            j+=1
            z=phases[side][j][0] if j<k else 0
        return j,z

    left=close(0,0,0);right=close(1,0,0)
    states={(left,right)}
    for L in sorted(legs):
        nxt=set(states)
        for s in states:
            for i,(j,z) in enumerate(s):
                if j==k:continue
                u=min(phases[i][j][1],max(z,(L+z+c)//2))
                if u>z:
                    p=close(i,j,u)
                    nxt.add((p,s[1]) if i==0 else (s[0],p))
        states=nxt
        if ((k,0),(k,0)) in states:return True
    return ((k,0),(k,0)) in states


def feasible(legs,c,target,terminal=False):
    legs=tuple(sorted(legs));H=max(legs);a,b=target
    if a<0 or b<0 or a>H+c-1:return False
    if b>H+c-1+int(terminal):return False
    if terminal and b<1+c:return False
    bound=mixed_bound(H,c)

    def search(remaining,markers,previous,w,r):
        u,v=previous
        if not r and not terminal:
            return pure_feasible(remaining,c,markers,target)
        if len(remaining)<r+int(terminal):return False
        special=(r==0)
        for i,L in enumerate(remaining):
            if i and L==remaining[i-1]:continue
            others=remaining[:i]+remaining[i+1:]
            if special:
                # Final right marker uses the duplicated last event.
                for y in range(v,b):
                    for x in range(u,a+1):
                        for X in range(x,a+1):
                            if X==x:
                                cost=2*b-y-c-1
                            else:
                                cost=2*X+2*b+min(X,b)-x-y-2*c-1-int(b<=X)
                            if cost>L:break
                            if pure_feasible(others,c,markers+[(x,y,X,b)],target):return True
            else:
                for X in range(max(u+1,2*w+1),a+1):
                    for Y in range(max(v+1,2*w+1),b+1-int(terminal)):
                        if X>L+c-1 or Y>L+c-1:continue
                        for x in range(u,X):
                            for y in range(v,Y):
                                if 2*X+2*Y+min(X,Y)-x-y-2*c>L:continue
                                if search(others,markers+[(x,y,X,Y)],(X,Y),min(X,Y),r-1):return True
        return False

    return any(search(legs,[],(0,0),0,r) for r in range(min(bound,len(legs)-int(terminal))+1))


def solve(legs):
    H=max(legs); M=0
    for total in range(2*H,-1,-1):
        if any(feasible(legs,c,(x,total-1+c-x)) for c in (0,1)
               for x in range(H+c-1,-1,-1) if 0<=total-1+c-x<=x):
            M=total;break
    # There is at most one propagation-only round after the last source.
    for c in (0,1):
        for x in range(H+c-1,-1,-1):
            if feasible(legs,c,(x,M+c-x),True):return M,M+1
    return M,M


if __name__=='__main__':
    import sys
    print(*solve(tuple(map(int,sys.argv[1:]))))
