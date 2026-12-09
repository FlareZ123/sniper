"""Independent exact transcription of necessary count constraints.

No author code imported. Counts are (left leaf, centre, right leaf), left<=right.
Only necessary constraints are applied: retaining an infeasible triple is safe.
"""
import json

def edge_passes(p, q, m):
    # Compare sums of the largest p own and next q-1 target ranks.
    low, high = min(p, q), max(p, q)
    if high >= low+2:
        own = low*(2*m-low+1)
        target = (high-1)*(2*m-2*low-high+2)
        if target > own:
            return False
    # Compare the common-ranking total with minimum edge score sum.
    return 3*(p+q)*(p+q+1) <= 2*m*(m+1)+6*m

def heavy_leaf_passes(heavy, other, centre, terminal, length, m):
    # Proposition 3.2: an agent with >=3 terminal turns is a leaf;
    # centre is absent terminally and the other leaf starts after it ends.
    if (terminal-2)*(2*length+terminal-1)>2*length+heavy-2:
        return False
    retained_centre = (centre-1)*(2*m-centre+2)
    largest_other_after_centre = other*(2*(m-centre)-other+1)
    return largest_other_after_centre >= retained_centre

def possible_terminal_counts(a, b, c):
    m=a+b+c
    length=a//3+1
    for y in range(min(2,b,length)+1):
        # If centre has 1 terminal pick, neither leaf can have >=3.
        # If centre has 2, both leaves have at most 1 (busy independence).
        max_leaf = 1 if y==2 else (2 if y==1 else length)
        for x in range(max(0,length-y-min(c,max_leaf)), min(a,max_leaf,length-y)+1):
            z=length-y-x
            if x>=3 and z>=3:
                continue
            if x>=3 and not heavy_leaf_passes(a,c,b,x,length,m):
                continue
            if z>=3 and not heavy_leaf_passes(c,a,b,z,length,m):
                continue
            return True
    return False

def main():
    survivors={}
    triples_checked=0
    edges_passed=0
    for m in range(4,357):
        accepted=[]
        for a in range(1,(m-1)//2+1):
            for b in range(1,m-2*a+1):
                c=m-a-b
                triples_checked+=1
                if edge_passes(a,b,m) and edge_passes(b,c,m):
                    edges_passed+=1
                    if possible_terminal_counts(a,b,c):
                        accepted.append([a,b,c])
        if accepted:
            survivors[m]=accepted
    result={"triples_checked":triples_checked,"edge_filter_survivors":edges_passed,
            "maximum_surviving_length":max(survivors),
            "terminal_triples_at_maximum":survivors[max(survivors)],
            "survivor_counts":{str(m):len(v) for m,v in survivors.items()},
            "excluded_lengths": [m for m in range(4,357) if m not in survivors]}
    assert max(survivors)==69 and survivors[69]==[[14,20,35]]
    assert all(m not in survivors for m in range(70,357))
    print(json.dumps(result,sort_keys=True,indent=2))

if __name__=="__main__":
    main()
