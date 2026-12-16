// Exact finite companion to the analytic Hamiltonian clique-host theorem.
// C++17: g++ -O3 -std=c++17 ddd_clique_host_agent17.cpp -o check && ./check
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;
static void require(bool b,const char* msg){if(!b)throw runtime_error(msg);}
struct Graph {
    int n,m; vector<int>S,T;vector<Mask>adj,dp;
    explicit Graph(const vector<int>& gaps):m(gaps.size()) {
        n=m+accumulate(gaps.begin(),gaps.end(),0);
        require(n<24,"unsupported order");
        int p=0;for(int l:gaps){S.push_back(p++);while(l--)T.push_back(p++);}
        adj.assign(n,0); dp.resize(size_t(1)<<n);
        for(int i=0;i<n;++i)add(i,(i+1)%n);
        for(int i:S)for(int j:S)if(i<j)add(i,j);
    }
    void add(int a,int b){adj[a]|=Mask(1)<<b;adj[b]|=Mask(1)<<a;}
    void del(int a,int b){adj[a]&=~(Mask(1)<<b);adj[b]&=~(Mask(1)<<a);}
    bool edge(int a,int b)const{return (adj[a]>>b)&1u;}
    // dp[mask] is precisely the set of endpoints of simple paths from w
    // whose vertex set is mask. Every extension strictly increases mask.
    vector<int> row(int w){
        fill(dp.begin(),dp.end(),0);dp[Mask(1)<<w]=Mask(1)<<w;
        vector<int>F(n,n);Mask all=(Mask(1)<<n)-1,sm=0;
        for(int s:S)sm|=Mask(1)<<s;
        for(Mask mask=Mask(1)<<w;mask<=all;++mask){
            Mask p=dp[mask];if(!p)continue;
            int len=__builtin_popcount(mask);
            for(Mask u=p&sm;u;u&=u-1){int a=__builtin_ctz(u);F[a]=min(F[a],n-len);}
            while(p){int a=__builtin_ctz(p);p&=p-1;Mask q=adj[a]&~mask;
                while(q){Mask b=q&-q;q-=b;dp[mask|b]|=b;}}
        }
        vector<int>r;for(int s:S){require(F[s]<n,"unreachable selected vertex");r.push_back(F[s]);}return r;
    }
    // -1: monotone impossibility (some sorted deficit f[k]<k).
    // 0: exact DDD; >0: count of adjacent repeated sorted deficits.
    int status(){int bad=0;for(int w:T){auto f=row(w);sort(f.begin(),f.end());
        for(int k=0;k<m;++k){if(f[k]<k)return -1;if(k&&f[k]==f[k-1])++bad;}}
        return bad;
    }
};
vector<int> canonical(vector<int>g){auto b=g;for(int d=0;d<2;d++){
    for(int k=0;k<(int)g.size();k++){b=min(b,g);rotate(g.begin(),g.begin()+1,g.end());}
    reverse(g.begin(),g.end());}return b;
}
set<vector<int>> patterns(int m,int n){
    set<vector<int>>ans;vector<int>g(m);
    function<void(int,int)> rec=[&](int i,int rem){if(i==m){if(rem)return;
        // Analytic necessary boundary sum bound: G >= m(m-1)/2+g_j+1.
        int G=n-m;for(int k=0;k<m;k++)if(G<m*(m-1)/2+g[k]+1)return;
        ans.insert(canonical(g));return;}
        for(int l=2;l<=rem-2*(m-i-1);l++){g[i]=l;rec(i+1,rem-l);}};
    rec(0,n-m);return ans;
}
struct Stats{long long nodes=0,prunes=0;};
bool dfs(Graph&s,const vector<pair<int,int>>&es,int k,Stats&st){
    ++st.nodes;int b=s.status();if(b<0){++st.prunes;return false;}if(!b)return true;
    for(int i=k;i<(int)es.size();i++){auto [a,c]=es[i];s.add(a,c);
        bool found=dfs(s,es,i+1,st);s.del(a,c);if(found)return true;}return false;
}
void exclude(int n){
    for(auto g:patterns(4,n)){Graph s(g);cout<<"n="<<n<<" gaps";for(int x:g)cout<<" "<<x;
        int b=s.status();cout<<" base="<<b;if(b<0){cout<<" monotone-impossible\n";continue;}
        require(b!=0,"unexpected DDD base");
        vector<pair<int,int>> allowed;
        for(int a=0;a<s.n;++a)for(int c=a+1;c<s.n;++c)if(!s.edge(a,c)){
            s.add(a,c);int z=s.status();s.del(a,c);if(z>=0)allowed.emplace_back(a,c);}
        Stats st;bool found=dfs(s,allowed,0,st);cout<<" allowed="<<allowed.size()<<" nodes="<<st.nodes<<" prunes="<<st.prunes<<" found="<<found<<"\n";
        require(!found,"unexpected smaller K4 realization");
    }
}
Graph bipartite_gaps(const vector<int>& gaps){Graph s(gaps);for(int i=0;i<s.m;++i){
    int g=gaps[i];require(g>=2&&g%2==0,"bad bipartite gap");int a=s.S[i];
    for(int j=0;j<=g+1;++j)for(int k=j+1;k<=g+1;++k)if((j+k)%2)s.add((a+j)%s.n,(a+k)%s.n);
    }return s;
}
void test_formula(const vector<int>& gaps,bool expected){Graph s=bipartite_gaps(gaps);bool ddd=true;
    for(int i=0;i<s.m;++i)for(int j=1;j<=gaps[i];++j){int w=(s.S[i]+j)%s.n;
        auto f=s.row(w);vector<int>want(s.m);for(int t=0;t<s.m;++t){
            if(t==i)want[t]=(j%2)?0:1;
            else if(t==(i+1)%s.m)want[t]=(j%2)?1:0;
            else if(j%2)want[t]=min(gaps[(t+s.m-1)%s.m],gaps[t]+1);
            else want[t]=min(gaps[t],gaps[(t+s.m-1)%s.m]+1);
        }
        require(f==want,"analytic bipartite-gap formula mismatch");sort(f.begin(),f.end());if(adjacent_find(f.begin(),f.end())!=f.end())ddd=false;
    }
    require(ddd==expected,"unexpected DDD status");cout<<"formula n="<<s.n<<" gaps";for(int g:gaps)cout<<" "<<g;cout<<" DDD="<<ddd<<"\n";
}
int main(){try{
    exclude(14);exclude(15);
    test_formula({2,2,2},true);
    test_formula({2,4,2,4},true);
    test_formula({2,2,2,2},false);
    test_formula({2,4,6},true);
    test_formula({2,4,2,2},false);
    cout<<"PASS: exact K4 minimum 16; all bipartite-gap formula diagnostics\n";
}catch(const exception&e){cerr<<"FAIL: "<<e.what()<<"\n";return 1;}}
