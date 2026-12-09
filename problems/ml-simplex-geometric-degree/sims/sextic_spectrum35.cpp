// Exact sextic plane support census; Agent35. Std C++17 + Boost int256_t fallback.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <omp.h>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using Mask=__uint128_t; using I=__int128_t; using W=boost::multiprecision::int256_t;
using V=array<int,3>; using P=array<int,2>;
const int D=6,MAXN=14,M=83,R=28;
int fact(int x){int f=1;while(x>1)f*=x--;return f;}
int deg(V x){return x[0]+x[1]+x[2];}
int multi(V x){for(int a:x)if(a<0)return 0;return fact(deg(x))/(fact(x[0])*fact(x[1])*fact(x[2]));}
int pc(Mask x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int low(Mask x){assert(x);uint64_t y=x;return y?__builtin_ctzll(y):64+__builtin_ctzll((uint64_t)(x>>64));}
Mask bit(int j){return Mask(1)<<j;}
struct Hash{size_t operator()(Mask x) const {return hash<uint64_t>{}((uint64_t)x)^(hash<uint64_t>{}((uint64_t)(x>>64))*0x9e3779b97f4a7c15ULL);}};
vector<V>A,B;int C[M][R],rhs[R],id[7][7][7];
constexpr int64_t SCALE=180;
int64_t caps[M];Mask rowmask[R];
// Solve rectangular integer system of independent columns. For the edge matrices
// every intermediate fits int64_t. For global matrices checked int128 products
// fall back to int256_t if necessary. Return -1 on overflow, 0 infeasible, 1 vertex.
template<class T> int elim(const int *ids,int k,const int *rows,int m){
 if(k>m)return 0;
 T a[R][MAXN+1]={};for(int i=0;i<m;i++){for(int j=0;j<k;j++)a[i][j]=C[ids[j]][rows[i]];a[i][k]=rhs[rows[i]];}
 auto subprod=[](T x,T y,T u,T v,T& z)->bool{
  if constexpr(is_same_v<T,W>){z=x*y-u*v;return true;}
  else{T p,q;return !__builtin_mul_overflow(x,y,&p)&&!__builtin_mul_overflow(u,v,&q)&&!__builtin_sub_overflow(p,q,&z);}
 };
 T last=1;
 for(int j=0;j<k;j++){
  int p=j;while(p<m&&a[p][j]==0)p++;if(p==m)return 0;
  if(p!=j){for(int z=j;z<=k;z++)swap(a[p][z],a[j][z]);}
  T pivot=a[j][j];
  for(int i=j+1;i<m;i++){
   for(int z=j+1;z<=k;z++){T t;if(!subprod(a[i][z],pivot,a[i][j],a[j][z],t))return -1;assert(t%last==0);a[i][z]=t/last;}
   a[i][j]=0;
  }last=pivot;
 }
 for(int i=k;i<m;i++)if(a[i][k]!=0)return 0;
 T num[MAXN]={};for(int i=k-1;i>=0;i--){T t;
  if(!subprod(last,a[i][k],T(0),T(0),t))return -1;
  for(int j=i+1;j<k;j++)if(!subprod(t,T(1),a[i][j],num[j],t))return -1;
  assert(t%a[i][i]==0);num[i]=t/a[i][i];if(num[i]==0||(num[i]>0)!=(last>0))return 0;
 }return 1;
}
bool vertex(Mask s){int ids[M],k=0,rows[R];iota(rows,rows+R,0);for(Mask t=s;t;t&=t-1)ids[k++]=low(t);int z=elim<I>(ids,k,rows,R);if(z<0)z=elim<W>(ids,k,rows,R);assert(z>=0);return z==1;}
// Global exact outer interval bounds. Any coefficient in selected support must be positive.
bool propagate(Mask allowed,Mask required,int64_t* lo,int64_t* hi,int sweeps){
 for(int sweep=0;sweep<sweeps;sweep++){
  bool changed=false;for(int i=0;i<R;i++){
   Mask t=allowed&rowmask[i];if(!t)return false;int64_t L=0,U=0,b=rhs[i]*SCALE;
   for(Mask a=t;a;a&=a-1){int j=low(a);L+=C[j][i]*lo[j];U+=C[j][i]*hi[j];}
   if(L>b||U<b)return false;
   for(Mask a=t;a;a&=a-1){int j=low(a),c=C[j][i];int64_t l=max(lo[j],(b-U+c*hi[j])/c),u=min(hi[j],(b-L+c*lo[j]+c-1)/c);
    if(l>u||(u==0&&(required&bit(j))))return false;
    if(l!=lo[j]||u!=hi[j])changed=true;
    lo[j]=l;hi[j]=u;
   }
  }if(!changed)break;
 }return true;
}
void initbounds(Mask s,int64_t* lo,int64_t* hi){fill(lo,lo+M,0);fill(hi,hi+M,0);for(Mask t=s;t;t&=t-1){int j=low(t);hi[j]=caps[j];}}
bool screen(Mask s){int64_t lo[M],hi[M];initbounds(s,lo,hi);return propagate(s,s,lo,hi,4);}

int cross(P a,P b,P c){return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);}
int multiplicity(const vector<P>& input){vector<P> p=input;sort(p.begin(),p.end());p.erase(unique(p.begin(),p.end()),p.end());assert(p.front()[0]==0);if(p.front()[1]==0)return 0;vector<P> h;int miny=D+1;for(auto x:p){if(x[1]>=miny)continue;miny=x[1];while(h.size()>=2&&cross(h[h.size()-2],h.back(),x)<=0)h.pop_back();h.push_back(x);if(x[1]==0)break;}assert(h.back()[1]==0);int area=0;for(int i=1;i<(int)h.size();i++)area+=h[i][0]*h[i-1][1]-h[i-1][0]*h[i][1];return area;}
int degree(Mask s){int d=0;for(Mask t=s;t;t&=t-1)d=max(d,deg(A[low(t)]));int r=d*d;for(int j=0;j<3;j++){vector<P>p;for(Mask t=s;t;t&=t-1){int i=low(t);p.push_back({A[i][j],d-deg(A[i])});}r-=multiplicity(p);}assert(r>0);return r;}
// Edge positions: 6 pure powers of variable a, 6 of b, and 15 mixed.
using Small=uint32_t;const int E=27,K=1<<E;
vector<pair<int,int>> mixed;
int edgeids[3][E];int edgerows[7];
// Exact OR-zeta edge support feasibility.
vector<uint16_t> group[64][64][16];
uint64_t edgeVertices=0;
void genvertex(vector<Small>&cover,Small s,int start,int remaining){
 if(!remaining){if(!(s&63)||!(s&(63<<6)))return;int ids[7],k=0;for(Small t=s;t;t&=t-1)ids[k++]=edgeids[0][__builtin_ctz(t)];int z=elim<int64_t>(ids,k,edgerows,7);assert(z>=0);if(z){cover[s]=s;edgeVertices++;}return;}
 for(int j=start;j<=E-remaining;j++)genvertex(cover,s|(Small(1)<<j),j+1,remaining-1);
}
Mask puremask[3][64],mixedmask[3][1<<15];
int sym[6][M];
Mask permute(Mask s,int p){Mask t=0;for(;s;s&=s-1)t|=bit(sym[p][low(s)]);return t;}
bool canonical(Mask s){for(int p=1;p<6;p++)if(permute(s,p)<s)return false;return true;}
// All pure mask triples ordered by their integer masks. Canonicalization only among ties.
bool canon_tie(Mask s,int p,int q,int r){if(p==q&&q==r)return canonical(s);if(p==q&&permute(s,2)<s)return false;if(q==r&&permute(s,1)<s)return false;return true;}
uint64_t binom(int n,int k){if(k<0||k>n)return 0;uint64_t t=1;for(int j=1;j<=k;j++)t=t*(n-j+1)/j;return t;}
int main(int argc,char**argv){
 int maxN=argc>1?atoi(argv[1]):MAXN;assert(maxN<=MAXN&&maxN>=3);
 for(int a=0;a<=D;a++)for(int b=0;b<=D-a;b++)for(int c=0;c<=D-a-b;c++){V x={a,b,c};if(deg(x)>0){id[a][b][c]=A.size();A.push_back(x);}if(deg(x)==D)B.push_back(x);}
 assert(A.size()==M&&B.size()==R);
 for(int i=0;i<R;i++){rhs[i]=multi(B[i]);for(int j=0;j<M;j++){auto x=A[j],y=B[i];C[j][i]=multi({y[0]-x[0],y[1]-x[1],y[2]-x[2]});}}
 for(int j=0;j<M;j++){caps[j]=INT64_MAX;for(int i=0;i<R;i++)if(C[j][i]){rowmask[i]|=bit(j);assert(SCALE%C[j][i]==0);caps[j]=min(caps[j],rhs[i]*SCALE/C[j][i]);}}
 int pindex=0;V p={0,1,2};do{for(int j=0;j<M;j++){V a=A[j];sym[pindex][j]=id[a[p[0]]][a[p[1]]][a[p[2]]];}pindex++;}while(next_permutation(p.begin(),p.end()));
 for(int i=1;i<D;i++)for(int j=1;j<=D-i;j++)mixed.push_back({i,j});
 assert(mixed.size()==15);
 int eidx=0;for(int a=0;a<3;a++)for(int b=a+1;b<3;b++){
  for(int j=0;j<6;j++){V v={};v[a]=j+1;edgeids[eidx][j]=id[v[0]][v[1]][v[2]];v={};v[b]=j+1;edgeids[eidx][j+6]=id[v[0]][v[1]][v[2]];}
  for(int j=0;j<15;j++){V v={};v[a]=mixed[j].first;v[b]=mixed[j].second;edgeids[eidx][j+12]=id[v[0]][v[1]][v[2]];}
  for(int s=1;s<(1<<15);s++){int j=__builtin_ctz(s);mixedmask[eidx][s]=mixedmask[eidx][s&(s-1)]|bit(edgeids[eidx][j+12]);}eidx++;
 }
 for(int a=0;a<3;a++)for(int s=1;s<64;s++){V v={};v[a]=__builtin_ctz(s)+1;puremask[a][s]=puremask[a][s&(s-1)]|bit(id[v[0]][v[1]][v[2]]);}
 int nr=0;for(int i=0;i<R;i++)if(B[i][2]==0)edgerows[nr++]=i;assert(nr==7);
 vector<Small>cover(K);for(int k=2;k<=7;k++)genvertex(cover,0,0,k);
 cout<<"edge vertices="<<edgeVertices<<"\n"<<flush;
 for(int i=0;i<E;i++){int b=1<<i;for(int a=0;a<K;a+=2*b)for(int j=0;j<b;j++)cover[a+b+j]|=cover[a+j];}
 uint64_t edgeCount=0;int minc[64][64];for(auto& x:minc)fill(begin(x),end(x),99);
 for(int s=1;s<K;s++)if(cover[s]==(Small)s){int p=s&63,q=(s>>6)&63,u=s>>12,k=__builtin_popcount(u);if(__builtin_popcount((unsigned)s)>maxN-1)continue;group[p][q][k].push_back(u);minc[p][q]=min(minc[p][q],k);edgeCount++;}
 cout<<"edge feasible supports="<<edgeCount<<"\n"<<flush;vector<Small>().swap(cover);
 uint64_t triples[MAXN+1]={},all[MAXN+1]={};
 for(int p=1;p<64;p++)for(int q=p;q<64;q++)for(int r=q;r<64;r++){
  int k0=__builtin_popcount((unsigned)p)+__builtin_popcount((unsigned)q)+__builtin_popcount((unsigned)r);
  for(int a=minc[p][q];k0+a+minc[p][r]+minc[q][r]<=maxN;a++)if(!group[p][q][a].empty())
   for(int b=minc[p][r];k0+a+b+minc[q][r]<=maxN;b++)if(!group[p][r][b].empty())
    for(int c=minc[q][r];k0+a+b+c<=maxN;c++)if(!group[q][r][c].empty()){
     uint64_t n=(uint64_t)group[p][q][a].size()*group[p][r][b].size()*group[q][r][c].size();triples[k0+a+b+c]+=n;for(int j=k0+a+b+c;j<=maxN;j++)all[j]+=n*binom(20,j-k0-a-b-c);
    }
 }
 for(int k=3;k<=maxN;k++)cout<<"N="<<k<<" raw edge triples="<<triples[k]<<" raw supports="<<all[k]<<"\n";
 cout<<flush;
 if(argc>2)return 0;
 Mask inner=0;for(int j=0;j<M;j++)if(A[j][0]&&A[j][1]&&A[j][2])inner|=bit(j);assert(pc(inner)==20);
 vector<Mask> candidates[MAXN+1];
 struct Local{vector<Mask> cand[MAXN+1];uint64_t processed=0,outerPassed=0;};
 vector<Local> locals(omp_get_max_threads());
 auto do_boundary=[&](Mask v,int k0,int p,int q,int r,Local& loc){
  loc.processed++;if(k0==maxN){if(canon_tie(v,p,q,r)&&screen(v))loc.cand[k0].push_back(v);return;}
  int64_t lo[M],hi[M];initbounds(v|inner,lo,hi);if(!propagate(v|inner,v,lo,hi,4))return;
  Mask must=0,optional=0;for(Mask t=inner;t;t&=t-1){int j=low(t);if(lo[j]>0)must|=bit(j);else if(hi[j]>0)optional|=bit(j);}
  int budget=maxN-k0-pc(must);if(budget<0)return;loc.outerPassed++;
  Mask base=v|must;
  auto rec=[&](auto&&self,Mask s,Mask remaining,int depth)->void{
   int k=pc(s);if(canon_tie(s,p,q,r)){
    int64_t l[M],h[M];copy(lo,lo+M,l);copy(hi,hi+M,h);for(Mask t=optional&~s;t;t&=t-1)h[low(t)]=0;
    if(propagate(s,s,l,h,4))loc.cand[k].push_back(s);
   }
   if(depth>0)for(Mask t=remaining;t;t&=t-1)self(self,s|bit(low(t)),t&(t-1),depth-1);
  };
  rec(rec,base,optional,budget);
 };
 vector<V> tasks;for(int p=1;p<64;p++)for(int q=p;q<64;q++)for(int r=q;r<64;r++)if(__builtin_popcount((unsigned)p)+__builtin_popcount((unsigned)q)+__builtin_popcount((unsigned)r)+minc[p][q]+minc[p][r]+minc[q][r]<=maxN)tasks.push_back({p,q,r});
 cout<<"boundary tasks="<<tasks.size()<<" threads="<<locals.size()<<"\n"<<flush;
 #pragma omp parallel for schedule(dynamic,1)
 for(size_t ti=0;ti<tasks.size();ti++){
   auto[p,q,r]=tasks[ti];auto&loc=locals[omp_get_thread_num()];
   int k0=__builtin_popcount((unsigned)p)+__builtin_popcount((unsigned)q)+__builtin_popcount((unsigned)r);
   Mask pv=puremask[0][p]|puremask[1][q]|puremask[2][r];
   for(int a=minc[p][q];k0+a+minc[p][r]+minc[q][r]<=maxN;a++)if(!group[p][q][a].empty())
    for(int b=minc[p][r];k0+a+b+minc[q][r]<=maxN;b++)if(!group[p][r][b].empty())
     for(int c=minc[q][r];k0+a+b+c<=maxN;c++)if(!group[q][r][c].empty()){
      for(auto x:group[p][q][a])for(auto y:group[p][r][b])for(auto z:group[q][r][c]){
       Mask v=pv|mixedmask[0][x]|mixedmask[1][y]|mixedmask[2][z];do_boundary(v,k0+a+b+c,p,q,r,loc);
      }
     }
 }
 uint64_t processed=0,outerPassed=0;
 for(auto&loc:locals){processed+=loc.processed;outerPassed+=loc.outerPassed;}
 for(int k=3;k<=maxN;k++){size_t n=0;for(auto&loc:locals)n+=loc.cand[k].size();candidates[k].reserve(n);for(auto&loc:locals){candidates[k].insert(candidates[k].end(),loc.cand[k].begin(),loc.cand[k].end());vector<Mask>().swap(loc.cand[k]);}}
 cout<<"boundary complete processed="<<processed<<" outerPassed="<<outerPassed<<"\n"<<flush;
 unordered_set<Mask,Hash> vertices;vector<Mask> bycol[M];map<pair<int,int>,uint64_t> count;map<int,int> best;map<int,Mask> witness;
 for(int k=3;k<=maxN;k++){
  auto&C=candidates[k];sort(C.begin(),C.end());assert(adjacent_find(C.begin(),C.end())==C.end());uint64_t vc=0,feas=0;
  vector<uint8_t> good(C.size());
  #pragma omp parallel for schedule(dynamic,256)
  for(size_t i=0;i<C.size();i++)good[i]=vertex(C[i]);
  for(size_t i=0;i<C.size();i++)if(good[i]){Mask s=C[i];vc++;for(int p=0;p<6;p++){Mask t=permute(s,p);if(vertices.insert(t).second)for(Mask u=t;u;u&=u-1)bycol[low(u)].push_back(t);}}
  #pragma omp parallel for schedule(dynamic,256)
  for(size_t i=0;i<C.size();i++)if(!good[i]){
    Mask s=C[i],covered=0;while(covered!=s){int bestj=-1;for(Mask t=s&~covered;t;t&=t-1){int j=low(t);if(bestj<0||bycol[j].size()<bycol[bestj].size())bestj=j;}
     Mask found=0;for(Mask t:bycol[bestj])if((t&s)==t){found=t;break;}if(!found)break;covered|=found;
    }good[i]=(covered==s);
  }
  for(size_t i=0;i<C.size();i++)if(good[i]){Mask s=C[i];int orbit=0;Mask imgs[6];for(int p=0;p<6;p++){Mask t=permute(s,p);if(find(imgs,imgs+orbit,t)==imgs+orbit)imgs[orbit++]=t;}
    feas+=orbit;int n=k-1,g=degree(s);count[{n,g}]+=orbit;if(g>best[n]){best[n]=g;witness[n]=s;}
  }
  cout<<"N="<<k<<" canonical candidates="<<C.size()<<" canonical vertices="<<vc<<" labeled feasible="<<feas<<" max="<<best[k-1]<<"\n"<<flush;
 }
 cout<<"total labeled vertices="<<vertices.size()<<"\n";
 for(auto[n,g]:best){cout<<"n="<<n<<" max="<<g<<" degree:count";for(auto[key,num]:count)if(key.first==n)cout<<" "<<key.second<<":"<<num;cout<<" witness=";for(Mask t=witness[n];t;t&=t-1){auto a=A[low(t)];cout<<a[0]<<a[1]<<a[2]<<",";}cout<<"\n";}
}
