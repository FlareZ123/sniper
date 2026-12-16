"""Exact replay of the hierarchical-hole construction, using doubled distances.
No external libraries. The finite checks support, not replace, the all-N proof.
"""

def missing(intervals):
    n=len(intervals)
    # Sentinel safely beyond all finite endpoint comparisons.
    inf=100*(intervals[-1][1]-intervals[0][0]+1)
    L=[-inf]+[b for a,b in intervals]
    R=[a for a,b in intervals]+[inf]
    out=[]
    for j in range(n):
        for k in range(j+1,n+1):
            for i in range(j,k):
                a,b=intervals[i]
                lo=max(0,L[k]-R[j],2*(a-R[j]),2*(L[k]-b))
                hi=min(R[k]-L[j],2*(R[k]-a),2*(b-L[j]))
                if lo<hi:out.append((lo,hi))
    merged=[]
    for a,b in sorted(out):
        if not merged or a>=merged[-1][1]:merged.append([a,b])
        else:merged[-1][1]=max(merged[-1][1],b)
    assert merged[-1][1]>=inf
    merged[-1][1]=None
    return [tuple(x) for x in merged]

def hierarchy(n):
    assert n>=2
    h=n-1;D={j:(h+1)*10**(h-j+1) for j in range(1,h+1)}
    L=10*D[1]
    left={j:L-D[j]-j for j in D};right={j:L-D[j] for j in D}
    intervals=[(0,left[1])]+[(right[j],left[j+1]) for j in range(1,h)]+[(right[h],L)]
    predicted=[]
    for j in D:
        for k in range(j+1,h+1):predicted.append((D[j]-D[k]-k,D[j]-D[k]+j))
        for l in range(j,h+1):
            lo=D[j] if l==j else 2*(D[j]-D[l])
            hi=2*(D[j]+j-(D[l+1]+l+1 if l<h else 0))
            predicted.append((lo,hi))
    predicted.sort();predicted.append((left[1],None))
    assert all(a<b for a,b in intervals) and len(intervals)==n
    assert len(predicted)==1+(n-1)**2
    assert all(a<b<c for (a,b),(c,d) in zip(predicted,predicted[1:]))
    assert missing(intervals)==predicted
    return len(predicted)

if __name__=='__main__':
    assert missing([(0,2)])==[(2,None)]
    for n in range(2,81):hierarchy(n)
    print('PASS: all exact missing components, N=1..80; last count',hierarchy(80))
