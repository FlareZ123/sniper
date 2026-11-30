#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
struct Solver {
    int n, full;
    vector<int> adj, pow3, wt;
    vector<int> game_memo, suffix_memo;
    explicit Solver(vector<int> a): n(a.size()), full((1<<n)-1), adj(a), pow3(n+1,1), wt(1<<n) {
        for(int i=1;i<=n;i++) pow3[i]=3*pow3[i-1];
        for(int i=1;i<=full;i++){int l=i&-i; wt[i]=wt[i-l]+pow3[__builtin_ctz((unsigned)l)];}
        game_memo.assign(pow3[n],-1); suffix_memo.assign(pow3[n],-1);
    }
    int targets(int a,int w) const {
        int f=0;
        while(a){int l=a&-a;a-=l;int t=adj[__builtin_ctz((unsigned)l)]&w;if(t && !(t&(t-1))) f|=t;}
        return f;
    }
    int game(int a,int b) {
        int w=full^a^b;if(!w)return 0;
        int &ans=game_memo[wt[a]+2*wt[b]];if(ans>=0)return ans;
        int f=targets(a,w),t=targets(b,w),s=w&~(f|t),legal=s?(f|s):w;
        ans=0;
        while(legal){int l=legal&-legal;legal-=l;int c=game(b,a|l);ans=max(ans,(c%16+bool(l&f))*16+c/16);}
        return ans;
    }
    int game_forces(){int c=game(0,0);return c/16+c%16;}
    int ordinary_forces() const {
        int z=n;
        for(int a=1;a<=full;a++){
            int count=__builtin_popcount((unsigned)a);if(count>=z)continue;
            int b=a;
            while(true){int f=targets(b,full^b);if(!f)break;b|=f;}
            if(b==full)z=count;
        }
        return n-z;
    }
    int suffix(int a,int b){
        int w=full^a^b;if(!w)return 0;if(!(w&(w-1)))return 1;
        int &ans=suffix_memo[wt[a]+2*wt[b]];if(ans>=0)return ans;
        int f=targets(a,w),t=targets(b,w),s=w&~(f|t),legal=s?(f|s):w;
        ans=0;
        while(legal){int l=legal&-legal;legal-=l;ans=max(ans,suffix(b,a|l)+bool(l&f));}
        return ans;
    }
    int exhausted_bound(){
        int ans=0;
        for(int a=0;a<=full;a++){int rem=full^a;for(int b=rem;;b=(b-1)&rem){int w=full^a^b;int c=b;while(c){int l=c&-c;c-=l;if(!(adj[__builtin_ctz((unsigned)l)]&w)){ans=max(ans,suffix(a,b));break;}}if(!b)break;}}
        return ans;
    }
    int suffix_bound(){
        int ans=0;
        for(int a=0;a<=full;a++){int rem=full^a;for(int b=rem;;b=(b-1)&rem){ans=max(ans,suffix(a,b));if(!b)break;}}
        return ans;
    }
};
long long instances[9]={},gap[9]={},fail[9]={};
int max_gap[9]={},max_excess[9]={};
void check(vector<int> a){
    int n=a.size(); Solver s(a);int f=s.game_forces(),o=s.ordinary_forces();instances[n]++;
    assert(f>=1 && f<=o);max_gap[n]=max(max_gap[n],o-f);
    int b=o;
    if(o>f+1){gap[n]++;b=max(s.suffix_bound(),1+s.exhausted_bound());assert(b<=o);}
    max_excess[n]=max(max_excess[n],b-f);
    if(b>f+1){fail[n]++;cerr<<"FAILED n="<<n<<" F="<<f<<" B="<<b<<" adjacency=";for(int x:a)cerr<<x<<' ';cerr<<'\n';}
}
int main(){
    int N;cin>>N;
    for(int i=0;i<N;i++){
        int n;cin>>n;vector<int>a(n);for(int &x:a)cin>>x;
        check(a);
        if(n==7)for(int mask=1;mask<(1<<n);mask++){
            vector<int>b=a;b.push_back(mask);
            for(int k=0;k<n;k++)if(mask>>k&1)b[k]|=1<<n;
            check(b);
        }
    }
    bool failed=false;
    for(int n=3;n<=8;n++){
        cout<<n<<" instances="<<instances[n]<<" gap>=2="<<gap[n]<<" max_ordinary_gap="<<max_gap[n]<<" max_certified_excess="<<max_excess[n]<<" failures="<<fail[n]<<'\n';
        failed|=fail[n]>0;
    }
    return failed?1:0;
}
