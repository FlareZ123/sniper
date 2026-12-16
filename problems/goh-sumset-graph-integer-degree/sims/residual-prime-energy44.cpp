#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <chrono>
#include <vector>
using U=__uint128_t; using V=uint64_t;
int q,b,c,s,t,g,m; U full; V checkedC=0,checkedB=0,witnesses=0,nodes=0,pruned=0;int maxP=0;
inline U rot(U x,int d){return d?((x<<d)|(x>>(q-d)))&full:x;}
inline int pc(U x){return __builtin_popcountll((V)x)+__builtin_popcountll((V)(x>>64));}
inline int low(U x){V l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll((V)(x>>64));}
inline U bit(int d){return U(1)<<d;}
void printmask(U a){for(int i=0;i<q;i++)if(a&bit(i))printf("%d,",i);}
void checkB(U B,U C,U S){++checkedB;if(pc(S)!=s)return;for(U v=C;v;v&=v-1)if(pc(rot(C,low(v))&S)>g)return; ++witnesses;printf("WITNESS q=%d B=",q);printmask(B);printf(" C=");printmask(C);puts("");fflush(stdout);}
void enumB(U pool,U B,int need,U C,U S){if(!need){checkB(B,C,S);return;}while(pc(pool)>=need){U x=pool&-pool;pool^=x;int j=low(x);U add=rot(C|B,j)|rot(x,j);U SS=S|add; if(pc(SS)>s)continue;bool good=true;for(U v=C;v;v&=v-1)if(pc(rot(C,low(v))&SS)>g){good=false;break;}if(!good)continue;enumB(pool,B|x,need-1,C,SS);}}
int r[64]={};
// dh uses V because the distances lie in [1,(q-1)/2]. Direction 1 is known heavy in the completed C.
void visit(U C,U tail,int need,V dh,U forbid,int rmax){++nodes;if(!need){if(r[1]<m||r[1]<rmax)return;++checkedC;int np=pc(full^forbid);maxP=std::max(maxP,np);enumB(full^forbid,0,b,C,0);return;}while(pc(tail)>=need){U x=tail&-tail;tail^=x;int j=low(x);U CC=C|x;V DD=dh;int M=rmax;for(U v=C;v;v&=v-1){int d=j-low(v);d=std::min(d,q-d);if(++r[d]>g)DD|=V(1)<<d;M=std::max(M,r[d]);}if(r[1]+need-1>=std::max(m,M)){U F=forbid|x;for(V v=dh;v;v&=v-1){int d=__builtin_ctzll(v);F|=rot(x,d)|rot(x,q-d);}for(V v=DD^dh;v;v&=v-1){int d=__builtin_ctzll(v);F|=rot(CC,d)|rot(CC,q-d);}if(pc(F)<=q-b)visit(CC,tail,need-1,DD,F,M);else ++pruned;}else ++pruned;for(U v=C;v;v&=v-1){int d=j-low(v);d=std::min(d,q-d);--r[d];}}}
int main(int argc,char**argv){if(argc!=6)return 2;q=atoi(argv[1]);b=atoi(argv[2]);c=atoi(argv[3]);s=atoi(argv[4]);t=atoi(argv[5]);g=c-t; if(q<3||q>127||q%2==0||c<2||c>=q||b<1||b+c>q||g<0||t<1||s<1||s>=q)return 2;for(int d=2;d*d<=q;d++)if(q%d==0)return 2;full=bit(q)-1;int u=q-s;int num=c*(t*t-u),den=u*(c-1);m=std::max(1,(num+den-1)/den);if(m>c-1){puts("energy exclusion");return 0;}auto begin=std::chrono::steady_clock::now();r[1]=1;V dh=(m>g?2:0);U F=3;if(dh)F|=rot(3,1)|rot(3,q-1);visit(3,full^3^bit(q-1),c-2,dh,F,1);double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count();printf("q=%d b=%d c=%d s=%d t=%d m=%d nodes=%llu pruned=%llu C=%llu B=%llu witnesses=%llu maxP=%d sec=%.3f\n",q,b,c,s,t,m,(unsigned long long)nodes,(unsigned long long)pruned,(unsigned long long)checkedC,(unsigned long long)checkedB,(unsigned long long)witnesses,maxP,sec);return witnesses?1:0;}
