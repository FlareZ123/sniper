// Exact finite certificate for uniquely k-colourable graphs.
// d = n-k. Remove universal singleton classes. For d<=4 check
// both y^2+1 and y^2-y+1; for d=5,6 check the latter for k<=3.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;
using I=int64_t;
int d,s,n,limit;
vector<int> sizes;
vector<vector<vector<pair<int,int>>>> options;
uint32_t adj[16];
I total,unique_count;
static int stamp=0, seen[1<<14];
static array<I,16> memo[1<<14];
vector<int> cl[16];
// p[h] counts clique partitions saving h colours in the complement.
const array<I,16>& go(int u){
    if(seen[u]==stamp)return memo[u];
    seen[u]=stamp;auto &out=memo[u];out.fill(0);
    if(!u){out[0]=1;return out;}
    int v=__builtin_ctz((unsigned)u),r=u^(1<<v);out=go(r);
    for(int c:cl[v])if((u&c)==c){
        int j=__builtin_popcount((unsigned)c)-1;auto &p=go(u^c);
        for(int h=j;h<=d+1;h++)out[h]+=p[h-j];
    }
    return out;
}
vector<I> coeff(){
    ++stamp;
    for(int v=0;v<n;v++){
        cl[v].clear();int r=adj[v]&~((1<<(v+1))-1);
        for(int x=r;x;x=(x-1)&r){
            bool ok=true;
            for(int t=x;t;t&=t-1){int w=__builtin_ctz((unsigned)t);if((x^(1<<w))&~adj[w]){ok=false;break;}}
            if(ok)cl[v].push_back(x|(1<<v));
        }
    }
    auto &p=go((1<<n)-1);vector<I> a(d+1);
    // Any partition saving more than d can be refined to saving d+1.
    if(p[d]!=1||p[d+1]!=0)return {};
    for(int j=0;j<=d;j++)a[j]=p[d-j];
    return a;
}
// Exact remainder of sum a_j (y)_j modulo y^2+b*y+1.
pair<I,I> remainder(const vector<I>&a,int b){
    I x=1,y=0,u=0,v=0;
    for(int j=0;j<=d;j++){u+=a[j]*x;v+=a[j]*y;I xx=-j*x-y,yy=x-(j+b)*y;x=xx;y=yy;}
    return {u,v};
}
void walk(int z){
    if(z==(int)options.size()){
        total++;auto a=coeff();if(a.empty())return;unique_count++;
        if(d<=4)assert((remainder(a,0)!=pair<I,I>{0,0}));
        assert((remainder(a,-1)!=pair<I,I>{0,0}));return;
    }
    for(auto &edges:options[z]){
        for(auto [i,j]:edges){adj[i]|=1u<<j;adj[j]|=1u<<i;}
        walk(z+1);
        for(auto [i,j]:edges){adj[i]^=1u<<j;adj[j]^=1u<<i;}
    }
}
void solve(){
    s=sizes.size();if(s==1||s>limit)return;n=s+d;fill(adj,adj+16,0);options.clear();int u=0;
    for(int t=0;t<s;t++){
        int a=sizes[t];
        for(int i=u;i<u+a;i++)for(int j=i+1;j<u+a;j++){adj[i]|=1u<<j;adj[j]|=1u<<i;}
        int v=u+a;
        for(int h=t+1;h<s;h++){
            int b=sizes[h];vector<vector<pair<int,int>>> opts;
            // Every pair of colour classes induces a connected bipartite graph
            // in the original (otherwise a component Kempe swap changes the partition).
            for(int x=0;x<(1<<(a*b));x++){
                if(__builtin_popcount((unsigned)x)>(a-1)*(b-1))continue;
                int reach=1;
                for(int old=-1;old!=reach;){
                    old=reach;
                    for(int i=0;i<a;i++)for(int j=0;j<b;j++)if(!(x>>(i*b+j)&1)&&((reach>>i&1)||(reach>>(a+j)&1)))reach|=(1<<i)|(1<<(a+j));
                }
                if(reach!=(1<<(a+b))-1)continue;
                vector<pair<int,int>> ee;
                for(int i=0;i<a;i++)for(int j=0;j<b;j++)if(x>>(i*b+j)&1)ee.emplace_back(u+i,v+j);
                opts.push_back(ee);
            }
            options.push_back(move(opts));v+=b;
        }
        u+=a;
    }
    walk(0);
}
void split(int remain,int minv){
    if(!remain){solve();return;}
    for(int i=minv;i<=remain;i++){sizes.push_back(i+1);split(remain-i,i);sizes.pop_back();}
}
int main(){
    const I totals[]={0,0,5,144,17700,97136,11105758};
    const I uniques[]={0,0,5,136,13676,90528,10225606};
    for(d=1;d<=6;d++){
        total=unique_count=0;limit=d<=4?d:3;split(d,1);
        cout<<"d="<<d<<" total="<<total<<" unique="<<unique_count<<" PASS\n";
        assert(total==totals[d]&&unique_count==uniques[d]);
    }
}
