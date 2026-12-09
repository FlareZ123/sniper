#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
// Exact enumeration of the four full-support templates (1,1,1) and
// permutations of (2,1,1), for all 1 <= a < b < c <= m <= M <= 400.
// All polynomial templates are tested, including any with a numerator gap.
int main(int argc, char** argv) {
    const int M = argc > 1 ? atoi(argv[1]) : 400;
    if (M < 1 || M > 400) return 2;
    long long covered=0, poly=0, gapfree=0, negative=0;
    for(int m=1; m<=M; ++m) {
        vector<vector<int>> div(2*m+1);
        for(int d=2;d<=m;++d) for(int k=d;k<=2*m;k+=d) div[k].push_back(d);
        vector<vector<int>> del(m+1,vector<int>(m+1));
        for(int a=1;a<=m;++a) {
            for(int d:div[m+a]) ++del[a][d];
            for(int d:div[a]) --del[a][d];
        }
        for(int a=1;a<=m;++a) for(int b=a+1;b<=m;++b) for(int c=b+1;c<=m;++c) {
            // Every denominator weight must divide at least one numerator.
            if((m+a)%a && (m+b)%a && (m+c)%a) continue;
            if((m+a)%b && (m+b)%b && (m+c)%b) continue;
            if((m+a)%c && (m+b)%c && (m+c)%c) continue;
            ++covered;
            const int s[3]={a,b,c};
            vector<int> ds;
            for(int x:s) for(int d:div[x]) ds.push_back(d);
            sort(ds.begin(),ds.end()); ds.erase(unique(ds.begin(),ds.end()),ds.end());
            int gf=-1;
            for(int t=-1;t<3;++t) {
                int w[3]={1,1,1}; if(t>=0) ++w[t];
                bool good=true;
                for(int d:ds) if(w[0]*del[a][d]+w[1]*del[b][d]+w[2]*del[c][d]<0) {good=false;break;}
                if(!good) continue;
                ++poly;
                if(gf<0) {
                    vector<bool> dp(2*m+1); dp[0]=true;
                    for(int i=1;i<=2*m;++i) for(int x:s) if(i>=x && dp[i-x]) {dp[i]=true;break;}
                    gf=dp[m+a] && dp[m+b] && dp[m+c];
                }
                gapfree+=gf;
                // Degree m sum(w); reciprocity reduces to its first half.
                int n=m*(3+(t>=0))/2;
                vector<long long> p(n+1); p[0]=1;
                for(int j=0;j<3;++j) for(int k=0;k<w[j];++k)
                    for(int i=s[j];i<=n;++i) p[i]+=p[i-s[j]];
                for(int j=0;j<3;++j) for(int k=0;k<w[j];++k)
                    for(int i=n;i>=m+s[j];--i) p[i]-=p[i-m-s[j]];
                // Intermediate magnitudes <= 16*(801)^4 < 2^63.
                for(int i=0;i<=n;++i) if(p[i]<0) {
                    ++negative;
                    cout<<"NEG "<<m<<" "<<a<<":"<<w[0]<<" "<<b<<":"<<w[1]<<" "<<c<<":"<<w[2]<<" q^"<<i<<"="<<p[i]<<" gapfree="<<gf<<'\n';
                    break;
                }
            }
        }
    }
    cout<<"M="<<M<<" covered="<<covered<<" polynomial="<<poly<<" gapfree="<<gapfree<<" negative="<<negative<<'\n';
    return negative ? 1 : 0;
}
