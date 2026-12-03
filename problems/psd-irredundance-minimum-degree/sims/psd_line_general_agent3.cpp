// Exact PSD closure exchange on line graphs of connected simple bases n<=7.
// Input: atlas_id n m followed by m pairs of zero-based endpoints, one graph per line.
// Output: id n m matroidal proper_tree_fort proper_bridge_fort dual_max_independent
//         first exchange-witness white mask and two single-bit edge masks (0 if none).
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){return __builtin_ctz(x);}
Mask low(Mask x){return x&(-x);}
Mask component(Mask start,Mask allowed,const vector<Mask>& adj){
    Mask reached=start,queue=start;
    while(queue){int v=first(queue);queue^=low(queue);Mask add=adj[v]&allowed&~reached;reached|=add;queue|=add;}
    return reached;
}
int main(){
    int id,n,m; uint64_t masks=0; int positives=0, graphs=0;
    while(cin>>id>>n>>m){
        assert(n>=2 && n<=7 && m>=1 && m<=21);
        vector<int>a(m),b(m); vector<Mask> h(n,0),g(m,0);
        for(int i=0;i<m;i++){cin>>a[i]>>b[i];assert(0<=a[i] && a[i]<n && 0<=b[i] && b[i]<n && a[i]!=b[i]);h[a[i]]|=1u<<b[i];h[b[i]]|=1u<<a[i];}
        for(int i=0;i<m;i++)for(int j=0;j<i;j++)if(a[i]==a[j]||a[i]==b[j]||b[i]==a[j]||b[i]==b[j]){g[i]|=1u<<j;g[j]|=1u<<i;}
        const Mask N=1u<<m,all=N-1; vector<Mask> F(N,0); vector<uint8_t> fort(N,0);fort[0]=1;
        bool pt=false,pb=false;int rank=0;
        for(Mask W=1;W<N;W++){
            // Literal PSD fort criterion in L(H), independent of the leaf lemma.
            bool ok=true;int nc=0;
            for(Mask todo=W;todo;){
                Mask C=component(low(todo),W,g);todo&=~C;nc++;
                for(Mask blue=all^W;blue;blue^=low(blue))if(pc(g[first(blue)]&C)==1){ok=false;break;}
                if(!ok)break;
            }
            // Independent base-graph leaf saturation, compared on every white mask.
            vector<Mask> wh(n,0);Mask support=0;
            for(Mask bits=W;bits;bits^=low(bits)){int e=first(bits),u=a[e],v=b[e];wh[u]|=1u<<v;wh[v]|=1u<<u;support|=(1u<<u)|(1u<<v);}
            bool leaf_ok=true;
            for(Mask todo=support;todo;){Mask C=component(low(todo),support,wh);todo&=~C;for(Mask v=C;v;v^=low(v)){int u=first(v);if(pc(wh[u])==1&&(h[u]&~C)){leaf_ok=false;break;}}if(!leaf_ok)break;}
            assert(ok==leaf_ok);
            if(ok){
                fort[W]=1;F[W]=W;
                if(nc==1 && support!=(1u<<n)-1){
                    if(pc(W)==pc(support)-1)pt=true;
                    if(!pb)for(Mask bits=W;bits;bits^=low(bits)){
                        int e=first(bits),u=a[e],v=b[e];wh[u]^=1u<<v;wh[v]^=1u<<u;
                        if(!(component(1u<<u,support,wh)&(1u<<v)))pb=true;
                        wh[u]^=1u<<v;wh[v]^=1u<<u;if(pb)break;
                    }
                }
            }else{
                // Largest fort contained in W: union of the largest forts in W-e.
                Mask f=0;for(Mask bits=W;bits;bits^=low(bits)){f|=F[W^low(bits)];if(f==W)break;}F[W]=f;
                if(!f)rank=max(rank,pc(W));
            }
        }
        // Matroid closure exchange on every closed blue set (white fort).
        bool mat=true;Mask witness=0,wx=0,wy=0;
        for(Mask W=1;W<N&&mat;W++)if(fort[W])for(Mask todo=W;todo&&mat;){
            Mask e=low(todo),part=W^F[W^e];
            for(Mask bits=part;bits;bits^=low(bits)){Mask z=low(bits);if((W^F[W^z])!=part){mat=false;witness=W;wx=e;wy=z;break;}}
            todo&=~part;
        }
        cout<<id<<' '<<n<<' '<<m<<' '<<mat<<' '<<pt<<' '<<pb<<' '<<rank<<' '<<witness<<' '<<wx<<' '<<wy<<'\n';
        masks+=N;positives+=mat;graphs++;
    }
    cerr<<"graphs="<<graphs<<" masks="<<masks<<" positive="<<positives<<"\n";
}
