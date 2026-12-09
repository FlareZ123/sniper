// Two-shell hypercube gonality certificate (Agent 23).
// Compile: g++ -O3 -std=c++20 two_shell.cpp -o two_shell
// Run: ./two_shell 9, ./two_shell 10, ./two_shell 11
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int MAXN=16;
using Face=array<int,MAXN+1>;
int n,N,d,t,R,m1,m2,H;
int C[MAXN+1][MAXN+1];
int bin(int a,int b){return a>=0 && a<=MAXN && b>=0 && b<=a?C[a][b]:0;}
int lgceil(int x){int l=0;while((1<<l)<x)++l;return l;}
int kk(int i,int q,int j){
    if(q==0)return 0;
    if(j==0)return q;
    if(j>i)return 0;
    if(j==i)return 1;
    int a=n;while(bin(a,i)>q)--a;
    return bin(a,i-j)+kk(i-1,q-bin(a,i),j);
}
vector<int> low[MAXN+1],up[3][MAXN+1];
// Verify arbitrary-edge recurrence independently against initial-segment
// popcount counts, and compute connected full-span projection bounds.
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
    t=R=0;
    for(int s=0;s<=small;s++)if(F[s]>=0 && n*s-2*F[s]<=d){t=s;R=max(R,F[s]/n);}
    H=0;while((1<<(H+1))<=t)++H;
    cout<<"n="<<n<<" small="<<small<<" t="<<t<<" R="<<R<<" H="<<H<<"\n";
}
// All necessary rank conditions derived from link face capacities. For
// each ell, max downset cardinality with q ell-faces on n-1 coords.
// This includes all faces below ell and the largest possible individual
// higher levels under the ell-shadow bound.
vector<int> linkcap[MAXN+1];
vector<vector<int>> minsum;
void link_bounds(){
    for(int ell=1;ell<n;ell++){
        linkcap[ell].resize(bin(n-1,ell)+1);
        for(int q=0;q<=bin(n-1,ell);q++){
            int cap=0;
            for(int j=0;j<ell;j++)cap+=bin(n-1,j);
            cap+=q;
            for(int j=ell+1;j<n;j++){
                int a=0,b=bin(n-1,j);
                while(a<b){int mid=(a+b+1)/2;
                    if(kk(j,mid,j-ell)<=q)a=mid;else b=mid-1;}
                cap+=a;
            }
            linkcap[ell][q]=cap;
        }
    }
    // Exact aggregate minimum of the number of link pairs, conditional
    // on total degree and each link containing at least r faces.
    int INF=1000000;
    minsum.resize(R+1,vector<int>(n*(n-1)+1,INF));
    for(int r=1;r<=R;r++){
        vector<int>g(n,INF);
        for(int a=0;a<n;a++)if((1<<a)>=r){
            if(a==0){g[a]=0;continue;}
            for(int b=0;b<=bin(a,2);b++){
                int x=1;while(bin(x+1,2)<=b)++x;
                int z=b-bin(x,2);
                int cap=(1<<x)+a-x+(z?((1<<z)-1):0);
                if(cap>=r){g[a]=b;break;}
            }
        }
        vector<int>v(n*(n-1)+1,INF);v[0]=0;
        for(int i=0;i<n;i++){
            vector<int>w(v.size(),INF);
            for(int s=0;s<=i*(n-1);s++)if(v[s]<INF)
                for(int a=0;a<n;a++)if(g[a]<INF)w[s+a]=min(w[s+a],v[s]+g[a]);
            v.swap(w);
        }
        minsum[r]=v;
    }
}
// Enumerate all KK-compatible profiles with total size <= t. Enumeration
// is a relaxation only; no claim that every profile is realizable.
template<class Visit> void enumerate(Face& f,int i,int count,int edges,Visit& visit){
    if(i>H || f[i-1]==0){for(int j=i;j<=H;j++)f[j]=0;visit(f,count,edges);return;}
    int hi=min({bin(n,i),t-count,(n-i+1)*f[i-1]/i});
    // lower shadow is monotone in family size
    hi=min(hi,int(upper_bound(low[i].begin(),low[i].end(),f[i-1])-low[i].begin())-1);
    for(int z=0;z<=hi;z++){f[i]=z;enumerate(f,i+1,count+z,edges+i*z,visit);}
}
int cap[MAXN+1];
I profiles=0,cheap=0,rankcases=0,unclosed=0,rankblocks=0;
map<int,I> residual;
vector<Face> failures;
vector<int> failrank;
// RANK: every coordinate link must have >= r faces. Aggregate constraints
// give upper bounds in terms of every support layer, plus the paired DP.
int rank_bound(const Face&f,int edges){
    int r=min(R,edges/n);
    for(int ell=1;ell<H;ell++){
        int q=(ell+1)*f[ell+1]/n;
        r=min(r,linkcap[ell][q]);
    }
    // One link has no H-faces, because there are no (H+1)-faces.
    r=min(r,linkcap[H][0]);
    int a=1,b=r;
    while(a<=b){int mid=(a+b)/2;if(minsum[mid][2*f[2]]<=3*f[3])a=mid+1;else b=mid-1;}
    r=b;
    return r;
}
Face layer(const Face&f,int r,int k){
    Face L{};
    for(int j=0;j<=k+1;j++)L[j]=bin(n,j);
    for(int i=2;i<=min(H,n-k);i++)L[i+k]=up[k][i][f[i]];
    int delta=n-1-lgceil(r),z=k+2;
    int missing=min(n*bin(delta,z-1)/z,(bin(n,2)-f[2])*bin(delta-1,z-2)/bin(z,2));
    L[z]=max(L[z],bin(n,z)-missing);
    return L;
}
int prefix_excess(const Face&L){int s=0,m=0;for(int i=0;i<=n;i++){s+=L[i];m=max(m,s-cap[i]);}return m;}
bool sat_clique(const Face&f,int r){
    int h=lgceil(r),m=f[2],u=n-h-1;
    if(h>=2 && r>3*(1<<(h-2)) && 2*m<n*(h+1)){
        int req=bin(h+1,2)+max((h*u+1)/2,h*u-bin(u,2));
        if(m<req || (2*m==n*h && n%(h+1)!=0))return false;
    }return true;
}
int main(int argc,char**argv){
    n=argc>1?atoi(argv[1]):9;assert(n>=6 && n<=12);N=1<<n;d=N/2-1;m1=n/2;m2=bin(n,2)/3;
    for(int i=0;i<=MAXN;i++)for(int j=0;j<=i;j++)C[i][j]=(j==0||j==i)?1:C[i-1][j-1]+C[i-1][j];
    m2=bin(n,2)/3;
    edge_bounds();link_bounds();
    for(int i=1;i<=H;i++){
        low[i].resize(bin(n,i)+1);
        for(int q=0;q<=bin(n,i);q++)low[i][q]=kk(i,q,1);
        for(int k=1;k<=2;k++)if(i+k<=n){up[k][i].resize(bin(n,i)+1);for(int q=0;q<=bin(n,i);q++)up[k][i][q]=kk(n-i,q,k);}
    }
    // Exact integer check of the mixed-shell charge inequality.
    for(int u=0;u<=n;u++)assert((u/2)*m2+(bin(n-u,2)/3)*m1<=m1*m2);
    Face f{};f[0]=1;f[1]=n;
    auto collect=[](const Face&b,int size,int edges){
        ++profiles;
        if(n*size-2*edges>d)return;
        ++cheap;
        int a=0;for(int i=0;i<=n;i++){a+=b[i];cap[i]=max(cap[i],a);}
    };
    enumerate(f,2,n+1,n,collect);
    cout<<"profiles="<<profiles<<" cheap="<<cheap<<" cap=";for(int i=0;i<=n;i++)cout<<cap[i]<<' ';cout<<"\n"<<flush;
    auto check=[](const Face&s,int size,int edges){
        // If a support fits into some cheap witness it also has size <= the
        // total witness capacity. Every prefix is bounded likewise.
        int p=0;for(int i=0;i<=n;i++){p+=s[i];if(p>cap[i])return;}
        int maxr=rank_bound(s,edges);
        rankcases+=maxr;
        for(int h=0;h<=lgceil(max(1,maxr));h++){
            int r=min(maxr,1<<h);
            if(r==0 || (h>0 && r<=(1<<(h-1))))continue;
            // Radius lower bounds depend only on ceil(log2 r), hence the
            // largest rank in each dyadic block is the hardest. If clique
            // saturation fails at this rank, back off individually.
            int lo=h==0?1:(1<<(h-1))+1;
            while(r>=lo && !sat_clique(s,r))--r;
            if(r<lo)continue;
            ++rankblocks;
            auto L1=layer(s,r,1),L2=layer(s,r,2);
            int e1=prefix_excess(L1),e2=prefix_excess(L2);
            if(e1>=m1*r || 2*e2>=n*m1*r)continue;
            ++unclosed;++residual[r];
            if(failures.size()<1000000){failures.push_back(s);failrank.push_back(r);}
        }
    };
    enumerate(f,2,n+1,n,check);
    cout<<"rankcases="<<rankcases<<" rankblocks="<<rankblocks<<" residual="<<unclosed<<"\n";
    for(auto [r,c]:residual)cout<<r<<":"<<c<<" ";cout<<"\n";
    for(int i=0;i<min(size_t(30),failures.size());i++){
        auto&s=failures[i];int r=failrank[i];
        cout<<"residual "<<r<<" (";for(int j=0;j<=H;j++)cout<<s[j]<<' ';cout<<") excess="<<prefix_excess(layer(s,r,1))<<","<<prefix_excess(layer(s,r,2))<<" thresholds="<<m1*r<<","<<0.5*n*m1*r<<"\n";
    }
    if(unclosed==0)cout<<"PASS two-shell certificate Q"<<n<<"\n";
    return unclosed?1:0;
}
