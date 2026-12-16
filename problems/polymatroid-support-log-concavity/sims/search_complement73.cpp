#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std; using ll=long long; using U=uint64_t;
mt19937_64 rng(73121473);
int ri(int a,int b){return a+(int)(rng()%(b-a+1));}
int rank2(const vector<U>& vs){array<U,64> b{};int r=0;for(U x:vs){while(x){int j=63-__builtin_clzll(x);if(b[j])x^=b[j];else{b[j]=x;r++;break;}}}return r;}
struct Poly {
 int n,N,R;vector<int> r,pc,xsum;vector<ll> w;
 Poly(int n_):n(n_),N(1<<n),R(0),r(N),pc(N),xsum(N),w(N){for(int s=0;s<N;s++)pc[s]=__builtin_popcount((unsigned)s);}
 void weights(bool all=false){fill(w.begin(),w.end(),0);R=r.back();dfs(0,0,0,all);}
 void dfs(int i,int mask,int zeros,bool all){if(i==n){w[mask]++;return;}
  int bit=1<<i,cap=r[bit];
  for(int s=0;s<bit;s++)cap=min(cap,r[s|bit]-xsum[s]);
  for(int a=(all||zeros<2?0:1);a<=cap;a++){
   if(!all && xsum[bit-1]+a+n-i-1-(2-zeros-(a==0))>R)continue;
   for(int s=0;s<bit;s++)xsum[s|bit]=xsum[s]+a;
   dfs(i+1,mask|(a?bit:0),zeros+(a==0),all);
  }
 }
 bool validfull(){for(int s=0;s<N;s++)if(r[s]<pc[s])return false;return true;}
 bool psd(long double& worst, vector<long double>& vec){
  ll F=w[N-1];if(!F)return true;
  vector<ll> b(n);for(int i=0;i<n;i++)b[i]=w[(N-1)^(1<<i)];
  vector<vector<long double>> A(n,vector<long double>(n));
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)A[i][j]=(long double)(n-1)/n-(i==j?0.L:(long double)F*w[(N-1)^(1<<i)^(1<<j)]/((long double)b[i]*b[j]));
  // Jacobi diagonalization, with eigenvector for exact-witness reconstruction.
  vector<vector<long double>> V(n,vector<long double>(n));for(int i=0;i<n;i++)V[i][i]=1;
  for(int it=0;it<100*n*n;it++){
   int p=0,q=1;long double mx=0;
   for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(fabsl(A[i][j])>mx)mx=fabsl(A[i][j]),p=i,q=j;
   if(mx<1e-14L)break;
   long double theta=atan2l(2*A[p][q],A[q][q]-A[p][p])/2,c=cosl(theta),s=sinl(theta);
   long double app=A[p][p],aqq=A[q][q],apq=A[p][q];
   for(int k=0;k<n;k++)if(k!=p&&k!=q){long double u=A[k][p],v=A[k][q];A[k][p]=A[p][k]=c*u-s*v;A[k][q]=A[q][k]=s*u+c*v;}
   A[p][p]=c*c*app-2*c*s*apq+s*s*aqq;A[q][q]=s*s*app+2*c*s*apq+c*c*aqq;A[p][q]=A[q][p]=0;
   for(int k=0;k<n;k++){long double u=V[k][p],v=V[k][q];V[k][p]=c*u-s*v;V[k][q]=s*u+c*v;}
  }
  int j=0;for(int i=1;i<n;i++)if(A[i][i]<A[j][j])j=i;
  worst=A[j][j];vec.resize(n);for(int i=0;i<n;i++)vec[i]=V[i][j]/b[i];
  return worst>=-1e-10L;
 }
};
void gen_linear(Poly& P,int typ){int n=P.n,dim=n+ri(0,6);vector<vector<U>> B(n);U mask=(1ULL<<dim)-1;int h=ri(3,n);vector<int> ids(n);iota(ids.begin(),ids.end(),0);shuffle(ids.begin(),ids.end(),rng);
 for(int i=0;i<n;i++)B[i].push_back(1ULL<<i);
 for(int j=0;j<h;j++){int i=ids[j];int d=ri(1,min(6,dim-1));for(int k=0;k<d;k++){
  U x=0;
  if(typ==0)x=rng()&mask;
  else if(typ==1){int s=ri(1,3);while(s--)x^=1ULL<<ri(0,dim-1);}
  else{int s=ri(1,3);while(s--)x^=1ULL<<ri(0,n-1);if(ri(0,3)==0&&dim>n)x^=1ULL<<ri(n,dim-1);}
  if(x)B[i].push_back(x);
 }}
 int cap=ri(n,dim);for(int s=0;s<P.N;s++){vector<U> v;for(int i=0;i<n;i++)if(s>>i&1)v.insert(v.end(),B[i].begin(),B[i].end());P.r[s]=min(cap,rank2(v));}
}
void gen_sum(Poly& P,int typ){int n=P.n;fill(P.r.begin(),P.r.end(),0);int num=ri(1,2*n);for(int i=0;i<num;i++){int T=ri(1,P.N-1),cap=typ==3?1:ri(1,P.pc[T]);for(int s=1;s<P.N;s++)P.r[s]+=min(cap,P.pc[s&T]);}
 for(int i=0;i<n;i++)if(ri(0,2)==0||P.r[1<<i]==0)for(int s=0;s<P.N;s++)if(s>>i&1)P.r[s]++;
 int cap=n+ri(0,6);for(int& v:P.r)v=min(cap,v);
}
void dump(const Poly& P,long double worst,const vector<long double>& vec){cerr<<"n="<<P.n<<" R="<<P.r.back()<<" eig="<<setprecision(18)<<worst<<"\nr=";for(int x:P.r)cerr<<x<<",";cerr<<"\nw=";for(ll x:P.w)cerr<<x<<",";cerr<<"\nv=";for(auto x:vec)cerr<<x<<",";cerr<<"\n";}
int main(int argc,char**argv){ll trials=argc>1?stoll(argv[1]):10000;if(argc>2)rng.seed(stoull(argv[2]));long double mn=1;ll tested=0;auto start=chrono::steady_clock::now();for(ll t=0;t<trials;t++){int n=ri(3,10),typ=ri(0,4);Poly P(n);if(typ<3)gen_linear(P,typ);else gen_sum(P,typ);if(!P.validfull()||P.r.back()==n)continue;P.weights();long double worst;vector<long double> v;if(!P.psd(worst,v)){cout<<"COUNTEREXAMPLE candidate at "<<t<<endl;dump(P,worst,v);return 1;}tested++;if(worst<mn-1e-11L){mn=worst;if(mn<1e-6L&&mn>1e-10L){cerr<<"small eigen t="<<t<<" ";dump(P,worst,v);}}if(t%10000==0){auto sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();cout<<"trials="<<t<<" tested="<<tested<<" min="<<setprecision(10)<<mn<<" sec="<<sec<<endl;}}
 cout<<"PASS tested="<<tested<<" min="<<mn<<endl;return 0;}
