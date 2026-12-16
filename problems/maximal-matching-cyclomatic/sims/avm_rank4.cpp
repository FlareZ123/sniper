#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using U=uint32_t;using W=__uint128_t;
const int NMAX=15;
struct Hash { size_t operator()(W x)const { uint64_t z=(uint64_t)x ^ (uint64_t)(x>>64)*0x9e3779b97f4a7c15ULL;z^=z>>30;z*=0xbf58476d1ce4e5b9ULL;z^=z>>27;z*=0x94d049bb133111ebULL;return z^(z>>31);} };
using Graph=array<U,NMAX>;
using Set=unordered_set<W,Hash>;
int pc(U x){return __builtin_popcount(x);}int low(U x){return __builtin_ctz(x);}
void add(Graph &a,int i,int j){assert(i!=j);a[i]|=1u<<j;a[j]|=1u<<i;}
W adjacency(const Graph&a,const vector<int>&order){W code=0;for(int i=0;i<(int)order.size();i++)for(int j=0;j<i;j++)code=(code<<1)|((a[order[i]]>>order[j])&1);return code;}
Graph decode(W code,int n){Graph a{};for(int i=n-1;i>=0;i--)for(int j=i-1;j>=0;j--){if(code&1)add(a,i,j);code>>=1;}assert(code==0);return a;}
W canonical(const Graph &a,int n){
  vector<U> cells;array<U,NMAX> deg{};for(int i=0;i<n;i++)deg[pc(a[i])]|=1u<<i;for(U x:deg)if(x)cells.push_back(x);
  W best=~W(0);
  function<void(vector<U>)> visit=[&](vector<U> p){
    while(true){vector<U> q;for(U cell:p){if(pc(cell)==1){q.push_back(cell);continue;}
        vector<pair<uint64_t,U>> sig;for(U z=cell;z;z&=z-1){int v=low(z);uint64_t k=0;for(U c:p)k=(k<<4)|pc(a[v]&c);sig.emplace_back(k,1u<<v);}
        sort(sig.begin(),sig.end());for(size_t i=0;i<sig.size();){size_t j=i+1;U mask=sig[i].second;while(j<sig.size()&&sig[j].first==sig[i].first){mask|=sig[j].second;j++;}q.push_back(mask);i=j;}
      }
      if(q.size()==p.size())break;p.swap(q);
    }
    if((int)p.size()==n){vector<int> order;for(U z:p)order.push_back(low(z));best=min(best,adjacency(a,order));return;}
    int c=-1;for(int i=0;i<(int)p.size();i++)if(pc(p[i])>1&&(c<0||pc(p[i])<pc(p[c])))c=i;
    U done=0;for(U z=p[c];z;z&=z-1){int v=low(z);bool twin=false;for(U y=done;y;y&=y-1){int w=low(y);if((a[v]&~(1u<<w))==(a[w]&~(1u<<v))){twin=true;break;}}
      if(twin)continue;done|=1u<<v;vector<U> q=p;q[c]&=~(1u<<v);q.insert(q.begin()+c,1u<<v);visit(q);
    }
  };visit(cells);return best;
}
array<Set,NMAX+1> cores;
uint64_t kernels=0,assignments=0;
void make_cores(int b,vector<pair<int,int>> e,int cap){
  int t=e.size();vector<int> s(t);
  function<void(int,int)> rec=[&](int i,int used){
    if(i==t){Graph a{};int cur=b;for(int j=0;j<t;j++){auto [u,v]=e[j];int w=u;for(int k=0;k<s[j];k++){add(a,w,cur);w=cur++;}add(a,w,v);}assert(cur==b+used);for(int j=0;j<cur;j++)assert(pc(a[j])>=2);cores[cur].insert(canonical(a,cur));assignments++;return;}
    int mn=e[i].first==e[i].second?2:0;
    if(i&&e[i]==e[i-1])mn=max(mn,max(1,s[i-1]));
    for(int k=mn;k<=cap-b-used;k++){s[i]=k;rec(i+1,used+k);}
  };rec(0,0);
}
void all_kernels(int c,int cap){
  for(int b=1;b<=min(2*c-2,cap);b++){
    vector<pair<int,int>> pos;for(int i=0;i<b;i++)for(int j=i;j<b;j++)pos.emplace_back(i,j);
    vector<int> m(pos.size());array<int,NMAX> degree{};
    unordered_set<W,Hash> unique;
    function<void(int,int)> rec=[&](int i,int left){
      if(i==(int)pos.size()){
        if(left)return;for(int j=0;j<b;j++)if(degree[j]<3)return;
        U reach=1;bool changed=true;while(changed){changed=false;for(int k=0;k<(int)pos.size();k++)if(m[k]){auto [u,v]=pos[k];if(((reach>>u)&1)!=((reach>>v)&1)){reach|=(1u<<u)|(1u<<v);changed=true;}}}if(reach!=(1u<<b)-1)return;
        vector<int> p(b);iota(p.begin(),p.end(),0);W best=~W(0);
        do{W x=0;for(int u=0;u<b;u++)for(int v=u;v<b;v++){int r=min(p[u],p[v]),s=max(p[u],p[v]);int idx=r*b-r*(r-1)/2+s-r;x=(x<<4)|m[idx];}best=min(best,x);}while(next_permutation(p.begin(),p.end()));
        if(!unique.insert(best).second)return;
        kernels++;vector<pair<int,int>> e;for(int j=0;j<(int)pos.size();j++)for(int k=0;k<m[j];k++)e.push_back(pos[j]);make_cores(b,e,cap);return;
      }
      auto [u,v]=pos[i];int deficit=0;for(int j=0;j<b;j++)deficit+=max(0,3-degree[j]);if(deficit>2*left)return;
      for(int j=0;j<u;j++)if(degree[j]<3)return;
      for(int k=0;k<=left;k++){m[i]=k;degree[u]+=k;degree[v]+=k;rec(i+1,left-k);degree[u]-=k;degree[v]-=k;}m[i]=0;
    };rec(0,b+c-1);cerr<<"kernel b="<<b<<" unique="<<unique.size()<<"\n";
  }
  cerr<<"kernels "<<kernels<<" length assignments "<<assignments<<"\n";
}
array<uint64_t,NMAX/2+1> counts(const Graph&a,int n){array<uint64_t,NMAX/2+1> C{};function<void(U,U,int)> visit=[&](U rem,U exposed,int k){if(!rem){C[k]++;return;}int v=low(rem);U W=rem^(1u<<v);if(!(a[v]&exposed))visit(W,exposed|(1u<<v),k);for(U q=a[v]&W;q;q&=q-1)visit(W^(1u<<low(q)),exposed,k+1);};visit((1u<<n)-1,0,0);return C;}
bool perfect(const Graph&a,U rem){if(!rem)return true;int v=-1,dd=100;for(U q=rem;q;q&=q-1){int u=low(q);int d=pc(a[u]&rem);if(d<dd){v=u;dd=d;}}if(!dd)return false;U W=rem^(1u<<v);for(U q=a[v]&W;q;q&=q-1)if(perfect(a,W^(1u<<low(q))))return true;return false;}
string graph6(const Graph&a,int n){string s(1,char(n+63));int k=0,v=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++){v=(v<<1)|((a[j]>>i)&1);if(++k==6){s+=char(v+63);v=k=0;}}if(k)s+=char((v<<(6-k))+63);return s;}
int main(int argc,char**argv){int c=argc>1?stoi(argv[1]):4,cap=argc>2?stoi(argv[2]):14;assert(c>=2&&c<=4&&cap<=NMAX);all_kernels(c,cap);Set old;for(int n=1;n<=cap;n++){
    auto start=chrono::steady_clock::now();size_t coreCount=cores[n].size();Set next;next.swap(cores[n]);next.reserve(next.size()+old.size()*3);
    for(W code:old){Graph a=decode(code,n-1);U done=0;for(int v=0;v<n-1;v++){bool twin=false;for(U q=done;q;q&=q-1){int w=low(q);if((a[v]&~(1u<<w))==(a[w]&~(1u<<v))){twin=true;break;}}if(twin)continue;done|=1u<<v;add(a,v,n-1);next.insert(canonical(a,n));a[v]^=1u<<(n-1);a[n-1]=0;}}
    old.swap(next);cout<<"n="<<n<<" cores="<<coreCount<<" graphs="<<old.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<flush;
    if(n%2==0&&!old.empty()){
      uint64_t num=0,den=1;vector<W> best;uint64_t np=0;for(W code:old){Graph a=decode(code,n);if(!perfect(a,(1u<<n)-1))continue;np++;auto C=counts(a,n);uint64_t p=0,q=0;for(int k=0;k<=n/2;k++){p+=k*C[k];q+=C[k];}if(p*den>num*q){num=p;den=q;best.clear();}if(p*den==num*q)best.push_back(code);}
      uint64_t d=gcd(num,den);cout<<" perfect="<<np<<" max_among_perfect="<<num/d<<"/"<<den/d<<" types="<<best.size()<<"\n";
      if(num>uint64_t(n/2-1)*den)for(W code:best){auto a=decode(code,n);auto C=counts(a,n);cout<<"  "<<graph6(a,n)<<" polynomial";for(int k=0;k<=n/2;k++)if(C[k])cout<<" "<<k<<":"<<C[k];cout<<" edges";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(a[i]>>j&1)cout<<" "<<i<<"-"<<j;cout<<"\n";}else cout<<"  WARNING no strict perfect winner\n";
    }else cout<<"\n";cout.flush();
  }
}
