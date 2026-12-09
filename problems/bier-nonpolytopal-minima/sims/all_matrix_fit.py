import json,sys,time,os,multiprocessing as mp
from matrix_fit import fit

def run(k):
    z=fit(k,seed=k%(2**32),trials=4);z['K']=str(k);return z
if __name__=='__main__':
    a=[int(l) for l in open(sys.argv[1])];start=time.time();succ=0;fail=0
    with mp.Pool(4) as pool,open(sys.argv[2],'w') as f:
        for i,z in enumerate(pool.imap_unordered(run,a,chunksize=8),1):
            f.write(json.dumps(z)+'\n');succ+=z['status']=='success';fail+=z['status']!='success'
            if i%100==0 or i==len(a):f.flush();print(i,succ,fail,'elapsed',round(time.time()-start,1),flush=True)
