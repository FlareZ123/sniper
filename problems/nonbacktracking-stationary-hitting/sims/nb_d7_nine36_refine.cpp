#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <climits>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using I=__int128_t; const long long S=1000000000, S0=1000000, SS=S0*S0;
const long long den=95851112,rn=13127871,ln=13806045,cn=317829,cd=333976;
int pc(unsigned a){return __builtin_popcount(a);}
long long ce(I a,I b){assert(a>=0&&b>0);I v=(a+b-1)/b;assert(v<=LLONG_MAX);return (long long)v;}
long long sq(I a){assert(a>=0);long long x=sqrtl((long double)a);while(I(x)*x<a)x++;while(x>0&&I(x-1)*(x-1)>=a)x--;return x;}
bool cert(long long U, int q,int k,int dsum){I a=I(U)*dsum-I(q*q)*SS;return a*den < I(rn*q+ln*(k-2))*SS*dsum && a*cd*8 < I(8*cn+cd*(q+k-9))*SS*dsum;}
bool pass(long long val,int q,int k){return I(val)*den < I(rn*q+ln*(k-2))*S && I(val)*cd*8<I(8*cn+cd*(q+k-9))*S;}
// All conductances rational; compute reference integer matrix B=L*C.
pair<int,int> cond(int du,int dv,bool plus_u,bool plus_v){int num=du*dv, d=num-(plus_u?0:dv)-(plus_v?0:du);int g=gcd(num,d);return {num/g,d/g};}
struct Z{long long j=0,v=0,vp=0,e=0,ep=0;};
array<Z,9> reference(const array<unsigned,9>&g,const array<int,9>&ds){const int q=9,n=8;array<Z,9>Zs{};
 for(int t=0;t<q;t++){
  array<int,8>vs{};array<int,9>ix{};for(int a=0,b=0;a<q;a++)if(a!=t){vs[b]=a;ix[a]=b++;}ix[t]=-1;
  long long upper[2][8][8]{};
  for(int plus=0;plus<2;plus++){
   long long C=1;for(int a=0;a<q;a++)for(int b=a+1;b<q;b++)if((g[a]>>b)&1){auto [nu,de]=cond(ds[a],ds[b],plus&&a==t,plus&&b==t);C=lcm(C,(long long)de);}
   assert(C>0&&C<=8610);long long B[8][8]{};long long ports[8]{};for(int a=0;a<n;a++)for(int b=0;b<q;b++)if((g[vs[a]]>>b)&1){auto [nu,de]=cond(ds[vs[a]],ds[b],false,plus&&b==t);long long c=nu*(C/de);B[a][a]+=c;if(b!=t)B[a][ix[b]]-=c;else ports[a]=c;}
   double A[8][16]{};for(int i=0;i<n;i++)for(int j=0;j<n;j++){A[i][j]=(double)B[i][j]/C;A[i][j+n]=i==j;}
   for(int k=0;k<n;k++){double p=A[k][k];assert(p>0);for(int j=0;j<2*n;j++)A[k][j]/=p;for(int i=0;i<n;i++)if(i!=k){double a=A[i][k];for(int j=0;j<2*n;j++)A[i][j]-=a*A[k][j];}}
   long long V[8][8]{};for(int i=0;i<n;i++)for(int j=0;j<n;j++){V[i][j]=llround(A[i][j+n]*S);assert(abs(V[i][j])<=10*S);}
   for(int a=0;a<n;a++){
    I error=0;for(int i=0;i<n;i++){I residual=(i==a?I(C)*S:0);for(int j=0;j<n;j++)residual-=I(B[i][j])*V[j][a];error+=(residual<0?-residual:residual);}
    long long err=ce((q-1)*error,C); // |G_ia - V_ia/S| <= err/S
    assert(err<=S);auto&z=Zs[vs[a]];
    long long energy=ce(I(max(0LL,V[a][a]+err))*(plus?7:7),plus?6:5);
    if(plus)z.ep+=energy;else z.e+=energy;
    I squares=0;for(int i=0;i<n;i++)if(ports[i]){long long p=min(S,ce(I(max(0LL,V[i][a]+err))*ports[i],C));upper[plus][a][i]=p;squares+=I(p)*p;}
    long long variance=max(0LL,ce(squares,S)-S/pc(g[t]));if(plus)z.vp+=variance;else z.v+=variance;
   }
  }
  for(int a=0;a<n;a++){I dot=0;for(int i=0;i<n;i++)dot+=I(upper[0][a][i])*upper[1][a][i];Zs[vs[a]].j+=ce(dot,S);}
 }
 return Zs;
}
long long bound(const array<Z,9>&Zs,const array<int,9>&ds,int t){int q=9,dsum=0;long long A0=0;for(auto d:ds){dsum+=d;A0+=S/d;}long long Amin=max(q*q*S/(dsum+t),A0-ce(I(t)*S,49));long long J=0;long long d=5*(14+t);
 for(auto z:Zs){long long j=z.j+ce(I(t)*sq(I(z.vp)*z.e),d)+ce(I(t)*sq(I(z.v)*z.ep),d)+ce(I(t)*t*sq(I(z.e)*z.ep),I(d)*d);J=max(J,j);}return S-Amin+J;
}
int main(int argc,char**argv){string root=argc>1?argv[1]:"./";ifstream in(root+"residual9.txt");ofstream out(root+"uncertain9.txt");assert(in&&out);array<unsigned,9>g{};long long n=0,fails=0,pairs=0,good=0;int tmax=0;
 while(in>>g[0]){for(int i=1;i<9;i++)in>>g[i];long long U;in>>U;n++;int k0=0,D=0;array<int,9>ds{};for(int i=0;i<9;i++){ds[i]=max(7,pc(g[i]));k0+=ds[i]-pc(g[i]);D+=ds[i];}auto Zs=reference(g,ds);bool bad=false,tail=false;
  for(int t=max(0,1-k0);t<100;t++){if(cert(U,9,k0+t,D+t)){tail=true;break;}pairs++;tmax=max(tmax,t);long long v=bound(Zs,ds,t);if(!pass(v,9,k0+t)){bad=true;fails++;for(int i=0;i<9;i++)out<<g[i]<<' ';out<<U<<' '<<t<<' '<<v<<'\n';}}
  assert(tail);if(!bad)good++;
 }
 assert(n==37101&&good==37101&&pairs==74680&&fails==0&&tmax==9);cerr<<"residual candidates="<<n<<" good="<<good<<" finite pairs="<<pairs<<" fails="<<fails<<" max excess="<<tmax<<"\n";
}
