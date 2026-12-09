// Exact sufficient ordinary sum-choice obstructions, 9 <= q <= 94.
// A profile is a constructive obstruction, never a choosability assertion.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int P=9,Z=30,Q=94;
using A=array<int,P>;
struct Cap{int c2,c3,c4;bool operator<(const Cap&o)const{return tie(c2,c3,c4)<tie(o.c2,o.c3,o.c4);}bool operator==(const Cap&o)const{return tie(c2,c3,c4)==tie(o.c2,o.c3,o.c4);}};
bool le(Cap a,Cap b){return a.c2<=b.c2&&a.c3<=b.c3&&a.c4<=b.c4;}
struct Prof{A a{};Cap c;};
array<vector<Prof>,P+1> raw,profiles;
long long generated[P+1]{};
void add(vector<int> a,int c2,int c3=0,int c4=0){
 if(c2+c3+c4>Q||a.empty()||a.size()>P)return;
 sort(a.begin(),a.end());if(a[0]<2)return;
 A b{};for(size_t i=0;i<a.size();i++)b[i]=min(a[i],Z);
 raw[a.size()].push_back({b,{c2,c2+c3,c2+c3+c4}});++generated[a.size()];
}
struct Pair{int x,y,c;};
vector<Pair> pairs(){vector<Pair> out{{0,Z,0}};for(int x=1;x<=Z;x++)for(int y=x;y<=Z;y++)if(x*y<=Q)out.push_back({x,y,x*y});return out;}
struct Group{vector<int> a;int c2=0,c3=0,c4=0;};
void product(const Group&a,const Group&b){if(a.a.size()*b.a.size()>P)return;vector<int> w;for(int x:a.a)for(int y:b.a)w.push_back(x+y);add(w,a.c2+b.c2,a.c3+b.c3,a.c4+b.c4);}
void generate(){
 auto v=pairs();
 // Two and three binary pairs.
 for(size_t i=0;i<v.size();i++)for(size_t j=i;j<v.size();j++){
  auto [x,y,c]=v[i];auto [u,w,d]=v[j];if(c+d>Q)continue;
  vector<int> s={x+u,x+w,y+u,y+w};add(s,c+d);
  for(size_t k=j;k<v.size();k++){auto [h,l,e]=v[k];if(c+d+e>Q)continue;vector<int> t;for(int a:s){t.push_back(a+h);t.push_back(a+l);}add(t,c+d+e);}
 }
 // General blocker group = complements of maximal independent block subsets.
 vector<Group> g3;
 for(int u=0;u<=Z;u++)for(int v0=u;v0<=Z;v0++)for(int w=v0;w<=Z;w++){
  int tri=u*v0+u*w+v0*w,pr=u*v0*w;
  if(tri<=Q)g3.push_back({{u+v0,u+w,v0+w},tri,0,0});
  if(pr<=Q)g3.push_back({{u,v0,w},0,pr,0});
 }
 // Reduce g3 by sorted list-size vector and cumulative cost dominance.
 for(auto&g:g3)for(int& x:g.a)x=min(x,Z);
 sort(g3.begin(),g3.end(),[](auto&x,auto&y){return tie(x.c2,x.c3,x.a)<tie(y.c2,y.c3,y.a);});
 g3.erase(unique(g3.begin(),g3.end(),[](auto&x,auto&y){return x.c2==y.c2&&x.c3==y.c3&&x.a==y.a;}),g3.end());
 vector<Group> gg;for(auto&x:g3){bool dom=false;for(auto&y:gg){if(y.c2>x.c2||y.c2+y.c3>x.c2+x.c3)continue;bool ok=true;for(int i=0;i<3;i++)if(y.a[i]<x.a[i])ok=false;if(ok){dom=true;break;}}if(!dom)gg.push_back(x);}g3=move(gg);cerr<<"three groups "<<g3.size()<<'\n';
 for(size_t i=0;i<g3.size();i++){
  for(size_t j=i;j<g3.size();j++)product(g3[i],g3[j]);
  for(auto [x,y,c]:v)product(Group{{x,y},c,0,0},g3[i]);
 }
 // Complete triple hypergraph on 4 indices, complements of maximal independent sets;
 // pair x four clique and pair x one quadruple blocker.
 for(int a=0;a<=Z;a++)for(int b=a;b<=Z;b++)for(int c=b;c<=Z;c++)for(int d=c;d<=Z;d++){
  int m=a*b*c+a*b*d+a*c*d+b*c*d;if(m<=Q)add({a+b,a+c,a+d,b+c,b+d,c+d},0,m);
  int pr=a*b*c*d,pair=a*b+a*c+a*d+b*c+b*d+c*d;
  if(pr<=Q)for(auto [x,y,cost]:v)if(cost+pr<=Q)product(Group{{x,y},cost,0,0},Group{{a,b,c,d},0,0,pr});
  if(pair<=Q)for(auto [x,y,cost]:v)if(cost+pair<=Q)product(Group{{x,y},cost,0,0},Group{{a+b+c,a+b+d,a+c+d,b+c+d},pair,0,0});
 }
 // 3x3 punctured product, independently valid as an eight-row obstruction.
 constexpr int M=10;
 for(int a=0;a<=M;a++)for(int b=0;b<=M;b++)for(int c=b;c<=M;c++)
 for(int d=0;d<=M;d++)for(int e=0;e<=M;e++)for(int f=e;f<=M;f++){
  int t=a*b*c+d*e*f,k=b*c*e*f;if(t+k>Q)continue;
  add({a+e,a+f,b+d,b+e,b+f,c+d,c+e,c+f},0,t,k);
 }
 // Fano plane.
 using Line=array<int,3>;using Plane=array<Line,7>;
 Plane F{{{0,1,2},{0,3,4},{0,5,6},{1,3,5},{1,4,6},{2,3,6},{2,4,5}}};
 set<Plane> planes;array<int,7> perm{0,1,2,3,4,5,6};do{Plane g=F;for(auto&l:g){for(int&i:l)i=perm[i];sort(l.begin(),l.end());}sort(g.begin(),g.end());planes.insert(g);}while(next_permutation(perm.begin(),perm.end()));assert(planes.size()==30);
 array<int,7>w{};auto rec=[&](auto&&self,int i,int lo)->void{if(i==7){for(const auto&g:planes){int c=0;vector<int>a;for(auto l:g){c+=w[l[0]]*w[l[1]]*w[l[2]];a.push_back(w[l[0]]+w[l[1]]+w[l[2]]);}add(a,0,c);}return;}for(w[i]=lo;w[i]<=7;w[i]++)self(self,i+1,w[i]);};rec(rec,0,0);
 // Pareto reduction. Exact sufficient domination.
 for(int r=2;r<=P;r++){
  auto& v=raw[r];sort(v.begin(),v.end(),[](const Prof&x,const Prof&y){if(x.c==y.c)return x.a>y.a;return x.c<y.c;});
  v.erase(unique(v.begin(),v.end(),[](const Prof&x,const Prof&y){return x.c==y.c&&x.a==y.a;}),v.end());
  auto& out=profiles[r];for(const auto& x:v){bool dom=false;for(const auto&y:out){if(!le(y.c,x.c))continue;bool good=true;for(int i=0;i<r;i++)if(y.a[i]<x.a[i]){good=false;break;}if(good){dom=true;break;}}if(!dom)out.push_back(x);}
  cerr<<"profiles "<<r<<" raw "<<generated[r]<<" unique "<<v.size()<<" pareto "<<out.size()<<'\n';vector<Prof>().swap(v);
 }
}
uint64_t code(const A&a){uint64_t x=0;for(int v:a){assert(0<=v&&v<=Z);x=x*32+v;}return x;}
struct Tests{int paircap;vector<Cap> mixed;};
unordered_map<uint64_t,Tests> cache;
const Tests& tests(const A&a){uint64_t k=code(a);auto it=cache.find(k);if(it!=cache.end())return it->second;
 int h=max(a[0]+a[1]-a[2],0),bound=a[0]*a[1]-h*h/4;Tests t{bound-1,{}};
 vector<Cap> all;for(int r=4;r<=P;r++)for(const auto& f:profiles[r]){if(f.c.c2>=bound&&f.c.c2==f.c.c4)continue;bool good=true;for(int i=0;i<r;i++)if(f.a[i]<a[i]){good=false;break;}if(!good)continue;if(f.c.c2==f.c.c4){bound=min(bound,f.c.c2);t.paircap=bound-1;}else all.push_back(f.c);}
 sort(all.begin(),all.end());all.erase(unique(all.begin(),all.end()),all.end());for(Cap c:all){if(c.c2>=bound)continue;bool dom=false;for(Cap d:t.mixed)if(le(d,c)){dom=true;break;}if(!dom)t.mixed.push_back(c);}
 return cache.emplace(k,move(t)).first->second;
}
bool blocked(const Tests&t,int n2,int n3,int n4){if(n2>t.paircap)return true;Cap b{n2,n2+n3,n2+n3+n4};for(Cap c:t.mixed)if(le(c,b))return true;return false;}
// All entries from Agent55's pinned eight-row proof. At >=59 use
// all-eight strictness plus exact static upper only where proved, or monotonic extension.
int L8[]={50,53,57,61,64,68,72,75,79,82,85,89,93,97,101,104,107,110,114,117,120,123,125,128,130,133,135,138,141,143,145,148,150,152,155,157,159,162,164,166,169,171,173,175,177,179,182,184,186,188,190};
// Compute general product lower independently for inherited q>=59.
int Dmemo[10][100];
int D(int j,int a){if(!a)return 0;if(j<2)return 10000000;int &r=Dmemo[j][a];if(r)return r;r=10000000;for(int s=2;s<=j;s++)for(int x=1;x<=(a+s-2)/(s-1);x++)r=min(r,s*(s-1)/2*x*x+D(j/s,max(0,a-(s-1)*x)));return r;}
int clique(int p,int q){int best=1000000;for(int b=0;b<=q;b++){int s=6;while(s*s<12*b+9)s++;int t=s;for(int j=4;j<=p;j++){int a=2;while(D(j,a)<=b)a++;t+=a;}best=min(best,max({2*p,(p*s+2)/3,t})-b);}return 3*q+best;}
int lower8(int q){assert(q>=8);if(q<=58)return L8[q-8];return max(L8[50]+2*(q-58),clique(8,q));}
int upper9(int q){int best=100000;for(int t=1;t<=q;t++){
 int c=0;if(t==1)c=P*q;else{__int128 num=1,den=1;for(int s=1;s<=P;s++){num*=s*(t-1);den*=s*(t-1)+1;c=max(c,int(q*(P-s+1)*(den-num)/den));}}best=min(best,P*t+c);
 }return q+best;}
