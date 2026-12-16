// Exact all-delta upper bound in the rank-five F=64 extreme kernel fiber.
// g++ -O3 -std=c++17 rank5-f64-kernel-check-agent30.cpp -o /tmp/check
// /tmp/check < /tmp/cases.txt
#include <cstdio>
#include <algorithm>
#include <cassert>
#include <cstring>
using namespace std;
inline int rank4(int x0,int x1,int x2,int x3){
    int rows[4]={x0,x1,x2,x3},r=0;
    for(int i=0;i<4;i++){
        int x=rows[i]; if(!x)continue;
        r++;
        int bit=1<<(31-__builtin_clz((unsigned)x));
        for(int j=i+1;j<4;j++) if(rows[j]&bit)rows[j]^=x;
    }
    return r;
}
int main(int argc,char**argv){
    bool uncapped=(argc==2 && strcmp(argv[1],"--uncapped")==0);
    assert(argc==1 || uncapped);
    int n; assert(scanf("%d",&n)==1); assert(n==19 || n==49);
    int glob=0,bydim[6]={};
    for(int casei=0;casei<n;casei++){
        int a,s[16];assert(scanf("%d",&a)==1);
        assert(a>=3&&a<=5);
        for(int&v:s){assert(scanf("%d",&v)==1);assert(v>=0&&v<(1<<a));}
        assert(s[0]==0);
        int b[16][4];
        for(int v=0;v<16;v++)for(int j=0;j<4;j++)
            b[v][j]=s[v]^s[1<<j]^s[v^(1<<j)];
        int N=1<<a,best=0,barg[4]={};
        for(int d0=0;d0<N;d0++)for(int d1=0;d1<N;d1++)
        for(int d2=0;d2<N;d2++)for(int d3=0;d3<N;d3++){
            int dv[16]={0,d0,d1,d0^d1,d2,d0^d2,d1^d2,d0^d1^d2,
                d3,d0^d3,d1^d3,d0^d1^d3,d2^d3,d0^d2^d3,d1^d2^d3,d0^d1^d2^d3};
            int total=0;
            for(int v=0;v<16;v++)if(dv[v]==s[v]){
                int rank=rank4(d0^b[v][0],d1^b[v][1],d2^b[v][2],d3^b[v][3]);
                int cost=1<<(a+2-rank);
                total+=uncapped?cost:min(64,cost);
            }
            if(total>best){best=total;barg[0]=d0;barg[1]=d1;barg[2]=d2;barg[3]=d3;}
        }
        bydim[a]=max(bydim[a],best);
        if(best>glob){
            glob=best;
            printf("global %d case %d dim %d delta %d,%d,%d,%d\n",
                   best,casei,a,barg[0],barg[1],barg[2],barg[3]);
        }
    }
    printf("max by dimension: %d %d %d\n",bydim[3],bydim[4],bydim[5]);
    printf("FINAL %d\n",glob);assert(glob==(n==19?192:(uncapped?320:256)));
}
