"""Generate dimension-1/2/3 variants of the pinned A142 cover, with slack support cuts."""
import hashlib
import sys
from pathlib import Path

src, out = map(Path, sys.argv[1:3])
raw = src.read_bytes()
assert hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest() == '65680de80f6d4e45f6b7608cbfd55a8e4439d08c'
out.mkdir(parents=True, exist_ok=True)
for m in (1, 2, 3):
    s = 'constexpr int M='+str(m)+', L=1<<M;\n'+raw.decode()
    s=s.replace('array<U,4>','array<U,M>').replace('array<int,4>','array<int,M>')
    s=s.replace('[4]','[M]').replace('[5]','[M+1]').replace('[16]','[L]')
    s=s.replace('n>=4','n>=M').replace('D=n-4','D=n-M')
    for v in ['i','j','k','m','g']:
        s=s.replace(v+'<4',v+'<M')
    s=s.replace('m==4','m==M').replace('Z.r==4','Z.r==M').replace('g<=4','g<=M').replace('h<=4','h<=M')
    for v in ['c','l','k','diag']:
        s=s.replace(v+'<16',v+'<L')
    s=s.replace('f.resize(16,','f.resize(L,').replace(' a(16,',' a(L,').replace('mi=6','mi=M+2').replace('dom.fill(31)','dom.fill((1<<(M+1))-1)')
    s=s.replace('argv[M]','argv[4]').replace('argv[M+1]','argv[5]')
    s=s.replace('struct Cover {int n,D,sz;', 'struct Cover {int n,D,sz,slack;')
    s=s.replace('Cover(int n0,array<U,M> zz):n(n0)', 'Cover(int n0,array<U,M> zz,int slack0=0):n(n0),slack(slack0)')
    s=s.replace('if(h>2*d+1)continue;assert(h>=2*d);','if(h>2*d+1-slack)continue;assert(h>=2*d-slack);')
    s=s.replace('if(q)for(int l=1;l<L;l++)if(hit>>l&1)a[l][q]|=(h==2*d?3:1);','for(int l=1;l<L;l++)if(hit>>l&1)a[l][q]|=(h<=2*d-slack?3:1);')
    s=s.replace('a[l][0]=3;','if(!slack)a[l][0]=3;')
    s=s.replace('for(int i=0;i<n;i++)if(add(l,x[l]^qmap[1u<<i]))return true;','if(!slack)for(int i=0;i<n;i++)if(add(l,x[l]^qmap[1u<<i]))return true;')
    s=s.replace('   if(hit>>l&1)', '   if(slack)continue;\n   if(hit>>l&1)')
    s=s.replace('for(int i=0;i<n;i++){U w=0;for(int j=i+1;j<=n;j++)','if(!slack)for(int i=0;i<n;i++){U w=0;for(int j=i+1;j<=n;j++)')
    (out/f'cover{m}s.hpp').write_text(s)
