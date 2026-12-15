#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;using LL=uint64_t;
constexpr int MAX=26;
int N,R,D,G[MAX],dist[MAX][MAX];
U A[MAX], ALL;LL nodes[MAX+1],generated[MAX],pairfail[MAX],invfail[MAX];
struct Block{int lo,len;};
int pc(U x){return __builtin_popcount(x);}int low(U x){return __builtin_ctz(x);}U bit(int i){return U(1)<<i;}U block(int lo,int len){return ((U(1)<<len)-1)<<lo;}
int edge(int i,int j){return (A[i]>>j)&1;}
U agree(int i,int j){return ALL&~(A[i]^A[j])&~(bit(i)|bit(j));}
struct P{int a,b;U used,fix;};
bool compatible(const P&p,const P&q){return !(p.used&q.used)&&edge(p.a,q.a)==edge(p.b,q.b)&&edge(p.a,q.b)==edge(p.b,q.a);}
bool invdfs(const vector<P>&p,int t,U F,U used,int pos,int last){
    if(2*t+pc(F)>=R)return true;
    if(!F || t==(R-1)/2 || 2*t+2*((last+1-pc(used))/2)+pc(F)<R)return false;
    for(int j=pos;j<(int)p.size();j++){
        const P&q=p[j];if(q.used&used)continue;U f=F&q.fix;if(!f)continue;
        if(2*(t+1)+pc(f)>=R)return true;
        if(t+1==(R-1)/2)continue;
        vector<P> z;for(int l=j+1;l<(int)p.size();l++)if(!(p[l].used&used)&&compatible(q,p[l])&&(f&p[l].fix))z.push_back(p[l]);
        if(invdfs(z,t+1,f,used|q.used,0,last))return true;
    }return false;
}
bool involution(int last){
    if(last<3)return false;
    vector<P>old;for(int a=0;a<last;a++)for(int b=a+1;b<last;b++)old.push_back({a,b,bit(a)|bit(b),agree(a,b)});
    for(int a=0;a<last;a++){
        P p{a,last,bit(a)|bit(last),agree(a,last)};vector<P>z;
        for(const auto&q:old)if(compatible(p,q)&&(p.fix&q.fix))z.push_back(q);
        if(invdfs(z,1,p.fix,p.used,0,last))return true;
    }return false;
}
bool future_pair(int k){
    for(int i=k;i<N;i++)for(int j=i+1;j<N;j++){
        int d=pc(A[i]^A[j]);if(d>dist[i][j]||d+N-k-2<dist[i][j])return false;
    }return true;
}
void dfs(int k,const vector<Block>&bl);
void gen(int k,const vector<Block>&bl,int j,U mask,array<int,MAX> delta,int rem){
    if(j==(int)bl.size()){
        for(int i=0;i<k;i++)if(delta[i])return;
        ++generated[k];U old=A[k];A[k]|=mask;
        for(int i=0;i<k;i++)if(pc((A[i]^A[k])&~(bit(i)|bit(k)))!=dist[i][k])abort();
        for(U x=mask;x;x&=x-1)A[low(x)]|=bit(k);
        if(!future_pair(k+1))++pairfail[k];
        else if(involution(k))++invfail[k];
        else {
            vector<Block> z;for(const auto&b:bl){int yes=pc(mask&block(b.lo,b.len));if(yes)z.push_back({b.lo,yes});if(yes<b.len)z.push_back({b.lo+yes,b.len-yes});}
            dfs(k+1,z);
        }
        for(U x=mask;x;x&=x-1)A[low(x)]&=~bit(k);
        A[k]=old;return;
    }
    auto [lo,len]=bl[j];rem-=len;U m=mask;
    int lo_s=0,hi_s=len;
    for(int i=0;i<k;i++){
        if(edge(i,lo)){lo_s=max(lo_s,len-delta[i]);hi_s=min(hi_s,len+rem-delta[i]);}
        else {lo_s=max(lo_s,delta[i]-rem);hi_s=min(hi_s,delta[i]);}
    }
    if(lo_s>hi_s)return;
    m|=block(lo,lo_s);
    for(int s=lo_s;s<=hi_s;s++){
        auto d=delta;for(int i=0;i<k;i++)d[i]-=edge(i,lo)?len-s:s;
        gen(k,bl,j+1,m,d,rem);
        if(s<hi_s)m|=bit(lo+s);
    }
}
void dfs(int k,const vector<Block>&bl){
    ++nodes[k];if(k==N){cerr<<"SURVIVING GRAPH ";for(int u=0;u<N;u++)cerr<<A[u]<<' ';cerr<<'\n';exit(1);}
    if(bl.empty()||bl[0].lo!=k)abort();
    vector<Block>b;if(bl[0].len>1)b.push_back({k+1,bl[0].len-1});for(int i=1;i<(int)bl.size();i++)b.push_back(bl[i]);
    array<int,MAX> delta{};U past=bit(k)-1;
    for(int i=0;i<k;i++){
        delta[i]=dist[i][k]-pc((A[i]^A[k])&past&~bit(i));if(delta[i]<0||delta[i]>N-k-1)return;
    }
    gen(k,b,0,0,delta,N-k-1);
}
int main(int argc,char**argv){
    if(argc!=2)return 2;
    N=atoi(argv[1]);
    if(N<10||N>MAX||N%4!=2)return 2;
    D=N/2-1;R=N/2+2;ALL=bit(N)-1;
    int m=N/2,q0=(m-3)/2,q1=(m-1)/2;
    vector<Block> bl;int k=3;
    for(int c=0;c<4;c++){int len=c?q1:q0;bl.push_back({k,len});for(int j=0;j<len;j++){G[k]=c;for(int i=0;i<3;i++)if(c!=i+1){A[k]|=bit(i);A[i]|=bit(k);}k++;}}
    if(k!=N)abort();
    for(int i=0;i<N;i++)for(int j=0;j<N;j++)dist[i][j]=D+((i<3&&j>=3&&(G[j]==0||G[j]==i+1))||(j<3&&i>=3&&(G[i]==0||G[i]==j+1))?2:0);
    for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)if(pc((A[i]^A[j])&~(bit(i)|bit(j)))!=D)abort();
    dfs(3,bl);
    LL nn=0,gg=0,pf=0,ii=0;int depth=0;for(int i=0;i<N;i++){nn+=nodes[i];gg+=generated[i];pf+=pairfail[i];ii+=invfail[i];if(nodes[i])depth=i;}
    if(nodes[N]||gg!=pf+ii+nn-1)abort();
    cout<<"PASS side-three n="<<N<<" nodes="<<nn<<" generated="<<gg<<" pair="<<pf<<" involution="<<ii<<" depth="<<depth<<endl;
}
