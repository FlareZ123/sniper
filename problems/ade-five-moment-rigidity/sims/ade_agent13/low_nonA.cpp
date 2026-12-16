// Agent 13: complementary mixed ADE rank-150 census, no support cutoff.
// Exact cyclic residue windows and degree-seven discrete Bernstein bounds.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;
using I=__int128_t;using U=uint64_t;using V=array<long long,8>;using W=array<I,8>;using Mask=array<U,3>;
const int NN=151,TT=151,L=1018710,OWN=8;
int N,K,T;
int add(int a,int b){int x=a+b;return x>=L?x-L:x;}
int sub(int a,int b){return a>=b?a-b:a+L-b;}
int mod(I a){int r=int(a%L);return r<0?r+L:r;}
I parse(string s){I a=0;bool neg=s[0]=='-';for(size_t i=neg;i<s.size();i++){assert(s[i]>='0'&&s[i]<='9');a=10*a+s[i]-'0';}return neg?-a:a;}
long long narrow(I x){assert(x>=numeric_limits<long long>::min()&&x<=numeric_limits<long long>::max());return (long long)x;}
long long floorL(I x){return narrow(x/L-(x%L<0));}
int own(const Mask&m){return m[0]&7;}
Mask setbit(Mask m,int i){m[i/64]|=1ULL<<(i%64);return m;}
bool overlap(const Mask&a,const Mask&b){return (a[0]&b[0])||(a[1]&b[1])||(a[2]&b[2]);}
struct Type {int r,ex,z;W b{};};vector<Type>A;
struct Small {Mask m;uint32_t id;uint8_t r;array<long long,3> h;};
vector<vector<Small>> bucket(L);
U ways[TT][NN]{};
long long B[NN][8]{}, M[NN][8][NN]{};
struct Poly {int a,b;};vector<Poly> polys;
long long F[NN][21][NN]{},coef[NN][21][8]{};
I upper[3][NN]{};long long negRate[3]{};
vector<uint8_t> D;
uint8_t* dptr(int mask,int i){return D.data()+(size_t(mask)*(T+1)+i)*L;}
U scount=0;
void small(int i,int r,int z,Mask m,const W&w){
    assert(scount<=numeric_limits<uint32_t>::max());Small s{};s.id=scount++;s.r=r;s.m=m;for(int j=5;j<=7;j++)s.h[j-5]=floorL(w[j]);bucket[z].push_back(s);
    for(int j=i;j<T&&A[j].r<=K/2-r;j++){
        W x=w;for(int h=5;h<=7;h++)x[h]+=A[j].b[h];small(j,r+A[j].r,add(z,A[j].z),setbit(m,j),x);
    }
}
void prepare(){
    // All binomial and exact unbounded partition bounds.
    for(int b=0;b<=N;b++){B[b][0]=1;for(int j=1;j<=7&&j<=b;j++)B[b][j]=B[b-1][j-1]+B[b-1][j];}
    for(int a=1;a<=6;a++)for(int b=1;a+b<=7;b++)polys.push_back({a,b});assert(polys.size()==21);
    for(int m=7;m<=N;m++){
        for(int j=2;j<=7;j++)for(int b=0;b<=N;b++)M[m][j][b]=(b/m)*B[m][j]+B[b%m][j];
        for(int h=0;h<21;h++){
            auto [a,b]=polys[h];long long val[NN]{};for(int k=0;k<=m;k++)val[k]=narrow(I(B[m-k][a])*B[k][b]);
            // Newton forward differences: coefficients in the binomial basis.
            long long tab[8];for(int k=0;k<=7;k++)tab[k]=val[k];
            for(int j=0;j<=7;j++){coef[m][h][j]=tab[0];for(int k=0;k<7-j;k++)tab[k]=tab[k+1]-tab[k];}
            assert(coef[m][h][0]==0);
            for(int k=0;k<=m;k++){I x=0;for(int j=1;j<=7;j++)x+=I(coef[m][h][j])*B[k][j];assert(x==val[k]);}
            for(int s=0;s<=N;s++)for(int k=1;k<=m&&k<=s;k++)F[m][h][s]=max(F[m][h][s],F[m][h][s-k]+val[k]);
        }
    }
    // For each high coordinate, lower bound any positive completion and upper
    // bound a negative completion whose non-A total is at most h.
    for(int j=5;j<=7;j++){
        int q=j-5;for(auto&a:A)if(a.b[j]<0){I den=I(L)*a.r;negRate[q]=max(negRate[q],narrow((-a.b[j]+den-1)/den));}
        const I impossible=-(I(1)<<120);array<I,NN> dp;dp.fill(impossible);dp[0]=0;
        for(int b=1;b<=N;b++)for(auto&a:A)if(a.r<=b&&dp[b-a.r]!=impossible)dp[b]=max(dp[b],dp[b-a.r]+a.b[j]);
        for(int h=0;h<=K/2;h++){upper[q][h]=(h?upper[q][h-1]:impossible);if(dp[h]!=impossible)upper[q][h]=max(upper[q][h],dp[h]+I(L)*B[N-h][j]);}
    }
}
void distances(){
    D.assign(size_t(OWN)*(T+1)*L,uint8_t(K+1));
    #pragma omp parallel for schedule(dynamic)
    for(int mask=0;mask<OWN;mask++){
        auto *end=dptr(mask,T);
        for(int q=0;q<L;q++)for(auto&s:bucket[q])if(!(own(s.m)&mask))end[q]=min<int>(end[q],s.r);
        for(int i=T-1;i>=0;i--){
            auto *d=dptr(mask,i),*next=dptr(mask,i+1);copy(next,next+L,d);int z=A[i].z,r=A[i].r;
            if(z){int step=L-z,g=gcd(step,L),len=L/g;
                for(int start=0;start<g;start++){int q=start;for(int k=0;k<2*len;k++){int u=add(q,step);d[u]=min<int>(d[u],d[q]+r);q=u;}assert(q==start);}
            }
            for(int q=0;q<L;q++){assert(d[q]<=next[q]);assert(d[sub(q,z)]<=d[q]+r);}
        }
        for(int q=0;q<L;q++)for(auto&s:bucket[q])if(!(own(s.m)&mask))assert(end[q]<=s.r);
    }
}
struct Counts {U visited=0,covered=0,rawPairs=0,disjoint=0,highPass=0,calls=0,nodes=0,bernPrune=0,leaves=0,hits=0;Counts& operator+=(const Counts&x){visited+=x.visited;covered+=x.covered;rawPairs+=x.rawPairs;disjoint+=x.disjoint;highPass+=x.highPass;calls+=x.calls;nodes+=x.nodes;bernPrune+=x.bernPrune;leaves+=x.leaves;hits+=x.hits;return *this;}};
struct Search{
    Counts c;vector<int> big,smallp;array<int,NN> acoef{};
    void decode(U id,int cap){smallp.clear();int i=0;while(id){--id;bool found=false;for(int j=i;j<T&&A[j].r<=cap;j++){
        U cnt=ways[j][cap-A[j].r];if(id<cnt){smallp.push_back(j);cap-=A[j].r;i=j;found=true;break;}id-=cnt;
    }assert(found);}}
    void report(int p,int n){
        ++c.hits;
        #pragma omp critical
        {cout<<"HIT slack="<<p<<","<<n<<" nonAplus=";for(int i:big)cout<<(A[i].ex?'E':'D')<<A[i].r<<",";
        cout<<" nonAminus=";for(int i:smallp)cout<<(A[i].ex?'E':'D')<<A[i].r<<",";
        cout<<" A=";for(int i=1;i<=N;i++)if(acoef[i])cout<<i<<":"<<acoef[i]<<",";cout<<"\n";cout.flush();}
    }
    void dfs(int m,int p,int n,const V&t){
        ++c.nodes;assert(t[1]==p-n);m=min(m,max({7,p,n}));
        for(int j=2;j<=7;j++)if(t[j]>M[m][j][p]||t[j]<-M[m][j][n])return;
        for(int h=0;h<21;h++){
            const auto [a,b]=polys[h];I x=0;if(a==1)x=I(m-b)*t[b]-I(b+1)*t[b+1];else for(int j=1;j<=a+b;j++)x+=I(coef[m][h][j])*t[j];
            if(x>F[m][h][p]||x<-F[m][h][n]){if(a>=2)++c.bernPrune;return;}
        }
        if(m==7){
            ++c.leaves;V w=t;
            for(int k=7;k>=1;k--){long long x=w[k];if(x>p/k||x<-(n/k))return;
                if(x>0)p-=int(x)*k;else n+=int(x)*k;acoef[k]=int(x);for(int j=1;j<=k;j++)w[j]-=x*B[k][j];}
            assert(p==n);for(int j=1;j<=7;j++)assert(w[j]==0);report(p,n);return;
        }
        for(int x=-(n/m);x<=p/m;x++){acoef[m]=x;V w=t;for(int j=1;j<=7;j++)w[j]-=x*B[m][j];dfs(m-1,p-max(x,0)*m,n-max(-x,0)*m,w);}acoef[m]=0;
    }
    void complete(const Small&s,int r){
        decode(s.id,K/2);W w{};int rr=0;
        for(int a:smallp){rr+=A[a].r;for(int j=1;j<=7;j++)w[j]+=A[a].b[j];}assert(rr==s.r);
        for(int a:big)for(int j=1;j<=7;j++)w[j]-=A[a].b[j];
        // Equal cyclic residues imply exact integrality; checked again here.
        int p=N-r,n=N-s.r;V t{};
        for(int j=1;j<=7;j++){assert(w[j]%L==0);I x=w[j]/L;if(j>=2&&(x>B[p][j]||x<-B[n][j]))return;t[j]=narrow(x);}
        assert(t[1]==p-n);++c.calls;acoef.fill(0);dfs(max({7,p,n}),p,n,t);
    }
    void scan(int i,int r,int z,Mask mask,const W&w){
        U cnt=ways[i][K-r];
        if(r+dptr(own(mask),i)[z]>K){c.covered+=cnt;return;}
        int maxs=min(K/2,K-r);for(int j=5;j<=7;j++)if(w[j]-I(L)*negRate[j-5]*(N-r)>upper[j-5][maxs]){c.covered+=cnt;return;}
        ++c.visited;
        if(r){int maxr=min(r,K-r),p=N-r;array<long long,3> hi{};for(int j=5;j<=7;j++)hi[j-5]=floorL(w[j]);
            for(const auto&s:bucket[z]){
                if(s.r>maxr)break;++c.rawPairs;if(overlap(mask,s.m))continue;++c.disjoint;int n=N-s.r;bool good=true;
                for(int j=5;j<=7;j++){long long x=s.h[j-5]-hi[j-5];if(x>B[p][j]||x<-B[n][j]){good=false;break;}}
                if(!good)continue;++c.highPass;complete(s,r);
            }
        }
        for(int j=i;j<T&&A[j].r<=K-r;j++){
            W x=w;for(int h=5;h<=7;h++)x[h]+=A[j].b[h];big.push_back(j);scan(j,r+A[j].r,add(z,A[j].z),setbit(mask,j),x);big.pop_back();
        }
    }
};
int main(int argc,char**argv){int ll;cin>>N>>K>>ll>>T;assert(7<=N&&N<NN&&K<=N&&ll==L&&T+1<TT);array<int,8> G{};for(int j=1;j<=7;j++)cin>>G[j];assert(G[7]==1);
    for(int i=0;i<T;i++){Type a;cin>>a.r>>a.ex>>a.z;assert(0<=a.z&&a.z<L);for(int j=1;j<=7;j++){string s;cin>>s;a.b[j]=parse(s);assert(mod(a.b[j])==I(a.z)*G[j]%L);}assert(a.b[1]==I(L)*a.r);A.push_back(a);}
    assert(A[0].r==4&&!A[0].ex&&A[1].r==5&&!A[1].ex&&A[2].r==6&&!A[2].ex);
    for(int b=0;b<=K;b++)ways[T][b]=1;
    for(int i=T-1;i>=0;i--)for(int b=0;b<=K;b++)ways[i][b]=ways[i+1][b]+(b>=A[i].r?ways[i][b-A[i].r]:0);
    U gen[NN]{};gen[0]=1;for(auto&a:A)for(int b=a.r;b<=K;b++)gen[b]+=gen[b-a.r];U full=0,smalln=0;for(int b=0;b<=K;b++){full+=gen[b];if(b<=K/2)smalln+=gen[b];}assert(full==ways[0][K]&&smalln==ways[0][K/2]);
    small(0,0,0,{},{});assert(scount==smalln);for(auto& b:bucket)sort(b.begin(),b.end(),[](auto&a,auto&b){return a.r<b.r;});prepare();distances();
    cout<<"N="<<N<<" K="<<K<<" types="<<T<<" small="<<scount<<" full="<<full<<"\n";cout.flush();
    vector<pair<int,int>> jobs;U all=0;for(int a=0;4*a<=K;a++)for(int b=0;4*a+5*b<=K;b++){jobs.push_back({a,b});all+=ways[2][K-4*a-5*b];}assert(all==full);
    int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):jobs.size();assert(0<=lo&&lo<=hi&&hi<=(int)jobs.size());
    Counts total;U expected=0;
    #pragma omp parallel for schedule(dynamic,1)
    for(int job=lo;job<hi;job++){
        auto [a,b]=jobs[job];int r=4*a+5*b,z=0;Mask m{};W w{};Search s;
        for(int i=0;i<a;i++){s.big.push_back(0);z=add(z,A[0].z);m=setbit(m,0);for(int j=5;j<=7;j++)w[j]+=A[0].b[j];}
        for(int i=0;i<b;i++){s.big.push_back(1);z=add(z,A[1].z);m=setbit(m,1);for(int j=5;j<=7;j++)w[j]+=A[1].b[j];}
        s.scan(2,r,z,m,w);U cnt=ways[2][K-r];assert(s.c.visited+s.c.covered==cnt);
        #pragma omp critical
        {total+=s.c;expected+=cnt;cout<<"job="<<job<<" a="<<a<<" b="<<b<<" expected="<<cnt<<" visited="<<s.c.visited<<" hits="<<s.c.hits<<"\n";cout.flush();}
    }
    assert(total.visited+total.covered==expected);auto c=total;
    cout<<"jobs="<<jobs.size()<<" interval="<<lo<<","<<hi<<" expected="<<expected<<" visited="<<c.visited<<" covered="<<c.covered<<" pairs="<<c.rawPairs<<" disjoint="<<c.disjoint<<" high_pass="<<c.highPass<<" calls="<<c.calls<<" nodes="<<c.nodes<<" bernstein_prunes="<<c.bernPrune<<" leaves="<<c.leaves<<" hits="<<c.hits<<"\n";
}
