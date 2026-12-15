// Exact symbolic exclusion of noncollinear MSTD sets of size 9 and 10.
// A state is a labelled rational vector configuration with a distinguished
// centrally symmetric subset B.  All further collision patterns arise by
// linear quotients.  Read proof of completeness before interpreting results.
// Build: g++ -O3 -std=c++20 exact.cpp -o exact
// Cases: 9 3 0; 10 4 0; 10 3 1; and 10 0 i for i=0,...,11.
// Optional last two arguments shard the deterministic first branching layer.
#include <bits/stdc++.h>
using namespace std;
using I=int64_t; using W=__int128_t;
constexpr int N=10,D=7;
struct Vec { array<I,D> x{}; bool operator==(Vec const&b) const{return x==b.x;} bool operator<(Vec const&b)const{return x<b.x;} };
struct Hash{size_t operator()(Vec const&v)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto a:v.x){uint64_t z=(uint64_t)a+0x9e3779b97f4a7c15ULL;z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;h^=(z^(z>>31))+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
struct State{int n=10,b=8,d=6;array<Vec,N> a;};
Vec operator+(Vec a,Vec const&b){for(int i=0;i<D;i++)a.x[i]+=b.x[i];return a;}
Vec operator-(Vec a,Vec const&b){for(int i=0;i<D;i++)a.x[i]-=b.x[i];return a;}
Vec operator-(Vec a){for(auto &x:a.x)x=-x;return a;}
Vec normal(Vec v,int d){I g=0;for(int i=0;i<d;i++)g=gcd(g,abs(v.x[i]));if(!g)return v;for(int i=0;i<d;i++)v.x[i]/=g;for(int i=0;i<d;i++)if(v.x[i]){if(v.x[i]<0)v=-v;break;}return v;}
struct Expr{I code;int i,j,sign;};
struct Sets{vector<Expr> U,E,F;array<I,N> code;};
Vec value(State const&s,Expr e){return e.sign==1?s.a[e.i]+s.a[e.j]:s.a[e.i]-s.a[e.j];}
bool encode(State const&s,array<I,N>&c){W scale=1;for(int i=0;i<s.n;i++)c[i]=0;for(int k=0;k<s.d;k++){I m=0;for(int i=0;i<s.n;i++)m=max(m,abs(s.a[i].x[k]));if(scale*(8*W(m)+1)>W(INT64_MAX)/8)return false;for(int i=0;i<s.n;i++)c[i]+=(I)(scale*s.a[i].x[k]);scale*=8*W(m)+1;}return true;}
void uniq(vector<Expr>&a){sort(a.begin(),a.end(),[](Expr a,Expr b){return a.code<b.code;});a.erase(unique(a.begin(),a.end(),[](Expr a,Expr b){return a.code==b.code;}),a.end());}
void outside(vector<Expr>&a,vector<Expr> const&b){size_t k=0;for(auto e:a)if(!binary_search(b.begin(),b.end(),e,[](Expr a,Expr b){return a.code<b.code;}))a[k++]=e;a.resize(k);}
bool make_sets(State const&s,Sets&z){if(!encode(s,z.code)){cerr<<"mixed radix overflow\n";exit(2);}auto &c=z.code;for(int i=0;i<s.n;i++)for(int j=0;j<i;j++)if(c[i]==c[j])return false;
 for(int i=0;i<s.b;i++)for(int j=i;j<s.n;j++)z.U.push_back({c[i]+c[j],i,j,1});
 for(int i=s.b;i<s.n;i++)for(int j=i;j<s.n;j++)z.E.push_back({c[i]+c[j],i,j,1});
 for(int i=0;i<s.n;i++)for(int j=0;j<s.n;j++)z.F.push_back({c[i]-c[j],i,j,-1});
 uniq(z.U);uniq(z.E);uniq(z.F);outside(z.E,z.U);outside(z.F,z.U);return true;
}
State quotient(State const&s,Vec const&h){State t=s;t.d=s.d-1;int p=-1;for(int k=0;k<s.d;k++)if(h.x[k]&&(p<0||abs(h.x[k])<abs(h.x[p])))p=k;if(p<0)abort();
 for(int i=0;i<s.n;i++){int j=0;for(int k=0;k<s.d;k++)if(k!=p){W v=W(h.x[p])*s.a[i].x[k]-W(s.a[i].x[p])*h.x[k];if(v>1000000000||v< -1000000000){cerr<<"quotient overflow\n";exit(2);}t.a[i].x[j++]=(I)v;}t.a[i].x[t.d]=0;}
 for(int k=0;k<t.d;k++){I g=0;for(int i=0;i<t.n;i++)g=gcd(g,abs(t.a[i].x[k]));if(g>1)for(int i=0;i<t.n;i++)t.a[i].x[k]/=g;}
 return t;
}
// Cache uses exact labelled sum equality partition, with equality checked after hashing.
struct Key{array<uint64_t,6>a{};bool operator==(Key const&b)const{return a==b.a;}};
struct KH{size_t operator()(Key const&k)const{uint64_t h=0;for(auto x:k.a)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
Key key(State const&s,Sets const&z){Key k;I val[55];int nc=0,nn=0;for(int i=0;i<s.n;i++)for(int j=i;j<s.n;j++){I v=z.code[i]+z.code[j];int l=0;while(l<nc&&val[l]!=v)l++;if(l==nc)val[nc++]=v;int off=6*nn++;k.a[off/64]|=uint64_t(l)<<(off%64);if(off%64>58)k.a[off/64+1]|=uint64_t(l)>>(64-off%64);}return k;}
array<unordered_set<Key,KH>,D+1> cache;
uint64_t nodes[D+1]{},dead[D+1]{},dups[D+1]{},branches[D+1]{},pruned[D+1]{},last=0;
chrono::steady_clock::time_point start;
void report(){cerr<<"sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" nodes";for(int i=D;i>=2;i--)cerr<<" d"<<i<<":"<<nodes[i]<<"/"<<dups[i]<<"/"<<branches[i]<<"/"<<pruned[i];cerr<<" cache";for(int i=2;i<=D;i++)cerr<<" "<<cache[i].size();cerr<<"\n";}
void witness(State const&s,Sets const&z){cout<<"WITNESS n="<<s.n<<" d="<<s.d<<" S="<<z.U.size()+z.E.size()<<" D="<<z.U.size()+z.F.size()<<"\n";for(int i=0;i<s.n;i++){for(int k=0;k<s.d;k++)cout<<s.a[i].x[k]<<" ";cout<<"\n";}cout.flush();report();exit(3);}
using RelMap=unordered_map<Vec,int,Hash>;
struct Solver{
 int rootd,task=0,taskcount=1;uint64_t rootchildren=0;
 void dfs(State const&s){nodes[s.d]++;if((++last%1000000)==0)report();Sets z;if(!make_sets(s,z)){dead[s.d]++;return;}
  int e=z.E.size(),f=z.F.size();if(e>f)witness(s,z);if(!e||s.d<=2){pruned[s.d]++;return;}
  auto k=key(s,z);if(!cache[s.d].insert(k).second){dups[s.d]++;return;}
  vector<Vec> U,F;for(auto v:z.U)U.push_back(value(s,v));for(auto v:z.F)F.push_back(value(s,v));
  unordered_set<Vec,Hash> bad;for(int i=0;i<s.n;i++)for(int j=0;j<i;j++)bad.insert(normal(s.a[i]-s.a[j],s.d));
  RelMap rel;
  if(s.d==3){
   // One nonzero linear relation remains. To make F' < E' <= e, at
   // least f-e+1 present F values must be lost by equality with U or
   // another F. Count all candidate equality pairs by primitive relation.
   for(int i=0;i<f;i++){
    for(auto const&u:U){auto h=normal(F[i]-u,s.d);if(!bad.count(h))rel[h]++;}
    for(int j=0;j<i;j++){auto h=normal(F[i]-F[j],s.d);if(!bad.count(h))rel[h]++;}
   }
   for(auto const&kv:rel)if(kv.second>=f-e+1){branches[s.d]++;dfs(quotient(s,kv.first));}else pruned[s.d]++;
   return;
  }
  // Any e uncovered difference values cannot all survive distinctly
  // outside U in an MSTD quotient. Force one equality among these or
  // between one of them and U; prefer a translate of B (internally distinct).
  vector<int> chosen;for(int c=s.b;c<s.n;c++){
   vector<int> cur;for(int i=0;i<s.b;i++){I target=z.code[i]-z.code[c];auto it=lower_bound(z.F.begin(),z.F.end(),target,[](Expr a,I b){return a.code<b;});if(it!=z.F.end()&&it->code==target)cur.push_back(it-z.F.begin());}
   if(cur.size()>chosen.size())chosen=move(cur);
  }
  if((int)chosen.size()>e)chosen.resize(e);
  for(int i=0;i<f&&(int)chosen.size()<e;i++)if(find(chosen.begin(),chosen.end(),i)==chosen.end())chosen.push_back(i);
  for(int i:chosen){for(auto const&u:U){auto h=normal(F[i]-u,s.d);if(!bad.count(h))rel[h]++;}}
  for(int a=0;a<e;a++)for(int b=0;b<a;b++){auto h=normal(F[chosen[a]]-F[chosen[b]],s.d);if(!bad.count(h))rel[h]++;}
  vector<pair<Vec,int>> r(rel.begin(),rel.end());sort(r.begin(),r.end(),[](auto const&a,auto const&b){if(a.second!=b.second)return a.second>b.second;return a.first<b.first;});
  for(auto const&kv:r){if(s.d==rootd&&rootchildren++%uint64_t(taskcount)!=uint64_t(task))continue;branches[s.d]++;dfs(quotient(s,kv.first));}
 }
};
State core(int n,int pairs,bool center){State s;s.n=n;s.b=2*pairs+center;s.d=pairs+n-s.b;for(int i=0;i<pairs;i++){s.a[2*i].x[i]=1;s.a[2*i+1].x[i]=-1;}for(int i=s.b;i<n;i++)s.a[i].x[pairs+i-s.b]=1;return s;}
// Two distinct sum centres, each with three disjoint off-diagonal pairs.
// Their union is a disjoint union of alternating paths: composition of the
// two reflections translates by a nonzero vector, so an alternating cycle is impossible.
State two_centres(int type){
 using Path=pair<int,int>;using Type=array<Path,4>;
 vector<Path> options{{0,0}};
 for(int l=1;l<=6;l++){options.push_back({l,0});if(l%2)options.push_back({l,1});}
 vector<Type> types;Type a;
 auto gen=[&](auto&&self,int i,int lo,int z,int o)->void{
  if(i==4){if(z==3&&o==3)types.push_back(a);return;}
  for(int j=lo;j<(int)options.size();j++){
   auto [l,c]=options[j];int nz=z,no=o;
   for(int k=0;k<l;k++)((c+k)%2==0?nz:no)++;
   if(nz<=3&&no<=3){a[i]=options[j];self(self,i+1,j,nz,no);}
  }
 };gen(gen,0,0,0,0);if(types.size()!=12)abort();
 if(type<0||type>=12)abort();
 State s;s.n=10;s.b=6;s.d=5;vector<Vec> B,C;
 for(int j=0;j<4;j++){
  int l=types[type][j].first,c=types[type][j].second;Vec v;v.x[j+1]=1;
  for(int i=0;i<=l;i++){
   bool inB=(i>0&&(c+i-1)%2==0)||(i<l&&(c+i)%2==0);
   (inB?B:C).push_back(v);v=-v;if((c+i)%2==1)v.x[0]++;
  }
 }
 if(B.size()!=6||C.size()!=4)abort();
 int j=0;for(auto v:B)s.a[j++]=v;for(auto v:C)s.a[j++]=v;return s;
}
int main(int argc,char**argv){start=chrono::steady_clock::now();int n=argc>1?atoi(argv[1]):10,pairs=argc>2?atoi(argv[2]):4,center=argc>3?atoi(argv[3]):0;if(!((n==9&&pairs==3&&center==0)||(n==10&&pairs==4&&center==0)||(n==10&&pairs==3&&center==1)||(n==10&&pairs==0&&center>=0&&center<12))){cerr<<"Unsupported root\n";return 2;}State s=pairs==0?two_centres(center):core(n,pairs,center);Solver v;v.rootd=s.d;if(argc>5){v.task=atoi(argv[4]);v.taskcount=atoi(argv[5]);if(v.taskcount<=0||v.task<0||v.task>=v.taskcount)return 2;}v.dfs(s);report();cout<<"COUNTS";for(int i=6;i>=2;i--)cout<<" d"<<i<<":"<<nodes[i]<<","<<dups[i]<<","<<branches[i]<<","<<pruned[i]<<","<<dead[i];cout<<"\n";cout<<"EXHAUSTED n="<<n<<" pairs="<<pairs<<" center="<<center<<" shard="<<v.task<<"/"<<v.taskcount<<" rootchildren="<<v.rootchildren<<"\n";}
