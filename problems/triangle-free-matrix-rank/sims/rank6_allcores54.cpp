// Exact extension of the four k=6,n=8 cyclic-cover support types.
// No numerical linear algebra.  C++17; all masks have at most 11 bits.
#include <array>
#include <algorithm>
#include <set>
#include <map>
#include <numeric>
#include <functional>
#include <vector>
#include <string>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
using M=unsigned;
using G=array<M,15>;
int pc(M x){return __builtin_popcount(x);}
int lo(M x){return __builtin_ctz(x);}
M bits(int n){return (1u<<n)-1;}
bool cyclic(const G&g,M s){
  while(s){M t=s;for(M u=s;u;u&=u-1){int i=lo(u);if(!(g[i]&s)){s^=1u<<i;break;}}
    if(t==s)return true;
  }return false;
}
bool allcyc(const G&g,int n,int k){
  for(M s=1;s<=bits(n);s++)if(pc(s)==k&&!cyclic(g,s))return false;
  return true;
}
bool triangle_free(const G&g,int n){
  for(int i=0;i<n;i++)for(M x=g[i];x;x&=x-1){
    int j=lo(x);if(g[j]&(1u<<i))return false;
    for(M y=g[j];y;y&=y-1)if(g[lo(y)]&(1u<<i))return false;
  }return true;
}
struct Reach{M s;G r;};
vector<Reach> needs(const G&g,int n){
  vector<Reach> z;
  for(M s=1;s<=bits(n);s++)if(pc(s)==6&&!cyclic(g,s)){
    G r{};for(M x=s;x;x&=x-1){int i=lo(x);r[i]=g[i]&s;}
    for(M x=s;x;x&=x-1){int k=lo(x);for(M y=s;y;y&=y-1){int i=lo(y);if(r[i]&(1u<<k))r[i]|=r[k];}}
    z.push_back({s,r});
  }return z;
}
bool closes(const vector<Reach>&req,M I,M O){
  for(const auto&v:req){bool ok=false;
    for(M x=O&v.s;x;x&=x-1)if(v.r[lo(x)]&I){ok=true;break;}
    if(!ok)return false;
  }return true;
}
bool no_tri(const G&g,M I,M O){
  for(M x=O;x;x&=x-1)if(g[lo(x)]&I)return false;
  return true;
}
G extend(const G&g,int n,M I,M O){
  G h=g;h[n]=O;for(M x=I;x;x&=x-1)h[lo(x)]|=1u<<n;return h;
}

