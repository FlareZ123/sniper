#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using U=uint32_t;
int q; U full; std::vector<std::vector<U>> mult;
U rot(U x,int n){return ((x<<n)|(x>>(q-n)))&full;}
int pc(U x){return __builtin_popcount(x);} int bit(U x){return __builtin_ctz(x);}
U transform(U x,int d){U y=0;while(x){int i=bit(x);x&=x-1;y|=mult[d][i];}return y;}
bool canon(U b){if(pc(b)>1&&!(b&2))return false;for(U xs=b;xs;xs&=xs-1){int x=bit(xs);U shift=rot(b,(q-x)%q);for(int d=1;d<q;d++)if(transform(shift,d)<b)return false;}return true;}
int main(int argc,char**argv){for(int ai=1;ai<argc;ai++){q=atoi(argv[ai]);assert(q==17||q==19);full=(1u<<q)-1;mult.assign(q,std::vector<U>(q));for(int d=1;d<q;d++)for(int i=0;i<q;i++)mult[d][i]=1u<<((d*i)%q);int bn=0,bs=1,bb=0,bc=0,bt=0;U bm=0,cm=0;unsigned long long nb=0,nc=0,posit=0;for(U B=1;B<=full;B+=2){int b=pc(B);if(2*b>=q||!canon(B))continue;nb++;U BB=0;for(U x=B;x;x&=x-1)BB|=rot(B,bit(x));U avail=full^B;for(U C=avail;C;C=(C-1)&avail){int c=pc(C);if(2*b+c-1>=q||c<2)continue;nc++;U S=BB;for(U x=B;x;x&=x-1){S|=rot(C,bit(x));if(S==full)break;}if(S==full)continue;int s=pc(S),t=c;for(U x=C;x;x&=x-1){int i=bit(x);t=std::min(t,c-pc(C&rot(S,(q-i)%q)));if(t==0)break;}if(t<=0||t==c)continue;posit++;if(b*t*bs>bn*s){bn=b*t;bs=s;bb=b;bc=c;bt=t;bm=B;cm=C;}}}printf("q=%d canonicalB=%llu checkedC=%llu positiveNonclique=%llu max=%d/%d b=%d c=%d t=%d Bmask=%u Cmask=%u\n",q,nb,nc,posit,bn,bs,bb,bc,bt,bm,cm);assert((q==17&&11*bn==9*bs)||(q==19&&13*bn==12*bs));}}
