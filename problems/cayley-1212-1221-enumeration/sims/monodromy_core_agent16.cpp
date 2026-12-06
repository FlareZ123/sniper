// Independent literal all-repeated 1221 core count by deficit, rank and equal adjacency.
// g++ -O3 -std=c++17 monodromy_core_agent16.cpp -o /tmp/core16
// /tmp/core16 7 > /tmp/cores16.txt
#include <cstdint>
#include <iostream>
using namespace std;
constexpr int M=12;
uint64_t N[M+1][M+1][M+1];
int r,lim,ct[M],at[M][M];

void visit(int n,int last,int a,int miss){
    if(!miss) N[n-r][r][a]++;
    if(n==lim||n+miss>lim)return;
    for(int b=0;b<r;b++){
        if(ct[b]){
            bool good=true;
            for(int j=b+1;j<r;j++)
                if(ct[j]-at[b][j]>=2){good=false;break;}
            if(!good)continue;
        }else for(int j=b+1;j<r;j++)at[b][j]=ct[j];
        int nm=miss-(ct[b]<2);
        if(n+1+nm>lim)continue;
        ++ct[b];
        visit(n+1,b,a+(b==last),nm);
        --ct[b];
    }
}
int main(int argc,char**argv){
    int dmax=argc>1?stoi(argv[1]):5;
    // The audited range is d<=7; higher counts may overflow uint64_t.
    if(dmax<1||dmax>7)return 2;
    for(r=1;r<=dmax;r++){
        lim=r+dmax;
        visit(0,-1,0,2*r);
    }
    for(int d=1;d<=dmax;d++)
        for(int r=1;r<=d;r++)
            for(int a=0;a<=d;a++)
                if(N[d][r][a])
                    cout<<d<<' '<<r<<' '<<a<<' '<<N[d][r][a]<<'\n';
}
