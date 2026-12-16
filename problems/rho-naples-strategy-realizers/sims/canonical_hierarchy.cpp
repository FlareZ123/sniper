// Exact fixed-word canonical extremum by conditional hierarchical shared-block caps.
// A3, issue #4421. No probabilistic pruning, exact serialized cache keys.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint32_t;using W=uint64_t;using State=vector<pair<Mask,W>>;
int n;Mask ALL;vector<uint32_t> cap,blockCap;vector<W> acc;vector<Mask> touched;
vector<int> pref,bestword;W best=0;uint64_t nodes=0,pruned=0,cached=0,leaves=0,cacheBytes=0,evictions=0;
unordered_map<string,W> seen;const uint64_t MAXCACHE=400ULL*1024*1024;
chrono::steady_clock::time_point start;array<uint64_t,33> depthNodes{};
int low(Mask x){return __builtin_ctz(x);}int high(Mask x){return 31-__builtin_clz(x);}
Mask bit(int a){return Mask(1)<<a;}Mask reverse_bits(Mask x,int u){Mask y=0;while(x){int a=low(x);x&=x-1;y|=bit(u-1-a);}return y;}
void prepare(){ALL=bit(n)-1;cap.resize(size_t(ALL)+1);acc.resize(size_t(ALL)+1);cap[0]=1;
 for(Mask H=1;H<=ALL;++H){Mask t=H;int l=-1;uint32_t vl=0,c=0;while(t){int r=low(t);t&=t-1;uint32_t vr=cap[H^bit(r)];c=max(c,vr);if(l>=0&&r>l+1)c=max(c,vl+vr);l=r;vl=vr;}cap[H]=c;}}
array<Mask,2> children(Mask H,int a){Mask b=bit(a);if(H&b)return {H^b,UINT32_MAX};Mask l=H&(b-1),r=H&~(b-1);if(l&&r)return {H^bit(high(l)),H^bit(low(r))};return {H^(l?bit(high(l)):bit(low(r))),UINT32_MAX};}
uint32_t pattern(Mask H){uint32_t g=0;int last=-1,k=-1;while(H){int a=low(H);H&=H-1;if(last>=0&&a>last+1)g|=bit(k);last=a;++k;}return g;}
Mask representative(int h,Mask g){Mask H=1;int p=0;for(int j=0;j<h-1;j++){p+=1+((g>>j)&1);H|=bit(p);}return H;}
void range_add(array<int64_t,33>&D,int a,int b,W v){if(a<=b){D[a]+=v;D[b+1]-=v;}}
void varint(string&s,W x){while(x>=128){s.push_back(char((x&127)|128));x>>=7;}s.push_back(char(x));}
// Exact normalization under permanent-gap compression, reflection, weight gcd.
pair<string,W> key(const State&s,Mask U){int u=__builtin_popcount(U);array<Mask,32> map{};Mask gap=0,T=U;int k=0,last=-1;while(T){int a=low(T);T&=T-1;map[a]=bit(k);if(last>=0&&a>last+1)gap|=bit(k-1);last=a;k++;}
 W g=0;for(auto [H,w]:s)g=gcd(g,w);State t,r;t.reserve(s.size());r.reserve(s.size());for(auto [H,w]:s){Mask m=0;while(H){int a=low(H);H&=H-1;m|=map[a];}t.push_back({m,w/g});r.push_back({reverse_bits(m,u),w/g});}sort(r.begin(),r.end());Mask rg=reverse_bits(gap,u-1);if(rg<gap||(rg==gap&&r<t)){gap=rg;t.swap(r);}string out;varint(out,u);varint(out,gap);for(auto [m,w]:t){varint(out,m);varint(out,w);}return {move(out),g};}
