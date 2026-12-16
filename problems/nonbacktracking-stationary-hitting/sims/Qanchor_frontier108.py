#!/usr/bin/env python3
"""Apply new exact gates only to residual W rows from a pinned baseline."""
import argparse,json,traceback
from collections import Counter,defaultdict
import Qdeep108 as d
import Qfront108 as v
from Qanchor108 import gate

def signature(g):return tuple((x,y) for x in range(10) for y in g[x] if x<y)
def sig(ed):return tuple(tuple(x) for x in ed)
def exact_tag(t):return t in ('cert','entrywise','pentagon','size','closed') or t.startswith('pair_')
def checkproof(p):
    if p is None:return
    c=dict(p['cert']);rows=p['rows']
    assert len(c)==len(rows) and all(x>=0 for x in c.values())
    assert set(c)=={i for i,a,b in rows}
    assert all(sum(c[i]*a[j] for i,a,b in rows)==0 for j in range(len(rows[0][1])))
    assert sum(c[i]*b for i,a,b in rows)<0

def safe_anchor(G,ctx):
    try:
        if all(len(x)==3 for x in G):
            return ('witness' if d.base.exact_complete(G,ctx) else 'closed'),None,{}
        return gate(G,ctx)
    except Exception as e:
        traceback.print_exc()
        return 'error',None,{'exception':repr(e)}

def run(source,prior,m,output):
    rows=json.load(open(source));old=json.load(open(prior));processed={}
    expected={65:23,66:20,67:17,68:17,69:14,70:11,71:11,72:11}[m]
    W=[(idx,g) for idx,(mm,g,c,why) in enumerate(rows) if mm==m]
    assert len(W)==expected
    for idx,mm,ed,stats in old['rows']:
        assert mm==m and 0<=idx<len(rows) and rows[idx][0]==m and signature(rows[idx][1])==sig(ed)
        assert idx not in processed;processed[idx]=sig(ed)
    unresolved=defaultdict(list)
    for row in old['unresolved']:
        mm,ed,ns,reason=row[:4];assert mm==m and sig(ed) in processed.values()
        unresolved[sig(ed)].append(row)
    retained=[];log=[];stats=Counter()
    for pos,(idx,g) in enumerate(W):
        ed=signature(g);orig=unresolved[ed]
        if idx in processed and not orig:
            detail={'prior':'closed'};tag='prior_closed'
        elif any(r[3]=='WITNESS' for r in orig):
            tag='witness';detail={'prior':'witness'};retained.extend(orig)
        else:
            S,PP,VP=d.data((1,)*5,m);G,_=d.known_graph(g,[]);ctx=d.base.Search(m,S,1)
            tagA,pa,sa=safe_anchor(G,ctx);checkproof(pa)
            detail={'anchor_W':[tagA,sa,pa]}
            if exact_tag(tagA):tag='anchor_W_closed'
            elif idx not in processed or any(r[2] is None for r in orig):
                try:
                    tagV,pv,sv,_=v.initial(m,g,S);checkproof(pv)
                except Exception as e:
                    traceback.print_exc();tagV,pv,sv='error',None,{'exception':repr(e)}
                detail['variant_W']=[tagV,sv,pv]
                if exact_tag(tagV):tag='variant_W_closed'
                else:
                    tag='retained_W'
                    retained.append([m,ed,None,'unprocessed_or_initial_cap',detail['anchor_W'][:2],detail['variant_W'][:2]])
            else:
                rem=[];mlog=[]
                for row in orig:
                    ns=row[2];G,_=d.known_graph(g,ns)
                    tagM,pm,sm=safe_anchor(G,d.base.Search(m,S,1));checkproof(pm)
                    mlog.append([ns,tagM,sm,pm])
                    if not exact_tag(tagM):rem.append(row)
                detail['mask_gates']=mlog;retained.extend(rem)
                tag='retained_masks' if rem else 'anchor_masks_closed'
        stats[tag]+=1;log.append([idx,m,ed,tag,detail])
        print('ANCHOR',idx,m,ed,tag,flush=True)
        pending=[]
        for i,h in W[pos+1:]:
            e=signature(h)
            if i not in processed:pending.append([m,e,None,'unprocessed'])
            else:pending.extend(unresolved[e])
        with open(output,'w') as f:json.dump({'complete':pos+1==len(W),'expected':expected,'stats':dict(stats),'rows':log,'unresolved':retained+pending},f,separators=(',',':'))
    print('FINAL ANCHOR',m,dict(stats),'retained rows',len(retained),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('source');p.add_argument('prior');p.add_argument('m',type=int);p.add_argument('output');a=p.parse_args()
    run(a.source,a.prior,a.m,a.output)
