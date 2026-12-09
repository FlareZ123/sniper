#define main neutral_original_main
#include "neutral_core_repair_agent57.cpp"
#undef main
// Exact four-column repair, with a fixed exterior graph and independently resampled
// core neighborhoods at mutually nonadjacent exterior vertices.
struct VecHash {size_t operator()(V const&v)const{return hashv(v);}};
struct Choice {V v;uint16_t mask;array<I,8> w;};
using Palette=vector<Choice>;
struct Solver:Problem {
 int S,d,r;vector<int>E,vs,U; vector<Row> base;
 uint64_t rejected=0,passedLoose=0,passedPalette=0,queries=0,unresolved=0,ntest=0;
 uint64_t palCandidates=0,palDistinct=0,hashInsert=0;
 struct Bounds8 {array<I,8> lo,hi;};
 void setup(int s,int dd){S=s;d=dd;r=14-(d<0);int B=8191^S^(d<0?0:1<<d);for(int i=0;i<13;i++)if(B>>i&1)E.push_back(i);else if(S>>i&1)vs.push_back(i);assert(vs.size()==4);for(int v:vs)for(int w:vs)assert(!(orig[14+v]>>(14+w)&1));for(int T=B;;T=(T-1)&B){bool ok=true;for(int z=T;z;z&=z-1){int v=__builtin_ctz(z);if((T^(1<<v))&~(orig[14+v]>>14)){ok=false;break;}}if(ok)U.push_back(T);if(!T)break;}sort(U.begin(),U.end());}
 Bounds8 range(Palette const&p){Bounds8 b;for(int k=0;k<8;k++){b.lo[k]=INT64_MAX;b.hi[k]=INT64_MIN;}for(auto const&x:p)for(int k=0;k<8;k++){b.lo[k]=min(b.lo[k],x.w[k]);b.hi[k]=max(b.hi[k],x.w[k]);}return b;}
 bool check(array<I,8>const&w,Bounds8 const&b){for(int k=0;k<8;k++)if(w[k]<b.lo[k]||w[k]>b.hi[k])return false;return true;}
 Palette getpal(vector<pair<int,int>>const&terms){
  // terms are (clique size+1, mask of core rows extending it).
  unordered_map<V,uint16_t,VecHash> all;all.reserve(1<<r);
  for(int A=0;A<(1<<r);A++){V v{};for(auto [sz,M]:terms)v+=atom[sz][__builtin_popcount((unsigned)(A&M))];all.emplace(v,A);}
  palCandidates+=1<<r;palDistinct+=all.size();Palette p;p.reserve(all.size());for(auto const&[v,A]:all){Choice x{v,A,{}};for(int k=0;k<8;k++)x.w[k]=eval(v,k);p.push_back(x);}return p;
 }
 bool solvebase(Row const&rows,uint64_t cap){ntest++;V v0{};array<vector<pair<int,int>>,4> terms;array<Bounds8,4> rough{};
  for(int T:U){int M=0,sz=__builtin_popcount((unsigned)T);for(int j=0;j<r;j++)if((rows[j]&T)==T)M|=1<<j;int c=__builtin_popcount((unsigned)M);v0+=atom[sz][c];for(int i=0;i<4;i++)if((T&(orig[14+vs[i]]>>14))==T){terms[i].push_back({sz+1,M});for(int k=0;k<8;k++){I mn=INT64_MAX,mx=INT64_MIN;for(int t=0;t<=c;t++){I e=eval(atom[sz+1][t],k);mn=min(mn,e);mx=max(mx,e);}rough[i].lo[k]+=mn;rough[i].hi[k]+=mx;}}}
  V target=V{}-v0;array<I,8> tw;for(int k=0;k<8;k++){tw[k]=eval(target,k);I a=0,b=0;for(int i=0;i<4;i++){a+=rough[i].lo[k];b+=rough[i].hi[k];}if(tw[k]<a||tw[k]>b){rejected++;return false;}}passedLoose++;
  array<Palette,4>P;array<Bounds8,4>B=rough;for(int i=0;i<4;i++){P[i]=getpal(terms[i]);B[i]=range(P[i]);for(int k=0;k<8;k++){I a=0,b=0;for(int j=0;j<4;j++){a+=B[j].lo[k];b+=B[j].hi[k];}if(tw[k]<a||tw[k]>b){rejected++;return false;}}}
  // Exact iterative interval consistency. At every removal at least one exact support inequality fails.
  for(;;){bool changed=false;for(int i=0;i<4;i++){Bounds8 b;for(int k=0;k<8;k++){b.lo[k]=tw[k];b.hi[k]=tw[k];for(int j=0;j<4;j++)if(j!=i){b.lo[k]-=B[j].hi[k];b.hi[k]-=B[j].lo[k];}}auto &p=P[i];size_t old=p.size();p.erase(remove_if(p.begin(),p.end(),[&](Choice const&x){return !check(x.w,b);}),p.end());if(p.empty()){rejected++;return false;}if(p.size()!=old){changed=true;B[i]=range(p);}}if(!changed)break;}
  passedPalette++;
  // Select pair partition minimizing total raw enumeration. Put the smaller pair in the hash table.
  array<int,4> ord{0,1,2,3},best=ord;uint64_t bestcost=UINT64_MAX;
  do{uint64_t a=P[ord[0]].size()*P[ord[1]].size(),b=P[ord[2]].size()*P[ord[3]].size();if(a<=b&&a+b<bestcost){best=ord;bestcost=a+b;}}while(next_permutation(ord.begin(),ord.end()));ord=best;
  if(bestcost>cap){unresolved++;return false;}
  Bounds8 allowed[2];for(int side=0;side<2;side++)for(int k=0;k<8;k++){int i=ord[2*(1-side)],j=ord[2*(1-side)+1];allowed[side].lo[k]=tw[k]-B[i].hi[k]-B[j].hi[k];allowed[side].hi[k]=tw[k]-B[i].lo[k]-B[j].lo[k];}
  auto inpair=[&](Choice const&a,Choice const&b,int side){for(int k=0;k<8;k++){I z=a.w[k]+b.w[k];if(z<allowed[side].lo[k]||z>allowed[side].hi[k])return false;}return true;};
  unordered_map<V,pair<uint16_t,uint16_t>,VecHash> mp;mp.reserve(min(uint64_t(P[ord[0]].size())*P[ord[1]].size(),uint64_t(1000000)));
  for(auto const&a:P[ord[0]])for(auto const&b:P[ord[1]]){queries++;if(inpair(a,b,0)){mp.emplace(a.v+b.v,make_pair(a.mask,b.mask));hashInsert++;}}
  for(auto const&a:P[ord[2]])for(auto const&b:P[ord[3]]){queries++;if(!inpair(a,b,1))continue;auto it=mp.find(target-a.v-b.v);if(it==mp.end())continue;array<int,4> M;M[ord[0]]=it->second.first;M[ord[1]]=it->second.second;M[ord[2]]=a.mask;M[ord[3]]=b.mask;Row final=rows;for(int i=0;i<4;i++)for(int j=0;j<r;j++)if(M[i]>>j&1)final[j]|=1<<vs[i];cout<<"FOUND d="<<d<<" S="<<S<<" rows=";for(int a:final)cout<<a<<",";cout<<endl;return true;}
  return false;
 }
};
int main(int argc,char**argv){assert(argc>=4);atom[0][0]={1,0,0,0};for(int k=1;k<27;k++)atom[0][k]=atom[0][k-1]+X(atom[0][k-1]);for(int s=1;s<27;s++)for(int k=0;k<27;k++)atom[s][k]=X(atom[s-1][k]);vector<Row> states;ifstream f(argv[1]);while(1){Row a(14);if(!(f>>a[0]))break;for(int i=1;i<14;i++)assert(f>>a[i]);states.push_back(a);}assert(states.size()==16292);int S=atoi(argv[2]),d=atoi(argv[3]);uint64_t cap=argc>4?strtoull(argv[4],0,10):10000000;assert(d<0||!(S>>d&1));Solver p;p.setup(S,d);int mask=8191^S^(d<0?0:1<<d);set<Row> bases;for(auto a:states){for(int &x:a)x&=mask;if(d<0){for(int k=0;k<14;k++){Row b=a;b.erase(b.begin()+k);sort(b.begin(),b.end());bases.insert(b);}}else{sort(a.begin(),a.end());bases.insert(a);}}
 cerr<<"S="<<S<<" d="<<d<<" bases="<<bases.size()<<endl;for(auto const&b:bases){if(p.solvebase(b,cap))return 1;if(p.ntest%1000==0)cerr<<"progress "<<p.ntest<<" loose="<<p.passedLoose<<" palette="<<p.passedPalette<<" unresolved="<<p.unresolved<<" queries="<<p.queries<<endl;}
 cerr<<"DONE S="<<S<<" d="<<d<<" bases="<<bases.size()<<" tested="<<p.ntest<<" loose="<<p.passedLoose<<" palette="<<p.passedPalette<<" unresolved="<<p.unresolved<<" queries="<<p.queries<<" candidates="<<p.palCandidates<<" distinct="<<p.palDistinct<<" hashInsert="<<p.hashInsert<<endl;
}
