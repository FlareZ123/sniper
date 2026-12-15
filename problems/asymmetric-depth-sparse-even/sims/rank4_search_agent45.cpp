// Exhaustive graph realization / partial-involution filter for rank-four excess profiles.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using U=uint32_t;using LL=uint64_t;
constexpr int MAX=26;
int N,R,D,G[MAX],W[MAX],H[4][4],C[2],sumw[5],need[MAX][4],dist[MAX][MAX];
U A[MAX], ALL, masks[4];LL nodes[MAX+1],generated[MAX],pairfail[MAX],weightfail[MAX],invfail[MAX];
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
    }
    return false;
}
bool involution(int last){
    if(last<3)return false;
    vector<P>old;for(int a=0;a<last;a++)for(int b=a+1;b<last;b++)old.push_back({a,b,bit(a)|bit(b),agree(a,b)});
    for(int a=0;a<last;a++){
        P p{a,last,bit(a)|bit(last),agree(a,last)};vector<P>z;
        for(const auto&q:old)if(compatible(p,q)&&(p.fix&q.fix))z.push_back(q);
        if(invdfs(z,1,p.fix,p.used,0,last))return true;
    }
    return false;
}
int weight(U mask){int s=0;for(;mask;mask&=mask-1)s+=W[low(mask)];return s;}
bool future_pair(int k){
    for(int i=k;i<N;i++)for(int j=i+1;j<N;j++){
        int d=pc(A[i]^A[j]);if(d>dist[i][j]||d+N-k-2<dist[i][j])return false;
    }
    return true;
}
bool future_weight(int k){
    U past=bit(k)-1;int rem[4];for(int j=0;j<4;j++)rem[j]=weight(masks[j]&~past);
    for(int u=k;u<N;u++)for(int j=0;j<4;j++){
        int left=need[u][j]-weight(A[u]&masks[j]);
        if(left<0||left>rem[j]-(G[u]==j?W[u]:0))return false;
    }
    return true;
}
void dfs(int k,const vector<Block>&bl);
void gen(int k,const vector<Block>&bl,int j,U mask,array<int,4> req,array<int,MAX> delta,int rem,array<int,4> avail){
    if(j==(int)bl.size()){
        for(int v:req)if(v)return;
        for(int i=0;i<k;i++)if(delta[i])return;
        ++generated[k];U old=A[k];A[k]|=mask;
        for(int i=0;i<k;i++)if(pc((A[i]^A[k])&~(bit(i)|bit(k)))!=dist[i][k])abort();
        for(U x=mask;x;x&=x-1)A[low(x)]|=bit(k);
        if(!future_pair(k+1))++pairfail[k];
        else if(!future_weight(k+1))++weightfail[k];
        else if(involution(k))++invfail[k];
        else {
            vector<Block> z;for(const auto&b:bl){int yes=pc(mask&block(b.lo,b.len));if(yes)z.push_back({b.lo,yes});if(yes<b.len)z.push_back({b.lo+yes,b.len-yes});}
            dfs(k+1,z);
        }
        for(U x=mask;x;x&=x-1) A[low(x)]&=~bit(k);
        A[k]=old;return;
    }
    auto [lo,len]=bl[j];int g=G[lo],w=W[lo];
    if(g<4)avail[g]-=w*len;
    rem-=len;U m=mask;
    int lo_s=0,hi_s=len;
    if(g<4){lo_s=max(lo_s,(req[g]-avail[g]+w-1)/w);hi_s=min(hi_s,req[g]/w);}
    for(int i=0;i<k;i++){
        if(edge(i,lo)){lo_s=max(lo_s,len-delta[i]);hi_s=min(hi_s,len+rem-delta[i]);}
        else {lo_s=max(lo_s,delta[i]-rem);hi_s=min(hi_s,delta[i]);}
    }
    if(lo_s>hi_s)return;
    m|=block(lo,lo_s);
    for(int s=lo_s;s<=hi_s;s++){
        auto r=req;auto d=delta;if(g<4)r[g]-=w*s;
        for(int i=0;i<k;i++)d[i]-=edge(i,lo)?len-s:s;
        gen(k,bl,j+1,m,r,d,rem,avail);
        if(s<hi_s)m|=bit(lo+s);
    }
}
void dfs(int k,const vector<Block>&bl){
    ++nodes[k];if(k==N){cerr<<"SURVIVING GRAPH ";for(int u=0;u<N;u++)cerr<<A[u]<<' ';cerr<<'\n';exit(1);}
    if(bl.empty()||bl[0].lo!=k)abort();
    vector<Block>b;if(bl[0].len>1)b.push_back({k+1,bl[0].len-1});for(int i=1;i<(int)bl.size();i++)b.push_back(bl[i]);
    array<int,4> req{},avail{};array<int,MAX> delta{};U past=bit(k)-1;
    for(int j=0;j<4;j++){
        req[j]=need[k][j]-weight(A[k]&masks[j]);avail[j]=weight(masks[j]&~(past|bit(k)));
        if(req[j]<0||req[j]>avail[j])return;
    }
    for(int i=0;i<k;i++){
        delta[i]=dist[i][k]-pc((A[i]^A[k])&past&~bit(i));if(delta[i]<0||delta[i]>N-k-1)return;
    }
    gen(k,b,0,0,req,delta,N-k-1,avail);
}
bool solve(istream&in,int profile){
    int sz[4];if(!(in>>N>>C[0]>>C[1]))return false;for(int&i:sz)in>>i;
    if(N>MAX||N<4)abort();
    D=N/2-1;R=N/2+2;ALL=bit(N)-1;
    vector<vector<int>>V(5);int k=0;
    for(int g=0;g<4;g++){for(int i=0;i<sz[g];i++){int v;in>>v;if(v<1)abort();V[g].push_back(v);}k+=sz[g];}
    if(k>N)abort();
    V[4]=vector<int>(N-k,1);for(auto&row:H)for(int&v:row)in>>v;
    // Initial partition by side and weight, smaller sides first, isolates last.
    vector<int>ord={0,1,2,3};stable_sort(ord.begin(),ord.end(),[&](int a,int b){return V[a].size()<V[b].size();});ord.push_back(4);
    fill(A,A+MAX,0);fill(masks,masks+4,0);fill(sumw,sumw+5,0);fill(nodes,nodes+MAX+1,0);fill(generated,generated+MAX,0);fill(pairfail,pairfail+MAX,0);fill(weightfail,weightfail+MAX,0);fill(invfail,invfail+MAX,0);
    vector<Block> bl;k=0;
    for(int g:ord){sort(V[g].begin(),V[g].end());for(int w:V[g]){
        if(!bl.empty()&&k>0&&G[k-1]==g&&W[k-1]==w)bl.back().len++;else bl.push_back({k,1});G[k]=g;W[k]=w;sumw[g]+=w;if(g<4)masks[g]|=bit(k);k++;
    }}if(k!=N)abort();
    for(int u=0;u<N;u++)for(int j=0;j<4;j++){
        int num=sumw[j]-(G[u]==j?W[u]:0)-(G[u]<4?H[G[u]][j]*W[u]:0);
        if(num<0||num%2||num>2*(sumw[j]-(G[u]==j?W[u]:0))){cout<<"PASS profile="<<profile<<" n="<<N<<" impossible row constraint\n";return true;}need[u][j]=num/2;
    }
    for(int u=0;u<N;u++)for(int v=0;v<N;v++)dist[u][v]=D+((G[u]<4&&(G[u]^1)==G[v])?2*C[G[u]/2]*W[u]*W[v]:0);
    cout<<"START profile="<<profile<<" n="<<N<<" sizes=";for(auto&v:V)cout<<v.size()<<',';cout<<endl;
    dfs(0,bl);
    LL nn=0,gg=0,pf=0,wf=0,ii=0;int depth=0;for(int i=0;i<N;i++){nn+=nodes[i];gg+=generated[i];pf+=pairfail[i];wf+=weightfail[i];ii+=invfail[i];if(nodes[i])depth=i;}
    if(nodes[N]||gg!=pf+wf+ii+nn-1)abort();
    cout<<"PASS profile="<<profile<<" n="<<N<<" nodes="<<nn<<" generated="<<gg<<" pair="<<pf<<" weight="<<wf<<" involution="<<ii<<" depth="<<depth<<endl;return true;
}
int main(int argc,char**argv){string s;int p=0;int selected=argc>1?atoi(argv[1]):-1;while(getline(cin,s)){if(s.empty())continue;if(selected<0||selected==p){istringstream in(s);if(!solve(in,p))abort();}p++;}if(selected>=p)return 2;cout<<"DONE input profiles="<<p<<endl;}
