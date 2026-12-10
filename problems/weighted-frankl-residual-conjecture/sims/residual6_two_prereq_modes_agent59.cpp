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
void trace(int mode){
    int dp[2][256];fill(dp[0],dp[0]+256,INF);fill(dp[1],dp[1]+256,INF);
    vector<int>Cfam;
    enumerate(0,255,[&](U F){
        int z=0;for(U m=F;m;m&=m-1)z+=2-2*pc(sb(m));
        dp[0][F]=z;if(F&1){dp[1][F]=z;Cfam.push_back(F);}
    });
    assert(Cfam.size()==90);
    for(int j=0;j<2;j++)for(int i=0;i<8;i++)for(int x=0;x<256;x++)if(x>>i&1)
        dp[j][x]=min(dp[j][x],dp[j][x^(1<<i)]);
    U base=1;for(int i=2;i<5;i++)base|=U(1)<<(1<<i);
    if(mode!=2)base|=U(1)<<1;
    if(mode==0)base|=U(1)<<2;
    else base|=U(1)<<3;
    auto allowed=[&](int x){return mode==0||(mode==1?(!(x&2)||(x&1)):((x&3)==0||(x&3)==3));};
    U permitted=0;for(int x=0;x<32;x++)if(allowed(x))permitted|=U(1)<<x;
    uint64_t n=0,ref=0,fail=0;int mn=INF;
    enumerate(0,permitted,[&](U H){
        if((H&base)!=base)return;++n;U A=0;
        for(int x=0;x<32;x++){
            bool ok=allowed(x);for(U m=H;m;m&=m-1)if(!(H>>(x&sb(m))&1)){ok=false;break;}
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
    const uint64_t expected[]={1405050,33614,1090};
    assert(n==expected[mode]&&fail==0&&mn>=0);
}
// t children, nparents of the two singleton prerequisites present.
// First 6-t labels are singleton roots; parents are first among them.
int minphi(int t,int nparents,int mode){
    int roots=6-t,exclude=(1<<nparents)-1;W M=1;
    for(int i=nparents;i<roots;i++)M|=W(1)<<(1<<i);
    if(nparents==2){if(mode!=2)M|=W(1)<<1;if(mode==0)M|=W(1)<<2;else M|=W(1)<<3;}
    else if(nparents==1 && mode!=2)M|=W(1)<<1;
    if(nparents==2)for(int j=0;j<t;j++)M|=W(1)<<((1<<(roots+j))|3);
    int c[64];vector<int> neg;
    for(int x=0;x<64;x++){
        c[x]=6-pc(exclude)-2*pc(x&~exclude);if(c[x]>=0)continue;
        if(x>>roots&&(nparents<2||(x&3)!=3))continue;
        if(nparents==2&&mode==1&&(x&2)&&!(x&1))continue;
        if(nparents==2&&mode==2&&((x&3)==1||(x&3)==2))continue;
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
int main(){
    const int lower[3][5]={{0,6,10,10,10},{0,8,10,10,8},{0,4,6,6,4}};
    for(int mode=0;mode<3;mode++){
        cout<<"mode="<<mode<<endl;trace(mode);
        for(int t=1;t<=4;t++){
            int z=minphi(t,2,mode);cout<<"mixed t="<<t<<" min="<<z<<endl;
            assert(z>=lower[mode][t]);
        }
    }
    cout<<"PASS all three prerequisite pair structures\n";
}
