#include <array>
#include <vector>
#include <string>
#include <fstream>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <omp.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using U=uint64_t;using W=__uint128_t;using boost::multiprecision::cpp_int;
struct R{U a=0,b=0,c=0;R()=default;R(int64_t x):a(x),b(x<0?~U(0):0),c(b){};R&operator+=(const R&x){W s=W(a)+x.a;a=s;s=W(b)+x.b+(s>>64);b=s;c+=x.c+(s>>64);return *this;}R operator-()const{R z;z.a=0-a;z.b=~b+(z.a==0);z.c=~c+(z.a==0&&z.b==0);return z;}R operator*(int64_t x)const{bool neg=x<0;U m=neg?U(0)-U(x):U(x);R z;W p=W(a)*m;z.a=p;p=W(b)*m+(p>>64);z.b=p;z.c=c*m+(p>>64);return neg?-z:z;}};
R operator+(R x,const R&y){return x+=y;}
constexpr int MAX=64,Z=65,OFF=32;
struct F{int m=0,d=0,first=0,c[2]={},a[MAX]={};};
struct Local{int f=0,z=0,w=0,zw=0;};
vector<string>A;vector<int>sizes;vector<F>fs;vector<vector<Local>>table;int N,n,G,NF;U states;
int idx(int t,int x,int y){assert(abs(x)<=OFF&&abs(y)<=OFF);return (t*Z+x+OFF)*Z+y+OFF;}
void prep(){int row=0;bool used[MAX]={};for(int m:sizes){F f;f.m=m;f.first=row;for(int j=0;j<n;j++){f.a[j]=A[row][j]=='+'?1:-1;bool diff=false;for(int k=1;k<m;k++)diff|=A[row+k][j]!=A[row][j];if(diff){assert(f.d<2&&!used[j]);used[j]=true;f.c[f.d++]=j;}}assert(m<=3);fs.push_back(f);row+=m;}assert(row==n&&sizes.back()==1);G=fs.size();for(int j=0;j<n;j++)if(!used[j]){F f;f.d=1;f.c[0]=j;fs.push_back(f);}NF=fs.size();states=1;for(int g=0;g<G-1;g++)states*=sizes[g]+1;table.resize(G);for(int g=0;g<G;g++){auto&f=fs[g];auto&T=table[g];T.resize((f.m+1)*Z*Z);for(int t=0;t<=f.m;t++)for(int x=-OFF;x<=OFF;x++)for(int y=-OFF;y<=OFF;y++){auto&v=T[idx(t,x,y)];for(int mask=0;mask<(1<<f.m);mask++)if(__builtin_popcount((unsigned)mask)==t){int q[2]={x,y},b=0;for(int k=0;k<f.m;k++){int ep=mask>>k&1?-1:1;b+=ep*(A[f.first+k][n]=='+'?1:-1);for(int j=0;j<f.d;j++){int actual=A[f.first+k][f.c[j]]=='+'?1:-1;q[j]+=ep*(actual-f.a[f.c[j]])/2;}}int f0=1,f1=0;for(int j=0;j<f.d;j++){int e=A[n][f.c[j]]=='+'?1:-1;f1=f1*q[j]+f0*e;f0*=q[j];}v.f+=f0;v.z+=f1;v.w+=b*f0;v.zw+=b*f1;}}}}
R compute(U lo,U hi){R total;auto start=chrono::steady_clock::now();
#pragma omp parallel
{int tid=omp_get_thread_num(),nt=omp_get_num_threads();U beg=lo+(hi-lo)*tid/nt,end=lo+(hi-lo)*(tid+1)/nt;R accum;int ts[MAX]={},q[MAX]={};U k=beg;int sign=1;for(int g=0;g<G;g++){ts[g]=g==G-1?0:k%(sizes[g]+1);if(g<G-1)k/=sizes[g]+1;sign*=ts[g]%2?-1:1;for(int j=0;j<n;j++)q[j]+=(sizes[g]-2*ts[g])*fs[g].a[j];}for(int j=0;j<n;j++){assert(q[j]%2==0);q[j]/=2;}Local a[MAX];int zeros[MAX],non[MAX];U live=0,report=(end-beg)/10+1;
for(U s=beg;s<end;s++){
 int zc=0,nc=0;for(int h=G;h<NF;h++){int j=fs[h].c[0];a[h]={q[j],A[n][j]=='+'?1:-1,0,0};if(q[j])non[nc++]=h;else zeros[zc++]=h;}
 if(zc<=1){
  for(int g=0;g<G;g++){auto&f=fs[g];int x=f.d?q[f.c[0]]:0,y=f.d==2?q[f.c[1]]:0;a[g]=table[g][idx(ts[g],x,y)];if(a[g].f)non[nc++]=g;else zeros[zc++]=g;}
  if(zc<=2){live++;R val;
   if(zc==2){auto u=a[zeros[0]],v=a[zeros[1]];int64_t c=int64_t(u.z)*v.w+int64_t(u.w)*v.z;if(c){val=R(c);for(int j=0;j<nc;j++)val=val*a[non[j]].f;}}
   else if(zc==1){auto u=a[zeros[0]];R p(1),pz,pw;for(int j=0;j<nc;j++){auto v=a[non[j]];if(u.w)pz=pz*v.f+p*v.z;if(u.z)pw=pw*v.f+p*v.w;p=p*v.f;}val=p*u.zw+pz*u.w+pw*u.z;}
   else {R p(1),pz,pw,pzw;for(int j=0;j<nc;j++){auto v=a[non[j]];pzw=pzw*v.f+pz*v.w+pw*v.z+p*v.zw;pz=pz*v.f+p*v.z;pw=pw*v.f+p*v.w;p=p*v.f;}val=pzw+p*(A[n][n]=='+'?2:-2);}
   accum+=sign==1?val:-val;
  }
 }
 for(int g=0;g<G-1;g++){auto&f=fs[g];if(ts[g]<sizes[g]){ts[g]++;sign=-sign;for(int j=0;j<n;j++)q[j]-=f.a[j];break;}else{ts[g]=0;if(sizes[g]%2)sign=-sign;for(int j=0;j<n;j++)q[j]+=sizes[g]*f.a[j];}}
 if((s-beg)%report==0&&tid==0)cerr<<"progress "<<s-beg<<"/"<<end-beg<<" live="<<live<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
#pragma omp critical
{total+=accum;cerr<<"thread "<<tid<<" live="<<live<<" interval="<<beg<<":"<<end<<"\n";}}
 cerr<<"done seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" states="<<hi-lo<<"\n";return total;}
int main(int argc,char**argv){assert(argc>=3);ifstream f(argv[1]);string s;while(f>>s)A.push_back(s);N=A.size();n=N-1;assert(n%2==0&&N<MAX);for(auto&s:A)assert(s.size()==N);if(N==45){sizes.insert(sizes.end(),8,3);sizes.insert(sizes.end(),9,2);sizes.insert(sizes.end(),2,1);}else{for(int i=0;i<n;i++)sizes.push_back(1);}prep();U lim=stoull(argv[2]);if(!lim)lim=states;cerr<<"N="<<N<<" groups="<<G<<" factors="<<NF<<" states="<<states<<" running="<<lim<<"\n";R r=compute(0,lim);cout<<"residue="<<r.c<<":"<<r.b<<":"<<r.a<<"\n";cpp_int p=(cpp_int(r.c)<<128)+(cpp_int(r.b)<<64)+r.a;if(r.c>>63)p-=cpp_int(1)<<192;cout<<"signed="<<p<<"\n";}
