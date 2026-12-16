// Exact bounded one-b-code search via invariant distance cuts.
// GNU libstdc++ _Find_first; k<=22 fits the 256-vertex bitset.
#include <algorithm>
#include <bitset>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <utility>
#include <vector>
using namespace std;
constexpr int MAXV=256;
using BS=bitset<MAXV>;
struct Solver {
    int n,target,N; vector<pair<int,int>> xy; vector<BS> g;
    vector<int> path,answer;
    uint64_t nodes=0;
    int first(const BS &s) {return s._Find_first();}
    bool expand(BS P) {
        ++nodes;
        if(path.size()+P.count()<(size_t)target) return false;
        vector<int> order,colors; int color=0;
        BS remaining=P;
        while(remaining.any()) {
            ++color;BS avail=remaining;
            while(avail.any()) {
                int v=first(avail);order.push_back(v);colors.push_back(color);
                remaining.reset(v);avail.reset(v);avail&=~g[v];
            }
        }
        for(int j=(int)order.size()-1;j>=0;--j) {
            if((int)path.size()+colors[j]<target)return false;
            int v=order[j];path.push_back(v);
            if((int)path.size()==target){answer=path;return true;}
            if(expand(P&g[v]))return true;
            path.pop_back();P.reset(v);
        }
        return false;
    }
    bool run(int k,int t,uint64_t m) {
        n=k;target=t;path.clear();answer.clear();xy.clear();
        vector<pair<int,int>> v;
        for(int i=0;i<k;i++)for(int j=0;j<k-i;j++)v.push_back({i,j});
        N=v.size(); if(N>MAXV)abort();
        vector<BS> h(N);vector<int> deg(N);
        for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
            int d=abs(v[i].first-v[j].first),e=abs(v[i].second-v[j].second);
            if((d==0 || (m>>d&1)) && !(m>>e&1))continue;
            h[i].set(j);h[j].set(i);++deg[i];++deg[j];
        }
        vector<int> alive;BS A;for(int i=0;i<N;i++)A.set(i);
        bool changed=true;
        while(changed){changed=false;for(int i=0;i<N;i++)if(A.test(i)&& (h[i]&A).count()<(size_t)(target-1)){A.reset(i);changed=true;}}
        for(int i=0;i<N;i++)if(A.test(i))alive.push_back(i);
        if((int)alive.size()<target)return false;
        stable_sort(alive.begin(),alive.end(),[&](int i,int j){return (h[i]&A).count()>(h[j]&A).count();});
        int M=alive.size();g.assign(M,BS());BS P;
        for(int i=0;i<M;i++) {xy.push_back(v[alive[i]]);P.set(i);for(int j=0;j<M;j++)if(h[alive[i]].test(alive[j]))g[i].set(j);}
        return expand(P);
    }
};
int main(int argc,char**argv){
    if(argc<3){cerr<<"usage k target [start end] [shuffle_seed]\n";return 2;}
    int k=atoi(argv[1]),target=atoi(argv[2]);if(k<2||k>22||target<1)return 2;
    uint64_t M=1ULL<<(k-2),start=argc>=4?stoull(argv[3]):0,end=argc>=5?min<uint64_t>(M,stoull(argv[4])):M;
    if(start>end)return 2;
    vector<uint64_t> masks(end-start);iota(masks.begin(),masks.end(),start);
    if(argc>=6){mt19937_64 rng(stoull(argv[5]));shuffle(masks.begin(),masks.end(),rng);}
    Solver S;auto t0=chrono::steady_clock::now();uint64_t cases=0;
    for(auto raw:masks){uint64_t m=(raw<<2)|2;++cases;
        if(S.run(k,target,m)){
            cout<<"FOUND k="<<k<<" target="<<target<<" mask="<<m<<" tested="<<cases<<" nodes="<<S.nodes<<"\n";
            for(int i:S.answer)cout<<"("<<S.xy[i].first<<","<<S.xy[i].second<<") ";cout<<"\n";return 0;}
        if(cases%1024==0)cerr<<"PROGRESS "<<cases<<" nodes="<<S.nodes<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
    }
    cout<<"UNSAT k="<<k<<" target="<<target<<" range="<<start<<":"<<end<<" masks="<<cases<<" nodes="<<S.nodes<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
}
