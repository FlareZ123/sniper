#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <omp.h>
#include <chrono>
using namespace std;
constexpr int Q=6561,M=6560,W=(Q+63)/64;
using A8=array<int,8>;
using Bits=array<uint64_t,W>;
int p3[9]={1,3,9,27,81,243,729,2187,6561};
int digs[Q][8],lg[Q],ex[2*M],na[Q],at[81][81],dt[81][81];
int add(int a,int b){return at[a%81][b%81]+81*at[a/81][b/81];}
int neg(int a){return na[a];}
int sub(int a,int b){return add(a,neg(b));}
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
int inv(int a){assert(a);return ex[M-lg[a]];}
int pw(int a,int n){if(n==0)return 1;if(!a)return 0;return ex[(int)((1LL*lg[a]*n)%M)];}
int dot(int a,int b){return (dt[a%81][b%81]+dt[a/81][b/81])%3;}
int xtimes(int a){int top=digs[a][7];int z=0;for(int j=1;j<8;j++)z+=digs[a][j-1]*p3[j];return add(z,top+((2*top)%3)*27);}
struct Span {A8 piv{};int rank=0;bool insert(int a){for(int j=7;j>=0;j--){int c=digs[a][j];if(!c)continue;if(!piv[j]){piv[j]=(c==1?a:neg(a));rank++;return true;}a=sub(a,c==1?piv[j]:neg(piv[j]));}return false;}
 vector<int> elems()const{vector<int> s{0};for(int p:piv)if(p){size_t n=s.size();s.reserve(3*n);for(size_t i=0;i<n;i++)s.push_back(add(s[i],p));for(size_t i=0;i<n;i++)s.push_back(add(s[i],neg(p)));}return s;}
 array<int,2> perp2()const{assert(rank==6);array<int,2>a{};int n=0;for(int k=0;k<8;k++)if(!piv[k]){int e=0;int b[8]{};for(int j=0;j<8;j++){if(!piv[j])b[j]=(j==k);else{int v=0;for(int i=0;i<j;i++)v+=b[i]*digs[piv[j]][i];b[j]=(3-v%3)%3;}e+=b[j]*p3[j];}a[n++]=e;}assert(n==2);return a;}
};
int scal[Q][3];
struct Dir{array<int,5> c;int last,weight,x,ix;};
vector<Dir> dirs[6];vector<int> reps;
int sc(int a,int c){return scal[a][c];}
int lin(const array<int,5>&v,const array<int,5>&c,int n){int s=0;for(int i=0;i<n;i++)if(c[i])s=add(s,sc(v[i],c[i]));return s;}
void prep_dirs(int r,array<int,5>&x){for(int i=0;i<5;i++)x[i]=pw(r,i);for(int n:{3,4,5}){dirs[n].clear();for(int k=0;k<5;k++)if(k<n){Dir d{};d.c[k]=1;d.last=k;d.weight=1;d.x=x[k];d.ix=inv(d.x);dirs[n].push_back(d);}for(int i=1;i<p3[n];i++){int t=i,first=0;Dir d{};for(int j=0;j<n;j++){d.c[j]=t%3;t/=3;if(d.c[j]){if(!first)first=d.c[j];d.last=j;d.weight++;}}if(first==1&&d.weight>1){d.x=lin(x,d.c,n);assert(d.x);d.ix=inv(d.x);dirs[n].push_back(d);}}stable_sort(dirs[n].begin(),dirs[n].end(),[](auto a,auto b){return a.weight<b.weight;});assert((int)dirs[n].size()==(p3[n]-1)/2);}}
struct Core {Span span;int slope;};
Core core(const array<int,5>&x,const array<int,5>&y,int n,int r,const Dir& d){Core c;c.slope=mul(lin(y,d.c,n),d.ix);for(int i=0;i<n;i++)if(i!=d.last){int h=sub(y[i],mul(c.slope,x[i]));c.span.insert(h);c.span.insert(mul(r,h));}return c;}
Bits eqmask[Q][3];Bits full;int trans[4][Q],lambda[4],ilambda[4];
void init(){for(int a=0;a<Q;a++){int t=a;for(int j=0;j<8;j++){digs[a][j]=t%3;t/=3;na[a]+=((3-digs[a][j])%3)*p3[j];}}for(int a=0;a<81;a++)for(int b=0;b<81;b++){for(int j=0;j<4;j++){at[a][b]+=((digs[a][j]+digs[b][j])%3)*p3[j];dt[a][b]+=digs[a][j]*digs[b][j];}dt[a][b]%=3;}fill(lg,lg+Q,-1);int v=1;for(int i=0;i<M;i++){assert(v&&lg[v]<0);lg[v]=i;ex[i]=ex[i+M]=v;v=xtimes(v);}assert(v==1);for(int a=1;a<Q;a++)assert(lg[a]>=0);for(int a=0;a<Q;a++){scal[a][1]=a;scal[a][2]=neg(a);full[a/64]|=1ULL<<(a%64);}
 for(int l=0;l<Q;l++)for(int a=0;a<Q;a++)eqmask[l][dot(l,a)][a/64]|=1ULL<<(a%64);
 vector<bool>vis(Q);int covered=0;for(int r=0;r<Q;r++)if(pw(r,81)!=r&&!vis[r]){reps.push_back(r);vector<int>todo{r};vis[r]=true;for(size_t i=0;i<todo.size();i++){int t=todo[i];for(int u:{add(t,1),inv(t),sc(t,2),pw(t,3)}){assert(pw(u,81)!=u);if(!vis[u]){vis[u]=true;todo.push_back(u);}}}covered+=todo.size();}assert(covered==6480&&reps.size()==38);}
