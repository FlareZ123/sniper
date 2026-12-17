// Exact determinized frontier automaton for unique Hamiltonian grid cycles.
// Independent row-degree transfer enumeration; prune count vectors with no 1.
// C++17; no external dependencies.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <limits>
#include <numeric>
#include <queue>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using u16=uint16_t; using u32=uint32_t; using u64=uint64_t;
const int INF=1000000000;
struct Local {u16 keep,vert,out;};
struct Tr {u16 mask,dest; uint8_t count;};
struct Edge {u32 dest:28; u32 cost:4;};
static_assert(sizeof(Edge)==4);
struct Graph {
 int m,S; vector<vector<int>> st; unordered_map<u64,int> ix;
 vector<vector<Local>> local; vector<vector<Tr>> trans;
 unordered_map<string,u32> index;
 vector<const string*> vertices;
 vector<u64> off; vector<Edge> edges;
 vector<uint8_t> good, accept;
 u64 encode(const vector<int>&p) const {u64 x=0; for(int i=0;i<m;i++) x|=u64(p[i]+1)<<(4*i);return x;}
 Graph(int m):m(m),local(1<<m){}
 void states(){
   vector<int> p(m,-1);
   st.push_back({}); // completed
   st.push_back(p); // empty
   function<void(int,int,const function<void()>&)> gen;
   gen=[&](int a,int b,const function<void()>&emit){
      if(a>=b){emit();return;}
      gen(a+1,b,emit);
      for(int j=a+1;j<b;j++){
         p[a]=j;p[j]=a;
         gen(a+1,j,[&]{gen(j+1,b,emit);});
         p[a]=p[j]=-1;
      }
   };
   gen(0,m,[&]{if(any_of(p.begin(),p.end(),[](int j){return j>=0;}))st.push_back(p);});
   S=st.size();assert(S<65536);
   for(int i=1;i<S;i++)assert(ix.emplace(encode(st[i]),i).second);
   cerr<<"width="<<m<<" ordinary states (including E,C)="<<S<<"\n";
 }
 void local_patterns(int budget=-1, bool monochrome=false){
   u64 count=0;
   for(int V=0;V<(1<<(m-1));V++){
     function<void(int,int,int,int)> go=[&](int i,int I,int O,int K){
        if(i==m){
          int del=((1<<m)-1)^K;
          if(budget>=0&&__builtin_popcount(unsigned(del))>budget)return;
          if(monochrome && (del&0x5555) && (del&0xaaaa))return;
          local[I].push_back({u16(K),u16(V),u16(O)});count++;return;}
        int deg=(V>>i&1)+(i?(V>>(i-1)&1):0),b=1<<i;
        if(deg==0){go(i+1,I,O,K);go(i+1,I|b,O|b,K|b);}
        else if(deg==1){go(i+1,I|b,O,K|b);go(i+1,I,O|b,K|b);}
        else go(i+1,I,O,K|b);
     };go(0,0,0,0);
   }
   cerr<<"local degree configurations="<<count<<"\n";
 }
 void transitions(){
   trans.resize(S);trans[0].push_back({0,0,1});u64 raw=1,compressed=1;
   for(int a=1;a<S;a++){
     const auto&p=st[a];int I=0; for(int i=0;i<m;i++)if(p[i]>=0)I|=1<<i;
     vector<pair<u16,u16>> tv;
     for(auto l:local[I]){
        int par[16],cyc=0; iota(par,par+m,0);
        auto root=[&](int x){while(par[x]!=x)x=par[x];return x;};
        auto join=[&](int x,int y){x=root(x);y=root(y);if(x==y)cyc++;else par[x]=y;};
        for(int i=0;i<m;i++)if(p[i]>i)join(i,p[i]);
        for(int i=0;i<m-1;i++)if(l.vert>>i&1)join(i,i+1);
        if(l.keep==0){assert(a==1&&I==0&&l.out==0&&cyc==0);tv.emplace_back(0,1);continue;}
        int groups=0; for(int i=0;i<m;i++)if((l.keep>>i&1)&&root(i)==i)groups++;
        if(cyc){if(cyc==1&&groups==1&&!l.out)tv.emplace_back(l.keep,0);continue;}
        int first[16],ct[16]={};fill(first,first+16,-1);vector<int> q(m,-1);
        for(int i=0;i<m;i++)if(l.out>>i&1){int r=root(i);if(ct[r]==0)first[r]=i;else if(ct[r]==1)q[i]=first[r],q[first[r]]=i;ct[r]++;}
        bool ok=true; for(int i=0;i<m;i++)if((l.keep>>i&1)&&root(i)==i&&ct[i]!=2)ok=false;
        if(ok){auto it=ix.find(encode(q));assert(it!=ix.end());tv.emplace_back(l.keep,it->second);}
     }
     raw+=tv.size();sort(tv.begin(),tv.end());
     for(size_t i=0;i<tv.size();){size_t j=i+1;while(j<tv.size()&&tv[j]==tv[i])j++;trans[a].push_back({tv[i].first,tv[i].second,uint8_t(min<size_t>(2,j-i))});i=j;}
     compressed+=trans[a].size();
   }
   cerr<<"ordinary transitions raw="<<raw<<" capped="<<compressed<<"\n";
   local.clear();local.shrink_to_fit();
 }
 static void append(string &s,u16 z){s.push_back(char(z&255));s.push_back(char(z>>8));}
 static u16 decode(const string&s,size_t k){return (unsigned char)s[k]|(u16((unsigned char)s[k+1])<<8);}
 u32 intern(string&& s){auto [it,fresh]=index.emplace(move(s),vertices.size()); if(fresh)vertices.push_back(&it->first);return it->second;}
 bool determinize(u32 limit=10000000){
    assert(S<32768); // two count labels per ordinary state, in uint16_t
    string initial;append(initial,2);intern(move(initial));
    int masks=1<<m;
    vector<uint8_t> scratch(size_t(masks)*S);vector<vector<u16>> touched(masks);vector<u16> mtouch;vector<uint8_t> cost(masks);
    for(int k=0;k<masks;k++)cost[k]=m-__builtin_popcount(unsigned(k));
    off.push_back(0);u64 rejected=0;
    for(u32 id=0;id<vertices.size();id++){
       const string& v=*vertices[id];
       for(size_t k=0;k<v.size();k+=2){int z=decode(v,k),a=z>>1,count=(z&1)+1;
         for(auto tr:trans[a]){
           size_t h=size_t(tr.mask)*S+tr.dest;auto &x=scratch[h];
           if(!x){if(touched[tr.mask].empty())mtouch.push_back(tr.mask);touched[tr.mask].push_back(tr.dest);}
           x=min(2,int(x)+count*tr.count);
         }
       }
       vector<pair<u32,uint8_t>> es;es.reserve(mtouch.size());
       for(auto mask:mtouch){auto& a=touched[mask];sort(a.begin(),a.end());string w;w.reserve(a.size()*2);bool one=false;size_t base=size_t(mask)*S;
         for(auto i:a){int c=scratch[base+i];assert(c==1||c==2);one|=(c==1);append(w,u16(2*i+c-1));scratch[base+i]=0;}
         a.clear();if(one)es.emplace_back(intern(move(w)),cost[mask]);else rejected++;
       }
       mtouch.clear();sort(es.begin(),es.end());
       for(size_t i=0;i<es.size();){size_t j=i+1;while(j<es.size()&&es[j].first==es[i].first)j++;edges.push_back({es[i].first,es[i].second});i=j;}
       off.push_back(edges.size());
       if(id%10000==0)cerr<<"BFS expanded="<<id+1<<" seen="<<vertices.size()<<" edges="<<edges.size()<<" no-singleton rejected="<<rejected<<"\n";
       if(vertices.size()>limit){cerr<<"vertex limit reached\n";return false;}
    }
    cerr<<"BFS complete vertices="<<vertices.size()<<" edges="<<edges.size()<<" no-singleton rejected="<<rejected<<"\n";
    return true;
 }
 void trim(){
    size_t N=vertices.size();accept.resize(N);good.resize(N);
    vector<u32> q;for(u32 i=0;i<N;i++){const auto&s=*vertices[i];if(decode(s,0)==0)accept[i]=good[i]=1,q.push_back(i);}
    size_t A=q.size();
    index.clear();index.rehash(0);vertices.clear();vertices.shrink_to_fit();
    vector<u64> roff(N+1);for(auto e:edges)roff[e.dest+1]++;
    partial_sum(roff.begin(),roff.end(),roff.begin());vector<Edge> rev(edges.size());vector<u64> pos=roff;
    for(u32 i=0;i<N;i++)for(u64 j=off[i];j<off[i+1];j++)rev[pos[edges[j].dest]++]={i,edges[j].cost};
    vector<Edge>().swap(edges);vector<u64>().swap(off);vector<u64>().swap(pos);
    for(size_t j=0;j<q.size();j++)for(u64 k=roff[q[j]];k<roff[q[j]+1];k++){auto i=rev[k].dest;if(!good[i])good[i]=1,q.push_back(i);}
    assert(good[0]);cerr<<"trim="<<q.size()<<" accept="<<A<<"\n";
    vector<u32> map(N,UINT32_MAX);u32 n=0;for(u32 i=0;i<N;i++)if(good[i])map[i]=n++;
    vector<uint8_t> ac(n);vector<u64> of{0};size_t write=0;
    for(u32 i=0;i<N;i++)if(good[i]){ac[map[i]]=accept[i];for(u64 j=roff[i];j<roff[i+1];j++){auto e=rev[j];if(good[e.dest])rev[write++]={map[e.dest],e.cost};}of.push_back(write);}
    rev.resize(write);edges.swap(rev);off.swap(of);accept.swap(ac);good.clear();good.shrink_to_fit();
    cerr<<"trim edges="<<edges.size()<<"\n";
 }
 // Incoming CSR makes independent min-plus coordinates parallel.
 vector<int> step(const vector<int>&d) const {
    vector<int> t(d.size(),INF);
    #pragma omp parallel for schedule(static) if(d.size()>100000)
    for(int i=0;i<int(d.size());i++){
       int best=INF;for(u64 j=off[i];j<off[i+1];j++){auto e=edges[j];best=min(best,d[e.dest]+int(e.cost));}t[i]=best;
    }return t;
 }
 int val(const vector<int>&d) const {int a=INF;for(u32 i=0;i<d.size();i++)if(accept[i])a=min(a,d[i]);return a;}
 void minplus(int maxn,int maxp=64){
    vector<int> d(accept.size(),INF);d[0]=0;vector<vector<int>> hist;hist.push_back(d);vector<int> vals{val(d)};
    for(int n=1;n<=maxn;n++){
       d=step(d);int v=val(d);vals.push_back(v);hist.push_back(d);
       cout<<"n="<<n<<" M="<<(v==INF?-1:v)<<"\n"<<flush;
       // Need at least 3 full observed periods, then prove two inequalities.
       for(int p=1;p<=min(maxp,(n-2)/3);p++){
          int c=vals[n]-vals[n-p];if(c<0)continue;bool pat=true;
          for(int i=n-p+1;i<=n;i++)if(vals[i]-vals[i-p]!=c||vals[i-p]-vals[i-2*p]!=c){pat=false;break;}
          if(!pat)continue;
          int k0=n-p;const auto &a=hist[k0],&ap=hist[n];bool lower=true;
          for(u32 i=0;i<a.size();i++)if(a[i]==INF?ap[i]!=INF:ap[i]<a[i]+c){lower=false;break;}
          if(!lower)continue;
          vector<int> u(a.size(),INF);for(u32 i=0;i<a.size();i++)if(a[i]<INF&&ap[i]==a[i]+c)u[i]=a[i];
          for(;;){auto up=u;for(int z=0;z<p;z++)up=step(up);size_t bad=0;
             for(u32 i=0;i<u.size();i++)if(u[i]<INF&&up[i]>u[i]+c)u[i]=INF,bad++;
             if(!bad)break;
          }
          auto ur=u;bool upper=true;
          for(int r=0;r<p;r++){if(val(ur)!=vals[k0+r]){upper=false;break;}ur=step(ur);}
          if(!upper)continue;
          cerr<<"EXACT CERTIFICATE period="<<p<<" increment="<<c<<" start="<<k0<<" support="<<count_if(u.begin(),u.end(),[](int x){return x<INF;})<<" bases=";for(int r=0;r<p;r++)cerr<<vals[k0+r]<<",";cerr<<"\n";
          return;
       }
    }
    cerr<<"No period certificate through n="<<maxn<<"\n";
 }
};
int main(int argc,char**argv){int m=argc>1?atoi(argv[1]):9;int n=argc>2?atoi(argv[2]):100;u32 limit=argc>3?strtoul(argv[3],nullptr,10):10000000;assert(m>=2&&m<=12);Graph g(m);g.states();g.local_patterns();g.transitions();if(!g.determinize(limit))return 2;g.trim();g.minplus(n);return 0;}
