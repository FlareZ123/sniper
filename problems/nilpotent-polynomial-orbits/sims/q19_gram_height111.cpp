// Exact grouped Gram bound for A22's 54 quotient-19 interpolation plans.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <tuple>
#include <string>
#include <chrono>
using namespace std;
using Z=mpz_class; using V=vector<Z>; using P=vector<V>;
struct Plan{int b,g,D,W,h,m,u,v;};
// Multiply by A in Z[A]/((A^l-1)^T) or Z[A]/R_l(A)^T.
struct Ring {
 int l,T,n,len; bool direct;
 Ring(int L,int t,bool d):l(L),T(t),n(d?L-1:L),len(n*T),direct(d){}
 V A(const V &v) const {
  V w(len);
  for(int t=0;t<T;t++){
   int i=t*n; const Z &z=v[i+n-1];
   if(!direct){w[i]=z;for(int r=1;r<n;r++)w[i+r]=v[i+r-1];}
   else{w[i]=-z;for(int r=1;r<n;r++)w[i+r]=v[i+r-1]-z;}
   if(t)w[i]+=v[i-1];
  }
  return w;
 }
 V q(const V &v) const {V w=A(v);for(int i=0;i<len;i++)w[i]-=v[i];return w;}
 V shift(V v,int k) const {while(k--)v=A(v);return v;}
};
long cbits(const Z &z){assert(z>0);Z w=z-1;return w==0?0:(mpz_sizeinbase(w.get_mpz_t(),2)+1)/2;}
Z choose(int n,int k){if(k<0||k>n)return 0;Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
// Fraction-free exact determinant of positive-definite integer Gram matrices.
Z det_gram(P M){int n=M.size();assert(n>0);Z prev=1;
 for(int k=0;k<n-1;k++){
  const Z pivot=M[k][k];assert(pivot>0);
  for(int i=k+1;i<n;i++)for(int j=i;j<n;j++){
   Z z=pivot*M[i][j]-M[k][i]*M[k][j];
   if(k){assert(mpz_divisible_p(z.get_mpz_t(),prev.get_mpz_t()));mpz_divexact(z.get_mpz_t(),z.get_mpz_t(),prev.get_mpz_t());}
   M[i][j]=move(z);
  }
  prev=pivot;
 }
 assert(M[n-1][n-1]>0);return M[n-1][n-1];
}
long gram0(const Plan&p,int blocksize){
 vector<P> c(p.D+1,P(p.h,V(2)));c[0][0][0]=1;
 for(int j=1;j<=p.D;j++)for(int e=0;e<p.h;e++){auto &v=c[j-1][e];c[j][e][0]=18*v[1];c[j][e][1]=v[0]+v[1];if(e)c[j][e][0]+=c[j-1][e-1][1];}
 vector<V> norms(p.h,V(p.D+1));
 for(int j=0;j<=p.D;j++){int I=(p.W-p.g*j)/48;for(int t=0;t<p.h;t++)for(int i=t;i<=I;i++){Z v=choose(i,t);norms[t][j]+=v*v;}}
 long out=0;
 for(int t=0;t<p.h;t++){
  int cnt=2*(p.h-t);
  for(int lo=0;lo<cnt;lo+=blocksize){int n=min(blocksize,cnt-lo);P M(n,V(n));
   for(int j=0;j<=p.D;j++)if(norms[t][j]){
    V v(n);for(int r=0;r<n;r++)v[r]=c[j][(r+lo)/2][(r+lo)%2];
    for(int r=0;r<n;r++)if(v[r]){Z z=v[r]*norms[t][j];for(int s=r;s<n;s++)if(v[s])mpz_addmul(M[r][s].get_mpz_t(),z.get_mpz_t(),v[s].get_mpz_t());}
   }
   out+=cbits(det_gram(move(M)));
  }
 }
 return out;
}
// Group retained residue rows within each Taylor layer.
long gram_period(const Plan&p,int block,bool direct,int grouping){
 int D=p.D,deg=block==1?p.m:(block==2?p.u:p.v),l=block==1?19:18;long out=0;
 for(int e=0;e<deg;e++){
  int T=deg-e;Ring R(l,T,direct);V one(R.len);one[0]=1;
  vector<P> grams(T,P(R.n,V(R.n)));
  vector<V> qps(D+T+1);qps[0]=one;
  for(int z=1;z<(int)qps.size();z++)qps[z]=R.q(qps[z-1]);
  for(int j=e;j<=D;j++){
   if(block==2&&j!=e)continue;
   int I=(p.W-p.g*j)/48,extra=direct?0:T;
   int qpow=extra+(block==1?D-j:0);V v=R.shift(qps[qpow],block==2?0:D-j);Z c=choose(j,e);
   // Sign cancels in Gram within this fixed Taylor order.
   for(auto &z:v)z*=c;
   for(int i=0;i<=I;i++){
    for(int t=0;t<T;t++){
     int z=t*R.n;auto &M=grams[t];
     for(int r=0;r<R.n;r++)if(v[z+r])for(int s=r;s<R.n;s++)if(v[z+s])mpz_addmul(M[r][s].get_mpz_t(),v[z+r].get_mpz_t(),v[z+s].get_mpz_t());
    }
    if(i<I)v=R.A(v);
   }
  }
  for(int t=0;t<T;t++){
   P &M=grams[t];int omit=-1;
   if(!direct){omit=0;for(int r=1;r<R.n;r++)if(M[r][r]>M[omit][omit])omit=r;}
   vector<int> keep;for(int r=0;r<R.n;r++)if(r!=omit)keep.push_back(r);
   for(int lo=0;lo<(int)keep.size();lo+=grouping){int n=min(grouping,(int)keep.size()-lo);P G(n,V(n));for(int r=0;r<n;r++)for(int s=r;s<n;s++)G[r][s]=M[keep[lo+r]][keep[lo+s]];out+=cbits(det_gram(move(G)));}
  }
 }
 return out;
}
long gramcut(const Plan&p,int qsize,int psize,bool direct){
 int N=0;for(int j=0;j<=p.D;j++)N+=(p.W-p.g*j)/48+1;int R=p.h*(p.h+1)+9*p.m*(p.m+1)+17*(p.u*(p.u+1)+p.v*(p.v+1))/2;assert(N>R);
 long n0=gram0(p,qsize),n1=gram_period(p,1,direct,psize),n2=gram_period(p,2,direct,psize),n3=gram_period(p,3,direct,psize);
 int lg=0;while((1<<lg)<N)lg++;int L=p.h+p.m+p.v+max({p.h,p.u,p.v})+p.m+p.u+p.v;
 long H=n0+n1+n2+n3+lg+17;int gap=48*p.h+(p.b+96)*p.m+p.b*p.u+(p.b+48)*p.v-p.W;assert(gap>0);long S=2544*(H+lg+p.D+L)/(84*gap)+1;
 cout<<p.b<<' '<<p.g<<' '<<S<<' '<<n0<<' '<<n1<<' '<<n2<<' '<<n3<<flush<<endl;return S;
}
int main(int argc,char**argv){
 Z x,y;mpz_ui_pow_ui(x.get_mpz_t(),3,53);mpz_ui_pow_ui(y.get_mpz_t(),2,84);assert(x>y);
 int sel=argc>1?stoi(argv[1]):-1,qs=argc>2?stoi(argv[2]):16,ps=argc>3?stoi(argv[3]):18,direct=argc>4?stoi(argv[4]):0;
 assert(qs>0&&ps>0);
 Plan p;int idx=0,last=24;
 while(cin>>p.b>>p.g>>p.D>>p.W>>p.h>>p.m>>p.u>>p.v){
  assert(p.b==last&&p.b<p.g&&p.D==p.W/p.g);
  last=p.g;if(sel<0||idx==sel)gramcut(p,qs,ps,direct);idx++;
 }
 assert(idx==54&&last==208&&(sel<0||sel<idx));return 0;
}