Mask union_mask(const State&S){Mask U=0;for(auto [H,w]:S)U|=H;return U;}
State advance_state(const State&S,int a){touched.clear();for(auto[H,w]:S)for(Mask G:children(H,a))if(G!=UINT32_MAX){if(!acc[G])touched.push_back(G);acc[G]+=w;}sort(touched.begin(),touched.end());State T;T.reserve(touched.size());for(Mask G:touched){T.emplace_back(G,acc[G]);acc[G]=0;}return T;}
// B_a(H) stored per binary gap pattern and hole/gap action rank.
int BLOCK=3,SMALL=10;
uint64_t blockNodes=0,patterns=0,localHits=0,localBytes=0;
vector<vector<vector<uint32_t>>> choices;
unordered_map<string,W> localCache;
void choice_ranges(const State&S,array<int64_t,33>&D){int h=__builtin_popcount(S.front().first);for(auto[H,w]:S){Mask T=H;int l=-1,k=-1;auto &C=choices[h][pattern(H)];assert(!C.empty());while(T){int r=low(T);T&=T-1;if(l<0){++k;range_add(D,0,r,w*C[k]);}else{if(l+1<r){++k;range_add(D,l+1,r-1,w*C[k]);}++k;range_add(D,r,r,w*C[k]);}l=r;}range_add(D,l+1,n-1,w*C[k]);assert(k+1==(int)C.size());}}
vector<pair<W,int>> actions(const State&S,Mask U,bool root=false){array<int64_t,33>D{};choice_ranges(S,D);vector<pair<W,int>> A;int64_t v=0;int mn=low(U),mx=high(U);for(int a=0;a<n;a++){v+=D[a];assert(v>=0);if(a<mn||a>mx)continue;if(root&&a>(n-1)/2)continue;if(!(U&bit(a))&&a<mx&&!(U&bit(a+1)))continue;A.emplace_back(W(v),a);}sort(A.rbegin(),A.rend());return A;}
W sum_caps(const State&S){W v=0;for(auto[H,w]:S)v+=w*blockCap[H];return v;}
// F_0(S)=sum w B(H). F_r(S)=max_a min(sum w B_a(H), F_{r-1}(T_a S)).
// Since B_a(H)<=sum_child B, F_1 is exactly max_a sum w B_a(H).
// For r=h it is the exact fixed-word maximum. For shorter r it is a valid bound.
W local_bound(const State&S,int r){++blockNodes;if(!r)return sum_caps(S);Mask U=union_mask(S);assert(U);auto A=actions(S,U);if(r==1)return A.front().first;
 bool memo=S.size()<=16;string K;W g=1;if(memo){auto z=key(S,U);K=move(z.first);g=z.second;K.insert(K.begin(),char(r));auto it=localCache.find(K);if(it!=localCache.end()){++localHits;return it->second*g;}}
 W ans=0;for(auto[b,a]:A){if(b<=ans)break;W v=min(b,local_bound(advance_state(S,a),r-1));ans=max(ans,v);if(ans==A.front().first)break;}
 if(memo&&localBytes+K.size()+80<100ULL*1024*1024){localBytes+=K.size()+80;localCache.emplace(move(K),ans/g);assert(ans%g==0);}return ans;}
