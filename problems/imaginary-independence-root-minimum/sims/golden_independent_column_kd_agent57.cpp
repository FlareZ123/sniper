#define main neutral_original_main
#include "neutral_core_repair_agent57.cpp"
#undef main
// Exact four-column repair, with a fixed exterior graph and independently resampled
// core neighborhoods at mutually nonadjacent exterior vertices.
struct VecHash {size_t operator()(V const&v)const{return hashv(v);}};
struct Choice {V v;uint16_t mask;array<I,8> w;};
using Palette=vector<Choice>;
// Multi-dimensional exact pair range queries. All pruning is integer interval containment.
struct Box {array<I,8> lo,hi;};
struct KD {
 struct Node {Box b;int begin,end,l=-1,r=-1;};
 Palette *p;vector<Node> t;array<double,8> scale;
 KD(Palette& a):p(&a){for(int k=0;k<8;k++){I mn=INT64_MAX,mx=INT64_MIN;for(auto const&v:a){mn=min(mn,v.w[k]);mx=max(mx,v.w[k]);}scale[k]=1./max<I>(1,mx-mn);}if(!a.empty())build(0,a.size());}
 int build(int begin,int end){Node n{};n.begin=begin;n.end=end;for(int k=0;k<8;k++){n.b.lo[k]=INT64_MAX;n.b.hi[k]=INT64_MIN;}for(int i=begin;i<end;i++)for(int k=0;k<8;k++){n.b.lo[k]=min(n.b.lo[k],(*p)[i].w[k]);n.b.hi[k]=max(n.b.hi[k],(*p)[i].w[k]);}int j=t.size();t.push_back(n);if(end-begin>12){int k=0;for(int d=1;d<8;d++)if((n.b.hi[d]-n.b.lo[d])*scale[d]>(n.b.hi[k]-n.b.lo[k])*scale[k])k=d;int m=(begin+end)/2;nth_element(p->begin()+begin,p->begin()+m,p->begin()+end,[&](Choice const&a,Choice const&b){return a.w[k]<b.w[k];});int l=build(begin,m),r=build(m,end);t[j].l=l;t[j].r=r;}return j;}
 bool contains(Box const&b,Choice const&v){for(int k=0;k<8;k++)if(v.w[k]<b.lo[k]||v.w[k]>b.hi[k])return false;return true;}
 // Return 0 for disjoint, 2 for wholly contained, 1 for partial intersection.
 int relation(Box const&q,Box const&b){bool full=true;for(int k=0;k<8;k++){if(q.lo[k]>b.hi[k]||q.hi[k]<b.lo[k])return 0;if(q.lo[k]>b.lo[k]||q.hi[k]<b.hi[k])full=false;}return full?2:1;}
 uint64_t count(Box const&q,int j=0){auto const&n=t[j];int r=relation(q,n.b);if(!r)return 0;if(r==2)return n.end-n.begin;if(n.l<0){uint64_t c=0;for(int i=n.begin;i<n.end;i++)c+=contains(q,(*p)[i]);return c;}return count(q,n.l)+count(q,n.r);}
 template<class F> bool visit(Box const&q,F&&f,int j=0){auto const&n=t[j];int r=relation(q,n.b);if(!r)return false;if(r==2){for(int i=n.begin;i<n.end;i++)if(f((*p)[i]))return true;return false;}if(n.l<0){for(int i=n.begin;i<n.end;i++)if(contains(q,(*p)[i])&&f((*p)[i]))return true;return false;}return visit(q,f,n.l)||visit(q,f,n.r);}
};
struct Solver:Problem {
 int S,d,r;vector<int>E,vs,U; vector<Row> base;
 uint64_t rejected=0,passedLoose=0,passedPalette=0,queries=0,unresolved=0,ntest=0;
 uint64_t palCandidates=0,palDistinct=0,hashInsert=0,prior=0,priorCap=0;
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
  if(priorCap){uint64_t raw=UINT64_MAX;for(int j=1;j<4;j++){int k=-1,l=-1;for(int h=1;h<4;h++)if(h!=j){if(k<0)k=h;else l=h;}raw=min(raw,uint64_t(P[0].size())*P[j].size()+uint64_t(P[k].size())*P[l].size());}if(raw<=priorCap){prior++;return false;}}
  // Count the exact range-compatible pair sums for all three pair partitions.
  // KD shape is heuristic only: all counts and pruning are exact.
  vector<unique_ptr<KD>> kd;for(int i=0;i<4;i++)kd.emplace_back(make_unique<KD>(P[i]));
  auto allowed=[&](int i,int j){Box b;for(int k=0;k<8;k++){b.lo[k]=tw[k]-B[i].hi[k]-B[j].hi[k];b.hi[k]=tw[k]-B[i].lo[k]-B[j].lo[k];}return b;};
  auto query=[&](Box const&b,Choice const&x){Box q;for(int k=0;k<8;k++){q.lo[k]=b.lo[k]-x.w[k];q.hi[k]=b.hi[k]-x.w[k];}return q;};
  auto countpair=[&](int i,int j,Box const&b){uint64_t n=0;if(P[i].size()>P[j].size())swap(i,j);for(auto const&a:P[i])n+=kd[j]->count(query(b,a));return n;};
  array<int,4> ord{0,1,2,3};uint64_t bestcost=UINT64_MAX,small=0,large=0;
  for(int j=1;j<4;j++){array<int,4> o{0,j,0,0};int k=2;for(int h=1;h<4;h++)if(h!=j)o[k++]=h;uint64_t a=countpair(o[0],o[1],allowed(o[2],o[3])),b=countpair(o[2],o[3],allowed(o[0],o[1]));if(a+b<bestcost){bestcost=a+b;if(a>b){swap(o[0],o[2]);swap(o[1],o[3]);swap(a,b);}small=a;large=b;ord=o;}}
  if(!small||!large)return false;
  if(bestcost>cap){unresolved++;return false;}
  // Small side is bounded by the user cap; for complete runs use a range-band split.
  // Enumerate disjoint bands in direction zero, recursively split when a hash table would be too large.
  Box A=allowed(ord[2],ord[3]),C=allowed(ord[0],ord[1]);
  // Tighten by the actual first-pair support, avoiding unbounded initial endpoints.
  for(int k=0;k<8;k++){A.lo[k]=max(A.lo[k],B[ord[0]].lo[k]+B[ord[1]].lo[k]);A.hi[k]=min(A.hi[k],B[ord[0]].hi[k]+B[ord[1]].hi[k]);}
  auto visitpair=[&](int i,int j,Box const&b,auto&&f){for(auto const&a:P[i]){Box q=query(b,a);if(kd[j]->visit(q,[&](Choice const&z){queries++;return f(a,z);}))return true;}return false;};
  function<bool(Box const&,uint64_t)> band=[&](Box const&b,uint64_t count){if(!count)return false;if(count>2000000){int k=-1;for(int h=0;h<8;h++)if(b.lo[h]<b.hi[h]&&(k<0||b.hi[h]-b.lo[h]>b.hi[k]-b.lo[k]))k=h;if(k>=0){I m=b.lo[k]+(b.hi[k]-b.lo[k])/2;Box l=b,r=b;l.hi[k]=m;r.lo[k]=m+1;return band(l,countpair(ord[0],ord[1],l))||band(r,countpair(ord[0],ord[1],r));}}
   Box other=C;for(int k=0;k<8;k++){other.lo[k]=max(other.lo[k],tw[k]-b.hi[k]);other.hi[k]=min(other.hi[k],tw[k]-b.lo[k]);if(other.lo[k]>other.hi[k])return false;}
   unordered_map<V,pair<uint16_t,uint16_t>,VecHash> mp;mp.reserve(min(count,uint64_t(2000000)));
   visitpair(ord[0],ord[1],b,[&](Choice const&a,Choice const&z){mp.emplace(a.v+z.v,make_pair(a.mask,z.mask));hashInsert++;return false;});
   return visitpair(ord[2],ord[3],other,[&](Choice const&a,Choice const&z){auto it=mp.find(target-a.v-z.v);if(it==mp.end())return false;array<int,4>M;M[ord[0]]=it->second.first;M[ord[1]]=it->second.second;M[ord[2]]=a.mask;M[ord[3]]=z.mask;Row final=rows;for(int i=0;i<4;i++)for(int j=0;j<r;j++)if(M[i]>>j&1)final[j]|=1<<vs[i];cout<<"FOUND d="<<d<<" S="<<S<<" rows=";for(int a:final)cout<<a<<",";cout<<endl;return true;});
  };
  if(band(A,small))return true;
  return false;
 }
};
int main(int argc,char**argv){assert(argc>=4);atom[0][0]={1,0,0,0};for(int k=1;k<27;k++)atom[0][k]=atom[0][k-1]+X(atom[0][k-1]);for(int s=1;s<27;s++)for(int k=0;k<27;k++)atom[s][k]=X(atom[s-1][k]);vector<Row> states;ifstream f(argv[1]);while(1){Row a(14);if(!(f>>a[0]))break;for(int i=1;i<14;i++)assert(f>>a[i]);states.push_back(a);}assert(states.size()==16292);int S=atoi(argv[2]),d=atoi(argv[3]);uint64_t cap=argc>4?strtoull(argv[4],0,10):10000000;assert(d<0||!(S>>d&1));Solver p;p.priorCap=argc>5?strtoull(argv[5],0,10):0;p.setup(S,d);int mask=8191^S^(d<0?0:1<<d);set<Row> bases;for(auto a:states){for(int &x:a)x&=mask;if(d<0){for(int k=0;k<14;k++){Row b=a;b.erase(b.begin()+k);sort(b.begin(),b.end());bases.insert(b);}}else{sort(a.begin(),a.end());bases.insert(a);}}
 cerr<<"S="<<S<<" d="<<d<<" bases="<<bases.size()<<endl;for(auto const&b:bases){if(p.solvebase(b,cap))return 1;if(p.ntest%1000==0)cerr<<"progress "<<p.ntest<<" loose="<<p.passedLoose<<" palette="<<p.passedPalette<<" unresolved="<<p.unresolved<<" queries="<<p.queries<<endl;}
 cerr<<"DONE S="<<S<<" d="<<d<<" bases="<<bases.size()<<" tested="<<p.ntest<<" loose="<<p.passedLoose<<" palette="<<p.passedPalette<<" unresolved="<<p.unresolved<<" queries="<<p.queries<<" candidates="<<p.palCandidates<<" distinct="<<p.palDistinct<<" hashInsert="<<p.hashInsert<<" prior="<<p.prior<<endl;
}
