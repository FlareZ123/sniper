#include <bits/stdc++.h>
using namespace std; using L=uint64_t;
struct U{array<L,4>a{};explicit operator bool()const{return a[0]|a[1]|a[2]|a[3];}friend U operator&(const U&x,const U&y){U z;for(int i=0;i<4;i++)z.a[i]=x.a[i]&y.a[i];return z;}friend U operator|(const U&x,const U&y){U z;for(int i=0;i<4;i++)z.a[i]=x.a[i]|y.a[i];return z;}friend U operator^(const U&x,const U&y){U z;for(int i=0;i<4;i++)z.a[i]=x.a[i]^y.a[i];return z;}friend U operator~(const U&x){U z;for(int i=0;i<4;i++)z.a[i]=~x.a[i];return z;}U&operator|=(const U&x){for(int i=0;i<4;i++)a[i]|=x.a[i];return *this;}U&operator^=(const U&x){for(int i=0;i<4;i++)a[i]^=x.a[i];return *this;}U&operator&=(const U&x){for(int i=0;i<4;i++)a[i]&=x.a[i];return *this;}bool operator==(const U&x)const{return a==x.a;}};
U bit(int i){U x;x.a[i/64]=1ULL<<(i%64);return x;}int pc(const U&x){int z=0;for(L v:x.a)z+=__builtin_popcountll(v);return z;}int low(const U&x){for(int i=0;i<4;i++)if(x.a[i])return 64*i+__builtin_ctzll(x.a[i]);return -1;}int high(const U&x){for(int i=3;i>=0;i--)if(x.a[i])return 64*i+63-__builtin_clzll(x.a[i]);return -1;}struct UH{size_t operator()(const U&x)const{L y=0;for(L v:x.a)y=(y^(v+0x9e3779b97f4a7c15ULL)) * 0xc2b2ae3d27d4eb4fULL;return y^(y>>32);}};
using I=uint32_t;
struct Node {I lo,hi;uint16_t v;bool operator==(const Node&b)const{return v==b.v&&lo==b.lo&&hi==b.hi;}};
struct NH {size_t operator()(Node x)const{L y=(L)x.lo*0x9e3779b97f4a7c15ULL+(L)x.hi*0xc2b2ae3d27d4eb4fULL+(L)x.v*0x165667b19e3779f9ULL;return y^(y>>29);}};
struct ZDD{
 vector<Node> nodes{{0,0,65535},{0,0,65535}};unordered_map<Node,I,NH> uniq;unordered_map<L,I> cache;int op=0;
 I make(int v,I lo,I hi){if(!hi)return lo;Node key{lo,hi,(uint16_t)v};auto [it,neww]=uniq.emplace(key,nodes.size());if(neww)nodes.push_back(key);return it->second;}
 I apply(I a,I b){ // op 0 union, 1 intersection, 2 difference
  if(op==0){if(!a)return b;if(!b||a==b)return a;if(a>b)swap(a,b);}else if(op==1){if(!a||!b)return 0;if(a==b)return a;if(a>b)swap(a,b);}else{if(!a||a==b)return 0;if(!b)return a;}
  L key=((L)a<<32)|b;auto it=cache.find(key);if(it!=cache.end())return it->second;
  int v=min(nodes[a].v,nodes[b].v);if(v==65535){cerr<<"bad terminals";exit(2);}Node A=nodes[a],B=nodes[b];I al=A.v==v?A.lo:a,ah=A.v==v?A.hi:0,bl=B.v==v?B.lo:b,bh=B.v==v?B.hi:0;
  I lo=apply(al,bl),hi=apply(ah,bh);I res=make(v,lo,hi);cache.emplace(key,res);return res;
 }
 void setop(int x){op=x;cache.clear();}
 I simplex(U a){I x=1;while(a){int v=high(a);a^=bit(v);x=make(v,x,x);}return x;}
 unordered_map<I,pair<I,I>> sc;pair<I,I> split(I a,int v){Node A=nodes[a];if(A.v>v)return {a,0};if(A.v==v)return {A.lo,A.hi};auto it=sc.find(a);if(it!=sc.end())return it->second;auto x=split(A.lo,v),y=split(A.hi,v);pair<I,I> z={make(A.v,x.first,y.first),make(A.v,x.second,y.second)};sc.emplace(a,z);return z;}
 unordered_map<I,I> ac;I add(I a,int v){if(!a)return 0;Node A=nodes[a];if(A.v>v)return make(v,0,a);if(A.v==v){cerr<<"add already there";exit(2);}auto it=ac.find(a);if(it!=ac.end())return it->second;I lo=add(A.lo,v),hi=add(A.hi,v);I z=make(A.v,lo,hi);ac.emplace(a,z);return z;}
 bool contains(I a,U mask){while(a>1){Node A=nodes[a];if(mask&&low(mask)<A.v)return false;if(bool(mask&bit(A.v))){mask^=bit(A.v);a=A.hi;}else a=A.lo;}return a==1&&!bool(mask);}
 unordered_map<I,L> cnt;L count(I a){if(a<=1)return a;auto it=cnt.find(a);if(it!=cnt.end())return it->second;L lo=count(nodes[a].lo),hi=count(nodes[a].hi);L z=lo+hi;if(z<lo)z=~0ULL;cnt[a]=z;return z;}
 void enumerate(I a,U mask,vector<U>&out){if(a==0)return;if(a==1){out.push_back(mask);return;}Node A=nodes[a];enumerate(A.lo,mask,out);enumerate(A.hi,mask|bit(A.v),out);}
 size_t reachable(vector<I> roots){unordered_set<I> seen;function<void(I)> rec=[&](I a){if(a<=1||!seen.insert(a).second)return;rec(nodes[a].lo);rec(nodes[a].hi);};for(I a:roots)rec(a);return seen.size();}
 // Compact, retaining root diagrams and clear all transient caches.
 void gc(vector<I>&roots){vector<I> mp(nodes.size());mp[1]=1;vector<Node> old;old.swap(nodes);nodes={{0,0,65535},{0,0,65535}};uniq.clear();cache.clear();sc.clear();ac.clear();cnt.clear();function<I(I)> rec=[&](I a){if(a<=1)return a;if(mp[a])return mp[a];Node A=old[a];I lo=rec(A.lo),hi=rec(A.hi);return mp[a]=make(A.v,lo,hi);};for(I &a:roots)a=rec(a);}
};

