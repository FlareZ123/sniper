// Exact moment obstruction for min complement degree three.
// A floating search proposes a bracket only. Exact integer signs certify it;
// if either sign fails, exact monotone bisection is used instead.
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <boost/multiprecision/cpp_int.hpp>
using boost::multiprecision::cpp_int;
using ll=long long;
using I=cpp_int;
static constexpr int r=3;
struct Case {
  ll k,s,e,d[3],g[3],c[3][3],h[3],L64[3];
  bool edge[3][3];
  I L[3],Lg[3],Ld[3],Lc[3][3];
  long double invg[3],invd[3],invc[3][3];
  Case(ll K,ll a,ll b,ll c0,int mask): k(K),s(K+4),e(K+1),d{a,b,c0},h{0,0,0} {
    for(int i=0;i<3;i++)for(int j=0;j<3;j++)edge[i][j]=false;
    int z=0; for(int i=0;i<3;i++)for(int j=i+1;j<3;j++,z++) {
      edge[i][j]=edge[j][i]=bool(mask&(1<<z));
      if(edge[i][j]) {h[i]++;h[j]++;}
      c[i][j]=c[j][i]=d[i]*d[j]-d[i]-d[j];
      invc[i][j]=invc[j][i]=1.0L/c[i][j];
    }
    for(int i=0;i<3;i++) {
      g[i]=s*d[i]-s-d[i];
      invg[i]=1.0L/g[i];invd[i]=1.0L/(d[i]-2);
    }
  }
  bool admissible()const {
    ll N=0;for(int i=0;i<3;i++){if(d[i]<h[i]+2)return false;N+=d[i]-1-h[i];}
    return k<=N && N<=2*k;
  }
  void prepare(){
    for(int i=0;i<3;i++){
      L[i]=I(g[i])*(d[i]-2);for(int j=0;j<3;j++)if(edge[i][j])L[i]*=c[i][j];
      Lg[i]=L[i]/g[i]; Ld[i]=L[i]/(d[i]-2);
      for(int j=0;j<3;j++)if(edge[i][j]) Lc[i][j]=L[i]/c[i][j];
    }
  }
  // s^2 e (M+1) d_i z_i = chi_i, where K chi=b, and
  // target sum chi_i=r[(s-2)(S+s)+s e].  K is symmetric SPD.
  long double approx(ll S)const {
    long double A[3],B[3],p[3];
    const long double XX=(long double)(s-2)*S*(S+r),YY=(long double)r*(S+s);
    for(int i=0;i<3;i++) {A[i]=(long double)S*(s-1)*invg[i]+s*invd[i];B[i]=s*(XX*invg[i]-YY);}
    const long double x=edge[0][1]?-S*invc[0][1]:0.L;
    const long double y=edge[0][2]?-S*invc[0][2]:0.L;
    const long double z=edge[1][2]?-S*invc[1][2]:0.L;
    long double u=A[1]*A[2]-z*z,v=A[0]*A[2]-y*y,w=A[0]*A[1]-x*x;
    long double l=y*z-x*A[2],m=x*z-y*A[1],n=x*y-z*A[0];
    long double det=A[0]*u+x*l+y*m;
    long double num=(u+l+m)*B[0]+(l+v+n)*B[1]+(m+n+w)*B[2];
    long double T=(long double)r*((s-2)*(S+s)+s*e);
    return num-T*det;
  }
  int exact(ll S)const {
    I A[3][3],B[3];
    I XX=I(s-2)*S*(S+r),YY=I(r)*(S+s);
    for(int i=0;i<3;i++){
      A[i][i]=Lg[i]*S*(s-1)+Ld[i]*s;
      B[i]=s*(Lg[i]*XX-L[i]*YY);
      for(int j=0;j<3;j++)if(i!=j){if(edge[i][j])A[i][j]=-Lc[i][j]*S;else A[i][j]=0;}
    }
    // Cofactor matrix, adjugate column sums are its row sums.
    I cof[3][3];
    for(int i=0;i<3;i++)for(int j=0;j<3;j++){
      int i1=(i+1)%3,i2=(i+2)%3,j1=(j+1)%3,j2=(j+2)%3;
      cof[i][j]=A[i1][j1]*A[i2][j2]-A[i1][j2]*A[i2][j1];
    }
    I det=A[0][0]*cof[0][0]+A[0][1]*cof[0][1]+A[0][2]*cof[0][2];
    assert(det>0);
    I N=0;for(int i=0;i<3;i++)N+=(cof[i][0]+cof[i][1]+cof[i][2])*B[i];
    I T=I(r)*((s-2)*(S+s)+s*e); N-=T*det;
    return N==0?0:(N>0?1:-1);
  }
};
int main(int argc,char**argv){
  ll K0=argc>1?std::atoll(argv[1]):5,K1=argc>2?std::atoll(argv[2]):100;
  assert(K0>=5&&K1>=K0&&K1<=100000); // practical ranges much smaller
  unsigned long long cases=0,brackets=0,fall=0,roots=0;
  auto begin=std::chrono::steady_clock::now();
  for(ll k=K0;k<=K1;k++){
    ll s=k+4,e=k+1;
    for(ll a=3;a<=e;a++)for(ll b=a;b<=e;b++)for(ll c=b;c<=e;c++){
      if(a+b+c<k+3||a+b+c>2*k+9)continue;
      for(int mask=0;mask<8;mask++){
        Case Q(k,a,b,c,mask);if(!Q.admissible())continue;
        ll S0=(s*(2*k+2+a+b+c)+4)/5,S1=s*e;
        if(S0<4*s)S0=4*s;
        if((S0-s)%2!=0)S0++;
        if((S1-s)%2!=0)S1--;
        if(S0>S1)continue;
        cases++;ll n=(S1-S0)/2+1;
        ll lo=-1,hi=n;
        while(hi-lo>1){ll mid=lo+(hi-lo)/2;if(Q.approx(S0+2*mid)>=0)hi=mid;else lo=mid;}
        Q.prepare();
        int sl=lo<0?-1:Q.exact(S0+2*lo),sh=hi>=n?1:Q.exact(S0+2*hi);
        ll root=-1;
        if(sl==0)root=S0+2*lo;
        else if(sh==0)root=S0+2*hi;
        else if(sl<0&&sh>0)brackets++;
        else {
          fall++;lo=-1;hi=n;
          while(hi-lo>1){ll mid=lo+(hi-lo)/2;int m=Q.exact(S0+2*mid);if(m==0){root=S0+2*mid;break;}if(m>0)hi=mid;else lo=mid;}
        }
        if(root>=0){roots++;std::cout<<"ROOT "<<k<<" "<<a<<" "<<b<<" "<<c<<" "<<mask<<" "<<root<<"\n";std::cout.flush();}
      }
    }
    if(k%10==0||k==K1){double dt=std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count();std::cerr<<"k="<<k<<" cases="<<cases<<" brackets="<<brackets<<" fallback="<<fall<<" roots="<<roots<<" sec="<<dt<<"\n";}
  }
  std::cout<<"RESULT "<<K0<<" "<<K1<<" cases="<<cases<<" brackets="<<brackets<<" fallback="<<fall<<" roots="<<roots<<"\n";
}
