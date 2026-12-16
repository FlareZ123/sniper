#include <array>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
using namespace std;
constexpr int M=15;
uint64_t pcount[M][M*M*M*M],icount[M][M*M*M*M];
int maxn;
int p[M],e[M];
int key(int a,int b,int c,int d){return ((a*M+b)*M+c)*M+d;}
void perm(int n){
    int a=0,b=0,c=0,d=0;
    int lo=M,hi=0;
    for(int j=n-1;j>=0;j--){if(p[j]<lo){lo=p[j];a++;}if(p[j]>hi){hi=p[j];c++;}}
    lo=M;for(int j=0;j<n;j++){if(p[j]<lo){lo=p[j];b++;}if(j&&p[j-1]<p[j])d++;}
    pcount[n][key(a,b,c,d)]++;
    if(n==maxn)return;
    int suffix[M+1];suffix[n]=M;for(int j=n-1;j>=0;j--)suffix[j]=min(suffix[j+1],p[j]);
    int bound=n+1;
    for(int j=0;j+2<n;j++)if(p[j]<p[j+1]&&suffix[j+2]<p[j])bound=min(bound,p[j+1]);
    for(int x=1;x<=bound;x++){
        for(int j=0;j<n;j++)if(p[j]>=x)p[j]++;
        p[n]=x;perm(n+1);
        for(int j=0;j<n;j++)if(p[j]>x)p[j]--;
    }
}
void inv(int n,unsigned seen,int maxrep,int zeros,int maxima,int reps){
    int mins=0,lo=M;
    for(int j=n-1;j>=0;j--)if(e[j]<lo){lo=e[j];mins++;}
    icount[n][key(zeros,maxima,mins,reps)]++;
    if(n==maxn)return;
    for(int x=max(0,maxrep);x<=n;x++){
        bool repeat=(seen>>x)&1;e[n]=x;
        inv(n+1,seen|(1u<<x),repeat?max(maxrep,x):maxrep,zeros+(x==0),maxima+(x==n),reps+repeat);
    }
}
int main(int argc,char**argv){
    if(argc!=2) return 2;
    maxn=atoi(argv[1]); if(maxn<0||maxn>12)return 2;
    perm(0);cerr<<"permutations done\n";inv(0,0,-1,0,0,0);cerr<<"inversions done\n";
    int totalneq=0;
    for(int n=0;n<=maxn;n++){
        uint64_t p=0,i=0;int neq=0;
        for(int k=0;k<M*M*M*M;k++){
            p+=pcount[n][k];i+=icount[n][k];
            if(pcount[n][k]!=icount[n][k]){
                if(neq++<20){int d=k%M,c=k/M%M,b=k/M/M%M,a=k/M/M/M;cout<<"diff "<<n<<" "<<a<<","<<b<<","<<c<<","<<d<<" "<<pcount[n][k]<<" vs "<<icount[n][k]<<"\n";}
            }
        }
        totalneq+=neq;cout<<"n="<<n<<" totals "<<p<<" "<<i<<" neq="<<neq<<"\n";
    }
    return totalneq?1:0;
}
