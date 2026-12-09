#include <algorithm>
#include <array>
#include <bitset>
#include <random>
#include <fstream>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;using L=uint64_t;
using Graph=array<U,12>;
using Code=__uint128_t;
struct CodeHash{size_t operator()(Code x)const{return uint64_t(x)^(uint64_t(x>>64)*0x9e3779b97f4a7c15ull);}};
string decimal(Code x){if(!x)return "0";string s;while(x){s.push_back(char('0'+x%10));x/=10;}reverse(s.begin(),s.end());return s;}
int pc(U x){return __builtin_popcount(x);} int low(U x){return __builtin_ctz(x);}
bool con(const Graph&a,U s){if(!s)return false;U w=s&-s,t=w;while(t){int i=low(t);t&=t-1;U u=a[i]&s&~w;w|=u;t|=u;}return w==s;}
Graph decode(Code g,int n){Graph a{};int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if(g>>k&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
Code encode(const Graph&a,const vector<int>&p){Code v=0;int k=0;for(int j=1;j<(int)p.size();j++)for(int i=0;i<j;i++,k++)if(a[p[j]]>>p[i]&1)v|=Code(1)<<k;return v;}
using Colors=array<int,12>;
int refine(const Graph&a,int n,Colors&c,int k){for(;;){array<pair<L,int>,12> sig{};for(int i=0;i<n;i++){L h=L(c[i])<<48;for(U b=a[i];b;b&=b-1)h+=1ull<<(4*c[low(b)]);sig[i]={h,i};}sort(sig.begin(),sig.begin()+n);int nc=0;for(int i=0;i<n;i++){if(i&&sig[i].first!=sig[i-1].first)nc++;c[sig[i].second]=nc;}nc++;if(nc==k)return nc;k=nc;}}
Code canon_rec(const Graph&a,int n,Colors c,int k){k=refine(a,n,c,k);if(k==n){vector<int> p(n);for(int i=0;i<n;i++)p[c[i]]=i;return encode(a,p);}array<int,12> ct{};for(int i=0;i<n;i++)ct[c[i]]++;int pick=-1;for(int i=0;i<k;i++)if(ct[i]>1&&(pick<0||ct[i]<ct[pick]))pick=i;Code ans=~Code(0);U seen=0;for(int i=0;i<n;i++)if(c[i]==pick){bool twin=false;for(U t=seen;t;t&=t-1){int j=low(t);if((a[i]&~(1u<<j))==(a[j]&~(1u<<i))){twin=true;break;}}if(twin)continue;seen|=1u<<i;Colors d=c;d[i]=k;ans=min(ans,canon_rec(a,n,d,k+1));}return ans;}
Code canon(const Graph&a,int n){return canon_rec(a,n,Colors{},1);}
bool indep(const Graph&a,U s){for(U t=s;t;t&=t-1)if(a[low(t)]&s)return false;return true;}
vector<Code> generate(int n){vector<Code> cur{0};for(int m=2;m<=n;m++){unordered_set<Code,CodeHash> out;for(Code g:cur){Graph a=decode(g,m-1);U av=0;for(int i=0;i<m-1;i++)if(pc(a[i])<5)av|=1u<<i;for(U s=av;s;s=(s-1)&av)if(pc(s)<=5&&indep(a,s)){Graph b=a;b[m-1]=s;for(U t=s;t;t&=t-1)b[low(t)]|=1u<<(m-1);out.insert(canon(b,m));}}cur.assign(out.begin(),out.end());sort(cur.begin(),cur.end());cerr<<"generation "<<m<<" "<<cur.size()<<endl;}return cur;}
bool noK4pair(const Graph&a,U s){for(U t=s;t;t&=t-1)if(a[low(t)]&t)return false;return true;}
bool sep(const Graph&a,int n){U all=(1u<<n)-1;for(int i=0;i<n;i++){if(!con(a,all^(1u<<i)))return true;for(int j=i+1;j<n;j++)if(a[i]>>j&1){U s=(1u<<i)|(1u<<j);if(!con(a,all^s))return true;for(int k=j+1;k<n;k++)if((a[i]&a[j])>>k&1)if(!con(a,all^(s|(1u<<k))))return true;}}return false;}
int maxcomp(const Graph&a,U s){int ans=0;while(s){U w=s&-s,t=w;while(t){int i=low(t);t&=t-1;U u=a[i]&s&~w;w|=u;t|=u;}ans=max(ans,pc(w));s^=w;}return ans;}
bool core(const Graph&a,int n){U all=(1u<<n)-1;for(int i=0;i<n;i++)if(maxcomp(a,all&~(a[i]|(1u<<i)))<n-6)return false;return !sep(a,n);}
bool legal(U f,const vector<U>&p,const vector<bool>&r){if(p.empty())return true;U rem=0;for(U t=f;t;t&=t-1)if(r[f^(t&-t)])rem|=t&-t;if(!rem)return false;for(U a:p)if(!(rem&~a))return false;return true;}
void add(U f,vector<U>&p,vector<bool>&r){p.push_back(f);for(U t=f;t;t&=t-1)r[f^(t&-t)]=true;}
bool replay(const vector<U>&f,const vector<U>&p,int n){if(f.size()!=p.size())return false;auto pp=p;sort(pp.begin(),pp.end());if(pp!=f)return false;vector<bool>seen(1u<<n);seen[0]=true;for(size_t i=0;i<p.size();i++){U s=p[i];if(i){bool ridge=false;for(U t=s;t;t&=t-1)ridge|=seen[s^(t&-t)];if(!ridge)return false;for(U t=s;t;t=(t-1)&s)if(seen[t]){bool maximal=true;for(U u=s^t;u;u&=u-1)if(seen[t|(u&-u)]){maximal=false;break;}if(maximal&&pc(t)!=5)return false;}}for(U t=s;t;t=(t-1)&s)seen[t]=true;}return true;}
bool extend(vector<U>&p,vector<U> rem,vector<bool>&r,int tries,mt19937&rng){auto orig=p;auto rr=r;for(int k=0;k<tries;k++){p=orig;r=rr;auto rest=rem;if(k)shuffle(rest.begin(),rest.end(),rng);while(!rest.empty()){auto it=find_if(rest.begin(),rest.end(),[&](U s){return legal(s,p,r);});if(it==rest.end())break;add(*it,p,r);rest.erase(it);}if(rest.empty())return true;}p=orig;r=rr;return false;}
vector<U> rooted(const Graph&a,int n,const vector<U>&f,U Q){vector<pair<U,U>> key;U all=(1u<<n)-1;for(U F:f)if((F&Q)!=Q){U S=all^F, seen=0, av=Q&S, w=0;while(seen!=S){assert(av);int j=low(av);w=(w<<4)|j;seen|=1u<<j;av=(av|a[j])&S&~seen;}key.emplace_back(w,F);}sort(key.begin(),key.end());vector<U> p;for(auto [k,F]:key)p.push_back(F);return p;}
bool shell(const Graph&a,int n,const vector<U>&f,vector<U>&out,mt19937&rng,int tries){vector<pair<int,U>> es;for(int i=0;i<n;i++)for(U s=a[i]&~((1u<<(i+1))-1);s;s&=s-1){int j=low(s);es.push_back({-pc(a[i])-pc(a[j]),(1u<<i)|(1u<<j)});}sort(es.begin(),es.end());for(auto [score,Q]:es){array<vector<U>,4> cl;U s=Q&-Q,t=Q^s;for(U F:f)if((F&Q)==Q){U S=((1u<<n)-1)^F;int b=!(a[low(s)]&S),c=!(a[low(t)]&S);cl[b+2*c].push_back(F);}out=rooted(a,n,f,Q);vector<bool> rid(1u<<n);for(U F:out)for(U t=F;t;t&=t-1)rid[F^(t&-t)]=true;bool ok=true;for(int i=0;i<4;i++)if(!extend(out,cl[i],rid,tries,rng)){ok=false;break;}if(ok){assert(out.size()==f.size());if(replay(f,out,n))return true;assert(false);} }return false;}
constexpr int M=1024;
int rank2(const vector<U>&r,const vector<U>&c,int n){vector<int> ix(1u<<n,-1);for(int i=0;i<(int)r.size();i++)ix[r[i]]=i;assert(r.size()<=M);vector<bitset<M>> b(r.size());int rk=0;for(U F:c){bitset<M> v;for(U t=F;t;t&=t-1){int j=ix[F^(t&-t)];assert(j>=0);v.set(j);}for(int j=r.size()-1;j>=0;j--)if(v[j]){if(b[j].none()){b[j]=v;rk++;break;}v^=b[j];}}return rk;}
bool cm2(const vector<U>&f,int n){U all=(1u<<n)-1;for(U s=0;s<=all;s++)if(pc(s)<=4){int d=5-pc(s);array<vector<U>,6> faces;vector<bool> seen(1u<<n);for(U F:f)if((F&s)==s){U a=F^s;for(U t=a;t;t=(t-1)&a)seen[t]=true;}for(U t=1;t<=all;t++)if(seen[t])faces[pc(t)-1].push_back(t);if(faces[0].empty())continue;int prev=1;for(int i=0;i<d;i++){int rk=rank2(faces[i],faces[i+1],n);if((int)faces[i].size()!=prev+rk)return false;prev=rk;}}return true;}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):11;assert(n>=9&&n<=12);auto gs=generate(n);U all=(1u<<n)-1;vector<U> masks;for(U s=0;s<=all;s++)if(pc(s)==6)masks.push_back(s);mt19937 rng(601226);L cores=0,voids=0,ncm=0,sh=0,fs=0,res=0;for(size_t i=0;i<gs.size();i++){Graph a=decode(gs[i],n);if(core(a,n)){cores++;vector<U> f;for(U F:masks)if(con(a,all^F))f.push_back(F);if(f.empty()){voids++;continue;}vector<U> p;if(shell(a,n,f,p,rng,1)){sh++;fs+=p.size();}else if(!cm2(f,n)){ncm++;}else if(shell(a,n,f,p,rng,16)){sh++;fs+=p.size();}else{p.clear();vector<bool> r(1u<<n);if(extend(p,f,r,128,rng)){assert(replay(f,p,n));sh++;fs+=p.size();}else{res++;cout<<"residual "<<decimal(gs[i])<<" facets="<<f.size()<<endl;}}}if(i%10000==9999)cerr<<"progress "<<i+1<<"/"<<gs.size()<<" cores="<<cores<<" void="<<voids<<" nonCM="<<ncm<<" shell="<<sh<<" facets="<<fs<<" residual="<<res<<endl;}
cerr<<"final "<<gs.size()<<" cores="<<cores<<" void="<<voids<<" nonCM="<<ncm<<" shell="<<sh<<" facets="<<fs<<" residual="<<res<<endl;}
