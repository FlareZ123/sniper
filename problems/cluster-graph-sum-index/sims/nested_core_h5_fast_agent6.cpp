// Exact missing-sum core compression for nested parity pair sieve.
// C++17; default h=5, t=17..86. No floating-point arithmetic.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using U=__uint128_t;
using V=vector<int>;
const int N=512,O=256;
using P=bitset<N>;
struct Hash { size_t operator()(U x)const {return hash<uint64_t>{}(uint64_t(x))^(hash<uint64_t>{}(uint64_t(x>>64))*0x9e3779b97f4a7c15ULL);} };
int pc(U x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
int mx(U x){assert(x);uint64_t hi=x>>64;return hi?127-__builtin_clzll(hi):63-__builtin_clzll(uint64_t(x));}
int mn(U x){assert(x);uint64_t lo=x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll(uint64_t(x>>64));}
U bit(int a){assert(0<=a&&a<128);return U(1)<<a;}
U full(int e){assert(e>=0&&e<127);return bit(e+1)-1;}
V unpack(U x){V r;while(x){int a=mn(x);r.push_back(a);x^=bit(a);}return r;}
U ishift(U x,int d){if(d>=128||d<=-128)return 0;return d>=0?x<<d:x>>(-d);}
P shift(const P&p,int d){assert(abs(d)<N);P q=d>=0?p<<d:p>>(-d);assert(p.count()==q.count());return q;}
P wide(U x){P p;for(int a:unpack(x))p.set(a+O);return p;}
U ordinary(U a,U b){U s=0;assert(mx(a)+mx(b)<128);for(int x:unpack(a))s|=b<<x;return s;}
P smallR(U a){P r;for(int x:unpack(a)){a^=bit(x);for(int y:unpack(a))r.set(O+x+y);}return r;}
int pmin(const P&p){for(int i=0;i<N;++i)if(p[i])return i-O;assert(false);return 0;}
int pmax(const P&p){for(int i=N-1;i>=0;--i)if(p[i])return i-O;assert(false);return 0;}
// All possible certificates of a missing restricted sum. Distinct
// unordered representations form a matching, so one hole per pair suffices.
struct RData{
 int ell,k;P nominal;
 vector<pair<int,vector<pair<int,int>>>> possible;
 vector<U> selfcores;
 unordered_map<U,P,Hash> cache;
 RData(int E,int K):ell(E),k(K){
  unordered_set<U,Hash> atoms;
  for(int z=1;z<=2*ell-1;++z){
   nominal.set(O+z);vector<pair<int,int>> reps;
   for(int a=max(0,z-ell);a<z-a;++a){int b=z-a;if(b<=ell)reps.emplace_back(a,b);}
   assert(!reps.empty());if((int)reps.size()>k)continue;
   possible.emplace_back(z,reps);
   function<void(int,U)> rec=[&](int i,U mask){if(i==(int)reps.size()){atoms.insert(mask);return;}auto[a,b]=reps[i];if(a>0&&a<ell)rec(i+1,mask|bit(a));if(b>0&&b<ell)rec(i+1,mask|bit(b));};rec(0,0);
  }
  unordered_set<U,Hash> cores{0};
  for(U a:atoms){vector<U> v(cores.begin(),cores.end());for(U b:v)if(pc(a|b)<=k)cores.insert(a|b);}
  selfcores.assign(cores.begin(),cores.end());sort(selfcores.begin(),selfcores.end());
 }
 P R(U holes){auto it=cache.find(holes);if(it!=cache.end())return it->second;P p=nominal;
  for(const auto&[z,reps]:possible){bool good=false;for(auto[a,b]:reps)if(!(holes&(bit(a)|bit(b)))){good=true;break;}if(!good)p.reset(O+z);}
  cache.emplace(holes,p);return p;
 }
 // Generate ordinary and restricted absence cores separately, filtering
 // each by the necessary number of certified missing colors before joining.
 vector<U> ordinaryCores(U S,int need){
  vector<U> atoms;const V s=unpack(S);int d=mx(S);
  for(int z=0;z<=ell+d;++z){U A=0;for(int x:s)if(z-x>=0&&z-x<=ell)A|=bit(z-x);if(!A||A&(bit(0)|bit(ell))||pc(A)>k)continue;atoms.push_back(A);}
  if((int)atoms.size()<need)return {};
  unordered_set<U,Hash> C{0};
  for(U A:atoms){if(pc(A)==k){C.insert(A);continue;}vector<U> v(C.begin(),C.end());for(U b:v)if(pc(A|b)<=k)C.insert(A|b);}
  vector<U> out;for(U A:C){int n=0;for(U B:atoms)if((A&B)==B)++n;if(n>=need)out.push_back(A);}return out;
 }
 vector<U> restrictCores(int need){vector<U> out;for(U C:selfcores)if(2*ell-1-(int)R(C).count()>=need)out.push_back(C);return out;}
 vector<U> cores(U S,int need,const vector<U>& rc){
  auto oc=ordinaryCores(S,need);if(oc.empty()||rc.empty())return {};
  unordered_set<U,Hash> C;
  for(U A:oc)for(U B:rc)if(pc(A|B)<=k)C.insert(A|B);
  vector<U> out(C.begin(),C.end());sort(out.begin(),out.end());return out;
 }

};
void masks(int size,int k,const function<void(U)>& fn){int d=size+k-1;assert(d<127);function<void(int,int,U)> rec=[&](int a,int left,U H){if(!left){fn(full(d)^H);return;}for(int x=a;x<=d-left;++x)rec(x+1,left-1,H|bit(x));};rec(1,k,0);}
struct Witness{U S,L;unsigned char free;};
struct Group{P W;vector<Witness> w;};
struct Cross{U H;map<int,unordered_map<P,vector<Witness>>> G;size_t ng=0,nw=0;};
struct Stats{uint64_t small=0,cores=0,profiles=0,placements=0,groups=0,witnesses=0,crossPairs=0,palettePairs=0,passPalette=0,passLabel=0;};
// Nominal L includes all non-core positions. The actual fiber is any
// subset obtained by deleting exactly 'free' additional nonendpoints.
// Large minimum is m, small minimum is 1-m when normalized cross min=0.
int phase(int x){return (x%2+2)%2;}
int reldiff(int a,int b){assert((b-a)%2==0);return (b-a)/2;}
U meet(U A,int a,U B,int b){if(phase(a)!=phase(b))return 0;return A&ishift(B,reldiff(a,b));}
bool avoids(U L,int l,U S,int s,int free){U req=meet(L,l,S,s);return !(req&(bit(0)|bit(mx(L))))&&pc(req)<=free;}
bool compat(const Witness&A,int m,const Witness&B,int n,int a){
 // B translated by a in physical X coordinates, so both minima gain a.
 int as=1-m,bs=1-n+a,al=m,bl=n+a;
 if(phase(al)!=phase(bl))return avoids(A.L,al,B.S,bs,A.free)&&avoids(B.L,bl,A.S,as,B.free);
 if(meet(A.S,as,B.S,bs))return false;
 U I=meet(A.L,al,B.L,bl);if(!I)return true;
 U EA=bit(0)|bit(mx(A.L)),EB=bit(0)|bit(mx(B.L));U EBinA=ishift(EB,reldiff(al,bl));
 if(I&EA&EBinA)return false;
 int forA=pc(I&EBinA),forB=pc(I&EA);
 return forA<=A.free&&forB<=B.free&&pc(I)<=A.free+B.free;
}
void printWitness(const Witness&A,int m,const Witness&B,int n,int a){
 auto show=[](const char* name,U x,int min){cerr<<name<<"={";for(int y:unpack(x))cerr<<min+2*y<<",";cerr<<"}";};
 show("S1",A.S,1-m);show("L1super",A.L,m);cerr<<" free="<<int(A.free)<<" ";show("S2",B.S,1-n+a);show("L2super",B.L,n+a);cerr<<" free="<<int(B.free)<<"\n";
}
// Drop exact duplicates and supersets of required holes whenever an equal
// nominal hull, equal true cardinality, and identical S permit domination.
void reduce(vector<Witness>&v){
 sort(v.begin(),v.end(),[](const Witness&a,const Witness&b){return tie(a.S,a.L,a.free)<tie(b.S,b.L,b.free);});
 v.erase(unique(v.begin(),v.end(),[](const Witness&a,const Witness&b){return a.S==b.S&&a.L==b.L&&a.free==b.free;}),v.end());
 // Usually tiny. Keep all non-dominated witnesses (same actual large size).
 vector<Witness> out;for(size_t i=0;i<v.size();++i){const auto&x=v[i];bool dom=false;
  for(size_t j=0;j<v.size();++j){if(i==j)continue;const auto&y=v[j];if(x.S!=y.S||mx(x.L)!=mx(y.L)||pc(x.L)-x.free!=pc(y.L)-y.free)continue;
   if((x.L&y.L)==x.L&&y.free>=x.free){dom=true;break;}}
  if(!dom)out.push_back(x);
 }v.swap(out);
}
// h=5 structural catalogue, with exceptional small orders handled separately.
Stats run(int t,int h,bool stopFirst){
 assert(h==5&&17<=t&&t<=86);Stats st;int cap=2*t-4-h,Hcap=t-1+h;
 int smax=min(t/2,3*h-1),smin=(h+2)/2;unordered_map<U,Cross,Hash> byH;
 auto place=[&](U S,U L,int free,U H,const P&RS,const P&RL){
  int ell=mx(L),d=mx(S);if((int)RL.count()>cap)return;
  ++st.profiles;
  // The actual large and small restricted palettes intersect: their
  // cardinalities sum to at least 2t-6, more than cap.
  int lo=pmin(RS)+1-pmax(RL),hi=pmax(RS)+1-pmin(RL);
  auto floor2=[](int x){return x>=0?x/2:-((-x+1)/2);};
  for(int m=-floor2(-lo);m<=floor2(hi);++m){
   int bigEnd=m+2*ell,smallMin=1-m,smallEnd=smallMin+2*d;
   if(max(bigEnd,smallEnd)-min(m,smallMin)<2*t-4)continue;
   P W=shift(RL,m)|shift(RS,1-m);if((int)W.count()>cap)continue;
   auto[it,newH]=byH.try_emplace(H);if(newH)it->second.H=H;
   it->second.G[m][W].push_back({S,L,(unsigned char)free});++st.placements;
  }
 };
 for(int s=smin;s<=smax;++s){int M=t-s;
  int normal=min(h,s-2),exception=s<=h+1?2*s-h-1:-1;
  int klmax=max(normal,exception);
  for(int kl=0;kl<=klmax;++kl){int ell=M+kl-1;RData rd(ell,kl);auto rc=rd.restrictCores(max(0,2*ell-1-cap));if(rc.empty())continue;
   int ksmax=kl<=normal?normal:-1;if(kl<=exception)ksmax=max(ksmax,h+kl);
   for(int ks=0;ks<=ksmax;++ks){int d=s+ks-1;
    masks(s,ks,[&](U S){++st.small;P RS=smallR(S);int need=max(0,ks+kl-h);if(ell<d-1)need=0;auto cores=rd.cores(S,need,rc);st.cores+=cores.size();
     for(U C:cores){int used=pc(C);assert(used<=kl&&!(C&(bit(0)|bit(ell))));U L=full(ell)^C;U H=ordinary(S,L);int c=pc(H)-(t-1);
      if(c<1||c>h||s>(c==1?4:3*c-1))continue;
      if(c<=s-2){if(ks>c||kl>c)continue;}
      else{if(s>h+1||kl>exception||ks>c+kl)continue;int slots=(M+kl)/d;assert(slots>=1);if(d-kl/slots>s-1+c)continue;}
      P RL=rd.R(C);place(S,L,kl-used,H,RS,RL);
     }
    });
   }
  }
 }
 // The only exceptional Lev regime for h=5: s=6,c=5,t=17..20.
 // Grynkiewicz one-sided j=2 puts S in a true-step hull <=11.
 // Single-residue L forces that true step to be 1. Its span is <=83.
 if(t<=20){uint64_t nodes=0,leaves=0,valid=0,split=0;int M=t-6;
  for(int k=0;k<=5;++k)masks(6,k,[&](U S){
   P RS=smallR(S);
   function<void(U,U,int,int)> dfs=[&](U L,U H,int last,int count){++nodes;
    if(count==M){++leaves;if(pc(H)!=Hcap)return;P RL=smallR(L);if((int)RL.count()>cap)return;++valid;place(S,L,0,H,RS,RL);return;}
    for(int g=1;g<=max(10,M-1);++g){int x=last+g;if(x>83)break;U H2=H|(S<<x);if(pc(H2)+(M-1-count)>Hcap)continue;dfs(L|bit(x),H2,x,count+1);}
   };dfs(1,S,0,1);
  });
  U S=0;for(int i=0;i<6;++i)S|=bit(2*i);P RS=smallR(S);
  for(int a=1;a<M;++a){int b=M-a;if(max(2*a-3,2*b-3)>cap-(M-1))continue;
   for(int d=1;d<=2*a-4;d+=2){U L=0;for(int i=0;i<a;++i)L|=bit(2*i);for(int i=0;i<b;++i)L|=bit(d+2*i);assert(pc(L)==M);U H=ordinary(S,L);assert(pc(H)==Hcap);P RL=smallR(L);if((int)RL.count()>cap)continue;++split;place(S,L,0,H,RS,RL);}}
  cerr<<"t="<<t<<" exceptional nodes="<<nodes<<" leaves="<<leaves<<" valid-single="<<valid<<" valid-split="<<split<<"\n";
 }
 vector<Cross*> xs;for(auto&[h0,x]:byH){for(auto&[m,g]:x.G)for(auto&[w,v]:g){reduce(v);assert(!v.empty());++x.ng;x.nw+=v.size();}st.groups+=x.ng;st.witnesses+=x.nw;xs.push_back(&x);}sort(xs.begin(),xs.end(),[](auto*a,auto*b){return a->H<b->H;});
 cerr<<"t="<<t<<" generated cross="<<xs.size()<<" groups="<<st.groups<<" witnesses="<<st.witnesses<<" cores="<<st.cores<<" placements="<<st.placements<<"\n";
 int delta=t<=20?512:(t>=36?6:2*6)+2*smax-h-1;assert(delta>=0);
 // Order cross minima, set the earlier to 0; prefix charge bounds a.
 for(size_t i=0;i<xs.size();++i)for(size_t j=0;j<xs.size();++j){const auto&A=*xs[i];const auto&B=*xs[j];int maxa=min(mx(A.H),mx(A.H)+1-pc(A.H)+Hcap-pc(B.H));
  for(int a=(i>j);a<=maxa;++a){if(pc(A.H)+pc(B.H)-pc(A.H&ishift(B.H,a))>Hcap)continue;++st.crossPairs;
   for(const auto&[m,ga]:A.G){auto it=B.G.lower_bound(m-a-delta);for(;it!=B.G.end()&&it->first<=m-a+delta;++it){int n=it->first;const auto&gb=it->second;if(t>=36&&phase(m)==phase(n+a))continue;
    if(t>=36&&phase(m)!=phase(n+a)){
     // If both small hulls fit wholly inside the opposing large hulls,
     // disjointness forces k1=s1=s2=k2=h+1 and the two large palettes
     // equal T. Equality across opposite phases requires a second-slot
     // hole and a penultimate-slot hole; their relative starts differ a.
     int D=max(smax+h-1,3*h+1),E=t-smax-1;
     int u=1-m-n-a,v=1-m-n+a;
     if(u>=0&&v>=0&&u+2*D<=2*E&&v+2*D<=2*E&&t>a+D+3)continue;
    }if(i==j&&a==0&&n<m)continue;
    for(const auto&[Wb,vb]:gb){P V=shift(Wb,a);for(const auto&[W,va]:ga){++st.palettePairs;if((int)(W|V).count()>cap)continue;++st.passPalette;
     bool ok=false;for(const auto&wa:va){for(const auto&wb:vb)if(compat(wa,m,wb,n,a)){ok=true;if(st.passLabel<10){cerr<<"SURVIVOR t="<<t<<" H1=";for(int z:unpack(A.H))cerr<<z<<",";cerr<<" H2+"<<a<<"=";for(int z:unpack(B.H))cerr<<z+a<<",";cerr<<" W size="<<(W|V).count()<<"\n";printWitness(wa,m,wb,n,a);}break;}if(ok)break;}
     if(ok){++st.passLabel;if(stopFirst)return st;}
    }}
   }}
  }
 }
 return st;
}
int main(int argc,char**argv){int a=argc>1?stoi(argv[1]):17,b=argc>2?stoi(argv[2]):86;assert(17<=a&&a<=b&&b<=86);bool stop=argc>3;cout<<"t small-shapes core-visits profiles placements groups witnesses cross-pairs palette-pairs pass-palette pass-label\n";
 for(int t=a;t<=b;++t){Stats z=run(t,5,stop);cout<<t<<" "<<z.small<<" "<<z.cores<<" "<<z.profiles<<" "<<z.placements<<" "<<z.groups<<" "<<z.witnesses<<" "<<z.crossPairs<<" "<<z.palettePairs<<" "<<z.passPalette<<" "<<z.passLabel<<endl;if(stop&&z.passLabel)return 0;}
}
