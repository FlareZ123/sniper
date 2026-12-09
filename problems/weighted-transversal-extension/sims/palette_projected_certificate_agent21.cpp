// Exact standalone projected-antichain lower bound on 5 exterior colors.
// Compile: g++ -std=c++20 -O2 palette_projected_certificate_agent21.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <climits>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int n=5,s=4,d=4,a=16,b=25; // target W'/W >= a/b
constexpr int N=1<<n,INF=INT_MAX/4;
struct Antichain { Mask family; vector<int> edges,minima; };
vector<Antichain> all;
void enumerate(Mask cand,vector<int>& e,Mask fam=0){
    vector<int> mt;
    for(int t=0;t<N;++t){
        bool hit=true;
        for(int x:e) if(!(t&x)){hit=false;break;}
        if(!hit)continue;
        for(int y=t;y;y&=y-1){
            int r=t^(y&-y);bool private_edge=false;
            for(int x:e) if(!(r&x)){private_edge=true;break;}
            if(!private_edge){hit=false;break;}
        }
        if(hit)mt.push_back(t);
    }
    all.push_back({fam,e,mt});
    while(cand){
        int x=countr_zero(cand);Mask bit=Mask(1)<<x;cand^=bit;
        Mask rest=cand;
        for(int y=1;y<N;++y) if((x&y)==x||(x&y)==y)rest&=~(Mask(1)<<y);
        e.push_back(x);enumerate(rest,e,fam|bit);e.pop_back();
    }
}
int weight(int t){int w=1;for(int i=popcount((unsigned)t);i<n;++i)w*=s;return w;}
int main(){
    vector<int> empty;enumerate(~Mask(1),empty);
    assert(all.size()==7580);
    vector<array<int,N>> perms;
    array<int,n> p{};iota(p.begin(),p.end(),0);
    do{array<int,N> m{};for(int x=0;x<N;++x)for(int i=0;i<n;++i)if(x>>i&1)m[x]|=1<<p[i];perms.push_back(m);}while(next_permutation(p.begin(),p.end()));
    set<Mask> done;
    int classes=0,minGap=INF;long long options=0,pairs=0;
    for(const auto& H:all){
        if(H.edges.empty()||done.count(H.family))continue;
        for(auto& m:perms){Mask f=0;for(int e:H.edges)f|=Mask(1)<<m[e];done.insert(f);}
        if(any_of(H.edges.begin(),H.edges.end(),[](int e){return popcount((unsigned)e)>s;}))continue;
        ++classes;int h=H.edges.size(),M=1<<h;
        int A=0;Mask P=0;for(int t:H.minima){A+=weight(t);P|=Mask(1)<<t;}
        Mask allowed=0;for(int e=1;e<N;++e)for(int f:H.edges)if((e&f)==f){allowed|=Mask(1)<<e;break;}
        vector<int> cost(M,INF),code(M),pow3(h+1,1);
        for(int i=0;i<h;++i)pow3[i+1]=3*pow3[i];
        for(int m=1;m<M;++m){int i=countr_zero((unsigned)m);code[m]=code[m^(1<<i)]+pow3[i];}
        for(const auto& K:all){
            if(K.family&~allowed)continue;
            ++options;int m=0,c=0;
            for(int i=0;i<h;++i)if(K.family&(Mask(1)<<H.edges[i]))m|=1<<i;
            for(int t:K.minima)c+=weight(t)*((P>>t&1)?b:b-a);
            cost[m]=min(cost[m],c);
        }
        vector<int> f(pow3[h],INF);
        for(int i=0;i<M;++i)if(cost[i]<INF)for(int j=i;j<M;++j)if(cost[j]<INF){
            int v=code[i]+code[j];f[v]=min(f[v],cost[i]+cost[j]);++pairs;
        }
        vector<int> g=f;
        for(int i=0;i<h;++i)for(int k=0;k<pow3[h];k+=3*pow3[i])for(int j=0;j<pow3[i];++j){
            int z=k+j;g[z+pow3[i]]=min(g[z+pow3[i]],g[z+2*pow3[i]]);g[z]=min(g[z],g[z+pow3[i]]);
        }
        int best=INF;
        for(int v=0;v<pow3[h];++v)if(f[v]<INF){
            int need=0,z=v;bool ok=true;
            for(int i=0;i<h;++i){int u=max(0,popcount((unsigned)H.edges[i])-z%3);z/=3;if(u>2){ok=false;break;}need+=u*pow3[i];}
            if(ok&&g[need]<INF)best=min(best,f[v]+g[need]);
        }
        assert(best<INF);
        int gap=best-s*a*A;
        minGap=min(minGap,gap);
        if(gap<0){cerr<<"FAIL H=";for(int e:H.edges)cerr<<e<<',';cerr<<" gap="<<gap<<'\n';return 1;}
    }
    assert(classes==207);
    cout<<"PASS "<<all.size()<<" antichains, "<<classes<<" nontrivial old orbits, "<<options<<" allowed options, "<<pairs<<" pair combinations; min scaled gap "<<minGap<<'\n';
    string labels="32101023120211232310";
    int index=0,miss=0;array<int,64> colors{};vector<int> F;
    for(int x=1;x<64;++x){
        if(popcount((unsigned)x)==4)F.push_back(x<<4);
        if(popcount((unsigned)x)==3){int z=labels[index++]-'0';colors[x]=1<<z;F.push_back((x<<4)|(1<<z));}
    }
    assert(index==20);
    for(int x=1;x<64;++x)if(popcount((unsigned)x)==2){
        int found=0;for(int y=1;y<64;++y)if((x&y)==x)found|=colors[y];
        miss+=4-popcount((unsigned)found);
    }
    assert(miss==6);
    auto mass=[&](const vector<int>& edges){
        int w=0;
        for(int t=0;t<1024;++t){
            bool ok=true;for(int e:edges)if(!(t&e)){ok=false;break;}
            if(!ok)continue;
            for(int y=t;y;y&=y-1){
                bool priv=false;for(int e:edges)if((t&e)==(y&-y)){priv=true;break;}
                if(!priv){ok=false;break;}
            }
            if(ok)w+=1<<(2*(10-popcount((unsigned)t)));
        }
        return w;
    };
    int w=mass(F);F.push_back(15);int wp=mass(F);
    assert(70*wp==43*w);
    cout<<"PASS upper witness: scaled old "<<w<<", new "<<wp<<", ratio 43/70\n";
}
