// New combinatorial sieve; reuse the exact arithmetic tests from Agent35's
// global_radius_sieve_agent35.cpp (no execution of its legacy shell sieve).
#include <tuple>
#include <cstring>
#define main legacy_global_radius_main
#include "global_radius_sieve_agent35.cpp"
#undef main

constexpr int NEW_M=4756;
cpp_int torsion_bound83(int m,int r,int k){
    cpp_int t=1;
    for(int p=2;p<=k;++p)if(k%p==0){
        do{k/=p;}while(k%p==0);
        t*=ppow(p,vp_binom(m,r,p));
    }
    return t;
}
bool first_superlayer_ok83(int m,int r){
    const int w=r+1,k=m/w,d=m%w;
    cpp_int left=d+1,right=cpp_int(w)*torsion_bound83(m,r,k);
    // Compare (d+1)*C(m,r)/C(m,d) <= w*T_k.
    // Ratios are >=1 because d<=r<=m/2, so early rejection is exact.
    for(int i=d+1;i<=r;++i){
        left*=m-i+1; right*=i;
        if(left>right)return false;
    }
    return left<=right;
}
bool direct_layers_ok83(int m,int r){
    cpp_int num=1,denom=1;
    for(int w=r+1;w<=m/2;++w){
        num*=m-w+1; denom*=w;
        const i64 D=i64(m)*(r+1-w)+i64(w)*w;
        if(D<=0)break;
        const i64 L=i64(m)*(r+1)/D;
        if(num>denom*L)return false;
        const i64 K=((num+denom-1)/denom).convert_to<i64>();
        assert(K>=1&&K<=L);
        const i64 b=K*w/m,rem=K*w%m;
        // Exact balanced integer column-load lower bound for pair intersections.
        if(i128(K)*(K-1)*(w-r-1)<i128(m)*b*(b-1)+i128(2)*b*rem)return false;
    }
    return true;
}
void init_arithmetic83(){
    for(int d=2;i64(d)*d<=MOD;++d)assert(MOD%d!=0);
    for(int x=2;x<=M;++x)if(!lp[x]){
        primes.push_back(x);for(int y=x;y<=M;y+=x)lp[y]=x;
    }
    inv[1]=1;
    for(int i=2;i<=M;++i)inv[i]=MOD-i64(MOD/i)*inv[MOD%i]%MOD;
    for(int i=1;i<=M;++i)for(int j=i;j<=M;j+=i)divs[j].push_back(i);
}
int main(int argc,char**argv){
    const bool coding_only=argc==2&&std::strcmp(argv[1],"--coding-only")==0;
    assert(argc==1||coding_only);
    if(coding_only){
        i64 c[3]={};int maxm=0,maxr=0;
        for(int m=4;m<=NEW_M;++m)for(int r=max(2,m/71+1);r<=m/2-1;++r){
            ++c[0];if(!first_superlayer_ok83(m,r))continue;
            ++c[1];if(!direct_layers_ok83(m,r))continue;
            ++c[2];maxm=m;maxr=max(maxr,r);
        }
        assert(c[0]==5493081&&c[1]==41494&&c[2]==3906);
        assert(maxm==4691&&maxr==67);
        fprintf(stderr,"coding-only: %lld %lld %lld; maxm=%d maxr=%d\n",c[0],c[1],c[2],maxm,maxr);
        return 0;
    }
    init_arithmetic83();
    i64 c[9]={};int top=0;vector<int> central={2,3,4,5,8,9,11,23,32,39};
    vector<tuple<int,int,int>> survivors;
    for(int m=4;m<=NEW_M;++m)for(int r=max(2,m/71+1);r<=m/2;++r){
        ++c[0];
        if(m==2*r+1)continue;
        if(m==2*r&&find(central.begin(),central.end(),r)==central.end())continue;
        if(!first_superlayer_ok83(m,r))continue;++c[1];
        if(!direct_layers_ok83(m,r))continue;++c[2];
        if(!smooth_ok(m,r))continue;++c[3];
        if(!aug_ok(m,r))continue;++c[4];
        if(!common_ok(m,r))continue;++c[5];
        if(!one_exception_ok(m,r))continue;++c[6];
        bool parity=false;
        if(vp_binom(m,r,2)){
            auto b=parity_roots_mod(m,r);
            if(b.empty())continue;
            parity=(m%2==0&&b.size()==1&&b[0]==m/2);
        }
        ++c[7];
        if(balanced_cert(m,r,m,parity)||(m%2==0&&balanced_cert(m,r,m/2,parity)))continue;
        ++c[8];top=max(top,r);survivors.emplace_back(m,r,int(parity));
        printf("%d %d %d\n",m,r,int(parity));
    }
    const i64 counts[]={5497834,41504,3916,543,202,186,83,50,37};
    for(int i=0;i<9;++i)assert(c[i]==counts[i]);
    const vector<tuple<int,int,int>> expected={
        {4,2,0},{6,3,0},{8,4,0},{10,5,0},{16,2,0},{16,8,0},
        {18,9,0},{22,11,0},{27,3,0},{46,23,0},{64,2,0},{64,32,0},
        {78,39,0},{125,5,0},{126,7,1},{160,5,1},{162,3,0},{250,5,1},
        {288,9,1},{343,7,0},{351,15,0},{375,7,0},{441,16,0},{495,15,0},
        {550,11,1},{768,13,1},{910,23,1},{960,25,1},{1288,29,1},
        {1296,21,1},{1350,25,1},{1650,27,1},{1701,36,0},{1860,37,1},
        {2210,32,0},{2431,37,0},{2926,47,1}
    };
    assert(top==47&&survivors==expected);
    fprintf(stderr,"combined:");for(auto x:c)fprintf(stderr," %lld",x);
    fprintf(stderr,"; maxr=%d\n",top);
    return 0;
}
