#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=__int128_t; using U=__uint128_t;
const int Q=24576*4, T=1024, ZMAX=Q*23/24, MAX=56;
const long long PWR=1LL<<48, WS=1LL<<18;
const I INF=I(1)<<120;
I ceildiv(I x,I y){assert(y>0);return x>=0?(x+y-1)/y:x/y;}
long long binom(int a,int b){if(a<b||b<0)return 0;long long r=1;for(int i=1;i<=b;i++)r=r*(a-i+1)/i;return r;}
struct Edge{int a,b;};
struct Core{
 int id,n,u,tau,type; vector<Edge> e;
 // R(z)=sum over m, j of c[m][j+6] z^(sum of long lengths in m+j).
 array<array<long long,16>,64> c{};
 void build(){int p=e.size(),B=1<<p;vector<array<long long,7>> v(B);for(int s=0;s<B;s++){
   int ds[10];iota(ds,ds+n,0);auto root=[&](int a){while(ds[a]!=a)a=ds[a];return a;};int r=0;
   for(int i=0;i<p;i++)if(s>>i&1){int a=root(e[i].a),b=root(e[i].b);if(a!=b){ds[a]=b;r++;}}
   int k=__builtin_popcount((unsigned)s)-r;assert(k<=6);
   for(int j=0;j<=k;j++)v[s][j]=(j%2?-1:1)*binom(k,j);
 }
 for(int i=0;i<p;i++)for(int s=0;s<B;s++)if(s>>i&1)for(int j=0;j<=6;j++)v[s][j]-=v[s^(1<<i)][j];
 for(int s=0;s<B;s++){int m=s>>u,nu=__builtin_popcount((unsigned)(s&((1<<u)-1)));for(int j=0;j<=6;j++)c[m][nu-j+6]+=v[s][j];}
 }
 array<long long,56> h(const array<int,6>& l,int d)const{
   array<long long,56> h{};for(int m=0;m<64;m++){int s=0;for(int i=0;i<6;i++)if(m>>i&1)s+=l[i];for(int j=-6;j<=u;j++)if(c[m][j+6]){assert(s+j>=0);assert(s+j<56);h[s+j]+=c[m][j+6];}}
   for(int k=0;k<6;k++)for(int j=1;j<56;j++)h[j]+=h[j-1];
   assert(h[0]==1&&h[1]==6&&h[2]==21-tau);for(int j=0;j<56;j++)assert(h[j]>=0&&(j<d||h[j]==0));return h;
 }
};
struct Box {array<int,6> lo,hi; int L; bool tighten(){int a=accumulate(lo.begin(),lo.end(),0),b=accumulate(hi.begin(),hi.end(),0);if(a>L||b<L)return false;for(int i=0;i<6;i++){int x=max(lo[i],L-(b-hi[i])),y=min(hi[i],L-(a-lo[i]));assert(x<=y);lo[i]=x;hi[i]=y;}return true;}
 array<int,6> middle()const {auto r=lo;int k=L-accumulate(r.begin(),r.end(),0);while(k){int i=-1;for(int j=0;j<6;j++)if(r[j]<hi[j]&&(i<0||r[j]<r[i]))i=j;assert(i>=0);r[i]++;k--;}return r;}
};
using Row=array<I,MAX>;
struct Pot{array<Row,32> f;};
struct Small {int r,L;array<int,6> lo,hi;array<Row,32> f;};
struct Counts{long long cells=0,passed=0,splitZ=0,splitL=0,supp=0,bulk=0,aff=0,join=0,point=0,fail=0;int depth=0;};
// Upper bound all endpoint dot products via exact signed subset-sum support.
// Return true only if strict negativity proved. budget exhaustion returns false.
bool support(const Small& p,Counts& cnt,int& budget){
 cnt.supp++;if(--budget<0)return false;
 int r=p.r,L=p.L,masks=1<<(r-1),sl=0,sh=0;for(int i=0;i<r;i++){sl+=p.lo[i];sh+=p.hi[i];}
 assert(sl<=L&&L<=sh);
 if(r<=2){cnt.join++;if(r==1)return p.f[0][0]<0;
 int a=max(p.lo[0],L-p.hi[1]),b=min(p.hi[0],L-p.lo[1]);for(int x=a;x<=b;x++)if(p.f[0][0]+p.f[1][x]>=0)return false;return true;}
 I independent=0,intercept=0;array<I,6> coeff{};array<int,32> alo{},ahi{};
 for(int m=0;m<masks;m++){
   int a=0,b=0;for(int i=0;i<r-1;i++)if(m>>i&1){a+=p.lo[i];b+=p.hi[i];}
   int l=max(a,L-(sh-b)),h=min(b,L-(sl-a));assert(l<=h&&l>=0&&h<MAX);alo[m]=l;ahi[m]=h;
   I mx=-INF;for(int x=l;x<=h;x++)mx=max(mx,p.f[m][x]);independent+=mx;
   I slope=h>l?(p.f[m][h]-p.f[m][l])/(h-l):0;
   I base=-INF;for(int x=l;x<=h;x++)base=max(base,p.f[m][x]-slope*x);intercept+=base;
   for(int i=0;i<r-1;i++)if(m>>i&1)coeff[i]+=slope;
 }
 if(independent<0){cnt.bulk++;return true;}
 I aff=intercept;int rem=L-sl;array<int,6> order{};iota(order.begin(),order.end(),0);
 sort(order.begin(),order.begin()+r,[&](int a,int b){return coeff[a]>coeff[b];});
 for(int i=0;i<r;i++){int a=order[i],x=min(rem,p.hi[a]-p.lo[a]);aff+=coeff[a]*(p.lo[a]+x);rem-=x;}assert(rem==0);
 if(aff<0){cnt.aff++;return true;}
 if(r==3){cnt.join++;I c=p.f[0][0];for(int x=p.lo[0];x<=p.hi[0];x++)for(int y=max(p.lo[1],L-x-p.hi[2]);y<=min(p.hi[1],L-x-p.lo[2]);y++){cnt.point++;if(c+p.f[1][x]+p.f[2][y]+p.f[3][x+y]>=0)return false;}return true;}
 // Condition on shortest feasible coordinate other than the omitted one.
 int cut=0;for(int i=1;i<r-1;i++)if(ahi[1<<i]-alo[1<<i]<ahi[1<<cut]-alo[1<<cut])cut=i;
 Small child;child.r=r-1;for(int i=0,j=0;i<r;i++)if(i!=cut){child.lo[j]=p.lo[i];child.hi[j++]=p.hi[i];}
 int m2=1<<(r-2),cs=sl-p.lo[cut],ch=sh-p.hi[cut];
 for(int x=alo[1<<cut];x<=ahi[1<<cut];x++){
   child.L=L-x;
   for(int m=0;m<m2;m++){
     int mm=(m&((1<<cut)-1))|((m>>cut)<<(cut+1));int a=0,b=0;
     for(int i=0;i<r-2;i++)if(m>>i&1){a+=child.lo[i];b+=child.hi[i];}
     int l=max(a,child.L-(ch-b)),h=min(b,child.L-(cs-a));
     assert(l<=h&&l>=0&&h+x<MAX);
     for(int s=l;s<=h;s++)child.f[m][s]=p.f[mm][s]+p.f[mm|(1<<cut)][s+x];
   }
   if(!support(child,cnt,budget))return false;
 }
 return true;
}
// All rounding is exact in signed 128-bit. W_j>=WS*z^j*(g(j)-C).
Pot potential(const Core& c,int d,int L,int a,int z,int pivot){
 array<I,56> w{};long long pl=PWR,pu=PWR;
 I den=I(T)*T*(Q-a)*(Q-a);I down=den*(PWR/WS);
 for(int j=0;j<d;j++){
   I s=I(j*T-pivot)*(j*T-pivot)+I(j-d)*T*T;
   I n=s*(Q-a)*(Q-a)-I(T)*T*Q*Q;
   w[j]=ceildiv(n*(n>=0?pu:pl),down);
   pl=(I(pl)*z)/Q;pu=ceildiv(I(pu)*z,Q);
 }
 array<I,70> V{}; // index e+6, e between -6 and 63
 for(int e=-6;e<56;e++)for(int j=max(0,e);j<d;j++)V[e+6]+=binom(j-e+5,5)*w[j];
 Pot P{};
 for(int m=0;m<32;m++)for(int s=0;s<=L;s++){
   I r=0;for(int j=-6;j<=c.u;j++){
     int e=s+j+6,ee=L-s+j+6;
     assert(e>=0&&e<70&&ee>=0&&ee<70);
     r+=c.c[m][j+6]*V[e]+c.c[m^63][j+6]*V[ee];
   }P.f[m][s]=r;
 }
 return P;
}
int getpivot(const Core& c,const Box& box,int d,int a,int b){auto h=c.h(box.middle(),d);double z=double(a+b)/(2*Q),p=1,D=0,M=0;for(int j=0;j<d;j++){D+=p*h[j];M+=p*h[j]*j;p*=z;}return int(llround(T*M/D));}
bool endpoint(const Core& c,int d,const Box& box,int a,int z,int pivot,Counts& cnt,int cap){auto P=potential(c,d,box.L,a,z,pivot);Small p;p.r=6;p.L=box.L;p.lo=box.lo;p.hi=box.hi;p.f=P.f;return support(p,cnt,cap);}
bool certify(const Core& c,int d,Box box,int a,int b,Counts& cnt,int depth=0){
 if(!box.tighten())return true;cnt.cells++;cnt.depth=max(cnt.depth,depth);
 int pivot=getpivot(c,box,d,a,b);int cap=1500; // failure is a request to subdivide, never acceptance.
 if(endpoint(c,d,box,a,a,pivot,cnt,cap)&&endpoint(c,d,box,a,b,pivot,cnt,cap)){cnt.passed++;return true;}
 int cut=0;for(int i=1;i<6;i++)if(box.hi[i]-box.lo[i]>box.hi[cut]-box.lo[cut])cut=i;
 int width=box.hi[cut]-box.lo[cut];
 // Reduce z first until interval is short. Then split length boxes to improve support/pivot.
 if(b-a>Q/128 || (width==0&&b-a>1)){
   int m=(a+b)/2;assert(a<m&&m<b);cnt.splitZ++;
   return certify(c,d,box,a,m,cnt,depth+1)&&certify(c,d,box,m,b,cnt,depth+1);
 }
 if(width>0){Box l=box,r=box;int m=(box.lo[cut]+box.hi[cut])/2;l.hi[cut]=m;r.lo[cut]=m+1;cnt.splitL++;return certify(c,d,l,a,b,cnt,depth+1)&&certify(c,d,r,a,b,cnt,depth+1);}
 cnt.fail++;cerr<<"UNRESOLVED id="<<c.id<<" d="<<d<<" z="<<a<<","<<b<<" lengths";for(int x:box.lo)cerr<<" "<<x;cerr<<"\n";return false;
}
long long count(int L){return binom(L-7,5);}
int main(int argc,char**argv){int i0=argc>1?atoi(argv[1]):0,i1=argc>2?atoi(argv[2]):10000,loL=argc>3?atoi(argv[3]):12,hiL=argc>4?atoi(argv[4]):55;
 ifstream in("templates.txt");Core c;while(in>>c.id>>c.n>>c.u>>c.tau>>c.type){c.e.resize(c.u+6);for(auto&e:c.e)in>>e.a>>e.b;if(c.id<i0||c.id>=i1)continue;c.c={};c.build();Counts total;long long profiles=0;
 for(int L=max(12,loL);L<=min(55-c.u,hiL);L++){Box box;box.L=L;box.lo.fill(2);box.hi.fill(L-10);int d=L+c.u-6;Counts cc;
   if(!certify(c,d,box,0,ZMAX,cc))return 1;
   profiles+=count(L);
   cout<<"band "<<c.id<<" "<<L<<" "<<count(L)<<" "<<cc.cells<<" "<<cc.passed<<" "<<cc.splitZ<<" "<<cc.splitL<<" "<<cc.supp<<" "<<cc.bulk<<" "<<cc.aff<<" "<<cc.join<<" "<<cc.point<<" "<<cc.depth<<endl;
   total.cells+=cc.cells;total.passed+=cc.passed;total.splitZ+=cc.splitZ;total.splitL+=cc.splitL;total.supp+=cc.supp;total.bulk+=cc.bulk;total.aff+=cc.aff;total.join+=cc.join;total.point+=cc.point;total.depth=max(total.depth,cc.depth);
 }
 cout<<"DONE "<<c.id<<" "<<profiles<<" "<<total.cells<<" "<<total.passed<<" "<<total.splitZ<<" "<<total.splitL<<" "<<total.supp<<" "<<total.bulk<<" "<<total.aff<<" "<<total.join<<" "<<total.point<<" "<<total.depth<<endl;
 }
}
