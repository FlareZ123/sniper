#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;
#ifndef DEPTH
#define DEPTH 28
#endif
constexpr int H=DEPTH,L=H+16,M=L+12,N=3*L+22,C=16;
constexpr int CAP=10;
using I=int64_t;using Poly=array<I,H+1>;
const Poly zero{}; const Poly one=[](){Poly x{};x[0]=1;return x;}();
Poly add(Poly a,const Poly& b,int s=0,int z=1){for(int i=0;i+s<=H;i++)a[i+s]+=z*b[i];return a;}
Poly mul(const Poly&a,const Poly&b,int k=H){Poly c{};for(int i=0;i<=k;i++)if(a[i])for(int j=0;j+i<=k;j++)c[i+j]+=a[i]*b[j];return c;}
Poly G[N+1][N+1],cut[N+1][N+1][C+1],gr[N+1];
Poly profiles[L+7][L+1][L+1];bool ready[L+7][L+1][L+1];
void init(){for(int n=0;n<=N;n++){G[n][0]=G[n][n]=one;for(int k=1;k<n;k++)G[n][k]=add(G[n-1][k-1],G[n-1][k],k);}
 gr[0]=one;for(int j=1;j<=N;j++)gr[j]=add(gr[j-1],gr[j-1],j,-1);
 for(int l=0;l<=N;l++){cut[l][l][0]=one;for(int u=l+1;u<=N;u++){cut[l][u][0]=one;for(int c=1;c<=min(C,u-l);c++){auto x=add(cut[l][u-1][c-1],cut[l][u-1][c-1],u-1,-1);cut[l][u][c]=add(x,cut[l][u-1][c],c);}}}
}
const Poly& entry(int e,int a,int f){assert(e>=-6&&a>=0&&f>=0);e=min(e,L);a=min(a,L);f=min(f,L);int p=e+6;auto &out=profiles[p][a][f];if(ready[p][a][f])return out;ready[p][a][f]=true;
 int u=abs(e)+a+f,v=u+e,b=abs(e)+a,l0=min(b,v),h0=max(0,-e);assert(u<=N&&v>=0&&max(u,v)<=2*min(u,v));
 for(int i=0;i*i<=H;i++)for(int j=0;j*j<=H;j++){
  int loss=i*i+abs(v-b)*i+j*j+abs(e)*j;if(loss>H)continue;int l=l0-i,h=h0+j,t=e+h,c=b-l;
  if(l<0||l>u||h<0||h>min(l,u-l)||t<0||t>l||c<0||c>u-l)continue;assert(c<=C);
  int k=H-loss;Poly x=mul(G[u][l],G[l][h],k);x=mul(x,G[u-l][h],k);x=mul(x,G[l][t],k);x=mul(x,gr[h],k);x=mul(x,cut[l][u][c],k);out=add(out,x,loss);
 }
 assert(out[0]==1);return out;
}
using J=__int128;
J pow3(int k){J a=1;while(k--)a*=3;return a;}
string dec(J x){if(!x)return "0";bool n=x<0;if(n)x=-x;string s;while(x){s.push_back(char('0'+x%10));x/=10;}if(n)s.push_back('-');reverse(s.begin(),s.end());return s;}
J minprefix=J(1)<<126,minlast=J(1)<<126;uint64_t tests=0;
// normalized output: each comparison uses its own exact threshold.
bool compare(const Poly&a,const Poly&b,const Poly&c,const Poly&d,int mixed){
 auto S=mul(a,b),T=mul(c,d);J pref=0;
 for(int k=0;k<=H;k++){pref=3*pref+3*S[k]-T[k];if(pref<0)return false;minprefix=min(minprefix,pref);}
 minlast=min(minlast,pref);++tests;
 return (mixed ? pref>pow3(H) : 2*pref>pow3(H));
}
J min_one=J(1)<<126,min_group=J(1)<<126;uint64_t ones=0,groups=0;
bool compare_one(const Poly&a,const Poly&b,const Poly&c,const Poly&d,int mixed){
 auto S=mul(a,b),T=mul(c,d);J pref=0;
 for(int k=0;k<=H;k++){pref=3*pref+9*S[k]-4*T[k];if(pref<0){cerr<<"negative prefix "<<k<<" "<<dec(pref)<<"\n";return false;}}
 min_one=min(min_one,pref);++ones;
 return mixed ? 4*pref>9*pow3(H) : 10*pref>9*pow3(H);
}
bool compare_group(int d,int h,int A){
 auto S=mul(entry(d,0,h+1),entry(d,A,h+2-A));
 array<J,H+1> R{};for(int k=0;k<=H;k++)R[k]=9*pow3(CAP)*S[k];
 for(int t=0;t<=2;t++){
  int a=A-t;if(a<0||a>h)continue;
  int loss=min(CAP,a*(2-t));auto T=mul(entry(d+1,a,h-a),entry(d-1,t,h+3-t));
  J w=4*pow3(CAP-loss);for(int k=0;k<=H;k++)R[k]-=w*T[k];
 }
 J pref=0;for(int k=0;k<=H;k++){pref=3*pref+R[k];if(pref<0){cerr<<"group negative prefix "<<k<<" "<<dec(pref)<<"\n";return false;}}
 min_group=min(min_group,pref);++groups;
 return 5*pref>9*pow3(H+CAP);
}
bool allupper(int p,int q){uint64_t cases=0;for(int d=p;d<=L+p;d++)for(int h=0;h<=2*M;h++)for(int a=0;a<=h;a++)for(int c=0;c<=h+q+2*p;c++){
 int f=h-a,k=h+q+2*p-c;
 const auto& A=entry(d+q,a,f);const auto&B=entry(d-p,c,k);
 int aa=max(0,c-2*p),ff=(c>=2*p?k:q+h),cc=a+min(c,2*p),kk=f+max(0,2*p-c);
 if(p==1&&q==1&&c<=2)continue;
 if(!(p==1&&q==1?compare_one(entry(d,aa,ff),entry(d+q-p,cc,kk),A,B,0):compare(entry(d,aa,ff),entry(d+q-p,cc,kk),A,B,0))){cerr<<"UP FAIL "<<p<<' '<<q<<' '<<d<<' '<<h<<' '<<a<<' '<<c<<"\n";return false;}++cases;
 }if(p==1&&q==1)for(int d=1;d<=L+1;d++)for(int h=0;h<=2*M;h++)for(int A=0;A<=h+2;A++){if(!compare_group(d,h,A)){cerr<<"GROUP FAIL "<<d<<' '<<h<<' '<<A<<"\n";return false;}}cout<<"upper gaps "<<p<<','<<q<<" cases "<<cases<<"\n";return true;}
