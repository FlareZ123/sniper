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
constexpr U P1=(1ULL<<50)-27,P2=(1ULL<<50)-35,MASK=(1ULL<<50)-1;
template<U C>inline U red(W x){x=(x&MASK)+C*(x>>50);x=(x&MASK)+C*(x>>50);x=(x&MASK)+C*(x>>50);U y=x;return y>=((1ULL<<50)-C)?y-((1ULL<<50)-C):y;}
struct R{U a=0,b=0;R()=default;R(int64_t x){if(x>=0){a=red<27>(U(x));b=red<35>(U(x));}else{a=red<27>(U(0)-U(x));b=red<35>(U(0)-U(x));if(a)a=P1-a;if(b)b=P2-b;}};R(U x,U y):a(x),b(y){};R&operator+=(const R&x){a+=x.a;if(a>=P1)a-=P1;b+=x.b;if(b>=P2)b-=P2;return *this;}R operator-()const{return R(a?P1-a:0,b?P2-b:0);}R operator*(const R&x)const{return R(red<27>(W(a)*x.a),red<35>(W(b)*x.b));}R operator*(int64_t x)const{return *this*R(x);}R&rawadd(const R&x){a+=x.a;b+=x.b;return *this;}void reduce(){a=red<27>(a);b=red<35>(b);}};
R operator+(R x,const R&y){return x+=y;}R operator-(R x,const R&y){return x+=-y;}
U invmod(U a,U p){int64_t t=0,nt=1;U r=p,nr=a;while(nr){U q=r/nr,tmp=r-q*nr;r=nr;nr=tmp;int64_t z=t-int64_t(q)*nt;t=nt;nt=z;}assert(r==1);return t<0?t+p:t;}
R inverse(int a){R x(a);R z(invmod(x.a,P1),invmod(x.b,P2));assert((x*z).a==1&&(x*z).b==1);return z;}
constexpr int MAX=64,Z=65,OFF=32;
struct F{int m=0,d=0,first=0,c[2]={},a[MAX]={},extra=0;};
struct Local{int a[8]={};R l[8];};
vector<string>A;vector<int>sizes;vector<F>fs;vector<vector<Local>>table;int N,n,G,NF;U states;
void logs(Local&v){if(!v.a[0])return;R inv=inverse(v.a[0]),q[8];for(int i=1;i<8;i++)q[i]=inv*v.a[i];v.l[1]=q[1];v.l[2]=q[2];v.l[4]=q[4];v.l[3]=q[3]-q[1]*q[2];v.l[5]=q[5]-q[1]*q[4];v.l[6]=q[6]-q[2]*q[4];v.l[7]=q[7]-q[1]*q[6]-q[2]*q[5]-q[4]*q[3]+q[1]*q[2]*q[4]*2;}
int idx(int t,int x,int y){assert(abs(x)<=OFF&&abs(y)<=OFF);return (t*Z+x+OFF)*Z+y+OFF;}
int sg(int i,int j){return A[i][j]=='+'?1:-1;}
void prep(){int row=0;bool used[MAX]={};for(int m:sizes){F f;f.m=m;f.first=row;f.extra=sg(row,n+1);for(int i=1;i<m;i++)assert(sg(row+i,n+1)==f.extra);for(int j=0;j<n;j++){f.a[j]=sg(row,j);bool diff=false;for(int k=1;k<m;k++)diff|=sg(row+k,j)!=f.a[j];if(diff){assert(f.d<2&&!used[j]);used[j]=true;f.c[f.d++]=j;}}assert(m<=3);fs.push_back(f);row+=m;}assert(row==n&&sizes.back()==1);G=fs.size();for(int j=0;j<n;j++)if(!used[j]){F f;f.d=1;f.c[0]=j;fs.push_back(f);}F ex;ex.d=1;ex.c[0]=n+1;fs.push_back(ex);NF=fs.size();states=1;for(int g=0;g<G-1;g++)states*=sizes[g]+1;table.resize(G);for(int g=0;g<G;g++){auto&f=fs[g];auto&T=table[g];T.resize((f.m+1)*Z*Z);for(int t=0;t<=f.m;t++)for(int x=-OFF;x<=OFF;x++)for(int y=-OFF;y<=OFF;y++){auto&v=T[idx(t,x,y)];for(int mask=0;mask<(1<<f.m);mask++)if(__builtin_popcount((unsigned)mask)==t){int q[2]={x,y},b=0;for(int k=0;k<f.m;k++){int ep=mask>>k&1?-1:1;b+=ep*sg(f.first+k,n);for(int j=0;j<f.d;j++)q[j]+=ep*(sg(f.first+k,f.c[j])-f.a[f.c[j]])/2;}int p[4]={1,0,0,0};for(int j=0;j<f.d;j++){int u=sg(n,f.c[j]),v=sg(n+1,f.c[j]);p[3]=p[3]*q[j]+p[1]*v+p[2]*u;p[1]=p[1]*q[j]+p[0]*u;p[2]=p[2]*q[j]+p[0]*v;p[0]*=q[j];}for(int m=0;m<4;m++){v.a[m]+=p[m];v.a[m|4]+=b*p[m];}}logs(v);}}}
Local normtab[MAX][Z];
void normals(){for(int h=G;h<NF;h++){int j=fs[h].c[0];for(int q=-OFF;q<=OFF;q++){auto&v=normtab[h][q+OFF];v.a[0]=q;v.a[1]=sg(n,j);v.a[2]=sg(n+1,j);logs(v);}}}
R compute(U hi){R total;auto start=chrono::steady_clock::now();
#pragma omp parallel
{int tid=omp_get_thread_num(),nt=omp_get_num_threads();U beg=hi*tid/nt,end=hi*(tid+1)/nt;R accum;int ts[MAX]={},q[MAX]={};U k=beg;int sign=1,extra=0;for(int g=0;g<G;g++){ts[g]=g==G-1?0:k%(sizes[g]+1);if(g<G-1)k/=sizes[g]+1;sign*=ts[g]%2?-1:1;extra+=(sizes[g]-2*ts[g])*fs[g].extra;for(int j=0;j<n;j++)q[j]+=(sizes[g]-2*ts[g])*fs[g].a[j];}for(int j=0;j<n;j++){assert(q[j]%2==0);q[j]/=2;}assert(extra%2==0);q[n+1]=extra/2;const Local*a[MAX];int zeros[MAX],non[MAX];U live=0,report=(end-beg)/10+1;
for(U s=beg;s<end;s++){
 int zc=0,nc=0;for(int h=G;h<NF;h++){int j=fs[h].c[0];a[h]=&normtab[h][q[j]+OFF];if(q[j])non[nc++]=h;else zeros[zc++]=h;}
 if(zc<=2){for(int g=0;g<G;g++){auto&f=fs[g];int x=f.d?q[f.c[0]]:0,y=f.d==2?q[f.c[1]]:0;a[g]=&table[g][idx(ts[g],x,y)];if(a[g]->a[0])non[nc++]=g;else zeros[zc++]=g;}
  if(zc<=3){live++;int64_t z[8]={1,0,0,0,0,0,0,0};for(int t=0;t<zc;t++){int64_t w[8]={};const int*f=a[zeros[t]]->a;for(int m=0;m<8;m++)if(z[m])for(int j=0;j<8;j++)if(!(m&j)&&f[j])w[m|j]+=z[m]*f[j];copy(w,w+8,z);}bool useful=false;for(int m=0;m<8;m++)useful|=z[m]!=0;if(useful){int deg=3-zc;int64_t chunk=1;R prod(1),L[8];for(int j=0;j<nc;j++){int h=non[j];const auto&v=*a[h];if(chunk>(1LL<<49)||chunk<-(1LL<<49)){prod=prod*chunk;chunk=1;}chunk*=v.a[0];if(deg>=1){L[1].rawadd(v.l[1]);L[2].rawadd(v.l[2]);if(h<G)L[4].rawadd(v.l[4]);}if(deg>=2){L[3].rawadd(v.l[3]);if(h<G){L[5].rawadd(v.l[5]);L[6].rawadd(v.l[6]);}}if(deg>=3&&h<G)L[7].rawadd(v.l[7]);}prod=prod*chunk;for(int m=1;m<8;m++)L[m].reduce();R p[8];p[0]=R(1);if(deg>=1){p[1]=L[1];p[2]=L[2];p[4]=L[4];}if(deg>=2){p[3]=L[3]+L[1]*L[2];p[5]=L[5]+L[1]*L[4];p[6]=L[6]+L[2]*L[4];}if(deg>=3)p[7]=L[7]+L[1]*L[6]+L[2]*L[5]+L[4]*L[3]+L[1]*L[2]*L[4];R val;for(int m=0;m<8;m++)if(z[m])val+=p[7^m]*z[m];for(int mask=1;mask<=2;mask++)for(int m=mask;;m=(m-1)&mask){if(z[m])val+=p[mask^m]*(2*z[m]*sg(mask==1?n+1:n,n));if(!m)break;}val=val*prod;accum+=sign==1?val:-val;}}
 }
 for(int g=0;g<G-1;g++){auto&f=fs[g];if(ts[g]<sizes[g]){ts[g]++;sign=-sign;q[n+1]-=f.extra;for(int j=0;j<n;j++)q[j]-=f.a[j];break;}else{ts[g]=0;if(sizes[g]%2)sign=-sign;q[n+1]+=sizes[g]*f.extra;for(int j=0;j<n;j++)q[j]+=sizes[g]*f.a[j];}}
 if((s-beg)%report==0&&tid==0)cerr<<"progress "<<s-beg<<"/"<<end-beg<<" live="<<live<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
#pragma omp critical
{total+=accum;cerr<<"thread "<<tid<<" live="<<live<<" interval="<<beg<<":"<<end<<"\n";}}
 cerr<<"done seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" states="<<hi<<"\n";return total;}
int main(int argc,char**argv){assert(argc>=3);ifstream f(argv[1]);string s;while(f>>s)A.push_back(s);N=A.size();n=N-2;assert(n%2==0&&N<MAX);for(auto&s:A)assert(s.size()==N);if(N==46){sizes.insert(sizes.end(),8,3);sizes.insert(sizes.end(),9,2);sizes.insert(sizes.end(),2,1);}else{for(int i=0;i<n;i++)sizes.push_back(1);}prep();normals();U lim=stoull(argv[2]);if(!lim)lim=states;cerr<<"N="<<N<<" groups="<<G<<" factors="<<NF<<" states="<<states<<" running="<<lim<<"\n";R r=compute(lim);cout<<"residues mod "<<P1<<","<<P2<<" = "<<r.a<<","<<r.b<<"\n";}
