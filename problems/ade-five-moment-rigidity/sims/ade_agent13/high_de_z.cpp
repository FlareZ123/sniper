// Agent 13: rank-150 ADE frontier. z-residue screen, independently exact
// six-coordinate divisibility, 16 ownership-conditioned distance tables.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using I=__int128_t; using U=uint64_t; using Mask=__uint128_t;
using V=array<long long,8>; using W=array<I,8>;
const int Q1=3072,Q=24576, NN=151, KK=151; const U L=4172636160ULL;
int N,K;
uint32_t zadd(uint32_t a,uint32_t b){U x=U(a)+b;return x>=L?x-L:x;}
uint32_t zsub(uint32_t a,uint32_t b){return a>=b?a-b:U(a)+L-b;}
int qadd(int a,int b){return ((a/Q1+b/Q1)&7)*Q1+(a%Q1+b%Q1)%Q1;}
int qsub(int a,int b){return ((a/Q1-b/Q1)&7)*Q1+(a%Q1+Q1-b%Q1)%Q1;}
I parse(string s){I a=0;bool neg=s[0]=='-';for(size_t i=neg;i<s.size();i++){assert(s[i]>='0'&&s[i]<='9');a=10*a+s[i]-'0';}return neg?-a:a;}
int own(Mask mask){return int((mask>>1)&3)|int((mask>>2)&12);}
Mask bit(int r){return r<128?Mask(1)<<r:0;}
struct Type {int r=0,q=0;uint32_t z=0;W b{};};
vector<Type>A;array<Type,3>E;array<Type,NN> byrank;
struct Small {Mask mask;uint32_t z,id;uint8_t r;};
struct EShift {int p,n;array<int,3> h;W b;};
vector<Small> buckets[Q][16];
unordered_map<uint32_t,vector<EShift>> shifts;
vector<U> zbits((L/96+63)/64);
vector<int> bigpath,smallpath;
U ways[KK][KK]{};
long long B[NN][8]{}, M[NN][8][NN]{}, F[NN][8][NN]{};
vector<vector<vector<uint8_t>>> dist;
int T;U scount=0,large=0,skip=0,pairs=0,disjoint=0,zmatch=0,ematch=0,rankpass=0,zero=0,calls=0,nodes=0,leaves=0,hits=0;
array<int,NN> dcoef{};array<int,3> curE{};
void hit(int p,int n){
    ++hits;cout<<"HIT slack="<<p<<","<<n<<" Aplus=";
    for(int r:bigpath)cout<<r<<",";
    cout<<" Aminus=";for(int r:smallpath)cout<<r<<",";
    cout<<" E=";for(int h:curE)cout<<h<<",";
    cout<<" D=";for(int m=2;m<=N;m++)if(dcoef[m])cout<<m<<":"<<dcoef[m]<<",";
    cout<<"\n";cout.flush();
}
void dfs(int m,int p,int n,const V&t){
    ++nodes;assert(t[1]==p-n);m=min(m,max({7,p,n}));
    for(int j=2;j<=7;j++){
        if(t[j]>M[m][j][p]||t[j]<-M[m][j][n])return;
        I z=I(m-j+1)*t[j-1]-I(j)*t[j];
        if(z>F[m][j][p]||z<-F[m][j][n])return;
    }
    if(m==7){
        ++leaves;V w=t;
        for(int k=7;k>=1;k--){long long c=w[k];if(c>p/k||c<-(n/k)||(k==1&&c))return;
            if(c>0)p-=int(c)*k;else n+=int(c)*k;dcoef[k]=int(c);for(int j=1;j<=k;j++)w[j]-=c*B[k][j];}
        assert(p==n);for(int j=1;j<=7;j++)assert(w[j]==0);hit(p,n);return;
    }
    for(int c=-(n/m);c<=p/m;c++){
        dcoef[m]=c;V w=t;for(int j=1;j<=7;j++)w[j]-=c*B[m][j];dfs(m-1,p-max(c,0)*m,n-max(-c,0)*m,w);
    }dcoef[m]=0;
}
void decode(U id,int cap){smallpath.clear();int i=0;while(id){--id;bool found=false;for(int j=i;j<T&&A[j].r<=cap;j++){
    int next=j+(A[j].r==1);U count=ways[next][cap-A[j].r];if(id<count){smallpath.push_back(A[j].r);cap-=A[j].r;i=next;found=true;break;}id-=count;
}assert(found);} }
void complete(const Small&s,const EShift&e,int r){
    decode(s.id,K/2);int rr=0;W w{};for(int a:smallpath){rr+=a;for(int j=1;j<=7;j++)w[j]+=byrank[a].b[j];}assert(rr==s.r);
    for(int a:bigpath)for(int j=1;j<=7;j++)w[j]-=byrank[a].b[j];
    V t{};for(int j=1;j<=7;j++){I u=w[j]-e.b[j];if(u%L)return;I x=u/L;assert(x>=numeric_limits<long long>::min()&&x<=numeric_limits<long long>::max());t[j]=(long long)x;}++ematch;
    int p=N-r-e.p,n=N-s.r-e.n;if(p<0||n<0)return;++rankpass;
    if(r==0&&s.r==0&&e.p+e.n==0){++zero;return;}
    assert(t[1]==p-n);++calls;curE=e.h;dcoef.fill(0);dfs(max({7,p,n}),p,n,t);
}
void small(int i,int r,uint32_t z,int q,Mask mask){
    assert(scount<=numeric_limits<uint32_t>::max());buckets[q][own(mask)].push_back({mask,z,(uint32_t)scount,(uint8_t)r});++scount;
    for(int j=i;j<T&&A[j].r<=K/2-r;j++){
        const auto&a=A[j];small(j+(a.r==1),r+a.r,zadd(z,a.z),qadd(q,a.q),mask|bit(a.r));
    }
}
void scan(int i,int r,uint32_t z,int q,Mask mask){
    int ownm=own(mask);
    if(r+dist[ownm][i][q]>K){skip+=ways[i][K-r];return;}
    ++large;int maxs=min(r,K-r),allow=15^ownm;
    for(int k=allow;;k=(k-1)&allow){
        const auto &bucket=buckets[q][k];
        for(const auto&s:bucket){if(s.r>maxs)break;++pairs;if(mask&s.mask)continue;++disjoint;
            uint32_t v=zsub(s.z,z);if(v%96)continue;U w=v/96;if(!(zbits[w/64]&(1ULL<<(w%64))))continue;++zmatch;
            auto it=shifts.find(v);assert(it!=shifts.end());for(const auto&e:it->second)complete(s,e,r);
        }
        if(!k)break;
    }
    for(int j=i;j<T&&A[j].r<=K-r;j++){
        const auto&a=A[j];bigpath.push_back(a.r);
        scan(j+(a.r==1),r+a.r,zadd(z,a.z),qadd(q,a.q),mask|bit(a.r));
        bigpath.pop_back();
    }
}
void bounds(){
    for(int b=0;b<=N;b++){B[b][0]=1;for(int j=1;j<=7&&j<=b;j++)B[b][j]=B[b-1][j-1]+B[b-1][j];}
    for(int m=7;m<=N;m++)for(int j=2;j<=7;j++)for(int b=0;b<=N;b++){
        M[m][j][b]=(b/m)*B[m][j]+B[b%m][j];
        for(int k=1;k<=m&&k<=b;k++)F[m][j][b]=max(F[m][j][b],F[m][j][b-k]+(m-k)*B[k][j-1]);
    }
}
void distances(){
    dist.assign(16,vector<vector<uint8_t>>(T+1,vector<uint8_t>(Q,K+1)));
    for(int mask=0;mask<16;mask++){
        auto &d=dist[mask];int allow=15^mask;
        for(int q=0;q<Q;q++)for(int k=allow;;k=(k-1)&allow){
            if(!buckets[q][k].empty())d[T][q]=min<int>(d[T][q],buckets[q][k][0].r);if(!k)break;
        }
        for(int i=T-1;i>=0;i--){
            d[i]=d[i+1];vector<vector<int>> todo(K+1);
            for(int q=0;q<Q;q++)if(d[i][q]<=K)todo[d[i][q]].push_back(q);
            for(int cost=0;cost<=K;cost++)for(int q:todo[cost]){
                if(d[i][q]!=cost)continue;int v=qsub(q,A[i].q),c=cost+A[i].r;
                if(c<d[i][v]){d[i][v]=c;todo[c].push_back(v);}
            }
            for(int q=0;q<Q;q++){assert(d[i][q]<=d[i+1][q]);assert(d[i][qsub(q,A[i].q)]<=d[i][q]+A[i].r);}
        }
        for(int q=0;q<Q;q++)for(int k=allow;;k=(k-1)&allow){for(auto&s:buckets[q][k])assert(d[T][q]<=s.r);if(!k)break;}
    }
}
int main(int argc,char**argv){U L0;cin>>N>>K>>L0;assert(7<=N&&N<NN&&K<=150&&K<KK&&L0==L);
    auto read=[](){Type a;int u,v;cin>>a.r>>u>>v>>a.z;assert(0<=u&&u<8&&0<=v&&v<3072&&a.z<L);a.q=u*3072+v;
        for(int j=1;j<=7;j++){string s;cin>>s;a.b[j]=parse(s);}assert(a.b[1]==I(L)*a.r);return a;};
    for(int r=1;r<=K;r++){auto a=read();assert(a.r==r);byrank[r]=a;if(r!=3)A.push_back(a);}for(int i=0;i<3;i++){E[i]=read();assert(E[i].r==6+i&&E[i].q==0);}
    T=A.size();assert(T==K-1);for(int b=0;b<=K;b++)ways[T][b]=1;
    for(int i=T-1;i>=0;i--)for(int b=0;b<=K;b++)ways[i][b]=ways[i+1][b]+(b>=A[i].r?ways[i+(A[i].r==1)][b-A[i].r]:0);
    U gen[KK]{};gen[0]=1;for(const auto&a:A){if(a.r==1){for(int b=K;b>=1;b--)gen[b]+=gen[b-1];}else for(int b=a.r;b<=K;b++)gen[b]+=gen[b-a.r];}
    U full=0,smalln=0;for(int b=0;b<=K;b++){full+=gen[b];if(b<=K/2)smalln+=gen[b];}assert(full==ways[0][K]&&smalln==ways[0][K/2]);
    U nshift=0;
    for(int h=-N/6;h<=N/6;h++)for(int j=-N/7;j<=N/7;j++)for(int k=-N/8;k<=N/8;k++){
        EShift e{};e.h={h,j,k};I z=0;
        for(int i=0;i<3;i++){int x=e.h[i];e.p+=max(x,0)*E[i].r;e.n+=max(-x,0)*E[i].r;z+=I(x)*E[i].z;for(int t=1;t<=7;t++)e.b[t]+=I(x)*E[i].b[t];}
        if(e.p>N||e.n>N)continue;z%=L;if(z<0)z+=L;assert(z%96==0);
        uint32_t v=z;U w=v/96;zbits[w/64]|=1ULL<<(w%64);shifts[v].push_back(e);++nshift;
    }
    small(0,0,0,0,0);assert(scount==smalln);for(auto& b:buckets)for(auto&c:b)sort(c.begin(),c.end(),[](auto&a,auto&b){return a.r<b.r;});bounds();distances();
    cout<<"N="<<N<<" K="<<K<<" small="<<scount<<" full="<<full<<" shifts="<<nshift<<" zkeys="<<shifts.size()<<"\n";cout.flush();
    // Optional shard of (multiplicity A1, multiplicity A2, multiplicity A4).
    // Number shards consecutively in lexicographic order, each accounting for
    // exactly its own suffix universe; interval [lo,hi) may be specified.
    int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):1000000,job=0;U expected=0,all=0;
    assert(A[0].r==1&&A[1].r==2&&A[2].r==4);
    for(int a=0;a<=1;a++)for(int b=0;a+2*b<=K;b++)for(int c=0;a+2*b+4*c<=K;c++){
        int r=a+2*b+4*c;U cnt=ways[3][K-r];all+=cnt;
        if(job>=lo&&job<hi){expected+=cnt;bigpath.clear();for(int i=0;i<a;i++)bigpath.push_back(1);for(int i=0;i<b;i++)bigpath.push_back(2);for(int i=0;i<c;i++)bigpath.push_back(4);
            uint32_t z=0;int q=0;Mask mask=0;for(int t:bigpath){z=zadd(z,byrank[t].z);q=qadd(q,byrank[t].q);mask|=bit(t);}scan(3,r,z,q,mask);
        }
        job++;
    }
    assert(all==full&&large+skip==expected);
    cout<<"shards="<<job<<" interval="<<lo<<","<<hi<<" expected="<<expected<<" visited="<<large<<" covered="<<skip<<" compatible_pairs="<<pairs<<" disjoint="<<disjoint<<" z_matches="<<zmatch<<" exact_E_matches="<<ematch<<" rank_pass="<<rankpass<<" pure_D_skipped="<<zero<<" calls="<<calls<<" nodes="<<nodes<<" leaves="<<leaves<<" hits="<<hits<<"\n";
}