bool mixed(int p,int q){uint64_t cases=0;for(int d=-q+1;d<p;d++)for(int u=1;u<=2*M+10;u++){
 int w=u+p,z=u+d,v=z+q;if(z<=0)continue;if(d<=0&&d+q-p<=0&&(d<0||d+q-p<0))continue;int e1=v-u,e2=z-w;if(e1<=0||e2>=0)continue;if(v>2*u||w>2*z)continue;
 for(int b1=abs(e1);b1<=u;b1++)for(int b2=abs(e2);b2<=w;b2++){
 int x1=u+v-b1,x2=w+z-b2,y1=min(x2,2*min(u,z)),y2=x1+x2-y1;
 int bb1=u+z-y1,bb2=w+v-y2;
 assert(bb1>=abs(z-u)&&bb1<=u&&bb2>=abs(v-w)&&bb2<=w);
 if(!(p==1&&q==1?compare_one(entry(z-u,bb1-abs(z-u),u-bb1),entry(v-w,bb2-abs(v-w),w-bb2),entry(e1,b1-abs(e1),u-b1),entry(e2,b2-abs(e2),w-b2),1):compare(entry(z-u,bb1-abs(z-u),u-bb1),entry(v-w,bb2-abs(v-w),w-bb2),entry(e1,b1-abs(e1),u-b1),entry(e2,b2-abs(e2),w-b2),1))){cerr<<"MIX FAIL "<<p<<' '<<q<<' '<<d<<' '<<u<<' '<<b1<<' '<<b2<<"\n";return false;}++cases;
 }
 }cout<<"mixed gaps "<<p<<','<<q<<" cases "<<cases<<"\n";return true;}
int main(int argc,char**argv){init();for(auto pq:{pair{1,1},pair{1,2},pair{2,1},pair{1,3},pair{3,1},pair{1,4},pair{4,1},pair{2,2},pair{1,5},pair{5,1},pair{1,6},pair{6,1},pair{2,3},pair{3,2}}){if(argc>=3&&(pq.first!=atoi(argv[1])||pq.second!=atoi(argv[2])))continue;if((argc<4||argv[3][0]=='u')&&!allupper(pq.first,pq.second))return 1;if((argc<4||argv[3][0]=='m')&&!mixed(pq.first,pq.second))return 1;}cout<<"PASS tested "<<tests<<" min integer prefix "<<dec(minprefix)<<" min final "<<dec(minlast)<<" / "<<dec(pow3(H))<<" one "<<ones<<" min "<<dec(min_one)<<" / "<<dec(9*pow3(H))<<" group "<<groups<<" min "<<dec(min_group)<<" / "<<dec(9*pow3(H+CAP))<<"\n";}
