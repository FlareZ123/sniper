// Exact mixed-cycle packing exclusion for p=521 and p=2161.
// Build: g++ -std=c++17 -O3 mixed_packing_agent13.cpp -o mixed_packing
// Run: ./mixed_packing 521 ; ./mixed_packing 2161
// Do not disable assertions.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U = uint64_t;
using Mask = array<U,17>;
vector<int> powers(int a,int p){
    vector<int> v; int x=1;
    do {v.push_back(x);x=x*a%p;} while(x!=1);
    return v;
}
int modpow(int a,int k,int p){
    int x=1;
    for(;k;k>>=1,a=a*a%p) if(k&1)x=x*a%p;
    return x;
}
pair<vector<int>,vector<int>> cosets(const vector<int>&H,int p){
    vector<int> reps,ix(p,-1);
    for(int x=1;x<p;x++)if(ix[x]<0){
        int i=reps.size();reps.push_back(x);
        for(int h:H){assert(ix[x*h%p]<0);ix[x*h%p]=i;}
    }
    return {reps,ix};
}
struct Instance {
    int p,d,L,N,need,raw,good;
    vector<Mask> masks,anchors;
};
Instance build(int p){
    assert(p==521||p==2161);
    for(int i=2;i*i<=p;i++)assert(p%i);
    vector<int> roots;
    for(int x=1;x<p;x++)if((x*x-x-1)%p==0)roots.push_back(x);
    assert(roots.size()==2);
    int a=roots[0],b=roots[1];
    auto A=powers(a,p),B=powers(b,p);
    int L=lcm(A.size(),B.size());
    auto H=powers(a*modpow(b,p-2,p)%p,p);
    int d=H.size();
    auto K=powers(modpow(a,d,p),p);
    assert((int)K.size()*d==L);
    auto [scales,ix]=cosets(K,p);
    auto [ratios,unused]=cosets(H,p);
    set<Mask> masks,anchors;
    int good=0,raw=0;
    for(int r:ratios){
        vector<int> xs;
        set<int> seen;
        for(int t=0;t<d;t++){
            int x=(A[t%A.size()]+r*B[t%B.size()])%p;
            if(x==0||!seen.insert(ix[x]).second)break;
            xs.push_back(x);
        }
        if((int)xs.size()!=d)continue;
        ++good;
        for(int u:scales){
            Mask m{};
            for(int x:xs){
                int j=ix[u*x%p];assert(j>=0&&j<1080);
                assert(!(m[j/64]&(U(1)<<(j%64))));
                m[j/64]|=U(1)<<(j%64);
            }
            masks.insert(m);++raw;
            if(u==1)anchors.insert(m);
        }
    }
    int N=scales.size();
    int need=min((d-1)/2,(p-2)/4)+1;
    if(p==521)assert(L==26&&d==26&&N==520&&good==15&&raw==7800&&masks.size()==7800&&anchors.size()==15&&need==13);
    if(p==2161)assert(L==80&&d==40&&N==1080&&good==39&&raw==42120&&masks.size()==21060&&anchors.size()==39&&need==20);
    return {p,d,L,N,need,raw,good,vector<Mask>(masks.begin(),masks.end()),vector<Mask>(anchors.begin(),anchors.end())};
}
bool disjoint(const Mask&a,const Mask&b,int w){
    for(int k=0;k<w;k++)if(a[k]&b[k])return false;
    return true;
}
template<int W> struct Bits{
    array<U,W> a{};
    bool any()const{for(U x:a)if(x)return true;return false;}
    int size()const{int s=0;for(U x:a)s+=__builtin_popcountll(x);return s;}
    void set(int i){assert(i>=0&&i<64*W);a[i/64]|=U(1)<<(i%64);}
    void del(int i){a[i/64]&=~(U(1)<<(i%64));}
    int first()const{for(int j=0;j<W;j++)if(a[j])return 64*j+__builtin_ctzll(a[j]);return -1;}
    Bits operator&(const Bits&b)const{Bits c;for(int j=0;j<W;j++)c.a[j]=a[j]&b.a[j];return c;}
    void remove(const Bits&b){for(int j=0;j<W;j++)a[j]&=~b.a[j];}
};
template<int W> struct Search{
    vector<Bits<W>> adj;
    uint64_t nodes=0;
    bool clique(Bits<W> P,int need){
        ++nodes;
        if(need==0)return true;
        if(P.size()<need)return false;
        // Proper coloring by independent sets of compatible-mask graph.
        int order[64*W],color[64*W],num=0,c=0;
        Bits<W> R=P;
        while(R.any()){
            ++c;Bits<W> Q=R;
            while(Q.any()){
                int v=Q.first();order[num]=v;color[num++]=c;
                Q.del(v);R.del(v);Q.remove(adj[v]);
            }
        }
        // Remaining candidates always lie in the prefix ending at j.
        for(int j=num-1;j>=0;j--){
            if(color[j]<need)return false;
            int v=order[j];
            if(clique(P&adj[v],need-1))return true;
            P.del(v);
        }
        return false;
    }
};
template<int W> void verify(const Instance&I,int begin,int end){
    int w=(I.N+63)/64;int j=0;
    uint64_t total=0;
    for(const Mask&root:I.anchors){
        int a=j++;
        if(a<begin||a>=end)continue;
        vector<int> v;
        for(int i=0;i<(int)I.masks.size();i++)if(disjoint(root,I.masks[i],w))v.push_back(i);
        assert(v.size()<=64*W);
        vector<int> deg(v.size());
        for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)
            if(disjoint(I.masks[v[i]],I.masks[v[j]],w)){deg[i]++;deg[j]++;}
        vector<int> ind(v.size());iota(ind.begin(),ind.end(),0);
        sort(ind.begin(),ind.end(),[&](int i,int j){return deg[i]!=deg[j]?deg[i]>deg[j]:i<j;});
        vector<int> sorted;for(int i:ind)sorted.push_back(v[i]);v=sorted;
        Search<W> S;S.adj.resize(v.size());Bits<W> P;
        for(int i=0;i<(int)v.size();i++){
            P.set(i);
            for(int j=0;j<i;j++)if(disjoint(I.masks[v[i]],I.masks[v[j]],w)){S.adj[i].set(j);S.adj[j].set(i);}
        }
        bool found=S.clique(P,I.need-1);
        cout<<I.p<<" anchor "<<a<<" neighbors "<<v.size()<<" nodes "<<S.nodes<<" found "<<found<<endl;
        assert(!found);total+=S.nodes;
    }
    cout<<"PASS p="<<I.p<<" anchors ["<<begin<<","<<end<<") nodes="<<total<<endl;
}
int main(int argc,char**argv){
    assert(argc>=2);
    int p=atoi(argv[1]);auto I=build(p);
    int begin=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):I.anchors.size();
    assert(0<=begin&&begin<end&&end<=(int)I.anchors.size());
    cout<<"p="<<p<<" L="<<I.L<<" d="<<I.d<<" N="<<I.N<<" raw="<<I.raw<<" masks="<<I.masks.size()<<" anchors="<<I.anchors.size()<<" required="<<I.need<<endl;
    if(p==521)verify<32>(I,begin,end);else verify<72>(I,begin,end);
}
