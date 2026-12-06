// Exact certificate for W <= 22D/15. Build: g++ -O3 -std=c++17 this.cpp -o verify && ./verify
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
namespace projection {
constexpr int M=7;
vector<int> d(M),up,dn,h,p,lo,hi;
int length;
int profiles=0;
int64_t nodes=0,solutions=0;
bool possible(int q,int t){
    const int r=q-1;
    for(int s=0;s<t;++s) if(h[s]==r){
        const int area=p[t]-p[s]-r*(t-s);
        if(area==-1 || (area>-1&&lo[t]>lo[s]) || (area<-1&&hi[t]>hi[s])) return true;
    }
    return false;
}
void dfs(int q,int t){
    ++nodes;
    if(t==length){if(q==M)++solutions;return;}
    p[t+1]=p[t]+q;lo[t+1]=lo[t]+(q==0);hi[t+1]=hi[t]+(q==M);
    if(q<M&&up[q]<d[q]+1&&(q<2||possible(q,t))){
        ++up[q];h[t+1]=q+1;dfs(q+1,t+1);--up[q];
    }
    if(q>0&&dn[q-1]<d[q-1]&&(q==M||up[q]<d[q]+1)){
        ++dn[q-1];h[t+1]=q-1;dfs(q-1,t+1);--dn[q-1];
    }
}
void generate(int k){
    if(k==M){
        ++profiles;length=M;for(int x:d)length+=2*x;
        up.assign(M,0);dn.assign(M,0);h.assign(length+2,0);p=lo=hi=h;
        dfs(0,0);return;
    }
    for(int x=1;x<=3;++x){if(k&&((d[k-1]==1)!=(x==3)))continue;d[k]=x;generate(k+1);}
}
bool verify(){generate(0);printf("projection: %d profiles, %lld nodes, %lld surviving paths\n",profiles,(long long)nodes,(long long)solutions);return profiles==55&&nodes==27613&&solutions==0;}
}
namespace potential {
constexpr int CAP=4;
struct Sym{int d,w;bool good()const{return w==d+1;}bool grammar()const{return good()&&1<=d&&d<=3;}};
struct Edge{int s,t,d,w;};
vector<Sym> syms;vector<int> states,ix;vector<Edge> edges;
int n,n2,n3,n4;
bool allowed(Sym a,Sym b,Sym c,Sym d,Sym e){
    if(e.w&&!c.d)return false;
    if(b.d==0&&c.d<CAP&&e.w>c.d)return false;
    if(e.w>=2&&c.d==1){
        if(!b.d)return false;
        if(d.w>=2&&b.d==1&&c.good()&&a.d==1)return false;
        if(e.good()){
            if(d.d<min(CAP,3*e.d))return false;
            if(d.good()&&b.d<2)return false;
        }
    }
    return true;
}
void build(){
    for(int d=0;d<=CAP;++d)for(int w=0;w<=d+1;++w)syms.push_back({d,w});
    n=syms.size();n2=n*n;n3=n2*n;n4=n3*n;ix.assign(n4*7,-1);states.push_back(0);ix[0]=0;
    for(int i=0;i<(int)states.size();++i){
        int hist=states[i]/7,run=states[i]%7;
        Sym a=syms[hist/n3],b=syms[hist/n2%n],c=syms[hist/n%n],d=syms[hist%n];
        for(int k=0;k<n;++k){Sym e=syms[k];if(!allowed(a,b,c,d,e))continue;
            int nr=0;if(e.grammar()){nr=1;if(run&&((d.d==1)==(e.d==3)))nr=run+1;}
            if(nr>=7)continue;
            int v=((hist%n3)*n+k)*7+nr;
            if(ix[v]<0){ix[v]=states.size();states.push_back(v);}
            edges.push_back({i,ix[v],e.d,e.w});
        }
    }
}
bool verify(){
    build();vector<int64_t> h(states.size());
    for(int sweep=1;sweep<=100;++sweep){bool change=false;
        for(const auto&e:edges){int64_t v=h[e.s]+15*e.w-22*e.d;if(v>h[e.t]){h[e.t]=v;change=true;}}
        if(!change){
            for(const auto&e:edges)if(h[e.t]<h[e.s]+15*e.w-22*e.d)return false;
            printf("potential: %zu states, %zu edges, %d sweeps, max %lld; every edge verified\n",states.size(),edges.size(),sweep,(long long)*max_element(h.begin(),h.end()));
            return states.size()==130867&&edges.size()==2354323&&sweep==7&&*max_element(h.begin(),h.end())==53;
        }
    }
    return false;
}
}
int main(){if(!projection::verify()||!potential::verify()){puts("FAILED");return 1;}puts("VERIFIED 15W <= 22D");}
