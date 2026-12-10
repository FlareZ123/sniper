"""Integer proof trace, no numerical data used as a certificate."""
import json,gzip,os
class Trace:
    def __init__(self,root,ids,B,orient,P):
        self.header=dict(root=root,ids=ids,budget=B,orientation=orient,words=P.V,states=list(P.states))
        self.events=[];self.rows=[];self.rowids={}
    def prop(self,before,after):
        return [[i,v[0]] for i,v in enumerate(after) if v!=before[i]]
    def proof(self,R,local,lam):
        out=[]
        for rows,mults in ((R,lam[:len(R.rows)]),(local,lam[len(R.rows):])):
            if rows is None:assert not mults;continue
            assert len(rows.rows)==len(mults)
            for i,l in enumerate(mults):
                if not l:continue
                key=(rows.rows[i],rows.rhs[i],rows.tags[i],rows.certs[i]);k=self.rowids.get(key)
                if k is None:k=len(self.rows);self.rowids[key]=k;self.rows.append(key)
                out.append((k,l))
        return out
    def add(self,prop,kind,*args):self.events.append([prop,kind,*args])
    def write(self,path):
        if not path:return
        os.makedirs(os.path.dirname(path) or '.',exist_ok=True)
        tmp=path+'.tmp'
        with gzip.open(tmp,'wt',encoding='utf8') as f:json.dump(dict(**self.header,rows=self.rows,events=self.events),f,separators=(',',':'))
        os.replace(tmp,path)
