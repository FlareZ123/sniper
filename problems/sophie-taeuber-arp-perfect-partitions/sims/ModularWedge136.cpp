#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <deque>
#include <iostream>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;

struct Graph {
    int p,h,T,A,D;
    uint64_t n;
    vector<vector<int>> roots;
    vector<uint64_t> pw;
    Graph(int pp,int hh,int aa,int dd):p(pp),h(hh),T(hh-1),A(aa),D(dd),roots(p),pw(2*hh) {
        if(p<2||p>151||h<2||h>9||A<0||A>=p||D<0||D>=p) throw runtime_error("invalid parameters");
        pw[0]=1;
        for(int i=1;i<2*h;i++) {
            if(pw[i-1]>100000000ULL/p) throw runtime_error("state cap");
            pw[i]=pw[i-1]*p;
        }
        n=pw[2*h-1];
        for(int x=0;x<p;x++) roots[x*x%p].push_back(x);
    }
    int mod(int x) const { x%=p;return x<0?x+p:x; }
    // State: (q_1..q_T at i-1, q_1..q_T at i, z at i-1).
    // Every top-down root is enumerated; no geometry or positivity pruning.
    template<class F> void edges(uint64_t s,F emit) const {
        array<int,20> prev{},q{},oldclip{};
        uint64_t t=s;
        for(int j=1;j<=T;j++){prev[j]=t%p;t/=p;}
        for(int j=1;j<=T;j++){q[j]=t%p;t/=p;oldclip[j]=mod(prev[j]-q[j]);}
        int zp=t%p;
        uint64_t base=0;
        for(int j=1;j<=T;j++) base+=q[j]*pw[j-1];
        auto descend=[&](auto&& self,int j,int Xnext,uint64_t dst,int weight)->void {
            if(j<0){emit(dst,weight);return;}
            int Y=mod(q[j+1]-q[j]), slack=mod(Xnext-oldclip[j+1]);
            for(int e=0;e<=D;e++) for(int v:roots[mod(Y*Y+2*Y*slack-oldclip[j]*oldclip[j]-A-e)]) {
                int qnew=mod(q[j]+v), c=mod(q[j+1]-qnew), X=mod(slack+c);
                self(self,j-1,X,dst+qnew*pw[T+j],weight+e);
            }
        };
        for(int e=0;e<=D;e++) for(int w:roots[mod((zp-q[T])*(zp-q[T])-oldclip[T]*oldclip[T]-A-e)]) {
            int z=mod(q[T]+w);
            descend(descend,T-1,mod(zp-z),base+z*pw[2*T],e);
        }
    }
    // Independent literal row verification, not the rearranged root equations.
    // Return the sum of unique residue defects, or -1 for a nonedge.
    int literal(uint64_t s,uint64_t d) const {
        array<int,20> v{},q{},qnew{},pre{},c{},X{};
        for(int j=1;j<=T;j++){v[j]=s%p;s/=p;}
        for(int j=1;j<=T;j++){q[j]=s%p;s/=p;}
        int zp=s%p;
        for(int j=1;j<=T;j++){if(int(d%p)!=q[j])return -1;d/=p;}
        for(int j=1;j<=T;j++){qnew[j]=d%p;d/=p;pre[j]=mod(v[j]-q[j]);c[j]=mod(q[j]-qnew[j]);}
        int z=d%p;X[T]=mod(zp-z);
        for(int j=T-1;j>=0;j--)X[j]=mod(X[j+1]-pre[j+1]+c[j+1]);
        int w=mod(X[T]*(zp+z-2*q[T])-pre[T]*pre[T]-A);
        if(w>D)return -1;
        for(int j=0;j<T;j++) {
            int e=mod(2*X[j]*(q[j+1]-q[j])-c[j+1]*c[j+1]-pre[j]*pre[j]-A);
            if(e>D)return -1;
            w+=e;
        }
        return w;
    }
    // For small graphs compare against all compatible literal successor states.
    void independent_count(uint64_t expected) const {
        if(n*pw[h]>50000000ULL)return;
        uint64_t count=0;
        for(uint64_t i=0;i<n;i++) {
            uint64_t base=(i/pw[T])%pw[T];
            for(uint64_t suffix=0;suffix<pw[h];suffix++) if(literal(i,base+suffix*pw[T])>=0) count++;
        }
        if(count!=expected)throw runtime_error("independent literal count differs");
    }
    // Kahn rank. In the expected DAG cases, validate every edge a second time.
    void rank_test(uint64_t expectedEdges,int expectedRank) const {
        vector<uint32_t> indeg(n),rank(n);
        uint64_t es=0;
        for(uint64_t i=0;i<n;i++)edges(i,[&](uint64_t j,int w){
            if(j>=n||literal(i,j)!=w)throw runtime_error("invalid edge");
            indeg[j]++;es++;
        });
        independent_count(es);
        if(es!=expectedEdges)throw runtime_error("edge count mismatch");
        vector<uint32_t> q;q.reserve(n);
        for(uint64_t i=0;i<n;i++)if(!indeg[i])q.push_back(i);
        uint32_t best=0;
        for(size_t k=0;k<q.size();k++){
            auto i=q[k];best=max(best,rank[i]);
            edges(i,[&](uint64_t j,int){rank[j]=max(rank[j],rank[i]+1);if(!--indeg[j])q.push_back(j);});
        }
        if(expectedRank<0){if(q.size()==n)throw runtime_error("cyclic control unexpectedly acyclic");}
        else {
            if(q.size()!=n||best!=uint32_t(expectedRank))throw runtime_error("rank mismatch or cycle");
            for(uint64_t i=0;i<n;i++)edges(i,[&](uint64_t j,int){if(rank[i]>=rank[j])throw runtime_error("rank invalid");});
        }
        cout<<"rank p="<<p<<" h="<<h<<" A="<<A<<" states="<<n<<" edges="<<es<<" removed="<<q.size()<<" maxrank="<<best<<" "<<(q.size()==n?"DAG":"CYCLIC")<<endl;
    }
    // Verify a/b as exact modular minimum mean by an integer potential and
    // existence of a zero reduced-cost directed cycle. 'flip' counts A instead
    // of A+1. The potential generator is not trusted: all edges are checked.
    void mean_test(int a,int b,bool flip,int expectedRange,uint64_t expectedEdges) const {
        if(D!=1||a<=0||b<=0)throw runtime_error("bad mean test");
        vector<vector<pair<uint32_t,int>>> adj(n);
        uint64_t es=0;
        for(uint64_t i=0;i<n;i++)edges(i,[&](uint64_t j,int w){
            if(j>=n||literal(i,j)!=w)throw runtime_error("invalid weighted edge");
            adj[i].emplace_back(j,flip?h-w:w);es++;
        });
        independent_count(es);
        if(es!=expectedEdges)throw runtime_error("weighted edge count mismatch");
        vector<int64_t> dist(n);
        vector<uint8_t> inq(n,1);
        deque<uint32_t> q;
        for(uint32_t i=0;i<n;i++)q.push_back(i);
        uint64_t updates=0;
        while(!q.empty()){
            auto u=q.front();q.pop_front();inq[u]=0;
            for(auto [v,w]:adj[u]){
                int64_t z=dist[u]+int64_t(b)*w-a;
                if(z<dist[v]){
                    dist[v]=z;
                    if(++updates>100000000ULL)throw runtime_error("potential search cap");
                    if(!inq[v]){
                        if(!q.empty()&&dist[v]<dist[q.front()])q.push_front(v);else q.push_back(v);
                        inq[v]=1;
                    }
                }
            }
        }
        auto [lo,hi]=minmax_element(dist.begin(),dist.end());
        if(*hi-*lo!=expectedRange)throw runtime_error("potential range mismatch");
        vector<uint32_t> indeg(n);
        for(uint64_t u=0;u<n;u++)for(auto [v,w]:adj[u]){
            int64_t z=dist[u]+int64_t(b)*w-a;
            if(dist[v]>z)throw runtime_error("invalid potential");
            if(dist[v]==z)indeg[v]++;
        }
        // A nonempty Kahn remainder proves a cycle of tight edges.
        vector<uint32_t> order;
        for(uint32_t i=0;i<n;i++)if(!indeg[i])order.push_back(i);
        for(size_t k=0;k<order.size();k++){
            auto u=order[k];
            for(auto [v,w]:adj[u])if(dist[v]==dist[u]+int64_t(b)*w-a&&!--indeg[v])order.push_back(v);
        }
        if(order.size()==n)throw runtime_error("no tight cycle for sharpness");
        cout<<"mean p="<<p<<" h="<<h<<" A="<<A<<" flip="<<flip<<" a/b="<<a<<"/"<<b<<" range="<<*lo<<","<<*hi<<" edges="<<es<<" tight_remainder="<<n-order.size()<<" PASS"<<endl;
    }
};

int main(int argc,char**argv){
    // Smaller individual regression selectable for low-memory CI shards.
    int group=argc==2?atoi(argv[1]):0;
    if(argc>2||group<0||group>3)throw runtime_error("usage: executable [0..3]");
    if(group==0||group==1){
        Graph(3,2,1,0).rank_test(12,2); // prior height-two control
        Graph(5,3,2,0).rank_test(1920,8);
        Graph(13,3,2,0).rank_test(314496,40);
        Graph(17,3,3,0).rank_test(1253376,68);
        Graph(23,3,1,0).rank_test(5899960,97);
        Graph(5,4,2,0).rank_test(48000,9);
        Graph(5,5,2,0).rank_test(1209600,-1); // genuine modular limit, not geometric counterexample
    }
    if(group==0||group==2)Graph(31,3,1,0).rank_test(26839800,139);
    if(group==0||group==3){
        for(bool flip:{false,true}){
            Graph(5,2,2,1).mean_test(2,7,flip,11,320);
            Graph(5,3,2,1).mean_test(1,4,flip,9,15360);
            Graph(5,4,2,1).mean_test(2,11,flip,18,742400);
        }
    }
    cout<<"PASS group "<<group<<endl;
}