void prepare_block(){blockCap.resize(size_t(ALL)+1);blockCap[0]=1;choices.resize(n+1);for(int h=1;h<=n;h++)choices[h].resize(size_t(1)<<(h-1));
 for(Mask H=1;H<=ALL;H++){int h=__builtin_popcount(H);Mask g=pattern(H);auto &v=choices[h][g];if(v.empty()){++patterns;Mask rep=representative(h,g);assert(rep<=H);int m=high(rep)+1;v.resize(m);int r=h<=SMALL?h:min(BLOCK,h);for(int a=0;a<m;a++){State T;for(auto G:children(rep,a))if(G!=UINT32_MAX)T.push_back({G,1});sort(T.begin(),T.end());W ans=local_bound(T,r-1);assert(ans>0&&ans<=cap[rep]);v[a]=ans;}}blockCap[H]=*max_element(v.begin(),v.end());assert(blockCap[H]>0&&blockCap[H]<=cap[H]);}
 cerr<<"hierarchy prep n="<<n<<" block="<<BLOCK<<" small="<<SMALL<<" patterns="<<patterns<<" localnodes="<<blockNodes<<" localhits="<<localHits<<" root="<<blockCap[ALL]<<" adaptive="<<cap[ALL]<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";localCache.clear();localCache.rehash(0);
}
W binom(int n,int k){if(k<0||k>n)return 0;W r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
void seed(){best=binom(n-1,(n-1)/2);bestword.assign(n,(n-1)/2);for(int t=4;2*t-1<=n;t++)for(int k=2;k<=t-2;k++)for(int d=0;d<k;d++){if(n-d<=k+1)continue;W val=0;for(int r=0;r<=k;r++)val+=binom(n-k-1,t-1-k+r)*(r<=d?binom(k,r):binom(k-1,d));if(val>best){best=val;bestword.clear();for(int i=0;i<n-t+2;i++)bestword.push_back(t-1);for(int a=t-1;a>=k+2;a--)bestword.push_back(a-1);for(int i=0;i<k;i++)bestword.push_back(n-d-1);assert((int)bestword.size()==n);}}}
W word_count(const vector<int>&w){State S{{ALL,1}};for(int a:w)S=advance_state(S,a);assert(S.size()==1&&S[0].first==0);return S[0].second;}
void record(W val,int d,int p){if(val<=best)return;best=val;bestword=pref;bestword[d]=p;for(int j=d+1;j<n;j++)bestword[j]=n-1;cerr<<"NEW n="<<n<<" best="<<best<<" nodes="<<nodes<<" word=";for(int x:bestword)cerr<<x+1<<",";cerr<<"\n";}
// Return a valid upper bound on this node, sharpened by every explored child.
// Only cache fully processed nodes; evicting entries never affects soundness.
W dfs(const State&S,int d,W upper){uint64_t begin=++nodes;++depthNodes[d];if(upper<=best){++pruned;return upper;}if((nodes&((1<<20)-1))==0)cerr<<"progress n="<<n<<" nodes="<<nodes<<" best="<<best<<" cache="<<seen.size()<<" hits="<<cached<<" evictions="<<evictions<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 int h=n-d;Mask U=union_mask(S);if(h==1){W total=0;for(auto[H,w]:S)total+=w;record(total,d,n-1);return total;}
 if(h==2){++leaves;W total=0,ans=0;array<int64_t,33>D{};for(auto[H,w]:S){total+=w;int l=low(H),r=high(H);range_add(D,l+1,r-1,w);}int64_t v=0;for(int a=0;a<n;a++){v+=D[a];ans=max(ans,total+v);record(total+v,d,a);}return ans;}
 bool memo=S.size()<=64;string K;W g=1;if(memo){auto z=key(S,U);K=move(z.first);g=z.second;auto it=seen.find(K);if(it!=seen.end()){upper=min(upper,it->second*g);if(upper<=best){++cached;return upper;}}}
 W ans=0;for(auto [bound,a]:actions(S,U,d==0)){bound=min(bound,upper);if(bound<=best){++pruned;ans=max(ans,bound);continue;}pref[d]=a;ans=max(ans,dfs(advance_state(S,a),d+1,bound));}
 if(memo&&nodes-begin>=3){W bound=ans/g;auto it=seen.find(K);if(it!=seen.end())it->second=min(it->second,bound);else{if(cacheBytes+K.size()+80>=MAXCACHE){seen.clear();cacheBytes=0;++evictions;}cacheBytes+=K.size()+80;seen.emplace(move(K),bound);}}
 assert(ans<=best);return ans;
}
int main(int argc,char**argv){assert(argc>=2);n=atoi(argv[1]);assert(n>=3&&n<=26);start=chrono::steady_clock::now();prepare();if(argc>=3)BLOCK=atoi(argv[2]);if(argc>=4)SMALL=atoi(argv[3]);assert(BLOCK>=1&&SMALL>=1);prepare_block();pref.assign(n,0);seed();if(argc==5){string s=argv[4];vector<int>w;size_t p=0;while(p<s.size()){size_t q=s.find(',',p);w.push_back(stoi(s.substr(p,q==string::npos?q:q-p))-1);if(q==string::npos)break;p=q+1;}assert(int(w.size())==n);for(int a:w)assert(a>=0&&a<n);W c=word_count(w);if(c>best){best=c;bestword=w;}}assert(word_count(bestword)==best);cerr<<"seed n="<<n<<" best="<<best<<" word=";for(int x:bestword)cerr<<x+1<<",";cerr<<"\n";W upper=dfs(State{{ALL,1}},0,blockCap[ALL]);assert(upper==best&&word_count(bestword)==best);for(int i=0;i<n;i++)cerr<<"d="<<i<<" nodes="<<depthNodes[i]<<"\n";cout<<"n="<<n<<" max="<<best<<" upper="<<upper<<" nodes="<<nodes<<" pruned="<<pruned<<" cache="<<seen.size()<<" hits="<<cached<<" evictions="<<evictions<<" leaves="<<leaves<<" word=";for(int x:bestword)cout<<x+1<<",";cout<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";return 0;}
