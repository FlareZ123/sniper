// Exact weighted version of A148's typed-dummy ordinal Hall relaxation.
#include "weighted_assignment51.hpp"
#include <cstdlib>
namespace weighted51 {
static long long calls=0;
static long long budget(){const char* q=std::getenv("ASSIGN51_CALLS");return q?std::atoll(q):28;}
bool pass(const Case& z,State& s,vector<I>& c,array<I,D>& omit,I& R,bool reverse){
    if(calls>=budget())return true;
    ++calls;
    if(!units(z,s))return false;
    array<int,D> base{},lo{},hi{};lo.fill(10);base.fill(-1);
    for(int i:s.ids)if(s.live[i]){const auto&r=rows[i];lo[r.d]=min(lo[r.d],r.k);hi[r.d]=max(hi[r.d],r.k);}
    int n=0,hmax=0,msum=0;
    for(int d=FIRST;d<D;++d){
        if(s.must[d]&&!hi[d])return false;
        if(!hi[d])continue;
        base[d]=n;n+=hi[d];
        if(d>=HIGH)++hmax;else if(d>=MID)msum+=hi[d];
    }
    const int dh=4*(hmax-z.H),dm=msum-z.T;
    if(dh<0||dm<0||n!=N+dh+dm)return false;
    assign51::Graph g(n);
    for(int d=FIRST;d<D;++d)if(base[d]>=0){
        for(int j=0;j<hi[d];++j){
            int u=base[d]+j;
            if(d>=HIGH&&s.h[d]==1){
                assert(hi[d]==4);
                for(int x=N+dm;x<n;++x)g[u].push_back({x,assign51::split(omit[d],4,j)});
            }else if(d>=MID&&d<HIGH&&j>=lo[d]){
                for(int x=N;x<N+dm;++x)g[u].push_back({x,0});
            }
        }
    }
    for(int i:s.ids)if(s.live[i]){
        const auto&r=rows[i];
        for(int j=0;j<r.k;++j)g[base[r.d]+j].push_back({r.x[reverse?r.k-1-j:j]-1,assign51::split(c[i],r.k,j)});
    }
    auto a=assign51::solve(g);
    if(!a.ok){cerr<<"ASSIGN51 HALL-DEAD "<<z.m<<" "<<calls<<"\n";return false;}
    if(a.cost>R){
        cerr<<"ASSIGN51 COST-DEAD "<<z.m<<" "<<calls<<" bound="<<assign51::str(a.cost)<<" R="<<assign51::str(R)<<"\n";return false;
    }
    // All dummy right vertices in a pool have identical incident costs.
    // Optimal tight duals must give the same value to every such vertex.
    I vm=dm?a.v[N]:0,vh=dh?a.v[N+dm]:0;
    for(int x=N;x<N+dm;++x)assert(a.v[x]==vm);
    for(int x=N+dm;x<n;++x)assert(a.v[x]==vh);
    array<I,D> off{};
    for(int d=FIRST;d<D;++d)if(base[d]>=0)for(int j=0;j<hi[d];++j)off[d]+=a.u[base[d]+j];
    I old=R;R-=a.cost;
    size_t before=0,after=0;
    for(int i:s.ids)if(s.live[i]){
        ++before;const auto&r=rows[i];
        c[i]-=off[r.d];
        for(int j=0;j<r.k;++j)c[i]-=a.v[r.x[j]-1];
        if(r.k<hi[r.d]){assert(MID<=r.d&&r.d<HIGH);c[i]-=(hi[r.d]-r.k)*vm;}
        assert(c[i]>=0);
        if(c[i]>R)s.live[i]=0;else ++after;
    }
    for(int d=HIGH;d<D;++d)if(base[d]>=0&&s.h[d]==1){
        omit[d]-=off[d]+4*vh;assert(omit[d]>=0);
        if(omit[d]>R)s.forceHigh(d);
    }
    if(a.cost||before!=after)cerr<<"ASSIGN51 "<<z.m<<" "<<calls<<" "<<(reverse?"reverse":"forward")<<" R="<<assign51::str(old)<<"->"<<assign51::str(R)<<" rows="<<before<<"->"<<after<<"\n";
    return true;
}
}
