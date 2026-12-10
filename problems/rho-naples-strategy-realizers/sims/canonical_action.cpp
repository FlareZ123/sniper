// Exact fixed-word canonical upper census with permanent-gap quotient and cache.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint32_t;using W=uint64_t;using State=vector<pair<Mask,W>>;
int n;Mask ALL;vector<uint32_t> cap,blockCap;vector<vector<vector<uint32_t>>> choices;vector<W> acc;vector<Mask> touched;
vector<int> pref,bestword;W best=0;uint64_t nodes=0,pruned=0,cached=0,leaves=0,cacheBytes=0;
unordered_map<string,W> seen;const uint64_t MAXCACHE=700ULL*1024*1024;
chrono::steady_clock::time_point start;array<uint64_t,33> depthNodes{};
int low(Mask x){return __builtin_ctz(x);}int high(Mask x){return 31-__builtin_clz(x);}
Mask bit(int a){return Mask(1)<<a;}Mask reverse_bits(Mask x,int u){Mask y=0;while(x){int a=low(x);x&=x-1;y|=bit(u-1-a);}return y;}
void prepare(){ALL=bit(n)-1;cap.resize(size_t(ALL)+1);acc.resize(size_t(ALL)+1);cap[0]=1;
 for(Mask H=1;H<=ALL;++H){Mask t=H;int l=-1;uint32_t vl=0,c=0;while(t){int r=low(t);t&=t-1;uint32_t vr=cap[H^bit(r)];c=max(c,vr);if(l>=0&&r>l+1)c=max(c,vl+vr);l=r;vl=vr;}cap[H]=c;}}
