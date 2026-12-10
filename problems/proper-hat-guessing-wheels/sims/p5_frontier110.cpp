// Exact edge-layer census, extending the pinned local-profile checker.
#define main legacy_census_main
#include "p5_pair_graph110.cpp"
#undef main
#include <set>
#include <cstdint>

bool admissible(const Graph& g, bool noK23) {
    // Triangle, pentagon, distance-two, K2,4 and K3,3 restrictions.
    for(int i=0;i<10;i++) {
        int N=g[i],N2=0;
        for(int j=0;j<10;j++) if(N>>j&1) N2 |= g[j];
        if(N2&N) return false;
        N2&=~(N|(1<<i));
        if(size(N2)>4) return false;
        for(int j=i+1;j<10;j++) {
            if(size(N&g[j])>=(noK23?3:4)) return false;
            if((N2>>j&1)&&(g[j]&N2)) return false;
            for(int k=j+1;k<10;k++) if(size(N&g[j]&g[k])>=3) return false;
        }
    }
    return true;
}
// Canonical exact edge code over all degree-preserving vertex permutations.
// Further group by the sorted degrees of adjacent vertices, an isomorphism invariant.
uint64_t canon_graph(const Graph& G) {
    vector<pair<vector<int>,int>> keys;
    for(int i=0;i<10;i++) {
        vector<int> v={size(G[i])};
        vector<int> D;
        for(int j=0;j<10;j++) if(G[i]>>j&1) D.push_back(size(G[j]));
        sort(D.begin(),D.end());v.insert(v.end(),D.begin(),D.end());
        keys.emplace_back(v,i);
    }
    sort(keys.begin(),keys.end());
    vector<vector<int>> groups;
    for(int i=0;i<10;i++) {
        if(i==0||keys[i-1].first!=keys[i].first) groups.push_back({});
        groups.back().push_back(keys[i].second);
    }
    uint64_t best=UINT64_MAX;
    vector<int> perm;
    function<void(int)> go=[&](int i){
        if(i==(int)groups.size()) {
            uint64_t code=0;int b=0;
            for(int u=0;u<10;u++)for(int v=u+1;v<10;v++) {
                if(G[perm[u]]>>perm[v]&1) code|=uint64_t(1)<<b;
                b++;
            }
            best=min(best,code);return;
        }
        auto a=groups[i];
        do {perm.insert(perm.end(),a.begin(),a.end());go(i+1);perm.resize(perm.size()-a.size());}
        while(next_permutation(a.begin(),a.end()));
    };
    go(0);return best;
}
int main(int argc,char**argv) {
    int target=argc>1?atoi(argv[1]):12;
    bool noK23=argc>2&&atoi(argv[2]);
    set<uint64_t> out;
    for(int d=3;d<=4;d++) {
        long long profiles=0,raw=0,filtered=0,passed=0;
        for(int n=0;n<=4;n++) {
            if(n>9-d)continue;
            vector<int>C;
            function<void(int)> gen=[&](int next) {
                if((int)C.size()<n) {
                    for(int m=next;m<(1<<d);m++){C.push_back(m);gen(m);C.pop_back();}return;
                }
                if(C!=canonical(d,C))return;
                vector<int> col(d);
                for(int m:C)for(int j=0;j<d;j++)col[j]+=m>>j&1;
                if(*max_element(col.begin(),col.end())>=d)return;
                int w=accumulate(col.begin(),col.end(),0);
                if(w+d>target||w+d+(9-d)*(8-d)/2<target||!profile(d,C))return;
                profiles++;
                Graph g{};
                for(int j=1;j<=d;j++)add(g,0,j);
                for(int i=0;i<n;i++)for(int j=0;j<d;j++)if(C[i]>>j&1)add(g,j+1,i+d+1);
                vector<pair<int,int>> poss;
                for(int a=d+1;a<10;a++)for(int b=a+1;b<10;b++)if(!(g[a]&g[b]))poss.emplace_back(a,b);
                for(int mask:subsets((1<<poss.size())-1,target-d-w)) {
                    Graph G=g;bool ok=true;
                    for(int i=0;i<(int)poss.size();i++)if(mask>>i&1) {
                        auto[a,b]=poss[i];add(G,a,b);
                        if(size(G[a])>d||size(G[b])>d){ok=false;break;}
                    }
                    if(!ok)continue;raw++;
                    if(!admissible(G,noK23))continue;filtered++;
                    for(int h=1;h<10;h++)if(!local(G,h)){ok=false;break;}
                    if(!ok)continue;passed++;
                    out.insert(canon_graph(G));
                }
            };
            gen(1);
        }
        cerr<<"degree "<<d<<" profiles "<<profiles<<" raw "<<raw<<" admissible "<<filtered<<" local "<<passed<<" distinct cumulative "<<out.size()<<"\n";
    }
    for(uint64_t code:out) {
        int b=0;for(int u=0;u<10;u++)for(int v=u+1;v<10;v++) {
            if(code>>b&1)cout<<u<<v<<" ";b++;
        }cout<<"\n";
    }
}
