// Exact certificate for g(1,10)=1130 and unique extremal stable offset.
// Build: c++ -O3 -std=c++17 cert10.cpp -o cert10 && ./cert10
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int N=30000000, INF=65535;
constexpr I B=25937424600LL, A=11000000000000LL;
I coin(int b){I v=1;for(int j=0;j<10;j++)v*=b;return (v-1)/11;}
vector<uint16_t>d(N+1,INF);
vector<I> hi;
vector<bool> ok;
I L;int W,remaining;
// Every accepted offset is an explicit sum of q high coins and a
// certified low-coin DP representation. Pruning never creates witnesses.
void cover(int i,I s,int t){
    if(!remaining || t<0 || s>L+W-1)return;
    if(i<0){
        I lo=max<I>(0,s-L),up=min<I>(W-1,s+N-L);
        for(I j=lo;j<=up;j++)if(!ok[j]&&d[L+j-s]<=t){ok[j]=true;--remaining;}
        return;
    }
    if(s+hi[i]*t<L-N)return;
    int qmax=min<I>(t,(L+W-1-s)/hi[i]);
    for(int q=qmax;q>=0&&remaining;q--)cover(i-1,s+q*hi[i],t-q);
}
int main(){
    vector<int> low;
    for(int b=2;coin(b)<=N;b++)if(b%11)low.push_back(coin(b));
    d[0]=0;
    for(int n=1;n<=N;n++)for(int x:low){
        if(x>n)break;
        if(d[n-x]!=INF)d[n]=min<int>(d[n],d[n-x]+1);
    }
    int m=0,cnt=0,arg=-1,F=0;I genus=0;
    for(int n=0;n<=N;n++){
        if(d[n]==INF){F=n;++genus;continue;}
        if(d[n]>m){m=d[n];cnt=0;}
        if(d[n]==m){++cnt;arg=n;}
    }
    assert(m==1120&&cnt==1&&arg==970388&&F==493763&&genus==246882);
    cout<<"low DP: max="<<m<<" count="<<cnt<<" arg="<<arg<<" F="<<F<<" genus="<<genus<<"\n";
    // Any integer in [l,r] has a <=t term representation. Adding
    // 0,...,q copies of a coin x<=r-l+1 extends to [l,r+qx].
    I l=12916584,r=N;int t=200;
    for(I n=l;n<=r;n++)assert(d[n]<=t);
    for(auto [b,q]:vector<pair<int,int>>{{6,2},{7,3},{8,3},{9,2},{10,6},{12,2},{13,1},{14,1},{15,1},{16,1},{17,1},{18,1},{19,1}}){
        I x=coin(b);assert(b%11&&x<=r-l+1);r+=q*x;t+=q;
    }
    assert(r>=A/11&&t==225);
    cout<<"interval: ["<<l<<","<<r<<"] terms <= "<<t<<"\n";
    // A block A,...,A+1079 with <=50 shifted-power summands.
    for(int j=0;j<11;j++){
        I s=A+(11-j-A%11)%11;
        assert((s-j*B)%11==0);
        L=(s-j*B)/11;W=(A+1079-s)/11+1;
        hi.clear();for(int b=2;coin(b)<=L+W-1;b++)if(b%11&&coin(b)>N)hi.push_back(coin(b));
        ok.assign(W,false);remaining=W;cover(int(hi.size())-1,0,40);
        assert(!remaining&&all_of(ok.begin(),ok.end(),[](bool z){return z;}));
        cout<<"bridge residue "<<j<<" width "<<W<<" covered\n";
    }
    cout<<"PASS g(1,10)=1130, unique extremal offset "<<10*B+11*970388LL<<"\n";
}
