// Agent 23 shifted-link certificate, all arithmetic exact.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int MAXN=16,INF=100000000;
using Face=array<int,MAXN+1>;
int n,m,N,d,t,H,linkH,cap[MAXN+1],C[MAXN+1][MAXN+1];
int bin(int a,int b){return a>=0 && a<=MAXN && b>=0 && b<=a?C[a][b]:0;}
int kk(int i,int q,int j){
    if(q==0)return 0;
    if(j==0)return q;
    if(j>i)return 0;
    if(j==i)return 1;
    int a=n;while(bin(a,i)>q)--a;
    return bin(a,i-j)+kk(i-1,q-bin(a,i),j);
}
vector<int> lo[MAXN+1],up[MAXN+1][MAXN+1];
int hi(int i,int a,int dim){
    return min((dim-i+1)*a/i,int(upper_bound(lo[i].begin(),lo[i].end(),a)-lo[i].begin())-1);
}
void edge_bounds(){
    vector<int>E={0,0},F={-1,0};
    for(int k=1;k<=n;k++){
        int half=1<<(k-1);
        vector<int>G(2*half+1),J(2*half+1,-1);
        for(int s=1;s<=2*half;s++)G[s]=G[s-1]+__builtin_popcount(s-1);
        for(int a=0;a<=half;a++)for(int b=0;b<=a;b++)assert(E[a]+E[b]+b<=G[a+b]);
        for(int v=1;v<=half;v++)if(F[v]>=0)for(int u=1;u<=v;u++)
            J[v+u]=max(J[v+u],min(G[v+u],F[v]+E[u]+u));
        E.swap(G);F.swap(J);
    }
    int small=0;
    for(int s=0;s<=N/2;s++)if(n*s-2*E[s]<=d)small=s;
    assert(3*small<N);
    t=0;for(int s=0;s<=small;s++)if(F[s]>=0 && n*s-2*F[s]<=d)t=s;
    H=0;while((1<<(H+1))<=t)++H;
    cout<<"n="<<n<<" small="<<small<<" t="<<t<<" H="<<H<<"\n";
}
// DP over relaxed f-vectors. q is the number of vertices so far or
// remaining size capacity; a is the last layer count. Minimum cut costs.
using Mat=vector<vector<int>>;
Mat tail[MAXN+2];
void capacities(){
    tail[H+1]=Mat(bin(n,H)+1,vector<int>(t+1,0));
    for(int i=H;i>=2;i--){
        int A=bin(n,i-1),B=bin(n,i);
        tail[i]=Mat(A+1,vector<int>(t+1,INF));
        vector<int> pref(B+1,INF);
        for(int q=0;q<=t;q++){
            int best=INF;
            for(int b=0;b<=min(B,q);b++){
                best=min(best,(n-2*i)*b+tail[i+1][b][q-b]);pref[b]=best;
            }
            for(int a=0;a<=A;a++)tail[i][a][q]=pref[min(q,hi(i,a,n))];
        }
    }
    Mat pre(bin(n,1)+1,vector<int>(t+1,INF));
    pre[n][n+1]=n+n*(n-2);cap[0]=1;cap[1]=n+1;
    for(int i=2;i<=H;i++){
        int A=bin(n,i-1),B=bin(n,i);
        for(int q=0;q<=t;q++)for(int a=A-1;a>=0;a--)pre[a][q]=min(pre[a][q],pre[a+1][q]);
        Mat nex(B+1,vector<int>(t+1,INF));
        for(int b=0;b<=B;b++){
            int a=max(lo[i][b],(i*b+n-i)/(n-i+1));
            if(a>A)continue;
            for(int q=b;q<=t;q++)if(pre[a][q-b]<INF){
                int val=pre[a][q-b]+(n-2*i)*b;nex[b][q]=val;
                if(val+tail[i+1][b][t-q]<=d)cap[i]=max(cap[i],q);
            }
        }
        pre.swap(nex);
    }
    for(int i=H+1;i<=n;i++)cap[i]=cap[H];
    cout<<"cap:";for(int i=0;i<=n;i++)cout<<' '<<cap[i];cout<<"\n";
}
// Exact shell constants scaled by a common denominator.
I scale=1,M[MAXN+1];
void constants(){
    // use a common denominator of products of factors
    // (floor(j/2)+1) over j=2..k; each factor occurs at most twice.
    for(int j=2;j<=n-1;j++)scale*=j/2+1;
    for(int j=1;j<n;j+=2)if(j+1<n){
        int a=bin(n,j)/(j+1),b=bin(n,j+1)/(j+2);
        for(int x=0;x<=a;x++){
            int y=(bin(n,j+1)-kk(n-j,(j+1)*x,1))/(j+2);
            assert(x*b+y*a<=a*b);
        }
    }
    for(int j=1;j<n;j++){
        I cur=scale,tot=scale;
        for(int k=j;k<n;k++){
            if(k>j){assert(cur*(n-k)%(k/2+1)==0);cur=cur*(n-k)/(k/2+1);tot+=cur;}
            M[k]=max(M[k],I(bin(n,j)/(j+1))*tot);
        }
    }
    cout<<"M/"<<scale<<":";for(int k=1;k<n;k++)cout<<' '<<M[k];cout<<"\n";
}
Face L(const Face&f,int k){
    Face out{};
    // N_k[T] in two slices = N_{k+1}[F] and N_k[F].
    for(int z=0;z<=n;z++){
        int a=z-(k+1),b=z-1-k;
        if(z<=m)out[z]+=a<=0?bin(m,z):up[k+1][a][f[a]];
        if(z>=1)out[z]+=b<=0?bin(m,z-1):up[k][b][f[b]];
    }
    return out;
}
int excess(const Face&l){int a=0,res=0;for(int z=0;z<=n;z++){a+=l[z];res=max(res,a-cap[z]);}return res;}
I profiles=0,fit=0,fail=0;
void check(Face&f,int r){
    ++profiles;
    if(excess(L(f,0))>0)return;
    ++fit;
    for(int k=1;k<n;k++){
        if(M[k]*r>I(N)*scale)break;
        if(I(excess(L(f,k)))*scale>=M[k]*r)return;
    }
    ++fail;
}
void enumerate(Face&f,int i,int r){
    if(i>linkH||f[i-1]==0){for(int j=i;j<=linkH;j++)f[j]=0;check(f,r);return;}
    int upper=min({bin(m,i),hi(i,f[i-1],m),cap[n]/2-r});
    for(int z=0;z<=upper;z++){
        f[i]=z;
        // Every prefix of minimal support uses only existing layers.
        // Every known link layer forces both a shadow and its lifted copy.
        bool ok=true;int p=1;
        for(int j=1;j<=i+1;j++){p+=up[1][j-1][f[j-1]]+f[j-1];if(p>cap[j]){ok=false;break;}}
        if(ok)enumerate(f,i+1,r+z);
    }
}
int main(int argc,char**argv){
    n=argc>1?atoi(argv[1]):11;assert(n>=6&&n<=13);m=n-1;N=1<<n;d=N/2-1;
    for(int i=0;i<=MAXN;i++)for(int j=0;j<=i;j++)C[i][j]=(j==0||j==i)?1:C[i-1][j-1]+C[i-1][j];
    edge_bounds();
    for(int i=1;i<=H;i++){lo[i].resize(bin(n,i)+1);for(int q=0;q<=bin(n,i);q++)lo[i][q]=kk(i,q,1);}
    capacities();constants();
    linkH=H-1;
    for(int k=0;k<=m;k++)for(int i=0;i<=m-k;i++){
        up[k][i].resize(bin(m,i)+1);for(int q=0;q<=bin(m,i);q++)up[k][i][q]=kk(m-i,q,k);
    }
    // At k=m+1 no first-slice lookup needed, since z<=m.
    Face f{};f[0]=1;enumerate(f,1,1);
    cout<<"profiles="<<profiles<<" fit="<<fit<<" fail="<<fail<<"\n";
}
