#!/usr/bin/env python3
"""Exhaustive exact search for two-group reflection-conflict biclique cuts.

For two distinct modulus groups G,H, subsets S subset G and T subset H form
a conflict biclique when every pair (r,s) in S x T has pair_mask(r,s)==3.
Then no literal cover can select a row from both S and T, so
sum_{r in S union T} z_r <= 1 is valid. The search enumerates every maximal
T for every nonempty S on the smaller side. Since every exact LP coordinate
is strictly positive, maximal T is at least as strong as any sub-biclique.
"""
import ast
import json
import time
from pathlib import Path

from search_signed_cycles_agent1 import load_certificate, folded, pair_mask

def subset_sums(indices, x0):
    sums=[0]*(1<<len(indices))
    for mask in range(1,1<<len(indices)):
        bit=mask & -mask
        j=bit.bit_length()-1
        sums[mask]=sums[mask^bit]+int(x0[indices[j]])
    return sums

def fixture_data(rows, lookup, x0, K, L, e, err, folds):
    source=Path(__file__).with_name("m405_fractional51.py").read_text()
    tree=ast.parse(source)
    fixtures=None
    for node in ast.walk(tree):
        if isinstance(node,ast.Assign) and any(isinstance(t,ast.Name) and t.id=="fixtures" for t in node.targets):
            try:
                fixtures=ast.literal_eval(node.value)
                break
            except Exception:
                pass
    if fixtures is None:
        fixtures=[]
    known=set()
    summaries=[]
    for name,sets,bits in fixtures:
        first=sets[0] if sets else []
        if isinstance(first,(list,tuple)) and len(first)==3 and all(isinstance(v,int) for v in first):
            normalized=[[tuple(row)] for row in sets]
        else:
            normalized=[[tuple(row) for row in group] for group in sets]
        ids=[[lookup[row] for row in group] for group in normalized]
        m=len(ids)
        parity=0
        for bit in bits: parity ^= int(bit)
        assert parity==1
        for i in range(m):
            for r in ids[i]:
                for s in ids[(i+1)%m]:
                    assert pair_mask(folds[r],folds[s]) & (1<<int(bits[i]))
        union=[r for group in ids for r in group]
        gap=(sum(int(x0[r]) for r in union)-(m-1)*L)*(K-e)-len(union)*err
        assert gap>0
        known.add(frozenset(union))
        summaries.append({"name":name,"groups":[len(g) for g in ids],"gap_numerator":str(gap)})
    # Preserve the four published fixtures even if their source assignment is
    # later refactored away from an AST-literal list.
    fallback=[
        [(252,237,7),(315,111,6),(378,111,5)],
        [(205,156,9),(257,202,7),(247,50,8),(274,87,7)],
        [(252,237,7),(252,238,7),(315,110,6),(315,111,6),
         (378,110,5),(378,111,5),(378,112,5)],
        [(201,193,9),(201,194,9),(201,195,9),(201,196,9),(202,192,9)],
    ]
    for fixture in fallback:
        if all(tuple(row) in lookup for row in fixture):
            known.add(frozenset(lookup[tuple(row)] for row in fixture))
    return known,summaries

def main():
    started=time.time()
    rows,x0,K,L,e,err=load_certificate()
    folds=[folded(row) for row in rows]
    lookup={row:i for i,row in enumerate(rows)}
    known,known_summaries=fixture_data(rows,lookup,x0,K,L,e,err,folds)
    groups={}
    for i,(d,_,_) in enumerate(rows):
        groups.setdefault(d,[]).append(i)
    group_ids=sorted(groups)
    group_sums={g:subset_sums(groups[g],x0) for g in group_ids}
    assert all(int(x0[i])*(K-e)>err for i in range(len(rows)))

    node_limit=50_000_000
    nodes=0
    pair_count=0
    conflict_pair_count=0
    new_count=0
    seen=set()
    top=[]
    limit_hit=False

    for gi,g in enumerate(group_ids):
        for h in group_ids[gi+1:]:
            g_rows,h_rows=groups[g],groups[h]
            ng,nh=len(g_rows),len(h_rows)
            conflict_gh=[0]*ng
            conflict_hg=[0]*nh
            any_conflict=False
            for i,ri in enumerate(g_rows):
                for j,rj in enumerate(h_rows):
                    if pair_mask(folds[ri],folds[rj])==3:
                        conflict_gh[i] |= 1<<j
                        conflict_hg[j] |= 1<<i
                        any_conflict=True
                        conflict_pair_count+=1
            if not any_conflict:
                continue
            pair_count+=1
            if ng<=nh:
                left,right,neigh=g_rows,h_rows,conflict_gh
                left_group,right_group=g,h
                right_sums=group_sums[h]
            else:
                left,right,neigh=h_rows,g_rows,conflict_hg
                left_group,right_group=h,g
                right_sums=group_sums[g]
            full=(1<<len(right))-1

            def visit(start,common,chosen,sum_left):
                nonlocal nodes,new_count,limit_hit,top
                nodes+=1
                if nodes>node_limit:
                    limit_hit=True
                    return True
                for p in range(start,len(left)):
                    new_common=common & neigh[p]
                    if not new_common:
                        continue
                    row=left[p]
                    new_chosen=chosen+[row]
                    new_sum_left=sum_left+int(x0[row])
                    q=len(new_chosen)+new_common.bit_count()
                    total_x0=new_sum_left+right_sums[new_common]
                    gap=(total_x0-L)*(K-e)-q*err
                    if gap>0:
                        right_rows=[]
                        mask=new_common
                        while mask:
                            bit=mask & -mask
                            right_rows.append(right[bit.bit_length()-1])
                            mask ^= bit
                        union=new_chosen+right_rows
                        key=frozenset(union)
                        if key not in known and key not in seen:
                            assert all(pair_mask(folds[a],folds[b])==3 for a in new_chosen for b in right_rows)
                            assert len({rows[i][0] for i in new_chosen})==1
                            assert len({rows[i][0] for i in right_rows})==1
                            seen.add(key)
                            new_count+=1
                            candidate={
                                "groups":[left_group,right_group],
                                "left_rows":[list(rows[i]) for i in new_chosen],
                                "right_rows":[list(rows[i]) for i in right_rows],
                                "rhs":1,
                                "gap_numerator":str(gap),
                                "row_count":q,
                            }
                            top.append(candidate)
                            top.sort(key=lambda c:int(c["gap_numerator"]),reverse=True)
                            if len(top)>20: top=top[:20]
                    if visit(p+1,new_common,new_chosen,new_sum_left):
                        return True
                return False

            if visit(0,full,[],0):
                break
        if limit_hit:
            break

    if new_count:
        status="new-two-group-conflict-biclique"
    elif limit_hit:
        status="bounded-search-incomplete"
    else:
        status="no-new-two-group-conflict-biclique"

    result={
        "status":status,
        "support_rows":len(rows),
        "groups":len(group_ids),
        "max_group_size":max(map(len,groups.values())),
        "group_pairs_with_conflicts":pair_count,
        "individual_conflict_pairs":conflict_pair_count,
        "subset_nodes":nodes,
        "known_fixtures":known_summaries,
        "new_cut_count":new_count,
        "top_new_cuts":top,
        "search_complete":not limit_hit,
        "elapsed_seconds":round(time.time()-started,3),
    }
    out=Path(__file__).with_name("agent1_conflict_bicliques.json")
    out.write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps(result,indent=2))

if __name__=="__main__":
    main()