array<Mask,2> children(Mask H,int a){Mask b=bit(a);if(H&b)return {H^b,UINT32_MAX};Mask l=H&(b-1),r=H&~(b-1);if(l&&r)return {H^bit(high(l)),H^bit(low(r))};return {H^(l?bit(high(l)):bit(low(r))),UINT32_MAX};}
// Exact single-state cap through small h, then blocks of common preferences
// with adaptive resets only between blocks. Each leaf is a smaller-mask cap.
int BLOCK=2,SMALL=8;
uint64_t blockNodes=0,patterns=0;
uint32_t pattern(Mask H){uint32_t g=0;int last=-1,k=-1;while(H){int a=low(H);H&=H-1;if(last>=0&&a>last+1)g|=bit(k);last=a;++k;}return g;}
Mask representative(int h,Mask g){Mask H=1;int p=0;for(int j=0;j<h-1;j++){p+=1+((g>>j)&1);H|=bit(p);}return H;}
void local_search(const vector<Mask>&s,int r,int m,W upper,W &ans){++blockNodes;if(upper<=ans)return;if(!r){W val=0;for(Mask H:s)val+=blockCap[H];ans=max(ans,val);return;}
 Mask U=0;for(Mask H:s)U|=H;if(!U){ans=max(ans,W(s.size()));return;}
 // Last local move can evaluate the target caps directly.
 vector<pair<W,int>> opts;int mn=low(U),mx=high(U);
 for(int a=mn;a<=mx;a++){if(!(U&bit(a))&&a<mx&&!(U&bit(a+1)))continue;W b=0;for(Mask H:s){for(Mask G:children(H,a))if(G!=UINT32_MAX)b+=(r==1?blockCap[G]:cap[G]);}if(r==1){ans=max(ans,b);}else if(b>ans)opts.emplace_back(b,a);}
 if(r==1)return;sort(opts.rbegin(),opts.rend());
 for(auto [b,a]:opts){if(b<=ans)continue;vector<Mask> t;t.reserve(2*s.size());for(Mask H:s)for(Mask G:children(H,a))if(G!=UINT32_MAX)t.push_back(G);local_search(t,r-1,m,b,ans);}
}
void prepare_block(){blockCap.resize(size_t(ALL)+1);blockCap[0]=1;choices.resize(n+1);for(int h=1;h<=n;h++)choices[h].resize(size_t(1)<<(h-1));
 for(Mask H=1;H<=ALL;H++){int h=__builtin_popcount(H);Mask g=pattern(H);auto &v=choices[h][g];if(v.empty()){++patterns;Mask rep=representative(h,g);assert(rep<=H);int m=high(rep)+1;v.resize(m);int r=h<=SMALL?h:min(BLOCK,h);for(int a=0;a<m;a++){vector<Mask>T;W up=0,base=0;for(auto G:children(rep,a))if(G!=UINT32_MAX){T.push_back(G);up+=cap[G];base+=blockCap[G];}W ans=0;local_search(T,r-1,m,up,ans);assert(ans>0&&ans<=up);v[a]=min(ans,base);}}blockCap[H]=*max_element(v.begin(),v.end());assert(blockCap[H]>0&&blockCap[H]<=cap[H]);}
 cerr<<"block prep n="<<n<<" block="<<BLOCK<<" small="<<SMALL<<" patterns="<<patterns<<" localnodes="<<blockNodes<<" root="<<blockCap[ALL]<<" adaptive="<<cap[ALL]<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
W binom(int n,int k){if(k<0||k>n)return 0;W r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
void seed(){best=binom(n-1,(n-1)/2);bestword.assign(n,(n-1)/2);for(int t=4;2*t-1<=n;t++)for(int k=2;k<=t-2;k++)for(int d=0;d<k;d++){if(n-d<=k+1)continue;W val=0;for(int r=0;r<=k;r++)val+=binom(n-k-1,t-1-k+r)*(r<=d?binom(k,r):binom(k-1,d));if(val>best){best=val;bestword.clear();for(int i=0;i<n-t+2;i++)bestword.push_back(t-1);for(int a=t-1;a>=k+2;a--)bestword.push_back(a-1);for(int i=0;i<k;i++)bestword.push_back(n-d-1);assert((int)bestword.size()==n);}}}
void append(string &s,uint32_t x){s.append(reinterpret_cast<const char*>(&x),sizeof(x));}
void append64(string &s,W x){s.append(reinterpret_cast<const char*>(&x),sizeof(x));}
// Exact key: union-hole ranks, intervening nonempty gaps, normalized weights.
// A common multiplier of all weights scales the optimum. Reflection preserves canonical counts.
pair<string,W> key(const State&s,Mask U){int u=__builtin_popcount(U);array<Mask,32> map{};Mask gap=0,T=U;int k=0,last=-1;while(T){int a=low(T);T&=T-1;map[a]=bit(k);if(last>=0&&a>last+1)gap|=bit(k-1);last=a;k++;}
 W g=0;for(auto [H,w]:s)g=gcd(g,w);vector<pair<Mask,W>> t,r;t.reserve(s.size());r.reserve(s.size());
 for(auto [H,w]:s){Mask m=0;while(H){int a=low(H);H&=H-1;m|=map[a];}t.push_back({m,w/g});r.push_back({reverse_bits(m,u),w/g});}sort(r.begin(),r.end());Mask rg=reverse_bits(gap,u-1);if(rg<gap||(rg==gap&&r<t)){gap=rg;t.swap(r);}string out;out.reserve(8+12*t.size());append(out,u);append(out,gap);for(auto [m,w]:t){append(out,m);append64(out,w);}return {move(out),g};}
void record(W val,int d,int p){if(val<=best)return;best=val;bestword=pref;bestword[d]=p;bestword[d+1]=n-1;cerr<<"NEW n="<<n<<" best="<<best<<" nodes="<<nodes<<" word=";for(int x:bestword)cerr<<x+1<<",";cerr<<"\n";}
void range_add(array<int64_t,33>&D,int a,int b,W v){if(a<=b){D[a]+=v;D[b+1]-=v;}}
void dfs(const State&s,int d,W upper){++nodes;++depthNodes[d];if(upper<=best){++pruned;return;}if((nodes&((1<<20)-1))==0)cerr<<"progress n="<<n<<" nodes="<<nodes<<" best="<<best<<" cache="<<seen.size()<<" hits="<<cached<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 int h=n-d;Mask U=0;for(auto [H,w]:s)U|=H;
 if(h==2){++leaves;W total=0;array<int64_t,33>D{};for(auto[H,w]:s){total+=w;int l=low(H),r=high(H);range_add(D,l+1,r-1,w);}int64_t v=0;for(int a=0;a<n;a++){v+=D[a];record(total+v,d,a);}return;}
 // Cache only small exact distributions; a stored bound is on the normalized optimum.
 bool memo=s.size()<=48;string K;W g=1;if(memo){auto z=key(s,U);K=move(z.first);g=z.second;auto it=seen.find(K);if(it!=seen.end()&&it->second*g<=best){++cached;return;}}
 array<int64_t,33>D{};for(auto[H,w]:s){Mask T=H;int l=-1,k=-1;auto &C=choices[h][pattern(H)];while(T){int r=low(T);T&=T-1;if(l<0){++k;range_add(D,0,r,w*C[k]);}else{if(l+1<r){++k;range_add(D,l+1,r-1,w*C[k]);}++k;range_add(D,r,r,w*C[k]);}l=r;}range_add(D,l+1,n-1,w*C[k]);assert(k+1==(int)C.size());}
 vector<pair<W,int>> candidates;int64_t v=0;int mn=low(U),mx=high(U);for(int a=0;a<n;a++){v+=D[a];if(a<mn||a>mx)continue;if(d==0&&a>(n-1)/2)continue;if(!(U&bit(a))&&a<mx&&!(U&bit(a+1)))continue;if(W(v)>best)candidates.emplace_back(v,a);else ++pruned;}sort(candidates.rbegin(),candidates.rend());
 for(auto [bound,a]:candidates){if(bound<=best){++pruned;continue;}touched.clear();for(auto[H,w]:s){auto t=children(H,a);for(Mask G:t){if(G==UINT32_MAX)continue;if(!acc[G])touched.push_back(G);acc[G]+=w;}}sort(touched.begin(),touched.end());State out;out.reserve(touched.size());for(Mask G:touched){out.emplace_back(G,acc[G]);acc[G]=0;}pref[d]=a;dfs(out,d+1,bound);}
 if(memo){auto it=seen.find(K);W bound=best/g;if(it!=seen.end())it->second=min(it->second,bound);else if(cacheBytes+K.size()+80<MAXCACHE){cacheBytes+=K.size()+80;seen.emplace(move(K),bound);}}
}
int main(int argc,char**argv){assert(argc>=2);n=atoi(argv[1]);assert(n>=3&&n<=26);start=chrono::steady_clock::now();prepare();if(argc>=3)BLOCK=atoi(argv[2]);if(argc>=4)SMALL=atoi(argv[3]);assert(BLOCK>=1&&SMALL>=1);prepare_block();pref.assign(n,0);seed();cerr<<"seed n="<<n<<" best="<<best<<" cap="<<cap[ALL]<<" word=";for(int x:bestword)cerr<<x+1<<",";cerr<<"\n";dfs(State{{ALL,1}},0,blockCap[ALL]);for(int i=0;i<n;i++)cerr<<"d="<<i<<" nodes="<<depthNodes[i]<<"\n";cout<<"n="<<n<<" max="<<best<<" nodes="<<nodes<<" pruned="<<pruned<<" cache="<<seen.size()<<" hits="<<cached<<" leaves="<<leaves<<" word=";for(int x:bestword)cout<<x+1<<",";cout<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";return 0;}
