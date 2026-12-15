// Independent newest-first lexicographic state indexing for signed grouped
// metered parking transfer. Agent145, 2026-12-15. All arithmetic exact.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <memory>
#include <numeric>
#include <vector>
#include <omp.h>
using U=uint64_t; using V=uint16_t;
constexpr int CAP=65520, GMAX=24, TMAX=16;
int n,t,G,H,sign,lambdaN,lambdaD,anchor,base,NS;
std::array<int,GMAX> cap{},radix{},start{};
std::vector<std::array<uint8_t,GMAX>> remain;
std::vector<uint32_t> avail;
std::vector<std::vector<U>> ways;
std::vector<std::array<U,GMAX>> first;
struct Task {
    int s,depth;
    std::array<int,3> prefix{};
    U out,full;
    std::array<U,GMAX> next{},end{};
};
std::vector<std::vector<Task>> task;
U rankPrefix(int len,int s,const Task &q) {
    U z=0;
    for(int k=0;k<q.depth;++k) {
        int j=q.prefix[k]; assert(remain[s][j]);
        for(int i=0;i<j;++i) if(remain[s][i]) z+=ways[len-k-1][s-radix[i]];
        s-=radix[j];
    }
    return z;
}
void splitTasks(int p,int depth,int s,Task q) {
    if(q.depth==depth) {
        q.s=s; q.out=rankPrefix(p,base,q);
        q.full=p==t-1?rankPrefix(t,base,q):0;
        for(int j=0;j<G;++j) if(remain[s][j]) {
            // Successor newest-first word is [j] concatenated with q.
            q.next[j]=first[p+1][j]+rankPrefix(p,base-radix[j],q);
            q.end[j]=q.next[j]+ways[p-depth][s-radix[j]];
        }
        task[p].push_back(q); return;
    }
    for(uint32_t m=avail[s];m;m&=m-1) {
        int j=__builtin_ctz(m); Task c=q; c.prefix[c.depth++]=j;
        splitTasks(p,depth,s-radix[j],c);
    }
}
template<class F> void enumerate(int l,int s,F &f) {
    if(!l) {f(s); return;}
    for(uint32_t m=avail[s];m;m&=m-1) {
        int j=__builtin_ctz(m); enumerate(l-1,s-radix[j],f);
    }
}
struct Extrema {
    int lo=CAP+1,hi=0;
    U a=0,b=1;
    explicit Extrema(int sg):a(sg>0?CAP+1:0){}
    void ratio(U x,U y) {
        assert(y>0);
        if(sign>0 ? x*b<a*y : x*b>a*y) {a=x;b=y;}
    }
    void add(int v,int old) {assert(v>0&&v<=CAP);lo=std::min(lo,v);hi=std::max(hi,v);ratio(v,old);}
    void merge(const Extrema &x) {lo=std::min(lo,x.lo);hi=std::max(hi,x.hi);ratio(x.a,x.b);}
};
inline int negpart(int x) {return x<0?x:0;}
struct Row {
    int count=0,total=0;
    int j[GMAX],w[GMAX],incoming[GMAX],occ[GMAX],following[GMAX],spill[GMAX];
};
// Compute the row with the tail occupied, by directly scanning physical
// groups from the exit end.  Successor indices are consumed in the
// independent newest-prefix order, not the author's appended order.
Row getRow(int s,const V *src,std::array<U,GMAX> &cursor) {
    Row r; int prev=0,last=-1;
    for(uint32_t m=avail[s];m;m&=m-1) {
        int j=__builtin_ctz(m); int k=r.count++;
        int w=sign*int(src[cursor[j]++]);
        int occ=cap[j]-remain[s][j];
        int gap=last<0?start[j]:start[j]-start[last]-cap[last];
        r.total+=gap*prev;
        if(k) r.following[k-1]=gap;
        r.j[k]=j; r.w[k]=w; r.incoming[k]=prev; r.occ[k]=occ;
        r.spill[k]=negpart(prev-w);
        r.total+=cap[j]*w+occ*r.spill[k];
        prev=w;last=j;
    }
    assert(r.count>0);
    int gap=n-start[last]-cap[last];
    r.following[r.count-1]=gap; r.total+=gap*prev;
    return r;
}
// Restore an oldest member in group j. If its group saturates, its
// whole contribution and following full run move to its predecessor;
// only the next nonfull group's initial-spill term changes thereafter.
int restore(const Row &r,int k) {
    int j=r.j[k];
    if(r.occ[k]+1<cap[j]) return r.total+r.spill[k];
    int w=r.w[k],v=r.incoming[k];
    int change=(cap[j]+r.following[k])*(v-w)-r.occ[k]*r.spill[k];
    if(k+1<r.count) change+=r.occ[k+1]*(negpart(v-r.w[k+1])-r.spill[k+1]);
    return r.total+change;
}
// Use a direct positive-magnitude floor/ceil computation, independent
// of the author's reciprocal divider.  Precompute its entire domain.
int main(int argc,char **argv) {
    assert(argc>=8); t=atoi(argv[1]);H=atoi(argv[2]);sign=atoi(argv[3]);
    lambdaN=atoi(argv[4]);lambdaD=atoi(argv[5]);anchor=atoi(argv[6]);G=argc-7;
    assert(G<=GMAX&&t>=1&&t<=TMAX&&H>=1&&(sign==1||sign==-1));
    assert(lambdaN>0&&lambdaD>0);
    n=0;NS=1;
    for(int j=0;j<G;++j) {cap[j]=atoi(argv[j+7]);assert(cap[j]>0);start[j]=n;n+=cap[j];radix[j]=NS;assert(NS<=10000000/(cap[j]+1));NS*=cap[j]+1;}
    assert(n>t&&n<=40);base=NS-1;
    remain.resize(NS);avail.resize(NS);
    for(int s=0;s<NS;++s) for(int j=0;j<G;++j) {
        remain[s][j]=(s/radix[j])%(cap[j]+1);
        if(remain[s][j]) avail[s]|=1u<<j;
    }
    ways.assign(t+1,std::vector<U>(NS));
    std::fill(ways[0].begin(),ways[0].end(),1);
    for(int k=1;k<=t;++k) for(int s=0;s<NS;++s) for(uint32_t m=avail[s];m;m&=m-1) {
        int j=__builtin_ctz(m); U x=ways[k-1][s-radix[j]];
        assert(ways[k][s]<=std::numeric_limits<U>::max()-x);ways[k][s]+=x;
    }
    first.resize(t+1);
    for(int p=1;p<=t;++p) {
        U z=0;
        for(int j=0;j<G;++j) {first[p][j]=z;z+=ways[p-1][base-radix[j]];}
        assert(z==ways[p][base]);
    }
    task.resize(t);
    for(int p=0;p<t;++p) {
        splitTasks(p,std::min(3,p),base,Task{});
        U z=0,zfull=0;std::array<U,GMAX> cursor=first[p+1];
        for(const Task &q:task[p]) {
            assert(q.out==z);z+=ways[p-q.depth][q.s];
            if(p==t-1){assert(q.full==zfull);zfull+=ways[t-q.depth][q.s];}
            for(int j=0;j<G;++j) if(remain[q.s][j]) {
                assert(q.next[j]==cursor[j]);cursor[j]=q.end[j];
            }
        }
        assert(z==ways[p][base]);
        if(p==t-1) assert(zfull==ways[t][base]);
        for(int j=0;j<G;++j) assert(cursor[j]==first[p+1][j]+ways[p][base-radix[j]]);
    }
    std::vector<std::unique_ptr<V[]>> f(t+1);
    for(int p=0;p<=t;++p) {
        f[p].reset(new V[ways[p][base]]);
        #pragma omp parallel for schedule(static)
        for(U i=0;i<ways[p][base];++i)f[p][i]=CAP;
    }
    std::unique_ptr<V[]> g(new V[ways[t][base]]);
    int mx=CAP;
    std::cerr<<"n="<<n<<" t="<<t<<" groups="<<G<<" state="<<ways[t][base]<<" tails="<<ways[t-1][base]<<" cap="<<CAP<<" tasks="<<task[t-1].size()<<"\n";
    std::cout<<"h=0 min="<<CAP<<" max="<<CAP<<" empty="<<CAP<<" divisor=1 ratio_num=0 ratio_den=1 cert=0\n";
    std::vector<int> divTable(n*CAP+1);
    for(int h=1;h<=H;++h) {
        int d=std::max(1,(n*mx+CAP-1)/CAP);
        for(int v=0;v<=n*mx;++v) divTable[v]=(v+(sign<0?d-1:0))/d;
        Extrema total(sign);
        for(int p=0;p<t;++p) {
            auto &tt=task[p]; bool full=(p==t-1);
            #pragma omp parallel
            {
                Extrema ex(sign);
                #pragma omp for schedule(dynamic,1)
                for(size_t ti=0;ti<tt.size();++ti) {
                    const Task &q=tt[ti]; U out=q.out,fullOut=q.full;
                    auto cursor=q.next;
                    auto visit=[&](int s) {
                        Row row=getRow(s,f[p+1].get(),cursor);
                        int mag=sign*row.total;assert(mag>0&&mag<=n*mx);
                        int v=divTable[mag]; ex.add(v,f[p][out]);f[p][out++]=V(v);
                        // Full old queues are tail followed by oldest. Their
                        // successor is the same new-prefix row after restoring
                        // the old member's occupancy, so one pass computes both.
                        if(full) for(int k=0;k<row.count;++k) {
                            int x=sign*restore(row,k);assert(x>0&&x<=n*mx);
                            int y=divTable[x];ex.add(y,f[t][fullOut]);g[fullOut++]=V(y);
                        }
                    };
                    enumerate(p-q.depth,q.s,visit);
                    assert(out==q.out+ways[p-q.depth][q.s]);
                    if(full) assert(fullOut==q.full+ways[t-q.depth][q.s]);
                    assert(cursor==q.end);
                }
                #pragma omp critical
                total.merge(ex);
            }
        }
        f[t].swap(g);mx=total.hi;
        bool cert=h-1>=anchor&&(sign>0 ? U(d)*total.a*lambdaD>=total.b*U(lambdaN) : U(d)*total.a*lambdaD<=total.b*U(lambdaN));
        std::cout<<"h="<<h<<" min="<<total.lo<<" max="<<total.hi<<" empty="<<f[0][0]<<" divisor="<<d<<" ratio_num="<<total.a<<" ratio_den="<<total.b<<" cert="<<cert<<'\n'<<std::flush;
        if(cert)break;
    }
}
