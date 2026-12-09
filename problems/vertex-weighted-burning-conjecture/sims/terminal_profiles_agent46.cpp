#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

// A literal radius-r outgoing ball is an interval. Advance from the first
// uncovered vertex p by choosing the rightmost center that can reach p.
static int advance(const int* w, int n, int p, int r) {
    if(p==n) return n;
    int i=p, budget=r;
    while(i+1<n && w[i+1]<=budget) budget-=w[++i];
    int j=i; budget=r;
    while(j+1<n && w[j]<=budget) budget-=w[j++];
    return j+1;
}
static bool cover(const int* w, int n, int k) {
    // Fixed-size buffers; k<=5 in this executable certificate.
    int nxt[5][26];
    for(int r=0;r<k;r++) for(int p=0;p<=n;p++) nxt[r][p]=advance(w,n,p,r);
    int dp[32]={};
    for(int m=0;m<(1<<k);m++) {
        if(dp[m]==n) return true;
        for(int r=0;r<k;r++) if(!(m>>r&1)) {
            int& v=dp[m|(1<<r)];
            v=max(v,nxt[r][dp[m]]);
        }
    }
    return false;
}
static void terminal(int k) {
    int mass=k*k-1;
    if(k==1) { int w=1; if(!cover(&w,1,1)) abort(); cout<<"k=1: 1 composition PASS\n"; return; }
    uint64_t count=uint64_t(1)<<(mass-1);
    int w[26];
    for(uint64_t mask=0;mask<count;mask++) {
        int n=0,v=1;
        for(int t=0;t<mass-1;t++) {
            if(mask>>t&1) {w[n++]=v;v=1;} else ++v;
        }
        w[n++]=v;
        w[n++]=k; // terminal nontransmitting for all available radii
        if(!cover(w,n,k)) {
            cerr<<"COUNTEREXAMPLE k="<<k<<" mask="<<mask<<": ";
            for(int j=0;j<n;j++) cerr<<w[j]<<" ";
            cerr<<"\n"; exit(1);
        }
    }
    cout<<"k="<<k<<": "<<count<<" compositions PASS"<<endl;
}

// Independent interval DP for radius-one/zero profile, no radius ordering.
// min singletons needed after b radius-one slots = n-b-max savings with
// <=b disjoint nontrivial intervals (unused radius-one slots can be singletons).
static int savings(const vector<int>& w,int b) {
    int n=w.size();
    vector<vector<int>> dp(n+1,vector<int>(b+1,0));
    for(int p=1;p<=n;p++)for(int j=0;j<=b;j++) {
        dp[p][j]=dp[p-1][j];
        if(j && p>=2 && (w[p-1]==1||w[p-2]==1)) dp[p][j]=max(dp[p][j],1+dp[p-2][j-1]);
        if(j && p>=3 && w[p-2]==1) dp[p][j]=max(dp[p][j],2+dp[p-3][j-1]);
    }
    return dp[n][b];
}
static uint64_t checked=0;
static void binary_profiles(vector<int>& w,int mass,int maxmass,int lim) {
    for(int a=0;a<=lim;a++)for(int b=0;b<=lim;b++) {
        int t=min(a+3*b,2*(a+b)+1);
        if(mass<=t) {
            if((int)w.size()-savings(w,b)>a+b) {cerr<<"profile failed\n";exit(1);}
            ++checked;
        }
    }
    for(int v:{1,2})if(mass+v<=maxmass) {w.push_back(v);binary_profiles(w,mass+v,maxmass,lim);w.pop_back();}
}
int main(int argc,char** argv) {
    int kmax=argc>1?atoi(argv[1]):5;
    if(kmax<1||kmax>5) return 2;
    for(int k=1;k<=kmax;k++) terminal(k);
    vector<int> w; const int lim=4;
    binary_profiles(w,0,4*lim,lim);
    for(int a=0;a<=lim;a++)for(int b=0;b<=lim;b++) {
        int t=min(a+3*b,2*(a+b)+1);
        int n=(t==a+3*b)?t+1:a+b+1;
        vector<int> witness(n,(t==a+3*b)?1:2);
        if((int)witness.size()-savings(witness,b)<=a+b) return 3;
    }
    cout<<"two-level profiles: "<<checked<<" feasible comparisons, "<<(lim+1)*(lim+1)<<" sharpness witnesses PASS\n";
}
