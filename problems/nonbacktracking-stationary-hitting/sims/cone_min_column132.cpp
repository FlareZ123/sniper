// Exact modular screen for all typed missing-neighborhood graphs.
// A rational candidate is never discarded when the precision is singular mod p.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
using I=int64_t;
const int MAX=16;
int edge(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
vector<U> reps[12];
U canonical(int n,U mask){
    int adj[MAX]={};
    for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(mask>>edge(i,j)&1){adj[i]|=1<<j;adj[j]|=1<<i;}
    vector<int> color(n);
    for(int i=0;i<n;i++)color[i]=__builtin_popcount((unsigned)adj[i]);
    while(true){
        vector<vector<int>> sig(n,vector<int>(n+1));
        for(int i=0;i<n;i++){
            sig[i][0]=color[i];
            for(int j=0;j<n;j++)if(adj[i]>>j&1)++sig[i][1+color[j]];
        }
        auto sorted=sig;sort(sorted.begin(),sorted.end());sorted.erase(unique(sorted.begin(),sorted.end()),sorted.end());
        vector<int> c(n);for(int i=0;i<n;i++)c[i]=lower_bound(sorted.begin(),sorted.end(),sig[i])-sorted.begin();
        if(c==color)break;
        color=c;
    }
    vector<vector<int>> groups;
    for(int c=0;c<n;c++){
        vector<int> v;for(int i=0;i<n;i++)if(color[i]==c)v.push_back(i);
        if(!v.empty())groups.push_back(v);
    }
    int perm[MAX];U best=~U(0);
    auto dfs=[&](auto&&self,int g,int off)->void{
        if(g==(int)groups.size()){
            U a=0;
            for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(adj[perm[i]]>>perm[j]&1)a|=U(1)<<edge(i,j);
            best=min(best,a);return;
        }
        auto v=groups[g];do{copy(v.begin(),v.end(),perm+off);self(self,g+1,off+v.size());}while(next_permutation(v.begin(),v.end()));
    };
    dfs(dfs,0,0);return best;
}
void generate(int n){
    if(!reps[n].empty())return;
    if(n==0){reps[0]={0};return;}
    generate(n-1);unordered_set<U> seen;
    for(U x:reps[n-1])for(U y=0;y<(U(1)<<(n-1));y++)seen.insert(canonical(n,x|(y<<((n-1)*(n-2)/2))));
    reps[n]=vector<U>(seen.begin(),seen.end());sort(reps[n].begin(),reps[n].end());
    cerr<<"uncolored representatives "<<n<<" "<<reps[n].size()<<"\n";
}
struct Case{
    int id,r,m,f,lo[2][2],hi[2][2];I p,B[2],C[2][2],rhs[2],target[2];
    int type(int i)const{return i>=m;}
    U total=0,singular=0,match=0;int adj[MAX],degree[MAX],coldeg[MAX];
    vector<array<int,3>> triples; vector<int> allowed;
    void fallback(){cout<<"fallback "<<id;for(int i=0;i<r;i++)cout<<" "<<adj[i];cout<<"\n";}
    // Test the precision and its two extra class-sum equations by elimination
    // without division. Full rank ensures the actual rational solution reduces.
    void check(){
        ++total;
        I A[MAX+2][MAX+1]={};
        for(int i=0;i<r;i++){
            int a=type(i);A[i][r]=rhs[a];A[r+a][i]=1;
            for(int j=0;j<r;j++)A[i][j]=(i==j?B[a]:(adj[i]>>j&1)?0:(p-C[a][type(j)])%p);
        }
        A[r][r]=target[0];A[r+1][r]=target[1];
        for(int j=0;j<r;j++){
            int i=j;while(i<r&&!A[i][j])++i;
            if(i==r){++singular;fallback();return;}
            if(i!=j)for(int k=j;k<=r;k++)swap(A[i][k],A[j][k]);
            I a=A[j][j];
            for(int k=j+1;k<r+2;k++)if(A[k][j]){
                I b=A[k][j];
                for(int l=j+1;l<=r;l++){
                    I x=(a*A[k][l]-b*A[j][l])%p;A[k][l]=x<0?x+p:x;
                }
                A[k][j]=0;
            }
        }
        if(!A[r][r]&&!A[r+1][r]){++match;fallback();}
    }
    // Twin transpositions are automorphisms of a same-color induced block.
    // Sort cross-row masks within each such class, which preserves coverage.
    int prev[MAX];
    bool block(U x,int n,int off,int a){
        for(int i=off;i<off+n;i++)adj[i]=0;
        for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(x>>edge(i,j)&1){adj[off+i]|=1<<(off+j);adj[off+j]|=1<<(off+i);}
        for(int i=off;i<off+n;i++){
            degree[i]=__builtin_popcount((unsigned)adj[i]);
            if(degree[i]<lo[a][a]||degree[i]>hi[a][a])return false;
            prev[i]=-1;
            for(int j=off;j<i;j++)if(((adj[i]^adj[j])&~((1<<i)|(1<<j)))==0)prev[i]=j;
        }
        return true;
    }
    int rows[MAX];
    void cross(int i,int edges){
        if(i==m){
            for(int j=0;j<f;j++){
                if(coldeg[j]<lo[1][0]||coldeg[j]>hi[1][0])return;
            }
            if(!allowed.empty()&&find(allowed.begin(),allowed.end(),edges)==allowed.end())return;
            check();return;
        }
        // Only low-block twin rows are ordered; all high columns remain labeled.
        for(int b=0;b<(1<<f);b++){
            if(prev[i]>=0&&b<rows[prev[i]])continue;
            int d=__builtin_popcount((unsigned)b);
            if(d<lo[0][1]||d>hi[0][1])continue;
            bool good=true;
            for(int j=0;j<f;j++){
                int next=coldeg[j]+(b>>j&1);
                if(next>hi[1][0]||next+m-i-1<lo[1][0]){good=false;break;}
            }
            if(!good)continue;
            int minleft=0,maxleft=0;
            for(int j=0;j<f;j++){
                int next=coldeg[j]+(b>>j&1);
                minleft+=max(0,lo[1][0]-next);maxleft+=min(m-i-1,hi[1][0]-next);
            }
            minleft=max(minleft,(m-i-1)*lo[0][1]);maxleft=min(maxleft,(m-i-1)*hi[0][1]);
            if(!allowed.empty()&&none_of(allowed.begin(),allowed.end(),[&](int a){return edges+d+minleft<=a&&a<=edges+d+maxleft;}))continue;
            rows[i]=b;
            for(int j=0;j<f;j++)if(b>>j&1){coldeg[j]++;adj[i]|=1<<(m+j);adj[m+j]|=1<<i;}
            cross(i+1,edges+d);
            for(int j=0;j<f;j++)if(b>>j&1){coldeg[j]--;adj[i]&=~(1<<(m+j));adj[m+j]&=~(1<<i);}
        }
    }
    void run(){
        f=r-m;assert(r<=MAX&&m>=1&&f>=1&&m<=9&&f<=9&&p<=1000000007);generate(m);generate(f);
        for(U x:reps[m])if(block(x,m,0,0))for(U y:reps[f])if(block(y,f,m,1)){
            allowed.clear();
            if(!triples.empty()){
                int ex=__builtin_popcountll(x),ey=__builtin_popcountll(y);
                for(auto a:triples)if(a[0]==ex&&a[1]==ey)allowed.push_back(a[2]);
                if(allowed.empty())continue;
            }
            fill(coldeg,coldeg+f,0);cross(0,0);
        }
        cout<<"count "<<id<<" "<<total<<" "<<singular<<" "<<match<<"\n"<<flush;
    }
};
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);Case a;
    int known[]={1,1,2,4,11,34,156,1044,12346,274668};
    if(argc==3&&string(argv[1])=="--graphs"){
        int n=stoi(argv[2]);assert(n>=1&&n<=9);generate(n);
        for(int k=1;k<=n;k++){assert((int)reps[k].size()==known[k]);for(U x:reps[k])cout<<k<<" "<<x<<"\n";}
        return 0;
    }
    while(cin>>a.id>>a.r>>a.m>>a.p){
        for(auto& row:a.lo)for(int& x:row)cin>>x;
        for(auto& row:a.hi)for(int& x:row)cin>>x;
        for(I& x:a.B)cin>>x;
        for(auto& row:a.C)for(I& x:row)cin>>x;
        for(I& x:a.rhs)cin>>x;
        for(I& x:a.target)cin>>x;
        int ne;cin>>ne;a.triples.resize(ne);
        for(auto& t:a.triples)for(int& x:t)cin>>x;
        a.total=a.singular=a.match=0;a.run();
    }
    for(int n=0;n<10;n++)if(!reps[n].empty())assert((int)reps[n].size()==known[n]);
}
