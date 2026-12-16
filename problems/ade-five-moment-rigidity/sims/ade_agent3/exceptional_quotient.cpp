#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using I=__int128_t; using U=uint64_t; using V=array<long long,8>; using W=array<I,8>;
const int N=149,K=109,Q0=8,Q1=3072,Q=Q0*Q1; const U L=4172636160ULL;
struct Key { unsigned p=0,x=0; U z=0; };
Key add(Key a,Key b){return {a.p^b.p,(a.x+b.x)&255,(a.z+b.z>=L?a.z+b.z-L:a.z+b.z)};}
Key neg(Key a){return {a.p,(-a.x)&255,a.z?L-a.z:0};}
U pack(Key a){return (a.z<<9)|(a.x<<1)|a.p;}
int proj(Key a){return int(a.x&7)*Q1+int((2988LL*a.x+1536LL*a.p-19LL*static_cast<long long>(a.z))%Q1+Q1)%Q1;}
int qadd(int a,int b){int x=(a/Q1+b/Q1)&7,y=a%Q1+b%Q1;return x*Q1+(y>=Q1?y-Q1:y);}
int qneg(int a){return ((-(a/Q1))&7)*Q1+((Q1-a%Q1)%Q1);}
I parseI(string s){bool neg=s[0]=='-';I x=0;for(size_t i=neg;i<s.size();i++){assert(s[i]>='0'&&s[i]<='9');x=10*x+(s[i]-'0');}return neg?-x:x;}
struct Type {int r; Key k; int q; W v{};};
vector<Type>A;array<Type,3>E;
struct Rec {Key k;int r;U mask;vector<unsigned char> path;};
struct Shift {int p,n;array<int,3> h;W v;};
array<vector<Rec>,Q> buckets;unordered_map<U,vector<Shift>> shifts;
vector<unsigned char> path;
U ways[K+2][K+1]{};
long long B[N+1][8]{}, M[N+1][8][N+1]{}, F[N+1][8][N+1]{};
U scount=0,large=0,skipped=0,prunes=0,qmatches=0,disjoint=0,ematches=0,budgetpass=0,zeroAE=0,calls=0,nodes=0,leaves=0,hits=0;
array<int,N+1> Dcoef{};vector<unsigned char> const* spath=nullptr;Shift const* eshift=nullptr;
void printHit(int p,int n){
    ++hits;cout<<"HIT remaining_p="<<p<<" remaining_n="<<n<<" largeA=";
    for(int r:path)cout<<r<<",";
    cout<<" smallA=";for(int r:*spath)cout<<r<<",";
    cout<<" E=";for(int x:eshift->h)cout<<x<<",";
    cout<<" D=";for(int m=2;m<=N;m++)if(Dcoef[m])cout<<m<<":"<<Dcoef[m]<<",";
    cout<<"\n";cout.flush();
}
void dfsD(int m,int p,int n,V const&t){
    ++nodes;assert(t[1]==p-n);m=min(m,max({7,p,n}));
    for(int j=2;j<=7;j++){
        if(t[j]>M[m][j][p] || t[j]<-M[m][j][n])return;
        I z=I(m-j+1)*t[j-1]-I(j)*t[j];
        if(z>F[m][j][p] || z<-F[m][j][n])return;
    }
    if(m==7){
        ++leaves;V w=t;int p0=p,n0=n;
        for(int k=7;k>=1;k--){long long c=w[k];if(c>p/k||c<-(n/k)||(k==1&&c))return;
            if(c>0)p-=int(c)*k;else n+=int(c)*k;Dcoef[k]=int(c);for(int j=1;j<=k;j++)w[j]-=c*B[k][j];}
        assert(p==n);for(int j=1;j<=7;j++)assert(w[j]==0);printHit(p0,n0);return;
    }
    for(int c=-(n/m);c<=p/m;c++){
        Dcoef[m]=c;V w=t;for(int j=1;j<=7;j++)w[j]-=c*B[m][j];dfsD(m-1,p-max(c,0)*m,n-max(-c,0)*m,w);
    }Dcoef[m]=0;
}
array<W,K+1> cols;
void complete(Rec const&s,Shift const&e,int r){
    int p=N-r-e.p,n=N-s.r-e.n;if(p<0||n<0)return;
    ++budgetpass;
    if(path.empty()&&s.path.empty()&&e.p+e.n==0){++zeroAE;return;} // pure formal D: earlier A-only minimum
    W w{};for(int a:s.path)for(int j=1;j<=7;j++)w[j]+=cols[a][j];for(int a:path)for(int j=1;j<=7;j++)w[j]-=cols[a][j];
    V t{};for(int j=1;j<=7;j++){w[j]-=e.v[j];assert(w[j]%I(L)==0);I x=w[j]/I(L);assert(x<=numeric_limits<long long>::max()&&x>=numeric_limits<long long>::min());t[j]=(long long)x;}
    assert(t[1]==p-n);++calls;spath=&s.path;eshift=&e;Dcoef.fill(0);dfsD(max({7,p,n}),p,n,t);
}
int T;vector<vector<unsigned char>> dist;
void small(int i,int r,Key k,int q,U mask){
    ++scount;buckets[q].push_back({k,r,mask,path});
    for(int j=i;j<T&&A[j].r<=K/2-r;j++){
        auto a=A[j];path.push_back(a.r);small(j+(a.r==1),r+a.r,add(k,a.k),qadd(q,a.q),mask|(1ULL<<a.r));path.pop_back();
    }
}
void scan(int i,int r,Key k,int q,U mask){
    if(r+dist[i][q]>K){skipped+=ways[i][K-r];++prunes;return;}
    ++large;
    auto const &bucket=buckets[q];int maxs=min(r,K-r);
    for(auto const&s:bucket){if(s.r>maxs)break;++qmatches;if(mask&s.mask)continue;++disjoint;
        auto it=shifts.find(pack(add(s.k,neg(k))));if(it==shifts.end())continue;
        for(auto const&e:it->second){++ematches;complete(s,e,r);}
    }
    for(int j=i;j<T&&A[j].r<=K-r;j++){
        auto const &a=A[j];path.push_back(a.r);scan(j+(a.r==1),r+a.r,add(k,a.k),qadd(q,a.q),mask|(a.r<64?(1ULL<<a.r):0));path.pop_back();
    }
}
void initD(){
    for(int b=0;b<=N;b++){B[b][0]=1;for(int j=1;j<=7&&j<=b;j++)B[b][j]=B[b-1][j-1]+B[b-1][j];}
    for(int m=7;m<=N;m++)for(int j=2;j<=7;j++)for(int b=0;b<=N;b++){
        M[m][j][b]=(b/m)*B[m][j]+B[b%m][j];long long best=0;
        for(int k=1;k<=m&&k<=b;k++)best=max(best,F[m][j][b-k]+(m-k)*B[k][j-1]);
        F[m][j][b]=best;
    }
}
void initDist(){
    dist.assign(T+1,vector<unsigned char>(Q,K+1));
    for(int q=0;q<Q;q++)for(auto const&s:buckets[q])dist[T][q]=min<int>(dist[T][q],s.r);
    for(int i=T-1;i>=0;i--){dist[i]=dist[i+1];int dq=qneg(A[i].q),r=A[i].r;vector<char> seen(Q);for(int a=0;a<Q;a++)if(!seen[a]){
        vector<int> cy;int x=a;do{seen[x]=1;cy.push_back(x);x=qadd(x,dq);}while(x!=a);
        for(int pass=0;pass<2;pass++)for(int v:cy){int u=qadd(v,dq);dist[i][u]=min<int>(dist[i][u],dist[i][v]+r);}
    }}
    for(int q=0;q<Q;q++)for(auto const&s:buckets[q])assert(dist[T][q]<=s.r);
    for(int i=0;i<T;i++)for(int q=0;q<Q;q++){assert(dist[i][q]<=dist[i+1][q]);assert(dist[i][qadd(q,qneg(A[i].q))]<=dist[i][q]+A[i].r);}
}
int main(){
    int nn,kk;U ll;cin>>nn>>kk>>ll;assert(nn==N&&kk==K&&ll==L);
    auto read=[](){Type a;int q0,q1;cin>>a.r>>a.k.p>>a.k.x>>a.k.z>>q0>>q1;assert(cin&&a.k.p<2&&a.k.x<256&&a.k.z<L&&q0>=0&&q0<8&&q1>=0&&q1<Q1);a.q=q0*Q1+q1;assert(proj(a.k)==a.q);for(int j=1;j<=7;j++){string s;cin>>s;a.v[j]=parseI(s);}assert(a.v[1]==I(L)*a.r);return a;};
    for(int i=1;i<=K;i++){Type a=read();assert(a.r==i);cols[i]=a.v;if(i!=3)A.push_back(a);}
    for(int i=0;i<3;i++){E[i]=read();assert(E[i].r==6+i&&E[i].q==0);}
    T=A.size();assert(T==K-1);for(int b=0;b<=K;b++)ways[T][b]=1;
    U gen[K+1]{};gen[0]=1;for(auto const&a:A){if(a.r==1){for(int i=K;i>=1;i--)gen[i]+=gen[i-1];}else for(int i=a.r;i<=K;i++)gen[i]+=gen[i-a.r];}
    for(int i=T-1;i>=0;i--)for(int b=0;b<=K;b++)ways[i][b]=ways[i+1][b]+(b>=A[i].r?ways[i+(A[i].r==1)][b-A[i].r]:0);
    U gt=0,gs=0;for(int i=0;i<=K;i++){gt+=gen[i];if(i<=K/2)gs+=gen[i];}assert(gt==ways[0][K]);
    U nsh=0;for(int a=-N/6;a<=N/6;a++)for(int b=-N/7;b<=N/7;b++)for(int c=-N/8;c<=N/8;c++){
        Shift e{};e.h={a,b,c};Key k{};for(int i=0;i<3;i++){int h=e.h[i];e.p+=max(h,0)*E[i].r;e.n+=max(-h,0)*E[i].r;Key ek=h>=0?E[i].k:neg(E[i].k);for(int j=0;j<abs(h);j++)k=add(k,ek);for(int j=1;j<=7;j++)e.v[j]+=I(h)*E[i].v[j];}
        if(e.p>N||e.n>N)continue;
        assert(proj(k)==0);shifts[pack(k)].push_back(e);++nsh;
    }
    small(0,0,{},0,0);assert(path.empty()&&scount==gs&&scount==ways[0][K/2]);
    for(auto &b:buckets)sort(b.begin(),b.end(),[](auto const&a,auto const&b){return a.r<b.r;});
    initD();initDist();cout<<"small="<<scount<<" full="<<gt<<" exceptional_tuples="<<nsh<<" exact_shift_keys="<<shifts.size()<<"\n";cout.flush();
    auto start=chrono::steady_clock::now();scan(0,0,{},0,0);assert(path.empty()&&large+skipped==gt);
    cout<<"visited="<<large<<" covered="<<skipped<<" prunes="<<prunes<<" quotient_matches="<<qmatches<<" disjoint="<<disjoint<<" E_matches="<<ematches<<" rank_pass="<<budgetpass<<" pure_D_skipped="<<zeroAE<<" D_calls="<<calls<<" D_nodes="<<nodes<<" D_leaves="<<leaves<<" hits="<<hits<<"\n";
    cout<<"elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" sec\n";
}