M inmask(const G&g,int n,int v){
    M s=0;for(int i=0;i<n;i++)if(g[i]&(1u<<v))s|=1u<<i;return s;
}
int acyclic_number(const G&g,M s){
 int a=0;
 for(M t=s;t;t=(t-1)&s)if(pc(t)>a&&!cyclic(g,t))a=pc(t);
 return a;
}
bool degree6(const G&g,int n){
    for(int i=0;i<n;i++){
        M I=inmask(g,n,i),O=g[i];int a=pc(I),b=pc(O);
        if(a>6||b>6||(a>=3&&b>=3)||a+(10-n)<1||b+(10-n)<1)return false;
        if(acyclic_number(g,I)+acyclic_number(g,O)>5)return false;
    }
    return true;
}
// Canonical encoding by invariant color refinement followed by all
// permutations within color classes. Sorting signature classes is canonical.
string canon(const G&g,int n){
    vector<int> color(n,0);
    for(int round=0;round<n;round++){
        int k=*max_element(color.begin(),color.end())+1;
        vector<vector<int>> sig(n,vector<int>(1+2*k));
        for(int i=0;i<n;i++){
            sig[i][0]=color[i];
            for(int j=0;j<n;j++){
                if(g[i]>>j&1)sig[i][1+color[j]]++;
                if(g[j]>>i&1)sig[i][1+k+color[j]]++;
            }
        }
        auto sorted=sig;sort(sorted.begin(),sorted.end());sorted.erase(unique(sorted.begin(),sorted.end()),sorted.end());
        vector<int> nxt(n);for(int i=0;i<n;i++)nxt[i]=lower_bound(sorted.begin(),sorted.end(),sig[i])-sorted.begin();
        if(nxt==color)break;color=nxt;
    }
    vector<vector<int>> classes(*max_element(color.begin(),color.end())+1);
    for(int i=0;i<n;i++)classes[color[i]].push_back(i);
    string best;vector<int> p;
    function<void(int)> rec=[&](int c){
        if(c==int(classes.size())){
            string s;for(int i:p)for(int j:p)s+=char('0'+((g[i]>>j)&1));
            if(best.empty()||s<best)best=s;
            return;
        }
        auto a=classes[c];do{
            p.insert(p.end(),a.begin(),a.end());rec(c+1);p.resize(p.size()-a.size());
        }while(next_permutation(a.begin(),a.end()));
    };
    rec(0);return best;
}
G decode(const string&s,int n){G g{};assert(s.size()==size_t(n*n));for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(s[i*n+j]=='1')g[i]|=1u<<j;return g;}
// Every cyclic oriented triangle-free graph contains a shortest directed
// cycle of length 4,5 or 6. Its induced support has no chord.
set<string> seed6(){
    set<string>S;
    for(int d=4;d<=6;d++){
        G g{};for(int i=0;i<d;i++)g[i]|=1u<<((i+1)%d);
        vector<pair<int,int>> free;
        for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(j>=d)free.push_back({i,j});
        function<void(size_t,G)> rec=[&](size_t k,G h){
            if(k==free.size()){
                assert(cyclic(h,bits(6)));if(triangle_free(h,6))S.insert(canon(h,6));return;
            }
            auto [i,j]=free[k];rec(k+1,h);G a=h;a[i]|=1u<<j;if(triangle_free(a,6))rec(k+1,a);
            G b=h;b[j]|=1u<<i;if(triangle_free(b,6))rec(k+1,b);
        };
        rec(0,g);
    }
    return S;
}
set<string> nextlayer(const set<string>&S,int n,int forbidden){
    set<string>T;
    for(const auto&s:S){
        G g=decode(s,n-1);
        for(M O=0;O<=bits(n-1);O++){
            M free=bits(n-1)^O;
            for(M I=free;;I=(I-1)&free){
                if(no_tri(g,I,O)){
                    G h=extend(g,n-1,I,O);if(allcyc(h,n,forbidden))T.insert(canon(h,n));
                }
                if(!I)break;
            }
        }
    }
    return T;
}
struct CoreStats{uint64_t root=0,stage9=0,stage10=0;};
void append6(const G&g,int n,int root,int remaining,set<string>&T,CoreStats&stats){
    assert(n+remaining==10);
    if(!remaining){
        assert(triangle_free(g,10)&&degree6(g,10)&&allcyc(g,10,7));
        stats.stage10++;T.insert(canon(g,10));return;
    }
    auto req=needs(g,n);
    M other=bits(n)^(1u<<root);
    // root -> new is fixed. Other incidences are all disjoint masks.
    for(M O=other;;O=(O-1)&other){
        if(pc(O)<=6&&no_tri(g,1u<<root,O)){
            M free=other^O;
            for(M X=free;;X=(X-1)&free){
                M I=X|(1u<<root);int a=pc(I),b=pc(O);
                if(a<=6&&!(a>=3&&b>=3)&&no_tri(g,I,O)){
                    G h=extend(g,n,I,O);
                    if(degree6(h,n+1)&&closes(req,I,O)){
                        if(n+1==9)stats.stage9++;
                        append6(h,n+1,root,remaining-1,T,stats);
                    }
                }
                if(!X)break;
            }
        }
        if(!O)break;
    }
}
int main(){
    auto S6=seed6();cout<<"n6 alpha<=5 types "<<S6.size()<<endl;assert(S6.size()==599);
    auto S7=nextlayer(S6,7,6);cout<<"n7 alpha<=5 types "<<S7.size()<<endl;assert(S7.size()==207);
    auto S8=nextlayer(S7,8,6);cout<<"n8 alpha<=5 types "<<S8.size()<<endl;assert(S8.size()==4);
    set<string>T;
    // On n10 alpha<=6, degree min>=1, max<=4, and at least one of
    // indegree/outdegree<=2 at each vertex. Summation gives a root with
    // outdegree d in {1,2}. Its n-1-d non-outneighbors have alpha<=5.
    for(int d:{1,2}){
        const auto&S=d==1?S8:S7;int k=9-d;CoreStats stats;
        for(const auto&s:S){
            G q=decode(s,k);
            for(M I=1;I<=bits(k);I++){
                int a=pc(I);
                if(a>6)continue;
                G h=extend(q,k,I,0);if(!degree6(h,k+1))continue;
                stats.root++;if(k+1==9)stats.stage9++;
                append6(h,k+1,k,d,T,stats);
            }
        }
        cout<<"root outdegree "<<d<<" root "<<stats.root<<" stage9 "<<stats.stage9<<" terminal "<<stats.stage10<<" cumulative_types "<<T.size()<<endl;
    }
    cout<<"TOTAL TYPES "<<T.size()<<endl;
    for(const auto&s:T)cout<<"CORE "<<s<<"\n";
}
