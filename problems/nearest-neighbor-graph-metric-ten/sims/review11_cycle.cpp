// Independent exact P2706 proof. No graph corpus or solver.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstring>
#include <iostream>
#include <vector>
using namespace std;
constexpr int n=10, full=(1<<n)-1;
int D[n][n],P[n],W[n],memo[1<<n][n],nearv[1<<n][n],ord[n],lens[n];
int T,best; long long cnt,exception_comps,exception_paths,metric_survivors;

int dp(int m,int v) {
    int &r=memo[m][v];
    if(r>=0) return r;
    if(!m) return r=D[v][0];
    int q=nearv[m][v]; r=0;
    for(int b=m;b;b&=b-1) {
        int w=__builtin_ctz((unsigned)b);
        r=max(r,q+dp(m^(1<<w),w));
    }
    return r;
}
void check_exception() {
    ++exception_paths;
    int A[n][n],L[n][n]; memcpy(A,D,sizeof A);
    for(int i=0;i<n;i++) for(int j=0;j<n;j++) L[i][j]=(i!=j);
    for(int i=0;i<n-1;i++) {
        int a=ord[i],b=ord[i+1],q=lens[i];
        A[a][b]=A[b][a]=min(A[a][b],q);
        for(int j=i+1;j<n;j++) L[a][ord[j]]=L[ord[j]][a]=q;
    }
    int a=ord[n-1];
    L[a][0]=L[0][a]=max(L[a][0],lens[n-1]);
    for(int i=0;i<n;i++) {
        int j=(i+1)%n;
        L[i][j]=L[j][i]=max(L[i][j],W[i]);
    }
    // Every metric satisfying the edge upper bounds satisfies their
    // shortest-path closure, by repeated triangle inequality.
    for(int k=0;k<n;k++) for(int i=0;i<n;i++) for(int j=0;j<n;j++)
        A[i][j]=min(A[i][j],A[i][k]+A[k][j]);
    for(int i=0;i<n;i++) for(int j=0;j<n;j++) if(A[i][j]<L[i][j]) return;
    ++metric_survivors;
}
void recover(int m,int v,int depth) {
    if(!m) { lens[n-1]=D[v][0]; check_exception(); return; }
    lens[depth]=nearv[m][v];
    for(int b=m;b;b&=b-1) {
        int w=__builtin_ctz((unsigned)b);
        if(lens[depth]+dp(m^(1<<w),w)==dp(m,v)) {
            ord[depth+1]=w;
            recover(m^(1<<w),w,depth+1);
        }
    }
}
void test() {
    // Reflection of the fixed-root weighted circle; no rotations skipped.
    for(int i=0;i<n;i++) {
        if(W[i]<W[n-1-i]) break;
        if(W[i]>W[n-1-i]) return;
    }
    ++cnt;
    P[0]=0; for(int i=1;i<n;i++) P[i]=P[i-1]+W[i-1];
    for(int i=0;i<n;i++) for(int j=0;j<n;j++) {
        int d=abs(P[i]-P[j]); D[i][j]=min(d,T-d);
    }
    for(int i=0;i<n;i++) {
        nearv[0][i]=100;
        for(int m=1;m<=full;m++)
            nearv[m][i]=min(nearv[m&(m-1)][i],D[i][__builtin_ctz((unsigned)m)]);
    }
    memset(memo,-1,sizeof memo);
    int v=dp(full^1,0); best=max(best,v);
    if(v>2*T) {
        assert(T==16 && v==33);
        ++exception_comps; ord[0]=0;
        recover(full^1,0,0);
    }
}
void gen(int i,int left) {
    if(i==n-1) { W[i]=left; test(); return; }
    for(int j=1;j<=left-(n-1-i);j++) { W[i]=j; gen(i+1,left-j); }
}
void witness() {
    int A[n][n];
    for(int i=0;i<n;i++) for(int j=0;j<n;j++) A[i][j]=i==j?0:100;
    const int edges[][2]={{0,1},{0,8},{1,2},{1,7},{2,3},{2,6},{2,8},{3,4},{3,6},{3,7},{4,5},{4,9},{5,6},{5,9}};
    for(auto &e:edges) A[e[0]][e[1]]=A[e[1]][e[0]]=1;
    for(int k=0;k<n;k++) for(int i=0;i<n;i++) for(int j=0;j<n;j++)
        A[i][j]=min(A[i][j],A[i][k]+A[k][j]);
    int cost=A[n-1][0];
    for(int i=0;i<n-1;i++) {
        int q=A[i][i+1]; cost+=q;
        for(int j=i+1;j<n;j++) assert(A[i][j]>=q);
    }
    assert(cost==20);
    const int cyc[]={0,8,2,6,5,9,4,3,7,1,0};
    for(int i=0;i<n;i++) assert(A[cyc[i]][cyc[i+1]]==1);
}
int main() {
    const int counts[]={1,5,30,110,365,1001,2520,5720,12190};
    const int bounds[]={20,21,24,25,28,30,33,34,36};
    for(T=10;T<=18;T++) {
        cnt=best=0; gen(0,T);
        assert(cnt==counts[T-10] && best==bounds[T-10]);
        cout<<T<<" "<<cnt<<" "<<best<<"\n";
    }
    cout<<"exceptions "<<exception_comps<<" "<<exception_paths<<" survivors "<<metric_survivors<<"\n";
    assert(exception_comps==4 && exception_paths==1680 && metric_survivors==0);
    witness();
    cout<<"P2706 verified: maximum 2\n";
}
