// Independent oriented path-component deletion recurrence. C++17 + Boost.
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <algorithm>
#include <chrono>
#include <numeric>
#include <stdexcept>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using Mask=uint32_t;
using U=uint64_t;
using Poly=vector<U>;
using boost::multiprecision::cpp_int;
vector<Mask> adj;
unordered_map<Mask,Poly> cache;
uint64_t pathvisits=0;
int ix(Mask m){return __builtin_ctz(m);}
int pop(Mask m){return __builtin_popcount(m);}
Mask low(Mask m){return m&-m;}
Mask component(Mask s, Mask b){
    Mask c=b, f=b;
    while(f){Mask l=low(f);f-=l;Mask a=adj[ix(l)]&s&~c;c|=a;f|=a;}
    return c;
}
void rightpaths(Mask S, Mask seen, int end, unordered_map<Mask,U>& paths){
    ++pathvisits; ++paths[seen];
    Mask opts=adj[end]&S&~seen;
    while(opts){Mask b=low(opts);opts-=b;rightpaths(S,seen|b,ix(b),paths);}
}
void leftpaths(Mask S, Mask seen, int end, int pivot, unordered_map<Mask,U>& paths){
    rightpaths(S,seen,pivot,paths);
    Mask opts=adj[end]&S&~seen;
    while(opts){Mask b=low(opts);opts-=b;leftpaths(S,seen|b,ix(b),pivot,paths);}
}
const Poly& rec(Mask S){
    auto found=cache.find(S); if(found!=cache.end())return found->second;
    if(!S) return cache.emplace(S,Poly{1}).first->second;
    Mask b=low(S), C=component(S,b);
    Poly ans;
    if(C!=S){
        const auto& a=rec(C); const auto& c=rec(S^C);
        ans.assign(a.size()+c.size()-1,0);
        for(size_t i=0;i<a.size();++i)for(size_t j=0;j<c.size();++j)ans[i+j]+=a[i]*c[j];
    }else{
        int v=ix(b), mindeg=pop(adj[v]&S);
        for(Mask M=S^b; M; M&=M-1){int u=ix(M);int d=pop(adj[u]&S);if(d<mindeg){v=u;mindeg=d;}}
        unordered_map<Mask,U> paths;
        leftpaths(S,Mask(1)<<v,v,v,paths);
        ans.assign(pop(S),0);
        for(auto [P,w]:paths){
            int k=pop(P)-1;
            const auto& p=rec(S^P);
            for(size_t j=0;j<p.size();++j)ans[j+k]+=w*p[j];
        }
        while(ans.size()>1&&ans.back()==0)ans.pop_back();
    }
    auto it=cache.emplace(S,move(ans)).first;
    if(cache.size()%100000==0)cerr<<"states "<<cache.size()<<" pathvisits "<<pathvisits<<'\n';
    return it->second;
}
pair<cpp_int,Poly> count(int n, bool reverse=false){
    if(n<1||n>30)throw invalid_argument("n must be in [1,30]");
    adj.assign(n,0);cache.clear();pathvisits=0;
    for(int u=0;u<n;++u)for(int v=u+1;v<n;++v){int s=(reverse?n-u:u+1)+(reverse?n-v:v+1);for(int k=2;k*k<=s;++k)if(k*k==s){adj[u]|=Mask(1)<<v;adj[v]|=Mask(1)<<u;}}
    int edges=0; for(Mask a:adj) edges+=pop(a); edges/=2;
    if(edges>42)throw logic_error("coefficient bound not established");
    auto start=chrono::steady_clock::now();
    auto p=rec((Mask(1)<<n)-1);
    vector<cpp_int> fac(n+1);fac[0]=1;for(int i=1;i<=n;++i)fac[i]=fac[i-1]*i;
    cpp_int ans=0;
    cout<<"n="<<n<<" reverse="<<reverse<<" coefficients:";
    for(size_t k=0;k<p.size();++k){cout<<' '<<p[k]; if(k%2)ans-=fac[n-k]*p[k];else ans+=fac[n-k]*p[k];}
    cout<<"\nanswer="<<ans<<" states="<<cache.size()<<" pathvisits="<<pathvisits<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
    return {ans,p};
}
int main(int argc,char**argv){
    if(argc>1){count(stoi(argv[1]),argc>2);return 0;}
    for(int n=1;n<=9;++n){auto a=count(n).first;vector<int> p(n);iota(p.begin(),p.end(),1);uint64_t b=0;do{bool ok=true;for(int i=0;i+1<n;++i){int s=p[i]+p[i+1];for(int k=2;k*k<=s;++k)if(k*k==s)ok=false;}b+=ok;}while(next_permutation(p.begin(),p.end()));if(a!=b){cerr<<"brute test failed\n";return 1;}}
    auto a=count(30);auto b=count(30,true);if(a!=b)return 2;
    if(a.first!=cpp_int("13688794959458225170907021896680"))return 3;
    cout<<"Both exact coefficient vectors and all brute checks agree.\n";
}
