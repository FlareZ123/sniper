// Exact rolling-diagonal scalar recurrence, Agent 108.
// g++ -O3 -std=c++17 rolling_scalar108.cpp -lgmpxx -lgmp -o rolling108
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std; using Z=mpz_class; using V=vector<Z>; using Layer=vector<V>;
Layer layer(int L){Layer z(L+1);for(int a=0;a<=L;a++)z[a].resize(a/2+1);return z;}
struct Diag{int s=-1;Layer u;};
Z dfact(int n){Z z=1;for(int j=1;j<=n;j++)z*=2*j-1;return z;}
int main(int argc,char**argv){
 int N=argc>1?atoi(argv[1]):40;assert(N>=1);bool verbose=argc>2;auto start=chrono::steady_clock::now();
 Z bound=0;for(int s=0;2*s<=N+1;s++){Z v=dfact(N+1-2*s);for(int i=0;i<s;i++)v*=2*(N+1);bound=max(bound,v);}
 bound*=Z(N+2)*(N+2);int beta=mpz_sizeinbase(bound.get_mpz_t(),2)+2;Z mask=(Z(1)<<beta)-1;
 vector<V>P(N),T(N+1);T[0]={Z(1)};Z zero=0,one=1;
 auto getT=[&](int n,int m)->const Z&{if(n==0)return one;if(m<=0)return zero;return T[n][min(n,m)];};
 auto getP=[&](int a,int k)->const Z&{if(a<2*k||a<0)return zero;return P[a][k];};
 auto decode=[&](const Z& z,int n){V a(n+1);for(int e=0;e<=n;e++)a[e]=(z>>(beta*e))&mask;assert((z>>(beta*(n+1)))==0);return a;};
 vector<array<Diag,2>> U(N+1);Layer K=layer(0),S;K[0][0]=1;Z total=1;bool ok=true;
 uint64_t cutoff_lc_bad=0,cutoff_tp2_bad=0,strata_lc_bad=0,strata_tp2_bad=0;
 int first_n=0,first_m=0,first_k=0;
 for(int L=1;L<=N;L++){
  if(L<=N-2){
   Layer nextK=layer(L);
   for(int a=0;a<=L;a++)for(int r=0;2*r<=a;r++){
    int c=L-a,x=a-2*r;Z& z=nextK[a][r];if(x+2*(c+r)>N-1)continue;if(!c){z=(r==0);continue;}
    z=K[a][r]<<beta;if(c>=2)z+=(c-1)*S[a][r];if(r)z+=S[a-2][r-1];
   }
   int A=L-1;P[A].resize(A/2+1);for(int k=0;2*k<=A;k++)P[A][k]=getP(A-1,k)+nextK[A][k];
   // S at total length l=L-1; U's previous diagonal is l-2.
   int l=L-1;Layer nextS=layer(l);
   for(int x=0;x<=l;x++){
    int p=(l-x)%2,s=(l-x-p)/2;Diag& old=U[x][p];assert(old.s==s-1);
    Layer nw(s+1);
    for(int r=0;r<=s;r++){
     int j=s-r,a=x+2*r,b=2*j+p;if(x+2*(b+r+1)>N-1)continue;
     auto& v=nw[r];v.resize(s+1);v[0]=K[a][r];
     for(int k=1;k<=s;k++){if(r)v[k]+=old.u[r-1][k-1];if(j)v[k]+=(b-1)*old.u[r][k-1];}
     Z& z=nextS[a][r];z=nextK[a][r];for(int k=0;k<=s&&2*k<=l-1;k++)z+=v[k]*getP(l-1,k);
    }
    old.s=s;old.u=move(nw);
   }
   K.swap(nextK);S.swap(nextS);
  }else if(L==N-1){U.clear();K.clear();S.clear();}
  int n=L;T[n].resize(n+1);Z pref=0,second=0;
  for(int m=1;m<=n;m++){
   pref+=getT(n-1,m);if(m<=n-1)second+=(n-2+m)*(getT(n-1,m)-getT(n-1,m-1));
   Z z=(pref<<beta)+second,factor=1;
   for(int r=0;2*r<=n-2-m;r++){if(r)factor*=n-2+m-2*r;z+=(n-2+m)*factor*getP(n-2-m,r)*getT(n-2-2*r,m);}
   T[n][m]=move(z);
  }
  V prev(n+1),prevd(n+1);
  for(int m=1;m<=n;m++){
   V a=decode(T[n][m],n),d(n+1);for(int k=0;k<=n;k++){d[k]=a[k]-prev[k];assert(d[k]>=0);}
   for(int k=1;k<n;k++){
    cutoff_lc_bad+=a[k]*a[k]<a[k-1]*a[k+1];strata_lc_bad+=d[k]*d[k]<d[k-1]*d[k+1];
    if(m>1){
     cutoff_tp2_bad+=prev[k]*a[k+1]<prev[k+1]*a[k];
     if(prevd[k]*d[k+1]<prevd[k+1]*d[k]){
      strata_tp2_bad++;
      if(!first_n){first_n=n;first_m=m-1;first_k=k;cout<<"STRATUM-WITNESS "<<n<<" "<<m-1<<" "<<k<<" "<<prevd[k]<<" "<<prevd[k+1]<<" "<<d[k]<<" "<<d[k+1]<<"\n";}
     }
    }
   }
   prev=move(a);prevd=move(d);
  }
  V a=move(prev);Z sum=0;for(auto&v:a)sum+=v;total*=2*n-1;assert(sum==total);assert(a[0]==0&&a[n]>0);
  bool down=false,unimodal=true,lc=true;int mode=1;for(int k=1;k<n;k++){if(a[k+1]<a[k])down=true;else if(a[k+1]>a[k]){if(down)unimodal=false;mode=k+1;}}
  for(int k=1;k<n;k++)if(a[k]*a[k]<a[k-1]*a[k+1])lc=false;ok&=unimodal;
  cout<<(unimodal?"PASS":"FAIL")<<" n "<<n<<" mode "<<mode<<" LC "<<lc<<" bits "<<mpz_sizeinbase(a[mode].get_mpz_t(),2)<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
  if(verbose){cout<<"ROW "<<n;for(auto&v:a)cout<<" "<<v;cout<<"\n";}cout.flush();
 }
 cout<<"DIAG cutoff_lc_bad="<<cutoff_lc_bad<<" cutoff_tp2_bad="<<cutoff_tp2_bad<<" strata_lc_bad="<<strata_lc_bad<<" strata_tp2_bad="<<strata_tp2_bad<<" first="<<first_n<<","<<first_m<<","<<first_k<<"\n";
 return !ok;
}
