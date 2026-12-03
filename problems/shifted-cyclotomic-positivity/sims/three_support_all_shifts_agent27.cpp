#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int main(int argc,char**argv){
    const int N=argc>1?atoi(argv[1]):80;
    if(N<2 || N>100){cerr<<"use 2 <= N <= 100\n";return 2;}
    long long primitive=0,lemma=0,covered=0,polynomial=0,semigroup=0;
    for(int a=1;a<=N;a++)for(int b=a+1;b<=N;b++)if(gcd(a,b)==1){
        for(int h=1;h<=4;h++){
            int H=h*a*b; vector<bool>S(H+1);S[0]=1;
            for(int t=1;t<=H;t++) S[t]=(t>=a&&S[t-a])||(t>=b&&S[t-b]);
            for(int c=1;c<H;c++)if(H%c==0||(H+a)%c==0||(H+b)%c==0){
                ++lemma; if(!S[H-c]){cerr<<"complement lemma failure\n";return 1;}
            }
        }
    }
    for(int m=1;m<=N;m++)for(int a=1;a<=N;a++)for(int b=a+1;b<=N;b++)for(int c=b+1;c<=N;c++){
        if(gcd(gcd(gcd(m,a),b),c)!=1)continue;
        ++primitive;
        int w[3]={a,b,c},u[3]={m+a,m+b,m+c};
        bool all=true;
        for(int i=0;i<3;i++){bool ok=false;for(int j=0;j<3;j++)ok|=u[j]%w[i]==0;all&=ok;}
        if(!all)continue;
        ++covered;
        array<array<bool,3>,8> rep{};
        for(int mask=1;mask<8;mask++){
            vector<bool> dp(m+c+1);dp[0]=true;
            for(int j=0;j<3;j++)if(mask>>j&1)for(int t=w[j];t<=m+c;t++)dp[t]=dp[t]||dp[t-w[j]];
            for(int j=0;j<3;j++)rep[mask][j]=dp[u[j]];
        }
        vector<array<int,3>> v;
        for(int d=2;d<=c;d++){
            array<int,3> delta;
            for(int j=0;j<3;j++)delta[j]=(u[j]%d==0)-(w[j]%d==0);
            if(delta[0]<0||delta[1]<0||delta[2]<0)v.push_back(delta);
        }
        for(int x=1;x<=4;x++)for(int y=1;y<=4;y++)for(int z=1;z<=4;z++){
            bool good=true;
            for(auto d:v)if(x*d[0]+y*d[1]+z*d[2]<0){good=false;break;}
            if(!good)continue;
            ++polynomial;
            int e[3]={x,y,z};
            for(int mask=1;mask<8;mask++){
                int nd=0,nn=0;
                for(int j=0;j<3;j++){if(mask>>j&1)nd+=e[j];if(rep[mask][j])nn+=e[j];}
                if(nn<nd){
                    cerr<<m<<" "<<a<<" "<<b<<" "<<c<<" e "<<x<<" "<<y<<" "<<z<<" mask "<<mask<<"\n";return 1;
                }
                ++semigroup;
            }
        }
    }
    cout<<"N="<<N<<" complement_lemma="<<lemma<<" primitive_triples="<<primitive<<" covered="<<covered<<" polynomial="<<polynomial<<" subset_checks="<<semigroup<<" PASS\n";
}
