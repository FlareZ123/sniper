#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <chrono>
#include <cstdlib>
using Z=mpz_class;using V=std::vector<Z>;
const int MX=250;
Z C[MX][MX],F[MX];const Z ZERO=0;
static const Z& ch(int n,int k){return n<0||k<0||k>n?ZERO:C[n][k];}
static void init(){F[0]=1;for(int n=0;n<MX;n++){C[n][0]=C[n][n]=1;if(n)F[n]=F[n-1]*n;for(int k=1;k<n;k++)C[n][k]=C[n-1][k-1]+C[n-1][k];}}
// H* coefficients from the exact 3x3 Kreweras determinant and finite differences.
static V poly3(int s,int b,int t,int o1,int o2){
 int mu[3]={t-o2+b-o1,t-o2,0},l[3]={mu[0]+s,mu[1]+b,t},n=s+b+t;
 int height=0,D[3][3],K[3][3];for(int i=0;i<3;i++)for(int j=0;j<3;j++){D[i][j]=l[i]-mu[j];K[i][j]=D[i][j]-i+j;}for(int i=0;i<3;i++)for(int j=i;j<3;j++)if(D[j][i]>0)height=std::max(height,D[j][i]+j-i);int d=n-height;assert(d>=0);
 V E(d+1),H(d+1);Z a,b0,c,d0,e,f,g,h,i0,x,y,z;
 for(int m=0;m<=d;m++){
  const Z &a=ch(m+D[0][0],K[0][0]), &b0=ch(m+D[0][1],K[0][1]), &c=ch(m+D[0][2],K[0][2]);
  const Z &d0=ch(m+D[1][0],K[1][0]), &e=ch(m+D[1][1],K[1][1]), &f=ch(m+D[1][2],K[1][2]);
  const Z &g=ch(m+D[2][0],K[2][0]), &h=ch(m+D[2][1],K[2][1]), &i0=ch(m+D[2][2],K[2][2]);
  x=e*i0-f*h;y=d0*i0-f*g;z=d0*h-e*g;
  E[m]=a*x-b0*y+c*z;assert(E[m]>0);
 }
 for(int k=0;k<=d;k++){for(int j=0;j<=k;j++){if(j%2)mpz_submul(H[k].get_mpz_t(),E[k-j].get_mpz_t(),C[n+1][j].get_mpz_t());else mpz_addmul(H[k].get_mpz_t(),E[k-j].get_mpz_t(),C[n+1][j].get_mpz_t());}assert(H[k]>=0);}
 assert(H[0]==1);while(H.back()==0)H.pop_back();return H;
}
static int var(const V&b){int p=0,k=0;for(auto&z:b){int s=sgn(z);if(s){k+=(p&&s!=p);p=s;}}return k;}
static void compress(V&b){unsigned long t=1000000000;for(auto&z:b)if(z!=0){t=std::min(t,mpz_scan1(z.get_mpz_t(),0));if(!t)return;}if(t&&t!=1000000000)for(auto&z:b)mpz_tdiv_q_2exp(z.get_mpz_t(),z.get_mpz_t(),t);}
// All coefficients are scaled Bernstein coefficients.  A deficit is an exact
// upper-bound certificate; leaves with variation <=1 give exact root counts.
// Return 1=all roots in (0,1), 0=deficit, -1=unresolved budget.
static int split(V b,int v,int depth,int&sp){if(v<=1)return 1;if(depth>=48||sp>=3000)return -1;++sp;int d=b.size()-1;V l(d+1),r(d+1);mpz_mul_2exp(l[0].get_mpz_t(),b[0].get_mpz_t(),d);mpz_mul_2exp(r[d].get_mpz_t(),b[d].get_mpz_t(),d);for(int k=1;k<=d;k++){for(int j=0;j<=d-k;j++)b[j]+=b[j+1];mpz_mul_2exp(l[k].get_mpz_t(),b[0].get_mpz_t(),d-k);mpz_mul_2exp(r[d-k].get_mpz_t(),b[d-k].get_mpz_t(),d-k);}int mult=0;for(int i=d;i>=0&&l[i]==0;i--)mult++;assert(mult<d+1);int vl=var(l),vr=var(r);assert(vl+vr+mult<=v);if(vl+vr+mult<v)return 0;int x=1,y=1;if(vl>1){compress(l);x=split(std::move(l),vl,depth+1,sp);if(x==0)return 0;}if(vr>1){compress(r);y=split(std::move(r),vr,depth+1,sp);if(y==0)return 0;}return x==1&&y==1?1:-1;}
static int bernstein(const V&H,int&sp){int d=H.size()-1;V B(d+1);for(int i=0;i<=d;i++){B[i]=F[i]*F[d-i]*H[i];if(i%2)B[i]=-B[i];}int v=var(B);if(v<d)return 0;compress(B);return split(std::move(B),v,0,sp);}
// Independent exact Sturm fallback with primitive signed pseudo-remainders.
static void trim(V&p){while(!p.empty()&&p.back()==0)p.pop_back();}
static void primitive(V&p){Z g=0;for(auto&v:p){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),v.get_mpz_t());if(g==1)return;}if(g>1)for(auto&v:p)mpz_divexact(v.get_mpz_t(),v.get_mpz_t(),g.get_mpz_t());}
static V negrem(V a,const V&b){const Z lc=b.back(),L=abs(lc);int s=sgn(lc);while(a.size()>=b.size()){int k=a.size()-b.size();Z v=s*a.back();for(auto&z:a)z*=L;for(size_t i=0;i<b.size();i++)mpz_submul(a[k+i].get_mpz_t(),v.get_mpz_t(),b[i].get_mpz_t());trim(a);if(!a.empty())primitive(a);}for(auto&z:a)z=-z;return a;}
static int negroots(V a){int degree=a.size()-1;if(!degree)return 0;V b(degree);for(int i=1;i<=degree;i++)b[i-1]=a[i]*i;primitive(a);primitive(b);int vm=0,v0=0,pm=0,p0=0;auto record=[&](const V&x){int m=(x.size()%2?1:-1)*sgn(x.back()),z=sgn(x[0]);if(m){vm+=(pm&&pm!=m);pm=m;}if(z){v0+=(p0&&p0!=z);p0=z;}};record(a);record(b);while(true){V r=negrem(a,b);if(r.empty())break;record(r);a=std::move(b);b=std::move(r);}int d=vm-v0;if(b.size()>1)d+=negroots(b);return d;}
static void bad(int N,int s,int b,int t,int o1,int o2,const V&H,int sp){std::cout<<"BAD n="<<N<<" rows="<<s<<","<<b<<","<<t<<" overlaps="<<o1<<","<<o2<<" degree="<<H.size()-1<<" roots="<<negroots(H)<<" splits="<<sp<<"\nH=";for(auto&h:H)std::cout<<h<<",";std::cout<<std::endl;}
int main(int argc,char**argv){assert(argc==4||argc==5);init();int N=atoi(argv[1]),slo=atoi(argv[2]),shi=atoi(argv[3]),shard=argc==5?atoi(argv[4]):0;long cnt=0,nonreal=0,fall=0;long long splits=0;int maxsp=0;auto begin=std::chrono::steady_clock::now();for(int s=slo;s<=shi;s++)for(int t=1;t<=s&&s+t<N;t++){int b=N-s-t;if(b<1)continue;for(int o1=1;o1<=std::min(s,b);o1++)for(int o2=1;o2<=std::min(t,b);o2++){if(s==t&&o1<o2)continue;V H=poly3(s,b,t,o1,o2);int sp=0,r=bernstein(H,sp);++cnt;splits+=sp;maxsp=std::max(maxsp,sp);if(r==-1){++fall;r=negroots(H)==(int)H.size()-1;}if(r==0){++nonreal;bad(N,s,b,t,o1,o2,H,sp);}}}std::cout<<"DONE N="<<N<<" s="<<slo<<".."<<shi<<" count="<<cnt<<" nonreal="<<nonreal<<" fallback="<<fall<<" splits="<<splits<<" maxsplit="<<maxsp<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;}
