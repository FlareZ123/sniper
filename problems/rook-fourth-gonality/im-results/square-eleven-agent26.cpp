// Exact signed-row and coupled-tail certificate; stdin lists pairs k,w.
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
int n,b;
long long rowcount=0,badcount=0;
vector<int> a,lim;
struct Pair {int k,w,T,b; bool bad[2]={false,false}; long long checks[2]={0,0};};
vector<Pair> pairs;
vector<vector<int>> ids;
int ceildiv(int x,int y){return x>=0?(x+y-1)/y:x/y;}
int base(int b,int T){int v=0;for(int i=0;i<n;++i)v+=max(0,T-i+(i>=n-b));return v;}
int upper(int b,int T){int k=T+1;return base(b,T)+(b==n-k&&k>=2&&k<n&&k*(n-k)>=2*n);}
void handle(){
    ++rowcount;
    // a was constructed in descending order.
    reverse(a.begin(),a.end());
    vector<int> last(n),f(n+1);
    for(int i=n-1;i>=0;--i)last[i]=(i<n-1&&a[i]==a[i+1])?last[i+1]:i;
    for(int T=0;T<n;++T){
        for(int i=0;i<n;++i)f[T]+=max(0,a[i]-i+T);
        assert(f[T]<=upper(b,T));
        if(f[T]>base(b,T)){
            ++badcount;
            int k=T+1; assert(b==n-k);
            for(int i=0;i<n;++i)assert((a[i]-i+T>0)==(i>=n-k));
            int s=0;for(int i=n-k;i<n;++i)s+=a[i];assert(s==k*(n-k)+1);
        }
    }
    for(int id:ids[b]){
        auto &P=pairs[id];int T=P.T,k=P.k,delta=upper(b,T)-f[T];
        if(delta>1||P.bad[delta])continue;
        vector<int> aa=a;int count=0;
        // Lowest-valued k mandatory-nonnegative entries minimize all
        // top sums after adding 1. Any other possible X is worse.
        for(int i=0;i<n&&count<k;++i)if(a[i]-last[i]+T>=0){++aa[i];++count;}
        if(count<k)continue;
        sort(aa.begin(),aa.end());int tail=0;bool ok=true;
        for(int s=1;s<n;++s){
            tail+=aa[n-s];
            if(2*n*tail>2*s*(b+k)+(2*n-1)*s*(n-s)+k*(n-k)-2*n){ok=false;break;}
        }
        ++P.checks[delta];if(ok)P.bad[delta]=true;
    }
    reverse(a.begin(),a.end());
}
void dfs(int i,int last,int tail){
    if(i==n){assert(tail==b);handle();return;}
    int r=n-i,lo=max(-n,ceildiv(b-tail,r)),hi=min({last,lim[i+1]-tail,b-tail+n*(r-1)});
    for(int x=lo;x<=hi;++x){a[i]=x;dfs(i+1,x,tail+x);}
}
int main(int argc,char**argv){
    assert(argc==2);n=atoi(argv[1]);assert(n>=9&&n<=11);
    a.resize(n);lim.resize(n+1);ids.resize(n);
    int k,w;while(cin>>k>>w){int T=w/n+1,b=w%n;assert(T<n);ids[b].push_back(pairs.size());pairs.push_back({k,w,T,b});}
    for(b=0;b<n;++b){for(int s=0;s<=n;++s)lim[s]=(2*s*b+(2*n-1)*s*(n-s))/(2*n);dfs(0,n,0);}
    cout<<rowcount<<" "<<badcount<<"\n";
    for(auto P:pairs)cout<<P.k<<" "<<P.w<<" "<<P.bad[0]<<" "<<P.bad[1]<<" "<<P.checks[0]<<" "<<P.checks[1]<<"\n";
}
