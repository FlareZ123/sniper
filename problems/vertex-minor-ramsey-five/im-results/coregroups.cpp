#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using K=uint64_t;struct G{array<U,16>a{};U alive=0;};
void lc(G&g,int v){U b=g.a[v]&g.alive;for(U t=b;t;t&=t-1){int i=__builtin_ctz(t);g.a[i]^=b^(1u<<i);}}
void edge(G&g,int i,int j){g.a[i]^=1u<<j;g.a[j]^=1u<<i;}
G read6(string s){int n=s[0]-63;G g;g.alive=(1u<<n)-1;int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if(((s[1+k/6]-63)>>(5-k%6))&1)edge(g,i,j);return g;}
using P=vector<U>;int n;
P refine(const G&g,P p){for(;;){P q;for(U cell:p){map<vector<int>,U>m;for(U t=cell;t;t&=t-1){int v=__builtin_ctz(t);vector<int>key;for(U c:p)key.push_back(__builtin_popcount(g.a[v]&c));m[key]|=1u<<v;}for(auto &kv:m)q.push_back(kv.second);}if(q.size()==p.size())return q;p=move(q);}}
struct Canon{K key=~K(0);array<int,10> p{};};
Canon canon_rec(const G&g,P p){p=refine(g,move(p));int pos=-1;for(int i=0;i<(int)p.size();i++)if(__builtin_popcount(p[i])>1){pos=i;break;}if(pos<0){Canon c;c.key=0;for(int i=0;i<n;i++)c.p[i]=__builtin_ctz(p[i]);int idx=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,idx++)if(g.a[c.p[i]]&p[j])c.key|=K(1)<<idx;return c;}Canon best;U cell=p[pos],done=0;for(U t=cell;t;t&=t-1){int v=__builtin_ctz(t);bool twin=false;for(U u=done;u;u&=u-1){int w=__builtin_ctz(u);if(((g.a[v]^g.a[w])&~((1u<<v)|(1u<<w)))==0){twin=true;break;}}if(twin)continue;done|=1u<<v;P q=p;q[pos]=1u<<v;q.insert(q.begin()+pos+1,cell^(1u<<v));auto c=canon_rec(g,move(q));if(c.key<best.key)best=c;}return best;}
Canon canon(const G&g){return canon_rec(g,{g.alive});}
G decode(K code){G g;g.alive=(1u<<n)-1;int idx=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,idx++)if(code&(K(1)<<idx))edge(g,i,j);return g;}
using Lin=array<U,10>;struct Hash{size_t operator()(const Lin&a)const{size_t h=0;for(U v:a)h=h*1000003+v;return h;}};
Lin id(){Lin t{};for(int i=0;i<n;i++)t[i]=1u<<i;return t;}
U app(const Lin&t,U x){U r=0;for(U w=x;w;w&=w-1)r^=t[__builtin_ctz(w)];return r;}
Lin compose(const Lin&a,const Lin&b){Lin c{};for(int i=0;i<n;i++)c[i]=app(a,b[i]);return c;}
Lin inv(const Lin&a){Lin r{};for(U x=1;x<(1u<<n);x++){U y=app(a,x);if(__builtin_popcount(y)==1)r[__builtin_ctz(y)]=x;}assert(compose(a,r)==id());return r;}
Lin permute(const array<int,10>&p){Lin a{};for(int i=0;i<n;i++)a[p[i]]=1u<<i;return a;}
Lin lctrans(const G&g,int v){auto a=id();a[v]^=g.a[v];return a;}
struct State{K key;Lin T,I;};
int main(int argc,char**argv){string core=argc>1?argv[1]:"HAgrCnM";n=core[0]-63;G h=read6(core);auto first=canon(h);vector<State>states{{first.key,permute(first.p),inv(permute(first.p))}};unordered_map<K,int>seen{{first.key,0}};set<Lin>loops;
 for(size_t s=0;s<states.size();s++){auto st=states[s];G g=decode(st.key);for(int v=0;v<n;v++){G gg=g;lc(gg,v);auto c=canon(gg);auto T=compose(permute(c.p),compose(lctrans(g,v),st.T));auto it=seen.find(c.key);if(it==seen.end()){seen[c.key]=states.size();states.push_back({c.key,T,inv(T)});}else{auto loop=compose(states[it->second].I,T);if(loop!=id())loops.insert(loop);}}}
 // Include automorphisms of the original core (explicit permutation check).
 array<int,10>p{};iota(p.begin(),p.begin()+n,0);int aut=0;do{bool ok=true;for(int i=0;i<n&&ok;i++)for(int j=0;j<i;j++)if(((h.a[i]>>j)&1)!=((h.a[p[i]]>>p[j])&1)){ok=false;break;}if(ok){aut++;auto P=permute(p);if(P!=id())loops.insert(P);}}while(next_permutation(p.begin(),p.begin()+n));
 cout<<"states "<<states.size()<<" loops "<<loops.size()<<" aut "<<aut<<endl;
 vector<Lin>gen;vector<Lin>group{id()};unordered_set<Lin,Hash>closure{id()};for(auto l:loops){if(closure.count(l))continue;gen.push_back(l);for(size_t i=0;i<group.size();i++)for(auto a:gen){auto t=compose(a,group[i]);if(closure.insert(t).second)group.push_back(t);if(group.size()>1000000){cerr<<"large group\n";return 1;}}cout<<"generator "<<gen.size()<<" subgroup "<<group.size()<<endl;}
 cout<<"final group "<<group.size()<<" generators "<<gen.size()<<endl;ofstream out("group-"+core+".txt");for(auto g:gen){for(int i=0;i<n;i++)out<<g[i]<<' ';out<<'\n';}}
