// Exact universal local-star cut-profile certificate for h=2,...,5.
// g++ -O3 -std=c++17 PaletteLocalStar56.cpp -o check && ./check
// Only the induced neighborhood is enumerated. Free vertices enter through
// bounded correction counts, not a graph-size cutoff. Bad profiles are NOT
// counterexamples to the palette theorem.
#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int pc(int x){return __builtin_popcount((unsigned)x);}
int h,n,all; int adj[7],minres[7];
uint64_t proper=0,full=0;
int cut(int P,int f){
    int d=0;
    for(int i=0;i<n;++i)if(P>>i&1)
        d+=pc(adj[i]&~P)+max(0,minres[i]-f);
    d+=f*max(0,h-(f-1)-pc(P&~1));
    return d;
}
int cross(int X,int Y){
    int e=0;
    for(int i=0;i<n;++i)if(X>>i&1)e+=pc(adj[i]&Y);
    return e;
}
int T(int d,int c,int p){
    assert(d>=3 && (c || d>=p));
    return c?d/3:min(d/3,1+(d-max(3,p))/3);
}
bool check(int a,int k,int mask){
    vector<int>s(n,-1);s[0]=a;for(int j=1;j<=k;j++)s[j]=3;
    bool ok=true;
    for(int X=0;X<=all;X++)for(int Y=all^X;;Y=(Y-1)&(all^X)){
        int Cpin=0;
        for(int j=0;j<n;j++){
            if(X>>j&1)Cpin+=s[j];
            if(Y>>j&1)Cpin-=s[j];
        }
        if(Cpin<=-4){
            int Z=X|Y,c=Z&1,p=pc(Z&~1),E0=cross(X,Y);
            for(int fx=0;3*fx<=-4-Cpin;fx++)
                for(int fy=0;3*fx+fy<=-4-Cpin;fy++){
                    int C=Cpin+3*fx+fy,z=pc(Z)+fx+fy;
                    int B=cut(X,fx)+cut(Y,fy);
                    int D=max({3,cut(Z,fx+fy),c?h-p:p});
                    int b=max(D,B-2*E0),q=INT_MAX;
                    for(int j=0;j<3;j++)q=min(q,C+2*E0+b+j-2*T(b+j,c,p));
                    ++proper;
                    if(q<=-4){
                        ok=false;
                        assert(!(h==5 && a==1 && k==0));
                    }
                    if(Z==all && z%2==0 && z>=h+1){
                        int qfull=C+max({B,2*E0,(pc(X)+fx>0&&pc(Y)+fy>0)?2:0});
                        ++full;
                        if(qfull<=-4){
                            ok=false;
                            if(h==5 && a==1 && k==0)
                                assert(mask==1023 && X==all && Y==0 && fx==0 && fy==0);
                        }
                    }
                }
        }
        if(Y==0)break;
    }
    return ok;
}
int main(){
    // Number of local masks certified, a=1 row then a=-3 row, k<=floor(h/2).
    const vector<vector<int>> expected={{2,2},{0,1},{8,8},{0,3},
        {64,64,0},{7,32,32},{1023,1024,512},{176,672,1023}};
    int row=0;
    for(h=2;h<=5;h++){
        n=h+1;all=(1<<n)-1;int numedges=h*(h-1)/2,total=1<<numedges;
        for(int a:{1,-3}){
            for(int k=0;k<=h/2;k++){
                int passed=0;
                for(int mask=0;mask<total;mask++){
                    fill(adj,adj+n,0);
                    for(int i=1;i<n;i++){adj[0]|=1<<i;adj[i]|=1;}
                    int pos=0;
                    for(int i=1;i<n;i++)for(int j=i+1;j<n;j++)
                        if(mask>>pos++&1){adj[i]|=1<<j;adj[j]|=1<<i;}
                    for(int i=0;i<n;i++)minres[i]=h-pc(adj[i]);
                    bool ok=check(a,k,mask);passed+=ok;
                    if(h==2&&a==-3&&k==1)assert(ok==(mask==1));
                    if(h==4&&a==-3&&k==0)assert(ok==(pc(mask)<=1));
                    if(h==4&&a==-3&&k==2)assert(ok==(!(mask&1)));
                    if(h==5&&a==1&&k==2)assert(ok==(!(mask&1)));
                    if(h==5&&a==-3&&k==0)assert(ok==(pc(mask)<=3));
                    if(h==5&&a==-3&&k==2)assert(ok==(mask!=897));
                }
                assert(passed==expected[row][k]);
                cout<<"h="<<h<<" a="<<a<<" k="<<k<<" certified "<<passed<<"/"<<total<<"\n";
            }
            row++;
        }
    }
    cout<<"PASS "<<proper<<" proper and "<<full<<" full profiles\n";
}