void setup(int r){lambda[0]=1;lambda[1]=r;lambda[2]=add(1,r);lambda[3]=add(1,neg(r));for(int j=0;j<4;j++){ilambda[j]=inv(lambda[j]);for(int l=0;l<Q;l++){int v=0;for(int k=0;k<8;k++)v+=dot(l,mul(lambda[j],p3[k]))*p3[k];trans[j][l]=v;}}}
void erase_small(Bits& b,const Core& c,int xnext){int shift=mul(c.slope,xnext);for(int w:c.span.elems())for(int k=0;k<4;k++){int a=add(shift,mul(ilambda[k],w));b[a/64]&=~(1ULL<<(a%64));}}
int filter(Bits& b,const Core& c,int xnext){int shift=mul(c.slope,xnext);auto e=c.span.perp2();const uint64_t *a[4],*d[4];for(int k=0;k<4;k++){int l1=trans[k][e[0]],l2=trans[k][e[1]];a[k]=eqmask[l1][dot(l1,shift)].data();d[k]=eqmask[l2][dot(l2,shift)].data();}int n=0;for(int j=0;j<W;j++){uint64_t z=b[j];z&=~((a[0][j]&d[0][j])|(a[1][j]&d[1][j])|(a[2][j]&d[2][j])|(a[3][j]&d[3][j]));b[j]=z;n+=__builtin_popcountll(z);}return n;}
bool extend(const Core& c,int y,int x,int r){Span s=c.span;int h=sub(y,mul(c.slope,x));s.insert(h);s.insert(mul(r,h));return s.rank==c.span.rank+2;}
struct Stats{uint64_t cores3=0,f3visit=0,split3=0,cores4=0,f4after=0,fullcore=0,good=0,maskcalls=0;Stats&operator+=(const Stats&b){cores3+=b.cores3;f3visit+=b.f3visit;split3+=b.split3;cores4+=b.cores4;f4after+=b.f4after;fullcore+=b.fullcore;good+=b.good;maskcalls+=b.maskcalls;return *this;}};
int main(int argc,char**argv){init();int ri=argc>1?stoi(argv[1]):0,start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):Q;assert(0<=ri&&ri<(int)reps.size()&&0<=start&&start<=end&&end<=Q);int r=reps[ri];array<int,5>x{};prep_dirs(r,x);setup(r);cout<<"ratio index="<<ri<<" r="<<r<<" start="<<start<<" end="<<end<<endl;vector<Stats>stats(end-start);auto tm=chrono::steady_clock::now();
#pragma omp parallel for schedule(dynamic)
 for(int b=start;b<end;b++){auto &st=stats[b-start];array<int,5>y{0,1,b,0,0};Span H;for(int h:{1,b,sub(mul(r,b),x[2])}){H.insert(h);H.insert(mul(r,h));}if(H.rank!=6)continue;st.cores3++;Bits mask=full;for(auto&d:dirs[3]){Core c=core(x,y,3,r,d);assert(c.span.rank==4);erase_small(mask,c,x[3]);}
 for(int j=0;j<W;j++)for(uint64_t z=mask[j];z;z&=z-1){int c=64*j+__builtin_ctzll(z);assert(c<Q);st.f3visit++;y[3]=c;
 Span d3;for(int h:{1,sub(b,r),sub(c,mul(r,b))}){d3.insert(h);d3.insert(mul(r,h));}if(d3.rank!=6)continue;st.split3++;
 bool good=true;array<Core,40> ws;array<bool,40> cached{};for(int k=0;k<40;k++)if(dirs[4][k].last==3){ws[k]=core(x,y,4,r,dirs[4][k]);cached[k]=true;if(ws[k].span.rank!=6){good=false;break;}}if(!good)continue;st.cores4++;
 auto get=[&](int k)->Core&{if(!cached[k]){ws[k]=core(x,y,4,r,dirs[4][k]);assert(ws[k].span.rank==6);cached[k]=true;}return ws[k];};Bits m4=full;int k=0,n=Q;for(;k<40&&n>8;k++){n=filter(m4,get(k),x[4]);st.maskcalls++;}st.f4after+=n;if(!n)continue;
 for(int j2=0;j2<W;j2++)for(uint64_t z2=m4[j2];z2;z2&=z2-1){int d=64*j2+__builtin_ctzll(z2);assert(d<Q);bool ok=true;for(int l=k;l<40;l++)if(!extend(get(l),d,x[4],r)){ok=false;break;}if(!ok)continue;st.fullcore++;y[4]=d;int bad=-1,badrank=8;for(auto &u:dirs[5])if(u.last==4){int rank=core(x,y,5,r,u).span.rank;if(rank!=8){ok=false;badrank=rank;bad=0;for(int j=0;j<5;j++)bad+=u.c[j]*p3[j];break;}}if(ok)st.good++;
#pragma omp critical
 {cout<<"FINALIST "<<ri<<" "<<r<<" "<<b<<" "<<c<<" "<<d<<" "<<bad<<" "<<badrank<<endl;}}
 }
 }
 Stats s;for(auto &x:stats)s+=x;cout<<"TOTAL cores3="<<s.cores3<<" f3visit="<<s.f3visit<<" split3="<<s.split3<<" cores4="<<s.cores4<<" f4after="<<s.f4after<<" fullcore="<<s.fullcore<<" good="<<s.good<<" maskcalls="<<s.maskcalls<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-tm).count()<<endl;
}
