// Exact finite certificate for the Q10 gonality lower bound.
// C++17; g++ -O3 -std=c++17 q10_gonality_agent6.cpp && ./a.out
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int n=10, N=1<<n, d=N/2-1, K=3, MAXLEVEL=7;
using Profile=array<int,MAXLEVEL+1>;
int choose[21][21], upper[MAXLEVEL+1][K+1][253], lower[MAXLEVEL+1][253];
int M[K+1], cap[n+1], linkpair[59][10], linktotal[59][46];
vector<Profile> B;
long long profiles=0, supported=0, prefix_failed=0, joint_failed=0, excluded_link=0, excluded_clique=0;
array<long long,59> residual{};
int t, R;
int bin(int a,int b){return a>=0 && b>=0 && b<=a ? choose[a][b] : 0;}
int ceildiv(int a,int b){return (a+b-1)/b;}
int logceil(int r){int k=0;while((1<<k)<r)++k;return k;}
// j-fold lower shadow from the binomial representation (Kruskal--Katona).
int shadow(int k,int m,int j){
    if(!m)return 0;
    int x=n, ans=0;
    while(m && k>0){while(bin(x,k)>m)--x; m-=bin(x,k); ans+=bin(x,k-j);--x;--k;}
    assert(m==0);return ans;
}
void cut_bounds(){
    vector<int>E={0,0},F={-100000,0};
    for(int h=1;h<=n;h++){
        int q=1<<(h-1);vector<int>e(2*q+1),f(2*q+1,-100000);
        for(int s=0;s<=2*q;s++){
            for(int a=max(0,s-q);a<=min(q,s);a++)e[s]=max(e[s],E[a]+E[s-a]+min(a,s-a));
            for(int u=max(1,s-q);u<=s/2;u++)if(F[s-u]>=0)f[s]=max(f[s],F[s-u]+E[u]+u);
            f[s]=min(f[s],e[s]);
        }
        E.swap(e);F.swap(f);
    }
    int small=0;
    for(int s=0;s<=N/2;s++)if(n*s-2*E[s]<=d)small=s;
    assert(small==170 && 3*small<N);
    t=R=0;
    for(int s=0;s<=small;s++)if(F[s]>=0 && n*s-2*F[s]<=d){t=s;R=max(R,F[s]/n);}
    assert(t==168 && R==58 && (1<<(MAXLEVEL+1))>t);
}
// In a coordinate link with a singleton vertices and b pairs, the number
// of faces is at most that of the colex b-edge graph's clique complex.
int max_link(int a,int b){
    int x=1;while(bin(x+1,2)<=b)++x;
    int z=b-bin(x,2);
    assert(x<=a && (z==0 || x<a));
    return (1<<x)+a-x+(z ? (1<<z)-1 : 0);
}
void link_bounds(){
    const int inf=100000;
    for(int r=1;r<=R;r++){
        for(int a=0;a<n;a++){
            linkpair[r][a]=inf;
            if((1<<a)<r)continue;
            if(a==0){linkpair[r][a]=0;continue;}
            for(int b=0;b<=bin(a,2);b++)if(max_link(a,b)>=r){linkpair[r][a]=b;break;}
        }
        // Minimise the sum of link pair counts over n degrees summing to 2m.
        vector<int>dp(n*(n-1)+1,inf);dp[0]=0;
        for(int i=0;i<n;i++){
            vector<int>next(dp.size(),inf);
            for(int s=0;s<=(n-1)*i;s++)if(dp[s]<inf)
                for(int a=0;a<n;a++)next[s+a]=min(next[s+a],dp[s]+linkpair[r][a]);
            dp.swap(next);
        }
        for(int m=0;m<=bin(n,2);m++)linktotal[r][m]=dp[2*m];
    }
}
// Enumerate a relaxation of the profiles of full-span downsets of size <=t.
// Every real profile satisfies all the inequalities used here.
template<class Visit> void enumerate(Profile &f,int i,int size,int edges,Visit &visit){
    if(i>MAXLEVEL || f[i-1]==0){
        for(int j=i;j<=MAXLEVEL;j++)f[j]=0;
        visit(f,size,edges);return;
    }
    int maximum=min({bin(n,i),t-size,(n-i+1)*f[i-1]/i});
    for(int m=0;m<=maximum;m++){
        if(lower[i][m]>f[i-1])break;
        bool possible=true;
        if(m)for(int j=0;j<i;j++)if(f[j]<bin(i,j))possible=false;
        if(!possible)continue;
        f[i]=m;enumerate(f,i+1,size+m,edges+i*m,visit);
    }
}
int deficit(const array<int,n+1>& l,const Profile& b){
    int z=0;for(int j=0;j<=n;j++)z+=max(0,l[j]-(j<=MAXLEVEL?b[j]:0));return z;
}
void check(const Profile&s,int size,int edges){
    ++profiles;
    int m=s[2],rmax=min({R,edges/n,1<<(2*m/n)});
    for(int r=1;r<=rmax;r++){
        ++supported;
        array<array<int,n+1>,K+1>L{};
        int delta=n-1-logceil(r);
        bool pass=false;
        for(int k=1;k<=K;k++){
            for(int j=0;j<=k+1;j++)L[k][j]=bin(n,j);
            int z=k+2;
            int missing=min(n*bin(delta,z-1)/z,(bin(n,2)-m)*bin(delta-1,z-2)/bin(z,2));
            L[k][z]=max(upper[2][k][m],bin(n,z)-missing);
            for(int i=3;i<=min(MAXLEVEL,n-k);i++)L[k][i+k]=upper[i][k][s[i]];
            int pref=0;
            for(int j=0;j<=n;j++){
                pref+=L[k][j];
                if(pref-cap[j]>=r*M[k])pass=true;
            }
        }
        if(pass)continue;
        ++prefix_failed;
        // Test the joint, nested profile constraints and every shell radius.
        bool bad=false;
        for(const auto &b:B){
            bool contains=true;for(int j=2;j<=MAXLEVEL;j++)if(b[j]<s[j]){contains=false;break;}
            if(!contains)continue;
            bool good=false;for(int k=1;k<=K;k++)if(deficit(L[k],b)>=r*M[k]){good=true;break;}
            if(!good){bad=true;break;}
        }
        if(!bad)continue;
        ++joint_failed;++residual[r];
        if(3*s[3]<linktotal[r][m]){++excluded_link;continue;}
        int h=logceil(r),out=n-h-1;
        if(h>=2 && r>3*(1<<(h-2)) && 2*m<n*(h+1)){
            // Some vertex of minimum degree h has a complete link pair graph.
            int required=bin(h+1,2)+max(ceildiv(h*out,2),h*out-bin(out,2));
            if(m<required || (2*m==n*h && n%(h+1)!=0)){++excluded_clique;continue;}
        }
        cerr<<"FAIL rank "<<r<<" profile ";for(int x:s)cerr<<x<<' ';cerr<<'\n';assert(false);
    }
}
int main(){
    for(int i=0;i<=20;i++)for(int j=0;j<=i;j++)choose[i][j]=(j==0||j==i)?1:choose[i-1][j-1]+choose[i-1][j];
    cut_bounds();link_bounds();
    for(int i=1;i<=MAXLEVEL;i++)for(int m=0;m<=bin(n,i);m++){
        lower[i][m]=shadow(i,m,1);
        for(int k=1;k<=min(K,n-i);k++)upper[i][k][m]=shadow(n-i,m,k);
    }
    for(int k=1;k<=K;k++)for(int j=1;j<=k;j++){
        int a=0;for(int l=0;l<=k-j;l++)a+=bin(n-j-1,l);
        M[k]=max(M[k],(bin(n,j)/(j+1))*a);
    }
    assert(M[1]==5 && M[2]==45 && M[3]==185);
    Profile f{};f[0]=1;f[1]=n;
    auto collect=[](const Profile&b,int size,int edges){
        if(n*size-2*edges>d)return;
        B.push_back(b);int s=0;
        for(int j=0;j<=n;j++){if(j<=MAXLEVEL)s+=b[j];cap[j]=max(cap[j],s);}
    };
    enumerate(f,2,1+n,n,collect);
    sort(B.begin(),B.end(),[](const auto&a,const auto&b){return accumulate(a.begin(),a.end(),0)>accumulate(b.begin(),b.end(),0);});
    auto verify=[](const Profile&s,int size,int edges){check(s,size,edges);};
    enumerate(f,2,1+n,n,verify);
    cout<<"t="<<t<<" R="<<R<<" profiles="<<profiles<<" cheap_profiles="<<B.size()<<"\n";
    cout<<"prefix capacities:";for(int v:cap)cout<<' '<<v;cout<<"\n";
    cout<<"support/rank pairs="<<supported<<" prefix_failed="<<prefix_failed<<" joint_failed="<<joint_failed<<"\n";
    cout<<"residual ranks:";for(int r=1;r<=R;r++)if(residual[r])cout<<' '<<r<<':'<<residual[r];cout<<"\n";
    cout<<"excluded_by_link_pairs="<<excluded_link<<" excluded_by_clique="<<excluded_clique<<"\n";
    assert(profiles==717547 && B.size()==115668 && joint_failed==excluded_link+excluded_clique);
    cout<<"PASS Q10 all directional-rank and nested-profile possibilities\n";
}
