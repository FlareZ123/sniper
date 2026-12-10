#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;using V=uint8_t;using W=uint64_t;
constexpr int INF=1000000;
int pc(W x){return __builtin_popcountll(x);}
int sb(W x){assert(x);return __builtin_ctzll(x);}
template<class F> void enumerate(U inc,U rem,const F& f){
    if(!rem){f(inc);return;}
    int x=31-__builtin_clz(rem);U bit=U(1)<<x;rem^=bit;
    if(inc&bit){enumerate(inc,rem,f);return;}
    enumerate(inc,rem,f);U next=inc|bit;
    for(U m=inc;m;m&=m-1)next|=U(1)<<(x&sb(m));
    enumerate(next,rem,f);
}
void trace(){
    int dp[2][256];fill(dp[0],dp[0]+256,INF);fill(dp[1],dp[1]+256,INF);
    vector<int>Cfam;
    enumerate(0,255,[&](U F){
        int z=0;for(U m=F;m;m&=m-1)z+=2-2*pc(sb(m));
        dp[0][F]=z;if(F&1){dp[1][F]=z;Cfam.push_back(F);}
    });
    assert(Cfam.size()==90);
    for(int j=0;j<2;j++)for(int i=0;i<8;i++)for(int x=0;x<256;x++)if(x>>i&1)
        dp[j][x]=min(dp[j][x],dp[j][x^(1<<i)]);
    U base=1;for(int i=0;i<5;i++)base|=U(1)<<(1<<i);
    uint64_t n=0,ref=0,fail=0;int mn=INF;
    enumerate(0,~U(0),[&](U H){
        if((H&base)!=base)return;++n;U A=0;
        for(int x=0;x<32;x++){
            bool ok=true;for(U m=H;m;m&=m-1)if(!(H>>(x&sb(m))&1)){ok=false;break;}
            if(ok)A|=U(1)<<x;
        }
        V Af[4]={},Hf[4]={};
        for(int p=0;p<4;p++)for(int x=0;x<8;x++){
            if(A>>(4*x+p)&1)Af[p]|=1<<x;if(H>>(4*x+p)&1)Hf[p]|=1<<x;
        }
        int phiH=0;for(U m=H;m;m&=m-1)phiH+=4-2*pc(sb(m)>>2);
        int e=dp[1][Af[0]];for(int p=1;p<4;p++)e+=dp[0][Af[p]];
        int z=phiH+e+2*(pc(H)-pc(Af[3]));
        if(z<0){
            ++ref;int best=INF;V compat[4][8]={};
            for(int p=0;p<4;p++)for(int x=0;x<8;x++)for(int y=0;y<8;y++)
                if(Hf[p]>>(x&y)&1)compat[p][x]|=1<<y;
            for(int C:Cfam)if(!(C&~Af[3])){
                int t=phiH+2*(pc(H)-pc(C));
                for(int p=0;p<4;p++){
                    V B=Af[p];for(U m=C;m;m&=m-1)B&=compat[p][sb(m)];
                    if(dp[p==0][B]==INF){t=INF;break;}t+=dp[p==0][B];
                }
                best=min(best,t);
            }
            // Infeasible C or fiber choices can be discarded.
            z=max(z,best);
        }
        mn=min(mn,z);if(z<0)++fail;
    });
    cout<<"five-root trace baseline="<<n<<" refinements="<<ref<<" min="<<mn<<" failures="<<fail<<"\n";
    assert(n==1405050&&fail==0&&mn>=0);
}
// t children, nparents of the two singleton prerequisites present.
// First 6-t labels are singleton roots; parents are first among them.
int minphi(int t,int nparents){
    int roots=6-t,exclude=(1<<nparents)-1;W M=1;
    for(int i=0;i<roots;i++)M|=W(1)<<(1<<i);
    if(nparents==2)for(int j=0;j<t;j++)M|=W(1)<<((1<<(roots+j))|3);
    int c[64];vector<int> neg;
    for(int x=0;x<64;x++){
        c[x]=6-pc(exclude)-2*pc(x&~exclude);if(c[x]>=0)continue;
        if(x>>roots&&(nparents<2||(x&3)!=3))continue;
        neg.push_back(x);
    }
    assert(neg.size()<=21);vector<W> cl(size_t(1)<<neg.size());int best=INF;
    for(size_t i=0;i<cl.size();i++){
        if(i){size_t b=i&-i;int x=neg[sb(b)];W old=cl[i^b],z=old|(W(1)<<x);
            for(W m=old;m;m&=m-1)z|=W(1)<<(x&sb(m));cl[i]=z;}
        int z=0;for(W m=cl[i]|M;m;m&=m-1)z+=c[sb(m)];best=min(best,z);
    }
    return best;
}
// Six singleton roots, one excluded. Enumerate only branches with a
// potentially negative final sum (all remaining negative contributions).
int a[64];vector<int> order;W negmask;uint64_t nodes=0,bad=0;int rootmin=0;
int sum(W x){int z=0;while(x){int i=sb(x);x&=x-1;z+=a[i];}return z;}
void rec(int idx,W inc,int s,int lower){
    ++nodes;if(s+lower>=0)return;
    if(idx==(int)order.size()){++bad;rootmin=min(rootmin,s);return;}
    int x=order[idx];W bit=W(1)<<x;
    if(inc&bit){rec(idx+1,inc,s,lower);return;}
    rec(idx+1,inc,s,lower-min(0,a[x]));W next=inc|bit;
    for(W m=inc;m;m&=m-1)next|=W(1)<<(x&sb(m));
    W added=next^inc;rec(idx+1,next,s+sum(added),lower-sum(added&negmask));
}
void rootonly(){
    W base=1;for(int i=0;i<6;i++)base|=W(1)<<(1<<i);
    for(int x=0;x<64;x++){
        a[x]=5-2*pc(x&~1);if(a[x]<0)negmask|=W(1)<<x;
        if(!(base>>x&1))order.push_back(x);
    }
    sort(order.begin(),order.end(),[](int x,int y){return pc(x)>pc(y)||(pc(x)==pc(y)&&x>y);});
    rec(0,base,sum(base),sum(negmask));
    cout<<"one-excluded root-only nodes="<<nodes<<" negative="<<bad<<" min="<<rootmin<<"\n";
    assert(rootmin>=-11);
}
int main(){
    trace();rootonly();int both[]={0,6,10,10,10};
    for(int t=1;t<=6;t++)for(int p=0;p<=min(2,6-t);p++){
        int z=minphi(t,p);cout<<"mixed t="<<t<<" parents="<<p<<" min="<<z<<"\n";
        assert(z>=(p==2?both[t]:0));
    }
    cout<<"PASS common-two-prerequisite certificate\n";
}
