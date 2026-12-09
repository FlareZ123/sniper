// Exact NN bound/equality constraint generator, for N=10,11,12 (or larger).
// g++ -O3 -std=c++17 -DN=12 nn_cycle_constraints.cpp -o nn_cycle
// ./nn_cycle lowT highT ratio_num ratio_den offset
// offset 1 proves no W/T>ratio; offset 0 includes equality when integral.
#include <algorithm>
#include <cassert>
#include <cstring>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
#ifndef N
#define N 11
#endif
constexpr int n=N,full=(1<<n)-1;
int T,W[n],P[2*n+2],C[2*n+2][2*n+2],D[n][n],memo[1<<n][n],nearv[1<<n][n],ord[n],lens[n],actual[n];
long long comps,hardcomps,paths,assignments,metricok,graphpossible;
int threshold; set<vector<int>> survivors;

int interval_bound() {
    // Reverse insertion, excluding root 0 until the last insertion.
    int m=n-1; P[0]=0;
    for(int i=1;i<=2*m;i++) {
        int k=(i-1)%m;
        P[i]=P[i-1]+(k==m-1?W[n-1]+W[0]:W[k+1]);
    }
    for(int i=0;i<=2*m;i++) C[i][i]=0;
    for(int i=0;i<2*m;i++) C[i][i+1]=0;
    for(int l=2;l<=m;l++) for(int i=0;i+l<=2*m;i++) {
        int j=i+l; C[i][j]=0;
        for(int k=i+1;k<j;k++)
            C[i][j]=max(C[i][j],min(P[k]-P[i],P[j]-P[k])+C[i][k]+C[k][j]);
    }
    int q=min(W[0],W[n-1]),ans=0;
    for(int v=0;v<m;v++) {
        int d=W[0]+P[v];
        ans=max(ans,C[v][v+m]+q+min(d,T-d));
    }
    return ans;
}
int dp(int m,int v) {
    int &r=memo[m][v];
    if(r>=0)return r;
    if(!m)return r=D[v][0];
    int q=nearv[m][v];r=0;
    for(int b=m;b;b&=b-1) {
        int w=__builtin_ctz((unsigned)b);
        r=max(r,q+dp(m^(1<<w),w));
    }
    return r;
}
void evaluate() {
    assignments++;
    int A[n][n],L[n][n];memcpy(A,D,sizeof A);
    for(int i=0;i<n;i++)for(int j=0;j<n;j++)L[i][j]=(i!=j);
    for(int i=0;i<n-1;i++) {
        int a=ord[i],b=ord[i+1],q=actual[i];
        A[a][b]=A[b][a]=min(A[a][b],q);
        for(int j=i+1;j<n;j++)L[a][ord[j]]=L[ord[j]][a]=q;
    }
    int a=ord[n-1];
    A[a][0]=A[0][a]=min(A[a][0],actual[n-1]);
    L[a][0]=L[0][a]=max(L[a][0],actual[n-1]);
    for(int i=0;i<n;i++) {
        int j=(i+1)%n;
        L[i][j]=L[j][i]=max(L[i][j],W[i]);
    }
    for(int k=0;k<n;k++)for(int i=0;i<n;i++)for(int j=0;j<n;j++)
        A[i][j]=min(A[i][j],A[i][k]+A[k][j]);
    for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(A[i][j]<L[i][j])return;
    metricok++;
    // All allowed edges form the graph with smallest possible distances.
    int G[n][n];
    for(int i=0;i<n;i++)for(int j=0;j<n;j++)G[i][j]=i==j?0:L[i][j]<=1?1:100;
    for(int k=0;k<n;k++)for(int i=0;i<n;i++)for(int j=0;j<n;j++)
        G[i][j]=min(G[i][j],G[i][k]+G[k][j]);
    for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(G[i][j]>A[i][j])return;
    graphpossible++;
    vector<int> code;
    // Relabel by NN order so each code is a pair of integer distance bounds.
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)code.push_back(L[ord[i]][ord[j]]);
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)code.push_back(A[ord[i]][ord[j]]);
    survivors.insert(code);
}
void assign_lengths(int i,int slack) {
    if(i==n){evaluate();return;}
    for(int j=0;j<=min(slack,lens[i]-1);j++) {
        actual[i]=lens[i]-j;
        assign_lengths(i+1,slack-j);
    }
}
void recover(int m,int v,int depth,int sum) {
    if(!m) {
        lens[n-1]=D[v][0];sum+=lens[n-1];
        if(sum>=threshold){paths++;assign_lengths(0,sum-threshold);}
        return;
    }
    lens[depth]=nearv[m][v];
    for(int b=m;b;b&=b-1) {
        int w=__builtin_ctz((unsigned)b);
        if(sum+lens[depth]+dp(m^(1<<w),w)>=threshold) {
            ord[depth+1]=w;
            recover(m^(1<<w),w,depth+1,sum+lens[depth]);
        }
    }
}
void test() {
    for(int i=0;i<n;i++) {
        if(W[i]<W[n-1-i])break;
        if(W[i]>W[n-1-i])return;
    }
    comps++;
    if(interval_bound()<threshold)return;
    hardcomps++;
    int pos[n];pos[0]=0;
    for(int i=1;i<n;i++)pos[i]=pos[i-1]+W[i-1];
    for(int i=0;i<n;i++)for(int j=0;j<n;j++) {
        int d=abs(pos[i]-pos[j]);D[i][j]=min(d,T-d);
    }
    for(int i=0;i<n;i++) {
        nearv[0][i]=100;
        for(int m=1;m<=full;m++)
            nearv[m][i]=min(nearv[m&(m-1)][i],D[i][__builtin_ctz((unsigned)m)]);
    }
    memset(memo,-1,sizeof memo);
    assert(dp(full^1,0)>=threshold);
    ord[0]=0;recover(full^1,0,0,0);
}
void gen(int i,int left) {
    if(i==n-1){W[i]=left;test();return;}
    for(int j=1;j<=left-(n-1-i);j++){W[i]=j;gen(i+1,left-j);}
}
int main(int argc,char**argv) {
    assert(argc==6);
    int lo=stoi(argv[1]),hi=stoi(argv[2]),num=stoi(argv[3]),den=stoi(argv[4]),off=stoi(argv[5]);
    assert(n<=lo && lo<=hi && hi<=2*n-2 && num>0 && den>0);
    for(T=lo;T<=hi;T++) {
        threshold=num*T/den+off;
        comps=hardcomps=paths=assignments=metricok=graphpossible=0;
        survivors.clear();gen(0,T);
        cout<<T<<" comps "<<comps<<" hard "<<hardcomps<<" paths "<<paths
            <<" assign "<<assignments<<" metric "<<metricok<<" graphpossible "
            <<graphpossible<<" unique "<<survivors.size()<<endl;
        string name="nn-survivors-"+to_string(n)+"-"+to_string(T)+"-"+to_string(off)+".txt";
        ofstream f(name);
        for(auto &c:survivors){for(int x:c)f<<x<<" ";f<<"\n";}
    }
}
