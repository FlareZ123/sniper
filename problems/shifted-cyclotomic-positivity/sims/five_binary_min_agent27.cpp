#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using Key=uint64_t;
constexpr int K=5,B=10;
constexpr Key MASK=(1ULL<<B)-1;
vector<int> unpack(Key q){
    vector<int> a;
    while(q){a.push_back(q&MASK);q>>=B;}
    return a;
}
Key ins(Key q,int v){
    auto a=unpack(q);
    if(find(a.begin(),a.end(),v)!=a.end())return 0;
    assert(a.size()<K);
    a.push_back(v);
    sort(a.begin(),a.end());
    Key r=0;
    for(auto it=a.rbegin();it!=a.rend();++it)r=(r<<B)|*it;
    return r;
}
int main(int argc,char**argv){
    int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):66;
    if(lo<1||hi<lo||hi>66)return 2;
    long long covered=0,pol=0,gap=0,neg=0;
    for(int m=lo;m<=hi;m++){
        vector<vector<int>> E(m+1),R(m+1);
        for(int i=1;i<=m;i++)
            for(int n=((m/i)+1)*i;n<=2*m;n+=i){
                int j=n-m; E[i].push_back(j); R[j].push_back(i);
            }
        vector<unordered_set<Key>> sets(K+1),cycles(K+1);
        vector<bool> vis(m+1);
        function<void(int,int,Key,int)> dfs=[&](int s,int x,Key q,int k){
            for(int y:E[x]){
                if(y==s)cycles[k].insert(q);
                else if(k<K&&y>s&&!vis[y]){
                    vis[y]=true;dfs(s,y,ins(q,y),k+1);vis[y]=false;
                }
            }
        };
        for(int s=1;s<=m;s++){
            vis[s]=true;dfs(s,s,s,1);vis[s]=false;
        }
        for(int k=1;k<=K;k++)for(Key q:cycles[k])sets[k].insert(q);
        for(int k=1;k<K;k++)for(Key q:sets[k]){
            auto w=unpack(q);
            for(int v:w)for(int j:R[v]){
                Key t=ins(q,j);if(t)sets[k+1].insert(t);
            }
            for(int l=1;k+l<=K;l++)for(Key c:cycles[l]){
                Key t=q;
                for(int v:unpack(c)){t=ins(t,v);if(!t)break;}
                if(t)sets[k+l].insert(t);
            }
        }
        for(Key q:sets[K]){
            auto w=unpack(q);
            assert(w.size()==K);
            int g=m;for(int i:w)g=gcd(g,i);
            if(g!=1)continue;
            ++covered;
            bool good=true;
            for(int d=2;d<=w.back();d++){
                int t=0;
                for(int i:w)t+=((m+i)%d==0)-(i%d==0);
                if(t<0){good=false;break;}
            }
            if(!good)continue;
            ++pol;
            vector<long long> dp(5*m/2+1);dp[0]=1;
            for(int i:w)for(int t=i;t<(int)dp.size();t++)dp[t]+=dp[t-i];
            for(int i:w)if(dp[m+i]==0){good=false;break;}
            if(!good)continue;
            ++gap;
            for(int i:w)for(int t=(int)dp.size()-1;t>=m+i;t--)dp[t]-=dp[t-m-i];
            for(int t=0;t<(int)dp.size();t++)if(dp[t]<0){
                cout<<"NEG "<<m<<" ";for(int i:w)cout<<i<<",";
                cout<<" degree="<<t<<" coeff="<<dp[t]<<endl;
                ++neg;break;
            }
        }
    }
    cout<<"TOTAL "<<covered<<","<<pol<<","<<gap<<","<<neg<<endl;
    if(lo==1&&hi==66)
        assert(covered==156500&&pol==85913&&gap==85886&&neg==1);
}
