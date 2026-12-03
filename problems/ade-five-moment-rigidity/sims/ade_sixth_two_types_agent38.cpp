#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
using I=int64_t; using V=array<I,7>;
struct R{V c;int rank;};
I C(int n,int k){if(k<0||n<k)return 0; I v=1;for(int i=1;i<=k;i++)v=v*(n-i+1)/i;return v;}
V A[150]; vector<R> small; I nodes,window,tests,hits; int p,n;V target;
void genSmall(int r,int minr,V v){small.push_back({v,r});for(int k=minr;r+k<=p;k++){V w=v;for(int j=0;j<7;j++)w[j]+=A[k][j];genSmall(r+k,k,w);}}
void genLarge(int r,int minr,V v){
    nodes++;
    I center=target[6]+v[6]; I lo=center-p/7,hi=center+(n-r)/7;
    auto it=lower_bound(small.begin(),small.end(),lo,[](const R& a,I x){return a.c[6]<x;});
    for(;it!=small.end()&&it->c[6]<=hi;it++){
        window++;int pp=p-it->rank,nn=n-r;
        I z7=center-it->c[6];if(z7>pp/7||z7<-(nn/7))continue;
        tests++;bool ok=true;
        for(int j=6;j>=0;j--){I z=target[j]-it->c[j]+v[j];int k=j+1;
            if(z>pp/k||z<-(nn/k)){ok=false;break;}
            if(z>=0)pp-=int(z)*k;else nn+=int(z)*k;
        }
        if(ok){hits++;cerr<<"completion at rank residuals "<<it->rank<<" "<<r<<"\n";}
    }
    for(int k=minr;r+k<=n;k++){V w=v;for(int j=0;j<7;j++)w[j]+=A[k][j];genLarge(r+k,k,w);}
}
I count(int b){vector<I> dp(b+1);dp[0]=1;for(int k=8;k<=b;k++)for(int j=k;j<=b;j++)dp[j]+=dp[j-k];I sum=0;for(auto x:dp)sum+=x;return sum;}
int main(){int N,num;cin>>N>>num;assert(N==149&&num==7);for(int r=8;r<=N;r++)for(int j=1;j<=7;j++)A[r][j-1]=((7-j)%2?-1:1)*C(r,j)*C(r-j-1,7-j);
    for(int id=0;id<num;id++){
        cin>>p>>n;for(auto& x:target)cin>>x;assert(cin.good());if(p>n){swap(p,n);for(auto& x:target)x=-x;}
        small.clear();genSmall(0,8,V{});assert((I)small.size()==count(p));sort(small.begin(),small.end(),[](const R&a,const R&b){return a.c[6]<b.c[6];});
        nodes=window=tests=hits=0;genLarge(0,8,V{});assert(nodes==count(n));
        cout<<"case "<<id<<" budgets "<<p<<","<<n<<" residuals "<<small.size()<<","<<nodes<<" windows "<<window<<" exact tests "<<tests<<" hits "<<hits<<endl;
        assert(hits==0);
    }
}
