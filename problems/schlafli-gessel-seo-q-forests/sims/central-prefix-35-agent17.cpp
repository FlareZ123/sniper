#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;
constexpr int H=26,L=H+11,M=L+8,N=3*L+12,C=14;
using I=int64_t;using Poly=array<I,H+1>;
const Poly zero{}; const Poly one=[](){Poly x{};x[0]=1;return x;}();
Poly add(Poly a,const Poly& b,int s=0,int z=1){for(int i=0;i+s<=H;i++)a[i+s]+=z*b[i];return a;}
Poly mul(const Poly&a,const Poly&b,int k=H){Poly c{};for(int i=0;i<=k;i++)if(a[i])for(int j=0;j+i<=k;j++)c[i+j]+=a[i]*b[j];return c;}
Poly G[N+1][N+1],cut[N+1][N+1][C+1],gr[N+1];
Poly profiles[L+6][L+1][L+1];bool ready[L+6][L+1][L+1];
void init(){for(int n=0;n<=N;n++){G[n][0]=G[n][n]=one;for(int k=1;k<n;k++)G[n][k]=add(G[n-1][k-1],G[n-1][k],k);}
 gr[0]=one;for(int j=1;j<=N;j++)gr[j]=add(gr[j-1],gr[j-1],j,-1);
 for(int l=0;l<=N;l++){cut[l][l][0]=one;for(int u=l+1;u<=N;u++){cut[l][u][0]=one;for(int c=1;c<=min(C,u-l);c++){auto x=add(cut[l][u-1][c-1],cut[l][u-1][c-1],u-1,-1);cut[l][u][c]=add(x,cut[l][u-1][c],c);}}}
}
const Poly& entry(int e,int a,int f){assert(e>=-5&&a>=0&&f>=0);e=min(e,L);a=min(a,L);f=min(f,L);int p=e+5;auto &out=profiles[p][a][f];if(ready[p][a][f])return out;ready[p][a][f]=true;
 int u=abs(e)+a+f,v=u+e,b=abs(e)+a,l0=min(b,v),h0=max(0,-e);assert(u<=N&&v>=0&&max(u,v)<=2*min(u,v));
 for(int i=0;i*i<=H;i++)for(int j=0;j*j<=H;j++){
  int loss=i*i+abs(v-b)*i+j*j+abs(e)*j;if(loss>H)continue;int l=l0-i,h=h0+j,t=e+h,c=b-l;
  if(l<0||l>u||h<0||h>min(l,u-l)||t<0||t>l||c<0||c>u-l)continue;assert(c<=C);
  int k=H-loss;Poly x=mul(G[u][l],G[l][h],k);x=mul(x,G[u-l][h],k);x=mul(x,G[l][t],k);x=mul(x,gr[h],k);x=mul(x,cut[l][u][c],k);out=add(out,x,loss);
 }
 assert(out[0]==1);return out;
}
using J=__int128; J pow7(int k){J a=1;while(k--)a*=7;return a;} string dec(J x){if(!x)return "0";string s;while(x){s.push_back(char('0'+x%10));x/=10;}reverse(s.begin(),s.end());return s;} J minprefix=J(1)<<126,minlast=J(1)<<126;uint64_t tests=0;
bool compare(const Poly&a,const Poly&b,const Poly&c,const Poly&d){ // 2 sorted products - degree-aligned inverted product
 auto S=mul(a,b),T=mul(c,d);__int128 pref=0;
 for(int k=0;k<=H;k++){pref=7*pref+(J(1)<<k)*(2*S[k]-T[k]);if(pref<0)return false;minprefix=min(minprefix,pref);}
 minlast=min(minlast,pref);++tests;
 return 8*pref>pow7(H); // weighted prefix >1/8 at q=7/2
}
bool allupper(int p,int q){uint64_t cases=0;for(int d=p;d<=L+p;d++)for(int h=0;h<=2*M;h++)for(int a=0;a<=h;a++)for(int c=0;c<=h+q+2*p;c++){
 int f=h-a,k=h+q+2*p-c;
 const auto& A=entry(d+q,a,f);const auto&B=entry(d-p,c,k);
 int aa=max(0,c-2*p),ff=(c>=2*p?k:q+h),cc=a+min(c,2*p),kk=f+max(0,2*p-c);
 if(!compare(entry(d,aa,ff),entry(d+q-p,cc,kk),A,B)){cerr<<"UP FAIL "<<p<<' '<<q<<' '<<d<<' '<<h<<' '<<a<<' '<<c<<"\n";return false;}++cases;
 }cout<<"upper gaps "<<p<<','<<q<<" cases "<<cases<<"\n";return true;}
bool mixed(int p,int q){uint64_t cases=0;for(int d=-q+1;d<p;d++)for(int u=1;u<=2*M+10;u++){
 int w=u+p,z=u+d,v=z+q;if(z<=0)continue;int e1=v-u,e2=z-w;if(e1<=0||e2>=0)continue;if(v>2*u||w>2*z)continue;
 for(int b1=abs(e1);b1<=u;b1++)for(int b2=abs(e2);b2<=w;b2++){
 int x1=u+v-b1,x2=w+z-b2,y1=min(x2,2*min(u,z)),y2=x1+x2-y1;
 int bb1=u+z-y1,bb2=w+v-y2;
 assert(bb1>=abs(z-u)&&bb1<=u&&bb2>=abs(v-w)&&bb2<=w);
 if(!compare(entry(z-u,bb1-abs(z-u),u-bb1),entry(v-w,bb2-abs(v-w),w-bb2),entry(e1,b1-abs(e1),u-b1),entry(e2,b2-abs(e2),w-b2))){cerr<<"MIX FAIL "<<p<<' '<<q<<' '<<d<<' '<<u<<' '<<b1<<' '<<b2<<"\n";return false;}++cases;
 }
 }cout<<"mixed gaps "<<p<<','<<q<<" cases "<<cases<<"\n";return true;}
int main(int argc,char**argv){init();for(auto pq:{pair{1,1},pair{1,2},pair{2,1},pair{1,3},pair{3,1},pair{1,4},pair{4,1},pair{2,2}}){if(argc==3&&(pq.first!=atoi(argv[1])||pq.second!=atoi(argv[2])))continue;if(!allupper(pq.first,pq.second)||!mixed(pq.first,pq.second))return 1;}cout<<"PASS tested "<<tests<<" min integer prefix "<<dec(minprefix)<<" min final "<<dec(minlast)<<" / "<<dec(pow7(H))<<"\n";}
