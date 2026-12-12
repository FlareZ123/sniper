// Necessary modular histogram filters for plane-blocking mass221.
// Usage: ./moddual 25 output.txt [JMAX=12]. Exact integer arithmetic, no line-free hypothesis.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
int p=17,k=13,L=307;
int gval[17][13],rval[17],orderA[]={10,3,7,12,13,5,6,9,4,2,8,11,14,15,16,1};
int capDP[17][17][307];
int maxCount(int R,int q,int A){assert(0<=A&&A<=306);return capDP[R][q][A];}
void prep(){for(int a=1;a<17;++a){rval[a]=13*a%17;for(int i=0;i<13;++i)gval[a][i]=a*i%17;}
 for(int R=0;R<17;++R)for(int q=1;q<=16;++q){
  int need=max(0,(17*q-R+16)/17);vector<int>cur(307,-9999);cur[0]=0;
  for(int n=0;n<18;++n){vector<int>nxt(307,-9999);for(int a=0;a<=306;++a)if(cur[a]>=0)for(int d=0;d<=need&&a+d<=306;++d)nxt[a+d]=max(nxt[a+d],cur[a]+min(17,(R+17*d)/q));cur.swap(nxt);}
  for(int a=0;a<=306;++a)capDP[R][q][a]=max(a?capDP[R][q][a-1]:0,cur[a]);
 }
}
array<int,13> H{};int e,E0,Emax,W,JMAX;ll tested,pointPassed,modPassed;ll faila[17]{};ofstream out;
bool pointScreen(int E){int N=307-H[0];int diff=(E-E0)/17;ll maxS=0;for(int i=1;i<=12;++i)maxS+=1LL*H[i]*i*(i-1);for(int J=0;J<=JMAX;J+=2){int S=J-diff;if(S<0||S>maxS)continue;if(N+S/2<13+e+(J?34:17))continue;return true;}return false;}
bool modScreen(){for(int a:orderA){int r=rval[a],G=0,G2=0,gh[17]{};for(int i=0;i<13;++i){int x=gval[a][i];gh[x]=H[i];G+=x*H[i];G2+=x*x*H[i];}assert((G-18*r)%17==0);if((G2-r*r)%17)return false;int E=(G-18*r)/17,T=r+18*E;ll V=(G2-r*r)/17+E*E-T;if(T<0||V<0){++faila[a];return false;}
 int maxG=0,cap=0,n=18,large=0;for(int j=16;j>=0;--j)if(gh[j]){maxG=max(maxG,j);int c=min(n,gh[j]);large+=c*j;n-=c;}
 cap=min(E+maxG,(large-r)/17);if(cap<0||T>307*cap){++faila[a];return false;}int d=T/307,s=T%307;if(V<307LL*d*(d-1)+2LL*d*s){++faila[a];return false;}if(cap==0){if(V||T){++faila[a];return false;}}else{d=T/cap;s=T%cap;if(V>1LL*d*cap*(cap-1)+s*(s-1)){++faila[a];return false;}}
 ll lo=0,hi=0;int cnt[18]{},mass[18]{};for(int j=16;j>=0;--j){cnt[j]=cnt[j+1]+gh[j];mass[j]=mass[j+1]+j*gh[j];}
 for(int x=0;x<17;++x)if(gh[x]){int t0=x>r, R=r+17*t0-x,A=E+x-18*t0,v=E+x;int cmax=min(cap,v-17*t0);if(A<0||cmax<t0||v>18*cmax){++faila[a];return false;}
  int heavy=mass[R+1]-(x>R?x:0);if(heavy>17*A+R*min(A,18)){++faila[a];return false;}
  for(int q=1;q<=16;++q){int count=cnt[q]-(x>=q);if(count>maxCount(R,q,A)){++faila[a];return false;}}
  d=v/18;s=v%18;lo+=1LL*gh[x]*(18*d*(d-1)+2*d*s);
  int range=cmax-t0;if(range){d=A/range;s=A%range;hi+=1LL*gh[x]*(18*t0*(t0-1)+2*t0*A+d*range*(range-1)+s*(s-1));}else hi+=1LL*gh[x]*18*t0*(t0-1);
 }
 if(18*V<lo||18*V>hi){++faila[a];return false;}
 }
 return true;
}
void rec(int i,int w,int en,int n){if(i==12){if(w%12||(en-E0)%34)return;H[12]=w/12;if(n+H[12]>307)return;H[0]=307-n-H[12];++tested;if(!pointScreen(en))return;++pointPassed;if(!modScreen())return;++modPassed;for(int j=1;j<=12;++j)out<<H[j]<<' ';out<<en<<'\n';return;}
 int cost=i*(12-i);for(int h=0;h<=min(w/i,(Emax-en)/cost);++h){H[i]=h;rec(i+1,w-i*h,en+h*cost,n+h);}}
int main(int argc,char**argv){assert(argc==3||argc==4);JMAX=argc==4?atoi(argv[3]):12;assert(JMAX>=0&&JMAX<=18&&JMAX%2==0);prep();e=atoi(argv[1]);E0=2418-85*e;Emax=E0+17*JMAX;W=234+17*e;tested=pointPassed=modPassed=0;fill(faila,faila+17,0);out.open(argv[2]);assert(out);rec(1,W,0,0);out.close();cerr<<e<<" hist "<<tested<<" point "<<pointPassed<<" mod "<<modPassed<<'\n';if(e==25&&JMAX==12)assert(tested==685355&&pointPassed==87225&&modPassed==7760);}
