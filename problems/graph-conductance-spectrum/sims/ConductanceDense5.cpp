#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <fstream>
#include <string>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t; constexpr int N=19; using Graph=array<Mask,N>;using Part=Graph;
int pop(Mask x){return __builtin_popcount(x);}int bit(Mask x){return __builtin_ctz(x);}Mask low(Mask x){return x&-x;}
struct Key{array<uint64_t,3>w{};bool operator==(const Key&)const=default;bool operator<(const Key&k)const{return w<k.w;}};
struct Hash{size_t operator()(const Key&k)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto v:k.w){v^=v>>30;v*=0xbf58476d1ce4e5b9ULL;v^=v>>27;h^=v+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
Key encode(const Graph&g,const Part&p,int n){Key k;int j=0;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++,j++)if(g[bit(p[a])]&p[b])k.w[j/64]|=1ULL<<(j%64);return k;}
Graph decode(const Key&k,int n){Graph g{};int j=0;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++,j++)if((k.w[j/64]>>(j%64))&1ULL){g[a]|=1U<<b;g[b]|=1U<<a;}return g;}
int refine(const Graph&g,Part&p,int c){for(;;){Part out{};int nc=0;for(int i=0;i<c;i++){Mask cell=p[i];if(pop(cell)==1){out[nc++]=cell;continue;}array<pair<uint64_t,Mask>,N> sig{};int s=0;for(Mask rem=cell;rem;rem^=low(rem)){int v=bit(rem);uint64_t x=0;for(int j=0;j<c;j++)x=(x<<3)|pop(g[v]&p[j]);sig[s++]={x,1U<<v};}sort(sig.begin(),sig.begin()+s,[](auto a,auto b){return a.first<b.first;});for(int j=0;j<s;j++)if(j==0||sig[j].first!=sig[j-1].first)out[nc++]=sig[j].second;else out[nc-1]|=sig[j].second;}p=out;if(nc==c)return c;c=nc;}}
void canonrec(const Graph&g,Part p,int c,int n,Key&best,bool&have){c=refine(g,p,c);if(c==n){Key k=encode(g,p,n);if(!have||k<best){best=k;have=true;}return;}int i=-1;for(int j=0;j<c;j++)if(pop(p[j])>1&&(i<0||pop(p[j])<pop(p[i])))i=j;Mask used=0;for(Mask rem=p[i];rem;rem^=low(rem)){Mask v=low(rem);bool dupl=false;for(Mask s=used;s;s^=low(s)){Mask w=low(s);if((g[bit(v)]&~(v|w))==(g[bit(w)]&~(v|w))){dupl=true;break;}}if(dupl)continue;used|=v;Part next=p;for(int j=c;j>i+1;j--)next[j]=next[j-1];next[i]=v;next[i+1]=p[i]^v;canonrec(g,next,c+1,n,best,have);}}
Key canon(const Graph&g,int n){Part p{};for(int i=0;i<n;i++)p[pop(g[i])]|=1U<<i;int c=0;for(int i=0;i<6;i++)if(p[i])p[c++]=p[i];Key best;bool have=false;canonrec(g,p,c,n,best,have);return best;}
int matchrec(const Graph&g,Mask avail,vector<int8_t>&memo){if(!avail)return 0;auto&x=memo[avail];if(x>=0)return x;int v=bit(avail);Mask r=avail^low(avail);int best=0;for(Mask s=g[v]&r;s;s^=low(s)){best=max(best,1+matchrec(g,r^low(s),memo));if(best==pop(avail)/2)return x=best;}return x=max(best,matchrec(g,r,memo));}
int matching(const Graph&g,int n){vector<int8_t>memo(1U<<n,-1);return matchrec(g,(1U<<n)-1,memo);}
vector<Key> extend(const vector<Key>&prev,int n,int maxq){unordered_set<Key,Hash>out;out.reserve(prev.size()*5);for(const Key&k:prev){auto g=decode(k,n-1);Mask avail=0;for(int i=0;i<n-1;i++)if(pop(g[i])<5)avail|=1U<<i;
if(maxq<n/2){vector<int8_t>memo(1U<<(n-1),-1);Mask full=(1U<<(n-1))-1;int q=matchrec(g,full,memo);if(q>maxq)continue;if(q==maxq)for(Mask s=avail;s;s^=low(s))if(matchrec(g,full^low(s),memo)==q)avail^=low(s);}
auto add=[&](Mask a){Graph h=g;h[n-1]=a;for(Mask rem=a;rem;rem^=low(rem))h[bit(rem)]|=1U<<(n-1);out.insert(canon(h,n));};for(Mask x=avail;x;x^=low(x)){Mask a=low(x);add(a);for(Mask y=x^a;y;y^=low(y)){Mask b=low(y);add(a|b);for(Mask z=y^b;z;z^=low(z)){Mask c=low(z);add(a|b|c);for(Mask w=z^c;w;w^=low(w)){Mask d=low(w);add(a|b|c|d);for(Mask e=w^d;e;e^=low(e))add(a|b|c|d|low(e));}}}}}
vector<Key>v(out.begin(),out.end());sort(v.begin(),v.end());return v;}
using Frac=pair<int,int>;uint64_t cuts=0;
Frac score(const Graph&H,int n){Mask lim=1U<<n,half=lim>>1;Graph G{};int m2=0;for(int v=0;v<n;v++){G[v]=((lim-1)^(1U<<v))^H[v];m2+=pop(G[v]);}int k=n/2;for(Mask s=(1U<<k)-1;s<lim;){int v=0,c=0;for(Mask t=s;t;t^=low(t)){int i=bit(t);v+=pop(G[i]);c+=pop(G[i]&~s);}++cuts;int den=min(v,m2-v);if(!den||9*c<=5*den)return {0,1};Mask x=low(s),y=s+x;s=(((s^y)>>2)/x)|y;}
static array<uint16_t,1U<<(N-1)>vol,cross;vol[0]=cross[0]=0;int a=1,b=1;for(Mask s=1;s<half;s++){int v=bit(s);Mask t=s^low(s);int d=pop(G[v]);vol[s]=vol[t]+d;cross[s]=cross[t]+d-2*pop(G[v]&t);cuts++;int denom=min<int>(vol[s],m2-vol[s]),c=cross[s];if(denom==0||9*c<=5*denom)return {0,1};if(c*b<a*denom){a=c;b=denom;}}int g=gcd(a,b);return {a/g,b/g};}
struct Type{int n,q,e,d;Graph g;};
const int L=5;
const set<Frac> known={{53,95},{19,34},{71,127},{23,41},{9,16},{13,23},{55,97},{4,7},{27,47},{41,71},{7,12},{17,29},{29,49},{3,5},{19,31},{5,8},{7,11},{11,17},{2,3},{5,7},{3,4},{1,1},{11,19},{19,33}};
pair<int,int> absmean(int A,int d,int center){vector<int>w(A/(L-1),L-1);if(A%(L-1))w.push_back(A%(L-1));if(d)w.push_back(d);int num=0;for(int s=0;s<(1<<(int)w.size());s++){int x=center;for(int i=0;i<(int)w.size();i++)x+=(s>>i&1)?w[i]:-w[i];num+=abs(x);}return {num,1<<(int)w.size()};}
bool oddGate(int n,int q,int M){int k=n/2,U=2*k-2*q,umax=min((L-1)*q,L*U)+L+min(U,L);if(M<max(q,L)||2*M>2*L*q+umax||2*M>L*n)return false;int A=min((L-1)*q,2*L*q-2*M+umax);auto[num,den]=absmean(A,U?L:0,2*k-L);return den*(2*(k*k-4*k+1)+9*q-M)<=5*num;}
string file(int n){return "dense5-types-"+to_string(n)+".bin";}
vector<Key> load(int n){if(n==1)return {Key{}};ifstream in(file(n),ios::binary);if(!in){cerr<<"Missing "<<file(n)<<endl;exit(2);}uint64_t c;in.read((char*)&c,sizeof c);vector<Key>v(c);in.read((char*)v.data(),c*sizeof(Key));if(!in){cerr<<"Bad read"<<endl;exit(2);}return v;}
void generate(int n){int maxq=n<=12?4:3;auto v=extend(load(n-1),n,maxq);ofstream out(file(n),ios::binary);uint64_t c=v.size();out.write((char*)&c,sizeof c);out.write((char*)v.data(),c*sizeof(Key));cout<<"connected "<<n<<" "<<c<<endl;}
void search(int n,int begin=0,int end=INT32_MAX){int maxq=n==15?3:4;vector<Type>types;for(int i=1;i<n;i++)for(auto&k:load(i)){auto g=decode(k,i);int q=matching(g,i);if(q>maxq)continue;int d=0,e=0;for(int j=0;j<i;j++){d=max(d,pop(g[j]));e+=pop(g[j]);}types.push_back({i,q,e/2,d,g});}
 Graph H{};uint64_t parents=0,tested=0;set<Key>high;map<Frac,uint64_t>hist;int n0=n-1;
 function<void(int,int,int,int)>go=[&](int size,int lo,int q,int e){
 if(size==n0){if(n%2&& !oddGate(n,q,e+L))return;auto ix=parents++;if(ix<(uint64_t)begin||ix>=(uint64_t)end)return;Mask avail=0;for(int v=0;v<n0;v++)if(pop(H[v])<L)avail|=1U<<v;
 for(Mask a=avail;a;a^=low(a))for(Mask b=a^low(a);b;b^=low(b))for(Mask c=b^low(b);c;c^=low(c))for(Mask d=c^low(c);d;d^=low(d))for(Mask e=d^low(d);e;e^=low(e)){
 Mask S=low(a)|low(b)|low(c)|low(d)|low(e);H[n0]=S;for(Mask s=S;s;s^=low(s))H[bit(s)]|=1U<<n0;++tested;auto f=score(H,n);if(f.first){auto key=canon(H,n);if(high.insert(key).second){hist[f]++;if(!known.count(f)){cout<<"NEW "<<n<<" "<<f.first<<"/"<<f.second<<" H:";for(int i=0;i<n;i++)cout<<" "<<H[i];cout<<endl;}}}for(Mask s=S;s;s^=low(s))H[bit(s)]^=1U<<n0;H[n0]=0;}return;}
 for(int j=lo;j<(int)types.size();j++){auto&t=types[j];if(size+t.n>n0)break;if(q+t.q>maxq)continue;for(int v=0;v<t.n;v++)H[size+v]=t.g[v]<<size;go(size+t.n,j,q+t.q,e+t.e);for(int v=0;v<t.n;v++)H[size+v]=0;}};
 go(0,0,0,0);cout<<"order "<<n<<" parents "<<parents<<" range "<<begin<<":"<<end<<" tested "<<tested<<" unique high "<<high.size()<<" :";for(auto[f,c]:hist)cout<<" "<<f.first<<"/"<<f.second<<"="<<c;cout<<" cuts "<<cuts<<endl;
 // Emit exact canonical keys of all high graphs for merging disjoint shards.
 for(auto&k:high){auto g=decode(k,n);auto f=score(g,n);cout<<"HIGH "<<f.first<<" "<<f.second;for(auto w:k.w)cout<<" "<<w;cout<<"\n";}
}
int main(int argc,char**argv){if(argc<3)return 1;string mode=argv[1];int n=atoi(argv[2]);if(mode=="gen"){for(int i=2;i<=n;i++){ifstream in(file(i),ios::binary);if(in)continue;generate(i);}}else if(mode=="search")search(n,argc>3?atoi(argv[3]):0,argc>4?atoi(argv[4]):INT32_MAX);else return 1;}