struct Lab {uint16_t all=0;vector<uint16_t> vertex;vector<uint16_t> ax;vector<U> masks;};
I facet_family(ZDD&z,U F,const Lab&lab,int cap){
 vector<int> v;while(F){int i=low(F);v.push_back(i);F^=bit(i);}int n=v.size();
 vector<uint16_t> once(n+1),twice(n+1);for(int i=n-1;i>=0;i--){uint16_t m=lab.vertex[v[i]];twice[i]=twice[i+1]|(once[i+1]&m);once[i]=once[i+1]|m;}
 unordered_map<L,I> memo;
 function<I(int,uint16_t,uint16_t,int)> rec=[&](int i,uint16_t two,uint16_t one,int k)->I{
 if((two&~twice[i])||(one&~once[i]))return 0;
 for(uint16_t a:lab.ax)if(2*__builtin_popcount(two&a)+__builtin_popcount(one&a)>k)return 0;
 if(i==n||!k)return (!two&&!one)?1:0;
 L key=((L)i<<36)|((L)k<<32)|((L)two<<16)|one;auto it=memo.find(key);if(it!=memo.end())return it->second;
 uint16_t m=lab.vertex[v[i]];I lo=rec(i+1,two,one,k),hi=rec(i+1,two&~m,(one&~m)|(two&m),k-1);I q=z.make(v[i],lo,hi);memo.emplace(key,q);return q;
 };return rec(0,lab.all,0,cap);
}
vector<U> maximal_facets(vector<U>&comp,U full,const vector<U>&labs){vector<U>fs;function<void(U,U,U)> bk=[&](U s,U p,U x){U poss=s|p;for(U l:labs)if(pc(poss&l)<2)return;if(!p&&!x){fs.push_back(s);return;}U all=p|x;int best=-1,bp=-1;while(all){int i=low(all);all^=bit(i);int q=pc(p&comp[i]);if(q>bp)bp=q,best=i;}U q=p&~comp[best];while(q){int v=low(q);q^=bit(v);bk(s|bit(v),p&comp[v],x&comp[v]);p^=bit(v);x|=bit(v);}};bk({},full,{});return fs;}
int main(int argc,char**argv){int cap=atoi(argv[1]);vector<int> qs;for(int i=2;i<argc;i++)qs.push_back(atoi(argv[i]));int n=1;for(int q:qs)n*=q;if(n>256)return 1;vector<vector<int>> w(n,vector<int>(qs.size()));Lab lab;lab.vertex.resize(n);lab.ax.resize(qs.size());vector<vector<int>> idx(qs.size());for(int j=0;j<(int)qs.size();j++){idx[j].resize(qs[j]);for(int v=1;v<qs[j];v++){if(lab.masks.size()>=16)return 1;idx[j][v]=lab.masks.size();lab.ax[j]|=1u<<lab.masks.size();lab.all|=1u<<lab.masks.size();lab.masks.push_back({});}}U full;for(int i=0;i<n;i++){int j=i;full|=bit(i);for(int k=qs.size()-1;k>=0;k--){w[i][k]=j%qs[k];j/=qs[k];if(w[i][k]){lab.masks[idx[k][w[i][k]]]|=bit(i);lab.vertex[i]|=1u<<idx[k][w[i][k]];}}}vector<U>comp(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++){bool yes=false;for(int k=0;k<(int)qs.size();k++)yes|=w[i][k]==w[j][k];if(yes&&i!=j)comp[i]|=bit(j);}
vector<U> f=maximal_facets(comp,full,lab.masks);cerr<<"facets "<<f.size()<<endl;
ZDD z;vector<I> roots;for(U F:f){I q=facet_family(z,F,lab,cap);if(q)roots.push_back(q);}cerr<<"constructed "<<roots.size()<<" roots, "<<z.nodes.size()<<" nodes"<<endl;int round=0;while(roots.size()>1){z.setop(0);vector<I> newr;for(int i=0;i<(int)roots.size();i+=2)newr.push_back(i+1==(int)roots.size()?roots[i]:z.apply(roots[i],roots[i+1]));roots.swap(newr);z.gc(roots);cerr<<"union "<<++round<<" roots "<<roots.size()<<" nodes "<<z.nodes.size()<<endl;}if(roots.empty()){cout<<"empty relative complex"<<endl;return 0;}I a=roots[0];cout<<"faces "<<z.count(a)<<endl;
vector<I> matched(n);vector<int> order(n);iota(order.begin(),order.end(),0);for(int i:order){z.sc.clear();auto [b,c]=z.split(a,i);z.setop(1);matched[i]=z.apply(b,c);z.setop(2);I lo=z.apply(b,c),hi=z.apply(c,b);z.ac.clear();I hh=z.add(hi,i);z.setop(0);a=z.apply(lo,hh);roots={a};roots.insert(roots.end(),matched.begin(),matched.end());z.gc(roots);a=roots[0];copy(roots.begin()+1,roots.end(),matched.begin());z.cnt.clear();cerr<<"match "<<i<<" remaining "<<z.count(a)<<" nodes "<<z.nodes.size()<<endl;}

// Acyclic matching leaves only these cells. Compute the minimum face size
// directly from the final ZDD, without expanding millions of top cells.
unordered_map<I,int> mm;function<int(I)> minsize=[&](I x){if(!x)return 1000000;if(x==1)return 0;auto it=mm.find(x);if(it!=mm.end())return it->second;int a=minsize(z.nodes[x].lo),b=minsize(z.nodes[x].hi);return mm[x]=min(a,b+1);};
int m=minsize(a);cout<<"critical "<<z.count(a)<<" minsize "<<m<<endl;return m<cap?5:0;
}
