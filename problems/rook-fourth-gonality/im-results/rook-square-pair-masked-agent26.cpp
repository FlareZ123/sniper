// Coupled receiver feasibility with an exact mask of requested score losses.
// Derived from rook-square-weighted-agent26.cpp. Unrequested tests return 1
// (conservative), so they never certify a repair.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <unordered_set>
#include <cstdint>
#include <string>
#include <vector>
using namespace std;
constexpr int NEG=-1000000;
int n,b,T,span,W; vector<int> lim,dp,mlim;
long long opt_states=0,pair_states=0;
int ceildiv(int x,int y){return x>=0?(x+y-1)/y:x/y;}
int idx(int i,int last,int tail){return (i*(2*n+1)+last+n)*W+tail+span;}
int opt(int i,int last,int tail){
    if(i==n)return tail==b?0:NEG;
    if(last< -n)return NEG;
    int &z=dp[idx(i,last,tail)];if(z!=NEG-1)return z;
    ++opt_states;z=NEG;
    int r=n-i,lo=max(-n,ceildiv(b-tail,r)),hi=min({last,lim[i+1]-tail,b-tail+n*(r-1)});
    for(int x=lo;x<=hi;++x)z=max(z,max(0,x-(n-1-i)+T)+opt(i+1,x,tail+x));
    return z;
}
int s,k,slack,target;
struct PairState{int i,last,tail,Q,z,f;auto operator<=>(const PairState&)const=default;};
unordered_set<uint64_t> failed;
uint64_t key(PairState a){auto [i,last,tail,Q,z,f]=a;
 assert(i>=0&&i<=n&&last>=-n&&last<=n&&tail>=-span&&tail<=span&&Q>=0&&Q<=n&&z>=0&&z<=n&&f>=0&&f<1000);
 return (((((uint64_t(i)*(2*n+1)+last+n)*W+tail+span)*(n+1)+Q)*(n+1)+z)*1000+f);}
bool poss(PairState S){
    auto [i,last,tail,Q,z,f]=S;
    if(i==n)return tail==b&&Q==s&&z<=s-k&&f==target;
    if(last< -n||f>target||Q>s||Q+n-i<s||z>s-k||f+opt(i,last,tail)<target)return false;
    if(!failed.insert(key(S)).second)return false;++pair_states;
    int r=n-i,lo=max(-n,ceildiv(b-tail,r)),hi=min({last,lim[i+1]-tail,b-tail+n*(r-1)});
    for(int v=lo;v<=hi;++v){int cost=0,neg=0;
        for(int c=1;c<=r;++c){int j=i+c,P=tail+c*v,res=v-(n-j)+T;
            if(P>lim[j])break;cost+=max(0,res);neg+=res<0;if(f+cost>target)break;
            if(j==n&&P!=b)continue;if(j<n&&(b-P>(n-j)*(v-1)||b-P< -n*(n-j)))continue;
            if(f+cost+opt(j,v-1,P)<target)continue;
            for(int q=max(0,s-Q-(n-j));q<=min(c,s-Q);++q){int zz=z+min(q,neg);if(zz>s-k)continue;bool ok=true;
                for(int u=1;u<=c;++u)if(tail+u*v+Q+min(u,q)>mlim[i+u]){ok=false;break;}
                if(ok&&poss({j,v-1,P,Q+q,zz,f+cost}))return true;
            }
        }
    }return false;
}
int main(int argc,char**argv){
    assert(argc==5);n=atoi(argv[2]);assert(n>=2&&n<=32);span=n*n;W=2*span+1;
    lim.resize(n+1);mlim.resize(n+1);dp.resize((n+1)*(2*n+1)*W);
    int den=atoi(argv[3]),maxloss=atoi(argv[4]);assert(den>0&&maxloss>=0&&maxloss<30);
    int w,need;while(cin>>w>>k>>s>>slack>>need){T=w/n+1;b=w%n;assert(w>=0&&T<n&&0<k&&k<=s&&s<=n);
        for(int j=0;j<=n;++j){
            lim[j]=(2*j*b+(2*n-1)*j*(n-j)+(n-1)*j*(n-j)/den)/(2*n);
            mlim[j]=(2*j*(b+s)+(2*n-1)*j*(n-j)+slack+(n-1)*(j*(n-j)+s*(n-s))/den)/(2*n);
        }
        fill(dp.begin(),dp.end(),NEG-1);int v=opt(0,n,0);cout<<w<<' '<<k<<' '<<s<<' '<<slack<<' '<<v;
        for(int loss=0;loss<=maxloss;++loss){if(!(need & (1<<loss))){cout<<" 1";continue;}target=v-loss;failed.clear();cout<<' '<<poss({0,n,0,0,0,0});}cout<<'\n'<<flush;
    }cerr<<"pair opt states "<<opt_states<<", feasibility states "<<pair_states<<'\n';
}
