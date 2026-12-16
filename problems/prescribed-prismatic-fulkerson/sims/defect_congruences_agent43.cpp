// Exact independent finite diagnostic for the chromatic defect expansion.
// g++ -O3 -std=c++17 defect_congruences_agent43.cpp -o check && ./check
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <utility>
#include <numeric>
using namespace std;
using I=int64_t;
int pc(unsigned x){return __builtin_popcount(x);}
I powi(I a,int b){I r=1;while(b--)r*=a;return r;}
struct GraphInfo {
    vector<unsigned> comps; unsigned side=0; bool bip=true; int bridges=0;
    int nontrivial=0, deg3=0, otherdeg=0;
};
GraphInfo info(int n,const vector<pair<int,int>>& E,unsigned m){
    GraphInfo r; vector<unsigned> adj(n); unsigned seen=0;
    for(int e=0;e<(int)E.size();e++)if(m>>e&1){auto [u,v]=E[e];adj[u]|=1u<<v;adj[v]|=1u<<u;}
    for(int u=0;u<n;u++)if(!(seen>>u&1)){
        vector<int> Q{u};seen|=1u<<u;unsigned comp=1u<<u;
        for(size_t j=0;j<Q.size();j++){
            int x=Q[j]; unsigned a=adj[x];
            while(a){int y=__builtin_ctz(a);a&=a-1;
                if(!(seen>>y&1)){seen|=1u<<y;comp|=1u<<y;Q.push_back(y);if(!(r.side>>x&1))r.side|=1u<<y;}
                else if(((r.side>>x)^(r.side>>y))%2==0)r.bip=false;
            }
        }
        r.comps.push_back(comp);r.nontrivial+=Q.size()>1;
    }
    for(unsigned a:adj){int d=pc(a);r.deg3+=d==3;r.otherdeg+=d!=0&&d!=2&&d!=3;}
    for(int e=0;e<(int)E.size();e++)if(m>>e&1){auto [u,v]=E[e];
        adj[u]^=1u<<v;adj[v]^=1u<<u;unsigned S=1u<<u,front=S;
        while(front){int x=__builtin_ctz(front);front&=front-1;unsigned t=adj[x]&~S;front|=t;S|=t;}
        r.bridges+=!(S>>v&1);adj[u]^=1u<<v;adj[v]^=1u<<u;
    }
    return r;
}
void partitions(int n,int at,int hi,vector<int>& col,const vector<pair<int,int>>& E,vector<unsigned>& cuts){
    if(at==n){unsigned m=0;for(int e=0;e<(int)E.size();e++){auto [u,v]=E[e];if(col[u]!=col[v])m|=1u<<e;}cuts.push_back(m);return;}
    for(int c=0;c<=min(2,hi+1);c++){col[at]=c;partitions(n,at+1,max(hi,c),col,E,cuts);}
}
int main(){
    uint64_t comparisons=0, types=0;
    for(int n=1;n<=6;n++){
        vector<pair<int,int>> E;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)E.emplace_back(u,v);
        int e=E.size();unsigned M=1u<<e,V=1u<<n;vector<unsigned> bd(M),cuts;vector<int> col(n);
        partitions(n,1,0,col,E,cuts);
        for(unsigned m=1;m<M;m++){auto [u,v]=E[__builtin_ctz(m)];bd[m]=bd[m&(m-1)]^(1u<<u)^(1u<<v);}
        vector<I> table((size_t)M*V);vector<uint8_t> t8((size_t)M*V),t4((size_t)M*V);
        for(unsigned m=0;m<M;m++){
            GraphInfo g=info(n,E,m);if(!g.bip)continue;int k=pc(m),beta=k-n+g.comps.size();assert(beta>=0);
            I P=0;for(unsigned c:cuts)P+=((c&m)==m);I w=P*(1LL<<beta),w8=0,w4=0;
            if(!m)w8=w4=cuts.size();
            else if(beta==0){if(k<=3)w8=powi(3,n-k-1)*(1LL<<(k-1));if(k<=2)w4=powi(3,n-k-1)*(1LL<<(k-1));}
            else if(beta==1){int l=k-g.bridges,t=g.bridges;assert(l>=4&&l%2==0);
                if(t<=1)w8=2*powi(3,n-l-t)*(1LL<<t)*((powi(2,l-1)+1)/3);
                if(t==0)w4=2;
            }else if(beta==2&&!g.bridges&&g.nontrivial==1&&g.deg3==2&&g.otherdeg==0)w8=4;
            assert(w%8==w8%8&&w%4==w4%4);types++;
            for(unsigned T=0;T<V;T++){
                bool ok=true;for(unsigned C:g.comps)if(pc(T&C)%2){ok=false;break;}if(!ok)continue;
                I s=(k+pc(T&g.side))%2?-1:1;size_t p=(size_t)m*V+T;
                table[p]=s*w;t8[p]=(s*w8+8*(1+abs(w8)))%8;t4[p]=(s*w4+4*(1+abs(w4)))%4;
            }
        }
        for(int i=0;i<e;i++)for(unsigned m=0;m<M;m++)if(m>>i&1){size_t p=(size_t)m*V,q=(size_t)(m^(1u<<i))*V;
            for(unsigned T=0;T<V;T++){table[p+T]+=table[q+T];t8[p+T]=(t8[p+T]+t8[q+T])%8;t4[p+T]=(t4[p+T]+t4[q+T])%4;}}
        for(unsigned m=0;m<M;m++){
            vector<I> exact(V);for(unsigned c:cuts)exact[bd[c&m]]++;
            for(unsigned T=0;T<V;T++){size_t p=(size_t)m*V+T;assert(exact[T]==table[p]&&exact[T]%8==t8[p]&&exact[T]%4==t4[p]);comparisons++;}
        }
        cout<<"PASS n="<<n<<" graphs="<<M<<" defect masks="<<V<<" partitions="<<cuts.size()<<"\n";
    }
    cout<<"PASS "<<comparisons<<" exact / mod8 / mod4 defect comparisons; "<<types<<" bipartite coefficient cases\n";
}
