// Exact dimension-15 graded-block majority certificate.
// No numerical optimization, geometric enumeration or external solver.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using U=unsigned;
const array<array<int,2>,3> pp={{{0,1},{0,2},{1,2}}};
struct Block{array<int,3>r,c;int rm,cm,e,mask;};
vector<Block>B;
int pc(U u){return __builtin_popcount(u);}
int bit(U u){assert(u);return __builtin_ctz(u);}
void blocks(){
    for(int m=0;m<64;m++){
        Block b{};
        for(int i=0;i<3;i++)b.r[i]=1<<i;
        int t=0;
        for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j){
            if(m>>t&1)b.r[i]|=1<<j;t++;
        }
        for(int i=0;i<3;i++)for(int j=0;j<3;j++)
            if(b.r[i]>>j&1)b.c[j]|=1<<i;
        bool ok=true;
        for(int k=0;k<3;k++){
            auto[i,j]=pp[k];
            if(pc(b.r[i]&b.r[j])>1)ok=false;
            if(b.r[i]&b.r[j])b.rm|=1<<k;
            if(b.c[i]&b.c[j])b.cm|=1<<k;
        }
        if(ok){b.e=pc(m);b.mask=m;B.push_back(b);}
    }
    assert(B.size()==21);
}
int perm_mask(int m,array<int,3>p){
    int ans=0;
    for(int k=0;k<3;k++)if(m>>k&1){
        auto[i,j]=pp[k];i=p[i];j=p[j];if(i>j)swap(i,j);
        for(int l=0;l<3;l++)if(pp[l][0]==i&&pp[l][1]==j)ans|=1<<l;
    }
    return ans;
}
array<U,15> cols(array<int,10>const&v,array<int,3>p){
    array<U,15>c{};
    for(int j=0;j<10;j++){
        auto&b=B[v[j]];
        for(int i=0;i<3;i++)for(int k=0;k<3;k++)if(b.r[i]>>k&1){
            int h=j==9?p[k]:k;
            if(j%2)c[3*(j/2)+i]|=1u<<(3*(((j+1)%10)/2)+h);
            else c[3*(j/2)+h]|=1u<<(3*(j/2)+i);
        }
    }
    return c;
}
array<U,15> transpose(array<U,15>const&c){
    array<U,15>r{};
    for(int i=0;i<15;i++)for(U s=c[i];s;s&=s-1)r[bit(s)]|=1u<<i;
    return r;
}
// A shortest path in the degree <=3 same-side intersection graph,
// joining distinct degree-two vertices, gives a literal majority.
bool lowbad(array<U,15>const&c,array<U,15>const&r){
    U low=0,zeros=0;
    for(int i=0;i<15;i++){
        int d=pc(c[i]);assert(d>=2);
        if(d<=3)low|=1u<<i;
        if(d==2)zeros|=1u<<i;
    }
    while(zeros){
        int root=bit(zeros);U seen=1u<<root,q=seen;
        while(q){
            int x=bit(q);q&=q-1;U adj=0;
            for(U s=c[x];s;s&=s-1)adj|=r[bit(s)];
            adj&=low&~seen;
            if(adj&zeros)return true;
            seen|=adj;q|=adj;
        }
        zeros&=~seen;
    }
    return false;
}
int diss(array<U,15>const&col){
    for(U u=1;u<(1u<<15)-1;u++){
        int free=0;U priv=0;
        for(U c:col){
            U v=u&c;
            if(!v)free++;
            else if(!(v&(v-1)))priv|=v;
        }
        if(pc(u)+free+pc(priv)>15)return u;
    }
    return -1;
}
array<int,10>seq;array<int,3>p;int need,first;
long long all=0,low=0,hard=0;map<int,long long>hist,lh;
int maxsuf[11][8];
void check(int m){
    all++;hist[m]++;
    auto c=cols(seq,p);auto r=transpose(c);
    // Adjacency mask conditions used in DFS forbid all C4s.
    if(lowbad(c,r)||lowbad(r,c)){low++;lh[m]++;return;}
    hard++;
    for(int i=0;i<15;i++)for(int j=0;j<i;j++)
        assert(pc(c[i]&c[j])<=1);
    int w=diss(c);
    if(w<0){
        cerr<<"NO MAJORITY m "<<m<<" sequence";
        for(int x:seq)cerr<<' '<<B[x].mask;
        cerr<<endl;abort();
    }
}
void dfs(int j,int last,int m){
    if(m+maxsuf[j][last]<need)return;
    if(j==10){
        if(!(perm_mask(last,p)&B[first].rm)){assert(m>=need&&m<=15);check(m);}
        return;
    }
    for(int k=0;k<(int)B.size();k++)if(!(last&B[k].rm)){
        seq[j]=k;dfs(j+1,B[k].cm,m+B[k].e);
    }
}
void run(int typ){
    all=low=hard=0;hist.clear();lh.clear();
    p=typ==0?array<int,3>{0,1,2}:typ==1?array<int,3>{1,0,2}:array<int,3>{1,2,0};
    need=12+typ;
    for(first=0;first<(int)B.size();first++){
        // Exact maximum number of extra edges in any allowed suffix.
        for(int m=0;m<8;m++)maxsuf[10][m]=(perm_mask(m,p)&B[first].rm)?-100:0;
        for(int j=9;j>=1;j--)for(int m=0;m<8;m++){
            int v=-100;
            for(auto&b:B)if(!(m&b.rm))v=max(v,b.e+maxsuf[j+1][b.cm]);
            maxsuf[j][m]=v;
        }
        seq[0]=first;dfs(1,B[first].cm,B[first].e);
    }
    const array<long long,3> counts={23092448,3139152,143584};
    const array<long long,3> hardcounts={2536,2164,2149};
    assert(all==counts[typ]&&hard==hardcounts[typ]&&all==low+hard);
    cout<<"type "<<typ<<" all "<<all<<" low "<<low<<" exact masks "<<hard<<" failures 0"<<endl;
    for(auto[m,k]:hist)cout<<m<<' '<<k<<' '<<lh[m]<<endl;
}
int main(){blocks();for(int typ=0;typ<3;typ++)run(typ);}