// Greedy reverse prefix-tree certificate; values stay bounded.
bool reverse_kraft(const A&a,const vector<int>&b){int q=b.size(),slots=1;for(int d=1;d<=q;d++){slots*=b[d-1];for(int v:a)if(v==d)--slots;if(slots<=0)return true;if(slots>P)return false;}return false;}
int q,best;A a;long long leaves,aftercheap,hist,survivors;vector<int> winner;A wa;
array<int,Q+1>L{};
void enumerate_a(int i,int lo,int sum){
 int s=lower8(q);if(sum+(P-i)*lo+2*q>=best||s+lo>=best)return;
 if(i<P){for(int v=lo;v<=Z;v++){if(sum+(P-i)*v+2*q>=best||s+v>=best)break;a[i]=v;enumerate_a(i+1,v,sum+v);}return;}
 ++leaves;assert(s+a.back()<best);
 long long D=1;array<long long,11>w{};for(int x:a)D*=x;w[0]=D;for(int j=1;j<=P;j++)w[j]=w[j-1]/a[j-1];w[P+1]=0;
 int Bmin=2*q;if(q*w[1]>=D){for(int k=1;k<=P;k++)if(q*w[k+1]<D){Bmin=max(Bmin,k*q+int((q*w[k]-D)/(w[k]-w[k+1]))+1);break;}}
 Bmin=max(Bmin,s+a.back()-sum);Bmin=max(Bmin,L[q-1]+2-sum);
 if(sum+Bmin>=best)return;
 int h=max(a[0]+a[1]-a[2],0),bcap=a[0]*a[1]-h*h/4-1;
 if(sum+max(Bmin,3*q-bcap)>=best)return;
 ++aftercheap;const Tests&t=tests(a);bcap=min(bcap,t.paircap);if(sum+max(Bmin,3*q-bcap)>=best)return;
 array<int,P+2> c{};
 auto rec=[&](auto&&self,int sz,int left,int cost,long long W)->void{
  if(sum+cost+sz*left>=best||W>=D)return;
  if(sz>=5&&blocked(t,c[2],c[3],c[4]))return;
  if(sz==P+1){c[P+1]=left;cost+=(P+1)*left;if(sum+cost>=best||cost<Bmin||sum+cost<s+a.back()||blocked(t,c[2],c[3],c[4]))return;
   vector<int>b;b.reserve(q);for(int j=2;j<=P+1;j++)for(int h=0;h<c[j];h++)b.push_back(j);assert((int)b.size()==q);
   int part=0;for(int j=0;j<q;j++){part+=b[j];if(j+1>=8&&sum-a.back()+part<lower8(j+1))return;if(j+1>=9&&j+1<q&&sum+part<L[j+1])return;}
   ++hist;A small{};copy(b.begin(),b.begin()+P,small.begin());int n2=count(a.begin(),a.end(),2),n3=count(a.begin(),a.end(),3),n4=count(a.begin(),a.end(),4);if(blocked(tests(small),n2,n3,n4)||reverse_kraft(a,b))return;
   ++survivors;best=sum+cost;wa=a;winner=b;return;
  }
  int mx=sz==2?min(left,bcap):left;if(mx<0)return;
  for(int n=mx;n>=0;n--){if(sum+cost+n*sz+(left-n)*(sz+1)>=best)break;c[sz]=n;
    if(sz==2&&blocked(t,n,0,0))continue;
    if(sz==3&&blocked(t,c[2],n,0))continue;
    if(sz==4&&blocked(t,c[2],c[3],n))continue;
    self(self,sz+1,left-n,cost+n*sz,W+n*w[sz]);
  }c[sz]=0;
 };rec(rec,2,q,0,0);
}
int main(int argc,char**argv){int last=argc>1?stoi(argv[1]):Q;assert(9<=last&&last<=Q);generate();L[8]=lower8(9);for(q=9;q<=last;q++){
 best=min({lower8(q)+q+1,L[q-1]+P+1,upper9(q)+1});assert(best-lower8(q)<=Z+1);leaves=aftercheap=hist=survivors=0;winner.clear();enumerate_a(0,2,0);L[q]=best;cout<<q<<' '<<best<<' '<<upper9(q)<<" leaves="<<leaves<<" cheap="<<aftercheap<<" hist="<<hist<<" survivors="<<survivors<<" cache="<<cache.size();if(winner.size()){cout<<" A=";for(int x:wa)cout<<x<<',';cout<<" B=";for(int x:winner)cout<<x<<',';}cout<<endl;
 }return 0;}
