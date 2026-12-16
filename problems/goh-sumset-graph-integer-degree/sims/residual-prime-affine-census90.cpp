#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <chrono>
#include <vector>
using U=__uint128_t; using V=uint64_t; using I=long long;
int q,b,c,s,t,g,m,needEnergy,cap[64]; U full; V checkedC=0,checkedB=0,witnesses=0,nodes=0,pruned=0;int maxP=0;
inline U rot(U x,int d){return d?((x<<d)|(x>>(q-d)))&full:x;}
inline int pc(U x){return __builtin_popcountll((V)x)+__builtin_popcountll((V)(x>>64));}
inline int low(U x){V l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll((V)(x>>64));}
inline U bit(int d){return U(1)<<d;}
inline int imod(int d){return d<0?d+q:d>=q?d-q:d;}
void printmask(U a){for(int i=0;i<q;i++)if(a&bit(i))printf("%d,",i);}
void checkB(U B,U C,U S){++checkedB;if(pc(S)!=s)return;for(U v=C;v;v&=v-1)if(pc(rot(C,low(v))&S)>g)return; ++witnesses;printf("WITNESS q=%d B=",q);printmask(B);printf(" C=");printmask(C);puts("");fflush(stdout);}
bool degrees(U C,U S){for(U v=C;v;v&=v-1)if(pc(rot(C,low(v))&S)>g)return false;return true;}
int r[64]={};
bool captest(U C,U B,U pool,int need){
 int np=pc(pool);
 for(int d=1;d<=(q-1)/2;d++)if(r[d]&&r[d]<=g){
  int z=cap[r[d]];
  U Q=rot(C,d); if(pc(B&Q)+std::max(0,need-(np-pc(pool&Q)))>z)return false;
  Q=rot(C,q-d);if(pc(B&Q)+std::max(0,need-(np-pc(pool&Q)))>z)return false;
 }
 return true;
}
void enumB(U pool,U B,int need,U C,U S){if(!need){checkB(B,C,S);return;}if(!captest(C,B,pool,need))return;
 while(pc(pool)>=need){U x=pool&-pool;pool^=x;int j=low(x);U add=rot(C|B,j)|rot(x,j);U SS=S|add; if(pc(SS)>s)continue;if(!degrees(C,SS))continue;enumB(pool,B|x,need-1,C,SS);}}
void complete(U C,U pool){
 U P=pool;for(U v=pool;v;v&=v-1){int x=low(v);if(!degrees(C,rot(C,x)|bit((2*x)%q)))P^=bit(x);}if(pc(P)<b)return;
 if(!captest(C,0,P,b))return;
 U adj[128]={},sum[128]={};for(U v=P;v;v&=v-1){int x=low(v);sum[x]=rot(C,x)|bit((2*x)%q);}
 for(U v=P;v;v&=v-1){int x=low(v);for(U w=v&(v-1);w;w&=w-1){int y=low(w);U S=sum[x]|sum[y]|bit((x+y)%q);if(pc(S)<=s&&degrees(C,S)){adj[x]|=bit(y);adj[y]|=bit(x);}}}
 bool change=true;while(change){change=false;for(U v=P;v;v&=v-1){int x=low(v);if(pc(adj[x]&P)<b-1){P^=bit(x);change=true;}}if(pc(P)<b)return;}
 int colors=0;U todo=P;while(todo&&colors<b){++colors;U can=todo;while(can){U x=can&-can;todo^=x;can^=x;can&=~adj[low(x)];}}if(colors<b&&!todo)return;
 enumB(P,0,b,C,0);
}
void visit(U C,U tail,int need,V dh,U forbid,int rmax,int count,int energy){++nodes;if(!need){if(r[1]<m||r[1]<rmax||energy<needEnergy)return;++checkedC;int np=pc(full^forbid);maxP=std::max(maxP,np);complete(C,full^forbid);return;}
 while(pc(tail)>=need){U x=tail&-tail;tail^=x;int j=low(x);U CC=C|x;V DD=dh;int M=rmax,E=energy;
  for(U v=C;v;v&=v-1){int d=j-low(v);d=std::min(d,q-d);E+=4*r[d]+2;if(++r[d]>g)DD|=V(1)<<d;M=std::max(M,r[d]);}
  int maxr=r[1]+need-1,rem=c*(c-1)/2-(count+1)*count/2;
  if(maxr>=std::max(m,M)&& E+2*rem*(2*maxr-1)>=needEnergy){
   U F=forbid|x;for(V v=dh;v;v&=v-1){int d=__builtin_ctzll(v);F|=rot(x,d)|rot(x,q-d);}for(V v=DD^dh;v;v&=v-1){int d=__builtin_ctzll(v);F|=rot(CC,d)|rot(CC,q-d);}if(pc(F)<=q-b){
    if((need<=2||q-pc(F)-b<=2)&&!captest(CC,0,full^F,b))++pruned;
    else visit(CC,tail,need-1,DD,F,M,count+1,E);
   }else ++pruned;
  }else ++pruned;
  for(U v=C;v;v&=v-1){int d=j-low(v);d=std::min(d,q-d);--r[d];}
 }
}
int minenergy(int mass,int bins){int k=mass/bins,r=mass%bins;return bins*k*k+r*(2*k+1);}
int main(int argc,char**argv){if(argc!=6)return 2;q=atoi(argv[1]);b=atoi(argv[2]);c=atoi(argv[3]);s=atoi(argv[4]);t=atoi(argv[5]);g=c-t; if(q<3||q>127||q%2==0||c<2||2*c>q||b<1||b+c>q||g<0||t<1||s<1||s>=q)return 2;for(int d=2;d*d<=q;d++)if(q%d==0)return 2;full=bit(q)-1;int u=q-s;
 needEnergy= minenergy(c*c,q);if(t*q>c*u)needEnergy=std::max(needEnergy,minenergy(c*t,u)+minenergy(c*(c-t),s));
 for(m=1;m<c;m++){int E=c*c+c*(c-1);for(int k=1;k<m;k++)E+=2*std::min((c-k)*(c-k-1),c*(c-1)*(m-k)/m);if(E>=needEnergy)break;}if(m==c){puts("energy exclusion");return 0;}
 int K=u+c-3*t;for(int r0=1;r0<=g;r0++){int J=g-r0;cap[r0]=std::min(b,c);if(K<0)cap[r0]=0;else for(int k=J+1;k<=t;k++)cap[r0]=std::min(cap[r0],k+k*K/(k-J));}
 auto begin=std::chrono::steady_clock::now();r[1]=1;V dh=(m>g?2:0);U F=3;if(dh)F|=rot(3,1)|rot(3,q-1);visit(3,full^3^bit(q-1),c-2,dh,F,1,2,c*c+2);double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count();printf("q=%d b=%d c=%d s=%d t=%d m=%d nodes=%llu pruned=%llu C=%llu B=%llu witnesses=%llu maxP=%d sec=%.3f\n",q,b,c,s,t,m,(unsigned long long)nodes,(unsigned long long)pruned,(unsigned long long)checkedC,(unsigned long long)checkedB,(unsigned long long)witnesses,maxP,sec);return witnesses?1:0;}
