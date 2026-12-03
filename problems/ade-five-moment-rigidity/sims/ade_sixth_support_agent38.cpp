#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
using I=int64_t;using V=array<I,7>;
struct R{V b;int rank;};
I C[150][8],D[150][150]; V A[150]; vector<R> small; I nodes,skipped,window,tests,hits; int p,n;V target;
I upper(int rem,int m,int j){return (rem/m)*C[m][j]+C[rem%m][j];}
void genSmall(int r,int minr,V v){small.push_back({v,r});for(int k=minr;r+k<=p;k++){V w=v;for(int j=0;j<7;j++)w[j]+=A[k][j];genSmall(r+k,k,w);}}
void genLarge(int r,int m,V v){
    int rem=n-r;
    I lo=target[6]+v[6]-p/7,hi=target[6]+v[6]+upper(rem,m,7);
    auto it=lower_bound(small.begin(),small.end(),lo,[](const R& a,I x){return a.b[6]<x;});
    if(it==small.end()||it->b[6]>hi){skipped+=D[m][rem];return;}
    for(int j=1;j<=6;j++)if(target[j]+v[j]>C[p][j+1]||target[j]+v[j]+upper(rem,m,j+1)<0){skipped+=D[m][rem];return;}
    nodes++;
    I center=target[6]+v[6];hi=center+rem/7;
    for(;it!=small.end()&&it->b[6]<=hi;it++){
        window++;int pp=p-it->rank,nn=rem;
        I z7=center-it->b[6];if(z7>pp/7||z7<-(nn/7))continue;
        tests++;bool ok=true;V d{};
        for(int j=6;j>=0;j--){I z=target[j]-it->b[j]+v[j];int k=j+1;
            for(int i=j+1;i<7;i++){z-=C[i+1][k]*d[i];} d[j]=z;
            if(z>pp/k||z<-(nn/k)){ok=false;break;}
            if(z>=0)pp-=int(z)*k;else nn+=int(z)*k;
        }
        if(ok){hits++;cerr<<"completion at residual ranks "<<it->rank<<" "<<r<<"\n";for(int j=0;j<7;j++)cerr<<d[j]<<' ';cerr<<'\n';}
    }
    for(int k=min(m,rem);k>=8;k--){V w=v;for(int j=0;j<7;j++)w[j]+=A[k][j];genLarge(r+k,k,w);}
}
int main(int argc,char** argv){int N,num;cin>>N>>num;assert(N==149);C[0][0]=1;for(int i=1;i<=N;i++){C[i][0]=1;for(int j=1;j<=7;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}for(int r=1;r<=N;r++)for(int j=1;j<=7;j++)A[r][j-1]=C[r][j];for(int b=0;b<=N;b++)D[7][b]=1;for(int m=8;m<=N;m++)for(int b=0;b<=N;b++)D[m][b]=D[m-1][b]+(b>=m?D[m][b-m]:0);
    int start=argc>1?stoi(argv[1]):0,end=argc>2?stoi(argv[2]):num;
    for(int id=0;id<num;id++){
        V c;cin>>p>>n;for(auto& x:c)cin>>x;assert(cin.good());if(id<start||id>=end)continue;
        if(p>n){swap(p,n);for(auto& x:c)x=-x;}
        for(int j=0;j<7;j++){target[j]=0;for(int i=j;i<7;i++)target[j]+=C[i+1][j+1]*c[i];}assert(target[0]==p-n);
        small.clear();genSmall(0,8,V{});assert((I)small.size()==D[N][p]);sort(small.begin(),small.end(),[](const R&a,const R&b){return a.b[6]<b.b[6];});
        nodes=skipped=window=tests=hits=0;genLarge(0,N,V{});assert(nodes+skipped==D[N][n]);
        cout<<"case "<<id<<" budgets "<<p<<","<<n<<" residuals "<<small.size()<<","<<D[N][n]<<" visited "<<nodes<<" skipped "<<skipped<<" windows "<<window<<" exact tests "<<tests<<" hits "<<hits<<endl;
        if(hits)return 1;
    }
}
