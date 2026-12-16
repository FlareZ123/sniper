// Exact sufficient ordinary sum-choice obstructions, 8 <= q <= 69.
// This is an obstruction census, not an exhaustive choosability test.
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
constexpr int P=8,Z=30,Q=69;
using A=array<int,P>;
struct Cap{int c2,c3,c4;bool operator<(const Cap&o)const{return tie(c2,c3,c4)<tie(o.c2,o.c3,o.c4);}bool operator==(const Cap&o)const{return tie(c2,c3,c4)==tie(o.c2,o.c3,o.c4);}};
bool le(Cap a,Cap b){return a.c2<=b.c2&&a.c3<=b.c3&&a.c4<=b.c4;}
struct Prof{A a{};Cap c;};
array<vector<Prof>,9> raw,profiles;
long long generated[9]{};
void add(vector<int> a,int c2,int c3=0,int c4=0){
 if(c2+c3+c4>Q||a.empty()||a.size()>P)return;
 sort(a.begin(),a.end());if(a[0]<2)return;
 A b{};for(size_t i=0;i<a.size();i++)b[i]=min(a[i],Z);
 raw[a.size()].push_back({b,{c2,c2+c3,c2+c3+c4}});++generated[a.size()];
}
struct Pair{int x,y,c;};
vector<Pair> pairs(){vector<Pair> out{{0,Z,0}};for(int x=1;x<=Z;x++)for(int y=x;y<=Z;y++)if(x*y<=Q)out.push_back({x,y,x*y});return out;}
void generate(){
 auto v=pairs();
 // Two and three binary pairs: the A palettes are all choices of one block per pair.
 for(size_t i=0;i<v.size();i++)for(size_t j=i;j<v.size();j++){
  auto [x,y,c]=v[i];auto [u,w,d]=v[j];if(c+d>Q)continue;
  vector<int> s={x+u,x+w,y+u,y+w};add(s,c+d);
  for(size_t k=j;k<v.size();k++){auto [h,l,e]=v[k];if(c+d+e>Q)continue;vector<int> t;for(int a:s){t.push_back(a+h);t.push_back(a+l);}add(t,c+d+e);}
 }
 // Binary pair and a triangle of pair blockers; binary pair and a single triple edge.
 for(int u=0;u<=Z;u++)for(int v0=u;v0<=Z;v0++)for(int w=v0;w<=Z;w++){
  int tri=u*v0+u*w+v0*w,prod=u*v0*w;
  if(tri>Q&&prod>Q)continue;
  for(auto [x,y,c]:v){if(c+tri<=Q)add({x+u+v0,x+u+w,x+v0+w,y+u+v0,y+u+w,y+v0+w},c+tri);if(c+prod<=Q)add({x+u,x+v0,x+w,y+u,y+v0,y+w},c,prod);}
 }
 // Complete triple hypergraph on 4 indices, complements of maximal independent sets.
 for(int a=0;a<=Z;a++)for(int b=a;b<=Z;b++)for(int c=b;c<=Z;c++)for(int d=c;d<=Z;d++){
  int m=a*b*c+a*b*d+a*c*d+b*c*d;if(m<=Q)add({a+b,a+c,a+d,b+c,b+d,c+d},0,m);
  // Binary pair times one quadruple edge.  All eight A palettes are x+one of four.
  int prod=a*b*c*d;if(prod<=Q)for(auto [x,y,cost]:v)if(cost+prod<=Q)add({x+a,x+b,x+c,x+d,y+a,y+b,y+c,y+d},cost,0,prod);
 }
 // 3x3 product missing (0,0): two triple blockers and a cross quadruple blocker.
 constexpr int M=8;
 for(int a=0;a<=M;a++)for(int b=0;b<=M;b++)for(int c=b;c<=M;c++)
 for(int d=0;d<=M;d++)for(int e=0;e<=M;e++)for(int f=e;f<=M;f++){
  int t=a*b*c+d*e*f,k=b*c*e*f;if(t+k>Q)continue;
  add({a+e,a+f,b+d,b+e,b+f,c+d,c+e,c+f},0,t,k);
 }
 // Fano plane: all 30 distinct line systems on 7 labeled points, sorted weights 0..6.
 using Line=array<int,3>;using Plane=array<Line,7>;
 Plane F{{{0,1,2},{0,3,4},{0,5,6},{1,3,5},{1,4,6},{2,3,6},{2,4,5}}};
 set<Plane> planes;array<int,7> perm{0,1,2,3,4,5,6};do{Plane g=F;for(auto&l:g){for(int&i:l)i=perm[i];sort(l.begin(),l.end());}sort(g.begin(),g.end());planes.insert(g);}while(next_permutation(perm.begin(),perm.end()));assert(planes.size()==30);
 array<int,7>w{};auto rec=[&](auto&&self,int i,int lo)->void{if(i==7){for(const auto&g:planes){int c=0;vector<int>a;for(auto l:g){c+=w[l[0]]*w[l[1]]*w[l[2]];a.push_back(w[l[0]]+w[l[1]]+w[l[2]]);}add(a,0,c);}return;}for(w[i]=lo;w[i]<=6;w[i]++)self(self,i+1,w[i]);};rec(rec,0,0);
 // Pareto reduction.  A previous entry dominates if its costs are no greater
 // and all its sorted palettes are at least as large.  Exact, no numerical tests.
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
int L7[]={41,44,48,51,54,58,62,66,69,72,75,78,82,86,89,92,95,98,101,103,106,108,110,113,115,117,120,122,124,127,129,131,133,135,137,140,142,144};
int lower7(int q){assert(q>=7);if(q<=44)return L7[q-7];int best=10000;for(int t=1;t<=q;t++)best=min(best,7*t+8*q/t);return q+best+1;}
int upper8(int q){int best=100000;for(int t=1;t<=q;t++){
 int c=0;if(t==1)c=8*q;else{__int128 num=1,den=1;for(int s=1;s<=P;s++){num*=s*(t-1);den*=s*(t-1)+1;c=max(c,int(q*(P-s+1)*(den-num)/den));}}best=min(best,P*t+c);
 }return q+best;}
// Greedy reverse prefix-tree certificate.  Once more than P unblocked
// prefixes remain, at most P further opposite lists cannot exhaust them.
bool reverse_kraft(const A&a,const vector<int>&b){int q=b.size(),slots=1;for(int d=1;d<=q;d++){slots*=b[d-1];for(int v:a)if(v==d)--slots;if(slots<=0)return true;if(slots>P)return false;}return false;}
int q,best;A a;long long leaves,aftercheap,hist,survivors;vector<int> winner;A wa;
array<int,Q+1>L{};
void enumerate_a(int i,int lo,int sum){
 int s=lower7(q);if(sum+(P-i)*lo+2*q>=best||s+lo>=best)return;
 if(i<P){for(int v=lo;v<=Z;v++){if(sum+(P-i)*v+2*q>=best||s+v>=best)break;a[i]=v;enumerate_a(i+1,v,sum+v);}return;}
 ++leaves;assert(s+a.back()<best);
 long long D=1;array<long long,10>w{};for(int x:a)D*=x;w[0]=D;for(int j=1;j<=P;j++)w[j]=w[j-1]/a[j-1];w[9]=0;
 int Bmin=2*q;if(q*w[1]>=D){for(int k=1;k<=P;k++)if(q*w[k+1]<D){Bmin=max(Bmin,k*q+int((q*w[k]-D)/(w[k]-w[k+1]))+1);break;}}
 Bmin=max(Bmin,s+a.back()-sum);Bmin=max(Bmin,L[q-1]+2-sum);
 if(sum+Bmin>=best)return;
 int h=max(a[0]+a[1]-a[2],0),bcap=a[0]*a[1]-h*h/4-1;
 if(sum+max(Bmin,3*q-bcap)>=best)return;
 ++aftercheap;const Tests&t=tests(a);bcap=min(bcap,t.paircap);if(sum+max(Bmin,3*q-bcap)>=best)return;
 array<int,10> c{};
 auto rec=[&](auto&&self,int sz,int left,int cost,long long W)->void{
  if(sum+cost+sz*left>=best||W>=D)return;
  if(sz>=5&&blocked(t,c[2],c[3],c[4]))return;
  if(sz==9){c[9]=left;cost+=9*left;if(sum+cost>=best||cost<Bmin||sum+cost<s+a.back()||blocked(t,c[2],c[3],c[4]))return;
   vector<int>b;b.reserve(q);for(int j=2;j<=9;j++)for(int h=0;h<c[j];h++)b.push_back(j);assert((int)b.size()==q);
   int part=0;for(int j=0;j<q;j++){part+=b[j];if(j+1>=7&&sum-a.back()+part<lower7(j+1))return;if(j+1>=7&&j+1<q&&sum+part<L[j+1])return;}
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
int main(int argc,char**argv){int last=argc>1?stoi(argv[1]):Q;assert(8<=last&&last<=Q);generate();L[7]=lower7(8);for(q=8;q<=last;q++){
 best=min({lower7(q)+q+1,L[q-1]+9,upper8(q)+1});assert(best-lower7(q)<=Z+1);leaves=aftercheap=hist=survivors=0;winner.clear();enumerate_a(0,2,0);L[q]=best;cout<<q<<' '<<best<<' '<<upper8(q)<<" leaves="<<leaves<<" cheap="<<aftercheap<<" hist="<<hist<<" survivors="<<survivors<<" cache="<<cache.size();if(winner.size()){cout<<" A=";for(int x:wa)cout<<x<<',';cout<<" B=";for(int x:winner)cout<<x<<',';}cout<<endl;
 }return 0;}
