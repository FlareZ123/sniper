// Exact orientation census of C_n^3, n=7..14; reversal representatives.
// No floating point. __int128 intermediate products and exact division checks.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using I=int64_t; const int MAX=20;
int n; vector<pair<int,int>>edges; int rem[MAX],out[MAX],A[MAX][MAX];
I ct,mn,mx; vector<int>best,worst,choice;
I det(){
    I a[MAX][MAX];int N=n-1;
    for(int i=0;i<N;i++)for(int j=0;j<N;j++)a[i][j]=(i==j?3:-A[i][j]);
    I prev=1;
    for(int k=0;k<N-1;k++){
        I p=a[k][k];assert(p>0);
        for(int i=k+1;i<N;i++)for(int j=k+1;j<N;j++){
            __int128 v=(__int128)p*a[i][j]-(__int128)a[i][k]*a[k][j];
            assert(v%prev==0);v/=prev;assert(v>=numeric_limits<I>::min()&&v<=numeric_limits<I>::max());a[i][j]=(I)v;
        }
        prev=p;
    }
    return a[N-1][N-1];
}
void dfs(int e){
    if(e==(int)edges.size()){
        ct++;I a=det();if(a<mn){mn=a;worst=choice;}if(a>mx){mx=a;best=choice;}return;
    }
    auto [u,v]=edges[e];rem[u]--;rem[v]--;
    for(int k=0;k<2;k++){
        if(e==0&&k==1)continue;
        int i=k?v:u,j=k?u:v;out[i]++;A[i][j]=1;choice[e]=k;
        if(out[i]<=3&&out[i]+rem[i]>=3&&out[j]<=3&&out[j]+rem[j]>=3)dfs(e+1);
        out[i]--;A[i][j]=0;
    }
    rem[u]++;rem[v]++;
}
int main(){
    const I expected[8][3]={{1320,379,392},{3468,963,1152},{9076,2439,3249},{23812,6710,9922},{63056,16951,29459},{167356,42180,88464},{445644,108173,266137},{1190824,269696,796658}};
    for(n=7;n<=14;n++){
        edges.clear();for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(j-i<=3||j-i>=n-3)edges.push_back({i,j});
        for(int i=0;i<n;i++){rem[i]=6;out[i]=0;for(int j=0;j<n;j++)A[i][j]=0;}
        ct=0;mn=1LL<<60;mx=0;choice.resize(edges.size());dfs(0);
        assert(ct==expected[n-7][0]&&mn==expected[n-7][1]&&mx==expected[n-7][2]);
        cout<<n<<" "<<ct<<" "<<mn<<" "<<mx<<endl;
        if(n>=9){
            for(int type=0;type<2;type++){
                for(int i=0;i<n;i++)for(int j=0;j<n;j++)A[i][j]=0;
                for(int i=0;i<n;i++)for(int d:{1,2,type?3:-3})A[i][(i+d+n)%n]=1;
                assert(det()==(type?mx:mn));
            }
        }
    }
}
