// Gate-A-specific p17 support and cap-two certificates from A131's Kneser pools.
// Uses A100's affine support and parallel two-choice caps plus exact rank-one caps.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstring>
#include <cstdint>
#include <cstdlib>
using namespace std;
constexpr int P=17,H=P-1,AA=P,BB=H,K=P,ST=(AA+1)*(BB+1)*(K+1);
using A=array<int,P>;
struct O{int a,b,k,q;};
vector<O> opts[2*P+1];int M=1,N=55,Emin=0,Zcap=10,Fcap=11,Scap=67;int zlo=0,zhi=99;
int ix(int a,int b,int k){return (a*(BB+1)+b)*(K+1)+k;}
void init(){for(int n=0;n<=Fcap;n++){
 int old[ST],next[ST];fill(old,old+ST,-1);old[0]=0;
 for(int l=0;l<M;l++){
  int s=(n+M-1-l)/M;vector<O> op;
  for(int a=0;a<=s;a++)if(a!=1)for(int b=0;b<=s-a;b++)if(b!=1)
   for(int ra=(a>0);ra<=max(0,a-1);ra++)for(int rb=(b>0);rb<=max(0,b-1);rb++)if(ra+rb<=K)op.push_back({min(H,ra*(a-ra)),min(H,rb*(b-rb)),ra+rb,s-a-b});
  fill(next,next+ST,-1);
  for(int a=0;a<=AA;a++)for(int b=0;b<=BB;b++)for(int k=0;k<=K;k++)if(old[ix(a,b,k)]>=0)
   for(auto o:op)if(k+o.k<=K){int id=ix(min(AA,a+o.a),min(BB,b+o.b),k+o.k);next[id]=max(next[id],old[ix(a,b,k)]+o.q);}
  copy(next,next+ST,old);
 }
 for(int k=0;k<=K;k++)for(int a=0;a<=AA;a++)for(int b=0;b<=BB;b++)if(old[ix(a,b,k)]>=0){bool dom=false;
 for(int x=a;x<=AA&&!dom;x++)for(int y=b;y<=BB&&!dom;y++)for(int l=0;l<=k;l++)if((x!=a||y!=b||l!=k)&&old[ix(x,y,l)]>=old[ix(a,b,k)]){dom=true;break;}if(!dom)opts[n].push_back({a,b,k,old[ix(a,b,k)]});}
}}
struct L{int j,s;};
bool greedy(const A&c,int mode,int flip){vector<L> lay;for(int j=0;j<P;j++)for(int l=0;l<M;l++){int s=(c[j]+M-1-l)/M;if(s)lay.push_back({j,s});}
 int used=0;for(int side=0;side<2;side++){
 int need=((side^flip)==0?AA:BB);while(need){int best=-1,br=0,bs=0,be=0,score=-100000;
 for(int i=0;i<(int)lay.size();i++)for(int r=1;r<lay[i].s;r++){int e=min({need,H,r*(lay[i].s-r)}),s=r+(e+r-1)/r;if(s>lay[i].s||used+r>K)continue;int val;
 switch(mode){case 0:val=100*e/r-10*r-s;break;case 1:val=100*e-30*r-s;break;case 2:val=100*e-5*r-s;break;case 3:val=100*e/r-20*r-s+(lay[i].j==0?20:0);break;case 4:val=100*e/r-10*r-s+(lay[i].j==0?80:0);break;case 5:val=100*e-15*r-s+(lay[i].j==0?80:0);break;case 6:val=100*e/r-10*r-s+(lay[i].j==0?20:0)+lay[i].s;break;default:val=100*e-10*r-s+(lay[i].j==0?150:0);}
 if(val>score){best=i;br=r;bs=s;be=e;score=val;}}
 if(best<0)return false;lay[best].s-=bs;need-=be;used+=br;}}
 A rem{};for(auto l:lay)rem[l.j]+=l.s;int z=K-used,cap=0;for(int j=1;j<P;j++)cap+=min(rem[j],z);return cap>=H;}
bool exact(const A&c){for(int z=K-2;z>=1;--z){int maxK=K-z;
 int8_t old[ST],next[ST];memset(old,-1,sizeof old);old[0]=0;
 for(int j=0;j<P;j++){if(!c[j])continue;memset(next,-1,sizeof next);
 for(int a=0;a<=AA;a++)for(int b=0;b<=BB;b++)for(int k=0;k<=maxK;k++){int v=old[ix(a,b,k)];if(v<0)continue;for(auto o:opts[c[j]])if(k+o.k<=maxK){int id=ix(min(AA,a+o.a),min(BB,b+o.b),k+o.k);next[id]=max<int>(next[id],min(H,v+(j?min(z,o.q):0)));}}
 memcpy(old,next,sizeof old);
 }for(int k=2;k<=maxK;k++)if(old[ix(AA,BB,k)]>=H)return true;
 }return false;}
uint64_t hist=0,energy=0,grem=0,erem=0; A c; int maxE=0;
void rec(int j,int n,int hi){if(j==P){if(n==0){++hist;int E=0;for(int x:c)E+=x*(x-1)/2;if(E<Emin)return;
 if(M==1 && max(c[0]+c[1],c[1]+c[2])>P+1)return; // zero + largest nonzero, or largest two nonzero
 ++energy;for(int m=0;m<8;m++)for(int f=0;f<2;f++)if(greedy(c,m,f))return;++grem;if(exact(c))return;++erem;maxE=max(maxE,E);for(int x:c)cout<<x<<",";cout<<"\n";}return;}
 for(int x=min(hi,n);x>=0&&n-x<=(P-j-1)*x;--x){c[j]=x;rec(j+1,n-x,x);}}
int main(int argc,char**argv){if(argc>1)N=atoi(argv[1]);if(argc>2)M=atoi(argv[2]);if(argc>3)Scap=atoi(argv[3]);if(argc>4)zlo=atoi(argv[4]);if(argc>5)zhi=atoi(argv[5]);if(M<1||M>2||N<1||zlo<0||zhi<zlo)return 2;Zcap=M==1?10:14;Fcap=M==1?11:P+1;int D=M==2?max(0,N-Scap):0;Emin=(N*(N-1)/2+P*D+P)/(P+1);init();for(int n0=zlo;n0<=min(Zcap,zhi);n0++){c[0]=n0;rec(1,N-n0,Fcap);cerr<<"z "<<n0<<" hist "<<hist<<" energy "<<energy<<" greedy survivors "<<grem<<" exact survivors "<<erem<<" maxE "<<maxE<<"\n";}cerr<<"FINAL N "<<N<<" M "<<M<<" E "<<Emin<<" hist "<<hist<<" energy "<<energy<<" greedy "<<grem<<" exact "<<erem<<" maxE "<<maxE<<"\n";return 0;}
