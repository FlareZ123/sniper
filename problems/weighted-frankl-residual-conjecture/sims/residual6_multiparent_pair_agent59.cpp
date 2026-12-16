#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;
using U=uint32_t;using V=uint16_t;using W=uint64_t;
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
int dp[65536],dp2[65536];vector<pair<U,int>> fam;
void cross_parent(){
    fill(dp,dp+65536,INF);fill(dp2,dp2+65536,INF);
    enumerate(U(0),U(65535),[](U F){
        if(!(F&1))return;
        int s=0,t=0;
        for(U m=F;m;m&=m-1){int x=sb(m);s+=1-2*pc(x>>1);t+=2-2*pc(x);}
        dp[F]=s;dp2[F]=t;fam.push_back({F,s});
    });
    assert(fam.size()==4542);
    for(int i=0;i<16;i++)for(int x=0;x<65536;x++)if(x>>i&1){
        dp[x]=min(dp[x],dp[x^(1<<i)]);dp2[x]=min(dp2[x],dp2[x^(1<<i)]);
    }
    U base=1;for(int i=0;i<5;i++)base|=U(1)<<(1<<i);
    uint64_t n=0,cross=0,fail=0;int mi=INF,mi2=INF;U worst=0,worst2=0;
    enumerate(U(0),~U(0),[&](U H){
        if((H&base)!=base)return;++n;
        U A=0;
        for(int x=0;x<32;x++){
            bool ok=true;for(U m=H;m;m&=m-1)if(!(H>>(x&sb(m))&1)){ok=false;break;}
            if(ok)A|=U(1)<<x;
        }
        // Both parents r=bit0,s=bit1 in the five-root domain; the
        // extension by p forces r, by q forces s. Other parent first
        // in each projected four-bit fiber (bit0 has zero score).
        V A1=0,A2=0;int exp1[16],exp2[16];
        for(int x=0;x<16;x++){
            exp1[x]=2*x+1;exp2[x]=(x&1)|((x&14)<<1)|2;
            if(A>>exp1[x]&1)A1|=V(1)<<x;
            if(A>>exp2[x]&1)A2|=V(1)<<x;
        }
        int s=0,t=0;
        for(U m=H;m;m&=m-1){int x=sb(m);s+=10-4*pc(x)+2*pc(x&3);t+=11-4*pc(x)+2*(x&1);}
        // s and dp: both parents present. t and dp2: r present only;
        // the second child is absent from every section member.
        int v=s+dp[A1]+dp[A2],v2=t+dp2[A1];
        if(v<-10){
            ++cross;V cp[16]={};
            for(int a=0;a<16;a++)for(int b=0;b<16;b++)
                if(H>>(exp1[a]&exp2[b])&1)cp[a]|=V(1)<<b;
            int lo=INF;
            for(auto [E,z]:fam)if(!(E&~U(A1))){
                V B=A2;for(U m=E;m;m&=m-1)B&=cp[sb(m)];
                assert(dp[B]<INF);lo=min(lo,s+z+dp[B]);
            }
            assert(lo<INF);v=max(v,lo);
        }
        if(v<mi){mi=v;worst=H;}if(v2<mi2){mi2=v2;worst2=H;}
        if(v<-10||v2<-10)++fail;
    });
    cout<<"cross-parent baseline "<<n<<" refinements "<<cross<<" failures "<<fail
        <<" both-parent minimum "<<mi<<" one-parent minimum "<<mi2<<"\n";
    assert(n==1405050&&fail==0&&mi>=-10&&mi2>=-10);
}
// Two children p=4,q=5, four singleton roots 0..3. Parent indices
// r,s are distinct or absent (-1). Score excludes the indicated parent.
int phi_min(int r,int s,int excluded){
    W M=1;for(int i=0;i<4;i++)M|=W(1)<<(1<<i);
    if(r>=0)M|=W(1)<<(16|(1<<r));
    if(s>=0)M|=W(1)<<(32|(1<<s));
    int c[64];vector<int> neg;
    for(int x=0;x<64;x++){
        c[x]=(excluded<0?6-2*pc(x):5-2*pc(x&~(1<<excluded)));
        if((x&16)&&(r<0||!(x>>r&1)))continue;
        if((x&32)&&(s<0||!(x>>s&1)))continue;
        if(c[x]<0)neg.push_back(x);
    }
    assert(neg.size()<=16);
    vector<W> cl(size_t(1)<<neg.size());
    int best=INF;
    for(size_t i=0;i<cl.size();i++){
        if(i){size_t b=i&-i;int x=neg[sb(b)];W old=cl[i^b],v=old|(W(1)<<x);
            for(W m=old;m;m&=m-1)v|=W(1)<<(x&sb(m));cl[i]=v;}
        int z=0;for(W m=cl[i]|M;m;m&=m-1)z+=c[sb(m)];best=min(best,z);
    }
    return best;
}
int main(){
    cross_parent();
    for(auto [r,s]:vector<pair<int,int>>{{0,1},{0,-1},{-1,-1}}){
        int a=phi_min(r,s,r),b=phi_min(r,s,s);
        cout<<"two-child parents "<<r<<","<<s<<" minima "<<a<<","<<b<<"\n";
        assert(a>=0&&b>=0);
    }
    cout<<"PASS distinct-parent pair certificate\n";
}
