// Exact finite lower bounds for the triangular Ferrers rook graph.
// g++ -O3 -march=native -std=c++17 triangle-finite-agent17.cpp -o triangle
// echo 9 | ./triangle
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_set>
#ifdef __AVX2__
#include <immintrin.h>
#endif
using namespace std;
constexpr int MAX=64;
using V=array<uint8_t,MAX>;
using U=uint64_t;
int N,d,root=0;
U all;
vector<U> adj,cuts;
struct Req{V a{}; int cost=0; U mask=0;};
vector<vector<Req>> opts;
uint64_t nodes=0, leaves=0, reduced_prune=0, memo_prune=0, rank_calls=0, degree_prune=0;
struct Hash{size_t operator()(const V& x)const{
    size_t h=0xcbf29ce484222325ull;
    for(int i=0;i<N;i++)h=(h^x[i])*0x100000001b3ull;
    return h;
}};
unordered_set<V,Hash> visited;
int deficit(const V&a,const V&b){
#if defined(__AVX2__)
    __m256i x=_mm256_subs_epu8(_mm256_loadu_si256((const __m256i*)a.data()),_mm256_loadu_si256((const __m256i*)b.data()));
    __m256i y=_mm256_subs_epu8(_mm256_loadu_si256((const __m256i*)(a.data()+32)),_mm256_loadu_si256((const __m256i*)(b.data()+32)));
    __m256i s=_mm256_add_epi64(_mm256_sad_epu8(x,_mm256_setzero_si256()),_mm256_sad_epu8(y,_mm256_setzero_si256()));
    alignas(32) uint64_t z[4];_mm256_store_si256((__m256i*)z,s);
    return z[0]+z[1]+z[2]+z[3];
#else
    int s=0;for(int i=0;i<N;i++)s+=max(0,int(a[i])-b[i]);return s;
#endif
}
bool leq(const V&a,const V&b){return deficit(a,b)==0;}
U burning(const V&a,int v){
    U burn=1ull<<v;
    while(true){
        U old=burn;
        U left=all^burn;
        while(left){
            int i=__builtin_ctzll(left);left&=left-1;
            if(__builtin_popcountll(adj[i]&burn)>a[i])burn|=1ull<<i;
        }
        if(burn==old)return burn;
    }
}
bool reduced(const V&a){return burning(a,root)==all;}
Req req(U s){
    Req r; r.mask=s;
    for(int i=0;i<N;i++) if((s>>i)&1){r.a[i]=__builtin_popcountll(adj[i]&(all^s));r.cost+=r.a[i];}
    return r;
}
// Return true as soon as the target obtains a chip; otherwise return its
// effective, target-reduced representative with zero chips at the target.
bool target(const V&init,int v,V&red){
    rank_calls++;
    V a=init;
    while(!a[v]){
        U burn=burning(a,v);
        if(burn==all){red=a;return false;}
        U S=all^burn;
        for(int i=0;i<N;i++){
            if(S>>i&1)a[i]-=__builtin_popcountll(adj[i]&burn);
            else a[i]+=__builtin_popcountll(adj[i]&S);
        }
    }
    return true;
}
vector<Req> allreq;
vector<vector<uint32_t>> target_cuts;
bool search(const V&a,int used){
    nodes++;
    if(nodes%1000000==0)cerr<<"nodes "<<nodes<<" leaves "<<leaves<<" memo "<<visited.size()<<"\n";
    if(!reduced(a)){reduced_prune++;return false;}
    if(!visited.insert(a).second){memo_prune++;return false;}
    vector<pair<int,V>> best;
    bool unresolved=false;
    // Necessary root-firing disjunction for every target.
    for(int v=0;v<N;v++){
        bool sat=false;
        for(auto&r:opts[v])if(leq(r.a,a)){sat=true;break;}
        if(sat)continue;
        vector<pair<int,V>> candidates;
        for(auto&r:opts[v]){
            V b=a;int cost=used;
            for(int i=0;i<N;i++)if(r.a[i]>b[i]){cost+=r.a[i]-b[i];b[i]=r.a[i];}
            if(cost<=d)candidates.push_back({cost,b});
        }
        if(candidates.empty()){degree_prune++;return false;}
        if(!unresolved||candidates.size()<best.size()){best=move(candidates);unresolved=true;}
        if(best.size()==1)break;
    }
    if(!unresolved){
        leaves++;
        // Stronger disjunction: reduce at a rank-failing target and use its
        // possible first legal firings to restrict any larger divisor.
        bool rank=true;
        for(int v=0;v<N;v++){
            V red{};
            if(target(a,v,red))continue;
            rank=false;
            if(used==d)return false;
            vector<pair<int,V>> candidates;
            V b=a;b[v]++;candidates.push_back({used+1,b});
            for(auto idx:target_cuts[v]){
                const auto&r=allreq[idx];
                if(deficit(r.a,red)>d-used)continue;
                b=a;int cost=used;
                for(int i=0;i<N;i++)if(r.a[i]>red[i]){
                    int delta=r.a[i]-red[i];cost+=delta;b[i]+=delta;
                }
                if(cost<=d)candidates.push_back({cost,b});
            }
            if(best.empty()||candidates.size()<best.size())best=move(candidates);
            if(best.size()==1)break;
        }
        if(rank){cout<<"WITNESS degree "<<used<<":";for(int i=0;i<N;i++)cout<<" "<<int(a[i]);cout<<"\n";return true;}
    }
    sort(best.begin(),best.end());
    best.erase(unique(best.begin(),best.end()),best.end());
    for(auto &p:best)if(search(p.second,p.first))return true;
    return false;
}
int main(){
    int nr; if(!(cin>>nr>>d)||nr<1||d<1||d>255) return 2;
    vector<int> rows(nr);
    for(int &x:rows) if(!(cin>>x)||x<1||x>=31) return 2;
    if(!is_sorted(rows.rbegin(),rows.rend())) return 2;
    int n=rows[0];
    vector<pair<int,int>> cells;
    vector<int> lens(n);
    for(int i=0;i<nr;i++)for(int j=0;j<rows[i];j++){cells.push_back({i,j});lens[j]++;}
    N=cells.size();if(N>=64)return 2;all=(1ull<<N)-1;
    adj.resize(N);
    for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j&&(cells[i].first==cells[j].first||cells[i].second==cells[j].second))adj[i]|=1ull<<j;
    vector<int> col(n);
    uint64_t cut_nodes=0;
    // Exhaust all low cuts using row contributions and a lower bound on
    // each unfinished column. Fix the root outside; append complements.
    auto enumcuts=[&](auto&& self,int row,int rowcost,U mask,int idx)->void{
        cut_nodes++;
        if(row==nr){
            if(mask){cuts.push_back(mask);cuts.push_back(all^mask);}
            return;
        }
        int L=rows[row];
        for(int bits=0;bits<(1<<L);bits++){
            if(!row&&(bits&1))continue;
            int k=__builtin_popcount(unsigned(bits)), rc=rowcost+k*(L-k);
            if(rc>d)continue;
            int bound=rc;
            for(int j=0;j<L;j++)col[j]+=(bits>>j)&1;
            for(int j=0;j<n;j++){
                int len=lens[j], seen=min(row+1,len);
                int in=col[j], out=seen-in;
                bound+=min(in*(len-in),out*(len-out));
            }
            if(bound<=d)self(self,row+1,rc,mask|(U(bits)<<idx),idx+L);
            for(int j=0;j<L;j++)col[j]-=(bits>>j)&1;
        }
    };
    enumcuts(enumcuts,0,0,0,0);
    cerr<<"cut enumeration nodes "<<cut_nodes<<"\n";
    cerr<<"cuts "<<cuts.size()<<"\n";
    opts.resize(N);target_cuts.resize(N);
    for(U s:cuts)allreq.push_back(req(s));
    for(int v=0;v<N;v++)for(uint32_t i=0;i<cuts.size();i++)if(!(cuts[i]>>v&1))target_cuts[v].push_back(i);
    for(int v=0;v<N;v++){
        Req singleton;singleton.a[v]=1;singleton.cost=1;
        vector<Req> raw{singleton};
        if(v!=root)for(auto&r:allreq)if((r.mask>>root&1)&&!(r.mask>>v&1))raw.push_back(r);
        sort(raw.begin(),raw.end(),[](auto&a,auto&b){return a.cost<b.cost;});
        for(auto&r:raw){
            bool dom=false;for(auto&x:opts[v])if(leq(x.a,r.a)){dom=true;break;}
            if(!dom)opts[v].push_back(r);
        }
    }
    cerr<<"options:";for(auto&v:opts)cerr<<" "<<v.size();cerr<<"\n";
    V a{};a[root]=1;
    bool yes=search(a,1);
    cout<<"rank "<<yes<<" nodes "<<nodes<<" leaves "<<leaves<<" reduced_prune "<<reduced_prune<<" memo_prune "<<memo_prune<<" degree_prune "<<degree_prune<<" rank_calls "<<rank_calls<<"\n";
}
