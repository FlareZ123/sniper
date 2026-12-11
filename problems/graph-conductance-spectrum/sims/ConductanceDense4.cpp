#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t; constexpr int N=17; using Graph=array<Mask,N>;using Part=Graph;
int pop(Mask x){return __builtin_popcount(x);}int bit(Mask x){return __builtin_ctz(x);}Mask low(Mask x){return x&-x;}
struct Key{array<uint64_t,3>w{};bool operator==(const Key&)const=default;bool operator<(const Key&k)const{return w<k.w;}};
struct Hash{size_t operator()(const Key&k)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto v:k.w){v^=v>>30;v*=0xbf58476d1ce4e5b9ULL;v^=v>>27;h^=v+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
Key encode(const Graph&g,const Part&p,int n){Key k;int j=0;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++,j++)if(g[bit(p[a])]&p[b])k.w[j/64]|=1ULL<<(j%64);return k;}
Graph decode(const Key&k,int n){Graph g{};int j=0;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++,j++)if((k.w[j/64]>>(j%64))&1ULL){g[a]|=1U<<b;g[b]|=1U<<a;}return g;}
int refine(const Graph&g,Part&p,int c){for(;;){Part out{};int nc=0;for(int i=0;i<c;i++){Mask cell=p[i];if(pop(cell)==1){out[nc++]=cell;continue;}array<pair<uint64_t,Mask>,N> sig{};int s=0;for(Mask rem=cell;rem;rem^=low(rem)){int v=bit(rem);uint64_t x=0;for(int j=0;j<c;j++)x=(x<<3)|pop(g[v]&p[j]);sig[s++]={x,1U<<v};}sort(sig.begin(),sig.begin()+s,[](auto a,auto b){return a.first<b.first;});for(int j=0;j<s;j++)if(j==0||sig[j].first!=sig[j-1].first)out[nc++]=sig[j].second;else out[nc-1]|=sig[j].second;}p=out;if(nc==c)return c;c=nc;}}
void canonrec(const Graph&g,Part p,int c,int n,Key&best,bool&have){c=refine(g,p,c);if(c==n){Key k=encode(g,p,n);if(!have||k<best){best=k;have=true;}return;}int i=-1;for(int j=0;j<c;j++)if(pop(p[j])>1&&(i<0||pop(p[j])<pop(p[i])))i=j;Mask used=0;for(Mask rem=p[i];rem;rem^=low(rem)){Mask v=low(rem);bool dupl=false;for(Mask s=used;s;s^=low(s)){Mask w=low(s);if((g[bit(v)]&~(v|w))==(g[bit(w)]&~(v|w))){dupl=true;break;}}if(dupl)continue;used|=v;Part next=p;for(int j=c;j>i+1;j--)next[j]=next[j-1];next[i]=v;next[i+1]=p[i]^v;canonrec(g,next,c+1,n,best,have);}}
Key canon(const Graph&g,int n){Part p{};for(int i=0;i<n;i++)p[pop(g[i])]|=1U<<i;int c=0;for(int i=0;i<5;i++)if(p[i])p[c++]=p[i];Key best;bool have=false;canonrec(g,p,c,n,best,have);return best;}
int matchrec(const Graph&g,Mask avail,vector<int8_t>&memo){if(!avail)return 0;auto&x=memo[avail];if(x>=0)return x;int v=bit(avail);Mask r=avail^low(avail);int best=0;for(Mask s=g[v]&r;s;s^=low(s)){best=max(best,1+matchrec(g,r^low(s),memo));if(best==pop(avail)/2)return x=best;}return x=max(best,matchrec(g,r,memo));}
int matching(const Graph&g,int n){vector<int8_t>memo(1U<<n,-1);return matchrec(g,(1U<<n)-1,memo);}
vector<Key> extend(const vector<Key>&prev,int n,int maxq){unordered_set<Key,Hash>out;out.reserve(prev.size()*5);for(const Key&k:prev){auto g=decode(k,n-1);Mask avail=0;for(int i=0;i<n-1;i++)if(pop(g[i])<4)avail|=1U<<i;
if(maxq<n/2){vector<int8_t>memo(1U<<(n-1),-1);Mask full=(1U<<(n-1))-1;int q=matchrec(g,full,memo);if(q>maxq)continue;if(q==maxq)for(Mask s=avail;s;s^=low(s))if(matchrec(g,full^low(s),memo)==q)avail^=low(s);}
auto add=[&](Mask a){Graph h=g;h[n-1]=a;for(Mask rem=a;rem;rem^=low(rem))h[bit(rem)]|=1U<<(n-1);out.insert(canon(h,n));};for(Mask x=avail;x;x^=low(x)){Mask a=low(x);add(a);for(Mask y=x^a;y;y^=low(y)){Mask b=low(y);add(a|b);for(Mask z=y^b;z;z^=low(z)){Mask c=low(z);add(a|b|c);for(Mask w=z^c;w;w^=low(w))add(a|b|c|low(w));}}}}
vector<Key>v(out.begin(),out.end());sort(v.begin(),v.end());return v;}
using Frac=pair<int,int>;uint64_t cuts=0;set<Frac> allValues;
Frac score(const Graph&H,int n){Mask lim=1U<<n,half=lim>>1;Graph G{};int m2=0;for(int v=0;v<n;v++){G[v]=((lim-1)^(1U<<v))^H[v];m2+=pop(G[v]);}int k=n/2;for(Mask s=(1U<<k)-1;s<lim;){int v=0,c=0;for(Mask t=s;t;t^=low(t)){int i=bit(t);v+=pop(G[i]);c+=pop(G[i]&~s);}++cuts;int den=min(v,m2-v);if(!den||9*c<=5*den)return {0,1};Mask x=low(s),y=s+x;s=(((s^y)>>2)/x)|y;}
static array<uint16_t,1U<<(N-1)>vol,cross;vol[0]=cross[0]=0;int a=1,b=1;for(Mask s=1;s<half;s++){int v=bit(s);Mask t=s^low(s);int d=pop(G[v]);vol[s]=vol[t]+d;cross[s]=cross[t]+d-2*pop(G[v]&t);cuts++;int denom=min<int>(vol[s],m2-vol[s]),c=cross[s];if(denom==0||9*c<=5*denom)return {0,1};if(c*b<a*denom){a=c;b=denom;}}int g=gcd(a,b);return {a/g,b/g};}
struct Type{int n,q,e,d;Graph g;};
const set<Frac> known={{53,95},{19,34},{71,127},{23,41},{9,16},{13,23},{55,97},{4,7},{27,47},{41,71},{7,12},{17,29},{29,49},{3,5},{19,31},{5,8},{7,11},{11,17},{2,3},{5,7},{3,4},{1,1}};
// E |2 mu+D| for independent signs, after concentrating matched differences.
// Return numerator with denominator 2^r; integer dynamic programming.
pair<int,int> absmean(int A,int d,int center){
    vector<int> w(A/3,3);if(A%3)w.push_back(A%3);if(d)w.push_back(d);
    int num=0;for(int s=0;s<(1<<(int)w.size());s++){int x=center;for(int i=0;i<(int)w.size();i++)x+=(s>>i&1)?w[i]:-w[i];num+=abs(x);}
    return {num,1<<(int)w.size()};
}
// Returns true if the exact expectation bound has not certified a low cut.
bool evenGate(int n,int q,int d,int M){
    int u=n-2*q,umax=min(3*q,u*d);if(M<q||2*M>8*q+umax||(!u&&d))return false;
    int A=min(3*q,8*q-2*M+umax);auto[num,den]=absmean(A,d,0);int k=n/2;
    return den*(2*(k*k-5*k+1)+9*q-M)<=5*num;
}
bool oddGate(int n,int q,int M){
    int k=n/2,U=2*k-2*q,umax=min(3*q,4*U)+4+min(U,4);
    if(M<max(q,4)||2*M>8*q+umax||M>2*n)return false;
    int A=min(3*q,8*q-2*M+umax);auto[num,den]=absmean(A,U?4:0,2*k-4);
    return den*(2*(k*k-4*k+1)+9*q-M)<=5*num;
}
void printHist(int n,uint64_t total,uint64_t tested,const set<Key>& high,const map<Frac,uint64_t>&hist){cout<<"order "<<n<<" parents "<<total<<" tested "<<tested<<" unique high "<<high.size()<<" :";for(auto[f,c]:hist)cout<<" "<<f.first<<"/"<<f.second<<"="<<c;cout<<" cuts "<<cuts<<endl;}
void oddSearch(int n,const vector<Type>&types){
  int n0=n-1,maxq=0;for(int q=0;q<=n/2;q++)for(int M=4;M<=2*n;M++)if(oddGate(n,q,M))maxq=max(maxq,q);
  Graph H{};uint64_t total=0,tested=0;set<Key>high;map<Frac,uint64_t>hist;
  function<void(int,int,int,int)> go=[&](int size,int lo,int q,int e){
    if(size==n0){if(!oddGate(n,q,e+4))return;total++;Mask avail=0;for(int v=0;v<n0;v++)if(pop(H[v])<4)avail|=1U<<v;
      for(Mask a=avail;a;a^=low(a))for(Mask b=a^low(a);b;b^=low(b))for(Mask c=b^low(b);c;c^=low(c))for(Mask d=c^low(c);d;d^=low(d)){
        Mask S=low(a)|low(b)|low(c)|low(d);H[n0]=S;for(Mask s=S;s;s^=low(s))H[bit(s)]|=1U<<n0;
        ++tested;auto f=score(H,n);if(f.first){auto key=canon(H,n);if(high.insert(key).second){hist[f]++;allValues.insert(f);if(!known.count(f)){cout<<"NEW "<<n<<" "<<f.first<<"/"<<f.second<<" H:";for(int i=0;i<n;i++)cout<<" "<<H[i];cout<<endl;}}}
        for(Mask s=S;s;s^=low(s))H[bit(s)]^=1U<<n0;H[n0]=0;
      }return;}
    for(int j=lo;j<(int)types.size();j++){auto&t=types[j];if(size+t.n>n0)break;if(q+t.q>maxq)continue;for(int v=0;v<t.n;v++)H[size+v]=t.g[v]<<size;go(size+t.n,j,q+t.q,e+t.e);for(int v=0;v<t.n;v++)H[size+v]=0;}
  };go(0,0,0,0);printHist(n,total,tested,high,hist);
}
int main(int argc,char**argv){int top=argc>1?atoi(argv[1]):12;int maxq=argc>2?atoi(argv[2]):4;vector<Type>types;vector<Key>keys{Key{}};for(int n=1;n<=top;n++){if(n>1)keys=extend(keys,n,maxq);cout<<"connected "<<n<<" "<<keys.size()<<endl;for(auto&k:keys){auto g=decode(k,n);int d=0,e=0;for(int i=0;i<n;i++){d=max(d,pop(g[i]));e+=pop(g[i]);}types.push_back({n,matching(g,n),e/2,d,g});}}
for(int n:{11,13,15,17})if(n<=top+1||n==15&&top>=12||n==17&&top>=12)oddSearch(n,types);
set<Frac>values;for(int n=2;n<=top;n++){uint64_t total=0,high=0;map<Frac,uint64_t>hist;Graph H{};function<void(int,int,int,int)>go=[&](int size,int lo,int q,int d){if(size==n){if(d<4)return;total++;auto f=score(H,n);if(f.first){high++;hist[f]++;values.insert(f);allValues.insert(f);if(!known.count(f)){cout<<"NEW "<<n<<" "<<f.first<<"/"<<f.second<<" H:";for(int i=0;i<n;i++)cout<<" "<<H[i];cout<<endl;}}return;}for(int j=lo;j<(int)types.size();j++){auto&t=types[j];if(size+t.n>n)break;if(q+t.q>maxq)continue;for(int v=0;v<t.n;v++)H[size+v]=t.g[v]<<size;go(size+t.n,j,q+t.q,max(d,t.d));for(int v=0;v<t.n;v++)H[size+v]=0;}};go(0,0,0,0);cout<<"order "<<n<<" candidates "<<total<<" high "<<high<<" :";for(auto[f,c]:hist)cout<<" "<<f.first<<"/"<<f.second<<"="<<c;cout<<" cuts "<<cuts<<endl;}if(top==12&&maxq==4){const set<Frac> expected={{1,1},{3,5},{4,7},{5,8},{11,19},{7,12},{13,23},{9,16},{19,33},{23,41},{19,34}};assert(allValues==expected);cout<<"PASS exact degree-four spectrum: "<<allValues.size()<<" values\n";}
}
