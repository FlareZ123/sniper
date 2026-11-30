"""Targeted census: exact central extensions with monotone F and doubling h pruning."""
from central_census_minimal import *


def target_run(target,cap,threshold,start_path=None,checkpoint=None):
    if start_path:
        with open(start_path,'rb') as f:parents=pickle.load(f)
    else:parents=[([[0,1],[1,0]],[1],[False,True],1,1)]
    start=len(parents[0][0])
    for n in (1<<i for i in range(start.bit_length(),target.bit_length())):
        minimum=(threshold*n+target-1)//target
        begin=time.monotonic();buckets=defaultdict(list);count=0;new=[];eligible=0;hist=Counter();violations=[]
        for ip,(T,gens,outside,h0,F0) in enumerate(parents):
            if 2*h0<minimum:continue
            eligible+=1
            C,d=cocycle_space(T,gens);ms=masks(T,outside,C)
            for a in range(1<<d):
                h=0;fmin=None
                for y,lf,sp,f,sz in ms:
                    if parity(a&lf):continue
                    split=not any(parity(a&s) for s in sp);h+=2 if split else 1;F=f*(2 if split else 1)
                    if fmin is None or F<fmin:fmin=F
                if fmin is None or fmin>cap or h<minimum:continue
                count+=1;hist[fmin,h]+=1
                if h>=threshold:
                    violations.append((ip,a,fmin,h));print('TARGET HIT',n,violations[-1],flush=True)
                    U,ug,uo=lift(T,C,a,gens,outside);cc=classes(U,uo);assert len(cc)==h and min(sum(not uo[g] for g in c) for _,c,_ in cc)==fmin
                    if checkpoint:
                        with open(f'{checkpoint}-hit-{n}-{ip}-{a}.pkl','wb') as f:pickle.dump((U,ug,uo,h,fmin),f)
                if n==target:continue
                U,ug,uo=lift(T,C,a,gens,outside);colors,key=labels(U,uo);key=(h,fmin,key)
                for V,vg,vo,vh,vF,vc,vplan in buckets[key]:
                    if equivalent(V,vc,U,colors,vplan):break
                else:
                    ng,pl=plan(U,colors);entry=(U,ng,uo,h,fmin,colors,pl);buckets[key].append(entry);new.append(entry[:5])
        print('TARGET',n,'min_h',minimum,'parents',len(parents),'eligible',eligible,'assignments',count,'types',len(new) if n<target else 'not deduped','histogram',dict(sorted(hist.items())),'hits',violations,'seconds',round(time.monotonic()-begin,2),flush=True)
        parents=new
        if checkpoint and n<target:
            with open(f'{checkpoint}-{n}.pkl','wb') as f:pickle.dump(new,f)
        if not parents:break

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--order',type=int,required=True);p.add_argument('--fixed-cap',type=int,required=True);p.add_argument('--threshold',type=int,required=True);p.add_argument('--start');p.add_argument('--checkpoint');args=p.parse_args();target_run(args.order,args.fixed_cap,args.threshold,args.start,args.checkpoint)
