// Exact full-degree bordered central minors for A=0 q-SGS.
// g++ -O3 -std=c++17 bordered-final-gap-agent18.cpp -lgmpxx -lgmp -o verify
// ./verify border 12 ; ./verify prefix 8
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Z=mpz_class;
using Mat=vector<vector<Z>>;
// Evaluate the exact entry formula, or a q-coefficient l1 majorant.
Mat entries(int N,const Z&q,const Z&B,bool majorant,vector<Z>* W=nullptr){
 int deg=4*N*N+4*N+4;vector<Z> pw(deg+1),H(N+1),G(N+1);pw[0]=H[0]=G[0]=1;
 for(int i=1;i<=deg;i++)pw[i]=pw[i-1]*q;
 auto diff=[&](int h)->Z{return majorant?Z(h?2:0):Z(pw[h]-1);};
 for(int h=1;h<=N;h++){H[h]=H[h-1]*pw[h-1]*diff(h);G[h]=G[h-1]*(1+B*diff(h-1));}
 Mat Q(N+1,vector<Z>(N+1));Q[0][0]=1;
 for(int u=1;u<=N;u++){Q[u][0]=1;for(int l=1;l<=u;l++)Q[u][l]=Q[u-1][l]+pw[u-l]*Q[u-1][l-1];}
 vector<Z> bp(N+1);bp[0]=1;for(int i=1;i<=N;i++)bp[i]=bp[i-1]*B;
 if(W){W->resize(N+1);for(int h=0;h<=N;h++)(*W)[h]=H[h]*G[h];}
 Mat K(N+1,vector<Z>(N+1));
 for(int u=0;u<=N;u++)for(int l=0;l<=u;l++){
  assert(G[u]%G[l]==0);Z base=Q[u][l]*bp[l]*pw[l*(l-1)/2]*(G[u]/G[l]);
  for(int h=0;h<=min(l,u-l);h++){
   Z wh=base*Q[l][h]*Q[u-l][h]*H[h];
   for(int t=0;t<=l;t++){
    int v=u-h+t;if(v<u||v>N)continue;
    K[u][v]+=wh*Q[l][t]*pw[(u-h)*(l-t)];
   }
  }
 }
 for(int u=1;u<=N;u++)for(int v=u+1;v<=N;v++)if(K[u][v]!=0){
  assert(G[v]%G[u]==0&&H[v]%H[u]==0);
  K[v][u]=K[u][v]*(G[v]/G[u])*(H[v]/H[u]);
 }
 return K;
}
// All polynomial coefficients in q,B fit signed radix digits. Recover every
// digit in O(length) via GMP's limb export, then shift q=1+r exactly.
struct Check {unsigned long w;int D,DB;long long coeffs=0,shifts=0,fast=0; Z base,half;Check(unsigned long width,int d,int db):w(width),D(d),DB(db),base(Z(1)<<w),half(Z(1)<<(w-1)){}
 bool positive(const Z&z){
  if(z==0)return true;
  if(z<0)return false;size_t len=0,limbs=(mpz_sizeinbase(z.get_mpz_t(),2)+63)/64,chunk=w/64;
  vector<uint64_t> a(limbs+chunk+1,0);mpz_export(a.data(),&len,-1,8,0,0,z.get_mpz_t());
  size_t groups=(len+chunk-1)/chunk;int carry=0;Z c;vector<Z> p; p.reserve(D+1);
  auto verify=[&](){
   while(!p.empty()&&p.back()==0)p.pop_back();coeffs+=p.size();
   // Horner-style Taylor shift: first check if unshifted coefficients
   // are all nonnegative; otherwise peel one r coefficient at a time.
   for(size_t lo=0;lo<p.size();lo++){
    bool ok=true;for(size_t i=lo;i<p.size();i++)if(p[i]<0){ok=false;break;}
    if(ok){fast++;p.clear();return true;}
    for(size_t i=p.size()-1;i>lo;i--)p[i-1]+=p[i];shifts++;
    if(p[lo]<0){cerr<<"negative r coefficient degree "<<lo<<"\n";return false;}
   }p.clear();return true;
  };
  for(size_t i=0;i<groups;i++){
   mpz_import(c.get_mpz_t(),chunk,-1,8,0,0,a.data()+i*chunk);c+=carry;if(c>=half){c-=base;carry=1;}else carry=0;p.push_back(c);
   if(p.size()==size_t(D+1)&&!verify()){cerr<<"B degree "<<i/(D+1)<<"\n";return false;}
  }
  if(carry)p.push_back(1);
  if(groups+(carry?1:0)>size_t(DB+1)*(D+1)){cerr<<"degree bound exceeded\n";return false;}
  if(!p.empty()&&!verify()){cerr<<"B degree "<<groups/(D+1)<<"\n";return false;}return true;
 }
};
int border_main(int argc,char**argv){
 int M=argc>1?stoi(argv[1]):8;assert(M>=4&&M<=16);int N=2*M-4;
 // A row u has B degree <=u and q degree <=(3u^2-u)/2.
 // Bounds cover all target minors with leading prefix and one extra row.
 auto d=[](int u){return (3*u*u-u)/2;};int D=d(N),DB=N;
 for(int u=0;u<=M-2;u++){D+=d(u);DB+=u;}
 Mat l1=entries(N,1,1,true);vector<Z> mx(N+1);for(int u=0;u<=N;u++)mx[u]=*max_element(l1[u].begin(),l1[u].end());
 Z bound=1;for(int m=4;m<=M;m++)for(int u=m;u<=2*m-4;u++){
  Z b=mx[u];for(int i=0;i<=m-2;i++)b*=mx[i];for(int i=2;i<=m;i++)b*=i;bound=max(bound,b);
 }
 unsigned long w=mpz_sizeinbase(bound.get_mpz_t(),2)+2;w=(w+63)/64*64;
 Z q=Z(1)<<w,B=Z(1)<<(w*(D+1));cerr<<"M="<<M<<" N="<<N<<" D="<<D<<" DB="<<DB<<" width="<<w<<"\n";
 auto start=chrono::steady_clock::now();vector<Z> W;Mat A=entries(N,q,B,false,&W);cerr<<"entries prepared "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" sec\n";
 Z prev=1;Check check(w,D,DB);long long count=0;
 // K is symmetrizable. We use only upper targets but retain all trailing
 // entries in Bareiss, avoiding any division by a signed polynomial.
 for(int k=0;k<=M-2;k++){
  Z pivot=A[k][k];assert(pivot!=0);
  vector<Z> low(N+1);for(int i=k+1;i<=N;i++){if(A[k][i]!=0){assert(W[i]%W[k]==0);low[i]=A[k][i]*(W[i]/W[k]);}}
  for(int i=k+1;i<=N;i++)for(int j=i;j<=N;j++){
   Z numerator=pivot*A[i][j]-low[i]*A[k][j];
   // Exactness is the fraction-free determinantal identity.
   mpz_divexact(A[i][j].get_mpz_t(),numerator.get_mpz_t(),prev.get_mpz_t());
  }
  prev=pivot;int m=k+2;if(m<4)continue;long long old=count;
  for(int u=m;u<=2*m-4;u++)for(int v=u;v<=2*m-4;v++){
   if(!check.positive(A[u][v])){cerr<<"FAIL m="<<m<<" u="<<u<<" v="<<v<<"\n";return 1;}count++;
  }
  cout<<"PASS order "<<m<<" cases="<<count-old<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" sec"<<endl;
 }
 cout<<"PASS all "<<count<<" bordered minors, recovered q,B positions="<<check.coeffs<<" Taylor peel steps="<<check.shifts<<" nonnegative suffixes="<<check.fast<<endl;
 return 0;
}
int prefix_main(int argc,char**argv){
 int N=argc>1?stoi(argv[1]):7;assert(N>=1&&N<=10);int D=0,DB=0;
 for(int u=1;u<=N;u++){D+=(3*u*u-u)/2;DB+=u;}
 Mat l1=entries(N,1,1,true);Z bound=1;
 for(int u=1;u<=N;u++){bound*=*max_element(l1[u].begin(),l1[u].end());bound*=u;}
 unsigned long w=mpz_sizeinbase(bound.get_mpz_t(),2)+2;w=(w+63)/64*64;
 Z q=Z(1)<<w,B=Z(1)<<(w*(D+1));cerr<<"N="<<N<<" D="<<D<<" DB="<<DB<<" width="<<w<<"\n";
 auto start=chrono::steady_clock::now();Mat K=entries(N,q,B,false);cerr<<"entries prepared "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" sec\n";
 vector<vector<int>> masks(N+1);for(int m=0;m<(1<<N);m++)masks[__builtin_popcount((unsigned)m)].push_back(m);
 vector<int> ix(1<<N);for(auto&vs:masks)for(size_t i=0;i<vs.size();i++)ix[vs[i]]=i;
 vector<Z> prev(1,Z(1));Check check(w,D,DB);long long count=0,zeros=0;
 for(int m=1;m<=N;m++){
  const auto& list=masks[m];const int L=list.size(),LP=masks[m-1].size();vector<Z> curr(L*L);long long old=count,oldz=zeros;
  for(int i=0;i<L;i++){
   int I=list[i],u=32-__builtin_clz((unsigned)I),Ip=I^(1<<(u-1));
   for(int j=0;j<L;j++){
    int J=list[j];Z& z=curr[i*L+j];int a=I,b=J;bool feasible=true;
    for(int k=0;k<m;k++){int x=__builtin_ctz((unsigned)a)+1,y=__builtin_ctz((unsigned)b)+1;
     if(K[x][y]==0){feasible=false;break;}a&=a-1;b&=b-1;}
    if(feasible){int rank=m;
     for(int bits=J;bits;bits^=1<<(31-__builtin_clz((unsigned)bits))){
      int v=32-__builtin_clz((unsigned)bits),Jp=J^(1<<(v-1));const Z& p=prev[ix[Ip]*LP+ix[Jp]];
      if(K[u][v]!=0&&p!=0){if((m+rank)&1)mpz_submul(z.get_mpz_t(),K[u][v].get_mpz_t(),p.get_mpz_t());else mpz_addmul(z.get_mpz_t(),K[u][v].get_mpz_t(),p.get_mpz_t());}rank--;
     }
    }
    if(z==0)zeros++;
    else if(!check.positive(z)){cerr<<"FAIL order="<<m<<" I="<<I<<" J="<<J<<"\n";return 1;}
    count++;
   }
  }
  prev.swap(curr);cout<<"PASS order "<<m<<" cases="<<count-old<<" zero="<<zeros-oldz<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" sec"<<endl;
 }
 cout<<"PASS all "<<count<<" minors, zero="<<zeros<<" recovered q,B positions="<<check.coeffs<<" Taylor peel steps="<<check.shifts<<" nonnegative suffixes="<<check.fast<<endl;
 return 0;
}
int main(int argc,char**argv){
 if(argc!=3){cerr<<"usage: verify border M | prefix N\n";return 2;}
 string mode=argv[1];if(mode=="border")return border_main(argc-1,argv+1);
 if(mode=="prefix")return prefix_main(argc-1,argv+1);
 return 2;
}
