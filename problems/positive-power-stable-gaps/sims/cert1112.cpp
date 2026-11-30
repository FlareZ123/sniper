// Exact k=11 and k=12 stabilization certificates. GCC/Clang C++17.
// c++ -O3 -std=c++17 cert1112.cpp -o cert1112 && ./cert1112
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
constexpr int N=60000000, INF=65535;
I powi(I b,int k){I x=1;while(k--)x*=b;return x;}
string str(I x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
void run(int k,int D,vector<pair<int,int>> caps,int maxd,int arg,int L,int t){
    auto p=[&](int b){return powi(b,k)-1;};
    int a=p(2)/D,b=p(3)/D;
    assert(gcd(a,b)==1);
    int F=a*b-a-b,G=(a-1)*(b-1)/2;
    // Membership in the two-generator normalized monoid via the unique
    // b-coefficient modulo a; other coefficients are nonnegative.
    vector<int> minrep(a,-1);
    for(int j=0;j<a;j++)minrep[(j*b)%a]=j*b;
    auto inH=[&](I x){return x>=0&&x>=minrep[x%a];};
    vector<I> w(D,-1),reps{0};int capsum=0;
    for(auto [base,cap]:caps){vector<I>next;for(I x:reps)for(int j=0;j<=cap;j++)next.push_back(x+j*p(base));reps=move(next);capsum+=cap;}
    assert((int)reps.size()==D);
    for(I x:reps){int r=x%D;assert(w[r]<0);w[r]=x;}
    I X=*max_element(w.begin(),w.end()),fullF=X+I(D)*F,genus=I(D)*G;
    assert(w[0]==0);
    for(int r=0;r<D;r++){
        assert(w[r]>=r&&w[r]%D==r);genus+=(w[r]-r)/D;
        for(int s=0;s<D;s++)assert(inH((w[r]+w[s]-w[(r+s)%D])/D));
    }
    for(int n=2;p(n)<=fullF;n++)assert(inH((p(n)-w[p(n)%D])/D));
    cout<<"k="<<k<<" Frobenius="<<str(fullF)<<" genus="<<str(genus)<<"\n";
    vector<int>coins;
    for(int n=2;p(n)<=I(D)*N;n++)if(p(n)%D==0)coins.push_back(p(n)/D);
    vector<uint16_t>d(N+1,INF);d[0]=0;
    for(int n=1;n<=N;n++)for(int x:coins){if(x>n)break;if(d[n-x]!=INF)d[n]=min<int>(d[n],d[n-x]+1);}
    int m=0,cnt=0,at=-1;
    for(int n=0;n<=N;n++){
        assert((d[n]!=INF)==inH(n));
        if(d[n]==INF)continue;
        if(d[n]>m){m=d[n];cnt=0;}
        if(d[n]==m){++cnt;at=n;}
    }
    assert(m==maxd&&cnt==1&&at==arg);
    cout<<"DP max="<<m<<" count="<<cnt<<" arg="<<at<<"\n";
    for(int n=L;n<=N;n++)assert(d[n]<=t);
    I R=N,A=X+I(D)*L,goal=powi(16*k,k);
    // Deterministic extension through successive residue-zero bases.
    for(int n=2;I(D)*R-A+1<goal;n++){
        if(p(n)%D)continue;
        int next=n+1;while(p(next)%D)next++;
        I x=p(n)/D,z=p(next)/D;
        assert(x<=R-L+1);
        I need=min((A+goal+D-1)/D-L+1,z);
        I q=max<I>(0,(need-(R-L+1)+x-1)/x);
        R+=q*x;t+=int(q);
    }
    assert(I(D)*R-A+1>=goal);
    int seed=t+capsum;
    assert(seed+300<maxd+capsum);
    cout<<"seed A="<<str(A)<<" R="<<str(R)<<" length<="<<seed<<"\n";
    cout<<"PASS g(1,"<<k<<")="<<maxd+capsum<<" unique extremal="<<str(X+I(D)*arg)<<"\n";
}
int main(){run(11,23,{{5,22}},2138,1224770,2595727,1000);run(12,455,{{5,4},{7,6},{13,12}},1193,40871,40872,700);}
